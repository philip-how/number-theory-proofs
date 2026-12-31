# Automatic Kummer rank for stretched-exponential actual factorial square owners

31 December 2026. Strengthens factorial-universal-constant-denominator-linear-kummer-rank-1030 beyond polynomial p. Unconditional actual-owner construction, at every such prime, using only prime counts and the same constant-denominator polynomial square-root argument. No exclusion of arbitrary owners.

Fix a nonzero integer c, s=sign(c), F=n!/|c|, prime ell>=2, and actual contact depth h>=2, both fixed. Let p>n be an actual prime satisfying p^h|F+s, and q0=(F+s)/p^h. Define
    J_ell=sum_{j>=1} [log((j+1)/j)/(2ell j+1)].
This is finite positive; terms are at most 1/(2ell j²).

**Theorem.**
1. For every fixed 0<alpha<1 and p<=exp(n^alpha), every actual owner above forces a bank of K>>_{alpha,h,ell,c} n^(1−alpha) log n positive n-rough integer cofactors, one equal to q0 and all <=q0, whose Q^×/Q^{×ell} rank is at least K−1 (and full rank for ell=2, c<0, even h).
2. More generally, for every fixed nu<J_ell/h and p<=exp(nu n/log n), the same conclusion holds with K>>_{nu,h,ell,c} log n. The explicit exponent threshold can be weakened to nu<log2/[h(2ell+1)] by using squarefree subsets of primes <=n/(2ell+1) only.

## 1. Variable height form of the preceding rank lemma

Suppose there is a set of K distinct positive integers t_i, all units mod p and in one residue class modulo p^h, with t_i^(2ell)|F and with F/t_i^(2ell) divisible by every prime <=n. Suppose also t_i<=exp(L), with L>=log n, and
    K L <= log F/(100 ell²).
Choose d=min_i t_i. Then the actual integer transforms
    M_i=[d^(2ell) F/t_i^(2ell)+s]/p^h
are positive provided L=o(log F) (indeed F/t_i^(2ell) grows exponentially). They are integral by equal residues and actual contact, are <=q0, n-rough by the low-prime valuation margin, and include q0 for t_i=d.

Precisely the proof of the constant-denominator linear-rank theorem applies with B log n replaced by L. In a hypothetical ell-power relation vector e_i∈{0,...,ell−1} restricted to t=sum e_i≡0 mod ell, the integer polynomial
    P(T)=product_i (d^(2ell)T+s t_i^(2ell))^(e_i)
has positive leading ell-th power, distinct roots with multiplicities e_i<ell, and P(F) would be an ell-th power. (Denominator p^(ht) product t_i^(2ell e_i) is one.) Its normalized analytic ell-root has coefficients bounded by (3/2)^k(2 exp(2ell L))^j, k=t/ell<=K, with common denominators ell^j j! d^(2ell j). Thus the degree-k truncation at infinity has denominator log <=(2ell+2)K L for large n (log K<=log n<=L), and its remainder times this denominator has log <=(7ell+2) K L+O_ell(L)−logF, tending to minus infinity. An integer root forces equality with the truncation; the resulting nonzero integer difference polynomial has log coefficient sum <=(10ell²+5ell)K L+O_ell(L) < logF/4 for large n. Cauchy's root bound forbids the equality. These are the same generous constants as in the companion. Consequently the relation space injects via t mod ell and rank>=K−1. The negative-shift even-depth square case again excludes odd subsets mod 3.

## 2. Owners p<=exp(n^alpha), any fixed alpha<1

Fix alpha<theta<1 and sufficiently large constant B with B(1−alpha/theta)>h. Let y=floor(n^theta), and choose k=floor(B n^alpha/(theta log n)). Take the bank of all squarefree products of exactly k distinct primes <=y. Its cardinality is binom(pi(y),k), since unique factorization distinguishes all choices. Here k=o(pi(y)) by alpha<theta; PNT and the elementary binomial estimate give
    log binom(pi(y),k) >= k log(pi(y)/k)
      = (B(1−alpha/theta)+o(1)) n^alpha.
All t in the bank satisfy t<=y^k<=exp(B n^alpha). They are p-units, and t^(2ell)|F with F/t^(2ell) divisible by every prime <=n for large n: for each removed prime q<=n^theta, v_q(n!)>=n^(1−theta)−1→infinity, whereas a squarefree t removes just 2ell at q; fixed c valuations are harmless. Primes not removed already divide F.

Since p^h<=exp(h n^alpha), the bank has a residue class mod p^h of cardinality >=exp(c_alpha n^alpha) with fixed c_alpha>0. Choose L=B n^alpha and K=floor(log F/(100 ell² L)) from this class. There are far more than K candidates, and K>>n^(1−alpha) log n. The variable-height lemma now proves assertion 1.

## 3. Optimized divisor inventory at p<=exp(nu n/log n)

Fix a small constant tau>0. Let t range over all positive integers supported on primes q in [tau n,n], with exponents
    0<=v_q(t)<=floor((v_q(F)−1)/(2ell)).
For large n such primes avoid c and exceed sqrt n, so v_q(F)=floor(n/q). Every allowed t is a p-unit, t^(2ell)|F, and F/t^(2ell) divisible by every prime <=n, exactly by construction. All t satisfy log t <= (1/(2ell)) sum_{tau n<=q<=n} v_q(F) log q = O_tau,ell(n), using v_q(F)<=1/tau and Chebyshev's bound. In particular t<=exp(L) for L=D_tau,ell n with a sufficiently large fixed constant D.

The log cardinality of the bank is
    sum_{tau n<=q<=n} log(1+floor((floor(n/q)−1)/(2ell))).
Expand log(k+1)=sum_{j=1}^k log((j+1)/j). This transforms the sum exactly, apart from possible boundary prime at tau n, into
    sum_{j: 1/(2ell j+1)>=tau}
        log((j+1)/j) [pi(n/(2ell j+1))−pi(tau n−)].
For each fixed tau this is finite, and PNT gives
    = (J_ell(tau)+o(1)) n/logn,
where
    J_ell(tau)=sum_{j>=1} log((j+1)/j) max{1/(2ell j+1)−tau,0}.
Monotone convergence gives J_ell(tau)→J_ell as tau↓0. Choose tau such that J_ell(tau)>h nu. Since p^h<=exp(h nu n/log n), some residue class contains exp(c n/logn) distinct t_i for c>0 fixed. Take L=D n and K=floor(logF/(100 ell² L))>>logn from that class. The variable-height lemma proves assertion 2.

In the simpler squarefree version use all subsets of primes <=n/(2ell+1), after harmless omission of the fixed c-support primes; each q has factorial valuation >=2ell+1. The count is 2^{pi(y)+O_c(1)}, log cardinality (log2/(2ell+1)+o(1))n/logn, and log t<=vartheta(y)=O(n). This supplies the stated weaker exponent without the multiplicity calculation.

The available divisors of n! have log inventory on the order n/logn, so the method does not assert pigeonhole coverage for p much above exp(c n/logn). None of the constructed cofactors except the first is asserted to come from an ordinary factorial row; their many independent prime coordinates are compatible with the hypothetical starting owner. No fixed-shift squarefree-infinitude conclusion follows.
