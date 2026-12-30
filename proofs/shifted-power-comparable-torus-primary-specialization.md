# Comparable-exponent joint primary specialization with arbitrary infinity indices

AI-assisted research, 30 December 2026. This extends the [comparable-exponent torus theorem](https://github.com/philip-how/number-theory-proofs/blob/966d38a220bb0e0bb159ab03259e7ab390279fee/proofs/shifted-power-comparable-torus-joint-galois.md) using the [close-row primary coefficient-descent argument](https://github.com/philip-how/number-theory-proofs/blob/f5f348011cfea8f65b6e8e15c8a5145ccec7e8fa/proofs/shifted-power-joint-primary-specialization.md). The Diophantine inputs are the classical moving-target Subspace theorem and, for the concrete branch criterion in §6, Siegel's theorem. No fixed-shift squarefree recurrence conclusion.

## 1. Data and conclusion

Keep the comparable-exponent setup: fixed a≥2, c≠0, h≥2, fixed number field K, fixed regular Galois covers E_i/K(X_i) with groups G_i and geometric cyclic inertia I_i at infinity of arbitrary orders e_i. For exponents N≤n_i≤CN with N→∞, take actual positive hth-power integral D_i | a^{n_i}+c, log D_i=o(N), D_i→∞, and R_i=(a^{n_i}+c)/D_i. Assume geometric finite-branch divisor noncollision on every exponent-limit torus as in the comparable-exponent theorem. The concrete sufficient condition there remains applicable (and §6 removes the rational-power branch requirement): gcd(a,c)=1, actual distinct pairs (n_i,p_i) with unbounded primes D_i=p_i^h, all finite branches positive rational hth powers b^h with v_ℓ(b)>0 for fixed ℓ|a. The geometric noncollision proof uses no condition e_i|h; in its character-collision equality the common E=lcm e_i cancels, so the same proof works for arbitrary e_i.

Then for every sufficiently large row with proper specialization image H≤G=∏G_i, the abelian subgroup J=∏I_i^h must act transitively on G/H. Hence gcd([G:H],h)=1 and [G:H] divides |J|. In particular specialization retains the full primary part at every prime dividing h, even when individual infinity indices have higher valuations than h. If every e_i is supported on primes dividing h, full joint specialization follows. This strictly extends compatible indices e_i|h whenever some e_i have higher exponents but no new prime factors.

## 2. Exponent-limit torus, expansions, and action

Suppose infinitely many rows violate transitivity, and fix proper H and inertia choices on a subsequence. As in the comparable-exponent theorem, pass to fixed exponent limits λ_i and residues modulo E=lcm e_i (not assumed to divide h). Put T_i=a^{(n_i-r_i)/E}, use the saturated relation lattice {m∈Z^s:m·λ=0}, and write T_i=ν_i U^{A_i} with independent torus monomials U_j, fixed nonzero A_i∈Z^t, ν_i of height o(N), and X_i=(ρ_i U^{EA_i}+c)/D_i with ρ_i=a^{r_i}ν_i^E. The real limiting log vector θ satisfies θ·A_i>0 for every i and is rationally independent in its coordinates, so distinct integer exponents q have distinct q·θ. The proof of the full generic product over Kbar(U) is unchanged: each character pullback cyclic base change branched only at c/D_i and infinity shares no finite branch with the fixed cover for large D_i, and finite branch inertia normally generates each G_i. Noncollision implies the product group G and regularity over K. Choose W of degree d=[G:H] with stabilizer H using the fixed integral invariant menu, passing to a fixed expression on a subsequence. It is integral over K[U^±1].

Enlarge to one fixed field K' containing all original Puiseux coefficients at infinity, roots of unity of order E, and a^(1/E). Put L_N=K'(D_i^(1/e_i):all i); it is a bounded-degree Galois extension. At the actual point U(N) one has convergent expansions of the original generators by the formal substitution
$$
 X_i^{-j/e_i}=D_i^{j/e_i}a^{-r_i j/e_i}\nu_i^{-Ej/e_i}U^{-j(E/e_i)A_i}
 (1+c\rho_i^{-1}U^{-EA_i})^{-j/e_i}.
$$
Each fixed-order coefficient is in L_N with height o(N). Each individual sheet expansion is a sum of monomials whose exponents lie in a bounded finite set plus nonnegative integer combinations of the negative rays -A_i. This follows directly from the finitely many original principal exponents and expansion of the last binomial factor; there are only finitely many exponents above any fixed lower θ-projection threshold, and each such coefficient is a finite sum. Products and fixed powers of W preserve this support property and the small heights of any fixed finite range of coefficients. One can make this formal in the ring of series supported in bounded shifts of the finitely generated negative semigroup S=Σ_i Z_≥0(-A_i): because every A_i·θ>0, each bounded-below projected segment is finite and coefficients of products are well-defined. Actual values at U(N) converge as iterated finite products of the original Puiseux and binomial series; to prescribed exp(−AN) accuracy truncate each original series to a fixed order, then affine binomial factors likewise, as in the compatible torus proof. Each archimedean branch is chosen among the finite sheets.

The coefficient Galois action of σ∈Gal(L_N/K') on the d-vector of W-conjugate series is a permutation in J acting on the left cosets G/H: the factor D_i^(1/e_i) is rotated by a scalar root of unity in μ_{e_i}^h since D_i is an hth power. This is exactly the local action proof in the close-row primary note; replacing X by torus characters does not alter the rotations of the original selected infinity branches. All original expansions and invariant polynomial expressions transform accordingly.

## 3. Slab construction of a small-height invariant principal vector

Write t for the torus dimension, θ≠0. Choose an orthonormal real coordinate system with first coordinate q·θ/||θ|| and transverse coordinates q·w_j, 2≤j≤t. For a large positive integer M, set
$$
 B_M=\{k\in\mathbb Z^t:0\le k\cdot\theta\le M,\quad |k\cdot w_j|\le M^2\ (2\le j\le t)\}.
$$
For t=1 the transverse inequalities are absent. Let C_M be the K'-space of the d #B_M independent functions U^k W^l with k∈B_M and 0≤l<d; this independence follows from the degree d of W over K'(U). Its intersection with K'(U) has dimension exactly #B_M (the l=0 part). Every basis function is integral over K'[U^±1].

Fix uniform constants B,C independent of M and row so that the exponents of every W^l sheet expansion lie in a fixed bounded set shifted by -Σ_i m_i A_i with m_i≥0 (0≤l<d), and every bounded-set element v satisfies |v·θ|≤B and |v·w_j|≤B. For k∈B_M, a resulting exponent q=k+v-Σ m_i A_i has principal projection q·θ≥0 only if Σ m_i(A_i·θ)≤M+B. Thus Σ m_i≤(M+B)/min_i(A_i·θ), and all such exponents lie in
$$
 B_M^+=\{q\in\mathbb Z^t:0\le q\cdot\theta\le M+B,\quad |q\cdot w_j|\le M^2+C(M+1)\}.
$$
The constant C is chosen in terms of the finitely many A_i and B. These estimates are independent of row. The number of integer lattice points in either rectangular slab is its Euclidean volume plus a relative O(1/M) error: cover by unit coordinate cubes centered at lattice points; the union is within the rectangle enlarged by fixed thickness √t on all orthonormal coordinates and contains its erosion by √t. Volumes of enlarged and eroded rectangles differ relatively by O(1/M) because shortest side grows linearly in M. As the volumes of the two slabs have ratio 1+O(1/M), #B_M^+=(1+O(1/M))#B_M. This includes t=1, with interval lattice counting.

Let r≥2 be the number of J-orbits on G/H, since H violates the claimed transitivity. Impose for each q∈B_M^+ that the d-vector of coefficients of U^q in the sheet expansions of a function in C_M be J-invariant. These are homogeneous linear constraints over L_N with coefficient heights o(N); for each q there are at most d−r independent equations, since the invariant subspace of the permutation module has dimension r. Consequently the constrained kernel has dimension at least
$$
 d\,\#B_M-(d-r)\,\#B_M^+ > \#B_M
$$
for sufficiently large fixed M, by the slab count and r≥2. The matrix size here may be large but is fixed before N varies.

Its row space descends to K': every σ rotates the vectors by j_σ∈J, hence preserves the J-invariance conditions. The reduced row echelon matrix is therefore fixed by Gal(L_N/K'), and all entries have height o(N) by the bounded-minor formula. Free-variable basis vectors are likewise in K' of height o(N). Pick such a vector involving some l≥1, possible by the dimension bound, yielding U_N^* ∈C_M outside K'(U). Clear its varying denominators with one rational integer of height o(N), as in the close-primary proof (product of leading integer minimal-polynomial coefficients of its boundedly many algebraic entries). Then all linear-combination coefficients are integral in K' and still small-height.

All principal coefficients of the sheet series for U_N^* (those with q·θ≥0) are fixed by Gal(L_N/K') because they are J-invariant, and thus belong to K' with height o(N). They have fixed finite support B_M^+.

## 4. Actual specialization, extraction and contradiction

At the K-rational quotient point above U(N), evaluate w_N=U_N^*(P_N)∈K'. The monic equations of the original generators at integer R_i give height O(N), S-integrality, and bounded absolute values at finite places of fixed S. For the finitely many k∈B_M, U^k(N) is an integer for all sufficiently large rows: if k≠0, strict rational independence gives k·θ>0, so its exponent as an integral power of a is positive eventually; if k=0 it is 1. Accordingly the monomial factors in the chosen basis have uniformly bounded absolute values at all finite places, not merely S-integrality. Together with the denominator-cleared integral coefficients this makes w_N S-integral, of height O(N), and uniformly bounded at finite S places, exactly as in the close-row proof.

At each archimedean embedding the approximating principal polynomial P_{N,v}(U) has support B_M^+, coefficients in K' of height o(N), and remainder exp(−κN) for fixed κ>0 independent of the row. Indeed truncate the original fixed Puiseux and binomial series far enough to compensate the exp(O(N)) magnitude of every monomial U^k for fixed M, every fixed product, and moving coefficients exp(o(N)); choose truncation such that the error is exp(−N). There remain finitely many retained negative-projection indices, each strictly negative (rational independence) and separated from zero by a positive gap. All retained principal coefficients are exact because truncations can be chosen to contain every contributing term above projection zero, by positivity of every A_i·θ. The error is therefore exponentially small at all archimedean embeddings, with finitely many choices of branch per place.

Apply the multi-archimedean moving-target Subspace theorem to vector [w_N:1:U^{q_1}(N):…] for all distinct nonzero q∈B_M^+, adding at least one nonconstant monomial if needed to ensure height Θ(N). All monomial coordinates are S-units, and at finite places use all coordinate forms, while at each archimedean place replace w-coordinate by its error form. Monomial factors cancel globally and finite w_N factors are bounded; outside S integral coordinates with 1 have norm 1. Exponential archimedean errors force the nontrivial small-height relation as in thin-escape §5. Strict θ-dominance precludes any dependence among the monomials alone. Obtain w_N=Q_N(U(N)) for Laurent Q_N with fixed bounded support and coefficients of height o(N), or this already follows from a zero error/coordinate.

The monic minimal polynomial F_N(U,Y) of U_N^* is irreducible over Kbar(U), degree at least 2, integral Laurent coefficients, and all their supports are in fixed boxes. The latter follows from pole bounds at coordinate zero and infinity as in the comparable torus proof, now with a finite basis of monomials and powers of W. Its coefficients have heights o(N) by the same fixed-grid interpolation: evaluate at a fixed sufficient grid of nonzero rational coordinates, use fixed monic root bounds at the small-height substituted X_i, and take the small-height linear combination defining U_N^*. The elementary symmetric products at every grid point have heights o(N); invert the fixed Vandermonde matrices. The relation F_N(U(N),Q_N(U(N)))=0 forces an identity by strict θ-dominance. A root in Kbar(U) contradicts irreducibility. Thus J must act transitively for all sufficiently large rows.

By abelianity of A=∏I_i and J=A^h, transitivity of J implies transitivity of A. The coset action of A is its quotient A/(A∩H), an abelian group of size [G:H]. The h-power map on it is surjective, implying gcd([G:H],h)=1 and [G:H] divides |J|. The proof is complete subject to audit of the supporting torus and close-primary lemmas.

## Scope

This handles arbitrary comparable positive exponent rays, all infinity indices without fixed radical compatibility, and the same actual-owner noncollision hypotheses as the comparable exponent theorem. It preserves full primary arithmetic joint degrees, but no result here excludes generic repeated-prime owners, establishes subexponential owner heights, or settles Erdős #1102.


## 5. Exact coefficient rotation refinement and shared prime owners

For each row let J_N^0 be the image of Gal(L_N/K') acting by the coefficient rotations on ∏I_i, as described in §2. It is a subgroup of J. The proof in §§2–4 works with J_N^0 instead of J throughout: if infinitely many rows have a nontransitive J_N^0, pass to a subsequence on which this subgroup is fixed (there are finitely many); impose invariance under that subgroup and use its orbit count r rather than the orbit count for J. Galois descent is unchanged, because the coefficient action is exactly in the chosen subgroup, and there is no extra requirement on the invariant subspace. Thus J_N^0 itself must act transitively on G/H for all sufficiently large rows. In particular [G:H] divides |J_N^0|. The larger subgroup J=A^h remains transitive, hence the full h-primary preservation proved above still holds.

This refinement also applies verbatim to the close-row primary proof: its rank count uses the simultaneous eigenspaces for the inertia generator and the invariant subspace of J; every subgroup J_N^0 of J still commutes with the inertia generator in the abelian product A.

For actual prime owners D_i=p_i^h, partition the indices by equality of the primes p_i on each row. In the group of indices sharing a prime p, put E_p=lcm_{i:p_i=p} e_i. The radical coefficients D_i^(1/e_i) in this group all belong to K'(p^{1/E_p}), because D_i^(1/e_i)=(p^{1/E_p})^{hE_p/e_i}. Any coefficient Galois automorphism, extended to that fixed-row radical extension if necessary, rotates p^{1/E_p} by an E_p-th root of unity. Its resulting inertia coordinates in this group therefore lie in the image of the cyclic group of order E_p under the map that sends its generator to the tuple of hth powers of generators of the I_i. That image has order lcm_{i:p_i=p}(e_i/gcd(e_i,h)). No assertion of independent rotations across distinct primes is needed. Consequently the exact transitivity condition implies the sharpened divisor bound
$$
 [G:H]\ \bigm|\ \prod_{\text{distinct }p}\operatorname{lcm}_{i:p_i=p}
       \frac{e_i}{\gcd(e_i,h)} .
$$
The full h-primary conclusion remains in force. In particular when one repeated prime owns all the considered rows, the divisor bound uses a single lcm, rather than the product of all infinity indices.

## 6. Concrete noncollision for arbitrary algebraic branch values

In the actual-prime setting of §1, the rational hth-power branch hypothesis in the original comparable torus theorem is unnecessary. Assume gcd(a,c)=1, fixed prime ℓ|a, and nonzero finite branch values α with strictly positive valuation at one fixed place above ℓ in a fixed number field containing them all. No positivity or rationality of the branch values is required. As before assume h≥2, p_i→∞, distinct pairs (n_i,p_i), D_i=p_i^h. We prove the noncollision condition even when e_i do not divide h.

If two finite branch divisors on the exponent-limit torus share an irreducible component, their characters are positive proportional (each has positive log-growth). Write A_i=d_i A_0,A_j=d_j A_0 for a common primitive character and positive integers d_i,d_j; put u=d_i/gcd(d_i,d_j), v=d_j/gcd(d_i,d_j). A shared root implies
$$
 ((D_i\alpha-c)/\rho_i)^v=((D_j\beta-c)/\rho_j)^u.
$$
Both numerators are units at the chosen place above ℓ, because c is a unit, D_i,D_j are integers and α,β have positive valuation. Thus ρ_i^v=ρ_j^u (the ρ's are positive integral-exponent rational powers of a, so equality of valuations gives equality). In particular v n_i=u n_j exactly. We obtain
$$
 Z_i^v=Z_j^u,\qquad Z_i=\alpha p_i^h-c,\quad Z_j=\beta p_j^h-c .
$$
Both Z_i,Z_j are nonzero eventually. If u=v=1, exponents coincide and α p_i^h=β p_j^h. For distinct unbounded primes outside the finite support of α/β take a place over one to contradict equality; if the primes coincide then the pairs coincide, contrary to the assumption.

Otherwise choose integers a_0,b_0 with u a_0+v b_0=1 and set W=Z_i^{a_0}Z_j^{b_0}. The displayed equality gives W^u=Z_i, W^v=Z_j. W lies in the fixed field of the branch values and is S-integral for a fixed finite S: outside the places where α,β,c have denominators each Z is integral, and u v_w(W)=v_w(Z_i)≥0 for every such finite place w. For either index whose associated power k is at least two, we have
$$
 x^h-W^k=c,\qquad x=\alpha^{1/h}p_i
$$
(or the corresponding β,p_j). Adjoin fixed hth roots of the finitely many branch constants once. Then x and W are S-integral in a fixed number field after this enlargement. For fixed h,k≥2 and c≠0 the smooth projective model of x^h-y^k=c has genus
$$
 g=\frac{(h-1)(k-1)-\gcd(h,k)+1}{2}.
$$
Indeed projection to x has degree k, with total ramification k−1 at each of the h distinct simple roots of x^h−c, and gcd(h,k) points above infinity, each of index k/gcd(h,k); Riemann–Hurwitz gives 2g−2=−2k+h(k−1)+k−gcd(h,k). The curve is geometrically irreducible since the zeros of x^h−c are simple (the Kummer polynomial y^k−(x^h−c) is Eisenstein at each such linear factor). It is smooth on the affine plane since a simultaneous vanishing of partial derivatives requires x=y=0 and c≠0. The genus is at least one except (h,k)=(2,2). Siegel's theorem therefore bounds the S-integral solutions when (h,k)≠(2,2), contradicting p_i→∞. All choices of constants and exponents are fixed along a subsequence, and there are only finitely many branch pairs.

If a collision is not already ruled out by this argument, necessarily h=2 and both u,v≤2 with one equal to two and the other equal to one, since u,v are coprime. Exchange indices so u=2,v=1. Then Z_i=Z_j² and
$$
 \alpha p_i^2=\beta^2 p_j^4-2\beta c p_j^2+c(c+1).
$$
For c≠−1 (and c≠0), the quartic on the right has no multiple zero: its derivative vanishes only at x=0 or βx²=c, where its values are respectively c(c+1) and c. The curve y²=β²x⁴−2βcx²+c(c+1) has genus one by Riemann–Hurwitz (four simple finite branch points and no infinity ramification). Set y=α^{1/2}p_i, x=p_j. Again Siegel excludes infinitely many such S-integral pairs. For c=−1 the quartic becomes
$$
 \alpha p_i^2=p_j^2(\beta^2 p_j^2+2\beta).
$$
At a place over sufficiently large p_j both α and β are units, and the parenthesis is integral. Therefore the left side has positive valuation, implying p_i=p_j. Divide by p_j² to obtain α=β²p_j²+2β, which bounds p_j because α,β are fixed nonzero constants. This final case is impossible as well.

Hence all finite branch divisors of distinct covers are disjoint in every exponent-limit torus, eventually. Together with §§1–5 this proves the joint primary conclusion for these arbitrary nonzero algebraic branch values satisfying the fixed-place valuation condition, with no rational-power restriction. The explicit removed-height hypothesis and distinct actual-owner hypotheses remain in force.


## 7. Full joint specialization from full individual projections in perfect groups

The transitivity condition has a group-theoretic consequence independent of complete h-smoothness at infinity. Let G=∏_{i=1}^s G_i be a product of finite groups, J=∏J_i with every J_i abelian, and H≤G with full projections onto every G_i. If J acts transitively on G/H, then H contains the direct product ∏G_i^{(∞)} of the perfect residuals (the terminal subgroups of the derived series). In particular, if every G_i is perfect, H=G.

Proof by induction on the number of factors. The one-factor case is immediate by full projection. Separate G_s from the earlier factors G_A=∏_{i<s}G_i, let H_A be the projection of H to G_A, and put J_A=∏_{i<s}J_i. Transitivity means G=JH. Projecting gives G_A=J_A H_A, and H_A projects onto every earlier G_i. By induction H_A contains P_A=∏_{i<s}G_i^{(∞)}. Restrict the factorization G=JH to H_A×G_s: if (x,y) is in that subgroup and (x,y)=j h, then the earlier-factor component of j lies in H_A, so
$$
 H_A\times G_s=((J_A\cap H_A)\times J_s) H .
$$
By Goursat's lemma, the subgroup H projecting onto both H_A and G_s is the fiber product over a common quotient Q, say with surjections φ:H_A→Q and ψ:G_s→Q and H={(a,b):φ(a)=ψ(b)}. The displayed factorization implies Q=φ(J_A∩H_A)ψ(J_s): apply it to (a,1), then equality of the images of the H-components yields φ(a)=φ(j_A)ψ(j_s)^{-1}. Both groups of images are abelian (J_A and J_s are abelian), so Q is metabelian by Itô's classical product theorem (N. Itô, [Über das Produkt von zwei abelschen Gruppen](https://doi.org/10.1007/BF01180647), Mathematische Zeitschrift 62 (1955), 400–401). In particular Q is solvable. Any image of a perfect subgroup in a solvable group is trivial; P_A is perfect and so is G_s^{(∞)}. Thus P_A≤ker φ and G_s^{(∞)}≤ker ψ. Their product lies in H, as claimed.

Apply with J_i=I_i^h. The preceding specialization theorem gives the required transitivity; the full-projection hypothesis is automatic if each individual cover is known to retain its entire specialization group. For example, this holds whenever |I_i^h| is smaller than the minimum index of a proper subgroup of G_i: the one-factor specialization result (or the single-cover compatible-infinity argument with index prime to h and dividing |I_i|) guarantees that any proper image has index dividing |I_i^h|. This covers cases in which some e_i have prime factors not dividing h but a proper index is too large. Accordingly, if each G_i is perfect and individual specialization is full, the joint splitting fields are linearly disjoint and have full product group even without requiring that every infinity inertia index be supported on h. More generally with full individual projections, only the solvable quotients of the G_i can be coupled between distinct factors; their perfect residuals survive independently.

As elsewhere in this note these are specialization restrictions under explicit actual-divisor-height and branch-set hypotheses, not fixed-shift squarefree recurrence.


## 8. Allowing zero finite branch values when exponent rows are distinct

The exact pairwise-disjointness condition on finite branch divisors is stronger than needed for the induction constructing the generic product: it suffices to order the factors so that for every original finite branch value of each new factor, some geometric irreducible divisor component above that value is unramified in all the earlier factors. That component's inertia is conjugate to the original branch inertia, because the monomial character map is étale at its torus preimages. All original finite branch inertias normally generate the new Galois group (otherwise a nontrivial quotient of its fixed cover would be branched only at infinity, contrary to Riemann–Hurwitz). Thus the intersection with the preceding compositum is trivial by the same argument as in the generic product proof. No disjointness between *all* components is needed.

With this observation, the concrete branch criterion of §6 can allow zero among the finite branch values of any cover, provided the n_i themselves are pairwise distinct on each row rather than just the pairs (n_i,p_i). Keep all the same hypotheses on nonzero branch values (positive valuation at the fixed place above ℓ|a), c≠0, gcd(a,c)=1, unbounded actual prime owners D_i=p_i^h with subexponential heights, h≥2. We show that an appropriate ordering exists in every exponent-limit torus.

For two finite branch values at distinct factors, shared divisor components require parallel primitive character A_0 with A_i=d_i A_0,A_j=d_j A_0 and d_i,d_j>0. As in §6, shared components force
$$
 ((D_i\alpha-c)/\rho_i)^v=((D_j\beta-c)/\rho_j)^u,
 \qquad u=d_i/\gcd(d_i,d_j),\quad v=d_j/\gcd(d_i,d_j).
$$
At the chosen place above ℓ both numerators are units whether or not α or β is zero. Hence valuations cancel the ρ factors as before. If both branch values are nonzero, §6 gives disjointness. If exactly one is zero, say α=0, we obtain (-c)^v=(p_j^h\beta-c)^u, impossible along p_j→∞ because β≠0 and the left side is a fixed nonzero constant. Thus only zero-zero collisions are possible.

Partition indices by parallel primitive character direction, orienting every direction positively using A_i·θ>0. Order each direction by nondecreasing positive integer d_i, and order different directions arbitrarily (their branch divisors share no components). In the current new cover with zero branch value, that branch pulls back to the union of components U^{A_0}=z with
$$
 z^{E d_i}=-c/\rho_i .
$$
Here ρ_i>0. Choose a root z whose complex argument is π/(E d_i) when c>0, and 2π/(E d_i) when c<0, taking the latter argument modulo 2π (when E d_i=1 it is simply 0). Such a root exists because the right side is negative or positive respectively. Every earlier index with the same primitive direction and a smaller d_j has zero-branch equation z^{E d_j}=-c/ρ_j, whose right side has the same sign as -c. But for the selected z the left side has argument in (0,π) when c>0, or in (0,2π) when c<0, excluding the required argument π or 0 respectively. Hence no earlier smaller-degree zero branch contains the selected component. Earlier equal-degree factors have A_i=A_j. If ρ_i=ρ_j, then evaluating a^{n_i}=ρ_i U(N)^{EA_i} gives n_i=n_j, forbidden. Thus their constants differ and the zero-branch fibers are entirely disjoint for equal degrees. Every nonzero branch of the new factor is already disjoint from all earlier factors by the preceding cases, and its selected zero-branch component is unshared by construction.

The resulting generic product induction applies exactly as described at the start of this section. In using the cyclic monomial base change X_i=(ρ_i V^{Ed_i}+c)/D_i, the only extra finite branch value c/D_i is nonzero and tends to zero, so eventually is not a fixed finite branch value even when the latter include zero. Thus the original cover retains its full group and the torus preimages of zero are unramified character-map points. Once the full generic product is proved, §§2–5 and §7 require no other branch noncollision input. All the primary and perfect residual conclusions therefore hold with zero branch values admitted, under the stated distinct-exponent hypothesis. This is an extension of the specialization conditions, not squarefree infinitude for fixed c.
