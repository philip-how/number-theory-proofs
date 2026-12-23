# Refining an actual primitive owner's radical bank through the split base-two tower

*AI-assisted partial result, 23 December 2026. This uses the genuine higher Wieferich depth of the actual owner, rather than merely its order modulo the prime. It computes an oriented valuation Smith spectrum and a local rank, and separates bounded extra class-field directions from the unbounded rational-cofactor directions. It does not exclude an isolated square owner.*

Let \(p\) be an odd prime of even exact order \(D=\operatorname{ord}_p2>2\), and put
\[
h=v_p(\Phi_D(2))=v_p(2^D-1)=v_p(2^{p-1}-1),\quad
m=\varphi(D),\quad C=\Phi_D(2).
\]
We assume \(h\ge2\). Notice \(D<p\) and \(h<p\), by \(p^h\le C\le2^D-1<2^p\le p^p\). The case \(D=2\) is impossible for a square owner, since it forces \(p=3\) and \(v_3(2^2-1)=1\). Fix \(1\le u\le h-1\), set \(N=p^u\), let \(\theta^N=2\), and define
\[
 B_v=\mathbb Q(\zeta_D,\zeta_{p^v},\theta)\quad(v\ge u),\qquad
 \beta_{a,j}=\theta-\zeta_D^a\zeta_N^j
 \quad(a\in H=(\mathbb Z/D\mathbb Z)^\times,\ j\in\mathbb Z/N\mathbb Z).
\]
Since \(N\equiv1\pmod D\), the earlier bank \(\alpha_a=2-\zeta_D^a\) has the exact refinement
\[
 \alpha_a=\prod_{j\bmod N}\beta_{a,j},\qquad
 C=\prod_{a,j}\beta_{a,j}.                                      \tag{1}
\]
Let \(E_v=\mathbb Q_p(\zeta_{p^v})\). The completion of \(B_v\) at every prime over \(p\) is \(E_v\), with \(mN\) distinct orientations. Indeed, \(\mathbb Q(\zeta_D,\zeta_{p^v})\) has ramification index at 2 a power of 2, so the valuation of 2 there is coprime to \(p\); the binomial \(X^N-2\) is irreducible over this field by the valuation of a root (equivalently Kummer). On the other hand the normalized \(p\)-adic logarithm gives a root \(\theta_0\in\mathbb Q_p\) of \(X^N-2\), with \(v_p(\log_p\theta_0)=h-u\). Namely write \(2=\omega(2)\langle2\rangle\) and take the root of its Teichmüller part (unique of order dividing \(p-1\)) times \(\exp(p^{-u}\log_p2)\). Since \(D\mid p-1\) and \(N\equiv1\bmod D\), the Teichmüller part of this root is \(\omega(2)\). All roots \(\theta_0\zeta_N^k\) are in \(E_u\). The count follows from the global degree \(mN\varphi(p^v)\) and local degree \(\varphi(p^v)\).

## 1. Exact Smith spectrum of the actual oriented valuation block

Normalize the valuation on \(E_u\) by \(w(\zeta_N-1)=1\). Index each orientation at \(p\) by \((a,k)\), where the image of \(\zeta_D^a\) is \(\omega(2)\) and that of \(\theta\) is \(\theta_0\zeta_N^k\), using a fixed embedding of \(\zeta_N\). Then the \(w\)-values of the refined bank are block diagonal in \(a\), with identical \(N\times N\) circulant blocks \(M\):
\[
 M_{k,j}=
 \begin{cases}
 H_0=\varphi(N)(h-u),&k=j,\\
 p^{v_p(j-k)},&j\ne k.
 \end{cases}                                                    \tag{2}
\]
All other \(a\)-blocks have zero valuation. For \(j=k\), this is the exact principal logarithm depth \(h-u\); for \(j\ne k\), \(w(1-\zeta_N^{j-k})=p^{v_p(j-k)}<\varphi(N)\le H_0\), so there is no cancellation.

