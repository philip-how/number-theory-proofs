# Native prime-power-rank telescoping forces paired genuine primitive source rays

2 January 2027. This removes the lower-zero-spectrum hypothesis from a new paired-source theorem at actual homogeneous native Wieferich owners. It is an exact consequence of the physical integer base, not a model of independent colors. The resulting witnesses are primitive factors at high rank; they are not claimed to be additional squareowners.

## 1. Exact rank-block identity without a lower spectrum hypothesis

Let p be any odd prime, N=ord_p 2, h=v_p(2^N−1)≥1. Write L=L_p for the normalized principal-unit logarithm mod p, with the p-power factor removed, and E_m=L(Φ_m(2)). For an odd prime ℓ∤Np, put

    u=ord_N ℓ if h≥2, and u=ord_(Np) ℓ if h=1.

We have p∤u: in the first case u|φ(N)<p, since N|p−1; in the second case u|φ(N)(p−1), also prime to p. (N≥2 for an odd p.) For any integer d≥1 coprime to ℓ and A≥0,

    Σ_(a=A+1)^(A+u) E_(dℓ^a) = u L(ℓ) · 1_(d=N).               (1)

In particular for a genuine Wieferich prime h≥2 there is no restriction on its lower spectrum; the above block length is at most φ(N). If ℓ≡1 modN, (1) holds with u=1.

Proof. Set k=ℓ^u. For every t|d, compare the actual values at indices j=tℓ^(A+u) and j0=tℓ^A. If N∤t, both values 2^j−1 and 2^j0−1 are p-units, and agree modulo p², since j≡j0 mod ord_(p²)2. This order is N when h≥2 and Np when h=1. Thus the difference of their normalized logs vanishes. If N|t, write B=2^(tℓ^A)=1+w, where w is divisible by p^h and p≥3. The quotient of the two values is the geometric sum

    (B^k−1)/(B−1) = Σ_(i=0)^(k−1) B^i ≡ k+w k(k−1)/2 (mod p²).

When h≥2 the correction is zero mod p²; for h=1 we have k≡1 modp, so it vanishes as well. The quotient is a p-unit because k is a p-unit. Hence its log modulo p equals L(k)=u L(ℓ). This establishes the exact log difference u L(ℓ)·1_(N|t).

For a≥1, cyclotomic Möbius inversion (using ℓ∤d) gives

    E_(dℓ^a)=Σ_(t|d) μ(d/t)[L(2^(tℓ^a)−1)−L(2^(tℓ^(a−1))−1)].

Summing over the block telescopes; the previous identity gives uL(ℓ) Σ_(t|d,N|t) μ(d/t). If N∤d the sum is empty, while for d=Nv it is Σ_(z|v) μ(v/z)=1_(v=1). This proves (1), including when the actual rank or integer is divisible by p (the normalized log is additive there too).

## 2. Every eligible colored seed generates two disjoint primitive source rays

Let ℓ be an odd prime satisfying

    ℓ∤Np, ℓ∤ ∏_(q|N, q odd prime) ord_q2,
    L(ℓ)≠0, D=ord_ℓ2 ≠ N.

For every A≥0, there exist a,b∈[A+1,A+u] and distinct odd primes q0,q1, both different from ℓ and p, such that

    ord_(q0)2 = D ℓ^a,       ord_(q1)2 = N ℓ^b,
    v_(q0)(Φ_(Dℓ^a)(2)) L(q0) ≠0,
    v_(q1)(Φ_(Nℓ^b)(2)) L(q1) ≠0         in F_p.                  (2)

Call these the pure cancellation and mixed transfer witnesses. Every q0 and q1 is a genuine primitive divisor of its indicated actual rank.

