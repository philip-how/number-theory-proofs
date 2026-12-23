# A finite dilogarithm determinant for the extra class-field quotient at a square owner

*AI-assisted partial result, 23 December 2026. This gives an explicit finite-field obstruction to unramified extensions within the base-two refinement of a genuine primitive Wieferich owner. It strengthens the bounded-quotient result of [the refined bank theorem](fermat-actual-owner-refined-base-two-kummer.md). It does not rule out the square owner itself.*

Let \(p\) be an odd prime of even exact order \(D=\operatorname{ord}_p2>2\) and exact depth
\[
 h=v_p(2^{p-1}-1)=v_p(\Phi_D(2))\ge2.
\]
In particular \(p\ge5\); \(D=2\) would be \(p=3,h=1\). Fix any \(1\le u\le h-1\), put \(N=p^u\), and take \(\theta^N=2\). For \(v\ge u+e\), \(e\ge1\), use the earlier refinement's fields
\[
 B_v=\mathbb Q(\zeta_D,\zeta_{p^v},\theta),\quad
 L_{v,e}=B_v((2-\zeta_D^a)^{1/p^e}:a\in H),\quad
 M_{v,e}=B_v((\theta-\zeta_D^a\zeta_N^j)^{1/p^e}:a\in H,\ j\bmod N),
\]
where \(H=(\mathbb Z/D\mathbb Z)^\times\). Write \(\beta_{a,j}=\theta-\zeta_D^a\zeta_N^j\), \(\alpha_a=\prod_j\beta_{a,j}=2-\zeta_D^a\). The exact relative radical group of \(M_{v,e}/B_v\) is free of rank \(N\varphi(D)\) over \(R_e=\mathbb Z/p^e\mathbb Z\), and that of \(L_{v,e}\) is its submodule of vectors constant separately in each \(j\)-block, by the earlier theorem.

Define the second Fermat digit and the finite dilogarithm
\[
 Q_2=\frac{2^{p-1}-1}{p^2}\bmod p,\qquad
 \mathscr L_{2,p}(x)=\sum_{n=1}^{p-1}\frac{x^n}{n^2}\in\mathbb F_p[x].
\]
Set \(F(1)=Q_2\), and for \(a\in H\), \(a\ne1\), set
\[
 F(a)=\frac{\mathscr L_{2,p}(2^{a-1})}{1-2^{a-1}}
                   \quad\text{in }\mathbb F_p.
\]
The denominator is nonzero by the exact order \(D\). Let \(\mathcal D=(F(ba^{-1}))_{a,b\in H}\), a multiplicative convolution matrix over \(\mathbb F_p\).

**Theorem.** For every \(1\le u\le h-1\), \(e\ge1\), \(v\ge u+e\), put \(d=\dim_{\mathbb F_p}\ker\mathcal D\). The following are equivalent:
\[
\boxed{
 \det\mathcal D\ne0\quad\Longleftrightarrow\quad
 M_{v,e}^{\mathrm{ur}}=L_{v,e}\quad\Longleftrightarrow\quad
 M_{v,e}^{\mathrm{spl}}=L_{v,e}.}                               \tag{1}
\]
Here the superscripts denote respectively the maximal everywhere-unramified subextension of the particular refinement \(M_{v,e}/L_{v,e}\), and its maximal subextension split at all primes over \(p\) of \(L_{v,e}\). More precisely, in the order-\(p\) torsion of each relative radical subgroup for these subextensions, the subspace invariant under the cyclic translations \(\theta\mapsto\theta\zeta_N\) is exactly parametrized by \(\ker\mathcal D\) via the first-moment vectors \(x_{a,j}=c_a j\) modulo block constants. In particular the \(p\)-ranks of both relative Galois groups lie between \(d\) and \((N-1)d\). This is not a claim that \(L_{v,e}\)'s full Hilbert class field is trivial: other radical fields, such as those obtained by adjoining rational cofactor primes, can supply genuine unramified extensions.

For the actual Wieferich owner \(p=1093\), \(D=364\), we find \(|H|=144\), \(Q_2=487\), and \(\det\mathcal D=258\pmod{1093}\). Thus (1) holds at every exponent and cyclotomic level for this owner. The [exact checker](../checks/fermat-owner-refined-dilog-determinant.py) computes both a modular Gaussian determinant and an independent multiplicative Fourier product, with separate evaluations of the finite dilogarithm; both give 258. No assumption about the other factors of \(\Phi_{364}(2)\) is needed.

## 1. Reduction of a hypothetical relative unramified class to first moments

Let \(V_e=R_e^{|H|N}\) be the coefficient lattice mod \(p^e\), \(W_e\) the primitive submodule of vectors constant in \(j\) for each \(a\). By Kummer duality the relative radical quotient for \(M_{v,e}/L_{v,e}\) is \(V_e/W_e\). The subgroup \(K_e\) of its classes defining cyclic fields unramified at every place of \(L_{v,e}\) is a subgroup (the annihilator of the sum of relative inertia subgroups), stable under the global translation \(\theta\mapsto\zeta_N\theta\). This induces just the cyclic \(j\)-shift, since the extra factor \(\zeta_N\) of each radicand is already a \(p^e\)-th power in \(B_v\) when \(v\ge u+e\).

