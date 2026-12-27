# The full mirror S-unit Kummer extension at an actual dyadic square owner

**Status: unconditional local/global structural result, not a squarefree-infinitude proof.** Retain the notation of the [all-owner ray profile](dyadic-plus3-all-owner-mirror-ray-profiles.md): \(F+3=d^2y\), \(K=\mathbf Q(\sqrt D)\) with \(D=y\) for even rows or \(2y\) for odd rows, \(a\) of norm \(-3\) or \(-6\), \(S=\{P_2,P_3,\bar P_3\}\), \(u>1\) the fundamental unit, and an actual owner \(p\ge5\) of depth \(h=2e+\epsilon\ge2\). Put
\[
b=1\ (\epsilon=0),\quad b=1/2\ (\epsilon=1),\qquad
s=\min(v_p(\log2),v_p(\log3)),\qquad
t_0=\min(v_p(\log u),e+\epsilon/2).
\]
The previous theorem gives the exact rational and anti-invariant \(S\)-unit log lines of depth \(s,t_0\), with principal-unit baseline depths \(1,b\), respectively.

Let \(L=K(\zeta_p)\); the intersection of \(K\) with the cyclotomic field is trivial, because \(K\) is quadratic and ramified at 2 whereas the odd prime-conductor cyclotomic field is unramified at 2. Let
\[
M=L(2^{1/p},3^{1/p},(a/\bar a)^{1/p},u^{1/p}) .
\]

## 1. Exact degree and Galois action

The \(S\)-unit group has rank four. The three elements \(2,3,a\) generate a valuation lattice of index two in \(\mathbf Z^S\), by the explicit vectors in the all-owner theorem, while \(u\) generates the global units modulo sign. Thus their classes generate \(U_S/U_S^p\) and are independent, and replacing \(a\) by \(a/\bar a\) preserves this property for odd \(p\) (its class equals \(2[a]-[N a]\) additively, with norm supported at 2,3). An \(S\)-unit which is a \(p\)-th power in \(K^\times\) has its root again an \(S\)-unit, by its finite valuations; hence these classes are independent in \(K^\times/K^{\times p}\). They remain independent over \(L\), because \([L:K]=p-1\) is prime to \(p\) and taking norms proves injectivity on \(p\)-th-power classes. Kummer theory gives
\[
\operatorname{Gal}(M/L)\simeq (C_p)^4.
\]

Write \(\chi\) for the quadratic character of \(K/\mathbf Q\) on \(\operatorname{Gal}(L/\mathbf Q)\), and \(\omega\) for the mod-\(p\) cyclotomic character. The four-dimensional Kummer radical over \(\mathbf F_p\) has two trivial lines from 2,3 and two \(\chi\)-lines from \(a/\bar a,u\); conjugation inverts the latter two modulo signs (signs are \(p\)-th powers). Thus it is Galois-stable, \(M/\mathbf Q\) is Galois, and the Galois action of \(\operatorname{Gal}(L/\mathbf Q)\) on \(\operatorname{Gal}(M/L)\) has module \(\omega^{\oplus2}\oplus(\chi\omega)^{\oplus2}\), by Kummer duality into \(\mu_p\). The full Galois group is the semidirect product with this action, by Schur–Zassenhaus since the quotient order \(2(p-1)\) is coprime to \(p\).

Every prime outside those over 2,3,p is unramified in \(M/L\). At each prime over 2 or 3 the inertia group of \(M/L\) has exactly order \(p\): all the radicals are local units or have the given \(S\)-valuations; some radical has valuation prime to \(p\), since the lattice index is two and passage to \(L\) multiplies local valuations by a divisor of \(p-1\). A \(p\)-th root of a unit at residue characteristic different from \(p\) lies in an unramified extension by Hensel's lemma; the valuation direction gives the nontrivial totally ramified degree-\(p\) part. Tame inertia in this elementary abelian extension is cyclic, so its order is exactly \(p\). No claim about the unramified residue-degree factor at such primes is necessary.

## 2. Exact local rank at the actual prime

Define
\[
r=\mathbf 1_{s=1},\qquad t=\mathbf 1_{t_0=b}.
\]
At a nonsplit place of \(K\) over \(p\), the local image of the global \(S\)-unit group modulo \(p\)-th powers has dimension \(r+t\). Indeed the principal logarithm identifies \(p\)-th powers of units exactly with \(p\) times the principal-log lattice; residue torsion has order prime to \(p\). Its rational and anti-invariant components are one-dimensional over \(\mathbf F_p\) before imposing the global depth, and the two computed depths determine whether the respective image is zero or all of this one-dimensional space. Since \(L/K\) locally has degree prime to \(p\), this description remains valid for the image in each completion of \(L\) above that place. The local Kummer degree over \(L\) is therefore \(p^{r+t}\).

