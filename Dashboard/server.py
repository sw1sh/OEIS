"""OEIS Dashboard v2 — FastAPI + wolframclient persistent kernel.

Features:
- Directory-based pagination (A000, A001, ..., A393)
- Per-directory and global stats
- Raw .wl file viewer/editor
- EntityStore WXF export
- Auto-enrichment with live logs
"""

import asyncio
import json
import os
import re
import subprocess
import threading
import time
from contextlib import asynccontextmanager
from pathlib import Path
from typing import Optional

from fastapi import FastAPI, HTTPException, Query, WebSocket, WebSocketDisconnect
from fastapi.responses import FileResponse, JSONResponse
from fastapi.staticfiles import StaticFiles
from pydantic import BaseModel
from wolframclient.evaluation import WolframLanguageSession
from wolframclient.language import wl, wlexpr

# --- Config ---
PROJECT_ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = PROJECT_ROOT / "Data"
SCRIPTS_DIR = PROJECT_ROOT / "Scripts"
PROMPT_FILE = Path(__file__).resolve().parent / "prompt.json"
EXPORT_DIR = Path(__file__).resolve().parent / "exports"
EXPORT_DIR.mkdir(exist_ok=True)

# --- Wolfram session ---
_session: Optional[WolframLanguageSession] = None
KERNEL_PATH = None
_seq_cache: dict[str, dict] = {}



def _find_kernel() -> str:
    try:
        result = subprocess.run(
            ["wolframscript", "-c", "$InstallationDirectory"],
            capture_output=True, text=True, timeout=15
        )
        install_dir = result.stdout.strip()
        if install_dir:
            kernel = os.path.join(install_dir, "MacOS", "WolframKernel")
            if os.path.exists(kernel):
                return kernel
    except Exception:
        pass
    for p in [
        "/Applications/Wolfram 15.0.app/Contents/MacOS/WolframKernel",
        "/Applications/Mathematica.app/Contents/MacOS/WolframKernel",
    ]:
        if os.path.exists(p):
            return p
    raise RuntimeError("Cannot find WolframKernel. Set WOLFRAM_KERNEL env var.")


def get_session():
    global _session, KERNEL_PATH
    if _session is None or not _session.started:
        if KERNEL_PATH is None:
            KERNEL_PATH = os.environ.get("WOLFRAM_KERNEL") or _find_kernel()
        print(f"Starting Wolfram kernel...")
        print(f"  Kernel: {KERNEL_PATH}")
        _session = WolframLanguageSession(KERNEL_PATH)
        _session.start()
        print("Wolfram kernel ready.")
        _session.evaluate(wlexpr(f'SetDirectory["{PROJECT_ROOT}"]'))
        # Load WL helpers from file (avoids Python string escaping issues)
        helpers_path = str(Path(__file__).resolve().parent / "dashboard_helpers.wl")
        _session.evaluate(wlexpr(f'Get["{helpers_path}"]'))
        # Load PARI/Maple helper shims (QFBClassNo, etc.)
        oeis_helpers_path = str(Path(PROJECT_ROOT) / "Helpers" / "Helpers.wl")
        _session.evaluate(wlexpr(f'Get["{oeis_helpers_path}"]'))
        print("  WL helpers loaded.")
    return _session


# --- LLM via Wolfram LLMSynthesize ---
def call_llm_wl(system_prompt: str, prompt_text: str, model: str = None) -> Optional[str]:
    """Call LLM via Wolfram LLMSynthesize using the shared WL session."""
    if model is None:
        model = 'Automatic'
    print(f"  LLM model: {model}")
    try:
        import tempfile
        # Write system prompt and user prompt to temp files to avoid escaping
        sp_tmp = tempfile.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, dir='/tmp', prefix='oeis_sp_')
        sp_tmp.write(system_prompt)
        sp_tmp.close()
        up_tmp = tempfile.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, dir='/tmp', prefix='oeis_up_')
        up_tmp.write(prompt_text)
        up_tmp.close()
        wl_code = f'''
        Module[{{sp, up, result}},
          sp = Import["{sp_tmp.name}", "Text"];
          up = Import["{up_tmp.name}", "Text"];
          result = LLMSynthesize[up, LLMEvaluator -> <|"Model" -> {model}, "Prompts" -> {{sp}}, "MaxTokens" -> 2048|>];
          If[StringQ[result], result, $Failed]
        ]
        '''
        session = get_session()
        wr = session.evaluate(wlexpr(wl_code))
        # Cleanup
        for p in [sp_tmp.name, up_tmp.name]:
            try: os.unlink(p)
            except: pass
        result = str(wr) if wr is not None else None
        if result and result != '$Failed' and result != 'Null':
            return result
        return None
    except Exception as e:
        print(f"  LLM call failed: {e}")
        return None


# --- FastAPI ---
@asynccontextmanager
async def lifespan(app: FastAPI):
    print("Starting Wolfram kernel...")
    get_session()
    print("Wolfram kernel ready.")
    scan_directories()
    yield
    global _session
    if _session and _session.started:
        _session.terminate()


app = FastAPI(title="OEIS Dashboard v2", lifespan=lifespan)


# --- WL helpers ---
def wl_to_dict(obj) -> any:
    from wolframclient.language.expression import WLFunction, WLSymbol
    from decimal import Decimal
    if isinstance(obj, dict):
        return {str(k): wl_to_dict(v) for k, v in obj.items()}
    elif isinstance(obj, (list, tuple)):
        return [wl_to_dict(x) for x in obj]
    elif isinstance(obj, WLFunction):
        head = str(obj.head)
        if head == "Missing":
            return {"__type": "Missing", "value": str(obj.args[0]) if obj.args else "Unknown"}
        elif head == "Function":
            session = get_session()
            s = session.evaluate(wl.ToString(obj, wlexpr("InputForm")))
            return {"__type": "Function", "value": str(s)}
        elif head == "HoldForm":
            # Convert HoldForm to plain string — keep held to avoid evaluation
            session = get_session()
            s = session.evaluate(wl.ToString(obj, wlexpr("InputForm")))
            # Strip outer HoldForm[] wrapper from the string
            s = str(s)
            if s.startswith("HoldForm[") and s.endswith("]"):
                s = s[len("HoldForm["):-1]
            return s
        elif head == "Rule":
            return {str(obj.args[0]): wl_to_dict(obj.args[1])}
        elif head == "Association":
            return {str(r.args[0]): wl_to_dict(r.args[1]) for r in obj.args}
        elif head == "Hyperlink":
            return {"__type": "Hyperlink", "label": str(obj.args[0]), "url": str(obj.args[1])}
        else:
            session = get_session()
            s = session.evaluate(wl.ToString(obj, wlexpr("InputForm")))
            return {"__type": head, "value": str(s)}
    elif isinstance(obj, WLSymbol):
        return str(obj)
    elif isinstance(obj, Decimal):
        return float(obj)
    elif isinstance(obj, (int, float, str, bool)):
        return obj
    elif obj is None:
        return None
    else:
        return str(obj)