Suppose \(K_e\ne0\). Its \(p\)-torsion is nonzero and stable under the cyclic group \(C_N\), hence contains a nonzero invariant. Under the natural identification of the \(p\)-torsion of \(V_e/W_e\) with \(p^{e-1}(V_1/W_1)\), represent this invariant by
\[
 p^{e-1}x,\qquad x_{a,j}=c_a j\pmod p
 \quad(c_a\in\mathbb F_p,\ \text{not all }0).
\]
Indeed invariance modulo block constants means the consecutive differences of \(x_{a,j}\) are constant within each block, and one can subtract the additive constants without changing the relative class. Choose integer representatives of the \(c_a\), and set \(A=\prod_{a,j}\beta_{a,j}^{c_a j}\), with \(j=0,\ldots,N-1\). Then adjoining \(A^{1/p}\) to \(L_{v,e}\) is the field defined by this order-\(p\) relative class, and is everywhere unramified.

At any orientation over \(p\) with \(\theta=\theta_0\in\mathbb Q_p\), denote the local fields \(E_u=\mathbb Q_p(\zeta_N)\), \(E_v=\mathbb Q_p(\zeta_{p^v})\). As in the earlier theorem \(\theta_0\in\mathbb Q_p\) is the canonical \(N\)-th root of 2, with Teichmüller part \(\omega(2)\) of order \(D\). All \(\beta\) at this orientation lie in \(E_u\), and the old \(\alpha_a\) lie in \(\mathbb Q_p\).

Let \(L_{\rm loc},M_{\rm loc}\) be the completions of \(L_{v,e},M_{v,e}\) over the chosen orientation. The local extension \(M_{\rm loc}/E_v\) is abelian of exponent dividing \(p^e\). If \(A^{1/p}\) lies in its maximal relative unramified subextension over \(L_{\rm loc}\), then it lies in \(L_{\rm loc}U\), where \(U/E_v\) is the unique unramified extension of degree \(p^e\). This follows either from the maximal unramified compositum rule for local fields, or from the identity of annihilating subgroups: the fixed field of \(I\cap\operatorname{Gal}(M_{\rm loc}/L_{\rm loc})\) is the compositum of \(L_{\rm loc}\) and the fixed field of the inertia \(I\) of \(M_{\rm loc}/E_v\); the latter degree divides \(p^e\). Both \(L_{\rm loc}/E_v\) and \(U/E_v\) are Kummer extensions of exponent dividing \(p^e\). Consequently the class of \(A^{p^{e-1}}\) modulo \(p^e\)-th powers in \(E_v\) belongs to the sum of the old rational radical subgroup and the unramified radical subgroup associated to \(U\).

Apply the local cyclotomic automorphism \(\sigma_{-1}\) fixing \(\mathbb Q_p\) and acting on the roots of unity by inversion. It fixes the old rational radical classes and preserves the unramified radical subgroup (the unramified extension \(U/E_v\) is unique). Subtracting the original relation shows that
\[
 B^{p^{e-1}},\qquad B=\frac{\sigma_{-1}(A)}{A}\in E_u,
\]
belongs modulo \(p^e\)-th powers to the unramified subgroup. In particular \(E_v(B^{1/p})/E_v\) is unramified. But \(\sigma_{-1}\) acts at our orientation by \(j\mapsto-j\), and for \(j\ne0\) the exponents \(j\) and \(N-j\) sum to \(N\), divisible by \(p\), while \(j=0\) has exponent 0. Thus \(\sigma_{-1}(A)A\) is a \(p\)-th power in \(E_u\), giving \(B\equiv A^{-2}\bmod E_u^{\times p}\). Since \(p\) is odd, also \(E_v(A^{1/p})/E_v\) is unramified. This argument applies at every orientation with \(\theta=\theta_0\), despite \(e\) possibly being larger than one and the old local coefficient choices possibly varying between orientations.

The order-\(p\) first-moment class is in fact always a class from the **first** refinement, even when \(u>1\). Reduce the weights modulo \(p\) and group the factors with \(j\equiv k\bmod p\). The exact identity
\[
 \prod_{j\equiv k\bmod p}(\theta_0-\zeta_D^a\zeta_N^j)
                =\theta_0^{p^{u-1}}-\zeta_D^a\zeta_p^k
\]
uses \(p^{u-1}\equiv1\bmod D\): it is the factorization over the \(p^{u-1}\) distinct roots with fixed residue \(k\). Consequently, modulo \(p\)-th powers in \(E_u\), \(A\) equals the first-refinement product
\[
 A_1=\prod_{a\in H}\prod_{k=0}^{p-1}
           (\theta_1-\zeta_D^a\zeta_p^k)^{c_a k},
 \qquad \theta_1=\theta_0^{p^{u-1}}\in\mathbb Q_p.
\]
Here \(\theta_1\) is the canonical \(p\)-th root of 2 with Teichmüller part \(\omega(2)\), independent of \(u\), and \(A_1\in E_1=\mathbb Q_p(\zeta_p)\). Its \(p\)-th-root extension over \(E_v\) is the same as that of \(A\) and therefore unramified.

## 2. An explicit local unramified class test

