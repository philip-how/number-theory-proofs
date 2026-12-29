# Relative elementary 2-class subgroups from actual factorial cofactor primes

AI-assisted partial theorem, 29 December 2026. Classical ideal theory and Dirichlet's theorem only, complementing the reverse factorial cubic 3-class subgroup. The theorem records actual odd-depth exterior cofactor primes, especially every simple cofactor in a row with one repeated owner. It gives class-group lower bounds, not a contradiction to arbitrary repeated prime factors.

## 1. A quadratic extension lemma

Let L/K be a quadratic extension of number fields with G={1,σ}, and let q_1,...,q_t be any finite list of distinct prime ideals of K that ramify in L. Each has a unique prime Q_i above it, with Q_i²=q_i O_L. Write I_K,I_L for the groups of fractional ideals, regarding I_K as embedded into I_L by extension, and U_L=O_L×. Let j:Cl(K)→Cl(L) be extension of ideal classes.

There is a natural map

F2^t → Cl(L)/j(Cl(K)),   e↦[∏Q_i^{e_i}] mod j(Cl(K)).

Its image is elementary abelian, and the dimension of its kernel is at most

rank(U_L)−rank(U_K)+1.                         (1)

**Proof.** First use all the finite ramified primes (then restrict to the chosen list). The quotient of the G-invariant ideal group by extended ideals is

I_L^G / I_K ≅ ⊕_(q ramified finite) F2,

because at a split prime an invariant ideal has the same exponent on both primes, at an inert prime every prime ideal is itself extended, and at a ramified prime extension doubles the exponent. The kernel of its map to Cl(L)/j(Cl(K)) consists exactly of classes of G-invariant principal ideals modulo I_K: if the ideal class of an invariant ideal matches that of an extended ideal, their quotient is principal and invariant.

Write U_L^1={u∈U_L:u σ(u)=1}. There is a surjective map from a quotient of U_L^1 onto this kernel. More explicitly, for u∈U_L^1 Hilbert 90 gives α∈L× with σ(α)/α=u. Then (α) is an invariant principal ideal. Its image in I_L^G/I_K does not depend on α, since two solutions differ by a factor in K×, and it is unchanged if u is multiplied by a coboundary σ(η)/η for η∈U_L, since the corresponding α changes by a unit. This constructs a well-defined homomorphism

H¹(G,U_L)=U_L^1/{σ(η)/η:η∈U_L} → I_L^G/I_K

with image exactly the kernel just described. This direction of the map avoids assuming that different extended-ideal choices in a principal relation give the same cocycle.

The cohomology quotient is killed by 2: for u∈U_L^1, σ(u)/u=u^−2 is a coboundary. The rank of U_L^1 is rank(U_L)−rank(U_K), since the norm map lands in U_K and on U_K⊂U_L equals the square map. Its torsion is a subgroup of the cyclic roots-of-unity group. Therefore U_L^1/(U_L^1)² has dimension at most rank(U_L)−rank(U_K)+1, as does H¹(G,U_L) and its image. Restriction to any subset of the finite ramified primes cannot increase the kernel dimension. This proves (1).

## 2. The actual reverse factorial normal closures

Fix a positive integer c and take n sufficiently large. Set n!=R U³ with R cube-free, and choose a sign σ₀∈{+1,−1}. The reverse cubic is

F(Z)=Z³+3σ₀ c R U Z+2c²R,
disc(F)=−108σ₀ c³ R² M,
M=n!+σ₀ c.

For σ₀=+1 it is the complex reverse cubic of the [classical trace-three criterion](factorial-trace-three-classical-unit-criterion.md). For σ₀=−1 it is the totally real [negative reverse primitive-unit cubic](factorial-negative-reverse-cubic-primitive-unit.md). Both are irreducible for all large n. For the positive sign a cubic with one real embedding is not Galois. For the negative sign the discriminant squareclass is 3(n!/c−1), nonsquare because its 3-adic valuation is one for large n. Thus both have Galois group S3 and normal closure

L=K(√(−3σ₀ c M)),    K=Q(θ),

of relative degree 2. The positive case makes L totally imaginary with signature (0,3), and K signature (1,1). The negative case makes L totally real with signature (6,0), and K signature (3,0).

We identify the finite ramification away from the fixed bad primes dividing 6c. At a good interior prime l≤n (l∤6c), the rational discriminant squareclass −3σ₀ c M is an l-unit, since M≡σ₀ c modl. The rational quadratic extension at l is unramified or split. Its compositum with any completion of K therefore adds no ramification. The same holds at any good exterior prime p>n not dividing M.

