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
