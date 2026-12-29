# Full-order wild spectrum and rigidity of the zero branch at actual Fermat owners

AI-assisted proof note, 29 December 2026. This sharpens [the native wild divisor spectrum](dyadic-native-wild-divisor-spectrum.md) from the order of 4 to the full order of 2, eliminates the arbitrary constant in its zero branch, and gives a rigid exact higher-cyclotomic signature law. The zero branch is possible in this analysis only for sufficiently high p, and its high part has an explicitly specified nonzero actual companion. A dense nonzero spectrum is not excluded; no fixed-shift squarefree-infinitude result follows.

## 1. Setup and full-order tests

Fix a prime r≥5, N=2r, and an actual odd prime p with ord_p(2)=N. Put h=v_p(2^r+1) (so h=v_p(2^N−1)), and let W be the square-owner case h≥2. All computations use the actual integer 2, not an independently selected Teichmuller lift. For any positive rational x, write

    L(x)=log_p(x/p^{v_p(x)})/p ∈Z_p,

the additive principal-unit logarithm normalized by p. On p-units modulo p it is the negative of the usual Fermat quotient. For 1≤s≤h and d<N set C_d^(s)=L(Φ_d(2)) mod p^s, and for j<N put

    a_j^(s)=Σ_(d<N,j|d) C_d^(s)/d,
    F_s=Σ_(2≤j<N, j∤N, a_j^(s)≠0 mod p^s) φ(j).

These are well-defined because all lower factors Φ_d(2) are p-units and p>N; d are p-units.

For every 1≤s<h, either F_s=0 or F_s≥N. At the first nonzero owner digit s=h,

    F_h > (N−5)/2.

To prove this, define the periodic-mod-lcm integer-indexed expansion f_s(z)=Σ_(d<N) C_d^(s) 1_(d|z). Expanding the divisor indicators by roots of unity in one finite unramified extension of Q_p containing every root of unity of order d<N gives f_s(z)=Σ_(j<N) a_j^(s) Σ_(ord ζ=j) ζ^z. This is an exact formula over its integers modulo p^s (no N-periodicity assumed). Distinct roots appearing reduce distinctly since their orders are prime to p. The evenness f_s(−z)=f_s(z) holds for every integer z. For 1≤z<N, f_s(z)=L(2^z−1) mod p^s by factorization. The identity

    2^(N−z)−1 = −2^(−z)(2^z−1) [1+(2^N−1)/(1−2^z)]

and v_p(log_p2)=h imply f_s(N−z)=f_s(z) for s<h. In the discrepancy D_s(z)=f_s(N−z)−f_s(z), the coefficient at a primitive jth root is a_j^(s)(ζ^(−N)−1), a unit multiplier exactly when j∤N, and zero otherwise. Hence there are exactly F_s distinct nonzero-mod-p^s coefficients. If 0<F_s≤N−1, the Vandermonde matrix on the first F_s consecutive values z=1,...,F_s is invertible modulo p^s (its determinant is a unit), contradiction.

If F_h≥N already the claimed first-digit bound holds. Otherwise all discrepancy coefficients at depth h are divisible by p^(h−1), since at the preceding depth their frequency number can only be smaller than N and hence zero (when h=1 read this divisibility trivially). Divide the discrepancy by p^(h−1) and reduce to a finite residue extension of F_p, obtaining an exponential sum D'(z) with at most F_h active frequencies. Write η=2 mod p of order N, c=log_p2/p^h mod p≠0. Because 2^N−1 ≡ N c p^h mod p^(h+1), the same identity now gives for 1≤z<N

    D'(z)=−c [z+N/(η^z−1)].

The exponential-polynomial sequence (η^z−1)D'(z)+c[z(η^z−1)+N] vanishes at N−1 consecutive integers. Its recurrence order is at most 2F_h+4, with nonzero constant coefficient: each pure frequency contributes one shift factor, and 1,η multiplying polynomials of degree≤1 contribute at most two each. If N−1≥2F_h+4 the sequence must vanish identically, but its value at zero is cN≠0. Hence F_h>(N−5)/2. These are full-order bounds, twice the corresponding scale of the preceding period-r test on base 4 (the two tests use different actual cyclotomic signatures).