def seq_file(seq_id: str) -> Path:
    return DATA_DIR / seq_id[:4] / f"{seq_id}.wl"


def load_sequence(seq_id: str) -> dict:
    """Load a sequence, using cache if available."""
    if seq_id in _seq_cache:
        return _seq_cache[seq_id]
    f = seq_file(seq_id)
    if not f.exists():
        raise HTTPException(404, f"Sequence {seq_id} not found")
    session = get_session()
    # Try fast JSON path first
    try:
        result = session.evaluate(wlexpr(f'oeisDashboardToJSON["{f}"]'))
        if isinstance(result, str) and result not in ("$Failed", "ParseError"):
            data = json.loads(result)
            _seq_cache[seq_id] = data
            return data
    except Exception:
        pass
    # Fallback: old wl_to_dict approach (handles all expression types)
    result = session.evaluate(wlexpr(f'Module[{{d = Get["{f}"]}}, If[AssociationQ[d], d, $Failed]]'))
    if result is None or str(result) == "$Failed":
        raise HTTPException(500, f"Failed to parse {seq_id}")
    data = wl_to_dict(result)
    _seq_cache[seq_id] = data
    return data


def invalidate_cache(seq_id: str):
    """Remove a sequence from the cache."""
    _seq_cache.pop(seq_id, None)
    dir_name = seq_id[:4]
    if dir_name in _dir_indexes:
        del _dir_indexes[dir_name]
        _dir_stats.pop(dir_name, None)


# --- Directory Index ---
_dir_indexes: dict[str, list[dict]] = {}
_dir_stats: dict[str, dict] = {}
_available_dirs: list[str] = []


def scan_directories():
    global _available_dirs
    dirs = sorted([d.name for d in DATA_DIR.iterdir() if d.is_dir() and d.name.startswith("A")])
    _available_dirs = dirs
    print(f"  Found {len(dirs)} data directories")


def build_dir_index(dir_name: str):
    """Build index for a single directory using WL kernel."""
    dir_path = str(DATA_DIR / dir_name)
    session = get_session()
    code = f'''
    Module[{{files, results = {{}}}},
      files = Sort[FileNames["A*.wl", "{dir_path}"]];
      Do[
        Module[{{d = Quiet[Get[f]]}},
          If[AssociationQ[d],
            AppendTo[results, <|
              "ID" -> d["ID"],
              "Name" -> StringTake[d["Name"], UpTo[80]],
              "HasPF" -> (!MissingQ[Lookup[d, "PureFunction", Missing[]]]),
              "PFMissing" -> MatchQ[Lookup[d, "PureFunction", Missing[]], _Missing],
              "HasComment" -> (KeyExistsQ[d, "LLMComment"] && d["LLMComment"] =!= ""),
              "Classification" -> Lookup[d, "SequenceClassification", ""],
              "Verification" -> Replace[Lookup[d, "Verification", None], {{_Success -> "pass", _Failure -> "fail", $Aborted -> "timeout", _ -> "none"}}],
              "Terms" -> Length[d["Sequence"]]
            |>];
          ];
        ],
        {{f, files}}
      ];
      results
    ]
    '''
    result = wl_to_dict(session.evaluate(wlexpr(code)))
    index = result if isinstance(result, list) else []
    _dir_indexes[dir_name] = index
    # Compute stats
    total = len(index)
    has_pf = sum(1 for s in index if s.get("HasPF") and not s.get("PFMissing"))
    missing_pf = sum(1 for s in index if s.get("PFMissing", True))
    no_enrich = sum(1 for s in index if not s.get("HasComment"))
    verified = sum(1 for s in index if s.get("Verification") == "pass")
    failed = sum(1 for s in index if s.get("Verification") == "fail")
    _dir_stats[dir_name] = {"total": total, "hasPF": has_pf, "missingPF": missing_pf, "noEnrich": no_enrich, "verified": verified, "failed": failed}
    return index


def get_dir_index(dir_name: str) -> list[dict]:
    if dir_name not in _dir_indexes:
        build_dir_index(dir_name)
    return _dir_indexes[dir_name]


# --- API Models ---
class PatchSequence(BaseModel):
    PureFunction: Optional[str] = None
    LLMComment: Optional[str] = None
    SequenceClassification: Optional[str] = None
    Initialization: Optional[str] = None


class RawSave(BaseModel):
    content: str


class EnrichRequest(BaseModel):
    prompt: Optional[str] = None


class PromptConfig(BaseModel):
    system_prompt: str
    enrichment_template: str
    model: str = 'Automatic'


class AutoEnrichRequest(BaseModel):
    dir_name: str
    filter: str = "missing"  # missing, all, unenriched


# --- API Endpoints ---

@app.get("/api/dirs")
def list_dirs():
    """List available data directories with quick file counts (no WL needed)."""
    result = []
    for d in _available_dirs:
        dp = DATA_DIR / d
        count = len(list(dp.glob("A*.wl")))
        stats = _dir_stats.get(d)
        result.append({
            "name": d,
            "fileCount": count,
            "indexed": d in _dir_indexes,
            "stats": stats,
        })
    return result


@app.get("/api/stats")
def get_stats(dir_name: Optional[str] = None):
    """Get stats for a specific directory or global totals."""
    if dir_name:
        get_dir_index(dir_name)
        return _dir_stats.get(dir_name, {})
    # Global stats from indexed dirs only
    total = has_pf = missing_pf = no_enrich = verified = 0
    indexed_count = 0
    for d, st in _dir_stats.items():
        total += st["total"]
        has_pf += st["hasPF"]
        missing_pf += st["missingPF"]
        no_enrich += st["noEnrich"]
        verified += st.get("verified", 0)
        indexed_count += 1
    return {
        "total": total, "hasPF": has_pf, "missingPF": missing_pf,
        "noEnrich": no_enrich, "verified": verified,
        "indexedDirs": indexed_count, "totalDirs": len(_available_dirs),
    }


