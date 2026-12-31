# Exact and compressed prime exponent caps for shifted factorial ratios

**Strongest result:** for all sufficiently large n, uniformly in m>n, every prime q in a rational perfect-power ratio of two values of n!+c satisfies q≤n/2. The partial-modulus digit-sum proof and LTE refinement are below; the earlier intermediate bounds are retained for context.

31 December 2026. Consequence of the smooth-modulus asymmetric Padé and neighboring determinant notes. Actual composite normalized shifted factorial source, no generic singleton exclusion.

Fix signed c≠0. For sufficiently large n let A=n!/|c|, T=A+sgn(c)>0. If T is composite, no ratio (m!+c)/(n!+c)=R^q with m>n, positive rational R, and prime q>n is possible. In particular any genuine exterior repeated owner at n makes T composite, so this caps all prime exponents of any whole-row rational perfect-power ratio by n.

Indeed for p≤n all valuations of n!+c and m!+c equal the fixed valuations of c (for large n). For p>n every positive valuation of n!+c is <n, since v_p(n!+c)≤log(n!+|c|)/log(n+1)<n for large n by Stirling. If q>n, a negative valuation of the ratio would be a negative nonzero multiple of q with magnitude <q, impossible. Thus R=x integer (y=1) and n!+c|m!+c. All primes of T exceed n and do not divide c, because A contains every prime ≤n for large n. They must exceed m too, otherwise divisibility of m! by such a prime contradicts the ratio. Composite T therefore gives m<P_min(T)≤√T. Also q>n means all prime powers of A are good, and our local first residue is x≡1 mod A, so x≥A+1. From q log x=log(m!+c)−log(n!+c)<log m!≤m log m, obtain q<m<√T. Put H=log A, h=log(m!)/q=tH. In particular log q, log m≤(1/2+o(1))H.

If a hypothetical counterexample sequence has q/n bounded, then q→∞ and log q=o(H), and the audited all-sign neighboring Padé theorem gives liminf log m/(q log n)≥1, contradicting log m≤(1/2+o(1))H and q>n. Otherwise pass to a subsequence q/n→∞. Use diagonal Padé K=J=j=ceil(5t) and neighbor K=j+1,J=j. We have (2j+2)n≤m for large n since tn/m≤n logm/(qH)=O(n/q)=o(1) and m/n→∞ (h≥H−O(1)). The exact factorial multiplier and CRT congruence apply with E=0. In the older coefficient bounds log B≤K(1+1/(q−1))log q+log q≤(1/2+o(1))KH+(1/2+o(1))H. Both arch terms for each pair have logs at most JH+h+logB+O(K+J+1) and KH+logB+O(K+J+1), respectively. The modulus log is (K+J+1)H. With j≥5t, t≥1−o(1), the margins are positive fixed multiples of (j+1)H for both pairs, even after increasing K by 1. Thus both congruence integers vanish. The exact nonzero-monomial cross determinant in the neighboring Padé extension contradicts simultaneous equality at z=sgn(c) A≠0. This completes the uniform cap. No use of coefficient dominance or sign restriction, and no need for log q=o(H) in the unbounded q/n subsequence.


## Universal growing-prime exponent cap

The prior composite-source theorem capped prime q≤n when T=n!/|c|+sgn(c) was composite. Here the exceptional prime-source case is handled with sharper diagonal Padé evaluation. For every fixed signed nonzero integer c, any actual ratio (m!+c)/(n!+c)=R^q, m>n, R positive rational, q prime, satisfies q≤(1+o(1))n uniformly in m, without a compositeness condition. For composite T the earlier exact n cap remains stronger. This allows the compressed factor count bound on all sources.

