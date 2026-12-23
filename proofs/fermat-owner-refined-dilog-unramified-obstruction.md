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

**Theorem.** If \(\det\mathcal D\ne0\) in \(\mathbb F_p\), then for every \(e\ge1\), \(v\ge u+e\),
\[
 \boxed{
  M_{v,e}^{\mathrm{ur}}=L_{v,e},}                               \tag{1}
\]
where the superscript denotes the maximal everywhere-unramified subextension of the particular refinement \(M_{v,e}/L_{v,e}\). In particular there is also no nontrivial subextension split at every prime over \(p\) of \(L_{v,e}\). This is not a claim that \(L_{v,e}\)'s full Hilbert class field is trivial: other radical fields, such as those obtained by adjoining rational cofactor primes, can supply genuine unramified extensions.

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

## 4. Finish

At every orientation \(a\) with \(\theta=\theta_0\), the hypothetical \(A_1\) from §1 is \(\prod_b\Pi_b^{c_b}\). By (2), after removing \(p\)-th powers and roots of unity it has representative
\[
                    1+\left(\sum_{b\in H}F(ba^{-1})c_b\right)
                              \pi^{p-2}\pmod{\pi^{p-1}}.
\]
By §1 its \(p\)-th-root field over \(E_v\) is unramified, so §2 requires the parenthesized coefficient to be zero. These conditions at all \(a\in H\) say exactly \(\mathcal D c=0\). The vector \(c\) was nonzero, contrary to the determinant assumption. Thus \(K_e=0\) for every \(e,v\) as claimed.

The determinant obstruction is an exact condition on an actual owner (including its second Fermat digit), not a claim that all actual owners must have nonzero determinant. When the determinant is singular the calculation supplies a necessary leading-coefficient condition on a possible relative unramified class; it does not prove existence of a nontrivial such class. No conclusion about the occurrence of isolated Wieferich prime-square divisors follows.