@app.get("/api/sequences")
def get_sequences(
    dir_name: str = Query("A000"),
    status: str = Query("all", pattern="^(all|verified|missing|unenriched|verifiedq|unverified|failed)$"),
    offset: int = Query(0, ge=0),
    limit: int = Query(100, ge=1, le=1000),
    search: str = Query(""),
):
    index = get_dir_index(dir_name)

    def matches(s):
        if search:
            q = search.lower()
            if q not in s.get("ID", "").lower() and q not in s.get("Name", "").lower():
                return False
        if status == "verified":
            return s.get("HasPF", False) and not s.get("PFMissing", True)
        elif status == "missing":
            return s.get("PFMissing", True)
        elif status == "unenriched":
            return not s.get("HasComment", False)
        elif status == "verifiedq":
            return s.get("Verification") == "pass"
        elif status == "unverified":
            return s.get("HasPF", False) and not s.get("PFMissing", True) and s.get("Verification") not in ("pass", "fail", "timeout")
        elif status == "failed":
            return s.get("Verification") == "fail"
        return True

    filtered = [s for s in index if matches(s)]
    return {"total": len(filtered), "items": filtered[offset:offset + limit], "dir": dir_name, "stats": _dir_stats.get(dir_name)}


@app.post("/api/rebuild-index")
def rebuild_index(dir_name: Optional[str] = None):
    if dir_name:
        build_dir_index(dir_name)
        return {"status": "ok", "dir": dir_name, "count": len(_dir_indexes.get(dir_name, []))}
    # Rebuild all indexed dirs
    for d in list(_dir_indexes.keys()):
        build_dir_index(d)
    return {"status": "ok", "count": sum(len(v) for v in _dir_indexes.values())}


@app.get("/api/sequences/{seq_id}")
def get_sequence(seq_id: str):
    return load_sequence(seq_id)


@app.get("/api/sequences/{seq_id}/raw")
def get_raw(seq_id: str):
    f = seq_file(seq_id)
    if not f.exists():
        raise HTTPException(404)
    return {"content": f.read_text(encoding="utf-8", errors="replace"), "path": str(f)}


@app.put("/api/sequences/{seq_id}/raw")
def put_raw(seq_id: str, body: RawSave):
    f = seq_file(seq_id)
    if not f.exists():
        raise HTTPException(404)
    f.write_text(body.content, encoding="utf-8")
    invalidate_cache(seq_id)
    return {"status": "ok", "id": seq_id}


@app.patch("/api/sequences/{seq_id}")
def patch_sequence(seq_id: str, patch: PatchSequence):
    f = seq_file(seq_id)
    if not f.exists():
        raise HTTPException(404, f"Sequence {seq_id} not found")
    session = get_session()
    parts = [f'd = Get["{f}"];']
    if patch.PureFunction is not None:
        if patch.PureFunction == "" or patch.PureFunction.startswith("Missing"):
            parts.append('d["PureFunction"] = Missing["NotAvailable"];')
        else:
            parts.append(f'd["PureFunction"] = {patch.PureFunction};')
    if patch.LLMComment is not None:
        # Escape backslashes first, then double quotes
        escaped = patch.LLMComment.replace('\\', '\\\\').replace('"', '\\"').replace('\n', ' ')
        parts.append(f'd["LLMComment"] = "{escaped}";')
    if patch.SequenceClassification is not None:
        parts.append(f'd["SequenceClassification"] = "{patch.SequenceClassification}";')
    if patch.Initialization is not None:
        if patch.Initialization.strip():
            # Write init code to temp file to avoid escaping issues
            import tempfile
            init_tmp = tempfile.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, dir='/tmp', prefix='oeis_init_')
            init_tmp.write(patch.Initialization)
            init_tmp.close()
            parts.append(f'd["Initialization"] = Import["{init_tmp.name}", "Text"];')
        else:
            parts.append('KeyDropFrom[d, "Initialization"];')
    parts.append(f'oeisDashboardFormatAndSave[d, "{f}"]')
    code = "Module[{d}, " + " ".join(parts) + "]"
    result = session.evaluate(wlexpr(code))
    if str(result) != "OK":
        raise HTTPException(500, f"Failed to patch: {result}")
    invalidate_cache(seq_id)
    return {"status": "ok", "id": seq_id}


