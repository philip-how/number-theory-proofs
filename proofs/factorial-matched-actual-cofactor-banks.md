# Actual factorial cofactor banks with identical prime-count vectors and close size

AI-assisted partial research, 31 December 2026. This is a follow-on to the balanced smooth-comparison theorem, but all the integers called divisors below are actual positive divisors of \(n!\). It gives exact, tightly clustered factorizations with synchronized wild digits and arbitrary exterior owner height below the quadratic polynomial cutoff. The residue construction works for every exterior prime in that range; it does not establish scarcity of actual square owners.

Fix \(1\le A<2\), \(0<\delta<1-A/2\), and a fixed positive integer \(M\). Let \(n<p\le Cn^A\), with \(p\) prime and \(C>0\) fixed. Allow arbitrary partitions of the rational primes into \(J=J_n\ge1\) classes, with the class count \(\Omega_j\) denoting prime multiplicity in class \(j\). Write
\[
 D_0=\lceil C_0\log\log n\rceil,\qquad
 K=\binom{D_0+J}{D_0}.
\]
The sufficiently large fixed constant \(C_0\) will depend only on the fixed analytic parameters. Assume \(\log K=o(\log n)\). For example this holds whenever \(J\le \exp(o(\log n/\log\log n))\); it holds in particular for every fixed \(J\), when \(K=O_J((\log\log n)^J)\). The partitions can vary and can include individual named primes as singleton classes.

For each such actual row and prime, and each prescribed nonzero tame residue \(t\bmod p\), there exists a positive integer center \(B\mid n!\), with every prime factor of \(B\) at most \(n^\beta\) for any fixed \(\beta\) chosen strictly between \(A/2+\delta\) and 1, and
\[
                        \log B\ll K\log n .
\]
For **every** lift \(u\bmod p^2\) of the same tame residue \(t\), there are at least three positive divisors \(E_{u,0}, E_{u,1}, E_{u,2}\mid n!\), mutually distinct modulo \(p^3\), such that
\[
 E_{u,j}\equiv u\pmod{p^2},\qquad
 \left|\log(E_{u,j}/B)\right|=O(n^{-\delta}),\qquad
 \Omega_i(E_{u,j})=\Omega_i(B)\quad(1\le i\le J),
\]
and \(E_{u,j}/B\equiv1\bmod M\) as a rational unit quotient. The center and every divisor have weighted logarithmic height \(O(K\log n)\). The complementary factors \(C_{u,j}=n!/E_{u,j}\) retain the entire factorial prime support, have all valuations above \(n^\beta\) unchanged from \(n!\), and have identical class-count vectors independent of \(u,j\). In particular large named singleton classes have exact matched individual valuations. The center itself has tame residue \(t\) (indeed it will have the input target lower residue chosen in the construction).

For fixed \(J\), the log height bound is \(O_J(\log n(\log\log n)^J)\); both the center and divisors are extremely small relative to \(n!\). In the case \(J=1\) the entire bank has exactly identical total prime multiplicity and log height \(O(\log n\log\log n)\). This differs from the earlier polynomial-height squarefree residual theorem: here the simultaneous exact multiplicity vector and near-equal height and entire digit bank are required, and individual divisors need not themselves be squarefree. We do not claim to improve the earlier unconstrained polynomial-height residual bound.

### Actual depth-two transfer

Specialize to an actual \(p^2\mid n!+c\), \(p\nmid c\), \(t=-c\bmod p\), and \(u=-c\bmod p^2\). Then every \(E_{u,j}\) in this bank has \(E_{u,j}+c\equiv0\bmod p^2\), and the complement \(C_{u,j}\equiv1\bmod p^2\). At most one third-digit alternative has \(p^3\mid E_{u,j}+c\); at most one has \(p^3\mid C_{u,j}-1\), because the complementary map \(E\mapsto n!/E\bmod p^3\) is injective on units. Select a third alternative avoiding both. This gives an **actual factorization** \(n!=EC\) with
\[
                    v_p(E+c)=v_p(C-1)=2
\]
even if the genuine shifted factorial has depth greater than two. More generally for \(u=-c+p z\bmod p^2\), the complements satisfy
\[
 C_{u,j}\equiv1+pz/c\pmod{p^2}
\]
at a genuine square contact. The class-count synchronization is preserved across every such wild digit. Thus an actual repeated owner is transferred to compact residuals with identical factorial-multiplicity budgets, with no uncontrolled exponent factor at the complement. This is a universal structural decomposition, not an exclusion of the original contact.

