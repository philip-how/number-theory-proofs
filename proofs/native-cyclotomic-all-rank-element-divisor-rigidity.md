# Divisors of native cyclotomic binomials at arbitrary odd ranks

AI-assisted research proof, 27 December 2026. This extends the prime-power-rank element-divisor classification to every odd rank using the classical theorems of Loxton and Mann. It is an element-factorization and ideal-class statement, not rational squarefreeness or a solution of Erdős #1102. No priority claim is made.

**Theorem.** Let C=1 or a power of two, n an odd positive integer, U a primitive C-th root (U=1 if C=1), ζ a primitive n-th root, z=Uζ, and K=Q(z). Put α=2−z. For each fixed ε>0, uniformly in C, for sufficiently large n and integers

    1≤t≤(1−ε) log log n/(2 log 9),

every integral element divisor γ of α^t is, up to a unit of O_K, one of:
* α^k, 0≤k≤t, except in the two cases below.
* C=4: A_-^k_- A_+^k_+, 0≤k_±≤t, where ρ∈Q(i), ρ²=2/U, and A_±=ζ^((n+1)/2)±ρ.
* C=2 and n=3^j: λ^u(α/λ)^k, 0≤u,k≤t, where λ=1−ζ.

In particular, outside the two explicit splits α is irreducible in the full ring of integers for all sufficiently large odd n; in the split cases each stated nonunit limb is irreducible. The result holds when n has arbitrarily many prime factors, without a prime-height cap. For odd prime-power ranks the sharper elementary bound (1−ε)log log n/log 9 is given in the [separate prime-power-rank proof](fermat-native-element-divisor-rigidity.md).

## 1. Small-house symmetrization and roots in the actual field