@app.post("/api/sequences/{seq_id}/verify")
def verify_sequence(seq_id: str, count: int = Query(0, ge=0, description="0=all terms"), timeout: int = Query(30, ge=1, le=300)):
    f = seq_file(seq_id)
    if not f.exists():
        raise HTTPException(404)
    session = get_session()
    count_expr = f'Min[{count}, Length[seq]]' if count > 0 else 'Length[seq]'
    code = f'''
    Module[{{d, pf, seq, off, n, results, initCode, timedOut = False}},
      d = Get["{f}"];
      If[!AssociationQ[d], Return["ParseError"]];
      If[MissingQ[Lookup[d, "PureFunction", Missing[]]], Return["NoPF"]];
      initCode = Lookup[d, "Initialization", ""];
      If[StringQ[initCode] && StringLength[initCode] > 0, ToExpression[initCode]];
      pf = d["PureFunction"];
      seq = d["Sequence"]; off = d["Offset"][[1]];
      n = {count_expr};
      results = {{}};
      TimeConstrained[
        Do[
          AppendTo[results, <|"index" -> off + i - 1, "expected" -> seq[[i]],
                 "got" -> Quiet[pf[off + i - 1]],
                 "ok" -> (seq[[i]] === Quiet[pf[off + i - 1]])|>],
          {{i, 1, n}}
        ],
        {timeout}, timedOut = True
      ];
      If[timedOut && Length[results] == 0, "Timeout",
        <|"results" -> results, "timedOut" -> timedOut|>
      ]
    ]
    '''
    result = session.evaluate(wlexpr(code))
    r = wl_to_dict(result)
    if r == "NoPF":
        return {"status": "no_pf", "results": [], "tested": 0, "total": 0}
    elif r == "Timeout":
        # Pure timeout - save $Aborted
        try:
            save_code = f'Module[{{d}}, d = Get["{f}"]; If[AssociationQ[d], d["Verification"] = $Aborted; KeyDropFrom[d, "VerifiedQ"]; oeisDashboardFormatAndSave[d, "{f}"]]]'
            session.evaluate(wlexpr(save_code))
            invalidate_cache(seq_id)
        except Exception:
            pass
        return {"status": "timeout", "results": [], "tested": 0, "total": 0}
    elif r == "ParseError":
        raise HTTPException(500, "Parse error")
    
    results_list = r.get("results", []) if isinstance(r, dict) else r if isinstance(r, list) else []
    timed_out = r.get("timedOut", False) if isinstance(r, dict) else False
    tested = len(results_list)
    passed = all(item.get("ok", False) for item in results_list) if results_list else False
    partial = isinstance(results_list, list) and tested < count if count > 0 else False
    
    # Save Verification result to .wl file (only on full verify)
    if count == 0 and not partial:
        try:
            if timed_out:
                save_code = f'Module[{{d}}, d = Get["{f}"]; If[AssociationQ[d], d["Verification"] = $Aborted; KeyDropFrom[d, "VerifiedQ"]; oeisDashboardFormatAndSave[d, "{f}"]]]'
            elif passed:
                save_code = f'Module[{{d}}, d = Get["{f}"]; If[AssociationQ[d], d["Verification"] = Success["Verified", <|"TestedTerms" -> {tested}|>]; KeyDropFrom[d, "VerifiedQ"]; oeisDashboardFormatAndSave[d, "{f}"]]]'
            else:
                fail_msgs = []
                for item in results_list:
                    if not item.get("ok", False):
                        fail_msgs.append(f'"a({item["index"]}) expected {item["expected"]} got {item["got"]}"')
                fail_list = "{" + ", ".join(fail_msgs[:10]) + "}"
                save_code = f'Module[{{d}}, d = Get["{f}"]; If[AssociationQ[d], d["Verification"] = Failure["VerificationFailed", <|"TestedTerms" -> {tested}, "Errors" -> {fail_list}|>]; KeyDropFrom[d, "VerifiedQ"]; oeisDashboardFormatAndSave[d, "{f}"]]]'
            session.evaluate(wlexpr(save_code))
            invalidate_cache(seq_id)
        except Exception as e:
            print(f"  Verification save failed: {e}")
    
    status = "timeout" if timed_out else ("pass" if passed else "fail")
    return {"status": status, "results": results_list, "tested": tested, "partial": partial}


# --- Auto-verify engine ---
_auto_verify = {"running": False, "stop_requested": False, "current": "", "processed": 0, "total": 0,
                "passed": 0, "failed": 0, "timeout": 0, "no_pf": 0, "logs": []}
_auto_verify_lock = threading.Lock()

def _auto_verify_worker(dir_name: str, timeout: int):
    global _auto_verify
    try:
        index = get_dir_index(dir_name)
        candidates = [s for s in index if s.get("HasPF") and not s.get("PFMissing")]
        with _auto_verify_lock:
            _auto_verify["total"] = len(candidates)
            _auto_verify["processed"] = 0
            _auto_verify["passed"] = 0
            _auto_verify["failed"] = 0
            _auto_verify["timeout"] = 0
            _auto_verify["no_pf"] = 0
            _auto_verify["logs"] = []
        
        for seq_info in candidates:
            with _auto_verify_lock:
                if _auto_verify["stop_requested"]:
                    _auto_verify["logs"].append("Stopped by user")
                    break
                _auto_verify["current"] = seq_info["ID"]
            
            try:
                result = verify_sequence(seq_info["ID"], count=0, timeout=timeout)
                st = result.get("status", "error") if isinstance(result, dict) else "error"
                with _auto_verify_lock:
                    _auto_verify["processed"] += 1
                    if st == "pass":
                        _auto_verify["passed"] += 1
                        _auto_verify["logs"].append(f"\u2713 {seq_info['ID']}")
                    elif st == "timeout":
                        _auto_verify["timeout"] += 1
                        _auto_verify["logs"].append(f"\u23f1 {seq_info['ID']} timeout")
                    elif st == "no_pf":
                        _auto_verify["no_pf"] += 1
                    elif st == "fail":
                        tested = result.get("tested", 0)
                        fails = [r for r in result.get("results", []) if not r.get("ok")]
                        msg = f"\u2717 {seq_info['ID']} ({len(fails)}/{tested} failed)"
                        _auto_verify["failed"] += 1
                        _auto_verify["logs"].append(msg)
                    if len(_auto_verify["logs"]) > 200:
                        _auto_verify["logs"] = _auto_verify["logs"][-100:]
            except Exception as e:
                with _auto_verify_lock:
                    _auto_verify["processed"] += 1
                    _auto_verify["logs"].append(f"\u26a0 {seq_info['ID']} error: {str(e)[:60]}")
    finally:
        with _auto_verify_lock:
            _auto_verify["running"] = False
            _auto_verify["current"] = ""
            _auto_verify["logs"].append("Auto-verify complete.")


@app.post("/api/auto-verify/start")
def start_auto_verify(dir_name: str = "A000", timeout: int = 30):
    with _auto_verify_lock:
        if _auto_verify["running"]:
            raise HTTPException(409, "Already running")
        _auto_verify["running"] = True
        _auto_verify["stop_requested"] = False
        _auto_verify["logs"] = ["Starting auto-verify..."]
    t = threading.Thread(target=_auto_verify_worker, args=(dir_name, timeout), daemon=True)
    t.start()
    return {"status": "started"}


@app.post("/api/auto-verify/stop")
def stop_auto_verify():
    with _auto_verify_lock:
        _auto_verify["stop_requested"] = True
    return {"status": "stopping"}


@app.get("/api/auto-verify/status")
def auto_verify_status():
    with _auto_verify_lock:
        return dict(_auto_verify)

@app.post("/api/sequences/{seq_id}/reformat")
def reformat_sequence(seq_id: str):
    f = seq_file(seq_id)
    if not f.exists():
        raise HTTPException(404)
    session = get_session()
    code = f'''
    Module[{{d}},
      d = Get["{f}"];
      If[!AssociationQ[d], Return["ParseError"]];
      oeisDashboardFormatAndSave[d, "{f}"]
    ]
    '''
    result = session.evaluate(wlexpr(code))
    invalidate_cache(seq_id)
    return {"status": "ok" if str(result) == "OK" else "error", "id": seq_id}


