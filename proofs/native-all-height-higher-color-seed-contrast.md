# All-height higher-color seed-contrast character fans on rough affine neighbors

2 January 2027. AI-assisted partial proof. Unlike a prime-representation argument, the present theorem holds for every sufficiently large odd multiplier, with growing displacement. It gives an actual source-depth criterion for external tame characters which vanish on the central base-two subgroup.

**Theorem.** Fix 0<ε<1/3. There exists θ=θ(ε)>0 such that for every sufficiently large odd m, every binary color s≥0, every actual native p of 2^{2^s m}+1, ord_p2=2^{s+1}m, and every integer b≥2 with B=2^{b−1}≤m^{1/3−ε}, the following holds, with no bound on p. Write M=p−1, k=M/(2^{s+1}m), choose a generator g mod p, and define e_j=ind_g F_j, F_j=2^{2^j}+1. For any prime ℓ|k and integer j≥1 with ℓ^j|k, suppose the log contrast e_{s+b}−e_{s+1} has exact ℓ-valuation t<j. Then there are ≫_ε m^θ distinct actual primes q in the neighboring higher-color rows of form
[
  2^{2^{s+1}u}+1,qquad 2^{2^{s+b}v}+1,qquad u+Bv=m,
]
where u,v odd, u,v positive, both of size at least m^{2/3+ε}/constant, such that
* q is fresh from both central signs;
* ord_q2 has binary valuation either s+2 or s+b+1 and odd part d≥m^θ;
* its exact depth on the neighbor is its own first native depth w_q=v_q(2^{ord_q2}−1), and v_ℓ(w_q ind_g q)≤t.

In particular any exact prime-order character χ:F_p^*→μ_ℓ which is trivial on ⟨2⟩ and distinguishes the two Fermat seeds forces many genuinely first-depth sources q with χ(q)≠1 and ℓ∤w_q. A prime-to-ℓ depth need not be one. The bank is constructed independent of p and χ.

## 1. Rough affine bank

Let H=m/(8B). Take odd integer v∈(H,2H]; put u=m−Bv, odd since m odd and B even. Then u∈[3m/4,7m/8), and H≥m^{2/3+ε}/8. The two complementary exponents a=2^{s+1}u and a'=2^{s+b}v have sum 2^{s+1}m; both are strictly between zero and 2n=2^{s+1}m and neither equals n=2^sm, by their different binary colors from n.

Fix R=m^θ, with θ sufficiently small depending on ε. Impose that neither odd multiplier v nor u has any prime factor <R. For odd z, since B invertible modulo z, the forbidden classes are v=0 and v=m/B, coinciding precisely when z|m. Thus dimension-two fundamental lemma with fixed level D=m^{ε/4}, R small enough compared with D, gives sandwiched count S≍ HV_m(R), V_m(R)=∏_{3≤z<R}(1−ν(z)/z)≫(log R)^{-2}. Indeed CRT remainders O(ν(e)) sum O(D logD)=o(HV_m(R)); constants uniform in b,s,m. One reference for the fundamental lemma is Tao–Teräväinen JEMS 2025, Lemma 5.1, https://content.ems.press/assets/public/full-texts/serials/jems/27/4/13625437/online/10.4171-jems-1404.pdf.

For any fixed odd d≥R coprime to all sieved primes, the condition d|u or d|v defines one residue class of v mod d. If d≤√H, apply upper sieve on that progression, length O(H/d), same V_m(R), since d invertible mod every sieved prime. The same level D gives error O(D logD)=o((H/d)V_m(R)) as ε/4<1/3. For d>√H, use raw count O(H/d+1). In either case the fraction of the bank where d divides one of u,v is O(1/R), after choosing θ small enough and using V_m(R)≫log^{-2}m.

## 2. Exact depth cleanup, uniform in higher colors

For a neighbor 2^{2^c z}+1 where c=s+1 or s+b and z=u or v (odd), its prime sources have order A d, A=2^{c+1}, odd d|z. The d=1 factors are those of F_c; their valuation is baseline plus v_q(z) by LTE. Remove pairs with any such q|z. Small q<R already excluded. For seed-rank q≥R, exact order A implies q=1+i A, i≥1 and count O(A/log(2A)), since all divide 2^A−1. Thus reciprocal sum restricted q≥R is O(log(2R)/√R), uniformly A: for A≤√R use count O(√R) and denominator ≥R; for A>√R use distinct progression reciprocal bound O(log(2A)/A). The number q≤m from this fixed rank is O(min(A,m/A))=O(√m); raw progression count O(H/q+1) applies for either multiplier since coefficients are powers of two and q odd. For both colors the total excluded fraction is
O(log²m [log(2R)/√R + √m/H])=o(1).

For nontrivial d>1 we have d≥R by roughness, and q>A d with q≡1 mod A d; hence gcd(q,d)=1. Surplus only when q|z and then qd|z≤m. Count of candidate pairs (d,q) with this necessary bound is at most
 ∑_{d≥R} min(O(A d), O(m/(A d²)))=O(m^{2/3}),
uniform in A (split at (m/A²)^{1/3} if ≥1, else use second bound). Reciprocal sum over all rank-Ad primes for fixed d is O(log(2Ad)/(Ad)) using distinct progression indices and log mass. Thus sum 1/(qd) over all d≥R is O(log(2R)/R) uniformly A. Raw progression count O(H/(qd)+1) works even for d exceeding H, because qd odd and B invertible. Union over both sides gives excluded fraction O(log²m [log(2R)/R + m^{2/3}/H])=o(1) in specified range of b. All remaining rows have only baseline seed powers and genuine native depths in every other factor. All such others have odd rank part d≥R and distinct higher binary colors, so no overlap with either central sign or with the other neighboring row (their 2-adic order valuations differ).

## 3. Contrast transfer

Because a+a'=2n, p-units satisfy (2^a+1)/(2^{a'}+1)≡2^a modp. Taking logs and separating the two seed baselines gives
 ∑_{q nonseed in first row} w_q b_q−∑_{q nonseed in second row} w_q b_q
    ≡ a b_2+e_{s+b}−e_{s+1} mod M,
b_q=ind_g q and gcd(b_2,M)=k. Modulo ℓ^j dividing k the term a b_2 vanishes, leaving contrast nonzero to exact valuation t<j. Some term on left thus has valuation ≤t, and source properties were proved by cleanup. Select such q for each of ≫ S retained pairs; each q occurs on O(S/R) pairs by its fixed odd rank d and §1. At least ≫R distinct sources result. For exact prime-order χ with kernel containing the central group, have ℓ|k and χ(g) primitive ℓth root, so contrast detected by χ means t=0, giving claimed desired witness.

The statement covers every permitted b simultaneously for each m, with uniform constants and independent banks (no need for exceptional-set summation). Taking the subgroup of the cyclic quotient F_p^*/⟨2⟩ generated by the depth-weighted fresh q over all these b, each ratio identity puts every seed contrast in this subgroup. This is a useful structural necessary condition; the seed contrasts are NOT proved to generate the full quotient. Nor is any arbitrary isolated native square owner excluded.