Put \(\pi=\zeta_p-1\), normalize the valuation by \(w(\pi)=1\); \(w(p)=p-1\). The cyclotomic equation gives \(p/\pi^{p-1}\equiv-1\bmod\pi\). For any nonzero \(d\in\mathbb F_p\) (use an integral lift), the class \(X=1+d\pi^p\) generates the unramified \(p\)-extension of \(E_1\) by a \(p\)-th root. In fact the polynomial
\[
       \frac{(1+\pi Z)^p-(1+d\pi^p)}{\pi^p}
\]
is integral and reduces to \(Z^p-Z-d\), irreducible over \(\mathbb F_p\) (a root has Frobenius orbit \(z,z+d,\ldots,z+(p-1)d\)). Its derivative is \(-1\) mod \(\pi\), so Hensel lifting in the unramified degree-\(p\) extension gives such a root, whose residue has degree \(p\). This proves the assertion.

Since \(E_v/E_1\) is totally ramified, the unique unramified degree-\(p\) extension of \(E_v\) is obtained from that class \(X\) by base change. If \(Y\in E_1^\times\) has unramified \(p\)-th-root extension over \(E_v\), then \(Y/X^k\in E_v^{\times p}\) for some \(k\bmod p\). The earlier exact torsion-adjusted root extraction test gives
\[
 E_v^{\times p}\cap E_1^\times=\mu(E_1)E_1^{\times p}
 \quad(v\ge2).
\]
For clarity, it follows by choosing the cyclotomic generator acting as \(1+p\) on all \(p\)-power roots of unity: if \(y^p=x\in E_1\) in the cyclotomic tower, write \(\sigma(y)/y\in\mu_p\) and divide \(y\) by a root of unity whose \(\sigma\)-quotient is this number, to get an \(E_1\)-root up to torsion. The converse holds already at \(E_2\). Thus \(Y\) modulo torsion and \(p\)-th powers is represented by \(X^k\).

It follows that a representative satisfying
\[
        Y\equiv1+f\pi^{p-2}\pmod{\pi^{p-1}}
\]
cannot have unramified \(p\)-th-root extension over \(E_v\) unless \(f=0\) in \(\mathbb F_p\). Indeed the unramified representative \(X^k\) is 1 mod \(\pi^{p-1}\). The \(p\)-th power of any principal unit is 1 mod \(\pi^{p-1}\), by binomial valuations (in fact it is 1 mod \(\pi^p\)). Any residue-unit factor can be absorbed into the prime-to-\(p\) torsion, since prime-to-\(p\) torsion maps bijectively under the \(p\)-th power and represents the residue. A nontrivial remaining \(p\)-power torsion factor in \(E_1\) has the form \(\zeta_p^j\) and differs from 1 at valuation one, whereas the given representative is 1 mod \(\pi^2\) since \(p-2\ge3\). Thus no such factor occurs, and \(f=0\).

## 3. Compute the first-moment local coefficient

Fix the orientation labelled \(a\in H\) with \(\zeta_D^a=\omega(2)\), with the first-refinement root \(\theta_1\) just defined. Write \(\theta_1=\omega(2)(1+\delta)\), so \(\delta\in p\mathbb Z_p\) and \(v_p(\delta)=h-1\). Put \(\Pi_b=\prod_{j=0}^{p-1}(\theta_1-\zeta_D^b\zeta_p^j)^j\). We show that after removing \(p\)-th powers and roots of unity in \(E_1\), it has a unit representative satisfying
\[
             \Pi_b\equiv1+F(ba^{-1})\pi^{p-2}
                                    \pmod{\pi^{p-1}}.         \tag{2}
\]
This congruence always means the class after those removals.

### Non-owning label \(b\ne a\)

Write \(\eta=\zeta_D^b\), \(b_0=\theta_1-\eta\in\mathbb Q_p^\times\) a unit, \(t=-\eta/b_0\). Since \(\sum_{j=0}^{p-1}j=p(p-1)/2\), the rational factor \(b_0^{p(p-1)/2}\) is a \(p\)-th power. Remaining is
\[
 P(t,\pi)=\prod_{j=0}^{p-1}(1+t((1+\pi)^j-1))^j.
\]
Reduction modulo \(\pi^{p-1}\) is exactly the truncated ring \(\mathbb F_p[T]/(T^{p-1})\) with \(\pi\mapsto T\): it has characteristic \(p\), all residue directions are powers of the uniformizer, and both sides have \(p^{p-1}\) elements. Formal logarithm and exponential are inverse maps on its nilpotent ideal \(T\), as all relevant denominators are smaller than \(p\). Set \(z=\log(1+T)\). In this ring
\[
 \log P(t,T)=\sum_{j=0}^{p-1} j\log(1+t(e^{jz}-1)).
\]
Write the coefficient of \(z^k/k!\) in \(\log(1+t(e^z-1))\) as \(L_k(t)\). For \(1\le k\le p-2\), the sum of \(j^{k+1}\) over \(\mathbb F_p\) vanishes unless \(k=p-2\), when it is \(-1\). Also \((p-2)!=1\bmod p\) by Wilson's theorem. Thus
\[
 P(t,T)\equiv1-L_{p-2}(t)T^{p-2}\pmod{T^{p-1}}.
\]
Modulo \(p\), put \(x=\eta/\theta_1=2^{ba^{-1}-1}\ne1\). Then \(t=x/(x-1)\) and \(1+t(e^z-1)=(1-xe^z)/(1-x)\). Differentiation in the formal rational function variable \(x\) gives
\[
 -L_{p-2}(t)=\sum_{n\ge1}n^{p-3}x^n
       =\frac{\sum_{n=1}^{p-1}n^{p-3}x^n}{1-x^p}
       =\frac{\mathscr L_{2,p}(x)}{1-x}
\]
at \(x\in\mathbb F_p\setminus\{1\}\). The first identity is initially a formal series in \(x\) and hence a rational function identity; after reduction mod \(p\) the second follows from periodicity of the coefficients modulo \(p\), and the last from \(n^{p-3}=n^{-2}\) and \(x^p=x\). This proves (2) for \(b\ne a\).