@app.post("/api/sequences/{seq_id}/rebuild")
def rebuild_sequence(seq_id: str):
    """Re-read raw .wl file text, re-parse with ToExpression, and reformat."""
    f = seq_file(seq_id)
    if not f.exists():
        raise HTTPException(404)
    session = get_session()
    # Read file as text first, then eval — avoids issues with corrupted Get[]
    code = f'''
    Module[{{text, d}},
      text = Import["{f}", "Text"];
      If[!StringQ[text], Return["ReadError"]];
      d = Quiet[ToExpression[text]];
      If[!AssociationQ[d], Return["ParseError"]];
      oeisDashboardFormatAndSave[d, "{f}"]
    ]
    '''
    result = session.evaluate(wlexpr(code))
    if str(result) != "OK":
        raise HTTPException(500, f"Rebuild failed: {result}")
    invalidate_cache(seq_id)
    return {"status": "ok", "id": seq_id}


@app.post("/api/kernel/restart")
def restart_kernel():
    """Force-restart the Wolfram kernel (useful when it's stuck)."""
    global _session
    if _session is not None:
        try:
            _session.terminate()
        except Exception:
            pass
        _session = None
    # Clear all caches
    _seq_cache.clear()
    _dir_indexes.clear()
    _dir_stats.clear()
    # Start fresh
    get_session()
    return {"status": "ok", "message": "Kernel restarted"}


# --- WXF Export ---
@app.post("/api/export/wxf")
def export_wxf(dir_name: Optional[str] = None):
    session = get_session()
    if dir_name:
        dirs = [dir_name]
        fname = f"OEIS_{dir_name}.wxf"
    else:
        dirs = list(_dir_indexes.keys()) if _dir_indexes else ["A000"]
        fname = "OEIS_EntityStore.wxf"

    dir_paths = [str(DATA_DIR / d) for d in dirs]
    dir_list_wl = "{" + ",".join(f'"{p}"' for p in dir_paths) + "}"
    out_path = str(EXPORT_DIR / fname)

    code = f'''
    Module[{{allFiles, allData, enriched}},
      allFiles = Sort[Flatten[FileNames["A*.wl", #]& /@ {dir_list_wl}]];
      allData = Association[];
      Do[
        Module[{{d = Quiet[Get[f]]}},
          If[AssociationQ[d] && !MissingQ[Lookup[d, "PureFunction", Missing[]]],
            allData[d["ID"]] = d;
          ];
        ],
        {{f, allFiles}}
      ];
      Export["{out_path}", allData, "WXF"];
      Length[allData]
    ]
    '''
    count = session.evaluate(wlexpr(code))
    count_val = int(count) if isinstance(count, (int, float)) else 0
    return {"status": "ok", "file": fname, "count": count_val, "path": out_path}


@app.get("/api/export/download/{fname}")
def download_export(fname: str):
    f = EXPORT_DIR / fname
    if not f.exists():
        raise HTTPException(404)
    return FileResponse(str(f), filename=fname, media_type="application/octet-stream")


# --- LLM Enrichment (single) ---
@app.post("/api/sequences/{seq_id}/enrich")
def enrich_sequence(seq_id: str, req: EnrichRequest):
    prompt_model = load_prompt_config().get("model", 'Automatic')
    data = load_sequence(seq_id)
    prompt_cfg = load_prompt_config()
    if req.prompt:
        prompt_text = req.prompt
    else:
        prompt_text = prompt_cfg["enrichment_template"]
        prompt_text = prompt_text.replace("{{ID}}", data.get("ID", seq_id))
        prompt_text = prompt_text.replace("{{Name}}", data.get("Name", ""))
        prompt_text = prompt_text.replace("{{Sequence}}", str(data.get("Sequence", [])[:20]))
        prompt_text = prompt_text.replace("{{Offset}}", str(data.get("Offset", [0])))
        formulae = data.get("Formulae", [])
        prompt_text = prompt_text.replace("{{Formulae}}", "\n".join(formulae[:8]) if isinstance(formulae, list) else "")
        mc = data.get("MathematicaCode", [])
        prompt_text = prompt_text.replace("{{MathematicaCode}}", "\n".join(str(c) for c in mc[:8]) if isinstance(mc, list) else "N/A")
        comments = data.get("Comments", [])
        prompt_text = prompt_text.replace("{{Comments}}", "\n".join(comments[:5]) if isinstance(comments, list) else "")
        xrefs = data.get("CrossReferences", data.get("CrossReferenceIDs", []))
        prompt_text = prompt_text.replace("{{CrossReferences}}", "\n".join(str(x) for x in xrefs[:5]) if isinstance(xrefs, list) else "")
        keywords = data.get("Keywords", [])
        prompt_text = prompt_text.replace("{{Keywords}}", ", ".join(keywords) if isinstance(keywords, list) else "")
        other_code = data.get("OtherCode", {})
        oc_str = ""
        if isinstance(other_code, dict):
            for lang, codes in other_code.items():
                if lang == '__type': continue
                if isinstance(codes, list):
                    oc_str += f"({lang}) " + "\n".join(str(c) for c in codes[:3]) + "\n"
                else:
                    oc_str += f"({lang}) {codes}\n"
        prompt_text = prompt_text.replace("{{OtherCode}}", oc_str)
        # Read Java implementation from joeis if available
        java_code = ""
        java_file = Path(PROJECT_ROOT) / "joeis" / "src" / "irvine" / "oeis" / seq_id[:4].lower() / f"{seq_id}.java"
        if java_file.exists():
            try: java_code = java_file.read_text()
            except Exception: pass
        prompt_text = prompt_text.replace("{{JavaCode}}", java_code or "N/A")
        # Include verification errors if the existing PureFunction fails
        verify_errors = ""
        if data.get("PureFunction") and not isinstance(data.get("PureFunction"), dict):
            try:
                vresult = verify_sequence(seq_id, count=10, timeout=10)
                if isinstance(vresult, dict) and vresult.get("status") == "fail":
                    failures = [r for r in vresult.get("results", []) if not r.get("ok")]
                    verify_errors = "\n".join(f"a({r['index']}) expected {r['expected']} but got {r['got']}" for r in failures[:10])
            except Exception:
                pass
        prompt_text = prompt_text.replace("{{VerificationErrors}}", verify_errors if verify_errors else "None")
    # Store the last prompt for debugging
    global _last_prompt
    _last_prompt = prompt_text
    text = call_llm_wl(prompt_cfg["system_prompt"], prompt_text, model=prompt_model)
    if text is None:
        raise HTTPException(502, "LLM call via LLMSynthesize failed")

    # Parse the LLM response as a WL association using the kernel
    raw = text.strip()
    parsed = {"PureFunction": None, "LLMComment": None, "Classification": None}
    try:
        session = get_session()
        # Extract the association from the response (strip any markdown fences)
        clean = raw
        if '```' in clean:
            # Strip code fences
            import re
            m = re.search(r'```[^\n]*\n(.*?)```', clean, re.DOTALL)
            if m:
                clean = m.group(1).strip()
        # Write to temp file and parse in WL to avoid all escaping issues
        import tempfile
        import os
        tmp = tempfile.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, dir='/tmp')
        tmp.write(clean)
        tmp.close()
        code = f'''
        Module[{{raw, expr, open, close}},
          open = "<" <> "|";
          close = "|" <> ">";
          raw = Import["{tmp.name}", "Text"];
          expr = Quiet[ToExpression[raw, InputForm]];
          If[AssociationQ[expr],
            Association[
              "PureFunction" -> ToString[Lookup[expr, "PureFunction", Missing["NotAvailable"]], InputForm],
              "Initialization" -> Lookup[expr, "Initialization", ""],
              "LLMComment" -> Lookup[expr, "LLMComment", ""],
              "Classification" -> Lookup[expr, "Classification", Lookup[expr, "SequenceClassification", ""]]
            ],
            "NotAssociation"
          ]
        ]
        '''
        result = session.evaluate(wlexpr(code))
        os.unlink(tmp.name)
        print(f"  WL parse raw result type: {type(result).__name__}, value: {str(result)[:200]}")
        r = wl_to_dict(result)
        print(f"  WL parse dict result: {str(r)[:200]}")
        if isinstance(r, dict) and 'PureFunction' in r:
            parsed = {
                'PureFunction': r.get('PureFunction'),
                'Initialization': r.get('Initialization', ''),
                'LLMComment': r.get('LLMComment'),
                'Classification': r.get('Classification')
            }
    except Exception as e:
        import traceback
        print(f"  WL parse of LLM output failed: {e}")
        traceback.print_exc()

    return {"status": "ok", "raw": raw, "parsed": parsed}



