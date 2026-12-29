# Classical valuation-mass proof of trace-three cubic fundamental units

AI-assisted theorem, 29 December 2026. This gives a fully classical proof of the [reverse factorial exact-unit theorem](factorial-reverse-cubic-exact-fundamental-unit.md), removing its named effective Ridout and Baker–Wüstholz inputs. The proof uses the pointwise factorial valuation-mass asymptotic (1) in [factorial valuation masses and Pell primitivity](factorial-valuation-mass-pell-primitivity.md), attributed there to Ma Yicen's broader [Theorem 1.1](https://arxiv.org/abs/2609.37460), with an independent proof via classical exponential sums also given there. In fact the unit criterion below for a general integer N is elementary.

## 1. A general elementary criterion

Let N be a positive integer and ε the real root of

    f(Z)=(Z−1)³+NZ = Z³−3Z²+(N+3)Z−1.

This polynomial is monic, strictly increasing over the real line, and its unique real root lies in (0,1). Thus it is irreducible over Q by the rational root theorem. Let K=Q(ε), a cubic field of signature (1,1). The root ε is an integral, positive norm-one unit, with

    1/ε = N+3−3ε+ε² ≤ N+3.

Write

    M_3(N)= Σ_{p: 3∤v_p(N)} v_p(N) log p,
    m(N)=max_{p|N} v_p(N) log p,

with the maximum zero when N=1. These use the full valuations rather than just the radical.

**Theorem.** If

    M_3(N)−m(N) > (1/2)log(N+3)+log 4,                      (1)

then ε is the fundamental positive unit in K, choosing the convention that the real value lies below one. Thus the entire maximal-order unit group already lies in Z[ε].

**Proof.** The unit rank is one; all positive-at-the-real-place units have norm one. If ε is a proper power, choose a prime ℓ dividing its exponent and a positive integral unit ν with ε=ν^ℓ, 0<ν<1 at the real place. We eliminate both ℓ≠3 and ℓ=3 uniformly.

For any rational prime p with v_p(N) not divisible by 3, the identity

    (ε−1)³=−Nε

forces K to be totally ramified at p. In fact at any prime P over p,

    3 v_P(ε−1)=e(P/p)v_p(N),

where ε is a unit and v_P is normalized to integral values. Since 3∤v_p(N), the ramification index is divisible by 3; the degree of K is 3, so there is one prime P, e=3, and residue field F_p. Necessarily v_P(ε−1)=v_p(N).

Suppose first ℓ≠3. In this residue field the norm of any unit equals the cube of its residue: multiplication on O_K/pO_K preserves the three-step local filtration, with each one-dimensional F_p quotient acted on by the same residue. In particular ν³≡1 mod P, since its norm is 1. Also ν^ℓ=ε≡1 mod P, so gcd(ℓ,3)=1 implies ν≡1 mod P. If additionally p≠ℓ, the geometric sum (ν^ℓ−1)/(ν−1) is congruent to ℓ modulo P and is a unit there. Therefore

    v_p(|Norm_K/Q(ν−1)|)
        = v_P(ν−1)
        = v_P(ε−1)
        = v_p(N).

The first equality uses residue degree one and uniqueness of P. This applies to every prime counted by M_3(N) except possibly ℓ. Hence

    log |Norm(ν−1)| ≥ M_3(N)−m(N).

On the other hand the two complex conjugates of ν have absolute value ν^(−1/2), and

    |Norm(ν−1)| = (1−ν)|ν₂−1|²
                ≤ (1+ν^(−1/2))²
                ≤ 4 ν^(−1)=4 ε^(−1/ℓ).

Its logarithm is at most log 4 + (1/2)log(N+3), contradicting (1).

It remains to consider ℓ=3. Let a=Tr ν and b=Tr ν^−1, integers since ν is an integral unit. Newton's identities for the three conjugates (norm one) give

    Tr(ν³)=a³−3ab+3 = Tr ε=3,
    Tr(ν^−3)=b³−3ab+3 = Tr ε^−1=N+3.

Thus a(a²−3b)=0, b³−3ab=N. If a=0, N=b³, making M_3(N)=0 contrary to (1). Otherwise a=3t and b=3t² with t an integer, and

    N=27 t³(t³−1).

Since t and t³−1 are coprime, every prime p≠3 counted in M_3(N) divides t³−1 to its full valuation in N. Consequently

    log |t³−1| ≥ M_3(N)−m(N).

As N>0, the consecutive integers t³ and t³−1 have positive product N/27. Their absolute values differ by one, so |t³−1|≤1+sqrt(N/27) ≤4 sqrt(N+3). This again contradicts (1). ∎

The criterion imposes no condition on a squarefree row, conductor, field discriminant or hypothetical owner. It excludes every possible exponent prime without an a priori bound on those primes.

## 2. Fixed normalized factorials

Fix a positive integer c, and for all sufficiently large n put N=27 n!/(4c), an integer. The pointwise valuation-mass theorem for factorials with modulus 3 states that for each residue class a mod 3,

    Σ_{p≤n, v_p(n!)≡a mod3} v_p(n!) log p
         = (1/3+o(1)) n log n.

Multiplying by the fixed rational 27/(4c) changes valuations only at fixed primes, each of which has full weight O_c(n), including their possible change of residue class. It follows that

    M_3(N)=(2/3+o(1)) n log n,
    log N=(1+o(1)) n log n,
    m(N)=O_c(n).

For the last bound use Legendre's estimate v_p(n!)≤n/(p−1) and log p/(p−1)≤log 2, together with the fixed-factor corrections. Thus (1) holds for all sufficiently large n. The trace-three cubic unit ε is fundamental unconditionally using only the classical valuation-mass input.

For the reverse factorial field in the preceding note, write n!=R U³ and θ³+3cRUθ+2c²R=0. The element 1+3Uθ/(2c) has precisely this minimal polynomial, and it belongs to Z[θ] for all large n. Consequently the exact-unit statement, including equality of the maximal and generated order unit groups and regulator log N+O(1/N), is now a classical unconditional result, without any effective Ridout input or complex logarithmic-form bounds. All its subsequent conductor and class-group consequences that used the named effective theorem may instead use the present proof.

Neither this theorem nor the exact conductor computation determines whether arbitrary exterior repeated primes occur. In particular the fixed-shift squarefree-infinitude question of Erdős #1102 remains open.