Proof. Standard odd-prime LTE and Möbius inversion show q|Φ_m(2) iff m=ord_q2 or m=ord_q2·q^j (j≥1); in the latter case its exponent in Φ_m is exactly one. If nonprimitive then q is the largest prime divisor of m, since ord_q2≤q−1. In each pure rank Dℓ^a the prime ℓ is the unique possible nonprimitive prime; it occurs with exponent one as ℓ∤D. Equation (1) with d=D says the total signature over the block is zero, but the contributions from ℓ total u L(ℓ)≠0 modulo p. Therefore some other prime contribution in some pure rank is nonzero; it is primitive by uniqueness of the nonprimitive prime. Such primitive q0 cannot be p because Dℓ^a≠N: gcd(N,ℓ)=1 and a≥1.

In each mixed rank Nℓ^b there is no nonprimitive prime. Indeed such a prime q must divide Nℓ^b. If q=ℓ, the rank requires ord_ℓ2=N (since ℓ∤N), excluded. If q≠ℓ then q|N, q odd, and ℓ|ord_q2, likewise excluded. The factor is not divisible by p (its primitive rank is not N). Equation (1) with d=N gives nonzero total u L(ℓ), so some q1 term is nonzero and necessarily primitive. Existence is explicit for each block, and no uncontrolled cancellation inference is needed. The rank sets are disjoint: if Dℓ^a=Nℓ^b, the ℓ-valuations force a=b, then D=N, contradiction.

For any set of eligible distinct seed primes, all pure rank families are disjoint across seeds because the largest prime factor in a pure rank is the seed ℓ. Mixed families are disjoint by gcd(ℓ,N)=1 and uniqueness of prime powers. No pure rank equals a mixed rank from another seed: if Dℓ^a=Nℓ'^b, since ℓ∤N the prime ℓ must equal ℓ', and the previous contradiction applies. Distinct ranks give distinct primitive primes. Taking consecutive disjoint blocks (A multiples of u) produces indefinitely many such distinct source pairs per seed. They are two actual banks with opposing/reproducing aggregate normalized colors, not merely one nonzero-color argument from an unspecified factorization.

## 3. Almost linear-in-p many distinct paired rays

Fix any 0<η<1, Y=p^η. Along actual p→∞ we have N→∞ (p|2^N−1). All but o_η(Y/logY) primes ℓ in [Y/2,Y] are eligible in §2.

For the nonzero color condition use only elementary counting: s=floor(2/η)>1/η. For any prescribed normalized log color λ, if M primes ℓ≤Y have L(ℓ)=λ, unique factorization gives at least M^s/s! distinct s-fold prime products ≤Y^s≤p². They are p-units in one log-color fiber modulo p², of cardinal p−1. Thus M≤(s!(p−1))^(1/s)=o_η(Y/logY). Also exclude ℓ|Np or ℓ| ∏_(q|N, q odd) ord_q2. Since the latter product ≤∏_(q|N)q≤N, the number of such ℓ in the dyad is O_η(1) by log N≤logp; p>Y excludes p itself.

The condition D=ord_ℓ2=N is rare: such ℓ≡1 modN, and if N≤√Y Brun–Titchmarsh bounds their number by O(Y/[φ(N)logY])=o(Y/logY). If N>√Y the trivial bound Y/N+1=O(√Y) suffices. This proves the assertion by PNT.

Consequently for every fixed η<1, actual native Wieferich p has ≫_η p^η/logp distinct eligible seed prime rays, with no assumption on its lower spectrum, each producing both genuine primitive nonzero-color witnesses in every consecutive block of length u≤φ(N)<N. Even p ordinary admits the result with the longer block length u|φ(N)(p−1). For the first block, both chosen witness primes exceed Y: since D,N≥2, q0> Dℓ^a≥2ℓ≥Y and similarly q1>Y. The witnesses are mutually distinct across seeds and banks by §2. Thus for any fixed ε>0 nearly p^(1−ε) vertex-disjoint triples of one small seed and two actual large primitive witnesses occur. More generally arbitrarily many blocks can be used, with no double counting of primitive witnesses. None of these bounds claims that the witnesses have small absolute height; q_i may be as large as 2 to the power of its rank.

