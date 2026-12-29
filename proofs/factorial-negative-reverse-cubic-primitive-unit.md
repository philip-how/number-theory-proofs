# Classical primitive unit and class subgroups of the negative reverse factorial cubic

AI-assisted partial theorem, 29 December 2026. These are classical elementary unit/ideal consequences of the pointwise factorial valuation-mass theorem, not named effective approximation inputs. The positive reverse cubic rank-one unit argument is in [classical trace-three unit criterion](factorial-trace-three-classical-unit-criterion.md); the negative cubic has rank two and does not claim that one specified unit generates its whole unit group.

## 1. A general signed primitive-unit criterion

For an integer N≥9, let ε be the small negative root of

f_−(Z)=(Z−1)³−NZ=Z³−3Z²+(3−N)Z−1.

The only possible rational roots are ±1, neither of which is a root for N≥9. The signs at −∞, −1, 0, 1, +∞ show three real roots: one below −1, one in (−1,0), and one above 1. Thus K=Q(ε) is totally real cubic, ε is an integral norm-one unit, and its real conjugate signs are two negative and one positive. At the small root ε=−s with 0<s<1, the defining identity gives

(1+s)³=Ns,    s^−1=N/(1+s)³<N.

Put M_3(N)=Σ_{p:3∤v_p(N)} v_p(N)log p and m(N)=max_p v_p(N)log p.

**Theorem.** If M_3(N)−m(N)>(log N)/5+log 8, then ε is primitive in the free rank-two unit lattice O_K×/{±1}: its image is a primitive lattice vector, not a nontrivial multiple.

If it were a proper multiple modulo torsion, choose a prime ℓ dividing the multiplier. Its mixed signs exclude even powers, even after multiplying by −1. For odd ℓ absorb a possible minus sign into the root unit and write ε=ν^ℓ. Norm ν=1. The identity (ε−1)³=Nε again forces every rational p with 3∤v_p(N) to be totally ramified, with unique P above p and v_P(ε−1)=v_p(N). Just as in the positive trace-three proof, for ℓ≠3 and p≠ℓ the residue equations ν³≡1 and ν^ℓ≡1 mod P imply ν≡1 mod P. The geometric sum is a unit and

v_p(|Norm(ν−1)|)=v_P(ν−1)=v_p(N).

Consequently log |Norm(ν−1)|≥M_3(N)−m(N). At the small real root |ν|=s^{1/ℓ}<1; at the other two |ν|>1, and their absolute product is s^−1/ℓ. Hence |Norm(ν−1)|≤8 s^−1/ℓ<8N^(1/ℓ). Since this odd prime ℓ is not 3, it is at least 5, contradicting the hypothesis.

For ℓ=3 write a=Tr ν and b=Tr ν^−1. Newton's identities and the displayed polynomial give

a³−3ab+3=3,    b³−3ab+3=3−N.

If a=0, b³=−N, which contradicts M_3(N)>0. Otherwise a=3t, b=3t² with t integral, and −N=27t³(t³−1). The right side is nonnegative for every integer t, since the consecutive integers t³ and t³−1 have nonnegative product. This contradicts N>0. The primitive-vector claim follows.

The same classical factorial valuation-mass theorem as in the positive case gives M_3(N)=(2/3+o(1))nlog n and m(N)=O_c(n) for N=27 n!/(4c), fixed positive c and n sufficiently large, so the criterion holds. More generally let C|n!, with log C=o(nlog n) and log of the cubefree part of C at most n^β for fixed β<7/10. Put A=n!/C and require N=27A/4 to be integral (automatic in the particular range C≤exp(n^β)). Only primes in the support of the cubefree part of C can change the valuation class modulo3, and actual exponent decreases cost at most log C=o(nlog n). On primes p≤n^(β+δ), the original nonzero-class weight is (2(β+δ)/3+o(1))nlog n by the fixed-band refinement of the same valuation-mass theorem. Above this threshold the weight removed at primes dividing the cubefree part is at most n·log(cubefree(C))/(n^(β+δ)−1)=o(n), using Legendre. Thus M_3(N)≥(2(1−β−δ)/3−o(1))nlog n, strictly greater than (1/5+o(1))nlog n with small fixed δ>0. For moving divisors m(N)=O(n) and log N∼nlog n. This gives the primitive conclusion uniformly even for these moving normalized factors, including all C≤exp(n^β) with β<7/10. It asserts no analogous moving-shift fundamental basis.