### Owning label \(b=a\)

Now \(\eta=\omega(2)\) and \(\theta_1/\eta=1+\delta\). The \(j=0\) factor is absent. After removing \(\eta^{p(p-1)/2}\), factor each term as
\[
        1+\delta-\zeta_p^j=(1-\zeta_p^j)
                            (1+\delta/(1-\zeta_p^j)).
\]
The product \(\prod_{j=1}^{p-1}(1-\zeta_p^j)^j\) is a \(p\)-th power times a root of unity: pair \(j\) and \(p-j\), using \(1-\zeta_p^{-j}=-\zeta_p^{-j}(1-\zeta_p^j)\), so the common factor has total exponent \(p\). Remove it. If \(c=\delta/p\bmod p\), then
\[
 \frac{\delta}{1-\zeta_p^j}
          \equiv \frac{c}{j}\pi^{p-2}\pmod{\pi^{p-1}},
\]
because \(p\equiv-\pi^{p-1}\bmod\pi^p\), and \(1-\zeta_p^j\equiv-j\pi\bmod\pi^2\). This formula includes the case \(h>2\), when \(c=0\). Multiplying with weights \(j\) leaves coefficient \((p-1)c=-c\). Finally \(2^{p-1}=(1+\delta)^{p(p-1)}\equiv1+(p-1)p\delta\bmod p^3\), so \(-c=Q_2\). This proves (2) with the prescribed diagonal sign.

## 4. Necessity

At every orientation \(a\) with \(\theta=\theta_0\), the hypothetical \(A_1\) from §1 is \(\prod_b\Pi_b^{c_b}\). By (2), after removing \(p\)-th powers and roots of unity it has representative
\[
                    1+\left(\sum_{b\in H}F(ba^{-1})c_b\right)
                              \pi^{p-2}\pmod{\pi^{p-1}}.
\]
By §1 its \(p\)-th-root field over \(E_v\) is unramified, so §2 requires the parenthesized coefficient to be zero. These conditions at all \(a\in H\) say exactly \(\mathcal D c=0\). This proves that the invariant order-\(p\) subspace of the relative unramified radical subgroup injects into \(\ker\mathcal D\); in particular if the determinant is nonzero then \(K_e=0\) for every \(e,v\).

## 5. Sufficiency and the exact first-moment invariant subspace

Conversely suppose \(\mathcal D c=0\). At a \(k=0\) orientation, the corresponding \(A_1\) from §1 has a representative \(Y\in E_1^\times\) after removal of torsion and \(p\)-th powers with
\[
                         Y\equiv1\pmod{\pi^{p-1}}
\]
by §3 and the vanishing coefficient. The product \(A_1\sigma_{-1}(A_1)\) is a \(p\)-th power by pairing the weights \(j,p-j\). Hence \(Y\sigma_{-1}(Y)\in\mu(E_1)E_1^{\times p}\). If \(Y\equiv1+f\pi^{p-1}\bmod\pi^p\), then \(\sigma_{-1}(\pi)\equiv-\pi\bmod\pi^2\) and \(p-1\) is even, so this product has coefficient \(2f\) at \(\pi^{p-1}\). The \(p\)-th power of any principal unit has valuation at least \(p\) in its difference from 1, and torsion of order \(p\) would contribute a valuation-one difference from 1 unless trivial (prime-to-\(p\) torsion can be removed by normalizing the residue of the other factor). It follows that \(2f=0\bmod p\), so \(f=0\) and \(Y\in U_p=1+\pi^p\mathcal O_{E_1}\).