## 2. The zero reflection branch is genuinely zero

Suppose F_s=0 for some 1≤s<h. Descending through the nondivisors of N in the definition of a_j shows C_d^(s)=0 for every d<N not dividing N; indeed multiples of a nondivisor are nondivisors, and C_j/j is the only surviving term in their descending induction. The proper divisors of N=2r are 1,2,r. But C_1=0, and Φ_r(2)=2^r−1≡−2 mod p^h gives C_r=0 mod p^s because L(2)=0 mod p^s. Finally Φ_6(2)=Φ_2(2)=3, with 6<N and 6∤N for r≥5. Thus C_2=C_6=0 as well. **Every lower signature C_d^(s), d<N, vanishes.**

The same branch in the earlier base-4 test can never have a nonzero constant: if L(4^z−1)≡C on z=1..r−1, then L(1+4^z)=0 (factor the difference at 2z, reducing exponents modulo r using actual 4^r≡1 mod p^h). Since r odd, −2∈<4> modulo p^h. For odd j<2r, this gives L(2^j−1)=0 (including j=r where 2^r−1≡−2), while even j gives C. Hence L(7)=0, L(3)=C, and L(63)=2C, but the latter is also C, so C=0. Möbius inversion gives the same zero profile on all lower Φ_d(2).

These statements do not individually isolate primes inside a cyclotomic value with several prime factors: additivity need not force each prime Fermat quotient zero. For example Φ_11(2)=23·89 gives only a relation. The vanishing does imply L(ℓ)=0 for an isolated prime in any lower cyclotomic factor whose defining rank is <N. For example, the ranks 2,4,3,10,12,8,18,5,14,9,7,16 yield respectively 3,5,7,11,13,17,19,31,43,73,127,257 whenever the defining rank is <N (Φ_18(2)=3·19 and 3 already vanishes). No universal individual small-prime vanishing is assumed.

## 3. A cubic height floor in the zero branch, by actual ratios

In the zero branch at any s≥1, all L(2^z−1)=0 mod p for 1≤z<N. Let H=<2>⊂F_p^×, size N, and let its actual lifts be 2^z mod p². Since the owner has h≥2, these lifts are precisely Teichmuller units. Every nonzero difference of two such lifts is Teichmuller, by L(2^z−1)=0 and multiplication by powers of 2 and signs.

The finite logarithm f(X)=Σ_(j=1)^(p−1) X^j/j mod p vanishes at every reduction x for which the Teichmuller lift x_t and 1−x_t are Teichmuller units; this follows by expanding (1−x_t)^p modulo p² and using x_t^p=x_t. It also vanishes at 0,1. In particular f is zero on H. Put m=(p−1)/N. Taking its discrete Fourier transform over H gives

    H_k=Σ_(j=0)^(m−1)1/(k+Nj)=0,   1≤k≤N.

Indeed each Fourier coefficient selects exactly exponents in that residue class k mod N. All denominators are nonzero. For T(X)=∏_(j=0)^(m−1)(X+Nj) in F_p[X], this yields T'(k)=0 at these N distinct physical k, since T(k) is a unit. The derivative is nonzero of degree m−1 because m<p. Thus m≥N+1, and p>N², allowing the subgroup-energy estimate below.