Now let p>n divide the actual M to depth h≥1. The double root of F is −σ₀ c/U and the simple root is 2σ₀ c/U modulo p. Since p∤6cRU, the quadratic and linear factors lift and are coprime with resultant a unit. The local algebra K⊗Q_p is Q_p×L_p, where L_p is the étale quadratic algebra of the double-root block. The discriminant of that block has exactly the same rational p-adic squareclass as disc(F), because the linear discriminant is one and the resultant contributes a square. Thus its splitting quadratic algebra is exactly the rational quadratic algebra obtained by adjoining √(−3σ₀ c M).

If h is odd, that rational quadratic extension is ramified. At the simple unramified Q_p block there is one prime of K which therefore ramifies in L/K. At the quadratic block the relevant quadratic root is already present, so the relative extension splits there and adds no ramification. If h is even, the rational quadratic extension is split or unramified, so no ramification is added anywhere above p. This proves that **every actual odd-depth exterior p gives exactly one finite ramified prime of K in L/K, and every even-depth exterior p gives none**. There are no other such primes away from the fixed primes dividing 6c. The description includes h=1 simple cofactors and arbitrary greater depths.

## 3. Exact lower rank for the actual cofactor inventory

Let t_odd be the number of distinct rational p>n with odd h=v_p(M)>0. Choose the t_odd finite ramified primes of K identified in Section 2 in the quadratic extension lemma. In the positive sign, Dirichlet's theorem gives rank U_L=2 and rank U_K=1, so their lifts define an elementary 2-subgroup of Cl(L)/j(Cl(K)) of rank at least t_odd−2. In the negative sign, the ranks are respectively 5 and 2, giving rank at least t_odd−4. As usual a negative numerical lower bound can be replaced by zero.

These are lower bounds for a specific subgroup generated by the actual exterior primes, not merely an abstract genus-theoretic estimate for a field chosen independently of the row. In particular for a true singleton exterior repeated prime, all the other exterior primes are simple and each contributes one of these directions; the owner itself contributes one more precisely when its depth is odd.

This combines with the elementary 3-subgroup in Cl(K) from the [positive exact 3-class theorem](factorial-reverse-cubic-exact-three-class-subgroups.md) and the [negative 3-class theorem](factorial-negative-reverse-cubic-primitive-unit.md). On 3-torsion, extension j is injective, since the ideal norm composed with j is multiplication by [L:K]=2 on Cl(K). Write t₃=|{l:3∤v_l(27n!/(4c))}|, so t₃∼κ₃ n/log n with κ₃=(log3)/2+π/(6√3). For the positive cubic the explicit 3-subgroup has rank t₃−1 in the nonpure case and t₃−2 in the pure case. For the negative cubic the rank is at least t₃−2. A surjection of finite abelian groups cannot decrease its source's q-rank below the target's, so the same lower 2-ranks hold in the full Cl(L), not just the quotient. Distinct primary parts combine independently.

For example in the positive nonpure case one obtains the unconditional divisibility

3^(t₃−1) · 2^max(0,t_odd−2) | h(L),

and in the negative case

3^(t₃−2) · 2^max(0,t_odd−4) | h(L).

For a pure positive row use exponent t₃−2 instead. The t₃ is large for every sufficiently large factorial index, while t_odd is an actual cofactor statistic of the shifted integer. These class-number divisibilities can coexist without contradiction with arbitrary repeated primes: no upper bound is proved here, and no fixed-shift squarefree infinitude is inferred.


## 4. Canonical absolute order-two classes

In fact the relative generators of Section 3 have explicit absolute order-dividing-two lifts. At every good exterior q of odd depth, the normal closure L over Q_q has exactly the ramified quadratic field already present in the double block (the simple root is rational over Q_q). Its local degree is 2, with ramification index 2 and residue degree 1. Since L/Q is Galois of degree 6, there are three primes above q, each of these local degrees. Put R_q equal to their product. Then R_q²=(q), giving a specific class in Cl(L)[2].

Of these three primes, one is the unique prime ramified above the simple-block prime of K in L/K, and the other two are the split extension of the quadratic-block prime of K. Thus the image of [R_q] in Cl(L)/j(Cl(K)) is precisely the relative generator from Section 1. The elementary subgroup of Cl(L)[2] generated by these actual ideals R_q maps onto the specified relative subgroup. Its rank is therefore at least t_odd−2 for the positive sign, or t_odd−4 for the negative sign. In particular the lower 2-rank used in the class-number divisibility is realized by canonical ideals supported on the actual odd-depth exterior rational primes, not merely by unspecified lifts in the full class group. No stronger bound on their relations is claimed.


