# Exact odd-depth CM all-layer ramification breaks via affine division permutation conductors

This strengthens the audited odd-depth actual Fermat/factorial CM class tower and the shallow conductor to ALL relative translation layers. It applies in both original families at odd contact depth, with the hypotheses and local setup already independently verified. It is a ramification invariant, not an exclusion of actual repeated owners.

Let \(K_0\) be the connected unramified p-adic CM completion (residue size \(N=N_0=p\) for split p or \(p²\) inert p), p≥5. At an actual odd contact depth \(2b+1\), the good quadratic untwist is over ramified quadratic \(H/K_0\). The actual point, after its b rational formal divisions described in the audited odd-depth theorem, untwists to \(Q_0\) of exact \(v_p(t(Q_0))=1/2\). For e>b put \(m=e-b>0\). The actual connected torsion field F_e has full ramification degree \((N-1)N^{e-1}\) over K0. Its compositum \(B_e=H F_e=H F_e^0\), where F_e^0 is the good torsion field, is unramified over F_e, of degree at most two. The actual local λ^e division extension is totally ramified with translation group \(T_m=E[\lambda^m]\simeq R/\lambda^m\), and over B_e identified with the good residual division extension \(C=B_e(R_m)\), \([\lambda^m]R_m=Q_0\).

**Theorem.** In the relative totally ramified extension \(C/B_e\), and hence identically in the actual relative local extension over F_e by unramified base change, the upper breaks of T_m are exactly
\[
 \boxed{\qquad v_j=\frac{N+3}{2}\,N^{j-1}-1,\quad 1\le j\le m .\qquad}
\]
For each j, the subgroup decreases from \(\lambda^{j-1}T_m\) to \(\lambda^j T_m\) just after v_j. Every character of exact λ-level j (trivial on λ^jT_m, nontrivial on λ^{j-1}T_m) has conductor exponent \(v_j+1=\frac{N+3}{2}N^{j-1}\). The relative discriminant exponent is exactly
\[
 \boxed{\qquad \frac{(N+3)(N^{2m}-1)}{2(N+1)} .\qquad}
\]
When e≤b the relative local extension is trivial, m=0 and discriminant exponent zero. At m=1 the break \((N+1)/2\) and conductor \((N+3)/2\) agree with the audited elementary uniformizer proof. Unlike that shallow proof, this spectrum covers arbitrary e and actual depth.

## 1. Good non-Galois division fields over H

For every 1≤j≤m choose the compatible residual division point \(R_j=[\lambda^{m-j}]R_m\). In the good formal CM group the Weierstrass-prepared equation \([\lambda^j](X)-t(Q_0)=0\) is Eisenstein over H, of degree N^j: its reduction has first nonzero degree N^j with unit coefficient by iteration of the Lubin–Tate first-level series, and its constant term has H-valuation exactly one (since Q0 depth 1/2). More explicitly, the distinguished polynomial reducing to X^{N^j} differs from the formal equation by a unit, so the constant valuation remains one. Thus H(R_j)/H is totally ramified of degree N^j, and t(R_j) is a uniformizer, generating its ring of integers.

The formal invariant differential identity gives
\[
 ([\lambda^j])'(t(R_j))=\lambda^j\,u_j
\]
with u_j a p-adic unit, since the invariant differential factors are units at all formal parameters. At a root, the prepared polynomial derivative differs by an additional unit only. Hence its H-normalized valuation is 2j. Taking the norm of this derivative/different (residue degree one) gives discriminant exponent
\[
 d(H(R_j)/H)=2j N^j.
\]
This is an exact monogenic local calculation, independent of unknown high torsion ramification.

## 2. Affine Galois subgroup structure

Set \(G=\mathrm{Gal}(C/H)\), \(T=T_m=\mathrm{Gal}(C/B_e)\), the full translation group already proved by the audited odd-depth local argument. The extension is Galois since all λ^m-torsion and every λ^m-preimage are present. Its torsion quotient is \(G_0=\mathrm{Gal}(B_e/H)\), a subgroup of index at most two of the good unit group. The degree [H(R_m):H]=N^m and full relative translation degree [C:B_e]=N^m imply H(R_m) and B_e have the full compositum degree, hence trivial intersection. The stabilizer of R_m in G therefore maps isomorphically onto G_0, supplying a pure scalar complement under the choice of R_m as origin. In particular G acts on the residual λ^m torsor by \((u,a):x\mapsto u+a x\) with u∈T and a∈G_0. Its action on the λ^j-preimage fiber is the same affine action reduced modulo λ^j.

For positive real upper parameter u, write \(T\cap G^u=\lambda^{k(u)}T\) where \(0\le k(u)\le m\) and k is nondecreasing. Here membership in an ideal power is justified as follows. The intersection is a normal additive subgroup of T invariant under the scalar complement. In the split case R_\lambda=Z_p, every additive subgroup is such a submodule. In the inert case its scalar residues contain at least the index-two subgroup of \(\mathbb F_{p²}^\times\), hence a residue scalar outside \(\mathbb F_p\) (its order exceeds p−1). A lift a of such a scalar generates the full unramified quadratic local integer ring over Z_p, by its residue degree and Nakayama; in the finite quotient this means that the Z_p-algebra generated by a fills \(R/\lambda^m\). Scalar-stable additive subgroups are therefore R-submodules. Since the latter ring is a principal local ring, they are precisely the indicated ideal powers.