Proof. A counterexample sequence must have q>(1+ε)n (fixed ε>0), thus q>n. Put A=n!/|c|, H=log A, s=sgn(c), T=A+s. As before negative valuations of the ratio have magnitude <q: primes p≤n have the same fixed valuation of c in both rows, and for p>n one has v_p(n!+c)≤log(n!+|c|)/log(n+1)<n. Thus R=x integer and T divides the later normalized row. Every prime factor of T exceeds m, since otherwise it divides m! but not c. Hence m<T≤A+1. All primes dividing A are good for q, so x≡1 mod A, x≥A+1. Set h=log(m!)/q=tH; then t≥1−o(1). Stirling and log x≥H give qH<log(m!)≤m(log m−1)+O(log m)≤m(H−1+o(1))+O(H), hence q≤A(1−1/(2H)) for large n. In particular λ=log(A/q)≥1/(2H).

If q/n bounded, then log q=o(H), the all-sign neighboring Padé gap gives liminf log m/(q log n)≥1, contradicting log m≤H+o(1) and q>(1+ε)n. Thus pass to q/n→∞. We have m/n→∞ since log(m!)≥q(H−O(1)). Further t≤m log m/(qH)≤(1+o(1))m/q.

If q≤A^(3/4), choose diagonal K=J=j=ceil(12t) and its neighbor K=j+1,J=j. The older general coefficient bounds yield log clearing B≤K(1+1/(q−1))log q+log q≤(3/4+o(1))(K+1)H. The first arch term has logarithm JH+h+logB+O(K+J+1), the second KH+logB+O(K+J+1), versus exact modulus (K+J+1)H. Both margins are positive fixed multiples of (j+1)H for either pair: first at least (j/4−t−O(1))H, and the bounded offset can be read directly as ≥(j/4−t−1/2+o(j))H for the neighbor; second at least (j/4−1/2+o(j))H. Here j≥12t and t≥1−o(1). The multiplier condition (2j+2)n≤m holds since j=O(t), n t/m=O(n/q)=o(1). Both exact congruence integers vanish, contradiction to neighboring determinant.

It remains q>A^(3/4). Take j=ceil(4(t+1)H/λ), K=J=j and neighbor K=j+1,J=j. Since λ≥1/(2H) and t≤(1+o(1))A/q, we have j=O((t+1)H²)=O(A^(1/4)H²), so j²=o(A), j+1<q, and (2j+2)n/m=O(nH²/q)=o(1). Thus factorial multiplier and all-good congruences apply. Their exact denominator clearing is B=q^K, not q^{K+ceil(K/(q−1))}: the binomial denominators q^l l! have q-exponent at most l≤K<q, and no other denominator primes.

We need sharper evaluation bounds at z=sA for these diagonal and neighboring pairs. With α=−1/q, Q's leading coefficient is binom(K+1/q,J), ≤binom(K+1,J)≤(K+1)^2 for J=K or K−1. For 1≤l≤J the backwards coefficient ratio in Q is
 [(K+J−l+1)/(J−l+1)] [l/(K+1/q−l+1)] ≤ (2K+1)K.
Thus the sum of absolute values of its evaluated terms is ≤2(K+1)^2 A^J for large n, by a geometric series since K²=o(A). For P, at l≤J all coefficients are positive, their backwards ratios for 1≤l≤J are
 [(K+J−l+1)/(K−l+1)] [l/(J−1/q−l+1)] ≤ O(K²)
(the final denominator at l=J is ≥1/2). The coefficient at l=J is binom(K,J)binom(J−1/q,J)≤K+1; hence terms through degree J give ≤2(K+1)A^J. For K=J+1, the final degree-J+1 coefficient is binom(J−1/q,J+1), of absolute value ≤1 (indeed ≤1/[q(J+1)]). It contributes at most A^K. Consequently both evaluations satisfy log|Q|≤JH+O(log(K+1)) and log|P|≤KH+O(log(K+1)), interpreted as upper bounds also when a value is zero.

Now both diagonal and neighboring arch term logarithms are ≤JH+h+K log q+O(log(K+1)) and KH+K log q+O(log(K+1)), since y=1. Their modulus logarithms are (K+J+1)H. The first gap is Kλ+(1−t)H−O(log(K+1)), and second gap is Kλ+(J+1−K)H−O(log(K+1))≥Kλ−O(log(K+1)). Our choice gives Kλ≥4(t+1)H. Since log(K+1)≤(1/4+o(1))H and actual evaluation errors here are bounded by log(2(K+1)^2+1), not unspecified multiples of log K, both gaps are positive by fixed H margins. Thus both integer congruences force exact equalities, which cannot coexist by the audited nonzero-monomial neighboring determinant at z=sA≠0.

