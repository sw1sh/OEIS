# A000191: Generalized Tangent Numbers d(3,n)

## Sequence
- **Name**: Generalized tangent numbers d(3,n)
- **Offset**: 0
- **First terms**: 2, 46, 3362, 515086, 135274562

## Formula (Verified)
```mathematica
a(n) = (-1)^(n+1) * 6^(2n+1) * EulerE[2n+1, 1/6]
```

### Alternative (E.g.f.)
```mathematica
a(n) = (2n+1)! * [x^(2n+1)] (2*Sin[t])/(2*Cos[2t]-1)
```

## Source
- Peter Luschny, Nov 26 2020 (EulerE formula)
- Peter Luschny, Oct 17 2020 (e.g.f.)
- Shanks, "Generalized Euler and class numbers", Math. Comp. 21 (1967)

## Verification
Both formulas produce identical values matching the sequence data through all 5 test terms.