For \(1\le k\le u\) define
\[
 A_k=\frac{p^k(p-1)+2(-1)^{k-1}p}{p+1}.
\]
The Smith exponents over \(\mathbb Z_p\) of \(M\) are
\[
\boxed{
 t,\ 2u-2-t\quad\text{each with multiplicity }A_{t+1}
       \quad(0\le t<u-1),\qquad
 u-1\quad\text{with multiplicity }A_u .}                          \tag{3}
\]
In particular \(M\) is nonsingular, its Smith valuation total is \(N(u-1)\), and for \(u=1\) it is unimodular.

Here is an integral proof. Let \(J\) be the all-ones matrix, and \(P_t\) the rational projection onto functions on \(\mathbb Z/p^u\mathbb Z\) constant on classes mod \(p^t\); its entries are \(p^{-(u-t)}\) on the corresponding blocks and zero otherwise. (Thus \(P_0=J/p^u\), \(P_u=I\).) Diagonalization on additive Fourier characters of order \(p^j\) gives the eigenvalues \(p^{u-1}\mu_j\), with
\[
 \mu_0=(p-1)h,\qquad \mu_j=(p-1)(h-j)-1\quad(1\le j\le u).
\]
Indeed \(M=J+\sum_{t=1}^{u-1}(p-1)p^{t-1}p^{u-t}P_t+
p^{u-1}((p-1)(h-u)-1)I\), which gives these eigenvalues directly. All \(\mu_j\) are \(p\)-adic units, \(\mu_1,\ldots,\mu_u\) are pairwise distinct mod \(p\), and \(v_p(\mu_0-\mu_1)=1\), since \(\mu_0-\mu_1=p\).

More generally consider every matrix on \(p^u\) coordinates of the form
\[
 G=p^{u-1}\left(\mu_u I+\sum_{t=0}^{u-1}
                 (\mu_t-\mu_{t+1})P_t\right),
\]
for units with these three properties. It is integral: the \(t=0\) block coefficient is \((\mu_0-\mu_1)/p\), and for \(t\ge1\) it is \(p^{t-1}(\mu_t-\mu_{t+1})\). The matrix \(G^*=p^{2u-2}G^{-1}\) is in the same class, replacing each \(\mu_j\) by \(\mu_j^{-1}\); multiplying the eigenvalues verifies this identity. For \(k<u\), reduction modulo \(p^k\) eliminates \(I\) and all projection coefficients with \(t>k\), and leaves a matrix depending only on the row and column residues mod \(p^k\). Factoring this through the surjective map summing the coordinates in each residue class and the primitive duplication map back gives the same nonzero Smith exponents below \(k\) as a \(p^k\)-dimensional matrix. Its parameters are
\[
 \mu'_j=\mu_j-\mu_{k+1}\quad(0\le j\le k),
\]
as follows by telescoping the projection coefficients (the last diagonal coefficient is \(p^{k-1}(\mu_k-\mu_{k+1})\)). They again have the three stated properties, including \(\mu'_0-\mu'_1=\mu_0-\mu_1\). This also applies to \(G^*\). For \(u=1\) every eigenvalue is a unit, hence all \(p\) Smith exponents are zero. Inductively the exponents below \(u-1\) are those of the truncated matrix of size \(p^{u-1}\), and those above \(u-1\) are their reflections because the Smith exponents of \(G^*\) are \(2u-2\) minus the exponents of \(G\). (Both are integral.) The central multiplicity is therefore \(A_u=p^u-2\sum_{k<u}A_k\), with \(A_1=p\). This recurrence solves to the displayed formula. This proves (3); it is an integral result, not a claim obtained just from Fourier eigenvalues of a ramified character matrix.

## 2. Global degree and local radical extraction