## 4. Exponentially high owners admit single-rank pairs at every ray position

Suppose h≥2 and, for fixed B, N≤(log p)^B. In the progression ℓ≡1 modN there are ≫_η,B Y/(φ(N)logY) primes in [Y/2,Y] by the classical Siegel–Walfisz theorem, uniformly since N is polylogarithmic in Y. The elementary log-fiber loss and exceptional finite support loss used in §3 are polynomially small or O(1), so negligible compared to the progression count. The D=N exclusions can instead use the actual inventory of 2^N−1: such ℓ divide that integer, hence at most N log2/log(Y/2)=O_B((logp)^(B−1)) members. Thus ≫_η,B Y/(φ(N)logY) eligible seeds have u=1. For EACH a≥1 they have a genuine primitive pure cancellation witness at rank Dℓ^a and a genuine primitive mixed transfer witness at rank Nℓ^a. The first rank pair is at most Y² and NY respectively, with no exponentially long rank-block waiting. This especially includes literal exponentially high native owners, where log p≥cN forces N=O(logp).

## 5. Iterated true-primitive descendants

Since every mixed witness q1 has exact order Nℓ^b>N, q1>N, and L(q1)≠0, it is again an eligible seed: q1 differs from p by its exact order, is coprime to N and every ord_q2 with q|N, and its own order is not N. It can therefore generate both witness rays at the next step. One can likewise iterate any pure witness exceeding N (always obtainable by starting a sufficiently late block). Taking only mixed descendants gives an infinite rooted directed tree with arbitrarily many children at each vertex; children from disjoint rank blocks are distinct, descendants strictly increase, and children of distinct parents cannot coincide because N times a positive prime power uniquely determines the parent's prime. Every edge is an actual prime-factor assertion at a specified rank, carrying a nonzero weighted normalized log. This tree needs no zero-profile assumption.

## Scope

Identity (1) can hold for a dense lower profile as well as a zero one; its cancellation is over a full multiplicative-order block of rank exponents, not across arbitrary exponents. It strengthens the existing zero-profile cancellation-bank theorem by forcing almost linear-in-p many two-direction genuine primitive rays for every actual native p, including exceptionally high isolated owners. The explicit SW single-rank regime is unconditional for polylogarithmic N. The theorem neither bounds the number of possible such trees across distinct p, nor forces any new squareowner. The unrestricted native Wieferich obstruction and fixed-shift squarefree infinitude remain open.

## 6. Third primitive ray: exact first missing depth at every block

There is a third genuinely primitive rank family, disjoint from both pure cancellation and mixed transfer families, with an exact p-adic depth law rather than just its first color. Use the same notation p,N,h,ℓ,A,u from §1 (either Wieferich or ordinary) and put k=ℓ^u and v=v_p(k−1). Since k>1, v is finite. Then the actual integer

    P_(A,u)= ∏_(a=A+1)^(A+u) Φ_(ℓ^a)(2)
           = (2^(ℓ^(A+u))−1)/(2^(ℓ^A)−1)

satisfies the exact depth identity

    v_p(P_(A,u)−1)=h+v,
    v_p(log_p P_(A,u)/p)=h+v−1.                          (3)

Indeed ℓ∤N and N≥2 imply N∤ℓ^A, so the denominator is a p-unit. Since N|k−1 and p∤ℓ N, LTE gives

    v_p(2^(ℓ^(A+u))−2^(ℓ^A))
      = v_p(2^(ℓ^A(k−1))−1)
      = h + v_p(ℓ^A(k−1)/N)=h+v.

(The ignored factor 2^(ℓ^A) is a p-unit.) This proves the first identity, and the second follows from the standard p-adic principal-unit logarithm, as p is odd. In particular, for h≥2 all h−1 earlier normalized digits vanish identically at a third family of actual block products, and the first missing one is at h+v. If v=0 it is precisely the native h digit. No lower-spectrum hypothesis is used.

