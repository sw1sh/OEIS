# A000320: Generalized Tangent Numbers d(5,n)

## Sequence
- **Name**: Generalized tangent numbers d(5,n)
- **Offset**: 1
- **First terms**: 4, 272, 55744, 23750912, 17328937984

## Formula (Verified)
```mathematica
a(n) = (2n-1)! * SeriesCoefficient[Sec[5x]*(Sin[x]+Sin[3x]), {x, 0, 2n-1}]
```

## Source
- Peter Luschny, Nov 21 2021

## Verification
Formula matches all 5 test terms exactly.