For a cyclotomic tower over \(E_u\), the exact torsion-adjusted root test is
\[
 E_\infty^{\times p^e}\cap E_u^\times
       =\mu(E_u)E_u^{\times p^e},\qquad
 E_\infty=\bigcup_{v\ge u}E_v.                                  \tag{4}
\]
To see this, let \(y^{p^e}=x\in E_u\), \(y\in E_\infty\). Choose a topological generator \(\sigma\) of \(\operatorname{Gal}(E_\infty/E_u)\) acting on all \(p\)-power roots of unity by \(1+p^u\). Then \(\sigma(y)/y\in\mu_{p^e}\); choose \(\eta\in\mu_{p^\infty}\) with \(\eta^{p^u}=\sigma(y)/y\). The element \(y/\eta\) is fixed by the whole group, so belongs to \(E_u\), and \(\eta^{p^e}\in\mu(E_u)\). Conversely every root of unity in \(E_u\) is a \(p^e\)-th power in \(E_{u+e}\) (prime-to-\(p\) torsion causes no issue). Thus (4) also holds with \(E_\infty\) replaced by \(E_v\) whenever \(v\ge u+e\).

Let \(s_i\) be the \(N\) exponents (3), and at \(v\ge u+e\) put
\[
 M_{v,e}=B_v(\beta_{a,j}^{1/p^e}:a,j),\qquad
 L_{v,e}=B_v(\alpha_a^{1/p^e}:a).
\]
Any global \(p^e\)-power relation among the \(\beta\) must pass the oriented tests (4); since torsion has zero valuation, (2)--(3) give
\[
 [M_{v,e}:B_v]\ \ge\
       p^{m\sum_i\max(0,e-s_i)}.                              \tag{5}
\]
Consequently the refined bank has full pro-\(p\) radical rank \(mN\), with a bounded valuation defect \(mN(u-1)\), and exact degree \(p^{emN}\) when \(u=1\).

In fact the full exact degree and zero all-oriented split kernel hold at every permitted depth, **without** a companion-prime assumption. Write \(R=\mathbb F_p\) and consider the map from the labelled coefficient space \(R^{mN}\) to the product, over all \(p\)-orientations, of the local Kummer class groups \(E_v^\times/E_v^{\times p}\). Its kernel is stable under the cyclic group \(C_N\) acting by \(\theta\mapsto\zeta_N\theta\). This automorphism permutes the \(p\)-orientations and translates the \(j\)-labels, multiplying each \(\beta\) by a root of unity in \(\mu_N\) that is a \(p\)-th power in \(E_v\) for \(v\ge u+1\). Every nonzero module over the cyclic \(p\)-group \(C_N\) in characteristic \(p\) has a nonzero invariant vector (the operator given by a generator minus 1 is nilpotent). Here the invariants of \(R^{mN}\) are precisely the vectors constant in \(j\) for each \(a\), i.e. the combinations of the original \(\alpha_a\) by (1).

But those old vectors have no nontrivial all-orientation locally split class. They are rational \(p\)-adic numbers at every orientation. At the orientation owning label \(a\), the rational \(p\)-adic valuation of \(\prod_a\alpha_a^{x_a}\) is \(h x_a\). If \(x_a\ne0\bmod p\), this is indivisible by \(p\); a root of the corresponding binomial has degree \(p\) over \(\mathbb Q_p\) by the valuation. Its field is not Galois (if Galois it contains every conjugate and thus \(\zeta_p\), of degree \(p-1\)), so cannot be a subfield of the abelian \(E_v/\mathbb Q_p\). It follows that all \(x_a=0\). This proves injectivity of the refined product class map mod \(p\).

The same map mod \(p^e\) is injective for \(v\ge u+e\): otherwise its kernel contains a nonzero order-\(p\) vector \(p^{e-1}x\). At every orientation the corresponding \(A=\prod\beta_{a,j}^{x_{a,j}}\) then satisfies \(A^{p^{e-1}}=y^{p^e}\) for some \(y\in E_v\). Hence \(A/y^p\in\mu_{p^{e-1}}\), a \(p\)-th power in \(E_v\); this contradicts mod \(p\) injectivity. Kummer duality proves
\[
 \boxed{
 [M_{v,e}:B_v]=p^{emN},\qquad
 M_{v,e}^{\mathrm{spl}}=B_v,}                                  \tag{6}
\]
where the superscript denotes the largest subfield in which every prime of \(B_v\) over \(p\) splits completely. Thus the valuation defects (3)--(5) are recovered by including full local power-class information, not by assuming that the valuation matrix has unit determinant at \(u>1\). The original bank sits inside by (1) and has independent \(m\) classes, giving \([L_{v,e}:B_v]=p^{em}\). The resulting relative Kummer Galois groups are direct sums of the full indicated copies of \(C_{p^e}\). The base Galois group permutes \(\beta_{a,j}\) up to factors in \(\mu_N\), which are \(p^e\)-th powers in \(B_v\) for our \(v\ge u+e\); this determines its permutation/scalar action on the relative Kummer group. We do not assert the absolute extension splits, since the factors can generate a cocycle.