## 2. Actual negative factorial fields and their 3-subgroup

Fix positive c; take n large and write n!=R U³ with R cube-free. Let θ solve

F_−(Z)=Z³−3cRU Z+2c²R.

With ε=1−3Uθ/(2c), its equation is exactly f_− for N=27n!/(4c), since substitution gives (ε−1)³−Nε=0. The affine change has nonzero rational slope, so K=Q(θ)=Q(ε) is totally real cubic and ε is primitive by Section 1. The slope 3U/(2c) is integral for large n, hence ε∈Z[θ]; its inverse is integral polynomial in ε since its norm is one. The polynomial discriminant is 108c³R²(n!−c). Its squareclass is 3(n!/c−1), nonsquare for large n because v3 equals one (n!/c is divisible by3). Thus this field is not cyclic.

Let T be the rational primes with 3∤v_p(N), and v the vector of their valuations modulo3. As in the [positive reverse cubic class-subgroup theorem](factorial-reverse-cubic-exact-three-class-subgroups.md), the ramified primes P_l above l∈T have cube (l) and give an elementary 3-subgroup H of Cl(O_K). The precise dimension of the relation space can now be one or two, but never larger. Indeed the rational-to-K cube-class map is injective: if a rational number not a rational cube had a cube root in K, that element would generate a pure cubic field, which is not totally real. A relation e on the P_l is principal if and only if the rational class r=∏l^{e_l} maps into the image of the unit subspace O_K×/(O_K×)³ in K×/(K×)³, by the cube-of-ideal identity. The unit subspace has dimension two (the sign is a cube). Hence the kernel on F3^T has dimension at most two. It contains the nonzero line v from (ε−1)³=Nε, and this relation is nontrivial as ε is primitive, not a cube. Therefore

rank_F3 H ∈ {|T|−1, |T|−2}.

In particular |T|∼κ₃ n/log n with κ₃=(log3)/2+π/(6√3), exactly as in the positive case. This lower rank holds without a squarefree or isolated-owner assumption, and without identification of the second fundamental unit.

## 3. Actual local conductor kernel and its single possible global correction

The same good local calculation as in the [positive reverse exact conductor kernel](factorial-reverse-cubic-exact-conductor-kernel.md) applies to the order B=Z[θ]. We state and justify the sign changes. At internal good l≤n, l∤6c, the discriminant valuation is 2r where r=v_l(n!) mod3, since n!−c is an l-unit. For r=0 the order is maximal; r=1 Eisenstein gives tame total ramification and maximal order; r=2 the Newton slope −2/3 gives tame total ramification and index l, with θ of P-valuation 2. Thus B_l=Z_l+P² and local unit quotient C_l exactly as in the positive case. At exterior p>n dividing n!−c to depth h, p∤6cRU, the double root of F_− is +c/U and the simple root −2c/U modulo p. Their distinct factors lift; the quadratic block has discriminant valuation h. Put j=floor(h/2). The local order is Z_p×(Z_p+p^j O_L) in Q_p×L (L quadratic étale). The local quotient is trivial for j=0 and otherwise

C_p^loc ≅ C_{p^(j−1)(p−χ_p)} for even h, χ_p=1 split, −1 unramified;
C_p^loc ≅ C_{p^j} for odd h.

These structures follow by the same ratio map for the split case, residue ratio F_{p²}×/F_p× and logarithm for the unramified case, and ramified logarithm for the odd case (p>3). At the fixed bad primes l|6c the local index and residue-unit quotient sizes stay bounded, since v_l(n!−c)=v_l(c) and v_l(R)≤2.

Let C_loc be the direct product of these finite local quotient groups, including the fixed bad factors. The conductor exact sequence gives