# --- Auto-enrichment engine ---
_auto_enrich = {
    "running": False,
    "dir": None,
    "current_id": None,
    "processed": 0,
    "total": 0,
    "enriched": 0,
    "errors": 0,
    "logs": [],
    "stop_requested": False,
}
_auto_enrich_lock = threading.Lock()


def _auto_log(msg: str):
    ts = time.strftime("%H:%M:%S")
    entry = f"[{ts}] {msg}"
    with _auto_enrich_lock:
        _auto_enrich["logs"].append(entry)
        # Keep last 500
        if len(_auto_enrich["logs"]) > 500:
            _auto_enrich["logs"] = _auto_enrich["logs"][-500:]
    print(f"  AUTO: {entry}")


def _auto_enrich_worker(dir_name: str, filter_type: str):
    global _auto_enrich
    try:
        prompt_cfg = load_prompt_config()
        llm_model = prompt_cfg.get("model", 'Automatic')
        index = get_dir_index(dir_name)

        # Filter sequences
        if filter_type == "missing":
            targets = [s for s in index if s.get("PFMissing", True)]
        elif filter_type == "unenriched":
            targets = [s for s in index if not s.get("HasComment")]
        else:
            targets = list(index)

        with _auto_enrich_lock:
            _auto_enrich["total"] = len(targets)

        _auto_log(f"Starting auto-enrichment: {len(targets)} sequences in {dir_name} (filter={filter_type})")

        for i, seq_info in enumerate(targets):
            with _auto_enrich_lock:
                if _auto_enrich["stop_requested"]:
                    _auto_log("Stop requested, halting.")
                    break
                _auto_enrich["current_id"] = seq_info["ID"]
                _auto_enrich["processed"] = i

            seq_id = seq_info["ID"]
            _auto_log(f"[{i+1}/{len(targets)}] Enriching {seq_id}...")

            try:
                # Load sequence data via wolframscript subprocess
                f = seq_file(seq_id)
                helpers_path = str(Path(PROJECT_ROOT) / "Dashboard" / "dashboard_helpers.wl")
                load_wl = f'Get["{helpers_path}"]; Module[{{d}}, d = Quiet[Get["{f}"]]; If[AssociationQ[d], ExportString[toJSON[d], "JSON", "Compact" -> True], "LOAD_FAILED"]]'
                load_result = subprocess.run(
                    ["wolframscript", "-c", load_wl],
                    capture_output=True, text=True, timeout=15
                )
                if load_result.returncode != 0 or "LOAD_FAILED" in load_result.stdout:
                    _auto_log(f"  ERROR: Failed to load {seq_id}")
                    with _auto_enrich_lock:
                        _auto_enrich["errors"] += 1
                    continue
                try:
                    data = json.loads(load_result.stdout.strip())
                except Exception:
                    _auto_log(f"  ERROR: JSON parse failed for {seq_id}")
                    with _auto_enrich_lock:
                        _auto_enrich["errors"] += 1
                    continue

                # Build prompt from template
                prompt_text = prompt_cfg["enrichment_template"]
                prompt_text = prompt_text.replace("{{ID}}", seq_id)
                prompt_text = prompt_text.replace("{{Name}}", data.get("Name", ""))
                prompt_text = prompt_text.replace("{{Sequence}}", str(data.get("Sequence", [])[:15]))
                prompt_text = prompt_text.replace("{{Offset}}", str(data.get("Offset", [0])))
                keywords = data.get("Keywords", [])
                prompt_text = prompt_text.replace("{{Keywords}}", ", ".join(keywords) if isinstance(keywords, list) else "")
                formulae = data.get("Formulae", [])
                prompt_text = prompt_text.replace("{{Formulae}}", "\n".join(formulae[:5]) if isinstance(formulae, list) else "")
                comments = data.get("Comments", [])
                prompt_text = prompt_text.replace("{{Comments}}", "\n".join(comments[:5]) if isinstance(comments, list) else "")
                mc = data.get("MathematicaCode", [])
                prompt_text = prompt_text.replace("{{MathematicaCode}}", "\n".join(mc[:5]) if isinstance(mc, list) else "N/A")
                oc = data.get("OtherCode", {})
                oc_str = ""
                if isinstance(oc, dict):
                    for lang, codes in oc.items():
                        if isinstance(codes, list):
                            oc_str += f"({lang}) " + "\n".join(codes[:3]) + "\n"
                prompt_text = prompt_text.replace("{{OtherCode}}", oc_str or "N/A")
                # Read Java implementation from joeis if available
                java_code = ""
                java_file = Path(PROJECT_ROOT) / "joeis" / "src" / "irvine" / "oeis" / seq_id[:4].lower() / f"{seq_id}.java"
                if java_file.exists():
                    try: java_code = java_file.read_text()
                    except Exception: pass
                prompt_text = prompt_text.replace("{{JavaCode}}", java_code or "N/A")
                xrefs = data.get("CrossReferences", [])
                prompt_text = prompt_text.replace("{{CrossReferences}}", "\n".join(xrefs[:5]) if isinstance(xrefs, list) else "")
                prompt_text = prompt_text.replace("{{VerificationErrors}}", "")

                # Check stop before LLM call
                with _auto_enrich_lock:
                    if _auto_enrich["stop_requested"]:
                        _auto_log("Stop requested, halting.")
                        break

                # Write system prompt and user prompt to temp files
                import tempfile as _tf
                sp_tmp = _tf.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, dir='/tmp', prefix='oeis_sp_')
                sp_tmp.write(prompt_cfg["system_prompt"])
                sp_tmp.close()
                up_tmp = _tf.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, dir='/tmp', prefix='oeis_up_')
                up_tmp.write(prompt_text)
                up_tmp.close()

                # Single wolframscript: LLMSynthesize → parse → save
                oeis_helpers_path = str(Path(PROJECT_ROOT) / "Helpers" / "Helpers.wl")
                enrich_wl = f'''Get["{helpers_path}"];
Get["{oeis_helpers_path}"];
Module[{{sp, up, llmResult, cleanText, parsed, assocMatch, d}},
  sp = Import["{sp_tmp.name}", "Text"];
  up = Import["{up_tmp.name}", "Text"];
  llmResult = LLMSynthesize[up, LLMEvaluator -> <|"Model" -> {llm_model}, "Prompts" -> {{sp}}, "MaxTokens" -> 2048|>];
  If[!StringQ[llmResult], Print["LLM_FAILED"]; Exit[1]];
  cleanText = StringReplace[llmResult, RegularExpression["(?s)```(?:wolfram|wl|mathematica)?\\\\s*\\\\n?(.*?)\\\\n?```"] :> "$1"];
  assocMatch = StringCases[cleanText, RegularExpression["(?s)(<\\\\|.*\\\\|>)"] :> "$1"];
  If[assocMatch === {{}}, Print["PARSE_FAILED"],
    parsed = Quiet[ToExpression[First[assocMatch]]];
    If[!AssociationQ[parsed], Print["PARSE_FAILED"],
      d = Quiet[Get["{f}"]];
      If[!AssociationQ[d], Print["LOAD_FAILED"],
        If[KeyExistsQ[parsed, "PureFunction"] && parsed["PureFunction"] =!= $Failed,
          d["PureFunction"] = parsed["PureFunction"]];
        If[KeyExistsQ[parsed, "LLMComment"], d["LLMComment"] = parsed["LLMComment"]];
        If[KeyExistsQ[parsed, "Classification"], d["SequenceClassification"] = parsed["Classification"]];
        Print[oeisDashboardFormatAndSave[d, "{f}"]]
      ]
    ]
  ]
]
'''
                wl_tmp = _tf.NamedTemporaryFile(mode='w', suffix='.wl', delete=False, dir='/tmp', prefix='oeis_enrich_')
                wl_tmp.write(enrich_wl)
                wl_tmp.close()

                enrich_result = subprocess.run(
                    ["wolframscript", "-f", wl_tmp.name],
                    capture_output=True, text=True, timeout=120
                )

                # Cleanup temp files
                for p in [sp_tmp.name, up_tmp.name, wl_tmp.name]:
                    try:
                        os.unlink(p)
                    except Exception:
                        pass

                result = enrich_result.stdout.strip()
                # Filter out "Waiting for ..." progress lines
                result_lines = [l for l in result.split('\n') if not l.startswith('Waiting for')]
                result = '\n'.join(result_lines).strip()

                if "OK" in result:
                    _auto_log(f"  ✓ {seq_id} enriched")
                    with _auto_enrich_lock:
                        _auto_enrich["enriched"] += 1
                    invalidate_cache(seq_id)
                elif "PARSE_FAILED" in result:
                    _auto_log(f"  WARN: Parse failed for {seq_id}")
                    with _auto_enrich_lock:
                        _auto_enrich["errors"] += 1
                elif "LLM_FAILED" in result:
                    _auto_log(f"  ERROR: LLM call failed for {seq_id}")
                    with _auto_enrich_lock:
                        _auto_enrich["errors"] += 1
                else:
                    _auto_log(f"  WARN: WL error for {seq_id}: {result[:100]}")
                    with _auto_enrich_lock:
                        _auto_enrich["errors"] += 1

                # Rate limit
                time.sleep(1)

            except Exception as e:
                _auto_log(f"  ERROR: {seq_id} - {e}")
                with _auto_enrich_lock:
                    _auto_enrich["errors"] += 1

        # Done
        with _auto_enrich_lock:
            _auto_enrich["processed"] = len(targets)
        _auto_log(f"Auto-enrichment complete: {_auto_enrich['enriched']} enriched, {_auto_enrich['errors']} errors")
        # Invalidate dir index
        if dir_name in _dir_indexes:
            del _dir_indexes[dir_name]
            _dir_stats.pop(dir_name, None)

    except Exception as e:
        _auto_log(f"FATAL ERROR: {e}")
    finally:
        with _auto_enrich_lock:
            _auto_enrich["running"] = False
            _auto_enrich["current_id"] = None