## 1. Pick one packet interval with moderate prime multiplicity

Choose fixed \(\delta<\delta_0<\beta-A/2\). With \(Y=n^\beta\), consider consecutive labels \(a\equiv1\bmod M\) lying in \([Y/4,Y/2]\); partition into full blocks of
\[
 L=\lfloor Y n^{-\delta_0}/M\rfloor
\]
labels (discard a terminal incomplete block); \(L\asymp n^{\beta-\delta_0}\). A block lies in a relative interval of log diameter \(O(n^{-\delta_0})\).

For a fixed \(z\in(1,2)\), the standard elementary Rankin bound is
\[
 \sum_{a\le Y}z^{\Omega(a)}\ll_z Y(\log Y)^z.
\]
Indeed take \(s=1+1/\log Y\) and bound by \(Y^s\prod_q(1-zq^{-s})^{-1}\ll_z Y\zeta(s)^z\), the Euler product quotient being uniformly bounded since \(z<2\) and the log of the quotient has \(O_z(q^{-2s})\) terms. Hence for sufficiently large fixed \(C_1\), the number of integers \(a\le Y\) having \(\Omega(a)>C_1\log\log n\) is \(O(Y/(\log n)^3)\). As \(M\) is fixed, some full block has fraction \(o(1)\) of such atypical labels. Fix that block \(R\), and its good subset \(R_0\) of moderate multiplicity. This choice need not depend on \(p\).