## 5. Exact absolute ranks via the quadratic resolvent

The actual absolute order-two subgroup of Section 4 has a stronger exact rank. Let F₀=Q(√(−3σ₀ c M)) be the quadratic resolvent, a subfield of L. For every odd-depth exterior q, the quadratic resolvent is ramified at q and its unique prime P_q has square (q). Because the completion of L/Q at q is exactly the ramified quadratic field, each completion of L over F₀ at q has degree one; thus P_q O_L is the product R_q of the three primes above q. Extension of ideal classes Cl(F₀)→Cl(L) is injective on their 2-torsion, since the ideal norm composed with extension multiplies classes by [L:F₀]=3. It suffices to calculate the subgroup generated by the actual P_q in Cl(F₀)[2].

Put A=n!/c, integral for sufficiently large n. Every rational prime at most n divides A (since c is fixed), and A is divisible by 24. The squareclass defining F₀ is −3σ₀(A+σ₀), whose signed squarefree representative d includes 3 to odd valuation, because A+σ₀ is prime to 3. The parity kernel of A+σ₀ is odd, and the square of an odd integer is 1 modulo 8. Thus for the positive sign d≡−3·1≡5 mod8, and for the negative sign d≡3·7≡5 mod8. In both cases d≡1 mod4 and the quadratic discriminant is d itself. Its finite ramified rational primes are exactly 3 and the actual t_odd exterior primes, with no other bad prime from c or 2.

Consider a relation among the [P_q], with exponent vector e∈F2^t and r the product of its selected q. Such a relation is principal if and only if r has the same squareclass in F₀×/(F₀×)² as a unit. Indeed if ∏P_q^{e_q}=(α), squaring gives α²=r times a unit, and conversely this equality yields the exact ideal relation by torsion-freeness of the fractional ideal group. The rational-to-F₀ square-class map is injective on the subspace supported by these exterior primes, because its entire kernel is the line generated by d, which includes 3 outside that subspace.

For the positive sign, F₀ is imaginary quadratic. If t_odd>0 its units are ±1, because it is neither Q(i) nor Q(√−3); if t_odd=0 the claim is vacuous. A nontrivial relation would give α²=±r, with r>1 a squarefree positive integer supported on exterior primes. This would identify F₀ with Q(√(±r)), impossible since d includes 3 and r does not. Hence all t_odd classes are independent and so are their extensions R_q in Cl(L)[2].

For the negative sign, F₀ is real quadratic and its fundamental positive unit η has norm +1: at the ramified prime 3, the reduced norm of any unit is its squared residue in F3×, which cannot be −1. Thus η is positive in both real embeddings. Since r is positive, the sign unit −1 cannot occur in the squareclass relation α²=r (±η^k); positivity forces the plus sign. The potential relation space therefore has dimension at most one, by injectivity of the rational squareclass map on the exterior subspace and the one unit class ⟨η⟩.

In fact that one relation exists. The identity
η=(η+1)²/(Tr η+2)
shows that its squareclass is represented by a positive rational number. Its positive squarefree representative R has support only on ramified rational primes: if l|R is unramified, valuation at any prime over l of R is one, whereas the valuation of a unit times a square is even. Thus R is supported on 3 and the exterior bank. Multiplying its squareclass by d if necessary toggles the coordinate at 3, leaving a positive squarefree representative R' supported only on exterior primes. Since η is fundamental, it is not a square in the field (a square root of a unit would be an integral unit, contradicting the fundamental generator). Hence R' is nontrivial and gives precisely the nonzero relation vector in the at-most-one-dimensional kernel. In particular the exterior bank is nonempty (also directly, A−1 is not a square modulo 4). The exact subgroup rank is t_odd−1, and extension to L preserves it.

We obtain the following stronger unconditional form of the combined class-number divisibility:

* positive nonpure: 3^(t₃−1)·2^t_odd | h(L);
* positive pure: 3^(t₃−2)·2^t_odd | h(L);
* negative: 3^(t₃−2)·2^(t_odd−1) | h(L).

The 2-primary statement is an exact rank for the explicitly generated canonical subgroup, not for all of Cl(L)[2]. The earlier relative quotient bounds remain valid; the absolute subgroup may be larger than its image in that quotient, which is why the quadratic-resolvent argument gives a stronger absolute statement. No upper bound or squarefree infinitude follows.
