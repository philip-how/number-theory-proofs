# Mirror ray profiles at all actual dyadic square owners

**Status: unconditional structural partial result, not an exclusion of square owners.** The [singleton mirror theorem](dyadic-plus3-singleton-mirror-ray-tower.md) extends to any actual owner of any depth, without assuming it is the only square owner. This is because the full square part of the row yields a single quadratic mirror with an explicit norm-3 or norm-6 element; the local logarithmic depth at each owner records exactly its exponent.

Let \(n\ge3,\ F=2^n\) and write
\[
F+3=d^2y,\qquad y>1\text{ squarefree},\ d\ge1 .
\]
The oddness of the row gives \(y\equiv3\bmod8\). If \(n=2m\), put \(D=y\) and \(a=2^m+d\sqrt D\), of norm \(-3\). If \(n=2m+1\), put \(D=2y\) and \(a=2^{m+1}+d\sqrt D\), of norm \(-6\). In both cases \(K=\mathbf Q(\sqrt D)\) is real, \(O_K=\mathbf Z[\sqrt D]\), 2 ramifies and 3 splits (indeed \(D\equiv1\bmod3\)). The natural mirror order \(\mathbf Z[d\sqrt D]\) has conductor exactly \(d\). Its norm element \(a\) generates \(P_3\) in the even case, \(P_2P_3\) in the odd case, for one oriented prime \(P_3\) above 3; \(P_2\) is the ramified prime above 2. All three primes in \(S=\{P_2,P_3,\bar P_3\}\) therefore have maximal-order class order at most 2.

Let \(p\ge5\) be any actual square owner, with
\[
h=v_p(F+3)=2e+\epsilon,\quad e\ge1,\quad\epsilon\in\{0,1\}.
\]
Then \(v_p(d)=e\), and \(p\) is unramified in \(K\) if \(\epsilon=0\), ramified if \(\epsilon=1\), because \(D\) has \(p\)-valuation precisely \(\epsilon\). Put
\[
b=\begin{cases}1&\epsilon=0,\\1/2&\epsilon=1.\end{cases}
\quad
s=\min\{v_p(\log 2),v_p(\log3)\},\quad w=v_p(\log u),
\]
where \(u>1\) is the fundamental unit of \(O_K\), all local valuations are normalized by \(v_p(p)=1\), and \(\log\) denotes the local \(p\)-adic logarithm killing residue torsion. The valuation \(w\) is the same in either split component since the logarithm of \(u\) is anti-invariant; it is finite since \(u\) is not torsion. We have \(w\in b+\mathbf Z_{\ge0}\), \(1\le s\le h\).

## 1. Exact local logarithmic lattice

The logarithm is an isomorphism on the principal units of the local quadratic algebra \(K_p=K\otimes\mathbf Q_p\), since their valuations are at least \(1\) (unramified) or \(1/2>1/(p-1)\) (ramified). Its full target decomposes, under rational/anti-invariant projections, into the rational line \(p\mathbf Z_p\) and the anti-line of valuation at least \(b\); in particular the latter is \(p\mathbf Z_p\sqrt D\) when unramified and \(\mathbf Z_p\sqrt D\) when ramified.

The actual norm element is a unit at all places over \(p\), and
\[
v_p\!\left(\frac a{\bar a}-1\right)
=v_p(2d\sqrt D/\bar a)=e+\epsilon/2,\qquad
v_p(\log(a/\bar a))=e+\epsilon/2 .
\tag{1}
\]
The exact depth identity
\[
v_p(\log3-n\log2)=v_p\!\left(\log(-3/F)\right)=h
\tag{2}
\]
follows from \(-3/F-1=-(F+3)/F\). Hence \(s\le h\) (and \(s\ge1\) for rational units).

