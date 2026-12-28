# Uniform fundamental unit in all actual +3 cubic fields
28 December 2026. AI-assisted proof; no priority claim. This removes all square-part-size hypotheses from the previous fundamental-unit/conductor theorem; it does not exclude arbitrary actual singleton p².

## 1. Field and explicit unit
For n=3k+u≥3, u∈{0,1,2}, let A=2^n+3=T z² and M=Q(θ), θ^3+9·2^(k+u)θ+18·2^u=0, as in [the cubic conductor-field theorem](dyadic-plus3-cubic-conductor-owner-transfer.md). Then
    ε=1+2^(k−1)θ,
    f_ε(X)=(X−1)^3+B X, B=9·2^(n−2).
The cubic polynomial is monic integral, constant −1. It is irreducible by rational-root test (±1 not roots). It has one real root ε∈(0,1) since derivative 3(X−1)²+B>0. Norm ε=+1. From Bε=(1−ε)^3,
    (1−1/B)^3/B≤ε≤1/B.
Hence ε^(-1)≤8B≤2^(n+5), and R_ε=−log ε=log B+O(1/B)=n log2+O(1). The other two conjugates have common modulus ε^(-1/2). The ordinary regulator equals the log of the smallest positive norm-one unit >1, because multiplying any unit by −1 changes its sign of norm (degree3) without changing absolute log.

## 2. Exact dyadic residue structure, odd root exclusion
For u=0,1 the dyadic Newton polygon of θ polynomial is one segment of slope −(u+1)/3: points (0,u+1),(1,k+u),(3,0), middle above the segment. Thus all roots have valuation (u+1)/3, extension totally ramified cubic at2, residue F2. For u=2 put y=θ/2, integral root of Y³+9·2^k Y+9. Its reduction Y³+1=(Y+1)(Y²+Y+1) is separable in F2, so the dyadic étale algebra is Q2 times the unramified quadratic, residues F2 and F4. These statements concern maximal local orders, independent of z; in u=0,1 denominator3 forces local ramification index3; in u=2 separable reduction gives a maximal order locally.
At every dyadic prime P of M,
    v_P(ε−1)=e(P/2)(k−1)+v_P(θ)≥e(P/2)(k−1).
Suppose ε=ν^ℓ for an odd prime ℓ≥5. Then ν algebraic integral unit (root of X^ℓ−ε over O_M) of norm1, positive real ν=ε^(1/ℓ). Since ε≡1 mod P for k≥2, residue ν has order dividing ℓ and the residue unit group order1 or3, hence ν≡1 mod P. Because ℓ odd, the factor 1+ν+⋯+ν^(ℓ−1) is a local unit (residue ℓ=1 characteristic2), so exact v_P(ν−1)=v_P(ε−1). Therefore ν−1 is nonzero divisible by 2^(k−1) in O_M and
    |N(ν−1)|≥2^(3(k−1))≥2^(n−5).
Archimedean conjugates give
    |N(ν−1)|=(1−ν_real)|ν_complex−1|²
          ≤(1+ε^(-1/(2ℓ)))²≤4(8B)^(1/ℓ)≤2^(n/5+3).
Contradiction for n>10. Thus no odd prime power ℓ≥5 for n≥11, uniformly even when square part z is exponentially large.
For n=3…10, A values 11,19,35=5·7,67,131,259=7·37,515=5·103,1027=13·79 are squarefree, hence |disc M|≥81·2^n by the earlier exact cubic discriminant theorem. If ν^ℓ=ε, all differences of conjugates of ν ≤2ε^(-1/(2ℓ)), so |disc M|≤disc abs minpoly(ν)≤64ε^(-3/ℓ)≤64(5·2^n)^(3/5) using B≥18 and ε^(-1)≤2B. But 81·2^n>64(5·2^n)^(3/5) for all n≥3 (already at n=3, ratio increases), contradiction. This finite range is thus also covered.

## 3. Cubes and squares, including exact n=17 exception
These trace arguments reproduce the earlier proof, independent of z.
If ε=ν³, ν integral norm1, let t=Tr ν and s be its second elementary symmetric coefficient. Then
    t³−3ts+3=3,   s³−3st+3=3+B.
Either t=0, giving s³=B impossible since v3(B)=2, or t²=3s so t=3v,s=3v², giving B=27v³(v³−1), also impossible by v3(B)=2. Thus no cube.
If ε=ν², replace ν by −ν if needed for norm1. Traces satisfy t²−2s=3, s²−2t=3+B. Thus t odd and
    (t+1)^3(t−3)=4B=9·2^n.
