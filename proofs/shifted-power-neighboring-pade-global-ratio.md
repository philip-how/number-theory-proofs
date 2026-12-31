# Full eventual dyadic perfect-power ratio exclusion by neighboring Padé determinants

Fix integers a≥2, c≠0. The main result (§5) excludes all good odd prime exponents uniformly, completing fixed signed dyadic perfect-power ratio exclusion together with the [previous quadratic theorem](fixed-shift-higher-kernel-eventual-injectivity.md). First we eliminate sequences of rational qth-power ratios
    (a^m+c)/(a^n+c)=(x/y)^q,  m>n, x>y≥1 coprime,
with q an odd prime tending to infinity. More precisely the argument eliminates every such sequence with q→∞ and log q=o(n); the previously proved weighted three-logarithm bound q≪_{a,c}nlog n removes the latter condition. Thus beyond a uniform cutoff, every prime dividing any perfect-power ratio exponent belongs to a finite fixed menu. The proof is for both signs c and arbitrary fixed base a, including gcd(a,c)>1, and has no bound on the later row m.

## 1. Exact neighboring determinant

Let α=−1/q and for integers K≥J≥0 use the Padé polynomials
 Q_{K,J}(z)=Σ_{l=0}^J binom(K+J−l,K) binom(K−α,l) z^l,
 P_{K,J}(z)=Σ_{l=0}^K binom(K+J−l,J) binom(J+α,l) z^l.
By the [asymmetric Padé argument](factorial-growing-prime-ratio-asymmetric-pade.md), Q(1+z)^α−P vanishes through order K+J. Its FIRST residual coefficient is nonzero, which follows directly from the same coefficient extraction: define the full formal series
 Qhat=[w^K](1+w)^(J+α)(1+w+z)^(K−α).
The substitution w→(1+z)w gives Qhat(1+z)^α=P exactly as formal series, not merely to finite order. In the expansion
 [z^l]Qhat=binom(K+J−l,K) binom(K−α,l),
the coefficients with J<l≤K+J vanish, and the first subsequent coefficient, at L=K+J+1, is
 binom(−1,K) binom(K−α,L)=(−1)^K binom(K−α,L)≠0
since α is nonintegral. Hence Q(1+z)^α−P has exact order L.
Write Q'=Q_{K+1,J}, P'=P_{K+1,J}, whose residual order is L+1. Then
 Q'P−QP'=C z^L
for nonzero rational C: it is a polynomial of degree ≤L, vanishes through order L−1, and its order-L coefficient is minus Q'(0) times the nonzero first residual of Q. Both constant terms Q'(0) and lower residual coefficient are nonzero.

Consequently at every nonzero rational z, for any nonzero x,y the two equality relations Q(z)x=P(z)y and Q'(z)x=P'(z)y cannot both hold. This avoids every issue of evaluating Q at negative arguments, even if the degrees grow arbitrarily fast.

As before both pairs have p-integral coefficients and p-integral residual series for p≠q, cleared by q^{K'+ceil(K'/(q−1))} when K'=K+1; all coefficient absolute values are exp(O(K'+J+1)), uniformly in q.

## 2. Exact congruence for any base a

Let c_a=∏_{p|a}p^{v_p(c)} (positive), c_*=c/c_a (signed, coprime to a). Write A_n=a^n/c_a, H=log A_n, z=A_n/c_*=a^n/c. Along a counterexample sequence q→∞ we may assume q exceeds every prime dividing a, hence q≠p and q∤p−1 for p|a. At these primes, x,y are units because for large n,m the valuations of a^n+c and a^m+c equal v_p(c). Since R^q=(1+a^m/c)/(1+z)≡1 mod A_n and q-th powering is an automorphism on every p-power unit group for p|a, R≡1 mod A_n. Thus A_n divides x−y, and x>A_n. Set h=m log a/q and t=h/H. Reduced-ratio valuations give
 log x≤h+O_c(1), log y≤n log a/q+O_c(1)=H/q+O_{a,c}(1),
 t≥1−o(1), m/n=(1+o(1))qt.
No bound on m was used in these estimates.