Consider the set R=(H−1)\{0} divided by (H−1)\{0}, in F_p. For x=(a−1)/(b−1), a,b∈H\{1}, x≠1, use the actual lifts to get x_t a Teichmuller quotient and 1−x_t=(b−a)/(b−1) also a Teichmuller quotient. Consequently all such ratios lie among the zeros of f. By [Shkredov, On tripling constant of multiplicative subgroups, Integers 16 (2016) A75, Theorem 2](https://emis.de/ft/19629), the multiplicative energy of H−1 is O(N² log N) when N²<p; removing zero only decreases the energy. Cauchy–Schwarz therefore gives |R|≫N²/log N. By Heath-Brown and Konyagin's finite-log root bound, stated as Lemma 7 with T=1 in [Bourgain–Ford–Konyagin–Shparlinski, On the divisibility of Fermat quotients](https://ford126.web.illinois.edu/wwwpapers/FermatQuot.pdf), f has O(p^{2/3}) zeros. Combining yields the unconditional actual height floor in the zero branch

    p ≫ N³/(log N)^(3/2).

This strengthens the previous quadratic floor in the zero branch; it is not a bound for arbitrary dense profiles. Importantly, the tempting quadratic finite-field full cross-ratio estimate arXiv:1508.05142 was withdrawn and is NOT used here; the named published subgroup-energy theorem suffices.

## 4. Complete higher-cyclotomic law in the zero branch

Still assume F_s=0 for s<h. Define normalized signatures for all ranks d≥1, including the owner rank and any p-divisible factors, by

    E_d = L(Φ_d(2)) mod p^s,

with L ignoring p-valuation as above.

For every positive j with N∤j, reduce j modulo N to a nonzero residue z: 2^j−1 and 2^z−1 agree modulo p^h, so L(2^j−1)=0 mod p^s. Every divisor of d not divisible by N again fails to be divisible by N; Möbius inversion yields E_d=0 for ALL d with N∤d, including d≥N.

For k≥1 write k=p^a b, p∤b, and A=2^N=1+w with v_p(w)=h. By repeated elementary binomial expansion,

    (A^k−1)/[(A−1)p^a] ≡ b mod p^h.

Indeed if z∈p^h Z_p then ((1+z)^p−1)/(pz)≡1 mod p^h: the binomial terms beyond the first have valuation at least h after division, including the last z^(p−1)/p (odd p and h≥1). Iterate with z=A^(p^j)−1 and then multiply the geometric sum of the b terms, each congruent 1 mod p^h. Thus by normalized additive logarithms,

    L(2^(Nk)−1)−L(2^N−1)≡L(b) mod p^s.

On expanding both sides by cyclotomic factorization, every d not divisible by N has already vanished. The N-multiple divisors are exactly N t with t|k. Therefore

    Σ_(t|k,t>1) E_(Nt)=L(b).

Möbius inversion, or the unique prime-power divisor expansion of the additive L(b), gives the following **all-rank signature law**, holding at the actual owner prime:

    E_d = 0                         if N∤d;
    E_(N k)=L(l)                    if k=l^a (a≥1), l prime ≠p;
    E_(N k)=0                       if k>1 otherwise.

The owner signature E_N itself is not prescribed by this law. No unsupported assertion is made about individual ordinary companion primes in a nontrivial cyclotomic value. In particular, at the first wild digit s=1, in the zero branch the first higher nonzero signature (ignoring the owner itself) occurs **exactly** at d=N l_p, where l_p is the least positive non-Wieferich base for p. It is a prime <p by additivity and the nonvanishing at some p-unit (e.g. p−1); moreover l_p≠2,r since 2 is W and

    ∏_(z=1)^(r−1)(1−4^z) ≡ r mod p²

at the actual primitive rth root 4, all factors of which are Teichmuller in the zero branch. Thus r is W too. The named unconditional theorem of [Bourgain–Ford–Konyagin–Shparlinski, Theorem 1](https://ford126.web.illinois.edu/wwwpapers/FermatQuot.pdf) gives l_p≤(log p)^(463/252+o(1)). Therefore the zero branch necessarily has a nonzero actual higher-cyclotomic signature at a **mixed** rank d=N l_p≤N(log p)^(463/252+o(1)), even at arbitrarily high owner height. This mixed factor is a p-unit; at least one actual rational prime divisor q of Φ_(N l_p)(2) has nonzero q_p(q), by additivity. It is not necessarily native to the mixed rank. The zero branch cannot persist uniformly over an unrestricted higher-rank window.

## 5. Scope

This is a stronger dichotomy at a genuine native plus square owner: full-order lower wild spectrum of weight at least 2r at each depth where nonzero before h, or complete lower-zero profile forcing a cubic prime-height floor and rigid higher-rank signatures. At the first nonvanishing owner depth the nondivisor weight always exceeds (2r−5)/2. The order of the least non-W base supplies an actual higher-rank companion in the zero branch without height restriction. Nevertheless neither the dense lower spectrum nor the zero branch with p≫r³/log^{3/2}r and its required mixed higher component is contradicted. This does not exclude a single arbitrary high Wieferich owner and is not a solution of Erdős #1102.