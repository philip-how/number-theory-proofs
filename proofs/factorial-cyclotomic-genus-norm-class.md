# Full cyclotomic genus quotients of pure shifted-factorial fields

Unconditional structural result for actual exterior factorial owners. In contrast to a restriction on a chosen generator's polynomial profile, the obstruction below concerns **all** principal ideal powers, independently of the representation or height of a generator. It still does not exclude a nonprincipal actual square owner.

## 1. Statement and actual-factor consequences

Fix a positive integer c. For sufficiently large integer n, put F=n!/c (an integer). Choose any nonempty subset of primes

    Q = {q_1,...,q_k} ⊂ (n/2,n],
    B=∏_(q∈Q) q,       r=lcm_(q∈Q)(q−1).

Let θ^r=−F, K=Q(θ), α=1−θ. Then K has degree r, is totally imaginary, and K(ζ_B)/K is everywhere unramified, with its Galois group canonically isomorphic to the full group (Z/BZ)^×. Consequently global class field theory supplies a surjection

    Cl(K) → (Z/BZ)^×,     [I] ↦ N(I) mod B                 (1)

on integral ideals I coprime to B. In particular the order of the class of any such ideal is divisible by the multiplicative order of N(I) modulo B. There is no assumption about the coefficients of possible principal generators, about class number one, or about the maximality of a natural power order.

Every actual exterior prime p>n dividing n!+c has a uniquely oriented degree-one prime P_p over p dividing α, with true valuation v_(P_p)(α)=v_p(n!+c). It follows that

    ord_Cl(K)([P_p]) is divisible by ord_B(p)
       ≥ log(B+1)/log p.                                  (2)

More precisely if p^m<B+1, m≥1, P_p^m cannot be principal, even if m is at most the actual depth of a repeated owner. All such owners are constrained **simultaneously in this one field**.

For any two integral ideals I,J coprime to B with absolute norms less than B, equality of their classes forces equality of their norms. In particular the products of the oriented actual prime ideals whose integer norm products are less than B have pairwise distinct ideal classes (distinct products necessarily have distinct integer norms by unique prime factorization). This applies to the entire collection of actual prime powers, not only a single owner.

For each fixed integer k≥1, one can take such a common field with

    B>(n/2)^k,    [K:Q]=r≤n^k.

In fact, for any fixed ε>0, one can arrange r≪_(k,ε) n^((k+1)/2+ε) unconditionally, while retaining B>(n/2)^k. Thus for every fixed A>0 and fixed H>0 one can exclude principal class powers of order m≤H for all actual p≤n^A simultaneously, by taking a fixed integer k>AH. The stronger formulation uses p^m<B+1 directly. Nonprincipal powers and actual owners remain possible, and this root-degree construction does not constrain the full class group from above.

## 2. Degree, full normal closure and cyclotomic intersection

For large n, each q∈Q exceeds c and satisfies v_q(F)=1. Therefore T^r+F is Eisenstein at q and [K:Q]=r. All q are odd, so r is even, and θ has no real conjugate because θ^r=−F<0. Thus K has no real places.

Crucially, every q∈Q is coprime to r. Otherwise q divides some q'−1 with q'∈Q. But q'≤n<2q, so q'−1=q is the only possible positive multiple; this would say q'=q+1, an even integer >2, impossible. Hence Q(ζ_r)/Q is unramified at q. In any completion of Q(ζ_r) over q the valuation of F is still one. The polynomial remains Eisenstein there and hence globally over Q(ζ_r). In particular the splitting field

    M=Q(ζ_r,θ)

has degree rφ(r) over Q. Its group is C_r ⋊ H, with H=(Z/rZ)^× acting on C_r by the usual multiplication of exponents. To check the splitting explicitly, the automorphisms of the cyclotomic field extend uniquely with θ fixed, since the degrees multiply, while a generator τ of C_r maps θ to ζ_rθ and fixes ζ_r. The fixed field of H is K.

The largest abelian-over-Q subfield of K is exactly its quadratic subfield Q(θ^(r/2))=Q(√(−F)). Indeed a subfield of K Galois and abelian over Q corresponds to a subgroup of Gal(M/Q) containing H and the commutator group. The commutator [h,τ]=τ^(u−1), u∈H. In particular u=−1 gives τ^(−2); the quotient by H and these commutators has order at most two. The displayed quadratic subfield has degree two by Eisenstein and achieves it.