Let \(U_S\) be the full \(S\)-unit group. The rational components of logs of \(U_S\) span \(p^s\mathbf Z_p\): all rational norms are powers of 2 and 3 up to sign, and these two rational elements themselves are in \(U_S\). The anti-invariant components span the line of valuation at least
\[
t_0=\min\{w,e+\epsilon/2\}.
\tag{3}
\]
To see exact generation, the valuation vectors of \(2,3,a\) at \((P_2,P_3,\bar P_3)\) are respectively \((2,0,0),(0,1,1),(0,1,0)\) in the even case, with the last replaced by \((1,1,0)\) in the odd case. These span a sublattice of index 2 in \(\mathbf Z^3\). Every \(S\)-unit therefore has its square equal to a product of powers of these three elements times a global unit. Since 2 is invertible in \(\mathbf Z_p\), their logs together with \(\log u\) span all of the local logs of \(U_S\). Subtracting the rational component of \(\log a\) using rational generators isolates its anti-component, half of (1), while \(\log u\) is anti-invariant by its norm \(\pm1\). This proves (3).

Thus the exact index in the full principal-log lattice is \(p^{s-1+t_0-b}\). In particular the anti-line is always saturated at exact depth \(h=2\), whether or not other square owners exist.

## 2. Exact ring-class and S-split ray-class kernels

For any \(j\ge1\), consider the quadratic order \(O_{p^j}=\mathbf Z+p^j O_K\) (this is separate from the natural full-conductor order at other primes). Its invertible prime classes above 2 and 3 are defined since these primes are coprime to its conductor. In the conductor kernel over the maximal order, the class of \(P_3\) in the even case and \(P_2P_3\) in the odd case is represented, up to inversion, by the local ratio \(a/\bar a\). The principal \(p\)-part of the conductor residue-unit quotient is the anti-log line modulo depth \(j+\epsilon/2\): the rational line is divided out, and \(\log\) identifies the depth-\(p^jO_{K_p}\) principal subgroup with that ideal. Dividing by global units then cuts the anti-line at depth \(\min(w,j+\epsilon/2)\). Formula (1) gives the exact order of the indicated class:
\[
p^{\max(0,\min(w,j+\epsilon/2)-e-\epsilon/2)}.
\tag{4}
\]
It is a pure \(p\)-power (the ratio of \(a\) has trivial residue torsion). The associated conductor kernel's \(p\)-primary part is cyclic of order \(p^{\max(0,\min(w,j+\epsilon/2)-b)}\). The order (4) gives the exact contribution of the explicit norm element to that kernel.

In the ordinary ray class group modulo \(p^j O_K\), quotient instead by all classes in \(S\). The local kernel over the maximal \(S\)-ideal class group is the residue-unit group modulo the images of \(U_S\), as in the singleton theorem: principal generators of localized ideals differ by \(S\)-units. The maximal \(S\)-class group's \(p\)-primary part is the same as the ordinary class group, because each class in \(S\) has order at most two. On the principal local \(p\)-part, the rational and anti-lines are independent by (3). Consequently the additional \(p\)-primary kernel is exactly
\[
C_{p^{r_j}}\times C_{p^{t_j}},\qquad
r_j=\max(0,\min(s,j)-1),\quad
t_j=\max(0,\min(w,e+\epsilon/2,j+\epsilon/2)-b),
\tag{5}
\]
where \(C_{p^0}\) is trivial. Conjugation acts trivially on the first factor and by inversion on the second. The exponents in (4) and (5) are integers by the stated valuation lattices. Prime-to-\(p\) residue torsion does not alter them: projection to the Sylow \(p\)-group commutes with taking the quotient by the unit images.

## 3. Global interpretation and exact depth-two dichotomy without isolation