Every rational prime factor of Φ_(ℓ^a)(2) is primitive of rank ℓ^a: the only possible nonprimitive prime would be ℓ itself and would require ord_ℓ2=1, impossible. In particular p never divides these factors by N∤ℓ^a. Thus (3) forces a prime q2 dividing one actual factor of the block with nonzero weighted normalized log modulo p^(h+v), i.e. with

    v_p(v_(q2)(Φ_(ℓ^a)(2)) · log_p(q2)/p) ≤ h+v−1.

It is genuine primitive of order ℓ^a and different from both q0 and q1: neither D nor N equals 1 and both are coprime to the seed ℓ. Across distinct seed primes this family also cannot coincide with any earlier rank family; a pure or mixed rank containing a nontrivial coefficient coprime to its own seed cannot itself be a prime power of another eligible seed. The q2 primes also exceed Y when the seed is in [Y/2,Y], since odd prime-power rank ℓ^a implies q2≡1 mod 2ℓ^a. Hence §3 actually yields nearly p^(1−ε) vertex-disjoint quartets of one seed and three genuine primitive companions per block, with two nonzero first colors from §2 and one exact bounded higher-depth contribution from (3). Do not conflate the third witness's log depth with a nonzero first digit.

For Wieferich p and seeds ℓ<p, v≤u logℓ/logp≤φ(N), so that depth is finite and at most h+φ(N). In the SW regime of §4, ℓ≡1 modN has u=1 and ℓ<p gives v=v_p(ℓ−1)=0. Formula (3) then holds for EVERY a≥1 at the SINGLE component Φ_(ℓ^a)(2), with exact normalized log valuation h−1 and actual p-adic congruence valuation h. More generally using Eq. (3) with u=ord_Nℓ and any W p, the v=0 condition fails only among roots of x^φ(N)=1 modp. There are at most φ(N) such residues, so almost all the dyadic seeds have first missing depth exactly h whenever p^η/logp≫N. Even outside that sector the exact h+v law persists, rather than making an unproved claim that v=0.

For completeness, the first-depth normalized coefficient in the W case v=0 is also explicit. Put C=(2^N−1)/p^h modp and ζ=2 modp. Since 2^(ℓ^A(k−1))≡1+p^h C·ℓ^A(k−1)/N mod p^(h+1), reduction of the ratio defining P gives

    log_p(P)/p ≡ p^(h−1) (C/N) ℓ^A(k−1) ζ^(ℓ^A)/(ζ^(ℓ^A)−1) (mod p^h).

This is nonzero at the claimed digit. For general v the same derivation replaces h by h+v and (k−1) by (k−1)/p^v in the coefficient.

The third ray adds an exact depth restriction for actual owners, not a new owner-exclusion theorem.

## 7. Actual rational congruence depth and independent source generators

In fact the source blocks satisfy literal congruences, not only normalized-log identities. Let

    P_d=∏_(a=A+1)^(A+u) Φ_(dℓ^a)(2),   k=ℓ^u,   v=v_p(k−1).

For every d≥1 coprime to ℓ,

    P_d · k^(−1_(d=N)) ≡ 1 (mod p^(h+v))                 (4)

as a p-unit rational number. Thus the pure block P_D, the normalized mixed block P_N/k, and the prime-power block P_1 all lie in this actual same-depth congruence group. This is valid for ordinary p too (with the longer u from §1). Even for W p, unlike (1), it prescribes the actual unit residue through p^h and may be deeper.

Proof. The exact product identity telescopes via cyclotomic Möbius inversion:

    P_d=∏_(t|d) [(2^(tℓ^(A+u))−1)/(2^(tℓ^A)−1)]^μ(d/t).

All quotient factors are p-units: for N∤t each numerator and denominator is a unit, while N|t gives a geometric sum of k terms whose first residue is k, itself a unit. If N∤t the quotient is congruent to 1 modulo p^(h+v), by LTE on the difference of its numerator and denominator: the difference's valuation is h+v+v_p(t), and the denominator is a unit. For N|t, write B=2^(tℓ^A)=1+w with v_p(w)≥h. The quotient divided by k is

    1+Σ_(i=1)^(k−1) w^i binom(k,i+1)/k.