If m≥(K'+J+1)n for K'=K or K'=K+1, then for all p|a, v_p(a^m/c)≥(K'+J+1)v_p(z). The q-root uniqueness and convergent p-adic binomial expansion imply R≡(1+z)^α modulo A_n^(K'+J+1), place by place. Clearing coefficients and the fixed rational evaluation denominators by
 B_{K'}=|c_*|^{K'} q^{K'+ceil(K'/(q−1))}
gives an integer congruence
 B_{K'}[Q_{K',J}(z)x−P_{K',J}(z)y]≡0 mod A_n^(K'+J+1).
The two archimedean term logarithms are bounded by
 JH+h+O_{a,c}(K' log q+K'+J+1),
 K'H+H/q+O_{a,c}(K' log q+K'+J+1).
The modulus logarithm is exactly (K'+J+1)H. The evaluation at signed z causes no issue because only upper absolute bounds are used.

## 3. Two equalities for every later-row size

On an unbounded t subsequence take δ=1/10, K=ceil((1+δ)t), J=ceil(2δ t). Then for sufficiently large q both K'=K,K+1 satisfy (K'+J+1)n≤m, since K'+J+1≤1.3t+4 and m/n=(1+o(1))qt. The gaps from the modulus to the archimedean terms are at least δh+H−o(h), and 2δh+H−H/q−o(h), respectively, because K'+J=O(t), H~nlog a and log q=o(H). Both congruence integers have absolute size strictly below their moduli, so both are EXACTLY zero. The determinant in §1 gives contradiction.

On a bounded t subsequence take K=J=ceil(2t) (bounded, t≥1−o(1)). Again m/n→∞, so both neighboring degrees admissible. First gap at least (K+1−t)H−o(H)≥H−o(H), second ≥(J+1−1/q)H−o(H), uniform, even for K'=K+1. Both congruence integers vanish exactly, again contradicting the determinant. These two cases cover any counterexample sequence.

## 4. Consequences and scope

For arbitrary fixed a,c the existing weighted rational three-logarithm estimate on every positive perfect-power ratio exponent k is k≪_{a,c}nlog n. The argument applies to each prime q dividing k (replace R by a rational k/q-th power). Hence a sequence with q→∞ contradicts §§1–3; in the coprime setting gcd(a,c)=gcd(k,a)=1, combine the prior exponent-structure theorem to eliminate its growing prime Q entirely. In that setting all sufficiently late ratios can only have exponents k|lcm_{p|a}(p−1). In particular for even dyadic a=2^u and odd k with gcd(a,c)=1 there are none. For any dyadic base and arbitrary c, the prior unrestricted exponent restriction reduces a possible k to a single growing odd prime, so this proof rules out the remaining case for both signs, as also follows directly from §5 and the previous quadratic theorem. These are statements on repetition of canonical higher-power kernels, not full fixed-shift squarefree infinitude.

The same neighboring-pair argument removes the negative-sign extra condition log m≤(.5−ε)log(n!/|c|) from the published factorial growing-prime Padé theorem: choose K,J as in that proof, and use K+1 at the same strict margins; its multiplier condition remains true as m/n→∞. No lower bound for Q(−A) is needed. This yields liminf log m/(q log n)≥1 for both signs, in the stated q→∞, log q=o(nlog n) regime.

## 5. Stronger uniform good-prime theorem, including fixed q

The same proof excludes every odd prime q which is good at all base primes, meaning q∤a and q∤p−1 for every p|a, beyond one cutoff uniform in q. Indeed on a counterexample sequence q is either unbounded (already handled) or fixed after a subsequence. For fixed q≥3 the congruence and arch upper bounds in §2 still hold. Unbounded t uses exactly the degrees K=ceil(1.1t), J=ceil(.2t), and L'≤1.3t+4<q t(1+o(1)). For bounded t, take a subsequence t→t₀≥1. Let K=floor(t₀), J=0, so the neighboring degrees need at most K+2≤t₀+2. If q≥5 or t₀>1 this is strictly less than q t₀, making both congruences valid. The first arch margin for either degree is at least (K+1−t₀+o(1))H>0, the second (1−1/q)H−O(1)>0. Both exact equalities contradict the determinant. The only boundary q=3,t₀=1 has m/n→3. The single degree K=1,J=0 congruence is valid with L=2 and both margins positive, and yields R=1−z/3. For positive z→∞ this is negative, contradictory. For negative z, log R=H+O(1), but the actual ratio satisfies log R=h−H/3+O(1)=(2/3+o(1))H, contradictory. Thus ALL good odd primes are excluded. No gcd(a,c) requirement is used.