@app.post("/api/auto-enrich/start")
def start_auto_enrich(req: AutoEnrichRequest):
    with _auto_enrich_lock:
        if _auto_enrich["running"]:
            raise HTTPException(409, "Auto-enrichment already running")
        _auto_enrich.update({
            "running": True, "dir": req.dir_name, "current_id": None,
            "processed": 0, "total": 0, "enriched": 0, "errors": 0,
            "logs": [], "stop_requested": False,
        })
    t = threading.Thread(target=_auto_enrich_worker, args=(req.dir_name, req.filter), daemon=True)
    t.start()
    return {"status": "started", "dir": req.dir_name}


@app.post("/api/auto-enrich/stop")
def stop_auto_enrich():
    with _auto_enrich_lock:
        _auto_enrich["stop_requested"] = True
    return {"status": "stopping"}


@app.get("/api/auto-enrich/status")
def auto_enrich_status():
    with _auto_enrich_lock:
        return dict(_auto_enrich)


# --- Prompt config ---
DEFAULT_SYSTEM_PROMPT = """You are a Wolfram Language expert that converts existing code into PureFunction expressions.
Your ONLY output is a single raw Wolfram Language Association. No markdown, no code fences, no explanation.
Output format: <|"PureFunction" -> Function[n, ...], "LLMComment" -> "...", "Classification" -> "..."|>

CRITICAL RULES:
- ALWAYS translate the existing Mathematica code if available — do NOT invent your own formula.
- If the Mathematica code defines a[n_] := ..., convert it directly to Function[n, ...].
- If no Mathematica code exists, translate PARI or Java code to Wolfram Language.
- Only derive a formula from scratch as an absolute last resort.
- The PureFunction MUST match the first terms given. If you are unsure, return Missing["NotAvailable"].
- Use ONLY real built-in Wolfram Language functions. Do NOT invent functions."""


