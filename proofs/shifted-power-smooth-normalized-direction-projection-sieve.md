# Near-linear smooth normalized-direction order square sieve at all prime heights
AI-assisted partial result, 28 December 2026. Core projection and the weighted refinement were separately checked. This is a density-one-within-selected-valuation-slice construction for **actual integer rows** of a fixed shifted power, including ordinary and common-Wieferich square owners of arbitrary prime height and arbitrary true lifted period. No ERH, ABC, reciprocal-rank summability, or prime-bank sparsity is assumed. It does not prove fixed-shift squarefree infinitude.

## 1. Setup and theorem
Fix integers a≥2, c≠0 and n₀≥2 with A=a^{n₀}+c nonzero and squarefree. Fix an integer L≥1. Write g=a^L and b=−c/a^{n₀}∈Q. The anchor ensures b≠±1 (b=1 gives A=0, b=−1 gives A=2a^{n₀}, not squarefree). Consider actual rows n=n₀+Lt, integer 1≤t≤T. For an odd prime q∤ac whose square divides such a row, write
       D'_q=ord_{q²}(g),    m_q=ord_{q²}(b).
The order m_q is the **normalized target/direction order**, not the base order D'_q; it is independent of t and m_q≥2 because m_q=1 would imply q²|A. We test only these odd primes q∤ac; if q divides c but not a it never divides a row, and if q|a, n₀≥2 and squarefree anchor imply q²∤c, so no such q² divides a later row. For a=2, all possible odd squares are exactly within the tested scope; at 2 the anchor excludes 4|c. Explicit applicable anchors for +1 and +3 are n₀=2 (A=5 or7), and L can be any chosen fixed positive integer.

Let S be a finite nonempty set of primes (auxiliary primes can include 2), and call m S-smooth if every prime divisor belongs to S. We prove that for large T one can choose positive integers v_p (p∈S), all at most 2V, with
       V=O_{a,c,n₀}(loglog T)                    if |S|=1,
       V=O_{a,c,n₀}((log T)^{1−1/|S|})             if |S|≥2 fixed,
such that, putting
       Q=∏_{p∈S}p^{v_p+1},   μ=∏_{p∈S}(p−1)/Q,
at least 0.97 μ T actual integers t≤T with v_p(t)=v_p for every p∈S avoid EVERY square owner whose m_q is S-smooth and m_q≤T/Q. Here Q=T^{o(1)}, μ≥1/Q, so the count is T^{1−o(1)} and target-order cutoff T^{1−o(1)}. The same conclusion holds for growing S={p prime:p≤Y} whenever Y→∞ and π(Y)=o(loglog T), using the refined choice of V in §7. A useful example is Y=(loglog T)√(logloglog T). For any fixed δ>0, §7 also gives Y=η(loglog T)(logloglog T) with sufficiently small fixed η>0, at least 0.97T^{1−δ} rows, and cutoff m≤T^{1−δ}. There is **no restriction on q or on D'_q**, even when either far exceeds T or the true unnormalized lifted period is enormous.

## 2. Exact valuation law and log-height inventory
A square owner q∤ac must satisfy g^t≡b modq². For each possible q, if compatible at all, this is one contact residue class t≡t_q mod D'_q. The exact order relation is
                  m_q = D'_q/gcd(D'_q,t_q)
                      = D'_q/gcd(D'_q,t)