Take the inverse limit of the above \(p\)-primary \(S\)-split ray groups. Its Galois group \(G\) describes the maximal abelian pro-\(p\) extension unramified away from \(p\) with \(S\) completely split; the local kernels stabilize at
\[
C_{p^{s-1}}\times C_{p^{t_0-b}}.
\]
The ordinary class-group quotient has conjugation acting by inversion (a quadratic ideal class times its conjugate is rational principal). Since \(p\) is odd, \(G\) decomposes into its invariant and anti-invariant parts under conjugation. The invariant part is the displayed cyclic rational factor; its corresponding extension is the compositum \(KC_s\) with the unique cyclic degree-\(p^{s-1}\) subfield \(C_s\) of \(\mathbf Q(\zeta_{p^s})\) (for \(s=1\) let \(C_s=\mathbf Q\)). Indeed 2 and 3 split in \(C_s\) by the definition of \(s\) via Fermat quotients, and \(KC_s/K\) has the same degree and is totally ramified at every prime over \(p\): the local base extension is unramified or tame quadratic, disjoint from the totally ramified \(p\)-power cyclotomic extension, and the resulting ramification index over the base is the full \(p\)-power degree. Its Galois action is invariant under quadratic conjugation because the rational extension is abelian. The anti-invariant part is an extension of \(\mathrm{Cl}(O_K)_{(p)}\) by the cyclic group \(C_{p^{t_0-b}}\); no splitting of that anti-extension is claimed.

If \(h=2\), then \(e=1,\epsilon=0\), hence \(t_0=b=1\). If \(p\) is ordinary in base two, \(s=1\); if not, \(s=2\) by (2) because both logs have valuation at least two. Thus for **every exact depth-two owner, including a row with arbitrarily many other square owners**, the maximal abelian pro-\(p\) extension of the mirror unramified outside \(p\) with 2 and 3 split is precisely its ordinary \(p\)-class field in the ordinary case, and its compositum with \(C_2\) in the Wieferich case. This is the exact dichotomy of the singleton theorem without isolation.

More generally for any ordinary square owner, \(s=1\), so if \(p\nmid h_K\) the entire abelian group is cyclic of order \(p^{t_0-b}\). The maximal pro-\(p\) extension with the same ramification and splitting conditions is then itself that finite cyclic extension: every finite \(p\)-group quotient has cyclic abelianization and hence is cyclic by the Burnside basis theorem, and its order is at most that of the given maximal abelian quotient. The exponent \(t_0-b\) is at most \(e-1\) when unramified or \(e\) when ramified. Similarly if \(p\nmid h_K\) and \(t_0=b\), the full extension is the rational cyclic one of degree \(p^{s-1}\), irrespective of ordinariness. The class number condition holds for example whenever \(p^{e+1}\gg \sqrt F\log F\) with a growing ratio, by the elementary Minkowski ideal count
\[
h_K\ll\sqrt{d_K}\log d_K\ll \sqrt F\log F/d\le \sqrt F\log F/p^e.
\]
These statements give a restriction on class fields of actual square owners, not their exclusion.

## 4. Small arithmetic check of the exact ray-kernel exponent

For \(7\le n\le45\), factoring \(2^n+3\) gave five actual square-owner labels: \((n,p,h)=(17,5,2),(17,7,2),(33,11,3),(37,5,2),(38,7,2)\). PARI/GP 2.17 computed the quadratic maximal-order class group, fundamental unit and the full ray class group modulo \(p^j\), for every \(j=1,2,3\). To quotient by the three primes in \(S\), their class vectors were appended as columns to the diagonal relation matrix of the ray group, and the index determined by Hermite normal form. The fundamental-unit log depth was calculated exactly modulo \(p^8\) from the coefficient of \(\sqrt D\) in \(u^{p^2-1}\) (this power kills residue torsion). The depths \(w\) were respectively \(2,2,1/2,3,1\); all had \(s=1\). Across all 15 ray groups the resulting \(p\)-primary quotient order had exactly the same \(p\)-valuation as the maximal class group, matching (5), including the two simultaneous depth-two owners in the row \(n=17\) and the ramified depth-three owner \(n=33\). These are checks of the local/class-group profile, not evidence of squarefree infinitude.