Set q=(α^t/γ)barγ, an algebraic integer of K. Exactly q bar q=(α barα)^t, so every complex absolute value of q is at most 3^t. [Loxton, Acta Arith. 22 (1972), Theorem 1](https://doi.org/10.4064/aa-22-1-69-85) implies for any fixed δ>0 that q is a sum of S≤B_δ 9^((1+δ)t) roots of unity. Indeed his inequality bounds the house squared below by S^(1−o(1)); equivalently S is O_δ(house^(2+2δ)). Repeated roots are allowed.

We can assume all these roots belong to K without increasing S. Let M0=Cn if C≥2 and M0=2n if C=1; K=Q(μ_M0), M0 even. Take a multiple M of M0 containing every root of a chosen short representation. For each prime p with v_p(M)>v_p(M0), remove one power of p as follows. Write F=Q(μ_(M/p)) and a=v_p(M).
* If a≥2, [Q(μ_M):F]=p, with the powers 1, ξ,...,ξ^(p−1) of a primitive p^a-th root ξ an F-basis. Every root in μ_M is a root in F times one of these powers. Group the representation by that power. Since q is in F, the constant coefficient equals q, giving a shorter or equally long representation in F.
* If a=1, p is odd because M0 is even. The powers 1,ξ,...,ξ^(p−1) of a primitive p-th root have precisely the single F-linear relation sum ξ^j=0. Write the grouped representation q=Σ c_j ξ^j, where each c_j sums the original roots of unity in F after removing ξ^j. Since q∈F, c_0−q=c_j for all j≥1. Thus q=c_0−c_j for any j≥1. Negation preserves roots of unity in F (its conductor is even), and the number of summands is no greater than the original S.

Iterating reaches M0. Hence write q=Σ_{i=1}^S ξ_i, ξ_i∈μ_M0. In particular z also belongs to this cyclic group, of order Cn (or n when C=1).

## 2. Exact lifting of the norm identity using Mann

Take the free abelian group H with S+1 basis vectors x_i and g. Map H to μ_M0 by x_i→ξ_i and g→z. Use additive notation in H, writing [v] for its group-ring monomial. Define Q=Σ[x_i] and D=2−[g]. Let the involution star invert group elements and conjugate scalar coefficients.

The expression Q Q*−(D D*)^t has a list with at most L=S²+2t+1 rational-coefficient terms (expand the first part as S² individual terms; the second is a Laurent polynomial of exponents −t,...,t in [g]; omit zero coefficients). Under the actual root-of-unity map the list sums to zero by the norm identity. Partition the finite list into minimal nonempty zero-sum sublists by repeatedly choosing an inclusion-minimal zero sublist. [Mann, Mathematika 12 (1965), 107–117, Theorem 1](https://doi.org/10.1112/S0025579300005210) says that in a minimal rational linear relation of length at most L, the ratio of every two roots has order dividing the squarefree integer R=∏_{p prime≤L}p. This applies even if terms repeat; a repeated pair canceling is itself a minimal sublist of length two, and repeated terms in a longer minimal relation can be grouped without increasing length.

For every sublist choose one exponent vector v0 from it and impose the relations R(v−v0)=0 for every exponent vector v in that sublist. They all map to zero under the actual map. Let G be the finitely generated abelian quotient and T its torsion subgroup. Its exponent (take 1 if T=0) satisfies

    exp(T) ≤ R (4+2t)^(S+1).                                (1)

To prove this, form the integer relation matrix B from rows v−v0; each vector is either x_i−x_j or b g, |b|≤t. Its rows have Euclidean norm ≤4+2t. The nonzero Smith invariants d_1|...|d_u of B satisfy d_u≤∏d_j≤(4+2t)^u, since their product is the gcd of the nonzero maximal minors, each bounded by Hadamard. Multiplication of the entire matrix by R multiplies each nonzero invariant by R. Thus exp(T)=R d_u when rank u is positive, giving (1); rank zero is immediate. This uses the exponent, not the generally larger order of T.

Chebyshev's elementary bound log R=O(L) gives

    log exp(T) ≤ O(S²+t+(S+1)log(4+2t)).

Choose δ>0 sufficiently small depending on ε so (1+δ)(1−ε)<1. The assumed t bound and Loxton estimate imply S²=O_δ((log n)^((1+δ)(1−ε)))=o(log n), and the other terms are o(log n). Thus exp(T)<n uniformly for sufficiently large n, while g maps to a root of order Cn≥n. Consequently the free projection of g in G/T is nonzero.

Split G as G_free⊕T, and use the actual character χ:T→μ_M0⊂K. Let E=Q(χ(T))⊂K. The homomorphism from Q[G] to E[G_free] substitutes each torsion element by its image under χ and each free element by its Laurent monomial. It respects the involution star. Within each zero sublist every difference v−v0 is torsion by the imposed relations; its scalar χ-value is exactly the original ratio of roots. The contribution of that sublist therefore becomes one common monomial/scalar times the original zero sum divided by the image of v0, and vanishes exactly. Combining all sublists gives the ordinary Laurent-ring identity

    Q_lift Q_lift*=(A A*)^t,                                   (2)

with A=2−ηY^ℓ, where the free projection of g is ℓ times a primitive group element, ℓ≥1, Y its monomial and η=χ(g_T) a root of unity in E. Under the evaluation homomorphism E[G_free]→K determined by the actual map, ηY^ℓ specializes to z and Q_lift to q. All coefficients of Q_lift are integral, since its original coefficients are 1 and each substituted torsion character is a root of unity.

## 3. Binomial factors and their specialization

Extend the primitive free element to a basis; the Laurent ring is a UFD over E, with variable Y and possibly others. The polynomial Y^ℓ−2/η is irreducible over E, or splits into exactly two irreducible factors Y^(ℓ/2)±b (ℓ even, b²=2/η in E). Here is the proof of this claim including large cyclotomic fields. Take a cyclotomic extension E' of E containing all ℓ-th roots of unity and an ℓ-th root of η^(−1). The splitting field of X^ℓ−2 over E' is E'(2^(1/ℓ)), a cyclic Kummer extension of degree d|ℓ. Its Galois ratios comprise the subgroup of order d of μ_ℓ; thus 2^(d/ℓ) belongs to E'. If ℓ/d>2, this positive real pure radical has a non-Galois rational field (Eisenstein and the nonreal conjugates of X^(ℓ/d)−2), impossible in an abelian extension. So d≥ℓ/2. Every factor over E has degree at least d; reducibility forces two factors each of degree ℓ/2, coinciding with the two cosets of the cyclic Kummer action over E'. Those factors are precisely Y^(ℓ/2)±b and their coefficients show b∈E. Conversely such a square root yields the two factors. Adjoining the other independent Laurent variables does not change irreducibility.

If this split occurs, specializing b/Y^(ℓ/2) gives a square root of 2/z in K. This requires C=4: the n-th root component has a square root in K (n odd), and the question is whether sqrt(2/U) belongs to K. For C≥8, K contains sqrt2, and the latter square root would give a primitive 2C-th root in K, impossible by the cyclotomic degree ratio two. For C=2, sqrt(−2) in K would give sqrt2 after adjoining i, and thus a primitive eighth root in Q(μ_(4n)), again contradicting the degree ratio. For C=1 the same contradiction follows if sqrt2 lies in Q(μ_n)⊂Q(μ_(4n)); for C=4, explicitly ρ=1∓i works. Thus, when C=4 and a split occurs, writing y for the specialization of Y, we have (b/y^(ℓ/2))²=2/z=(ρ/ζ^((n+1)/2))². Consequently the two factors specialize up to root-of-unity scalars to ζ^((n+1)/2)±ρ (possibly interchanged). This directly handles any 2-part of the torsion coefficient η. If the lifted binomial is irreducible and C=4, its specialization α is still the product of both fixed limbs up to a unit, so both exponents will be equal.

In (2) the factors of A and A* are distinct because their roots in Y have respective absolute values 2^(1/ℓ) and 2^(−1/ℓ). Factor A into either the primitive integral binomial itself or its two monic integral factors (up to the scalar root of unity −η). Write B_i for these factors. UFD factorization in (2) shows

    Q_lift = e [monomial] ∏_i B_i^(t−k_i)(B_i*)^k_i,

for 0≤k_i≤t, e∈E with e·conj(e)=1. Indeed each pair of star-conjugate factors occurs to exponent t in (2); scalar comparison gives e·conj(e)=1. All the B_i and B_i* have content ideal one, since each has a unit coefficient. The same holds for their product by the local Gauss lemma at every prime ideal of O_E. Since Q_lift is integral, e is integral, and e·conj(e)=1 makes e a unit. Thus evaluation sends the leading monomial and scalar to a unit of O_K. Evaluating gives q, up to a unit, as the matching products of powers of α and barα, or of each fixed limb and its conjugate.

## 4. Recovering the integral divisor and class consequence

Only a prime over 3 can divide both α and barα, because 2α+z barα=3. At such a prime z reduces to −1, of order two, while reduction preserves its prime-to-3 order. Therefore this is possible only for C=2 and n=3^j (including j≥1 for large n). There λ=1−ζ generates the unique prime over 3 and α=3−λ, with v_λ(α)=1 because v_λ(3)=φ(n)>1. This common conjugation-invariant prime can contribute any exponent u between zero and t. In the C=4 case the two limbs differ by 2ρ, supported only over 2, and their product up to a unit is α, a unit at primes over 2. Hence they are coprime. Each is also coprime with the conjugate of either limb. At any non-common prime P|α, since γ|α^t, v_P(barγ)=0. Comparing the evaluation formula in §3 with q=α^t barγ/γ gives v_P(γ)=k_i v_P(B_i specialization). At primes outside α the valuation of γ is zero; the exceptional λ exponent is as described. Equality of principal ideals proves the associated-divisor classification.

For completeness these factors really are nonunits for large n, uniformly in C. For any complex w of modulus A>1, the cyclotomic product formula gives

    |Φ_n(w)|=A^φ(n) ∏_{d|n}|1−w^(−d)|^μ(n/d) ≥ c_A A^φ(n),

where c_A>0 is independent of w,n: the total absolute log-error is bounded by the convergent sum over all d≥1 of −log(1−A^(−d)). Apply this to w=2/U, or to w=±ρ for the C=4 limbs in the norm over Q(U). Since φ(n) tends to infinity, their norms grow; in the ramified case the norm of α/λ is divided by just 3. This proves the irreducibility conclusion from t=1.

Let p be an actual prime of ord_p(2)=Cn, with h=v_p(2^(Cn)−1)≥2. It splits completely in K, and exactly one prime P above p divides α, with exact valuation h (specialize z to the unique primitive Cn-th root reducing to 2, then use the simple-root Hensel valuation of X^(Cn)−1). Let L be its containing limb (α, one of the C4 limbs, or stripped α/λ). If m is the order of the class [P] in the ideal class group, a generator γ of P^m divides α^ceil(m/h). Therefore for a limb with any other prime support the classification forces

    m/h ≥ (1−o(1)) log log n/(2 log 9),

uniformly without a bound on p or h. If the limb is pure P^h, its class order is exactly h for sufficiently large n, by applying t=1. None of these constraints prohibit a nonprincipal isolated square owner or prove infinitely many squarefree terms. 

The lifting, field-of-definition reduction, factorization, ramification and class-order arguments were independently rechecked in a separate AI proof audit. This is not a human referee report.