ker(Pic(B)→Cl(O_K)) ≅ C_loc / image(O_K×).

Unlike the positive cubic, the maximal unit group need not equal the order's group. But both −1 and ε are B-units and ε is primitive in the rank-two free unit group. Thus O_K×/⟨−1,ε⟩≅Z, so its image in C_loc is CYCLIC. This is the only possible global correction. In particular for every rational prime q, if d_q=dim_Fq C_loc/q C_loc, the q-rank of the actual conductor kernel is at least d_q−1 (take quotients modulo q). Every even-depth exterior owner contributes one independent local order-two direction because p−χ_p is even. If their number is k, at least k−1 elementary order-two directions survive globally. Moreover for any good internal l with v_l(n!)≡2 mod3, an even-depth exterior owner p with l|p−χ_p supplies a second local l-direction, hence at least one actual l-direction survives even for just this one exterior owner.

These are exact local/global restrictions on possible conductor groups, not bounds ruling out an arbitrary singleton repeated prime. In particular for a solitary exterior depth-two prime the one global cyclic correction could remove that entire factor; no stronger statement is made.

## 4. At most three distinct normalized negative factorials per real cubic field

There is also a field-separation statement in rank two, despite the absence of a distinguished fundamental generator of the entire unit group.

**Theorem.** Fix any finite menu of positive integers c, or the moving-normalization range in Section 1 with a fixed β<7/10, log C=o(n log n) uniformly, and N integral. For all sufficiently large n, each isomorphism class of negative trace-three cubic fields K_N=Q(ε_N), as N=27(n!/C)/4 ranges over these rows, comes from at most three distinct normalized values N. More precisely, after identifying the fields, at most one distinct N can have its distinguished small real root at any fixed real embedding. Repeated labels (n,C) with the same normalized factorial are counted only once. In particular a fixed finite menu gives linearly many distinct real cubic fields in a growing interval of factorial indices, up to a factor of three in the number of normalized rows.

**Proof.** We first show that two such rows n,m with equal field, and m>n, must have m≤2n. If m>2n, among the primes p in (m/2,m] there is one not dividing the moving normalization C_m: these primes occur to exponent one in m!, and the sum of the logarithms of all of them is (1/2+o(1))m by the prime number theorem. Those dividing C_m occur in its cube-free part and have total logarithmic weight at most m^β=o(m) (in the fixed case the cost is bounded). Thus choose p>m/2>n, p∤6C_m. In the m-row, v_p(N_m)=1; the identity (ε_m−1)^3=N_m ε_m implies total ramification, as in Section 2. In the n-row, N_n=27(n!/C_n)/4 is a p-unit. The polynomial (Z−1)^3−N_n Z has discriminant N_n²(4N_n−27). If its discriminant is a p-unit the field is unramified at p. If not, N_n≡27/4 mod p and the polynomial reduces to (Z+1/2)^2(Z−4): the distinct simple root lifts and yields a Q_p block, so the field cannot be totally ramified at p. Both alternatives contradict isomorphism. This proves the stated comparability, under both fixed and moving normalizations.

For each such N, the three real roots of the negative trace-three polynomial have one small negative root ε in (−1,0) and two large roots of opposite sign. The latter are ±√N+O(1): evaluating the polynomial at ±√N and ±√N+3 gives sign changes on these two intervals for all large N. Their logarithmic absolute values are (log N)/2+O(N^−1/2), and the norm-one identity gives log|ε|=−log N+O(N^−1/2) at the small embedding. Hence the vector of logarithms of the three absolute real conjugates is

    v_N=(log N) w_i + O(N^−1/2),
    w_i=(1/2,1/2,1/2) with its i-th coordinate replaced by −1,

where i records the unique small embedding and the error is a vector in the sum-zero plane, with an absolute bound.