For comparison there is an independent valuation-only proof of the full degree when \(C\) has a primitive companion prime \(q\ne p\), automatic for even \(h\) by Granville's Theorem 1 for base 2 (rank 6 has no primitive prime). Such a \(q>D\) has depth \(h_q\le \log C/\log q <D<p\). At a prime of \(\mathbb Q(\zeta_D)\) over \(q\), exactly one \(\alpha_a\) vanishes. Since \(q\nmid2pD\), extending to \(B_v\) is unramified at \(q\), and exactly one \(\beta_{a,j}\) vanishes there because the distinct \(N\)-th roots remain distinct mod \(q\). The depth is \(h_q\) by (1); conjugation gives one diagonal orientation for each label, forcing each power relation coefficient zero modulo \(p^e\). This gives the first assertion of (6), but is not needed above and does not by itself establish the all-\(p\)-split assertion.

## 3. Full local logarithmic rank at the defining owner

Use the \(p\)-adic logarithm normalized by \(\log_p p=0\). On \(E_u^\times\), the kernel of the map \(x\mapsto(w(x),\log_p x)\) is exactly the roots of unity: a valuation-zero element is a unit, and its logarithm vanishes precisely on torsion, since a sufficiently high \(p\)-power of its principal-unit part lies in the injectivity domain of the logarithm. Map the pro-\(p\) completion modulo torsion into
\[
 \mathcal V=\mathbb Z_p\oplus E_u,\qquad
 x\mapsto(w(x),\log_p x).
\]
Its image \(\Lambda\) is a free rank \(\varphi(N)+1\) lattice, obtained from the discrete valuation generator and the full log lattice of the unit group. Equivalently, choosing a uniformizer \(\pi\), it is the direct sum of \(\mathbb Z_p(1,\log_p\pi)\) and the lattice \(\{0\}\oplus\log_p\mathcal O_{E_u}^\times\) (the logarithmic image is closed). In particular this is not an assertion that arbitrary independent coordinates in \(\mathbb Z_p\oplus E_u\) already come from local multiplicative elements at integral level. Let \(\mathcal B\) be the lattice spanned over \(\mathbb Z_p\) by the refined bank's images at one fixed \(p\)-orientation.