The i=1 coefficient is (k−1)/2, yielding valuation at least h+v. For i≥2, binom(k,i+1)/k is (k−1)(k−2)···(k−i)/(i+1)! and hence has valuation ≥v−v_p((i+1)!). Since p≥3, v_p((i+1)!)≤ i/2 and (i−1)h≥i/2 for i≥2. Thus all these summands also have valuation ≥h+v. The geometric quotient is therefore congruent to k modulo p^(h+v). Multiplying the terms with exponent μ(d/t) and using the same sum Σ_(t|d,N|t) μ(d/t)=1_(d=N) proves (4).

Revisit the three primitive rays of §2 and §6, for any finite number of disjoint blocks for each eligible seed in a dyad [Y/2,Y]. The resulting rational numbers P_D, P_N/k, P_1 are jointly multiplicatively independent. Indeed each has an actual primitive witness prime q0,q1,q2 respectively, from its own rank family exclusively. All witness primes exceed Y by §§3,6, so they cannot be any of the seeds or denominator primes from the dyadic bank. The only possible nonprimitive factors in raw pure blocks are their own seeds, and the mixed and prime-power blocks have none. Distinct block rank inventories are disjoint (including across seeds and across all three types, as proved above), so each witness prime is private to its own generator. Taking its valuation in a multiplicative relation forces the generator exponent to vanish. This gives three independent literal rational congruence generators per marked seed and per block, not merely independent colored labels. The third has exact depth h+v from (3); the first two can have larger depths. In the single-rank SW regime, at every ray position these exact p^h congruences are respectively

    Φ_(D ℓ^a)(2) ≡ 1,   Φ_(N ℓ^a)(2) ≡ ℓ,   Φ_(ℓ^a)(2) ≡ 1 (mod p^h),

and the last is not congruent to 1 modulo p^(h+1). Here v_p(ℓ−1)=0. These literal consequences hold for a completely unrestricted lower spectrum.

Independence is over the rational multiplicative group; it does not imply independence of reductions in the finite unit group, and gives no unrestricted squareowner contradiction.

## 8. Prime native rank: four exact-depth divisor rays, plus the cancellation ray

Now specialize to the important actual plus-one prime-row case N=2r with r≥5 prime and h≥2 (native squareowner p²|2^r+1). In §§1–7 use the shorter u=ord_Nℓ and consecutive blocks A=0,u,2u,..., so ℓ^A≡1 modN. Put v=v_p(k−1), k=ℓ^u, and C=(2^N−1)/p^h mod p≠0. Then for EVERY d coprime to ℓ, the rational generator from (4) satisfies the first-missing-digit formula

    P_d/k^(1_(d=N))
      ≡ 1+p^(h+v)·(C/N)ℓ^A((k−1)/p^v) S_d      (mod p^(h+v+1)),
    S_d=Σ_(t|d) μ(d/t) t F(2^t modp),
    F(z)=z/(z−1) for z≠1, and F(1)=1/2.                 (5)

To verify, if N∤t the ratio in the proof of (4) is 1 plus the actual exponent difference in its numerator divided by the unit denominator. Since 2^(tℓ^A(k−1))≡1+p^(h+v) C(tℓ^A/N)((k−1)/p^v) modp^(h+v+1) (binomial expansion or LTE including the quotient unit), and ℓ^A≡1 modN, this gives the indicated nonsingular F(2^t) term. If N|t, the geometric quotient divided by k has leading correction w(k−1)/2, with w≡p^h C tℓ^A/N modp^(h+1). The higher terms i≥2 have valuation ≥ih+v−v_p((i+1)!)≥h+v+1 by h≥2 and odd p. This gives the F(1)=1/2 term. Multiplication with exponents μ adds their first coefficients, proving (5). The same computation allows p|t; these coefficients merely vanish modulo p.

