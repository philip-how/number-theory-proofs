# Primitive-prime cutoffs in dyadic cyclotomic layers

**Conditional on Dedekind GRH for the explicit fields below.** Fix \(s\ge0\), and let \(r\) run over primes. The lower relative density of rows whose dyadic cyclotomic layer \(\Phi_{2^{s+1}r}(2)\) has no primitive prime \(p\le r^{1+\delta}\) is at least
\[
  1-A_s\log\!\left(\frac{1+\delta}{1-3\delta}\right),
  \qquad
  A_s=\begin{cases}2&s=1,\\1&s\ne1.\end{cases}
\]
This is positive for \(\delta<(\exp(1/A_s)-1)/(1+3\exp(1/A_s))\), approximately 0.188 when \(s\ne1\) and 0.109 when \(s=1\). Simultaneously for **all** colors \(u\ge0\), the lower relative density with no prime \(p\le r\exp(\kappa\sqrt{\log r})\) of order \(2^u r\) is at least \(1-2\kappa^2/\log2\). These statements include actual Wieferich primes in the stated ranges, but do not control larger factors or settle fixed-shift squarefreeness.

The underlying Kummer/Selberg method is due to Murata–Pomerance, [On the largest prime factor of a Mersenne number](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf), Lemmas 2–5 and Theorem 3; their Theorem 3 already gives the O(ε) exception estimate for the least factor in the prime-exponent Mersenne case. The additions here are the explicit 2-adic coefficients for plus, the cancellation of local sieve factors in the density constants, and a simultaneous estimate uniform in all dyadic colors. Do not claim novelty for the general cutoff technique or the corresponding minus-order method. Warren–Bray [1967](https://msp.org/pjm/1967/22-3/pjm-v22-n3-p15-s.pdf) already explain the Fermat/Mersenne-to-Wieferich criterion.

## Algebra and uniform prime counting

For m|M write K(M,m)=Q(ζ_M,2^(1/m)). Degree is φ(M)m/e(M,m), with e=2 precisely when m even and 8|M and e=1 otherwise. Indeed automorphisms over Q(ζ_M) take α=2^(1/m) to mth-root multiples. If there are t such automorphisms, α^t is in the cyclotomic field. For m/t≥3 the real pure radical field of degree m/t (Eisenstein at 2) is nonnormal and cannot lie in an abelian extension. The m/t=2 alternative is equivalent to sqrt(2) in the cyclotomic field, i.e. 8|M (its conductor is 8). Intersecting cyclotomic fields with Q(ζ_8) is another way to check the conductor assertion.

For p unramified, p completely splits iff p≡1 mod M and 2^((p−1)/m)=1 mod p. This follows since all mth roots of unity lie in F_p when p≡1 mod M, and x^m−2 has one (hence all) roots in F_p iff 2^((p−1)/m)=1. All extensions K(M,m)/Q are Galois. The root discriminant has log at most O(log(2Mm)): use the compositum root-discriminant bound and apply cyclotomic discriminants and the discriminant of x^m−2. The same bound follows from the relative discriminant of the minimal factor over Q(ζ_M): its discriminant ideal divides the discriminant ideal of x^m−2 (the complementary monic factor is integral and adjoining the resultant square gives the full discriminant); divide by t≥m/2 in the tower discriminant formula. Thus even without the compositum discriminant citation the bound follows with absolute constant.

The GRH prime-ideal theorem gives, uniformly for Y≥2,
π_split(Y;K)=Li(Y)/[K:Q]+O(√Y log²(2MmY)).
For example apply Grenié–Molteni, [On the explicit prime ideal theorem under GRH](https://arxiv.org/abs/1312.4463), to the Chebyshev function, divide by [K:Q], remove prime powers and residue-degree ≥2 terms at an O(√Y log²Y) cost, and remove the finitely ramified p|2M at an O(log(2M) log Y) cost before partial summation. This hypothesis concerns only Dedekind zeta functions, with no Artin holomorphy or pair-correlation assumption.

## Exact main densities in fixed dyadic color

Set q=2^(s+1), r∈(X,2X] prime. For a primitive p, write p−1=qkr, k≥1. Let d be odd and squarefree. In the interval (qkX+1,2qkX+1], p producing an integer r divisible by d, odd r and ord_p(2) dividing qr but not qr/2 is counted by inclusion-exclusion:

  split K(qkd,k)
  − split K(2qkd,k)
  − split K(qkd,2k)
  + split K(2qkd,2k).

All four radical indices divide the stated conductors. The first test is p≡1 mod qkd plus 2^(qr)=1 mod p. The second subtracts even r. The third subtracts order dividing qr/2. The last adds the intersection back. This counts a superset of actual primitive p when treating general r, which suffices. The union is exact for the defining three filters, before imposing that r is prime.

Because d is odd, all four e(M,m) terms are independent of d: the four Chebotarev main terms share the common multiplier g(d)=φ(qk)/φ(qkd), multiplicative on squarefree odd d, with g(ℓ)=1/(ℓ−1) if ℓ∤qk and 1/ℓ otherwise. The prime-count remainder is O_q(√(kX) log²X), uniformly for k,d bounded by fixed powers of X. The main density at d=1, multiplying Li(2qkX+1)−Li(qkX+1)≤qkX/log X, is at most (X/log X) b_q(k)/φ(k), where the exact algebraic coefficient table is:

| q | k odd | v2(k)=1 | v2(k)≥2 |
|---|---:|---:|---:|
| 2 | 1/2 | 0 | 1/2 |
| 4 | 1 | 1/2 | 1/2 |
| ≥8 | 0 | 1/2 | 1/2 |

To reproduce the table, let v=v2(qk), e_j(m)=2 if m even and v+j≥3, else 1. At d=1, qk times the inclusion-exclusion reciprocal degree is
(q/φ(qk)) [ e_0(k)−e_1(k)/2−e_0(2k)/2+e_1(2k)/4 ] .
The prefactor q/φ(qk) equals 2/φ(k) for odd k and 1/φ(k) for even k, since q≥2. When the coefficient vanishes the sets are in fact empty (not needed).

## Elementary form of the Selberg bound and constants

Sift odd squarefree d<z=X^θ. Put h(d)=∏_{ℓ|d}g(ℓ)/(1−g(ℓ)), G(z)=∑_{d<z,odd sqf}h(d). The standard Selberg square-form weights λ_d satisfy λ_1=1, |λ_d|≤1, and ∑_{a,b<z}λ_a λ_b g([a,b])=1/G(z). For completeness diagonalize:
  g([a,b])=g(a)g(b)∑_{t|(a,b)} 1/h(t).
Set u_t=∑_{d<z:t|d}λ_d g(d). The quadratic form becomes ∑ u_t²/h(t), and Möbius inversion gives ∑ μ(t)u_t=λ_1=1. Take u_t=μ(t)h(t)/G. Inverting gives
  λ_d=μ(d)∏_{ℓ|d}(1−g(ℓ))^(−1) · G_d(z/d)/G(z),
with G_d over t coprime to d. All products et with e|d, t<z/d and (t,d)=1 are distinct and <z, proving |λ_d|≤1. An integer r prime >z contributes 1 to the square of this divisor-weight sum, so expanding and bounding the absolute prime-count errors yields
  #candidate p at fixed k ≤ (X/log X) b_q(k)/(φ(k)G(z)) + O_q(z²√(kX)log²X).
Since g(ℓ)≥1/ℓ, G(z)≥∑_{d<z,odd sqf}1/d = (4/π²)log z+O(1); density 4/π² follows from μ² or the Euler product. The O(1) is independent of k.

### Averaging the small-prime sieve factors

Write \(C_0=4/\pi^2\). For a fixed finite set \(S\) of odd primes, separate the squarefree \(S\)-part of the variable in \(G(z)\), using \(h(d)\ge1/d\) outside \(S\). The logarithmic coefficient of \(\sum 1/d\) for squarefree odd \(d\) coprime to \(\prod_{\ell\in S}\ell\) is \(C_0\prod_{\ell\in S}(1+1/\ell)^{-1}\). It follows that
\[
 G(z)\ge C_0\log z\prod_{\ell\in S} B_{\ell,k}+O_S(1),\quad
 B_{\ell,k}=\begin{cases}
 (1+1/(\ell-2))/(1+1/\ell),&\ell\not\mid k,\\
 (1+1/(\ell-1))/(1+1/\ell),&\ell\mid k.
 \end{cases}
\]
The error is uniform in \(k\) since only divisibility at the fixed set \(S\) appears.

The logarithmic coefficient for
\(\sum_{j\le Y,\ j\ {\rm odd}}(\phi(j)\prod_{\ell\in S}B_{\ell,j})^{-1}\)
is
\[
 D_S=\frac12\prod_{\ell\notin S,\ \ell\ {\rm odd}}
          \left(1+\frac1{\ell(\ell-1)}\right)
          \prod_{\ell\in S}(1-\ell^{-2}).
\]
To verify the coefficient, expand \(j/\phi(j)=\sum_{d\mid j}\mu^2(d)/\phi(d)\) after separating the \(S\)-part, then use odd harmonic sums. The error is \(O_S(1)\) by \(\sum_d(\log(2d))/(d\phi(d))<\infty\) and the convergent local geometric sums. At a prime \(\ell\in S\), the two weighted contributions from valuations zero and positive give
\[
(1-1/\ell)B_{\ell,0}^{-1}
 +\frac{1}{\ell-1}B_{\ell,1}^{-1}
 =\frac{(\ell-2)(\ell+1)}{\ell^2}+\frac{\ell+1}{\ell^2}
 =1-\ell^{-2}.
\]
Here \(B_{\ell,0}\) and \(B_{\ell,1}\) denote the nondividing and dividing cases. For \(\ell\notin S\), both \(B\)'s are 1 and the resulting local factor is \(1+1/[\ell(\ell-1)]\). As \(S\) exhausts the odd primes, \(D_S\to C_0\).

For \(k=2^a j\) with \(j\) odd, \(B_{\ell,k}=B_{\ell,j}\). The table and \(1/\phi(2^a)=2^{1-a}\) for \(a\ge1\) therefore give logarithmic coefficient \(A_s D_S\), where \(A_s=2\) for \(s=1\) and is 1 otherwise, in the corresponding \(b_q(k)\)-weighted sum. Indeed for \(q=2\) the odd \(k\) coefficient is \(1/2\) and the \(a\ge2\) coefficient sum is \(1/2\); for \(q\ge8\) even \(k\) give coefficient 1; for \(q=4\) odd and even give 1 each. The summation errors are \(O_S(1)\) since \(\sum_{a\ge1}a2^{-a}<\infty\).

### Adaptive sieve range

Keep the interval logarithm \(\operatorname{Li}(2qkX+1)-\operatorname{Li}(qkX+1)\le qkX/\log(qkX)\) and take
\[
 z_k=X^{1/4-\eta} k^{-3/4}
\]
for any fixed small \(\eta>0\), uniformly for \(k\le (2X)^\delta\) with \(\delta<1/3\) and \(1/4-\eta-3\delta/4>0\). The sum of the prime-count errors in the Selberg square form is
\[
 O_q\!\left(\sum_{k\le(2X)^\delta}
         z_k^2\sqrt{kX}\log^2 X\right)
 =O_q(X^{1-2\eta}\log^3 X)=o(X/\log X).
\]
For any fixed set \(S\) in the preceding local argument, partial summation using the \(A_s D_S\log Y+O_S(1)\) weighted counting law gives the relative bad density upper bound
\[
 \frac{A_s D_S}{C_0}
 \int_0^\delta \frac{dt}{(1+t)(1/4-\eta-3t/4)},
 \qquad t=\frac{\log k}{\log X}.
\]
Indeed the Selberg main summand has the two logarithms \(\log(qkX)\) and \(\log z_k\); their normalized reciprocals give the displayed weight. The fixed \(q\) in \(\log(qkX)\) and the factor \(2^\delta\) in the cutoff do not affect the limit. First let \(X\to\infty\), then exhaust the odd primes by \(S\) so \(D_S\to C_0\), then let \(\eta\downarrow0\). The integrand becomes
\[
 \frac4{(1+t)(1-3t)}=\frac1{1+t}+\frac3{1-3t},
\]
giving the stated logarithmic constant. For example in colors \(s\ne1\) the clean lower proportion through \(p\le r^{1.16}\) is greater than 19.7%. Dyadic interval bounds give the claimed natural lower relative density by summing dyads.

For fixed s and large odd prime r, all nonseed factors of 2^(2^s r)+1 are primitive, since the order has 2-adic part 2^(s+1) and odd part 1 or r; the odd-part-1 factors are exactly from F_s, and their valuations do not change for r∤F_s by LTE. Primitive p satisfies p>r, and v_p(2^(2^s r)+1)≥2 iff p is base-2 Wieferich, again by LTE/order lifting.

## Simultaneous all-color variant

If ord_p(2)=2^u r for any u≥0 and r odd prime, write p−1=2^v j r with v≥1 and j odd. Then p splits in K(2^v j,j), regardless of u. For odd squarefree d|r, retain odd r by taking split K(2^v jd,j) minus split K(2^(v+1)jd,j). Radical degree is j throughout, and the second field has twice the degree of the first because v≥1. Base main component, after interval weight, is ≤X/(φ(j)log X). The local g(d) and Selberg G bound are the same as above. Use K_X=exp((κ+o(1))√log X) and 2^v j≤K_X for p≤r exp(κ√log r); choosing K_X=exp(κ√log(2X)) suffices. The Chebotarev remainder summed over v,j is at most O(X^(.5+2θ)K_X^(3/2)log²X), since each 2^v j corresponds to one integer k≤K_X, so any fixed θ<1/4 suffices.

The same fixed-\(S\) improvement applies to the odd variable \(j\) in every color. The weighted logarithmic main sum over \(v\) and \(j\) is at most
\[
 D_S\frac{(\log K_X)^2}{2\log2}+O_S(\log K_X),
\]
by summing over \(j\le K_X/2^v\). Hence taking \(X\to\infty\), \(S\) exhausting the odd primes, and \(\theta\uparrow1/4\) gives relative bad density at most \(2\kappa^2/\log2\). For example, at least half of prime \(r\) satisfy the simultaneous cutoff with \(\kappa=\sqrt{\log2}/2\). If \(\log K_X=o(\sqrt{\log X})\), almost all prime rows satisfy it. The case \(u=0\) includes the prime-exponent Mersenne layer and \(u\ge1\) the corresponding plus layers. Larger primes remain unaddressed.

## Remaining high-index Wieferich branch

Assume \(F_s=2^{2^s}+1\) is squarefree. If only finitely many rows \(2^{2^s r}+1\) are squarefree, then every sufficiently large prime \(r\) in the positive-density cleaned set must have an actual base-2 Wieferich divisor \(p>r^{1+\delta}\) of exact order \(2^{s+1}r\), and different \(r\)'s require distinct \(p\)'s. Its residual index is at least a constant (depending on \(s\)) times \(p^{\delta/(1+\delta)}\). In particular, for any fixed
\[
 \beta<\frac{1-\exp(-1/A_s)}4,
\]
finiteness of the Wieferich primes of this color with residual index \(>p^\beta\) would suffice under GRH to give infinitely many entirely squarefree rows. This conclusion uses no hypothesis on the small-index Wieferich primes.

If one additionally assumes the usual qualitative abc inequality, this particular high-index branch under eventual failure would have to satisfy
\[
 \frac{W_{s,\beta}(Y)\log\log Y}{\log Y}\longrightarrow+\infty
\]
where \(W_{s,\beta}\) counts the indicated Wieferich primes at most \(Y\). Indeed abc applied to \(2^{2^s r}+1\) gives \(p=\exp(o(r))\) uniformly over actual square divisors \(p^2\); a square factor lowers the radical by at least \(p\). For each fixed \(\varepsilon>0\), count the cleaned prime \(r\) up to \((\log Y)/\varepsilon\) and then let \(\varepsilon\) tend to zero. These are necessary consequences of eventual failure, not upper bounds or squarefree-infinitude theorems.

## Counting possible primes rather than exponent rows

Under Dedekind GRH for the same explicit cyclotomic–Kummer family, the number of primes \(p\le Y\) such that the odd part of \(\operatorname{ord}_p(2)\) is prime is \(O(Y/\log^2Y)\). This extends the prime-order count in [Murata–Pomerance, Theorem 4](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf) to the union of all dyadic colors.

Write \(\operatorname{ord}_p(2)=2^u r\) with \(r\) odd prime. First discard \(p\) with \(2^{v_2(p-1)}>(\log Y)^3\), which cost \(O(Y/\log^4Y)\) by Brun–Titchmarsh in the progression modulo the least power of two above the threshold. For \(r\le Y^{1/5}\), the remaining primes all divide one of \(2^{2^u r}-1\), and the logarithm of their product over these \(r\) and \(2^u\ll(\log Y)^3\) is \(O(Y^{2/5}(\log Y)^3)\); this already bounds their number. Now assume \(r>Y^{1/5}\). If an odd prime \(j\) with \(\log Y<j\le Y^{1/5}\) divides \(p-1\), then \(j\) divides the residual index and \(p\) splits in \(K(j,j)\). Its degree is \(j(j-1)\). Summing the split-prime estimates gives
\[
 O\!\left(\frac{Y}{\log Y}\sum_{j>\log Y}\frac1{j(j-1)}
        +Y^{7/10}\log^2Y\right)=O(Y/\log^2Y).
\]

For the other primes, let \(m\) be the full \(\log Y\)-smooth part of \(p-1\), and \(m_o\) its odd part. The complementary factor \((p-1)/m\) has no prime divisor at most \(Y^{1/5}\). Also \(m_o\) divides the index. If \(m\le Y^{1/5}\), sieve this complementary factor through \(z=Y^{1/10}\), counting splitting in \(K(md,m_o)\) for the odd squarefree sieve moduli \(d\). Since \(m_o\) is odd, the degree is \(m_o\phi(md)\) and the local \(g(d)\) is exactly of the type above. The Selberg bound at fixed \(m\) has main term \(O(Y/(m_o\phi(m)\log^2Y))\) and error \(O(Y^{7/10}\log^2Y)\); summing gives the claim because \(\sum_m1/(m_o\phi(m))\) converges. For larger smooth \(m\), use \(O(Y/m)\) integers in the progression and the Rankin bound
\[
 \sum_{\substack{m>Y^{1/5}\\P^+(m)\le\log Y}}\frac1m
 \le Y^{-1/10}\prod_{\ell\le\log Y}(1-\ell^{-1/2})^{-1}
 =Y^{-1/10+o(1)}.
\]
This completes the estimate. In particular the reciprocal sum of the **primes \(p\)** in this union is finite. It is not a reciprocal sum over the prime ranks \(r\) and does not handle the outstanding Wieferich branch.