Every nonprincipal Dirichlet character modulo \(p^2\) satisfies
\[
 \left|\sum_{a\in R}\chi(a)\right|\ll L n^{-\eta}
\]
for some fixed \(\eta>0\): primitive conductor \(p\) or \(p^2\), cubefree Burgess bound on the transformed arithmetic progression, since \(\beta-\delta_0>A/2\). See [Heath-Brown, arXiv:1203.5219, (1)](https://arxiv.org/abs/1203.5219) for the standard estimate. For a fixed sufficiently large integer \(m\), character orthogonality therefore gives
\[
 \#\{(a_1,\ldots,a_m)\in R^m:\ a_1\cdots a_m\equiv v\pmod{p^2}\}
      =(1+o(1))\,L^m/\varphi(p^2)
\]
uniformly over all units \(v\). Removing the tuples containing an atypical label deletes \(o(L^m)\) tuples overall. Thus products of \(m\) labels from \(R_0\) cover \(1-o(1)\) of the entire unit group modulo \(p^2\): every absent residue accounts for at least \((1-o(1))L^m/\varphi(p^2)\) deleted tuples. Every such product has total multiplicity at most \(D_0=\lceil m C_1\log\log n\rceil\). By stars and bars the number of nonnegative \(J\)-vectors with sum at most \(D_0\) is \(\binom{D_0+J}{D_0}=K\), a sharper count than a coordinatewise power bound. This proves the stated growth examples.

## 2. A fixed denominator via the prime-order sumset theorem

Among the \(p-1\) tame cosets, one contains at least \((1-o(1))p\) represented lifts. Choose one good packet product for every represented lift in that coset. Pigeonhole on the \(K\) count vectors; at least \(p/(2K)\) of its lifts form a residue set \(S\) having a single vector. Choose one packet \(A_0\) among these. The normalized residue set \(T=S/A_0\) lies in the order-\(p\) principal unit subgroup \(G_1=\ker((\mathbb Z/p^2)^\times\to(\mathbb Z/p)^\times)\), contains 1, and has cardinality \(|T|=|S|\ge p/(2K)\).

By the Cauchy–Davenport theorem in the cyclic prime-order group, the product of \(r\) copies of \(T\) has at least \(\min(p,1+r(|T|-1))\) elements. Thus the product of a common number \(r=O(K)\) copies is the entire \(G_1\); pad with identity elements of \(T\) if necessary. Here is a short justification of the theorem if desired. For subsets \(U,V\subset\mathbb F_p\) of cardinalities \(u,v\) with \(u+v-1\le p\), if their sumset had size \(\le u+v-2\), include it in a set \(W\) of exactly \(u+v-2\) elements. The polynomial \(\prod_{w\in W}(x+y-w)\) vanishes on \(U\times V\), but its coefficient of \(x^{u-1}y^{v-1}\) is the nonzero binomial \(\binom{u+v-2}{u-1}\bmod p\). Bivariate Lagrange coefficient extraction on the two sets makes that coefficient zero, a contradiction. For \(u+v-1>p\), every translate of \(-V\) meets \(U\) by cardinality. Iterate this bound using the isomorphism \(1+pz\mapsto z\) from \(G_1\) to the additive group \(\mathbb F_p\).

For every \(g\in G_1\), choose a product of exactly \(r\) of the normalized packets representing it. Write the positive rational representative
\[
               R_g=A_g/B_0,\qquad B_0=A_0^r,
\]
where \(A_g\) is the product of the selected packet numerators. Take \(A_1=B_0\) so \(R_1=1\). All numerators have the same exact count vector as \(B_0\), and all are 1 modulo \(M\). They have all prime factors \(\le n^\beta\), use total multiplicity \(O(K\log\log n)\), and have log height \(O(K\log n)\). Since every packet comprises \(m\) original labels in one short relative interval,
\[
               |\log R_g|\ll K n^{-\delta_0}=o(n^{-\delta}).
\]
This fixed denominator avoids any need for a dictionary or a huge simultaneous common multiple.

## 3. Three upper lifts and a simultaneous actual divisor bank

Consider the bounded-height rational ratios \(R_g\) modulo \(p^3\). If every \(R_gR_h/R_{gh}\equiv1\bmod p^3\), their restrictions define a group homomorphism section from the order-\(p\) principal unit group at depth two to its lift at depth three. This is impossible: every lift of \(1+p\bmod p^2\) has order \(p^2\) by the binomial formula. Consequently some ratio
\[
                    T_0=R_gR_h/R_{gh}=N_0/D_1
\]
is 1 modulo \(p^2\) but differs from 1 modulo \(p^3\). Take \(N_0=A_gA_h\), \(D_1=B_0A_{gh}\) without cancellation; both are positive integer packet products, share the same class-count vector, and are 1 modulo \(M\). They have log height \(O(K\log n)\) and \(|\log T_0|=o(n^{-\delta})\). Repeated powers \(j=0,1,2\) are distinct modulo \(p^3\) for \(p>2\).

For the prescribed tame residue \(t\), use the unrestricted product theorem in Section 1 to choose one fixed packet \(V\) of \(m\) labels with residue
\[
       V\equiv t(B_0D_1^2)^{-1}\pmod p .
\]
For definiteness use the packet representing the particular unit \(t(B_0D_1^2)^{-1}\bmod p^2\), where \(t\) is lifted as an ordinary integer in \([1,p-1]\). Thus the center \(B=VB_0D_1^2\) represents that chosen tame residue and its chosen lower lift modulo \(p^2\). No good-label condition is needed for the one extra packet \(V\). It remains 1 modulo \(M\) and has log height \(O(\log n)\). For every lift \(u\bmod p^2\) of \(t\), \(g=u/B\) belongs to \(G_1\). Define
\[
       E_{u,j}=V A_g\, N_0^j D_1^{2-j}\qquad(0\le j\le2).
\]
These are positive integers with
\[
       E_{u,j}/B=R_gT_0^j,\quad E_{u,j}\equiv u\bmod p^2,\quad
       E_{u,j}/B\equiv1\bmod M.
\]
All the multiplicity vectors equal that of \(B\), exactly. The three higher lifts are distinct because \(T_0\equiv1+p^2 a\bmod p^3\) with \(a\not\equiv0\bmod p\).

For every prime occurring in any of these integers, \(q\le n^\beta\) and \(v_q(n!)\ge \lfloor n^{1-\beta}\rfloor\); total multiplicity used in any center or divisor is \(O(K\log\log n+\log n)=n^{o(1)}\). For sufficiently large \(n\) this is strictly less than the available valuation. Thus all are actual divisors of \(n!\), and their complementary factors retain every original prime. The height, near-equal logarithmic precision and class counts have already been proved. This finishes the bank theorem and the stated exact-depth transfer.

### Limits

The evidence is about genuine factorial factorization, not genuine scarcity of any prime square. The product-packet theorem covers every tame unit and its wild lifts for every \(p\) in the range whether or not \(p\) owns the original shifted factorial. The selected class vector and center depend on the row and prime. It would be false to interpret the synchronized compact bank as one fixed cofactor across rows or as the original shifted factorial being squarefree. The exact complement is neutral modulo the lower exterior prime-square precisely at an actual contact, which is the structural link proved.