At the four divisor ranks d|N, the sums reduce to explicit nonzero rational values:
    
    S_1=2,       S_2=2/3,       S_r=(r−4)/2,       S_N=(3r−4)/6.

Indeed actual 2^r≡−1 modp, F(2)=2, F(4)=4/3, F(−1)=1/2, F(1)=1/2. For r≥5 the first three are nonzero modulo p>N. For S_N, 0<3r−4<2p and p≡1 mod2r; equality 3r−4=p would force r=5,p=11, not a squareowner (2^5+1=33). Thus every S_d above is nonzero. All four generators P_1,P_2,P_r,P_N/k have EXACT congruence valuation h+v (difference from 1), for each seed and every consecutive block.

The marked bank can further exclude seeds with D=ord_ℓ2 dividing N (D=2,r,N, since D=1 impossible). D=2 means ℓ=3. D=r and D=N are negligible by the same BT argument using growing r or N in §3, or the actual finite factor inventory when r small. Under this extra exclusion all four divisor-rank families dℓ^a, d|N, contain only primitive primes: as before the only possible nonprimitive odd prime q would divide dℓ^a, with q=ℓ impossible by D≠d, and q|N impossible by the excluded support ℓ|ord_q2. Their factors are also p-units. The exact nonzero normalized log at depth h+v−1 gives one actual primitive nonzero weighted contribution modulo p^(h+v) from EVERY one of the four blocks (for the mixed block, choose the first-color witness already supplied by (1): the normalized generator subtracts the seed log, so its exact high depth alone would not show an individual mixed-factor high log). The pure cancellation block d=D still has its distinct first-color primitive witness.

Consequently the almost-linear dyadic seed pool now supports genuine disjoint six-vertex sets consisting of the seed and FIVE primitive witnesses per consecutive block, all exceeding Y: only d=1 needs the odd-rank observation q≡1 mod2ℓ^a. The rank families for d|N are disjoint across seeds because ℓ∤N, and they do not intersect any pure cancellation family from another seed: equality Dℓ^a=d0ℓ'^b with d0|N requires ℓ=ℓ', then D=d0 excluded. All five rational generators P_D,P_1,P_2,P_r,P_N/k are jointly multiplicatively independent by their private primitive witnesses. Four have exact congruence valuation h+v and the cancellation generator has valuation at least h+v. This remains valid with dense lower spectrum and arbitrary high native owner. The prime-rank assumption is used only in the explicit evaluations of S_d and the extra D|N sieve. There is still no implication that any selected witness is itself a squareowner.

## 9. Growing menu: logarithmically many exact-depth primitive rays for EVERY seed

The first-missing-digit expansion (5) itself was derived for any ordinary integer order N and h≥2, provided A is a multiple of u=ord_Nℓ. The explicit four-divisor evaluations in §8 used N=2r, but a much broader growing menu follows without prime rank. Let any genuine base-two Wieferich prime p be given, with N=ord_p2 and h≥2. Put H=floor(log p/(8 log2)) and choose the menu M of integers 1≤d≤H with σ(d)≤4d, where σ(d)=Σ_(t|d)t. It has cardinal at least H/2: indeed

    Σ_(d≤H) σ(d)/d = Σ_(j≤H) (1/j) floor(H/j) ≤ ζ(2)H < 2H,

so at most H/2 integers exceed 4. We also have N>log_2 p>H because p|2^N−1. Thus all the terms in S_d from (5) are nonsingular for d∈M, and S_d is the reduction modulo p of the actual rational number

    S_d^Q = Σ_(t|d) μ(d/t) t 2^t/(2^t−1)
          = φ(d) + Σ_(t|d) μ(d/t) t/(2^t−1).

