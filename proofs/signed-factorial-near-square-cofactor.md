# Pointwise signed factorial near-square cofactor exclusion

AI-assisted proof note. The pointwise prime-valuation input is Ma Yicen's theorem, not a new valuation-equidistribution claim. The conclusion excludes a specific cofactor profile, not arbitrary square factors of shifted factorials.

**Theorem.** Fix a positive integer c=c₀a², where c₀ is squarefree, a sign σ∈{−1,+1}, and 0<δ≤1/2. Let F=n!=K V² with K positive squarefree. For all sufficiently large n there are no positive integers z,t and integer d satisfying
```
F + σc = z²(K t² + d),   z>a,   t≥F^δ,   |d|≤t^(δ/2).
```
The result is unconditional, with no input from abc. It uses the existing elementary Pell reduction and analytic prime exponential sums through Ma's result.

## 1. Signed orbit reduction

Set X=K V, u=K t, B=Kd, b=|B|, D=u²+B and N=−σ Kc. The norm equation is X²−D z²=N. For n large, K contains a Bertrand prime p∈(n/2,n], p>c; hence d=0 impossible (K would divide c), and if σ=−1 then N=Kc is not a square since v_p(N)=1. The size assumptions and logK=O(n)=o(logF) ensure b≤u²/2, u>20b|N| b^{2J}, with J=ceil(q/2) and q the normalization count in the prior Pell reduction. Indeed the same estimates as Section 5 of the positive factorial proof hold unchanged: log b/logu≤δ/2+o(1), log α=(1/2+o(1))logF for α=X+z√D, q≤1/[2δ(1−δ/4)]+o(1), 2J≤q+1, and the exponent bound log(b|N|b^{2J})/logu≤1/[4(1−δ/4)]+δ+o(1)<1.

Use the elementary Pell reduction [shifted-dyadic-actual-near-square-cofactor-pell.md §2](https://github.com/philip-how/number-theory-proofs/blob/dd2b11ac0e7a1f3a75a842e74f991ab97bc70484/proofs/shifted-dyadic-actual-near-square-cofactor-pell.md). Write λ=u+√D, E=λ²/b, L=λ/√b. Its normalized element α_* has 1≤α_*/√|N_*|<L, norm N_*=N for q even and −BN for q odd. The two possible forms are rational α_*=X_*>0, whose norm is a positive rational square, or α_*=Z_*λ, Z_*>0 rational. The latter is excluded in either sign since its normalized embedding is exactly L. In the q even state, N is either negative (σ=+1) or a positive nonsquare integer (σ=−1), so rational form impossible. Thus q=2k+1 odd, and N_*=−BN=σ K² c d must be positive rational square, requiring sign(d)=σ and c/|d| a rational square. With c=c_0 a², this is equivalent to d=σ c_0 R² for some positive integer R. Put s=a/R=√(|N|/b). Reversing the odd normalization yields α=s λ E^k, since α_*=b s and λ²=bE. Let m=2k+1 (bounded in fixed δ), M=Kc, T=s u=aKt/R.
Then s²D=T²+σ M and s²b=M, so
α=M^{−k}(T+√(T²+σ M))^m,
where √D=(R/a)√(T²+σM).

## 2. Signed valuation restriction and orbit elimination

Rational part gives X=M^{−k} P_m^σ(T;M), where
P_m^σ(T;M)=sum_{j=0}^k binom(m,2j) T^{m−2j}(T²+σ M)^j.
The polynomial is odd with integer coefficients, leading 2^{m−1} and last linear coefficient m(σ M)^k. The previous proof's valuation arguments apply in either sign: when a valuation minimum is unique, signs cannot affect it. More explicitly at odd prime ℓ, vℓ(T)<0 makes leading term unique smallest, impossible because M^k X integer; at 2, v₂(T)<−m also impossible, so denominator divides 2^m. At ℓ|K with ℓ∤c and ℓ>m, vℓ(M)=1 and ℓ|X. If vℓ(T)=0 then leading term gives valuation zero; hence vℓ(T)≥1. The linear term has unique minimum because each higher monomial has valuation larger by at least 2vℓ(T)−1>0, giving vℓ(T)=vℓ(X)=(vℓ(F)+1)/2.

The size relation follows from the displayed polynomial. We have T²/M→∞: if T²=O(M) along a subsequence, each term of P_m^σ is O_m(M^(m/2)), and hence X=O_m(M^(1/2)), impossible since log X=(1/2+o(1))log F whereas log M=O_c(n). So P_m^σ(T;M)=(2^(m−1)+o(1))T^m and log T=(1/(2m)+o(1))log F. Here all estimates can be made uniform over the finite degree set allowed by fixed δ. Since the denominator of T divides 2^m, its numerator is divisible by the indicated odd primes to the indicated powers, and
```
log T ≥ (1/2)∑_{p : v_p(F) odd, p>m, p∤2c} v_p(F) log p − O_δ(1).
```
By Ma Yicen, [Weighted equidistribution of factorial prime valuations in fixed power bands, Theorem 1.1](https://arxiv.org/html/2609.37460v1#S1), use residue 1 modulo 2 and the full band 0≤log p/log n≤1. The sum of all odd-valuation mass is (1/2+o(1))log F as n runs through all positive integers. The omitted finitely many primes contribute O_{c,δ}(n)=o(log F). Thus log T≥(1/4+o(1))log F, impossible for any m≥3 in view of the size relation.

For m=1, comparing irrational parts in α=(T+sqrt(T²+σM)) gives z=a/R≤a, again impossible. This completes the proof.

The [elementary concentration argument](factorial-valuation-parity-concentration.md) gives a separate quantitative almost-all result. The proof above uses the stronger pointwise statement because it is needed to eliminate the exceptional rows; no quantitative all-n threshold is asserted.
