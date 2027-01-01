# Coindex-specific source mass for actual +3 private prime rows

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* Modest direct rank-population refinement using the genuine primitive target Φ_f(−3), not generic shifted-offset parameters. Explicitly uses POSITIVE base 2 and NEGATIVE target −3; no confusion with signed-base −2 order.

Let r∈(X,LX] odd prime, actual p|2^r+3 (tame or repeated). Suppose r|d=ord_p(2), write d=r f with f=ord_p(−3), h=(p−1)/(r f). p≥r f+1. For each f every such p divides Φ_f(−3), and p,f determine r=d/f uniquely. The exact primitive logmass is at most log|Φ_f(−3)|=φ(f)log3+O(1).

## 1. Exact local source support by actual coindex

Since r odd and 2^r≡−3 modp, quadratic symbols satisfy
    (2/p)=(−3/p)=(p/3).
Also (2/p)=−1 exactly when h odd (d has the full 2-part of p−1), and =+1 when h even. Hence:
- h odd ⇒ p≡2 mod3 ⇒ 3∤r f h, thus 3∤f and 3∤h. Since (2/p)=−1 means p≡3 or5 mod8, v₂(p−1)=1 or2. As r,h odd, v₂(f)∈{1,2}.
- h even ⇒ p≡1 mod3. In particular if 3∤h then 3|f (r>3). Further (2/p)=+1 means p≡1 or7 mod8. If v₂(h)=1, v₂(f)≠1 (either p≡7 gives v₂(f)=0, or p≡1 gives v₂(f)≥2). If v₂(h)=2, p≡7 impossible and v₂(f)≥1. If v₂(h)≥3, no additional 2-adic restriction.
All restrictions concern actual target contact, independent of ordinary/native status or depth.

## 2. Totient-weighted source capacities

For a finite collection of primes, the asymptotic proportion under weight φ(f) among f≤F is the product of local Euler factors at s=2. At ℓ, local sum is 1+1/ℓ, v=0 contributes 1, and v≥1 contributes φ(ℓ^v)/ℓ^(2v); this follows directly from φ(f)=f Σ_{d|f}μ(d)/d and summing the local conditions (or ζ(s−1)/ζ(s)). In particular under φ weight, 3|f has fraction1/4, 3∤f fraction3/4; v₂(f)=1 has fraction1/6, v₂(f)=2 fraction1/12, total1/4, and 2|f fraction1/3. Therefore:
- odd h: actual f in v₂∈{1,2},3∤f, weight fraction3/16; h divisible3 impossible.
- even h, 3∤h, v₂(h)=1: weight fraction at most (1−1/6)*(1/4)=5/24.
- even h, 3∤h, v₂(h)=2: fraction≤1/12.
- even h, 3∤h, v₂(h)≥3: fraction≤1/4.
- even h divisible3: respective 2-adic fractions≤5/6,1/3,1.

For an arbitrary menu of all h NOT divisible6, the union of allowed f lies in
    {v₂(f)∈{1,2}, 3∤f} ∪ {3|f},
with disjoint weight fractions3/16+1/4=7/16. This is uniform even if h grows without restriction in this menu. For the odd h menu the capacity is only3/16, also independent of h size. These capacities are actual primitive source mass, not sieve assumptions about factor distribution.

## 3. Quantitative private row incidence at critical f

Fix C>0. Count original prime rows r∈(X,LX] having at least one actual private p in a coindex menu with allowed f weight fraction θ as above, f≤C sqrt X. For any fixed small δ>0, f≤X^(1/2−δ) contributes o(X/logX) by elementary source budget O(X^(1−2δ)/logX), p≥X. For remaining f, logp≥(3/2−δ)logX. The primitive source logmass over f≤C sqrtX in allowed set is
    (3/π²) θ C² X log3 + o(X).
Hence total original exceptional rows bounded by this mass divided by (3/2−δ)logX, since each p,f identifies r; letting δ↓0 gives relative limsup (prime row count ≍(L−1)X/logX)
    ≤ (2 log3/π²) θ C²/(L−1).
For L=2, odd h menu θ=3/16 gives coefficient ≈0.041743 C². In particular C=4 yields upper ≈0.668, so at least 33% of prime rows have no such odd-coindex actual private owner with f≤4 sqrtX. For h not divisible6 menu θ=7/16 gives coefficient ≈0.0974 C². For C=3, at least about12% relative rows have no such owner. These count even tame contacts, not just squareowners. An unrestricted h divisible6 branch and high f remain.

## Scope

This is a sharper critical source CAPACITY restriction using actual +3 primitive support and actual parity/reciprocity. It does not exclude arbitrary high private owners, does not assert a generic asymptotic distribution of actual f, and does not prove fixed-shift squarefree infinitude. Signed base −2 requires different h/parity and must not inherit these fractions without recalculation.