This rational number is strictly positive: the absolute value of the second sum is strictly less than Σ_(t≥1) t/2^(t−1)=4; hence positivity when φ(d)≥4. The only exceptions to that range are d=1,2,3,4,6, and direct summation gives S_d^Q=2,2/3,10/7,8/5,2 respectively, all positive. Use the common integer denominator Q_d=∏_(t|d)(2^t−1), a p-unit. The nonzero positive integer Q_d S_d^Q is at most (d+4)2^σ(d) ≤ (d+4)2^(4d) ≤(H+4)√p <p for all sufficiently large p. It therefore remains nonzero modulo p for every d in this growing menu.

For each eligible seed ℓ in the dyad [Y/2,Y], Y=p^η with fixed η>0, we have ℓ>H for all sufficiently large p. Exclude the at most one menu element d=D=ord_ℓ2, preserving ≫log p elements. For each remaining d, all rational prime factors of Φ_(dℓ^a)(2), a≥1, are genuine primitives. Indeed any nonprimitive prime q must be the largest prime factor of its rank, necessarily ℓ since d<ℓ; this would force D=d, excluded. Also p cannot divide these factors because N and Np^j do not contain ℓ∤Np. For every consecutive block A=0,u,2u,..., (5) applies and S_d≠0 gives

    v_p(P_d−1)=h+v_p(ℓ^u−1).

This is an exact congruence depth for each of the ≫log p independent original binary cyclotomic blocks, regardless of whether the lower wild spectrum is zero or dense. It follows that at least one actual genuine primitive contribution in that block has normalized log of valuation ≤h+v_p(ℓ^u−1)−1, and its primitive prime exceeds Y (as before use rank≥2ℓ for d≥2, or 2ℓ^a|q−1 for d=1).

The small-d rank families are mutually disjoint across both seeds and d: their largest prime factor is their own seed ℓ, and after that prime-power is removed the residual d is unique. They do not intersect any pure D cancellation or mixed N transfer family, using the earlier disjointness proof, with d=D excluded and d<N. Therefore every block in the nearly p^η/logp seed pool now has ≫log p exact-depth primitive witnesses and multiplicatively independent literal integer generators, in addition to the earlier two rays. Across the pool this supplies ≫_η p^η distinct private primitive witnesses and independent exact-depth integer congruence generators per block position. The independence uses the same private-prime valuation proof as §7 (all witnesses exceed Y). When ℓ≡1 modN in the SW regime, u=1,v=0, every single Φ_(dℓ^a)(2) in this menu has exact p-adic congruence valuation h at every ray position a≥1. No absolute upper height on the actual owner p is imposed. This growing-menu theorem does not need a prime native rank at all.

This is a stronger actual depth profile, not a claim of squarefree-infinitude: the private primitive witnesses need not be repeated at their own ranks, and the joint arithmetic of these actual congruence banks across distinct native owners has not been shown to force a contradiction.

## 10. All-rough integer version with the marked source canceled

There is also an entirely integer Y-rough version of the source congruence bank. In the pure cancellation block P_D, the only nonprimitive prime is the seed ℓ, occurring once in each of the u factors, hence with total exponent u. In the mixed block P_N every prime is primitive and ℓ is absent. Thus

    G = (P_D/ℓ^u) P_N = P_D · (P_N/k)

is a positive INTEGER, with no prime factor ≤Y: all remaining primes are genuine primitive factors at ranks Dℓ^a or Nℓ^b with D,N≥2, hence q>2ℓ≥Y. By (4), G≡1 mod p^(h+v). Both of its actual first-color witnesses are retained after cancellation of the nonprimitive seed. The exact-depth growing-menu P_d blocks of §9 are likewise positive integers and Y-rough because every factor is primitive and even the d=1 order gives q≥2ℓ^a+1. Replacing the two original generators P_D, P_N/k by their product G removes the marked seed from the generating bank altogether while preserving rational multiplicative independence (private primitive source proof). Thus each eligible seed yields ≫log p jointly independent Y-rough actual integer congruence generators, including that combined two-ray generator and the exact-depth small-d generators, per block, even at arbitrary high native W p. This optional simplification makes no new rarity or squareowner claim.