on every actual contact. Fix the support U⊆S of m_q, write u=|U|≥1 and j_p=v_p(m_q)≥1 for p∈U. Necessarily
                  v_p(t)=v_p(D'_q)−j_p=:v_p(q),    p∈U.
Indeed j_p>0 forces v_p(t)<v_p(D'_q), and the gcd formula then gives equality. Thus every q assigns one particular valuation tuple on its nonempty directional sub-support U. For every p∈U at that valuation, the contact condition fixes exactly one residue modulo p^{v_p(q)+j_p}; within valuation-v_p(q) p-adic Haar, the conditional fraction is
                  1/φ(p^{j_p}).
This follows by dividing t by p^{v_p(q)}: it fixes one reduced residue modulo p^{j_p}. The projection to all p∈U therefore costs exactly 1/φ(m_q) in relative Haar mass on the valuation slice; any restrictions on other coordinates can only decrease actual contacts.

For a fixed m≥2, every q with m_q=m has q² dividing the nonzero integer
                 B_m=(-c)^m−a^{n₀m}.
Indeed b^m≡1 modq² and q∤a. The sign is immaterial. Its absolute log size is O_{a,c,n₀}(m), and hence
                 Σ_{q:m_q=m} log q ≤ C₁ m.
This is a sum of distinct prime logs; it holds for all such odd primes, whether compatible or actually occurring. In particular each m-bank is finite. If in addition q can be assigned some valuation tuple in [V,2V]^U, then D'_q≥∏_{p∈U}p^{V+j_p}. Since D'_q divides φ(q²)=q(q−1)<q², we get
                 log q ≥ (1/2)Σ_{p∈U}(V+j_p) log p
                       ≥ (log2)/2 (V+Σ j_p).
Consequently at most C₂ m/(V+Σ j_p) actual compatible q with this m have any assigned tuple in [V,2V]^U. This bound covers all prime heights and uses neither order-distribution theory nor abc.

## 3. Averaging the projected square-contact mass over valuation tuples
For integer V≥1 and a full tuple \mathbf v∈[V,2V]^S, define β(\mathbf v) to be the sum of 1/φ(m_q) over all compatible odd q∤ac with S-smooth 2≤m_q≤T and v_p(q)=v_p for every p in its support U. This is a finite sum, since finitely many m≤T and each m-bank finite. It may overcount overlaps, which is appropriate for an upper bound on loss.
For a fixed support U of size u, each q contributes to precisely one assigned subtuple in [V,2V]^U, independent of the other coordinates. Thus averaging over all full tuples gives, from §2 and m/φ(m)≤2^u,
 \[
 \mathbb E_{\mathbf v}\beta_U(\mathbf v)
 \le {C_2 2^u\over V^u}
       \sum_{\substack{j_p\ge1,\ p\in U\\ \sum j_p\log p\le\log T}}
                {1\over V+\sum j_p}.
 \]
The denominator V^u may replace the exact (V+1)^u harmlessly. Put N=floor(log T/log2). For u=1 the sum is ≤log(1+N/V)≤log(N+1). For u≥2, group by k=Σ j_p≤N. There are at most \(\binom{k-1}{u-1}\le k^{u-1}\) tuples, giving total ≤Σ_{k≤N} k^{u-2}≤N^{u-1}. Hence with s=|S|,
 \[
 \mathbb E \beta
 \le {2C_2s\log(N+1)\over V}
 + {C_2\over N}\sum_{u=2}^s\binom{s}{u}(2N/V)^u.             (B)
 \]
If s=1, pick V=ceil(K log(N+1)) with sufficiently large constant K depending only on a,c,n₀. Then the first term is ≤1/100, and the second absent. If s≥2 choose V=ceil(K N^{1−1/s}). For fixed s, and for the growing support below, eventually 2N/V≥1 and the sum term is bounded by
     (C₂/N)(1+2N/V)^s ≤ (C₂/N)(4N/V)^s ≤ C₂(4/K)^s.
Choose K sufficiently large, fixed in terms of a,c,n₀ alone, to make this ≤1/200 for s≥2. The first term tends to zero for fixed s≥2 and for the growing support, hence average β≤1/100 for large T. There exists a valuation tuple in the box with β≤1/100. This choice concerns actual square-contact banks but is nonconstructive; it does not claim a uniform tuple independent of T.

## 4. Transfer to bounded actual rows, no full-period or prime-height error
Fix a tuple as above, put Q=∏p^{v_p+1}, and R=∏(p−1), so μ=R/Q. The exact valuation slice has R residue classes modulo Q, hence count μT+O(R) of t≤T. For any potentially surviving square-owner q whose m=m_q≤T/Q has support U, if its assigned valuations do not match, it cannot contact any row in the slice. Otherwise form the projection modulus
              M_{q,\mathbf v}
          =∏_{p∈U} p^{v_p+j_p} ∏_{p∈S\U}p^{v_p+1}
          =Q∏_{p∈U}p^{j_p−1} ≤Q m≤T.
The necessary contact projection fixes one residue at each p∈U, and has p−1 options at each p∈S\U to maintain the valuation slice. Thus it is precisely R_U=∏_{p∈S\U}(p−1) possible residue classes modulo M_{q,\mathbf v}, and its unconditional density is
             R_U/M_{q,\mathbf v}=μ/φ(m).
For each class the actual count through T is ≤T/M+1≤2T/M because M≤T. Summing over those R_U classes bounds actual contacts by 2Tμ/φ(m). Crucially this projection ignores the non-S part of D'_q, so the count holds even if the true period D'_q≫T or q itself enormously exceeds the row horizon. Sum over all q from §3 with m≤T/Q and matching assignment (a subset of the β sum). The union of tested square owners costs at most 2Tμβ≤0.02Tμ actual rows. Whole slice count is at least (1−Q/T)Tμ. For Q=T^{o(1)}, this leaves ≥0.97 Tμ rows for all large T, proving the theorem.

## 5. Explicit growing support
Set Y=0.1 loglog T, S all primes≤Y, s=π(Y), for large T. Use the same constant K in V=ceil(K N^{1−1/s}). The elementary bounds π(Y)≤2Y/log Y and Σ_{p≤Y}log p=O(Y) for sufficiently large Y give
             N^{−1/s} ≤ (loglog T)^{−4}
for all sufficiently large T: indeed log N=loglog T+O(1), whereas s≤(0.2+o(1))loglog T/logloglog T. Thus 2N/V→∞, and s log(N+1)/V→0 (V≥K√N for s≥2). Formula (B) proves existence of the required low β tuple uniformly for growing S. Furthermore
           log Q ≤ (2V+1) Σ_{p≤Y}log p
                 ≪ K N N^{−1/s} Y = o(log T).
Consequently Q=T^{o(1)} and the projection transfer applies unchanged; R may also grow but relative slice floor error is Q/T, still o(1). This proves the growing-prime-support claim explicitly. More generally the proof works whenever s≥2, 2N/V≥1 eventually, s log N/V→0, and \(N^{-1/s}\sum_{p∈S}\log p=o(1)\), with the same V and constants (S may vary with T).

## 6. Direct eventual-nonsquarefree implication and limitation
If every sufficiently large a^n+c is nonsquarefree, and additionally at least one of the following holds: a is even, L is even, 2∈S, or c is even with a odd (so the prime 2 cannot be a square owner in these selected rows), then every selected row above (outside O(1) initial indices) must possess an odd square owner q whose normalized direction order mod q² either exceeds T/Q=T^{1−o(1)} or contains a prime exceeding Y in the growing support version. This gives T^{1−o(1)} real actual rows with no small smooth target-order obstruction, even at enormous q and enormous true periods. In the fixed-support version the corresponding alternative is a prime outside S or a target order >T/Q. If a,c,L are odd and 2∉S, the proof only screens the stated odd square owners; a later row might have 4 dividing its value, and this eventual-bad implication is not asserted there. These are necessary arithmetic restrictions on any eventual-bad cover, not a proof that the remaining owner bank is sparse. The anchor assumption is used to exclude m_q=1 and the constant base-prime conditions, not to enforce any rank-separation or probability property. There is no assertion for a target with no genuine squarefree anchor.

## 7. Sharper growing support via weighted simplex integration
The crude count in §3 loses a factorial and all individual prime logarithms. Recovering them extends the smoothness cutoff considerably. Write \(\Lambda=\log T\), let S consist of all primes ≤Y with Y→∞, and s=π(Y). Retain the same valuation slice construction. For a support U of size u≥2, use the sharper log lower bound \(\log q\ge\frac12\sum_{p\in U}(V+j_p)\log p\), then drop the V term only in this bound, not in the averaging over v. The weighted sum of target-order tuples is bounded by
 \[
 \sum_{\substack{j_p\ge1\\\sum j_p\log p\le\Lambda}}
           \frac1{\sum j_p\log p}
 \le\int_{\substack{x_p\ge0\\\sum x_p\log p\le\Lambda}}
            \frac{\prod_p dx_p}{\sum x_p\log p}
 =\frac{\Lambda^{u-1}}{(u-1)!(u-1)\prod_{p\in U}\log p}.
 \]
The inequality follows by integrating over disjoint unit boxes \(\prod[j_p-1,j_p]\) contained in the simplex; the integrand is at least the summand on its corresponding box. The integral is finite for u≥2, and the change of variables y_p=x_p logp followed by simplex shell integration gives its exact value.

Set \(\alpha_p=p/((p-1)\log p)\), and let e_u(\alpha) be the u-th elementary symmetric polynomial over S. Since m/φ(m)=∏_{p∈U}p/(p−1), equation (B) improves to
 \[
 \mathbb E\beta\ \le\ O_{a,c,n_0}(s\log(\Lambda+1)/V)
  + \frac{C_3}{\Lambda}
        \sum_{u=2}^s \frac{(\Lambda/V)^u e_u(\alpha)}{(u-1)!}.
                                                               \tag{B'}
 \]
For u=1 use the elementary harmonic bound from §3 and bounded α_p; the factor u−1 in the denominator of the integral has been dropped for u≥2.

By the prime number theorem, \(\prod_{p\le Y}\alpha_p\le(C_4/\log Y)^s\) for some absolute constant C₄ and all large Y. Explicitly, for p>√Y each α_p≤4/logY, while α_p≤2/log2 always; the number of p≤√Y is o(s/loglogY), so the factor from this smaller group is \(e^{o(s)}\) relative to (4/logY)^s. Also every 1/α_p≤logY. Put \(x=\Lambda/V\). Writing \(T_u=x^u e_u(\alpha)/(u-1)!\) and expressing each \(e_{s-j}\) through the complementary reciprocal elementary symmetric polynomial gives
 \[
 \frac{T_{s-j}}{T_s}
 \le \frac{(s^2\log Y/x)^j}{j!},\qquad 0\le j\le s-2.
 \]
Indeed \(e_{s-j}=(\prod\alpha_p)e_j(1/\alpha_p)\le(\prod\alpha_p)(s\log Y)^j/j!\), and (s−1)!/(s−j−1)!≤s^j. Thus the whole sum in (B') is at most \(T_s\exp(s^2\log Y/x)\).

Choose
                   V=ceil(K Λ^{1−1/s}/(s log Y)),
with fixed sufficiently large K depending only on a,c,n₀. Suppose s→∞ and s=o(logΛ). Then V→∞, and V≤2KΛ^{1−1/s}/(s logY) for large T. Using the product estimate and (s−1)!≥(s/e)^s/s,
 \[
 \frac{T_s}{\Lambda}\le s(C_4 e/K)^s,\qquad
 \frac{s^2\log Y}{x}\le 2K s\,\Lambda^{-1/s}=o(s).
 \]
For K>2C₄e these bounds make the second term in (B') tend to zero. The u=1 term also tends to zero since V≥Λ^{1−o(1)}/(s logY) and s=o(logΛ). Therefore there is a tuple β≤1/100. By PNT, Y/(s logY)→1, and
           log Q≤O(VY)≪_{a,c,n₀}Λ·Λ^{-1/s}=o(Λ)
because s=o(logΛ). Thus Q=T^{o(1)}, and all conclusions of §4 hold.

This extends the smooth prime support to **every Y→∞ with π(Y)=o(loglog T)**. In particular one may take
             Y = (\log\log T)(\log\log\log T)/f(T)
for any f(T)→∞ slowly enough that Y→∞ (by PNT, s=o(loglog T)). A representative choice is \(Y=(\log\log T)\sqrt{\log\log\log T}\), larger than §5's constant multiple of loglog T.

There is also a trade-off for supports of positive order loglog T. Given any fixed δ>0, choose a sufficiently small fixed η>0 depending on δ,a,c,n₀, and put \(Y=\eta(\log\log T)(\log\log\log T)\). Then s∼η logΛ, and Λ^{−1/s}→exp(−1/η). With K fixed as above, choose η so the exponential correction factor \(\exp(2K s\Lambda^{-1/s})\) still leaves the top term \(s(C_4 e/K)^s\) decaying exponentially, and so the bound logQ≤C_5KΛΛ^{-1/s}<δΛ for all large T. This is possible since exp(−1/η)→0. The u=1 term again tends to zero, giving β≤1/100 and Q≤T^δ. The actual projection sieve therefore retains at least 0.97 T^{1−δ} rows (since μ≥1/Q) and screens all Y-smooth normalized square-owner direction orders m≤T^{1−δ}, with no prime-height or true-period cutoff. This explicit trade-off is independent of GRH, abc, and bank-counting hypotheses.
## 8. Polynomial-logarithmic support cutoff for bounded number of direction prime factors
For a fixed integer u₀≥1, refine the tested set to those m_q whose primes lie in S={p≤Y} and whose number of distinct prime factors is at most u₀. The exponents of those prime factors remain completely unrestricted. Then the coarse average (B) applies with its sum truncated at u=u₀ (or smaller if s<u₀). For u₀≥2 choose
                   V=ceil(K s N^{1−1/u₀}),    N=floor(log T/log2).
Using \(\binom{s}{u}\le s^u\), its u≥2 terms are bounded above by
                 C₂ \sum_{u=2}^{u₀} (2/K)^u N^{u/u₀−1}.
All terms with u<u₀ tend to zero, and the top one can be made ≤1/200 by K sufficiently large in terms a,c,n₀,u₀. The u=1 term \(2C₂s\log(N+1)/V\) also tends to zero. For u₀=1 take \(V=\lceil K s\log(N+1)\rceil\), which bounds the sole term by 2C₂/K. Thus for either case a tuple β≤1/100 exists.

Take any fixed 0<ε<1/(2u₀) and \(Y=(\log T)^{1/(2u₀)-\epsilon}\), which grows polynomially in log T rather than merely iterated logs. Then s≤Y and the Chebyshev bound Σ_{p≤Y}logp=O(Y) give, for u₀≥2,
              log Q ≪ VY ≪ K Y² N^{1−1/u₀} = o(log T),
and for u₀=1,
              log Q ≪ K Y² log(N+1) = o(log T).
Consequently Q=T^{o(1)}, and the same projection transfer retains ≥0.97 μT≥T^{1−o(1)} actual rows that screen every square-owner normalized direction m≤T/Q=T^{1−o(1)} with at most u₀ distinct prime factors, all ≤Y. This includes arbitrary prime powers of primes ≤(log T)^{1/2−ε} when u₀=1, not merely small prime-power orders. All owner heights and true periods are still allowed. Under eventual nonsquarefreeness (with the prime-2 scope as in §6), these rows require direction orders larger than T/Q, or a prime factor >Y, or more than u₀ distinct prime factors. For general u₀ this is an alternate trade-off to §7's unbounded support-count screen.

### Weighted unequal-box improvement to §8
One can gain additional logarithmic factors in Y by using different valuation box lengths. In the average over tuples v_p∈[V_p,2V_p], the proof of §7 instead yields
 \[
 \mathbb E\beta_U\ll_{a,c,n_0}
       {\Lambda^{u-1}\over (u-1)!}\prod_{p\in U}{\alpha_p\over V_p}
 \quad (u\ge2),
 \qquad
 \mathbb E\beta_{\{p\}}\ll_{a,c,n_0}{\alpha_p\log(\Lambda+1)\over V_p},
 \]
where \(\Lambda=\log T\), \(\alpha_p=p/((p-1)\log p)\). Indeed q is assigned one tuple on U, giving denominator \(\prod V_p\); the same simplex integral applies for u≥2, and the harmonic sum for u=1. For u₀≥2 take
               V_p=ceil(K s Λ^{1−1/u₀}/log p).
Then \(\alpha_p/V_p\le2/(K s\Lambda^{1-1/u_0})\), so summing over supports u≤u₀ costs at most \(O_{a,c,n_0}(\sum_{u=2}^{u_0}(2/K)^u\Lambda^{u/u_0-1})\), plus \(O(\log(\Lambda+1)/(K\Lambda^{1-1/u_0}))\) for singleton supports. For u₀=1 take \(V_p=\lceil K s\log(\Lambda+1)/\log p\rceil\), giving sum of singleton terms O(1/K). Thus suitable K again gives β≤1/100. The modulus cost is now
     log Q ≪ K s² Λ^{1−1/u₀} + Y       (u₀≥2),
     log Q ≪ K s² log(Λ+1) + Y       (u₀=1),
using Σ_{p≤Y}logp=O(Y). Hence for u₀≥2 we can take any \(Y=o(\Lambda^{1/(2u_0)}\log\Lambda)\), and for u₀=1 any \(Y=o(\sqrt{\Lambda\log\Lambda})\), since PNT gives respectively \(s=o(\Lambda^{1/(2u_0)})\) and \(s=o(\sqrt{\Lambda/\log\Lambda})\). They ensure Q=T^{o(1)}, so the same actual projection count applies unchanged. This slightly improves the polynomial-log cutoff of §8 while retaining its full direction prime-power exponent freedom.