There is an absolute positive lower bound on the covolume of the rank-two logarithmic unit lattice of any totally real cubic field. Indeed any unit with logarithm vector of Euclidean norm ≤1 has all three conjugate absolute values ≤e, so only finitely many integral monic polynomials of degree at most three can occur (their coefficients are bounded elementary symmetric functions). A unit of a totally real field with zero vector is ±1. Thus all nonzero such vectors in any cubic field have norm at least an absolute δ>0. A disk of radius δ/2 injects up to boundary into the logarithmic lattice quotient of the sum-zero plane by translation, giving covolume at least πδ²/4. In particular any pair of linearly independent lattice vectors has parallelogram area at least this number.

Suppose two of the normalized units lie in isomorphic fields and have the same small embedding i after identification. Their row indices are comparable by the first step, so log N_1 and log N_2 are both asymptotic to the corresponding n log n and are comparable. The preceding expansion gives parallelogram area bounded by

    O((log N_1) N_2^−1/2 + (log N_2) N_1^−1/2
          + (N_1 N_2)^−1/2) = o(1).

Therefore the two logarithmic lattice vectors are linearly dependent. By the primitive-vector conclusion of Section 1, dependent primitive lattice vectors are equal or opposite. Their i-th coordinates are both negative, so they are equal. Equality of logarithm vectors means the units differ by a zero-logarithm unit, hence at most the sign −1. Both have trace three, so the sign is positive. Their minimal polynomials coincide, which identifies N_1=N_2. There are just three real embeddings, completing the proof.

For a prescribed finite menu of fixed positive shifts the normalized values are all distinct at sufficiently large indices except duplicate labels: for different indices the factorial ratio eventually exceeds every ratio of shifts in the menu; for the same index the denominator is recovered from N. Thus for X≤n≤2X the number of distinct negative cubic fields is at least floor(number of the corresponding distinct normalized rows / 3). Unlike the positive rank-one case, this theorem allows a field to have different distinguished units associated with different small embeddings. It neither gives an upper bound on the number of actual exterior repeated primes nor proves squarefree infinitude.

## 5. Sharpening: at most two normalized negative factorials per field

Under the hypotheses of Section 4, the bound three can be replaced by **two**.

First, common fields actually force the ratios of their row indices to tend uniformly to one. By Section 4, for n≤m we may assume m≤2n. If m≥(1+δ)n for some fixed δ>0, then the primes in (n,m] are all greater than m/2, occur with exponent one in m!, and have logarithmic mass (m−n)+o(m) by the prime number theorem. Only o(m) of this weight can be removed by the cube-free part of C_m. A remaining prime greater than 3 gives the same total-ramification versus p-unit contradiction as in Section 4. This holds for every fixed δ, proving m/n=1+o(1).

Suppose three distinct normalized values N_i come from a common field K, with smallest row n and all row indices n_i≥n. By Section 4, their small embeddings must be distinct. Write L= n log n. The preceding refinement and log C_i=o(n_i log n_i) give log N_i∼L and |log N_i−log N_j|=o(L). Moreover each ratio N_i/N_j is a rational whose numerator and denominator in lowest terms have logarithms o(L): before cancellation they are products of a C_i and the factorial quotient n_j!/n_i! (or its reciprocal), each of logarithmic size o(L).

Let η=ε_1 ε_2 ε_3, an integral norm-one unit in K. With the three distinct small embeddings, the vectors w_i of Section 4 sum to zero, so the logarithm of the absolute value of η at each embedding is o(L). In particular, if η≠1, then log |Norm_K/Q(η−1)|≤o(L), from the product of 1+|σ(η)| over the three real embeddings.

For the opposite bound, let T consist of primes p>3 with 3∤v_p(N_1), taking N_1 to be the normalized value at the smallest row. As in Section 2, every such p is totally ramified in the common field, with unique prime P of residue degree one. The identities (ε_i−1)³=N_i ε_i imply v_P(ε_i−1)=v_p(N_i) for all i, even when this valuation is zero or a multiple of three. Hence η−1 belongs to P^a_p, where a_p=min_i v_p(N_i). At p>3, monotonicity of factorial valuations gives a_p≥v_p(n!)−Σ_i v_p(C_i). Multiplication by log p and summation over T therefore give

    Σ_{p∈T} a_p log p ≥ M_3(N_1) − O(n) − Σ_i log C_i ≫ L.

