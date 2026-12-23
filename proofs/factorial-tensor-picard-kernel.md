# Depth-specific tensor ring-class kernels from one actual factorial square owner

*AI-assisted proof note, 23 December 2026. The relative Picard-group and explicit-order assertions are unconditional for any family satisfying the stated algebraic hypotheses. The exponential-sized factorial application uses the independently checked classical abc inequality in the preceding companion theorem. These are conductor constraints on actual repeated primes, not a proof excluding them.*

## 1. General statement

Let \(p\) be an odd prime, \(k\ge1\), \(u=p^k\), and \(h\ge1\). Suppose positive integers \(M_i\ge2,Q_i>1\) and signs \(s_i\in\{-1,1\}\), \(1\le i\le h\), satisfy
\[
 M_i+s_i=u^2 Q_i,\qquad R_i=M_iQ_i,\qquad
 p\nmid R_i,\quad (R_i/p)=1. \tag{1}
\]
Assume the \(R_i\) define linearly independent classes in \(\mathbb Q^\times/\mathbb Q^{\times2}\). Write \(\alpha_i=\sqrt{R_i}\), \(K=\mathbb Q(\alpha_1,\ldots,\alpha_h)\), and consider the explicit orders
\[
 \mathcal A=\mathbb Z[\alpha_1,\ldots,\alpha_h],\qquad
 \mathcal A'=\mathbb Z[u\alpha_1,\ldots,u\alpha_h].
\]
Here \(\operatorname{Pic}\) denotes the group of invertible fractional ideals modulo principal fractional ideals, not the class group of the maximal integer ring unless explicitly stated.