If \(p\) splits in \(K\), a single local factor is \(\mathbf Q_p\), so its principal-unit quotient has only one dimension; the rational and anti-invariant components project to the same line, each nonzero precisely when its corresponding indicator is one. The local Kummer degree at **each** place of \(L\) over \(p\) is then \(p^{\max(r,t)}\). The combined images over the two split base places have dimension \(r+t\), with the usual plus and minus directions.

For exact depth two, \(t=1\) without any assumption on the global unit, because the actual ratio \(a/\bar a\) has log valuation one. Also \(r=1\) for ordinary base-two owners, \(r=0\) for Wieferich owners (in the latter case both rational logs have depth at least two, and the exact depth implies their minimum is two). Thus inert ordinary depth-two owners give local degree \(p^2\) at each place, inert Wieferich depth-two owners degree \(p\), and split depth-two owners degree \(p\) at each place in either case.

## 3. Elementary local conductor calculation

At any place of \(L\) over \(p\), the absolute ramification index is \(p-1\). For unramified or split \(K_p\) this is immediate from the cyclotomic local extension. If \(K_p/\mathbf Q_p\) is ramified quadratic, it differs from the ramified quadratic subfield of \(\mathbf Q_p(\zeta_p)\) by at most an unramified quadratic twist: for odd \(p\), ramified quadratic square classes are represented by \(p\) and \(p\) times a nonsquare unit, whose ratio gives the unramified quadratic square class. Thus the compositum has ramification index \(p-1\) also in that case. Denote the integer-normalized valuation in the completion \(L_v\) by \(v_L\).

We recall the following direct conductor calculation for use here. Suppose a local radical class is represented by a principal unit \(\alpha\) with \(v_L(\alpha-1)=c\), where \(0<c<p\) is prime to \(p\). Newton's polygon for \((1+T)^p-\alpha\) has a single slope \(-c/p\): the constant term has valuation \(c\), intermediate coefficients have valuation \(p-1\ge c\), and the leading coefficient has valuation zero. Hence a root \(\theta=\alpha^{1/p}-1\) has valuation \(c/p\), and the cyclic degree-\(p\) extension is totally ramified. In the extension's integer-normalized valuation \(v_E\), choose integers \(A,B\) with \(Ac+Bp=1\) and form the uniformizer \(\varpi=\theta^A\pi^B\), where \(\pi\) is a uniformizer of \(L_v\). Each nontrivial automorphism sends \(\theta\mapsto\zeta_p^i(1+\theta)-1\), and consequently
\[
v_E(\sigma(\theta)/\theta-1)=p-c,
\qquad v_E(\sigma(\varpi)-\varpi)=1+p-c.
\]
In the second equality \(p\nmid A\) ensures that raising a principal unit of positive valuation to \(A\) preserves that valuation. The lower ramification break is \(p-c\), and since this is a cyclic degree-\(p\) extension with a unique positive break, the upper break is the same. Its local conductor exponent is \(p-c+1\).

In the present Kummer extension the principal-unit representatives can be obtained by removing the residue torsion of each local \(S\)-unit; this does not alter the Kummer class since the torsion is prime to \(p\). In nonsplit unramified \(K_p\), every nonzero local Kummer class from the \(S\)-units has a representative of log (and principal-unit) valuation exactly one: the nonzero rational or anti component survives modulo \(p\) times its lattice, and these components cannot cancel. The same assertion holds in an individual split factor if the image is nonzero, because its principal-unit quotient is one-dimensional. Therefore \(c=p-1\), and every nontrivial cyclic local subextension has conductor exponent 2, i.e. break 1. There is no nontrivial unramified subextension: any such subextension would contain a cyclic degree-\(p\) line, while all the lines are ramified. Hence the whole local extension is totally and weakly ramified.

In ramified \(K_p\), if the anti-indicator is one, every local class having a nonzero anti-component has valuation exactly \(1/2\) in its principal representative, while a nonzero pure rational class has valuation one. The latter condition includes classes whose anti-component is zero only modulo \(p\)-th powers, since removing that component by a \(p\)-th power preserves the rational line. Consequently
\[
c=(p-1)/2\quad\Longrightarrow\quad\text{conductor }(p+3)/2
\]
for every nonzero anti-component, and conductor 2 for each nonzero pure rational direction. If the anti-indicator is zero only the rational direction can occur. Again all nontrivial cyclic subextensions are totally ramified. In particular the degree and the multiset of conductor exponents of the cyclic degree-\(p\) lines are exact: if \(r,t\in\{0,1\}\) in the ramified case, there are \(r\) lines of conductor 2, and, when \(t=1\), \(p^r\) lines of conductor \((p+3)/2\). The latter count is obtained by normalizing the nonzero anti-coordinate to one and choosing any rational coefficient. Higher-depth owners enter only through the two exact local indices \(s,t_0\).

This gives the full explicit degree-four radical module over \(\mathbf F_p\), its global Galois action, and the local conductor profile at every actual square owner, including simultaneous owners and higher-depth owners. It does not produce a contradiction to a single ordinary depth-two owner.