For sufficiently large n there is a prime q'∈(n/4,n/3) by the prime number theorem; q'>√n and q'>c, so v_(q')(F)=3. In particular the quadratic subfield Q(√(−F)) is ramified at the odd prime q', which lies outside Q. But Q(ζ_B) is unramified at q', since B is the product of selected primes. Therefore K∩Q(ζ_B)=Q: an intersection is abelian over Q, hence contained in the quadratic subfield, and cannot equal it. As Q(ζ_B)/Q is Galois, restriction now identifies Gal(K(ζ_B)/K) with Gal(Q(ζ_B)/Q)=(Z/BZ)^×.

## 3. Everywhere-unramified extension and exact norm character

At every selected q, K has a unique prime of ramification index r and residue degree one by Eisenstein. This is tame because q∤r. The cyclotomic extension Q(ζ_B) has local ramification index q−1 at q: the q-th roots of unity give the totally ramified tame extension of this degree, while the other prime roots of unity contribute at most an unramified extension. Since q−1 divides r, the tame compositum has ramification index r over Q_q. Equivalently, after passing to the maximal unramified extension the tame inertia subgroup is cyclic at finite levels, and the compositum ramification index is the least common multiple. Thus K(ζ_B)/K has relative ramification index one at every selected q. At any other finite prime Q(ζ_B)/Q is unramified, and unramified extensions stay unramified under base change. There are no real places of K to ramify. We have proved that K(ζ_B)/K is everywhere unramified and abelian.

The Frobenius at any prime ideal P of K not over B acts on ζ_B by ζ_B↦ζ_B^(N P), exactly the usual cyclotomic Frobenius rule. Therefore global Artin reciprocity gives the surjective class character (1). One can also check the norm obstruction directly: at each q∈Q, a local unit γ has norm residue equal to its residue raised to r, which is 1 because r is divisible by q−1. One proof of the residue identity is to filter the local ring modulo q by powers of its uniformizer. Each of the r successive quotients is one-dimensional over F_q, and multiplication by γ reduces to the same scalar on each. The norm is the determinant of this multiplication. Thus a principal ideal coprime to the selected q's has positive rational norm congruent to 1 modulo every such q, also for fractional ideals by the same local unit condition.

For I,J integral and prime to B, equality of ideal classes implies equality of residues under (1), hence N(I)≡N(J) mod B. If both positive norms are <B, equality follows. For a prime ideal of norm p>B or p<B, its class order is divisible by ord_B(p) regardless of size. If m=ord_B(p), then p^m−1 is a positive multiple of B; this gives (2).

To see the orientation at actual exterior owners, p>n implies p∤rF because all prime divisors of r divide q−1≤n and F has no primes above n. The discriminant of T^r+F divides a product of powers of r and F, so the natural order is maximal locally at p. If p|F+1, the root 1 modulo p is simple and corresponds to exactly one prime P_p above p of residue degree one; no other prime over p can divide 1−θ. The norm of 1−θ is F+1. Its actual valuation at P_p is thus exactly v_p(F+1)=v_p(n!+c) because p∤c. The classes of products of these actual prime ideals with norm product <B are distinct by the preceding norm class test and unique rational prime factorization. This shows the obstruction applies even for an unrestricted generator of an ideal class power, rather than merely a sparse natural-basis representation.

## 4. Degree compression via common progression moduli