Then \(\mathcal B\) is finite index in \(\Lambda\). Choose an \(a'\) different from the owning label at the chosen place (possible since \(D>2\)). All \(\beta_{a',j}\) there are units. The \(\varphi(N)\) elements with \(j\) prime to \(p\) are a full Galois orbit under \(\operatorname{Gal}(E_u/\mathbb Q_p)=(\mathbb Z/N\mathbb Z)^\times\), since \(\theta_0\) may be chosen at the given embedding by shifting all \(j\) labels, and \(\theta_0,\zeta_D^{a'}\in\mathbb Q_p\). Their \(p\)-adic logs are linearly independent over \(\mathbb Q\): otherwise clearing denominators gives a product of these units with zero log, hence a root of unity in \(E_u\). Under the fixed embedding this is an identity of global algebraic numbers, since the unit-log kernel is torsion and the embedding is injective. All global oriented \(p\)-valuations of that identity vanish, so nonsingularity in (2) forces all its integer exponents zero.

Invoke Baker--Brumer: rationally independent \(p\)-adic logarithms of algebraic \(p\)-adic units are linearly independent over the algebraic numbers embedded in \(\mathbb C_p\). This is Brumer, *On the units of algebraic number fields*, Mathematika 14 (1967), 121--124, Theorem 1, [DOI 10.1112/S0025579300003703](https://doi.org/10.1112/S0025579300003703); the general logarithm statement is also recorded as Theorem 4.3 in [Dasgupta, Ranks of matrices of logarithms of algebraic numbers I](https://sites.math.duke.edu/~dasgupta/papers/Baker.pdf). Every character Fourier sum of the orbit of logs is nonzero by this theorem (coefficients are algebraic roots of unity). Thus the usual abelian group-determinant for the matrix of all conjugates is nonzero, and these logs are a normal basis of \(E_u\) as a \(\mathbb Q_p\)-vector space. This uses algebraic-coefficient independence to rule out the character sums, not an invalid assertion of arbitrary \(\mathbb Q_p\)-independence of more than \(\varphi(N)\) numbers. A genuine owning \(\beta_{a,j}\) with \(j-k\) prime to \(p\) has valuation one and supplies the remaining coordinate, proving full rank.

Formula (4) and Kummer duality now give the exact local relative degree
\[
 [M_{v,e,\mathfrak P}:E_v]
       =|(\mathcal B+p^e\Lambda)/p^e\Lambda|
       =p^{\sum_{\nu=1}^{\varphi(N)+1}\max(0,e-c_\nu)},          \tag{7}
\]
where \(c_\nu\ge0\) are the Smith exponents of \(\mathcal B\subset\Lambda\), independent of \(e,v\). In particular the eventual degree is
\(p^{e(\varphi(N)+1)}/[\Lambda:\mathcal B]\). We have not evaluated this finite index.

The relative unramified quotient of the local group has order at most \(p^u\), and eventually exactly \(p^u\). For the upper bound let \(I\) denote inertia in \(M_{v,e,\mathfrak P}/E_u\), and \(A\) the group over \(E_v\). All selected local radicands lie in \(E_u\); the extension is Galois, and a lift of the cyclotomic generator acting by \(1+p^u\) on the \(p\)-power roots of unity acts on \(A\) by this scalar. Since \(E_v/E_u\) is totally ramified, a lift lies in \(I\). Consequently its commutators with \(A\) imply \(p^u A\subset I\). Thus \(A/(I\cap A)\) is cyclic (the residue-field quotient) of exponent at most \(p^u\). For the lower bound choose the unramified extension \(U/E_u\) of degree \(p^u\); because \(\mu_{p^u}\subset E_u\) this is a Kummer extension of exponent \(p^u\), generated by a \(p^u\)-th root of some \(x\in E_u^\times\). Since \(\mathcal B\) is finite index, \(p^c\Lambda\subset\mathcal B\) for some \(c\). At exponent \(e\ge c+u\), the class \(p^{e-u}(w(x),\log_p x)\) is in \(\mathcal B\); choosing integer exponents mod \(p^e\) gives the corresponding radical, with any torsion discrepancy removed by (4). Hence \(UE_v\) is contained in the local refined field. It retains degree \(p^u\) and is unramified because \(E_v/E_u\) is totally ramified. This proves the eventual exact relative unramified quotient \(C_{p^u}\) (and divides \(p^u\) at every finite level).

## 4. The extra class-field quotient over the unrefined bank is bounded

At every rational prime different from \(p\), \(M_{v,e}/L_{v,e}\) is unramified. Away from \(2pD C\) all radicands are units and all relative Kummer extensions are tame unramified. At 2 the \(\beta\) and \(\alpha\) are units; their \(p\)-power roots are relatively unramified since \(p\ne2\). At \(q'\mid D C,\ q'\ne p,2\), if \(q'\nmid C\) the same unit test applies. If \(q'\mid C\), all relative inertia from either bank has order exactly \(p^e\): some \(\alpha_a\) has valuation prime to \(p\). In the intrinsic case write \(D=q'^t d\) with \(d=\operatorname{ord}_{q'}2\) and split each primitive root into primitive components \(\eta\xi\) of orders \(d,q'^t\). If \(\eta\) reduces to 2 mod the chosen prime, it is the Teichmüller lift of 2 and the normalized valuation of \(2-\eta\) is at least \(\varphi(q'^t)\), whereas that of \(1-\xi\) is exactly one. Since \(q'\) is odd, these valuations differ. Thus each vanishing \(2-\eta\xi\) has valuation one; otherwise it is a unit. The base extension from \(\mathbb Q(\zeta_D)\) to \(B_v\) is unramified at odd \(q'\ne p\), because the cyclotomic \(p\)-part and the discriminant of \(X^N-2\) ramify only at \(p,2\). Each individual \(\alpha_a\) splits as (1) with at most one vanishing \(\beta_{a,j}\) at any fixed prime, and the valuation is unchanged. Inertia in the tame Kummer group is cyclic and generated by the valuation character; the exact valuation prime to \(p\) forces full order in both towers. Equal inertia orders imply relative unramifiedness between them.

Despite this, the maximal everywhere-unramified subextension of \(M_{v,e}/L_{v,e}\) has degree bounded by a constant depending only on \(p,D,u\), uniformly in \(e,v\ge u+e\). To prove it, let \(V=\mathbb Z_p^{mN}\) be the coefficient lattice and \(W\subset V\) the primitive sublattice of vectors constant in \(j\) separately for every \(a\). These represent the old bank via (1). Write \(\mathcal L_u\) for the closed \(\mathbb Z_p\)-span of \(\log_p E_u^\times\) in \(E_u\); explicitly it is the unit log lattice plus \(\mathbb Z_p\log_p\pi\) for any uniformizer \(\pi\). At the \(mN\) orientations \(P\) over \(p\) in \(B_u\), define
\[
 T:V/W\longrightarrow\bigoplus_{P\mid p}
       (\mathcal L_u+\mathbb Q_p)/\mathbb Q_p,\qquad
 (x_{a,j})\longmapsto
       \left(\sum_{a,j} x_{a,j}\log_p(\beta_{a,j}|_P)
                          \bmod \mathbb Q_p\right)_P.         \tag{8}
\]
The target notation denotes the image of the closed lattice \(\mathcal L_u\) in \(E_u/\mathbb Q_p\); it is a finite rank free \(\mathbb Z_p\)-lattice, as the image of a finite rank lattice in a rational vector-space quotient. Old vectors have rational local logs, so the map is well-defined.

We claim \(T\otimes\mathbb Q_p\) is injective. The kernel in \(V\otimes\mathbb Q_p\), before dividing by \(W\), is stable under \(H\times C_N\), which acts regularly by multiplying the \(a\)-label and translating the \(j\)-label. The action comes from global automorphisms of \(B_u\), permutes all \(P\), and changes each \(\beta\) only by a \(p\)-power root of unity in addition to relabeling; this factor has logarithm zero. After scalar extension to \(\overline{\mathbb Q}_p\), the permutation module is the direct sum of one-dimensional character lines with coefficient vectors \((\chi(a)\xi^j)_{a,j}\), where \(\chi\) is a character of \(H\) and \(\xi^N=1\). Thus a kernel outside \(W\) would contain a line with \(\xi\ne1\).

At an orientation with \(k=0\), the local Galois element \(\sigma_{-1}\in\operatorname{Gal}(E_u/\mathbb Q_p)\) sends \(j\) to \(-j\), leaving the rational \(\theta_0,\zeta_D^a\) unchanged. The assertion that the given character vector's log image is rational (more precisely belongs to \(\mathbb Q_p\otimes\overline{\mathbb Q}_p\)) implies
\[
 \sum_{a,j}\chi(a)(\xi^{-j}-\xi^j)\log_p(\beta_{a,j}|_P)=0,      \tag{9}
\]
by applying \(\sigma_{-1}\otimes1\) (scalars are held fixed), subtracting and evaluating the tensor product in \(\mathbb C_p\). The space of rational relations among the logs of the entire refined bank at \(P\) is either zero or the line of all-ones coefficients, as follows. A product with zero log, after raising to the common integer \(\varphi(N)\) and dividing by an integral power of \(p\) to make it a local unit, is a local root of unity. This is then a global identity saying that the same integral power of the product is a power of \(p\) times a root of unity. Taking the \(mN\) oriented \(w\)-valuations at \(p\) shows that each block satisfies \(M x^{(a)}=c\mathbf1\) with the same rational constant \(c\) (the normalization of the valuation of \(p\) is the same in every orientation). Since \(M\) is nonsingular and \(M\mathbf1=\varphi(N)h\mathbf1\), each coefficient vector is the same constant vector, independently of \(a\). Conversely the all-ones relation exists exactly when \(C\) is a pure power of \(p\): the corresponding product is \(C\) by (1), and a rational nonzero integer has \(\log_p C=0\) precisely when it is a power of \(p\) (positive sign here). Thus any rational relation space is as asserted, without needing a companion prime.

Baker--Brumer implies that the space of algebraic-coefficient relations is just the scalar extension of this rational relation space: choose a rational basis of the logarithm span from among the logs, multiply each by \(\varphi(N)\) and adjust its algebraic argument by a power of \(p\) to obtain a \(p\)-adic unit. The theorem gives algebraic-coefficient independence of that basis. But in (9) the coefficients are algebraic, not all zero (since the nontrivial \(\xi\) has odd order), and sum to zero over \(j\) separately for every \(a\). They cannot be a nonzero constant vector in characteristic zero. Contradiction. Thus exactly \(W\) is the rational kernel, proving the claim.

Write \(d_\nu\) for the Smith exponents of the injective lattice map \(T\); these are finite and nonnegative. If a relative radical class in \(V/(W+p^eV)\) splits at every prime over \(p\) of \(L_{v,e}\), its local image over \(E_v\) must belong to the image of \(W\bmod p^e\) at each orientation (the local Kummer field is defined by the old bank). By (4), its local log image lies in a rational log plus \(p^e\mathcal L_u\). In particular \(Tx=0\) mod \(p^e\) in the target lattice (8). Hence the maximal subextension of \(M_{v,e}/L_{v,e}\) split at all primes over \(p\) has degree at most
\[
                          p^{\sum_\nu d_\nu}.                  \tag{10}
\]
This can also be seen by annihilating all relative decomposition subgroups via Kummer duality.

For everywhere-unramified extensions, replace the relative decomposition subgroups by their inertia subgroups. At each orientation the quotient between them embeds in the relative unramified quotient of \(M_{v,e,\mathfrak P}/E_v\), of order at most \(p^u\) by §3. Since the global relative group is abelian, for each fixed orientation all primes of \(L_{v,e}\) above it give the same relative local groups. Replacing a sum of the \(mN\) decomposition groups by the sum of their inertia groups can therefore increase the index by at most \(p^{umN}\). The extension is already relatively unramified away from \(p\), and the fields are totally imaginary. Combining with (10) proves the uniform bound
\[
 \boxed{
 [M_{v,e}^{\mathrm{ur}}:L_{v,e}]
                  \le p^{\,umN+\sum_\nu d_\nu}.}              \tag{11}
\]
Here \(M_{v,e}^{\mathrm{ur}}\) denotes only the maximal everywhere-unramified subfield within this particular refinement, not the entire Hilbert class field. The index in (8) is not explicitly estimated. Although (6) proves zero all-orientation split kernel over the base \(B_v\), the relative test over \(L_{v,e}\) is different: the old local coefficients in (8) may vary by orientation. Thus the huge refinement rank \(m(N-1)\) does not supply an unbounded extra class-field quotient over the original bank. This is qualitatively different from adjoining the rational cofactor primes, which can supply unbounded class-group quotients in the earlier note. Neither phenomenon excludes an isolated actual Wieferich square owner.

References: Granville's primitive odd-valuation theorem is Theorem 1 of [Primitive prime factors in second-order linear recurrence sequences](https://arxiv.org/pdf/1212.6306), used only for the optional valuation-only degree argument at even depth. The full result (6) does not rely on this input. The logarithmic independence input is the named theorem of Brumer cited in §3. All valuation and integral Smith structure arguments above are independent of that transcendence input; §§3--4 use it expressly.