All counterexample sequences are impossible, proving the asserted q≤(1+o(1))n bound. In particular for every growing-prime ratio, log q=o(H), so the compressed factor count inequality q[Ω(D_q(T))+Ω(u)]≤(1+o(1))n for T=D_q(T)u^q now holds without requiring composite T (the prior proof otherwise unchanged). This does not imply squarefree infinitude.

## Exact n+2 universal prime exponent cap

Fix a signed nonzero integer c. For all sufficiently large n, uniformly over m>n and positive rational R, every prime exponent q in an actual ratio (m!+c)/(n!+c)=R^q satisfies q≤n+2. For composite normalized sources the older exact q≤n cap remains stronger. This refines the independently audited universal asymptotic q≤(1+o(1))n theorem, including prime sources.

Proof by contradiction along q≥n+3. The universal cap gives q/n→1. As in its proof, q>n implies R=x integer, all prime powers of A=n!/|c| are good for q, x≡1 mod A so x≥A+1, and m<T=A+sgn(c)≤A+1. Write H=log A, h=log(m!)/q=tH. The all-sign neighboring Padé gap gives liminf log m/(q log n)≥1; Stirling H=n log n−n+O_c(log n) and q/n→1 imply log m=(1+o(1))H. Consequently m is exponential in H, and by Stirling t=(1+o(1))m/q, so t/n→∞. This controls every ceiling error below at scale 1/n.

Take
 K=ceil((1+11/(10n))t),    J=ceil(6t/(5n)).
For both neighboring pairs (K,J) and (K+1,J), the multiplier condition L n≤m, L=K'+J+1, follows from
 (K+J+2)n/m ≤ (1+23/(10n)+o(1/n)) tn/m.
Here additive ceiling loss is O(1/t)=o(1/n). Stirling with its uniform error gives
 tn/m = (n/q) log(m!)/(m H)
      = (n/q)(log m−1+O(log m/m))/H
      ≤ (n/q)(1−1/H+O(1/(AH))+O(log m/(mH)))
      ≤ n/q
for all sufficiently large n, using m≤A+1 and m→∞. Since q≥n+3, n/q≤n/(n+3)=1−3/n+O(n^−2). Multiplying gives (K+J+2)n/m≤1−7/(10n)+o(1/n)<1.