For fixed k, simply choose k primes in the interval (n/2,n] for large n. Their product B>(n/2)^k and r≤∏(q−1)<n^k. To compress the degree without losing B, fix 0<δ<1/2. The classical Bombieri–Vinogradov theorem (Bombieri, [On the large sieve](https://doi.org/10.1112/S0025579300005313), Mathematika 12 (1965), 201–225) applied at x=n to moduli in [n^δ,2n^δ] gives some integer L in this interval such that

    ψ(n;L,1)−ψ(n/2;L,1) ≥ n/(4 φ(L))

for all sufficiently large n. Indeed its total maximal error over these moduli is O(n/log^A n) for any fixed A, whereas if no such modulus existed the sum of the errors at the two endpoints would be ≳n, from the main term n/(2φ(L)) and the number of moduli in the band. To pass rigorously to primes rather than prime powers in this bound, one may use the usual θ-form of Bombieri–Vinogradov directly. Alternatively, the total possible contribution of higher powers up to n in a fixed progression is O(√n log²n), which is o(n/φ(L)) uniformly for δ<1/2. Therefore there are ≫ n/(L log n) primes q∈(n/2,n], q≡1 mod L, more than k.

Choose Q to be any k of these primes. As each q−1 is divisible by L,

    r = L lcm_(q∈Q)((q−1)/L) ≤ L ∏_(q∈Q)((q−1)/L)
      ≤ n^k/L^(k−1) ≪ n^(k−δ(k−1)).

Choose δ arbitrarily close to 1/2 to obtain the degree asserted in §1; for k=1 the original bound already gives it. The field is the same for every exterior p at the given row n, and no prime-height bound entered its construction.

The compression also works when the target norm bound grows faster than any polynomial. Fix 0<α<1 and ε>0, and set

    k(n)=ceil(n^α/log(n/2))+1.

Choose δ strictly between zero and min(1/2,1−α), sufficiently close to that upper endpoint that 1−δ<max(1/2,α)+ε. The same Bombieri–Vinogradov argument gives ≫n^(1−δ)/log n primes in the selected progression; this exceeds k(n) for all large n. With k=k(n), the product of selected q is B>exp(n^α), and

    log r ≤ [k−δ(k−1)]log n
           ≤ (max(1/2,α)+ε+o(1)) n^α.

Thus at every sufficiently large n, a single pure field of degree at most exp((max(1/2,α)+2ε)n^α) simultaneously excludes principal ideal powers of all actual owners with p^m≤exp(n^α) and injects every actual norm-product box below that cap. This is still a class-power obstruction, not the elimination of the actual exterior square owners. Taking all band primes instead gives log B∼n/2, log r≤log B, a simple larger exponential cap of the same nature.

## 5. Fixed and arbitrary degree: exact smaller cyclotomic sectors

The same argument gives a more general exact genus quotient, even when r is fixed and not divisible by q−1. Let r≥2 be any integer (possibly depending on n), and choose a nonempty set Q of primes q∈(n/2,n] with q∤r. Put θ^r=−F as before, and g_q=gcd(r,q−1). For each q let C_q be the unique subfield of Q(ζ_q) of degree g_q over Q; its Galois group is canonically F_q^×/(F_q^×)^r. Write C for their compositum. The fields C_q are linearly disjoint with total degree ∏g_q, from the product decomposition of the group of Q(ζ_B), and C is unramified outside Q. Then

    K C/K is everywhere unramified and abelian,
    Gal(K C/K) ≅ ∏_(q∈Q) [F_q^×/(F_q^×)^r].             (3)

Indeed a selected q still has v_q(F)=1 and q∤r, hence is totally tamely ramified of degree r in K, while C has ramification index g_q|r there. The same local argument proves relative unramification at all finite places. At infinite places for even r, K is totally imaginary. For odd r, all g_q are odd, so the unique degree-g_q subfield C_q is totally real (complex conjugation has order dividing 2 in an odd-order quotient). Thus C is totally real, and no real place of K becomes complex in K C. This proves everywhere unramified in either case.

The normal closure is again the full semidirect product because a selected q is unramified in Q(ζ_r) and F there has valuation one. The commutator τ^(−2) shows that the maximal abelian subfield of K has degree at most gcd(2,r). For odd r it is rational. For even r the only possible nontrivial intersection with C is Q(√(−F)), and the same odd-valuation prime q' outside Q excludes this. Thus K∩C=Q, and restriction establishes the full claimed product (3), not merely a subgroup. Actual Frobenius classes are obtained by taking the positive norm residue at each q modulo the subgroup of r-th powers. In particular Artin reciprocity gives this product as an exact quotient of Cl(K). This also shows that when a principal generator's signed norm is negative at odd r, the sign is harmless: −1 is an r-th power.

For fixed r≥2 and large n one may choose all q∈(n/2,n] with q≡1 mod r, so g_q=r and q∤r. The prime number theorem in fixed arithmetic progressions gives

    Cl(K) surjects onto (Z/rZ)^s,
    s=(1+o(1)) n/(2 φ(r) log n).

For actual p>n dividing n!+c with p∤r (automatic for fixed r and large n), its oriented class maps to the tuple of actual norm residues [p] in these groups. If an actual power P_p^m is principal, its image p^m must be an r-th power modulo every selected q, without a polynomial-profile assumption. In particular if r=4, m=2 and any q≡1 mod4 in the interval has (p/q)=−1, then P_p² is nonprincipal. This last test alone does not guarantee such a q for every p. Unlike the large-degree construction in §§1–4, the fixed-degree quotient only gives the stated residue tests, not the injection of all distinct small norms.

## 6. Scope

This establishes a full cyclotomic unramified class-field quotient with degree φ(B), exact norm character and an unconditional common-field class-power obstruction for all actual exterior primes of a row. For actual square-owner depth two, any height cap p²<B+1 rules out principality of P_p or P_p² in that field even with completely unrestricted algebraic generators. The field degree can be chosen polynomial in n to cover any fixed polynomial owner height. Neither this obstruction, the large quotient, nor the class-box injection proves that an arbitrary actual square owner's relevant powers must be principal. Thus it leaves the remaining fixed-shift Erdős #1102 question open.

AI-assisted research note; no independent human or formal verification is claimed.