We claim every element \((x,A)\in G^u\) has translation part \(x\in\lambda^{k(u)}T\) and \(A-1\in\lambda^{k(u)}R\) modulo λ^m. Pick a pure tame scalar a∈G_0 with a−1 invertible (it exists even in the index-two residue subgroup, since N≥5). Normality of G^u ensures that its commutator with this pure scalar lies in G^u; since scalars commute, that commutator is translation (a−1)x up to sign, hence lies in T∩G^u. The invertible factor a−1 preserves and surjects on the R-submodule, so x itself lies there. Likewise the commutator with each arbitrary pure translation z is translation (A−1)z up to sign, yielding \((A-1)T\subseteq\lambda^{k(u)}T\). Testing the generator 1 gives the claimed congruence.

Consequently the G^u-orbits on the λ^j-division fiber are exactly the cosets of \(\lambda^{k(u)}(R/\lambda^j)\): translations give every point of each coset, and the congruence on all affine elements prevents moving out of it. There are \(N^{\min(j,k(u))}\) such orbits. This remains valid when k(u)=m, where all actions on the smaller fiber are trivial, regardless of any remaining scalar action on the larger torsion field. At inertia u=0 the translations are full by the audited total ramification, so the fiber is transitive.

## 3. Permutation conductors determine all G-upper timings

The permutation representation on the N^j residual division points is induced from the trivial representation of the stabilizer \(H(R_j)\) in C/H. Its Artin conductor is the discriminant exponent of H(R_j)/H by the local conductor-induction (permutation conductor–discriminant) identity. The tame conductor contribution is \(N^j-1\) by inertia transitivity, and the positive upper integral is dimension minus invariant dimension. Therefore the exact discriminant of §1 gives the triangular identities
\[
 2jN^j=(N^j-1)+\int_0^\infty
       \bigl(N^j-N^{\min(j,k(u))}\bigr)\,du,\quad 1\le j\le m.
\]
Let \(d_i\) be the total upper interval-length with k(u)=i, for 0≤i≤m−1. Monotonicity means these are consecutive durations, possibly zero initially; k(u)=m contributes no integral. The identities become
\[
 \sum_{i=0}^{j-1}(N^j-N^i)d_i=(2j-1)N^j+1 .
\]
For j=1 obtain \(d_0=(N+1)/(N-1)\). For all j≥2 the unique triangular solution is \(d_i=2\) for i=1,...,m−1: substitution gives
\[
 (N^j-1)\frac{N+1}{N-1}+2\sum_{i=1}^{j-1}(N^j-N^i)
 =(2j-1)N^j+1.
\]
All durations are positive, so no missing jump is possible. Thus the intersection with translations jumps from λ^{j−1}T to λ^jT at precise G-upper times
\[
 U_j=2(j-1)+(N+1)/(N-1).
\]

## 4. Relative upper filtration through the torsion quotient

The good Lubin–Tate torsion quotient F_e^0/K0 has tame degree N−1 and positive upper breaks at 1,2,...,e−1, with principal-unit subgroups \(1+\lambda^i R\). This is the standard local reciprocity ramification identification for the Lubin–Tate full torsion extension; it is also the exact filtration in the previously audited good-depth class-tower break proof. Passing to \(B_e=H F_e^0\) over ramified quadratic H doubles the positive upper times and halves the tame inertia index: for \(2k<u\le2(k+1)\), k=0,...,e−1, the ramification index ratio is
\[
 [G_0^0:G_0^u]=(N-1)N^k/2 .
\]
For k=e−1 it remains this final constant thereafter. If there is an unramified quadratic part it does not affect these inertia indices. One can verify time doubling directly in the Galois compositum over K0: the tame quadratic subextension has no positive upper groups, the wild groups project isomorphically to those of F_e^0, and the upper restriction to the subgroup over H uses inverse Herbrand function of H/K0, which equals 2u for u>0; the degree-two tame base change reduces the absolute ramification index over H by factor two.

For the normal subgroup T⊂G, upper restriction uses the quotient inverse Herbrand function: \(G^u\cap T=T^{\psi_{G_0}(u)}\). The residual translation times U_j lie strictly between 2(j−1) and 2j because \(1<(N+1)/(N-1)<2\). Also \(j\le m\le e\). Integrating the quotient inertia indices gives
\[
\begin{aligned}
 \psi_{G_0}(U_j)
 &=\sum_{k=0}^{j-2}(N-1)N^k
   +\frac{N+1}{N-1}\frac{(N-1)N^{j-1}}2\\
 &=N^{j-1}-1+\frac{N+1}{2}N^{j-1}
   =\frac{N+3}{2}N^{j-1}-1 .
\end{aligned}
\]
This proves the asserted relative upper breaks and subgroup sequence in C/B_e. The actual connected local extension over F_e has identical filtration because the base change \(B_e/F_e\) is unramified of prime-to-p degree and the actual p-extension keeps its whole relative degree.

## 5. Character conductors and discriminant

T\simeq R/\lambda^m has N^j−N^{j−1} additive characters of exact level j, which become trivial on λ^jT but not λ^{j−1}T. Such a character's final upper break is v_j, hence conductor exponent \(v_j+1=(N+3)N^{j-1}/2\). Summing all nontrivial character conductors for the abelian extension gives exact discriminant exponent
\[
 \sum_{j=1}^m(N^j-N^{j-1})\frac{N+3}{2}N^{j-1}
 =\frac{(N+3)(N^{2m}-1)}{2(N+1)}.
\]
All denominators are integral since N is odd and the geometric expression equivalent. No unramified extra character occurs because the actual local extension over F_e is totally ramified. For the global canonical Kummer extension at odd depth, whose sole possible relative inertia lies at the unique connected prime, this also gives its relative global discriminant norm via that prime (unramified quotient and other full S-bank splitting as previously established). It does not bound the relevant ordinary class group or contradict existence of any actual odd-depth owner.