In this unit range \(U_{p+1}=U_2^p\), as follows from the logarithm and exponential isomorphism for valuation \(w>1\) and \(w(p)=p-1\). Thus every element of \(U_p\) modulo \(p\)-th powers is represented by \(1+d'\pi^p\) with \(d'\in\mathbb F_p\), which is either trivial or the explicit unramified class from §2. We conclude \(A_1\) is an unramified class after allowing roots of unity, and in fact it is a *trivial* class after that removal: under every tame multiplier \(\sigma_t:\zeta_p\mapsto\zeta_p^t\), \(t\in\mathbb F_p^\times\), the first-moment class of \(A_1\) transforms by \(t^{-1}\), because reindexing \(tj\) replaces the weight \(j\) by \(t^{-1}j\) modulo \(p\). The unramified line instead transforms by \(t\), directly from \(\sigma_t(\pi)\equiv t\pi\bmod\pi^2\) and \(t^p=t\) in the representative \(1+d'\pi^p\) modulo \(U_{p+1}\). These are distinct characters since \(p\ge5\). Hence the class of \(A_1\) in \(E_1^\times/(\mu(E_1)E_1^{\times p})\) is zero. By torsion absorption it is a \(p\)-th power in \(E_v\) for \(v\ge u+e\ge2\).

To propagate this to all orientations of the deeper refinement, write the image of \(\theta\) as \(\theta_0\zeta_N^k\). Then the global radicand \(\beta_{a,j}\) at this orientation is \(\zeta_N^k\) times its value at the corresponding \(k=0\) orientation with \(j\) replaced by \(j-k\). The root-of-unity factor of the first-moment product is a \(p\)-th power in \(E_v\). Reindexing the weights \(j\) modulo \(p\) changes them from \(j-k\) by the block constant \(k\); thus \(A\) differs in its local \(p\)-power class from the product at the corresponding \(k=0\) orientation by the old block norm \(\prod_a\alpha_a^{k c_a}\). The latter has a \(p\)-th root in \(L_{\rm loc}\) since \(e\ge1\). The \(k=0\) product has the same class as \(A_1\) modulo \(p\)-th powers by §1, hence is a \(p\)-th power in \(E_v\). Therefore \(A^{1/p}\) already belongs to \(L_{\rm loc}\) at every prime over \(p\). The relative extension it defines is split at all these primes. At all other primes the entire refinement \(M_{v,e}/L_{v,e}\) is unramified, as proved in the earlier theorem (both banks have identical full tame inertia \(p^e\) at the odd primes dividing \(\Phi_D(2)\) other than \(p\), and all other relative radicands are units at places of residue characteristic different from \(p\)). Thus the extension is also everywhere unramified.

If \(c\ne0\), the vector \(p^{e-1}(c_a j)_{a,j}\) is nonzero of order \(p\) in \(V_e/W_e\), so by the exact global Kummer degree it defines a nontrivial cyclic degree-\(p\) extension of \(L_{v,e}\) in \(M_{v,e}\). Consequently every \(c\in\ker\mathcal D\) yields the corresponding invariant order-\(p\) radical class in the split subgroup (hence also the unramified subgroup) and the parametrization is injective. Together with §4 this proves (1) and the claimed equality of invariant subspaces for both groups.

Finally \(V_1/W_1\), for the cyclic translation operator \(g\), is a direct sum of \(|H|\) copies of \(\mathbb F_p[T]/(T^{N-1})\), with \(T=g-1\): the regular \(C_N\)-module is \(\mathbb F_p[T]/(T^N)\) and the constant vectors form its one-dimensional invariant line. Each of our order-\(p\) radical subgroups is a submodule of this space, so the nilpotent operator \(T\) has Jordan blocks of length at most \(N-1\), with number of blocks equal to its invariant dimension \(d\). Its dimension is between \(d\) and \((N-1)d\). By finite abelian Kummer duality this dimension is exactly the \(p\)-rank of the corresponding relative Galois group. The general higher exponent structure of these groups when \(d>0\) is not computed here.

The determinant criterion is exact for these particular class-field directions, including the singular case. It is not a claim that all actual owners have nonzero determinant and no conclusion about the occurrence of isolated Wieferich prime-square divisors follows.


## 6. Moving-base flexibility and an actual singular example

The theorem, with its same proof of the equivalences and invariant dimension, holds more generally for an integer base \(A_0\ge2\) coprime to \(p\) that is not a \(p\)-th power, with
\[
 D=\operatorname{ord}_p A_0>2\ \text{even},\qquad
 2\le h=v_p(A_0^{p-1}-1)<p.
\]
Replace \(2\) by \(A_0\) everywhere in the field/radicand definitions, put \(\theta^N=A_0\), and use the actual \(Q_2(A_0)=(A_0^{p-1}-1)/p^2\bmod p\) and \(A_0^{a-1}\) in \(F(a)\).

Here are the points in the argument involving the base. In the cyclotomic base \(\mathbb Q(\zeta_D,\zeta_{p^v})\), some prime \(q\mid A_0\) has rational valuation not divisible by \(p\), since \(A_0\) is not a \(p\)-th power. Necessarily \(q\ne p\). Its ramification index in this cyclotomic base is prime to \(p\), since the only ramification contribution at \(q\) is from the \(q\)-power dividing \(D\), and \(D<p\). Thus the valuation of \(A_0\) in this completed cyclotomic field is prime to \(p\). A root of \(X^N-A_0\) has valuation of denominator \(N\) in lowest terms in this normalization; its extension therefore has degree at least \(N\). This proves irreducibility and the full \(N\) global orientations of the base radical. At \(p\) the completion and canonical rational root proof are unchanged, using \(v_p(\log_p A_0)=h\) and \(u\le h-1\). Since \(D\mid p-1\), the identity between old and refined radicands remains true. At an old orientation the unique owning old factor has exact rational local valuation \(h\), prime to \(p\), and the others are units. Hence the mod-\(p\) cyclic-translation invariant argument of the earlier refinement theorem gives exactly the same global Kummer rank and all-oriented absolute split test, without a primitive companion assumption. The local first-moment algebra in §§1--5 is unchanged, because it uses only the Teichmüller residue of \(A_0\), exact depth and its second digit.

For relative unramifiedness away from \(p\), consider any prime of \(B_v\) of rational residue characteristic \(q\ne p\), using its normalized valuation. If \(q\mid A_0\), then \(\theta\) has positive valuation and all \(\beta,\alpha\) are units. Otherwise \(\theta\) is a unit; the \(N\)-th roots of unity have distinct reductions since \(q\ne p\). For each \(a\) at most one factor of \(\prod_j\beta_{a,j}=\alpha_a\) is a nonunit, and if so its exact valuation in \(B_v\) equals that of \(\alpha_a\). In an abelian tame \(p^e\)-power Kummer extension of this completed base the inertia order is the order of the subgroup of \(\mathbb Z/p^e\mathbb Z\) spanned by the valuations of the radicands (unit radicals supply only unramified extensions). The two banks have the same valuation subgroup by the preceding description, regardless of divisibility of any of the other depths by \(p\). Thus their relative inertia indices are equal, proving the refined extension over the old field is unramified at all such places. This checks all base-dependent prerequisites of the theorem.

As a small genuine depth-two **singular** example, take
\[
 p=7,\qquad A_0=68,\qquad D=6.
\]
The base is not a seventh power; it has \(v_{17}(68)=1\). The residue 5 has order 6 mod 7, and
\[
 \Phi_6(68)=4557=7^2\cdot3\cdot31,\qquad
 68^6\equiv197=1+4\cdot49\pmod{343}.
\]
Thus \(h=2,\ Q_2(68)=4\) in \(\mathbb F_7\). Here \(H=\{1,5\}\), \(68^4=2\bmod7\), \(\mathscr L_{2,7}(2)=3\bmod7\), and \(F(5)=3/(1-2)=4\bmod7\). The matrix
\[
                        \begin{pmatrix}4&4\\4&4\end{pmatrix}
\]
has one-dimensional kernel generated by \((1,-1)\). In this example, for every \(e\ge1,v\ge e+1\), with \(\theta^7=68\), adjoining the \(7\)-th root of
\[
 \prod_{j=0}^{6}(\theta-\zeta_6\zeta_7^j)^j
                        (\theta-\zeta_6^5\zeta_7^j)^{-j}
\]
to the old field \(L_{v,e}\) produces a genuine cyclic degree-7 extension which is everywhere unramified and splits at every place over 7. This shows that the singular alternative is not merely a formal possibility.

One can vary these outcomes independently by moving the base. For a fixed odd \(p\) and residue \(g\in\mathbb F_p^\times\) of even order \(D>2\), choose the Teichmüller lift \(w\bmod p^3\) (equivalently \(w^{p-1}\equiv1\bmod p^3\) and \(w\equiv g\bmod p\); existence and uniqueness follow by Hensel's lemma). The integers \(A_0\equiv w+p^2 t\bmod p^3\), \(t\bmod p\), have
\[
 Q_2(A_0)\equiv-g^{-1}t\pmod p.
\]
Thus the diagonal digit runs bijectively through \(\mathbb F_p\), whereas the off-diagonal matrix depends only on \(g\). Its trivial-character vector is an eigenvector, with eigenvalue the row sum, so by choosing the negative off-diagonal row sum as the diagonal digit one always obtains a singular matrix. If this digit is nonzero, the depth is exactly two; if it is zero, lift the Teichmüller residue mod \(p^4\) and add \(p^3 s\) for any nonzero \(s\bmod p\) to give exact depth three. The latter is always less than \(p\) because \(D>2\) forces \(p\ge5\). Conversely the determinant is a monic polynomial of degree \(|H|=\varphi(D)<p-1\) in the diagonal digit, so among the \(p-1\) nonzero digits there is one giving a nonzero determinant and exact depth two. For any finite collection of defining primes, choices of residues modulo \(p^4\) at the distinct primes can be combined by the Chinese remainder theorem; imposing in addition \(A_0\equiv q_0\bmod q_0^2\) at an auxiliary distinct prime ensures \(v_{q_0}(A_0)=1\), so the resulting positive integer base is not a \(p\)-th power for any defining prime. This prescribes the singular or invertible behavior of these relative class-field quotients independently at the chosen actual owners of the moving base.

This moving-base flexibility explains why the order, the condition of a Wieferich hit, and the abstract degree of the refinement alone cannot force its unramified quotient to vanish. It is a separate statement about variable \(A_0\), not about the fixed base \(2\), and does not solve any fixed-shift squarefree-infinitude question.


## 7. Higher first-layer moments and the exact rank of the singular example

For \(u=1\) one can sharpen the crude Jordan bound by using higher moments. We state a necessary condition for moments \(2\le k\le p-3\); it applies also to the generalized integer base of §6. Put \(n=p-1-k\), so \(2\le n\le p-3\), and let \(B_n\) denote the Bernoulli numbers in the convention \(z/(e^z-1)=\sum_{r\ge0}B_r z^r/r!\). Define \(\mathscr L_{\ell,p}(x)=\sum_{j=1}^{p-1}x^j/j^\ell\) and the convolution matrix \(\mathcal D_k=(F_k(ba^{-1}))_{a,b\in H}\), where
\[
 F_k(1)=-\frac{B_n}{n\,n!}\pmod p,\qquad
 F_k(a)=\frac{\mathscr L_{k+1,p}(A_0^{a-1})}
                       {n!\,(1-A_0^{a-1})}\quad(a\ne1).
\]
Here \(A_0=2\) in the original base, and all denominators are prime to \(p\): the Bernoulli coefficient up to this degree is obtained by inverting the formal series \((e^z-1)/z\), whose factorial denominators through degree \(n\) are prime to \(p\). Set \(\mathcal D_1=\mathcal D\).

For every \(e\ge1,v\ge e+1\), if \(p^{e-1}x\) is an everywhere-unramified relative radical class with a homogeneous representative \(x_{a,j}=c_a j^k\) mod \(p\), \(1\le k\le p-3\), then
\[
                         \mathcal D_k c=0.                    \tag{3}
\]
The same necessary condition applies to all-\(p\)-split classes. For \(k=1\) this is §4, and is sufficient for that moment by §5.

For \(k\ge2\), the local argument of §1 applies with a tame generator \(\sigma_t:\zeta_{p^v}\mapsto\zeta_{p^v}^t\), where \(t\) is primitive mod \(p\), in place of inversion. Since the old radicands are rational at each orientation, subtraction of the original relation again makes \(\sigma_t(A)/A\) a local unramified \(p\)-class over \(E_v\). At any orientation with the rational root \(\theta=\theta_0\), the weighted product \(A=\prod_{a,j}\beta_{a,j}^{c_a j^k}\) satisfies
\(\sigma_t(A)\equiv A^{t^{-k}}\bmod E_1^{\times p}\) by reindexing \(tj\) modulo \(p\). Now \(1\le k<p-1\) gives \(t^{-k}-1\ne0\) in \(\mathbb F_p\), so \(A\)'s own \(p\)-th-root extension over \(E_v\) is unramified. This works at arbitrary \(e\) by the same order-\(p\) radical reduction as in §1; it does not require inversion to change an even moment's sign.

At a non-owning label, remove the rational factor \(b_0^{\sum j^k}\) (a \(p\)-th power because \(\sum_{j=0}^{p-1} j^k=0\bmod p\)). In the notation of §3, truncate formal logs modulo \(\pi^{n+1}\); the sum of \(j^{k+r}\) for \(1\le r\le n\) vanishes except \(r=n\), where it is \(-1\). The same formal calculation now gives leading coefficient \(-L_n(t)/n!\), with
\[
 -L_n(t)=\sum_{r\ge1}r^{n-1}x^r
    =\mathscr L_{k+1,p}(x)/(1-x)
\]
at \(x\in\mathbb F_p^\times\setminus\{1\}\), by \(n-1=p-2-k\equiv-(k+1)\pmod{p-1}\). This gives the non-owning entry of \(F_k\), with all previous coefficients zero.

At the owning label, remove the Teichmüller factor from the weighted product as before, and factor the remaining terms into \(1-\zeta_p^j\) and \(1+\delta/(1-\zeta_p^j)\), \(1\le j<p\). The latter corrections have valuation at least \(p-2\), so are irrelevant modulo \(\pi^{n+1}\) since \(n\le p-3\). Write
\[
 \prod_{j=1}^{p-1}(1-\zeta_p^j)^{j^k}
   =\Big(\prod_{j=1}^{p-1}(-j)^{j^k}\Big)
      \pi^{\sum_{j=1}^{p-1}j^k}
      \prod_{j=1}^{p-1}
             \left(\frac{(1+\pi)^j-1}{j\pi}\right)^{j^k}.
\]
The uniformizer exponent is divisible by \(p\), hence its factor is a \(p\)-th power. The rational factor on the right is a \(p\)-adic unit; after removing its rational Teichmüller residue it is 1 mod \(p\), so contributes nothing modulo \(\pi^{n+1}\) (here \(w(p)=p-1>n\)). In the truncated formal ring set \(z=\log(1+T)\). Factor the last quotient as
\[
 \frac{(1+T)^j-1}{jT}
       =\frac{e^{jz}-1}{jz}\cdot\frac{z}{T}.
\]
Both factors have constant term 1. The common factor \(z/T\) vanishes from the weighted log modulo \(p\) by \(\sum j^k=0\). The identity
\[
 \log\frac{e^z-1}{z}
       =\frac z2+\sum_{r=2}^{n}\frac{B_r}{r\,r!}z^r
         \pmod{z^{n+1}}
\]
follows by differentiating: \(e^z/(e^z-1)-1/z=1/2+\sum_{r\ge2}B_r z^{r-1}/r!\). Weighting the expansion with \(j^k\) again kills all coefficients below \(n\), and at degree \(n\) gives \(-B_n/(n n!)\), as \(\sum j^{k+n}=-1\bmod p\). This proves the owning entry with its sign, after the stated removals.

It follows that the full product at orientation \(a\) has unit representative \(1+(\mathcal D_k c)_a\pi^n\bmod\pi^{n+1}\). As in §2, an unramified \(p\)-class over \(E_v\) would be represented over \(E_1\) by \(1+d'\pi^p\) times a root of unity and a \(p\)-th power. This has no nonzero leading coefficient at degree \(2\le n<p-1\), since \(p\)-th principal-unit powers have valuation at least \(p\) in their difference from one, and nontrivial \(p\)-torsion would give a degree-one coefficient. Thus \((\mathcal D_k c)_a=0\) at every orientation, establishing (3).

There is a convenient exact consequence for the singular example \(A_0=68,p=7,D=6,u=1\). More generally, for \(u=1\), identify each coefficient block of \(V_1/W_1\) with functions on \(\mathbb F_p\) modulo constants, uniquely represented by polynomials in \(j\) of degrees \(1,\ldots,p-1\) with zero constant term. The finite tame multipliers \(t\) act on the \(j^k\) line by \(t^{-k}\); these \(p-1\) characters are distinct over \(\mathbb F_p\). The order-\(p\) radical submodule of either relative unramified or split subgroup is stable under these multipliers (global automorphisms fixing \(\theta,\zeta_D\) and multiplying \(\zeta_{p^v}\) by a suitable exponent), under \(H\) relabeling the \(a\)-coordinates, and under translation in \(j\). Thus it decomposes by degree \(k\) and, after scalar extension to \(\overline{\mathbb F}_p\), by the characters \(\chi\) of \(H\); each degree-character line has multiplicity one. (The group \(H\) has order prime to \(p\), so it is semisimple.) If a degree-\(k\) character line occurs, subtracting its translate lowers the polynomial degree to \(k-1\) with nonzero leading coefficient \(\pm k\), and projecting to this distinct multiplier character shows that the degree-\((k-1)\) line of the same \(H\)-character occurs, provided \(k>1\). Consequently the degree support of each \(H\)-character is an initial interval (possibly empty), and (3) must hold on each of its moment lines with \(k\le p-3\).

For \(A_0=68,p=7\), \(H=C_2\) has two characters already over \(\mathbb F_7\). The first moment matrix has diagonal and off-diagonal entries 4, so its trivial-character eigenvalue is \(8=1\bmod7\) and its sign-character eigenvalue is 0. The sign-character first moment occurs by §5. At the second moment \(n=4\), the owning coefficient is
\[
          -B_4/(4\cdot4!)=1/2880=5\bmod7,
\]
while the non-owning coefficient is \(\mathscr L_{3,7}(2)/(4!(1-2))=2/(-24)=4\bmod7\). The sign-character eigenvalue is therefore \(5-4=1\bmod7\), nonzero. No degree-two sign line can occur by (3), and no higher sign line can occur by the translation argument. The trivial character has no degree-one line and therefore no higher line. We obtain the exact conclusion
\[
 \boxed{\operatorname{rank}_7
       \operatorname{Gal}(M_{v,e}^{\mathrm{ur}}/L_{v,e})
       =\operatorname{rank}_7
       \operatorname{Gal}(M_{v,e}^{\mathrm{spl}}/L_{v,e})
       =1\quad(e\ge1,\ v\ge e+1)}
\]
for this explicit singular owner of the moving base \(68\). Here the \(7\)-rank is the dimension of the order-7 subgroup, equivalently the minimal number of generators of the finite abelian 7-group.

In fact a general exponent bound for small-rank relative radical subgroups makes these two groups exactly \(C_7\). Let \(K\subset V_e/W_e\) be any translation-stable subgroup of finite \(p\)-rank \(r<p-1\), now allowing any \(N=p^u\), and write \(T\) for its cyclic translation operator. The translation norm \(1+T+\cdots+T^{N-1}\) kills the whole quotient \(V_e/W_e\) because summing cyclic translates produces a vector constant in each \(j\)-block. Hence
\[
                      \prod_{s=1}^u\Phi_{p^s}(T) K=0.
\]
For each \(s\), the quotient \(K/\Phi_{p^s}(T)K\) is a finite module over the discrete valuation ring \(\mathbb Z_p[X]/\Phi_{p^s}(X)=\mathbb Z_p[\zeta_{p^s}]\), with uniformizer \(\varpi=\zeta_{p^s}-1\) and ramification index \(e_s=(p-1)p^{s-1}\). Its \(p\)-rank is at most \(r\), since it is an abelian quotient of \(K\). Each elementary cyclic module \(\mathcal O/(\varpi^\ell)\) over this ring has \(p\)-rank \(\min(\ell,e_s)\), as its quotient by \(p\) has that dimension over the residue field \(\mathbb F_p\). Since \(r<p-1\le e_s\), every nonzero component has \(\ell<e_s\), so is killed by \(p\). This proves \(pK\subset\Phi_{p^s}(T)K\) for every \(s\). The polynomials commute, so iterating these inclusions gives \(p^u K\subset\prod_{s=1}^u\Phi_{p^s}(T)K=0\). Thus its exponent divides \(p^u\).

In the example \(A_0=68,p=7,u=1\), both relative radical subgroups have rank one \(<p-1\), and the exact exponent therefore divides \(7\). Their nontriviality and duality prove
\[
 \boxed{\operatorname{Gal}(M_{v,e}^{\mathrm{ur}}/L_{v,e})
        \ \cong\ \operatorname{Gal}(M_{v,e}^{\mathrm{spl}}/L_{v,e})
        \ \cong\ C_7 \qquad(e\ge1,\ v\ge e+1).}
\]
Since the split quotient field is contained in the unramified quotient field and both now have degree 7, they are the same field. The fixed-base result at \(1093\) remains the zero-group conclusion (1). No claim about eliminating any isolated primitive square divisor is made.