Here deleting p=2,3 costs O(n), the sum of the normalization logarithms is o(L), and the lower bound for M_3(N_1) is the one in Section 1. Because P has residue degree one, a nonzero integral η−1 consequently has absolute norm at least exp(cL) for some fixed c>0, contradicting its archimedean bound. Thus η=1.

Now the exact vanishing of the logarithmic vector of η and the expansion in Section 4 imply, by subtracting any two of its embedding coordinates,

    |log N_i−log N_j| = O(min_i N_i^(-1/2)) = exp(−(1/2+o(1))L).

This is impossible for distinct N_i,N_j: a rational ratio with numerator and denominator exp(o(L)) differs from one (and hence its logarithm differs from zero, when near one) by at least exp(−o(L)). This contradiction rules out three distinct normalized values.

In particular the fixed finite menu produces at least half as many distinct negative cubic fields as distinct normalized rows, up to a bounded initial segment. This is a field multiplicity theorem, not an exclusion of arbitrary exterior repeated primes in a single row.

## 6. Exact congruence-unit lattice when two normalized values share a field

For a fixed finite menu, or the moving-normalization range of Section 1 with the stronger bound β<1/4, suppose two distinct negative normalized values share a real cubic field K. Use the smaller row index n, put L=n log n, and let T consist of rational primes p>3 with 3∤v_p(N_1) for the normalized value at that smaller row. Define the integral ideal

    I=∏_{p∈T} P_p^{min(v_p(N_1),v_p(N_2))},

where P_p is the unique prime above p in K. Then for sufficiently large n,

    {u∈O_K× : u≡1 mod I} = ⟨ε_1, ε_2⟩,

so the two distinguished units generate the exact full congruence-unit subgroup, not merely a finite-index part of it.

**Proof.** The same valuation calculation as in Section 5 shows that log Norm I≥(2(1−β−δ)/3−o(1))L for every small fixed δ>0 (and (2/3−o(1))L in the fixed menu). Choose δ so that this exceeds (1/2+κ)L for some κ>0. Both ε_i are congruent to 1 modulo I. For any such unit u≠1, the nonzero integral u−1 has absolute norm at least Norm I. If v=(log|σ_j(u)|) lies in the sum-zero plane, the sum of its positive coordinates is exactly ||v||∞ (there are three coordinates). Hence

    log|Norm(u−1)| ≤ 3 log 2 + ||v||∞,

so every nonidentity element of the congruence subgroup has logarithmic sup norm greater than (1/2+κ/2)L for large n.

The two unit logarithms are Lw_1+o(L), Lw_2+o(L), after numbering the embeddings by their distinct small coordinates. The lattice generated by w_1,w_2 in the sum-zero plane has covering radius at most 1/2 for the sup norm. Indeed divide the parallelogram with vertices 0,w_1,w_2,w_1+w_2 along the diagonal from 0 to w_1+w_2. Each resulting triangle has all three edge lengths 1 in this norm. The centroid of the first triangle is (2w_1+w_2)/3=(-1/2,0,1/2), at sup distance 1/2 from each vertex, and the same calculation holds for the other by interchange of coordinates. Joining the centroid to edge midpoints partitions each triangle into three quadrilaterals belonging to the vertices; each lies within distance 1/2 of its vertex by convexity of the norm ball. Translation proves the covering claim. For the actual vectors, the parallelogram and these same linear subdivisions are perturbed by o(L), so their covering radius is at most (1/2+o(1))L.

Given any u≡1 mod I, multiply it by integer powers of ε_i to move its logarithm within this covering radius of zero. The resulting unit is still congruent to 1 modulo I. The norm lower bound forces it to be precisely 1. Thus u is a product of the two given units with integer exponents. This includes all potential torsion: −1 cannot be congruent to 1 at an odd prime of positive exponent in I.

This identifies a congruence subgroup, not the entire rank-two unit group; the size of its quotient is not bounded here. It remains conditional on two distinct normalized values sharing the field, and is not a singleton repeated-prime exclusion.