DEFAULT_ENRICHMENT_TEMPLATE = """Convert the existing code for this OEIS sequence into a Wolfram PureFunction.

Return a Wolfram Association with four keys:
1. "PureFunction" -> Function[n, ...] that computes a(n), or Missing["NotAvailable"] if impossible
2. "Initialization" -> a string of WL code to evaluate before PureFunction (define helper functions here), or "" if not needed
3. "LLMComment" -> one-line string: what the sequence is and which source code you translated
4. "Classification" -> one of: "Arithmetic", "Combinatorial", "NumberTheoretic", "Algebraic", "Analytic", "Recursive", "Other"

STRATEGY (follow in order):
1. Look at the Mathematica code below. Pick the simplest a[n_] definition and convert it to Function[n, ...].
   - a[n_] := expr  becomes  Function[n, expr]
   - Replace named functions like Fold[...], DivisorSum[...], etc. with equivalent forms.
   - If the code defines helper functions (e.g. h[x_] := ...), put those definitions in "Initialization" as a string.
     Example: "h[x_] := x^2 + 1; g[x_] := h[x] + 3" — then PureFunction can use h[n] and g[n].
2. If no Mathematica code, translate the PARI code to Wolfram Language.
3. If no PARI code, translate the Java implementation.
4. If the code uses external systems (GAP, Magma, database lookups), try to REIMPLEMENT the algorithm in pure WL.
   Put complex helper definitions in "Initialization" and keep the PureFunction clean.
5. Derive from the formula section if code-based approaches fail.
6. Only return Missing["NotAvailable"] if the sequence is truly uncomputable (e.g. requires a database of groups or external data that cannot be generated algorithmically).

IMPORTANT: Do NOT give up just because there is no direct built-in equivalent. Implement the algorithm yourself!
Example: if GAP uses NrPrimitiveGroups(n), write WL code that actually computes it using group theory primitives.
Example: if the code iterates/recurses, implement that iteration in WL using Table, Nest, RecurrenceTable, etc.

VALIDATION: Your Function[n, ...] must produce the first terms shown below when applied to n = offset, offset+1, ...

Available helper functions (pre-loaded, use directly):
- QFBClassNo[d] — class number for discriminant d<0 (PARI qfbclassno)
- IsPrime, Sigma[n]/Sigma[n,k], Moebius, BigOmega, SmallOmega, NumDiv, NumbPart
- Valuation[n,p], Core[n], HammingWeight[n], SumDigits[n]/SumDigits[n,b]
Note: EulerPhi, DivisorSigma, DivisorSum, KroneckerSymbol, MoebiusMu, PrimeOmega, PrimeNu, PartitionsP are WL built-ins.

Return ONLY the raw Association. Example:
<|"PureFunction" -> Function[n, DivisorSigma[0, n]], "Initialization" -> "", "LLMComment" -> "Translated from Mathematica: numdiv(n). Number of divisors.", "Classification" -> "Arithmetic"|>

ID: {{ID}}
Name: {{Name}}
First terms (offset={{Offset}}): {{Sequence}}
Keywords: {{Keywords}}

Formulae:
{{Formulae}}

Comments:
{{Comments}}

Mathematica code (TRANSLATE THIS FIRST):
{{MathematicaCode}}

Other code (PARI, Magma, etc.):
{{OtherCode}}

Java implementation (from joeis):
{{JavaCode}}

Cross-references:
{{CrossReferences}}

Previous verification errors (if any — fix these!):
{{VerificationErrors}}"""


def load_prompt_config() -> dict:
    with open(PROMPT_FILE) as f:
        return json.load(f)


def save_prompt_config(cfg: dict):
    with open(PROMPT_FILE, "w") as f:
        json.dump(cfg, f, indent=2)


@app.get("/api/prompt")
def get_prompt():
    return load_prompt_config()


_last_prompt = ""

@app.get("/api/prompt/last")
def get_last_prompt():
    return {"prompt": _last_prompt}


@app.put("/api/prompt")
def put_prompt(cfg: PromptConfig):
    save_prompt_config(cfg.model_dump())
    return {"status": "ok"}


# --- Static files ---
app.mount("/", StaticFiles(directory=str(Path(__file__).parent / "public"), html=True), name="static")


def main():
    import uvicorn
    uvicorn.run("server:app", host="127.0.0.1", port=8080, reload=True)


if __name__ == "__main__":
    main()