**Theorem.** The natural order-inclusion map \(\operatorname{Pic}(\mathcal A')\to\operatorname{Pic}(\mathcal A)\) is surjective. Its kernel \(C\) has a quotient isomorphic to
\[
 \boxed{\quad C_m\times C_{m/2}^{\,h-1},\qquad
              m=\varphi(p^k)=p^{k-1}(p-1),\quad} \tag{2}
\]
where \(C_j\) is the cyclic group of order \(j\). In particular
\[
 |C|\ \ge\ \frac{m^h}{2^{h-1}}. \tag{3}
\]
If \(k\ge2\), the kernel has a quotient \(C_{p^{k-1}}^{\,h}\); for every odd prime divisor \(\ell\) of \(m\), it has a quotient \(C_{\ell^{v_\ell(m)}}^{\,h}\).

There is also the exact index formula
\[
 |C|=\frac{p^{k h 2^{h-1}}(1-1/p)^{2^h-1}}
             {[\mathcal A^\times:\mathcal A'^\times]}. \tag{4}
\]
The global unit index in (4) is not in general identified by (2).

Moreover, for each nonempty \(I\subseteq\{1,\ldots,h\}\), put
\[
 \alpha_I=\prod_{i\in I}\alpha_i,\quad
 K_I=\mathbb Q(\alpha_I),\quad
 \mathcal B_I=\mathbb Z[\alpha_I],\quad
 \mathcal B'_I=\mathbb Z[u^{|I|}\alpha_I].
\]
If \(C_I=\ker(\operatorname{Pic}(\mathcal B'_I)\to
\operatorname{Pic}(\mathcal B_I))\), then there is an exact **odd-primary** group decomposition
\[
 C_{\rm odd}\ \cong\
   \prod_{\emptyset\ne I\subseteq\{1,\ldots,h\}}(C_I)_{\rm odd}.
 \tag{5}
\]
The subscript denotes the maximal odd-order subgroup of a finite abelian group. Formula (5) does not assert an analogous decomposition of the 2-primary subgroup. For a singleton \(I=\{i\}\), one has \(C_I\cong C_m\) unconditionally.

Apart from the full unit calculation at each singleton in Section 2, the local index formula (4) and the odd-primary decomposition (5) apply to arbitrary independent positive integer squareclasses \(R_i\), with no consecutive-pair hypothesis, provided \(p\) splits as in (1). The special norm-gap hypothesis in (1) is what establishes (2).

## 2. The canonical units in each singleton order

Put \(\mathcal O_i=\mathbb Z[\alpha_i]\), \(\mathcal O'_i=\mathbb Z[u\alpha_i]\). The unit
\[
 \varepsilon_i=M_i+(M_i+s_i)+2u\alpha_i
       =(\sqrt{M_i}+u\sqrt{Q_i})^2>1
\]
has norm one and lies in both orders. We claim
\[
 \mathcal O_i^\times=\mathcal O_i'{}^\times
       =\{\,\pm\varepsilon_i^m:m\in\mathbb Z\,\}. \tag{6}
\]

This can be proved in the given orders without any assertion about the fundamental unit of the maximal ring. Use the exact [canonical primitive norm-gap and orbit theorem](factorial-canonical-cofactor-primitive-norm-gaps.md) for \(M=M_i,Q=Q_i,s=s_i\) and \(u\). If \(x+y\sqrt{MQ}\) is a unit in \(\mathbb Z[\sqrt{MQ}]\), its norm is \(\pm1\) and its coefficients are primitive. The integral map
\[
 (x,y)\longmapsto(a,b)=(ux+My,\;x+uQy)
\]
has determinant \(s\), preserves primitivity, and satisfies
\[
 Q a^2-Mb^2=s(x^2-MQy^2).
\]
The right side has absolute value one, strictly below the gap cutoff \((2u-1)Q-s\). The gap theorem gives the only possible values \(s,Q\). Since \(Q>1\), the value is \(s\), and the unit has norm \(+1\).

The accompanying exact orbit classification gives seeds \((a,b)=(\pm u,\pm1)\) and their translates by positive and negative powers of the indicated unit matrix. Under the displayed map,
\[
 a\sqrt Q+b\sqrt M=(u\sqrt Q+\sqrt M)(x+y\sqrt{MQ}).
\]
The four sign choices for the seeds therefore correspond to units \(\pm1,\pm s\varepsilon^{-1}\), because
\[
 \frac{u\sqrt Q-\sqrt M}{u\sqrt Q+\sqrt M}
       =\frac{s}{(u\sqrt Q+\sqrt M)^2}
       =s\varepsilon^{-1}.
\]
The balancing matrix acts by multiplication by \(\varepsilon\). This proves (6), including the exclusion of norm-minus-one units in the explicit order. The inverse \(\varepsilon^{-1}\) is also in \(\mathcal O'_i\), by its norm-one formula. No maximal-order primitivity is needed.

## 3. The order rings and exact local Picard kernel

Independence of squareclasses gives the \(2^h\) distinct monomials \(\alpha_I\) (including \(1=\alpha_\emptyset\)) as a rational basis of \(K\). Since multiplication replaces \(\alpha_i^2\) by the integer \(R_i\), these monomials are an integral basis of the explicit order \(\mathcal A\); similarly \(u^{|I|}\alpha_I\) form an integral basis of \(\mathcal A'\). Thus
\[
 [\mathcal A:\mathcal A']=u^{h2^{h-1}}. \tag{7}
\]
The two orders coincide on completion at every rational prime other than \(p\).

Use the usual finite-idelic description of invertible ideal classes of an order \(\mathcal R\) in a number field:
\[
 \operatorname{Pic}(\mathcal R)
   =\mathbb A_{K,f}^{\times}/\bigl(K^\times
           \prod_{\ell}\mathcal R_\ell^\times\bigr).
\]
Here an invertible fractional ideal is locally principal, with multiplier \(x_\ell\) in \(K\otimes\mathbb Q_\ell\) such that its completion is \(x_\ell\mathcal R_\ell\). These multipliers give a finite idele, since the ideal is the unit ideal locally away from finitely many primes. Conversely intersection with \(K\) of such a compatible family of local lattices gives an invertible fractional ideal; changing the multipliers by local units changes no ideal, and global scaling changes the ideal by a principal one. This proves the required description, including for the nonmaximal orders here.

Because only the \(p\)-adic unit groups change, the inclusion map on Picard groups is surjective, and its kernel is
\[
 C\ \cong\
 \mathcal A_p^\times/
      \bigl(\mathcal A'_p{}^\times\cdot\operatorname{image}(\mathcal A^\times)\bigr).
 \tag{8}
\]
Indeed a local unit \(x\in\mathcal A_p^\times\) represents the idele with all other components one. If this idele is principal modulo the smaller order's local units, its principal multiplier must be a unit in \(\mathcal A_\ell\) for every \(\ell\), including \(p\), hence belongs to \(\mathcal A^\times\). Conversely such global units and \(\mathcal A'_p{}^\times\) lie in the kernel of the local representation. Equivalently, for \(U=\mathcal A_p^\times/\mathcal A'_p{}^\times\), the kernel \(C\) is its quotient by the image \(E\) of \(\mathcal A^\times\).

Since all \(R_i\) are nonzero squares modulo the odd prime \(p\), Hensel's lemma gives two roots of each \(X^2-R_i\) in \(\mathbb Z_p^\times\), say \(\pm\omega_i\). Their difference is a unit. Tensoring the individual two-factor split algebras yields
\[
 \mathcal A_p\simeq\mathbb Z_p^{2^h},
\]
with coordinates indexed by sign vectors \(\epsilon\in\{\pm1\}^h\), evaluating \(\alpha_i\) at \(\epsilon_i\omega_i\). This agrees with the full local maximal ring, as the split algebra has the given integral basis over \(\mathbb Z_p\). In these coordinates any element of \(\mathcal A'_p\) is a sum of a constant and monomials containing a factor \(u\). Its coordinates are therefore all congruent modulo \(u\). We do **not** assert that every tuple congruent modulo \(u\) belongs to \(\mathcal A'_p\): higher monomials have additional divisibility.

For the exact local index, set \(d=2^h\) and \(N=kh\). The monomial bases give \(p^N\mathcal A_p\subseteq\mathcal A'_p\). The additive index in (7) at \(p\) is \(p^{khd/2}\). Reduction modulo \(p^N\mathcal A_p\) has the same unit-kernel congruence subgroup \(1+p^N\mathcal A_p\) for both orders: it is contained in the smaller order and its elements are units there. An element of \(\mathcal A'_p\) is a unit if and only if all its coordinates in the split algebra are \(p\)-adic units. In one direction this follows from invertibility. Conversely multiplication by such an element on the finite free \(\mathbb Z_p\)-order has unit determinant, since the determinant over the split algebra is the product of its coordinates. The multiplication map is thus integrally invertible, and the preimage of \(1\) is its inverse in the order.

All \(\mathcal A'_p\) coordinates have a common residue modulo \(p\), and the common-residue map is onto \(\mathbb F_p\) because constants are present. The fraction of unit residue classes in its quotient by \(p^N\mathcal A_p\) is therefore \(1-1/p\). In \(\mathcal A_p\) that fraction is \((1-1/p)^d\). Comparing the sizes of their additive quotients and these fractions proves
\[
 |U|=[\mathcal A_p^\times:\mathcal A'_p{}^\times]
      =p^{k h 2^{h-1}}(1-1/p)^{2^h-1}.
 \tag{9}
\]
The kernel of \(\mathcal A^\times\to U\) is \(\mathcal A'^\times\), as membership and invertibility in an order are detected on all finite completions. Together with (8), this proves (4).

## 4. Singleton conductor kernels and the exact sign quotient

For each \(i\) the split local order \(\mathcal O_{i,p}\) is \(\mathbb Z_p\times\mathbb Z_p\). Its suborder \(\mathcal O'_{i,p}\) is exactly the set of pairs congruent modulo \(u\): the two coordinates of \(a+b u\alpha_i\) are \(a\pm b u\omega_i\), and \(2\omega_i\) is a unit. Hence their local unit quotient is the cyclic group \((\mathbb Z/u\mathbb Z)^\times\), by taking the ratio of the two coordinates modulo \(u\). The classical cyclicity of units modulo an odd prime power gives its order \(m=\varphi(u)\). Equation (6) kills the global unit-index correction in (8) for this singleton. Therefore its relative Picard kernel is exactly \(C_m\).

On the full local unit group \(\mathcal A_p^\times\), define the \(h\) ratios
\[
 \Phi_i(x)=\prod_{\epsilon\in\{\pm1\}^h}
                    x_\epsilon^{\,\epsilon_i}\pmod{u},
 \qquad 1\le i\le h. \tag{10}
\]
For \(x\in\mathcal A'_p{}^\times\), all coordinates are congruent modulo \(u\), and the number of positive and negative exponents is equal. Hence every ratio is one.

For \(x\in\mathcal A^\times\), its relative field norm to the singleton \(K_i\) lies in \(\mathcal O_i^\times\). Indeed the free \(\mathcal O_i\)-module basis of \(\mathcal A\) is given by the monomials not involving \(\alpha_i\). The determinant of multiplication by \(x\) on this free module is the relative field norm; applying this to \(x\) and \(x^{-1}\) shows the determinant is a unit of \(\mathcal O_i\). In local coordinates, its two values are the products over \(\epsilon_i=+1\) and over \(\epsilon_i=-1\), respectively. Their ratio is (10). By (6) this norm is a unit of \(\mathcal O'_i\), so its two coordinates are congruent modulo \(u\). Thus (10) also kills the image of all global \(\mathcal A\)-units. It descends through (8) to a homomorphism on \(C\).

Choose a generator of the cyclic group \((\mathbb Z/u\mathbb Z)^\times\). The values of each split local coordinate can independently realize any power of this generator modulo \(u\). In exponents, the image of (10) is the subgroup of \((\mathbb Z/m\mathbb Z)^h\) spanned by the sign vectors. Their integer span is \(\mathbb Z(1,\ldots,1)+2\mathbb Z^h\): the all-positive vector and its single-coordinate flips generate every \(2\mathbf e_i\). Hence their modular span consists exactly of tuples of common parity, since \(m\) is even. The map
\[
 \mathbb Z/m\mathbb Z\times
      (\mathbb Z/(m/2)\mathbb Z)^{h-1}\longrightarrow
      (\mathbb Z/m\mathbb Z)^h,\qquad
 (t,b_2,\ldots,b_h)\longmapsto
       (t,t+2b_2,\ldots,t+2b_h)
\]
is injective with image that parity subgroup. This proves the exact quotient (2) and the bound (3). In particular its odd-primary components are \(h\) independent copies of the odd-primary component of \(C_m\), including \(C_{p^{k-1}}^h\) when \(k\ge2\).

## 5. Exact odd-primary relative kernel decomposition

The Galois group of \(K/\mathbb Q\) consists of the independent sign flips of the \(\alpha_i\). Let \(\chi_I\) denote the character obtained by multiplying the signs over a nonempty set \(I\). The fixed field of its kernel is \(K_I\). In the monomial bases above, an element is fixed by \(\ker\chi_I\) precisely when the only monomials allowed are \(1,\alpha_I\): the restrictions of the other sign characters to this kernel are nontrivial, and the monomials are linearly independent over \(\mathbb Q\). Thus
\[
 \mathcal A\cap K_I=\mathcal B_I,\qquad
 \mathcal A'\cap K_I=\mathcal B'_I.
 \tag{11}
\]
The same intersection statement holds on completion at \(p\) by the bases over \(\mathbb Z_p\). These orders are stable under the relevant Galois group actions. Therefore relative norms from \(\mathcal A\)-units to \(K_I\) lie in \(\mathcal B_I^\times\) (the product of conjugates lies in both the order and the fixed field, as does its inverse). The same is true for the primed orders and for local units.

Let \(U_I=\mathcal B_{I,p}^\times/\mathcal B'_{I,p}{}^\times\). The split local pair at \(p\) has the same description as in Section 4, now with modulus \(u^{|I|}\), so
\[
 U_I\cong C_{\varphi(p^{k|I|})}.
 \tag{12}
\]
By the intersection (11), inclusion induces an injective homomorphism \(U_I\to U\), and relative norms induce homomorphisms \(N_I:U\to U_I\).

For distinct nonempty \(I,J\), the restriction of \(\chi_I\) to \(\ker\chi_J\) is nontrivial. Hence each \(y\) in the included quadratic local unit group for \(I\) is acted on by exactly as many conjugation as identity automorphisms in the relative norm to \(K_J\). The resulting norm is a rational local unit, trivial in \(U_J\). On its own included \(U_I\) the norm acts by raising to \(2^{h-1}\), since all those automorphisms fix \(K_I\). Thus the simultaneous norms of the included \(U_I\) are diagonal, with a power of two on the diagonal.

There is also an elementary identity for any element \(x\) of the full local unit group:
\[
 \prod_{\emptyset\ne I}N_{K/K_I}(x)
     =x^{\,2^{h-1}}\,
          N_{K/\mathbb Q}(x)^{\,2^{h-1}-1}. \tag{13}
\]
The identity follows by counting the multiplicity with which each sign automorphism appears. The identity automorphism belongs to all \(2^h-1\) kernels \(\ker\chi_I\) of nontrivial characters; each nonidentity automorphism belongs to exactly \(2^{h-1}-1\) such kernels. The same formula holds in the split local algebra, by products of its conjugate coordinates. The last rational norm in (13) is a scalar local unit, trivial in \(U\).

On the odd-order subgroup of every finite abelian group, raising to a power of two is an automorphism. It follows from the diagonal norm maps that the combined inclusion
\(\prod_{I\ne\emptyset}(U_I)_{\rm odd}\to U_{\rm odd}\) is injective. Formula (13) shows it is surjective as well: for any odd-order class, raising to \(2^{h-1}\) expresses it as a product of classes included from the \(U_I\), and all these norm factors have odd order. Thus
\[
 U_{\rm odd}\cong\prod_{I\ne\emptyset}(U_I)_{\rm odd}.
 \tag{14}
\]

For each \(I\), let \(E_I\) be the image of \(\mathcal B_I^\times\) in \(U_I\). Its inclusion is contained in \(E\), since \(\mathcal B_I^\times\subseteq\mathcal A^\times\). Conversely every norm of a global \(\mathcal A\)-unit lies in the corresponding \(\mathcal B_I^\times\), and (13) holds for global units too, with the rational norm \(\pm1\). The same diagonal and power-of-two argument shows that under (14), \(E_{\rm odd}\) corresponds exactly to \(\prod_I(E_I)_{\rm odd}\). Taking the odd-primary quotients, and using the exact relative Picard-kernel formula (8) for each subfield order, proves (5).

As a consistency check on the local indices, the product of the orders in (12) over all nonempty \(I\) is exactly (9), because
\(\sum_{I\ne\emptyset}|I|=h2^{h-1}\) and there are \(2^h-1\) nonempty subsets. At the prime 2 the power-of-two diagonal argument is not invertible, so equality of orders does not prove a direct product decomposition there.

## 6. Applications to actual shifted factorials

Let \(F=n!/|c|\), \(s=\operatorname{sgn}(c)\), \(S=F+s\), at a sufficiently large index for a fixed nonzero \(c\). At an actual exterior \(p>n\) with exact depth \(e=v_p(S)\ge2\), write \(k=\lfloor e/2\rfloor\), \(u=p^k\), \(Q=S/p^e\), and \(T=u^2Q=S/p^{e\bmod2}\). For a companion parameter \(d_i\) with \(p\nmid d_i\), put \(M_i=d_iT-s\), \(Q_i=d_iQ\). Then (1) is satisfied provided \((-s d_i Q/p)=1\). In the families below \(Q_i>1\) at large \(n\).

* **Unconditional polynomial-height, bounded-depth family.** The [common-denominator companion-independence theorem](factorial-common-denominator-companion-independence.md) proves, for fixed signed squarefree \(c\), fixed \(B\ge1,E\ge2\) and every actual owner \(p\le n^B,\ 2\le e\le E\), an independent family of \(h\gg_B n/\log\log n\) split real quadratic companions. Applying the unconditional theorem here gives the kernel quotient (2) for these explicit tensor orders. As \(m=p^{k-1}(p-1)\ge p-1>n-1\), its logarithmic order is at least \(h\log(m/2)=\Omega_B(n\log n/\log\log n)\). This is in addition to the large classes of primes above that one rational \(p\) in the base tensor-order Picard group from the linked theorem.

* **Exponential all-height, all-depth family under the named checked abc input.** The [exponential affine companion theorem](factorial-exponential-affine-companion-fields.md) gives, for every fixed \(0<a<1/4\), at least \(h\ge((1-4a)/(2(1-3a))-o(1))F^a\) independent companions at every actual exterior owner, including odd depth. The theorem here applies to their explicit tensor orders and gives (2), (4), and (5) without a further external hypothesis. The use of the checked abc inequality is in producing this exponential family, not in the relative kernel calculation. In this family every singleton order also contains the full maximal-ring unit group: the previous theorem gives \(\log\operatorname{sf}(M_i)\ge(1-3a-o(1))\log F\), \(\log u=o(\log F)\), and the square-part coefficient \(v_i^2\) of \(Q_i\) satisfies \(\log v_i^2=o(\log F)\). Writing \(M_iQ_i=D_i t_i^2\) with \(D_i\) squarefree,
\[
  \frac{D_i}{\varepsilon_i}
     \gg \frac{\operatorname{sf}(M_i)}{u^2 v_i^2}
     =F^{\,1-3a-o(1)}.
\]
Indeed \(D_i=\operatorname{sf}(M_i)Q_i/v_i^2\) and \(\varepsilon_i\asymp M_i\asymp u^2Q_i\). A proper power \(\varepsilon_i=g^r\), \(r\ge2\), of a maximal-ring unit \(g>1\) (of either norm) would give \(\sqrt{D_i}\le g+g^{-1}\ll\sqrt{\varepsilon_i}\) from the integral trace representation of \(g\), contrary to this ratio. This bonus maximal-ring primitivity is not needed for the tensor calculation.

The added conductor is precisely \(u=p^{\lfloor e/2\rfloor}\), derived from the actual removed square. At depth one it would be trivial; at depths two or three the singleton kernel has size \(p-1\); at depths at least four the additional \(p\)-primary rank is at least \(h\) with the exponent specified in (2). The result applies to the actual quotient, but gives lower bounds and quotient descriptions of relative class groups, not an upper bound incompatible with them. No isolated-square exclusion or fixed-shift squarefree-infinitude assertion is made.


## Exact finite consistency checks

The [local tensor-order checker](../checks/factorial-tensor-picard-kernel.cjs) uses integral weighted Walsh coordinates and exact modular arithmetic. It passed eight full finite additive-unit-index enumerations, 986 relative norm identities and diagonal norm assertions, 6,948 odd-primary inclusion combinations, and ten singleton sign-image cases, for split local parameters with \(p=3,5,7\), \(k\le3\), and \(h\le3\). It also verifies explicit tuples congruent modulo \(u\) but **not** lying in the weighted smaller order. For example \(h=2,p=3,k=1\) gives local unit index 24, and \(h=2,p=5,k=1\) gives 320, as in (9). The JS calculations passed with exact BigInt arithmetic in V8. These finite local checks corroborate the explicit algebra; the global-unit and ideal-class assertions follow from the proofs above.
