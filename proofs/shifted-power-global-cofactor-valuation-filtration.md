# Exact global dyadic cofactor valuation filtration and joint relation orders
28 December 2026. These use the exact integer equality of an actual owner and full cofactor, with no small-cofactor assumption. They constrain polynomial-height generic owners' joint polynomial and multiplicative profiles; no arbitrary singleton exclusion.

## 1. Polynomial valuation bands, including growing degree
Let b≥2,c≠0 fixed integers, ℓ any prime dividing b but not c, n positive, p coprime to b, h≥2 fixed and Q positive integer with p^h Q=b^n+c. Write G(P,Z)∈Z[P,Z] nonzero, coefficient max H≥1, s=deg_Z G, d=deg_P G, D=d+h s. Expand exactly
       P^(h s) G(P,(c+S)/P^h)=Σ_{j=0}^s A_j(P) S^j.
Here A_j∈Z[P], degree≤D and coefficient magnitude ≤H(s+1)(1+|c|)^s: for a fixed P-exponent at most one term per Z-exponent, binomial coefficients times c-powers bounded by (1+|c|)^s. Thus at p≥1 any nonzero A_j(p) has absolute magnitude≤M=(D+1)H(s+1)(1+|c|)^s p^D. If p>1+H, at least one A_j(p) is nonzero: otherwise G(p,Z) identically zero, and p is a rational root of each nonzero coefficient polynomial of G when viewed in Z, contrary to Cauchy root bound 1+H. Let t_p be least index with A_t_p(p)≠0. If
        n v_ℓ(b) > log_ℓ M,
then exact evaluation at S=b^n has first term valuation t_p n v_ℓ(b)+v_ℓ(A_t_p(p)) strictly below every subsequent nonzero term, since 0≤v_ℓ(A_t_p(p))≤log_ℓ M. The denominator P^(h s) is an ℓ-unit at p. Therefore
       G(p,Q)≠0,
       v_ℓ(G(p,Q))=t_p n v_ℓ(b)+v_ℓ(A_t_p(p)),
       0≤v_ℓ(A_t_p(p))≤log_ℓ M.
This exact filtration works even when degrees grow, with explicit coefficient dependence. In particular for polynomial-height p, integer coefficient height H≤p−2, degrees d,s=o(n/log n), all nonzero joint polynomial values exist in narrow valuation bands near integer multiples of n. Archimedean magnitude alone excludes G(p,Q)=0 in this regime, but not the exact ℓ-adic valuation.

Let t least index with A_t nonzero as polynomial. If p>1+H(s+1)(1+|c|)^s, Cauchy gives t_p=t, so band index is independent of actual p: it equals exact multiplicity of P^h Z−c in G over Q[P,Z]. Indeed localization at P identifies S=P^h Z−c and substitution above; P^h Z−c is irreducible primitive linear in Z (since c nonzero), coprime to P. Divisibility multiplicity does not change upon inverting P. Consequently among such polynomials, for n above explicit threshold, G(p,Q) divisible ℓ^(n v_ℓ b) if and only if P^h Z−c divides G. More generally the exact band detects higher multiplicities of that surface. For rational G, multiply by a common denominator and subtract its ℓ-valuation from result; coefficient bound H here is for the resulting integer polynomial. This gives an explicit pointwise obstruction to any OTHER bounded-degree/high-dyadic-precision algebraic relation on the true cofactor, in the middle owner range, no assumed graph.

## 2. Strong joint multiplicative pruning at every actual +3 square owner
Take b=2,c=3,p>3 prime, actual p^h Q=2^n+3, n≥3, h≥2. For any integers u,v,w put
       U=Q^u p^v 3^w,
       a=v−hu, d=w+u,
       U=p^a3^d (1+2^n/3)^u.
If (a,d)=(0,0) and u≠0, LTE gives exact v₂(U−1)=n+v₂(u) because 1+2^n/3 is a rational 2-adic unit congruent1 mod4. If all u,v,w vanish U=1.

For (a,d) nonzero, use Kunrui Yu, p-adic logarithmic forms and group varieties II, Acta Arith. 89 (1999), Theorem 1, primary https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf . Its bound for local units at fixed 2, fixed number of logs and field degree is v₂(p^a3^d−1)≤C log p log(2+max(|a|,|d|)), for an absolute effective constant C. One can take fixed field Q(ζ3) if required by the formulation; its 2-adic ramification index1 and degree2, so the same rational valuation. Heights h(p)=log p,h(3)=log3; single zero exponent case is elementary LTE. Nonzero form guaranteed by multiplicative independence of distinct rational primes p,3. No dependence on p beyond height because local place is FIXED 2. Define L=C log p log(4+2 max(|a|,|d|)), enlarge C so L also bounds valuation for doubled exponents. If L<n, the factor (1+2^n/3)^u is congruent1 mod2^n, so exact
       v₂(U−1)=v₂(p^a3^d−1)≤L
and likewise v₂(U²−1)≤L. In particular for polynomial-size actual p, all nonresonant exponents bounded exp(c n/log p) for sufficiently small effective absolute c (fixed h; absorb additive h and constants) give v₂(U−1)<n. A short relation U≡1 mod2^n must be exactly (u,hu,−u) in this range, and its depth at every higher modulus is precisely n+v₂(u).

For every modulus 2^m,m≥n, same nonresonant U has order at least 2^(m−L) (interpret integer ceilings as necessary), by LTE of U²−1 for odd rational units. With polynomially bounded p and exponents this yields 2^(m−O(log² n)) uniformly at ALL m≥n, not merely n. When h even, Q≡3 mod8 because p^h≡1 and 2^n≡0 mod8; hence v₂(Q²−1)=3 and ord_(2^m)Q=2^(m−2) for every m≥3, the maximal possible order. These statements exact and actual, but cyclic unit groups admit much longer relations, and no contradiction to an isolated p² contact follows.

## 3. Counting barrier: pigeonhole does not supply a relation in the filtration regime
Specialize b=2,c=3,h≥2. For boxes degrees a in P and s in Z, integer coefficients in {0,...,H} with 1≤H≤p−2, there are (H+1)^((a+1)(s+1)) polynomials. The elementary pigeonhole criterion for a guaranteed nonzero relation with coefficient magnitude≤H is that this number exceed the range cardinality 1+H Σ_{i=0}^aΣ_{j=0}^s p^i Q^j, which is at least H p^a Q^s. In the filtration regime 2^n>M=(a+hs+1)H(s+1)4^s p^(a+hs), the actual identity gives
 Q=(2^n+3)/p^h > (a+hs+1)H(s+1)4^s p^[a+h(s−1)].
For s≥1, H p^a Q^s > H^(s+1) p^[a(s+1)+h s(s−1)] [(a+hs+1)(s+1)4^s]^s.
Meanwhile H+1≤p and H+1≤2H give
 (H+1)^((a+1)(s+1)) ≤ p^[a(s+1)] (2H)^(s+1).
Since the constant factor in the lower bound on H p^a Q^s exceeds 2^(s+1) even at s=1, the pigeonhole sufficient criterion cannot hold within the filtration condition. If s=0, polynomial values in p with digits between0 and H<p are already unique by ordinary base-p expansion. Thus the elementary counting/Siegel pigeonhole threshold does not force a relation in the degree/height region excluded by the filtration: the extra Q magnitude precisely pays for all slots. Asymptotically s large gives required a log p roughly n log2, colliding with the filtration upper bound (a+h s)log p+logH+O(s+log(a+hs))<n log2. No generic contradiction follows from mere coefficient counting.