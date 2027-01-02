# Superpolylogarithmic zero-rich spacing and homogeneous rough-exponent power saving

2 January 2027. Strengthening the exceptional-set control in the actual quadratic-large-sieve squarefree-kernel theorem. The main polynomial kernel exponent is unchanged, but the density-one result has a much smaller unconditional exceptional set. For homogeneous shifts on rough exponents, including all sufficiently large prime exponents, the arbitrary-root exception count is genuinely power-saving. Also isolates the exact conditional local-lift obstacle to full power saving for independent shifts on all exponents.

## 1. Stronger unconditional spacing of zero-rich exponent pairs

Fix a signed nonzero shift c and base b≥2; alternatively take a fixed binary sequence u_n=a b^n+c d^n with b>d≥1, a>0,c≠0. Let Q→infinity and a palette of t≫Q/(log Q)^C distinct primes q∈(Q,2Q], for some fixed C, with all fixed primes dividing b (or abcd) discarded. No smoothness assumption is needed for this spacing lemma. Call n zero-rich if at least 3t/4 palette primes divide its actual row. Any two zero-rich exponents n_1>n_2 share at least t/2 such primes. Put s=n_1−n_2>0. At each shared prime let d_q be the multiplicative order of b mod q in the shifted-power case or b/d mod q in the binary case. Subtracting the original row congruences (in the binary case multiply by the appropriate d powers before subtraction) shows d_q|s. We also have q≡1 mod d_q.

For d_q≤Q^(1/4), each such q divides the fixed nonzero integer b^d_q−1 or b^d_q−d^d_q, respectively. Its absolute value is <b^d_q, whence the number of q∈(Q,2Q] of any fixed such order j is ≤j log b/log Q. Summing j≤Q^(1/4) gives O_b(Q^(1/2)/log Q), negligible compared to t. For the remaining orders j>Q^(1/4), j|s and j≤2Q. The number of q∈(Q,2Q] congruent to1 mod j is O(Q/j) by counting all integers in that progression (the +1 is absorbed for j≤2Q). Thus
    t/3 ≪ Q sum_(j|s, j>Q^(1/4)) 1/j.                          (1)
In particular the reciprocal divisor tail must be ≫(log Q)^(-C).

Choose a sufficiently small fixed c0>0 depending only on C and put
    Y=exp(c0 log Q/log log Q).
Suppose log s≤Y (if s=1 the reciprocal tail is empty, giving immediate contradiction). Put η=1/log Y, which tends to zero. Rankin's elementary bound gives
    sum_(j|s, j>Q^(1/4)) 1/j
      ≤ Q^(−η/4) sum_(j|s) j^(−1+η)
      ≤ Q^(−η/4) prod_(p|s) (1−p^(−1+η))^(-1).
For large Q, η≤1/2, and the logarithm of this product is O(sum_(p|s) p^(−1+η)) with an absolute constant. For p≤Y use p^η≤e and the classical reciprocal-prime bound sum_(p≤Y)1/p=O(log log Y). For p>Y the number of distinct such primes dividing s is at most log s/log Y≤Y/log Y, and each term is at most Y^(−1+η)=e/Y. Their contribution is O(1/log Y). Consequently
    prod_(p|s) (1−p^(−1+η))^(-1) ≤ exp(O(log log Y)) ≤ (log Q)^K
for some fixed absolute K, since log Y=c0 log Q/log log Q≤log Q eventually. The Rankin factor equals (log Q)^(-1/(4c0)). Choose c0 so 1/(4c0)>C+K+2. This contradicts (1).

Therefore every two zero-rich exponents are separated by
    s > exp(exp(c0 log Q/log log Q)).                           (2)
In particular there are
    O(1+X exp(−exp(c0 log Q/log log Q)))
zero-rich exponents in [X,2X], independent of prime/exponent selection. For the actual smooth-predecessor sieve Q=(log X)^α, α>1 fixed, this is bounded by
    O(X exp(− exp(c1 log log X/log log log X)) +1)
for some c1>0 depending on fixed palette parameters. It beats every fixed power of log X, much stronger than the earlier O(X/log^(α−o(1))X) spacing estimate. This is unconditional and does not require any bound on Wieferich primes.

## 2. Application to actual squarefree kernels