Thus the two exact all-good factorial Padé congruences modulo A^{K'+J+1} apply. Use the general coefficient bounds of the earlier theorem, with integer denominator B=q^{K'+ceil(K'/(q−1))}, so
 log B ≤ [K'(1+1/(q−1))+1]log q=(1+o(1))t log n,
uniformly for both neighboring pairs because q/n→1 and K'/t→1. The remaining arch coefficient errors O(K'+J+1)=O(t)=o(t log n). The two term logarithms are bounded by
 JH+h+log B+O(t),       K'H+log B+O(t)
(the denominator y is one here). The first strict margin below the modulus is at least
 K'H−h+H−log B−O(t) ≥ (11/10)tH/n−(1+o(1))t log n
 = (1/10+o(1))t log n,
using H/n=(1+o(1))log n. The second margin below the modulus is at least
 (J+1)H−log B−O(t) ≥ (6/5)tH/n−(1+o(1))t log n
 = (1/5+o(1))t log n.
These both tend to infinity, enough to bound the sum of the terms by strictly less than the modulus. Hence both integer congruences force exact equality at z=sgn(c) A. The nonzero neighboring Padé determinant then gives a contradiction.

Therefore q≤n+2 eventually. Prime q is odd when q>n, so at most one of the two values n+1,n+2 can be a prime candidate. This is an exact whole-row rational ratio bound, not an exclusion of isolated square owners.

## Compressed prime factor count bounds

Fix signed c≠0, s=sgn c, normalized source T=n!/|c|+s, H=log(n!/|c|). Suppose actual ratios (m!+c)/(n!+c)=R^q occur with m>n, positive rational R, prime q→∞. Use the universal q≤n+2 cap just proved, and the all-sign neighboring Padé theorem. Factor exactly T=D u^q, D the canonical q-power-free part (positive integer), u positive integer. Write Ω for total prime factor count with multiplicity.

Then along every such sequence
 q[Ω(D)+Ω(u)] ≤ (1+o(1)) n.
Moreover D>1 for sufficiently large n, so the compressed factor count Ω(D)+Ω(u) is at least two on composite rows. This recovers the half-scale cap q≤(1/2+o(1))n, and can be substantially stronger on rows with more compressed factors. No fixed-shift singleton exclusion.

Indeed q≤n+2 implies log q=o(H), and the all-sign Padé theorem gives log m≥(1−o(1)) q log n. All primes dividing T exceed n and do not divide c, since n!/|c| is divisible by every prime ≤n once n is sufficiently large. Every prime p|T with p≤m has v_p(T) divisible by q: the later value m!+c is coprime to p, while its ratio with n!+c has all valuations divisible by q. In particular every prime p|D exceeds m. Therefore the exact factorization gives
 log T=log D+q log u ≥ Ω(D) log m+q Ω(u) log(n+1)
 ≥ (1−o(1))q log n[Ω(D)+Ω(u)].
The o(1) is uniform across all prime factors in a given ratio sequence because it comes solely from the single global Padé gap. Stirling gives log T=(1+o(1))n log n.

For D>1, otherwise T=u^q yields (s u)^q=1+s n!/|c| (q odd eventually). The good modulus A_g from the growing-prime factorial Padé proof has log A_g=H−o(H); the qth-power unit automorphism at its primes implies s u≡1 mod A_g. Thus 0<|s u−1|≥A_g, whereas log|s u−1|≤H/q+O(1)=o(H), contradiction. With D>1, if Ω(D)+Ω(u)=1 then u=1 and D prime, contradicting composite T. This proves all claims.

In particular an actual owner p of exact depth h with 2≤h<q contributes h to Ω(D), and every further distinct prime factor of T contributes at least one to Ω(D)+Ω(u). Hence for such growing q, q≤(1+o(1))n/h, and if that actual repeated owner is not the sole prime factor of T, q≤(1+o(1))n/(h+1). In the depth-two case with another prime factor this gives q≤(1/3+o(1))n. These conclusions are necessary constraints on whole-row ratio exponents, not arbitrary-owner rarity.

## Universal exact half-index cap by partial-modulus digit sums

31 December 2026. This sharpens the independently checked n+2 universal cap and earlier composite/prime-source cap. The key is to retain local Padé congruences at their actual depths rather than insisting that all of A^L divide m!, then use a one-prime LTE obstruction. No named abc, and no isolated square-owner exclusion.

Fix any signed integer c≠0. For all sufficiently large n, uniformly in m>n, R positive rational and prime q, if (m!+c)/(n!+c)=R^q then q≤n/2. Thus all prime candidates above half the smaller index are impossible, without compositeness assumption.

### First: exact q≤n

Proof by contradiction on a sequence with q≥n+1. Earlier universal asymptotic cap implies q/n→1. Set A=n!/|c| (integer for large n), H=log A, s=sgn(c), A_m=m!/|c|. As in earlier proof, q>n implies R=x integer: at primes ≤n valuations of both shifted values equal those of c, and each exterior valuation of n!+c is <n for large n. Therefore every prime of T=A+s exceeds m, and m<T≤A+1. All primes dividing A are good, so x≡1 mod A, x≥A+1. With h=log(m!)/q=tH, the all-sign Padé gap gives liminf log m/(qlog n)≥1. Consequently log m=(1+o(1))H, t=(1+o(1))m/q and t/n→∞. All ceiling losses O(1) are o(t/n).

Choose K=ceil((1+11/(10n))t), J=ceil(6t/(5n)). For either neighboring pair (K',J)=(K,J) or (K+1,J), put L=K'+J+1. Thus L≤(1+23/(10n)+o(1/n))t. Stirling and m≤A+1 give as earlier
tn/m=(n/q)(log(m!)/(mH))≤n/q,
since log(m!)/m=log m−1+O(log m/m)<H. Because q≥n+1,
L(n−2)/m ≤(1+23/(10n)+o(1/n))(n−2)/q
≤1−7/(10n)+o(1/n).
This gives slightly more than the needed margin once the base-p digit sums are retained.

For each prime p|A, write s_p(u) for the base-p digit sum of integer u. Legendre's formula v_p(u!)=(u−s_p(u))/(p−1) is exact. All p≤n with s_p(n)≥2 satisfy
v_p(A)≤(n−2)/(p−1),    v_p(A_m)≥(m−O_c(n² log n))/(p−1),
uniformly, since s_p(m)≤(p−1)(floor(log_p m)+1)=O(n log m)=O(n²log n) and fixed |c| adds at most O_c(n) to the numerator. As m/n≫n²log n, the preceding strict multiplier bound proves v_p(A_m)≥L v_p(A) for every such prime.

There is at most one remaining prime p|A with s_p(n)=1: it means n is a pure power of p. For that prime v_p(A)≤(n−1)/(p−1). From the same L upper bound and tn/m≤n/q,
L(n−1)/m≤(1+23/(10n)+o(1/n))(n−1)/q≤1+O(1/n).
Hence its positive depth deficit (L v_p(A)−v_p(A_m))_+≤O(m/n+n²log n)/(p−1)=O(t)/(p−1), since m/n∼t. Weighted by log p this costs O(t) at this single prime, using log p/(p−1) bounded absolutely.

Now use the exact asymmetric Padé pair P_{K',J},Q_{K',J} from the earlier Padé notes. At each p|A all qth powers on units invert uniquely (q>n). The actual ratio x^q=(1+sA_m)/(1+sA) implies x congruent to (1+sA)^(-1/q) to depth v_p(A_m). The Padé residual has order L and p-integral coefficients, providing depth L v_p(A). Therefore the integer B[Q(sA)x−P(sA)] (B=q^(K'+ceil(K'/(q−1))) clears coefficients) is divisible by the partial modulus
M_L=∏_{p|A} p^{min(L v_p(A), v_p(A_m))}.
By the exact digit argument above, log M_L≥L H−O(t), not necessarily L H exactly. This is where the proof improves the earlier n+2 cap; no other modification needed.

Arch coefficient bounds and log x≤h+O(1) are as in the earlier proof. Uniformly for the two neighboring pairs, log B=(1+o(1))t log n and other coefficient costs are O(t)=o(t log n). The two term log bounds JH+h+log B+O(t) and K'H+log B+O(t), compared to L H−O(t), have margins respectively
≥(11/10)tH/n−(1+o(1))tlog n=(1/10+o(1))tlog n,
≥(6/5)tH/n−(1+o(1))tlog n=(1/5+o(1))tlog n.
The O(t) missing modulus depth is negligible, even when n is a prime power. Thus both integers vanish exactly. The previously audited nonzero-monomial neighboring Padé cross determinant at z=sA≠0 forbids simultaneous equality. Contradiction.

This proves exact q≤n on all source rows.

### Second: exact q≤n/2 by LTE

Suppose n/2<q≤n on a counterexample sequence. Then q→∞ and log q=o(H), so the all-sign Padé gap log m≥(1−o(1))q log n implies m≥2q for large n. But v_q(n!)=1 (q>n/2 and q²>n for large n), whereas v_q(m!)≥2 (m≥2q). Also q∤c for large n. Hence v_q(R^q−1)=v_q(m!−n!)−v_q(n!+c)=1. The two shifted values are q-adic units, so R is a rational q-adic unit. Since R^q≡1 mod q, Fermat in F_q gives R≡1 mod q. Odd-prime LTE (numerator/denominator units) now yields v_q(R^q−1)=v_q(R−1)+1≥2, contradiction. Thus no such q and the exact half-index cap follows.

These are whole-row ratio exclusions. A fresh exterior prime-square owner need not participate in any ratio, so no fixed-shift squarefree conclusion follows.