Factors t+1 and t−3 have the same sign and gcd dividing4; 3∤t+1 because v3 RHS=2. Hence t+1=±2^a, t−3=±9·2^b, same sign, a,b≥1, 3a+b=n, min(a,b)≤2. Positive sign requires a≥3, so b=1,2 gives 2^a=22 or40 impossible. Negative sign with a=1,2 gives 9·2^b=6 or8 impossible; b=1 gives 2^a=14 impossible, b=2 gives 2^a=32, a=5. Exactly t=−33,n=17.
At n=17 set t=−33,s=(t²−3)/2=543 and ν=(tε+1)/(ε+s). Its square is ε: numerator²−ε denominator²=−ε³+(t²−2s)ε²+(2t−s²)ε+1=−f_ε(ε)=0. In particular ν integral unit, satisfies ν³+33ν²+543ν−1=0 by its defining relation, and positive real <1 since numerator 1−33ε>0. It generates M and Norm ν=1. It cannot be a cube or other odd prime power, since then ε would be such a power already excluded. It cannot be a square: if ν=ξ² with norm1 choice, tξ=a odd, sξ=b, then a²−2b=−33, b²−2a=543, so
    a⁴+66a²−8a−1083=0.
For |a|≤3, expression negative since 81+594+24<1083; for |a|≥5 it is positive (a⁴+66a²−8|a| already exceeds1083 and increases). No odd integer a. Therefore ν is the fundamental positive norm1 unit <1 at n17, and ε=ν².
By the unit rank1, if ε (or ν) were not fundamental it would be a proper prime power of a positive norm1 unit. All possibilities excluded. Hence ε is fundamental for every n≥3 except n17, whose fundamental unit is its positive square root ν. Note A_17=131075=5²·7²·107, so this exceptional row has two owners, not singleton.

## 4. Consequences
The actual cubic fields M_n are pairwise nonisomorphic for distinct n≥3. A field isomorphism preserves the unique real embedding and its fundamental positive norm1 unit <1. For n≠17 that unit has trace3 and second coefficient 3+B determining n; n17's fundamental trace is −33, so it cannot equal any other. This injectivity removes previous z restrictions entirely.
The local conductor tower Picard kernel calculations in [the previous depth-tower note](dyadic-plus3-cubic-fundamental-unit-depth-tower.md) are now unconditional for n≥3 except the one n17 multiple-owner exception. In particular every actual singleton p² owner, with no upper bound on p or z, gives local quadratic order at p index p and stable cyclic Picard kernel C_(p−χ) at conductor p^s for all s≥1, χ=(-T/p). No class-order contradiction has been derived; nonmaximal Picard group may be arbitrarily large. At n17 depth2 owners p=5,7 are inert in quadratic component (χ=-1); ν²=ε has scalar repeated residue -1/2, which is a nonsquare in F5 and F7. Thus ν_Q/barν_Q has nontrivial tame sign order2, anti-invariant log exact valuation1 as ε divided by2 locally. Picard kernels stable order (p+1)/2=3,4 respectively. Exact-once depth unchanged.

## 5. Uniform repeated-kernel count
Fix T arising as a parity kernel in an actual A=2^n+3. Put K0=Q√(-T), r3=dim_F3 Cl(K0)[3]. Recall the exact S3 cubic normal closure L/K0 with anti-invariant primitive order3 ray character of conductor (9) for n≡2 mod3 or (18) otherwise. The proof of uniform fundamental ε now makes the actual cubic fields M_n pairwise nonisomorphic for all n≥3. Thus distinct actual n give distinct cubic extensions (an S3 closure has conjugate, isomorphic cubic subfields).

For modulus (9), the 3-primary part of the local units is the additive principal-unit quotient 1+3O/9O ≅ O/3O (the residue-unit order is prime to3 whether split or inert). Its anti-invariant subspace under quadratic conjugation has dimension1: in the split case the two F3 coordinates are exchanged; inert case Frobenius on F9 has ± eigenspaces each dimension1. Global units ±1 contribute no 3-torsion. Exact conductor (9) requires a nonzero restriction on this local anti-invariant line (conductor exponent2; no tame order3 quotient at3), giving at most two choices. Each extendable restriction has fiber size at most 3^r3, because any two ray characters with the same restriction differ by an unramified order-dividing3 character. Hence at most 2·3^r3 primitive anti-invariant characters of conductor9, at most 3^r3 distinct cyclic cubic extensions after pairing inverses.

For modulus (18), add the inert dyadic local residue F4×=C3 with conjugation Frobenius inversion, giving a second anti-invariant line. Exact conductor18 requires nonzero on both local lines, so at most 4·3^r3 characters, at most 2·3^r3 extensions. Therefore the total number of actual n≥3 with this fixed T is at most 3^(r3+1) without a height cutoff. Finite n=1,2 can be treated separately; T from these is 5,7 respectively. In particular r3=0 gives at most three such rows. This can improve the separate quartic orientation count O(2^ω(T)), and fixed T already determines n parity by T≡(-1)^n mod3. Not an owner exclusion.