It follows that every prime divisor of an odd perfect-power ratio exponent belongs to the fixed finite prime set dividing a·∏_{p|a}(p−1). Under gcd(a,c)=gcd(k,a)=1 the earlier local exponent orientation result further bounds k|lcm_{p|a}(p−1). In particular every fixed dyadic base has no odd-prime perfect-power ratios for either signed c, irrespective of gcd(a,c). To deduce full dyadic perfect-power-ratio exclusion use the separate already proved quadratic ratio theorem (rather than relying on the exponent classification). This strengthens repeated higher-kernel results, not singleton squarefree infinitude.


---

## Local-characteristic addendum to neighboring Padé global ratio separation

The preceding neighboring Padé determinant proof extends to the finite exceptional odd q dividing a. The only needed hypothesis on odd prime q is q∤p−1 for every p|a.

For fixed integers a≥2,c≠0, suppose (a^m+c)/(a^n+c)=R^q with m>n, R=x/y>1 reduced positive, q an odd prime as above. Normalize A_n=a^n/c_a, c_a as in the companion, z=A_n/c_* and H=log A_n, h=m log(a)/q, t=h/H.

If q∤a, the companion already applies. Otherwise fix the odd q|a and let v=v_q(z)=v_q(A_n)→∞. Rational x,y are q-adic units. From the actual ratio, v_q(R^q−1)=v. Reduction mod q gives R≡1 mod q, and LTE then gives v_q(R−1)=v−1. At every other p|a the previous uniqueness argument applies exactly. Therefore x−y is divisible by A_n/q, and t≥1−o(1) as before.

Write ξ=(1+z)^(−1/q) in Q_q by the convergent binomial series. Its lth coefficient has q-adic valuation at least −2l from the generalized binomial denominator q^l l!, hence for v>2 it converges and ξ≡1 mod q. The formal binomial identity yields ξ^q=(1+z)^−1. The difference R^q−ξ^q has q-adic valuation v_q(a^m/c), so LTE applied to R/ξ yields v_q(R−ξ)=v_q(a^m/c)−1.

For the neighboring Padé pair of degrees K'≥J with L'=K'+J+1, every coefficient of Q,P, and the residual series Q(1+z)^(−1/q)−P has q-adic valuation at least −2l at degree l. For Q,P use the explicit binomial formulas; for the residual use convolution, since every summand of degree l is a product of coefficients whose indices sum to l. In particular Q(z),P(z) are q-adically integral at v>2, and the residual value is divisible q-adically to depth at least L'(v−2), due to its exact vanishing through degree L'−1 and the monotone tail bound. When m≥L'n, the local approximation R−ξ has valuation at least L'v−1, since v_q(c)≥0. Thus Q(z)R−P(z) has valuation at least L'(v−2). Multiplication by y and the integer denominator clearing B_{K'} does not decrease this valuation.

Consequently the previously integer-cleared congruence holds modulo the integer A_n^{L'}/q^{2L'}. At every p|a,p≠q the original full local exponent remains available; its residual series has p-integral coefficients and its qth roots are unique. This modulus has logarithm L'H−2L'log q, a loss O(L') as q is fixed. The archimedean margins in companion §5 continue to be positive: for unbounded t, L'=O(t) and the gap ≫tH dominates; bounded t uses fixed degrees and gaps ≫H, including the q=3,t→1 degree (1,0) boundary. Both exact equality contradictions and the q3 one-row size/sign contradiction are unchanged.

Thus for every fixed a,c there is a uniform cutoff beyond which all odd prime perfect-power ratio exponents q with q∤p−1 for every prime p|a are excluded. Uniformity follows from the prior q∤a theorem and finitely many odd q|a. Every prime divisor of an odd ratio exponent must therefore belong to the prime divisors of ∏_{p|a}(p−1) alone, rather than also the prime divisors of a. In particular any base whose prime divisors all have p−1 a power of two has no odd-exponent ratios (both signed shifts, arbitrary gcd(a,c)). This is an actual ratio exclusion, not fixed-shift squarefree infinitude.