Combine §1 with the checked quadratic-large-sieve/cofactor-multiplicity theorem (Lichtman threshold β0=15/(32 sqrt(e)), exponent γ<1/β0). That proof gives O(X^(1−κ)) good-class exponents having squarefree kernel of the fixed sequence at most n^γ. Here good means at least t/4 palette primes see the row nonzero, ensuring every actual square root is a unit on that subpalette. Its complement is just the zero-rich set estimated in §1. Hence for any fixed γ<1/β0 the exceptional exponent count for arbitrary integer roots is
    O(X^(1−κ)+ X exp(−exp(c1 log log X/log log log X))+1).
It remains density zero even on primes, now with arbitrary log-power saving in the absolute count. The stronger genuine power-saving count for actual PRIME high squareowners is unchanged. The same improved zero bound applies to the prior fixed-depth arithmetic-large-sieve theorem.

## 3. Full power saving for homogeneous shifts on rough and prime exponents

For b^n−1 with n prime and q in the polylogarithmic palette, d_q|n would force d_q=1 (because d_q≤2Q<n), so q|b−1, impossible for large q. For b^n+1, d_q|2n and b^n≡−1 force d_q=2, so q|b+1, also impossible. Thus on all sufficiently large prime exponents NO palette zero occurs. The quadratic sieve good-class power-saving count O(X^(1−κ)) therefore applies to arbitrary actual squarefree kernels on prime exponents, not merely a relative-density-zero count. The same reasoning works for every odd n whose prime factors exceed 2Q, since any divisor d_q≤2Q of n or 2n is then 1 or2. It also works with a fixed finite power of 2 allowed in n: the order d_q must be a bounded power of 2, forcing q to divide one of finitely many fixed b-power differences, absent from the growing palette. This stronger homogeneous result needs no estimate on Wieferich density.

## 4. Conditional local-lift refinement for general shifts

This last paragraph records a conditional path, not an additional unconditional theorem. For fixed b,c with gcd(b,c)=1 (or simply q∤bc as already ensured), call a palette prime ordinary when w_q(b)=v_q(b^ord_q(b)−1)=1. More generally call it non-common-W if it is ordinary or q² does not divide c^(q−1)−1. For any non-common-W prime with q|b^n+c and v_q(b^n+c) even, it must be ordinary: otherwise w≥2 and q²|b^n+c would imply q²|b^{n(q−1)}−1 and hence q²|c^(q−1)−1, a contradiction. (q−1 is even, so the sign of c is harmless.)

Suppose along a scale the palette contains t0≥Q^(1−o(1)) non-common-W primes. Then the full arbitrary-root small-kernel exceptional count for γ<1/β0 is power-saving, without discarding a general zero-rich subset. To verify: in a fixed exponent class a mod M, if at least t0/2 of those primes are nonzero, use them as the good subpalette. Their count still has log t0≥(1−o(1)) log Q, sufficient for the same quadratic sieve binomial exponent; no positive relative fraction is needed. Otherwise ≥t0/2 are zeros. A small actual squarefree kernel T≤X^γ can contain at most O(log X/log Q)=o(t0) of the prime factors, so all but o(t0) of those zero primes occur to even positive depth (≥2). They must be ordinary by the preceding observation. Fix such an ordinary prime q, with q|b^a+c in the class. Its order divides M and q∤M because q>Q while M is composed of primes ≤Q^β. Ordinary depth gives b^M≡1+q u mod q² with u a q-unit (LTE). Thus as n=a+jM varies, the condition q²|b^n+c is one exact residue class of j modulo q, by linearizing (1+q u)^j mod q². This works for every integer j.

So a small-kernel exponent in such a zero-heavy class satisfies a prescribed congruence modulo each of at least t0/3 ordinary palette primes q. Choose k0=floor((1−ε)log X/log(2Q)) for any fixed ε>0. Each qualifying exponent supplies ≥binom(floor(t0/3),k0) distinct k0-subsets of satisfied prime congruences. There are at most binom(t,k0) subsets in total; by CRT in j each subset gives at most X/(M Q^k0)+1 exponents in the fixed residue class. Since t≤2Q and t0≥Q^(1−o(1)), the ratio of these binomials is at most exp(o(k0 log Q))=X^o(1) (k0=o(t0)). Summing over M=X^o(1) classes yields O(X^(ε+o(1))+X^o(1)) such exponents. This is power-saving for fixed ε<1. Together with the good subpalette count it proves the conditional refinement.

We have NOT established that the particular smooth-predecessor palette contains t0≥Q^(1−o(1)) non-common-W primes. This is the precise additional distribution input needed by this local-lift refinement, not an assumption of independence or a claim on Wieferich rarity. The unconditional superpolylog zero-gap bound and homogeneous rough-exponent conclusion do not require it.
