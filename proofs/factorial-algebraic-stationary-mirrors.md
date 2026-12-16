# Stationary square mirrors in fixed algebraic factorial families

*AI-assisted proof note, December 2026. The estimate concerns simultaneous actual square contacts under reciprocal reflection. It does not control every isolated nonstationary square.*

Fix \(F\in\mathbb Z[X,Y]\) of positive degree in \(Y\), squarefree over \(\mathbb Q(X)\), with \(F(X,0)\not\equiv0\). Discard rows where the leading coefficient, constant coefficient, or discriminant of \(F\) in \(Y\) is not a \(p\)-unit; in a sufficiently large prime band this costs \(O_F(1)\) rows per prime. For \(M\) primes \(p\in[P,2P]\), at most \(R\) row intervals per prime within \(0\le n<p\), and total interval lengths \(V\), the number of actual squares that are also squares in their reciprocal mirrors is
\[
 \ll_F M(R+1)+V^{3/4}
        \left(\frac{\log(2+V\log P)}{\log P}\right)^{1/4}.
\]
In the full band the bound is \(O_F(P^{3/2}/(\log P)^{3/4})\). In a mirror-closed collection all other actual squares pair injectively with exact-once contacts by the [reciprocal digit identity](factorial-polynomial-complement-and-multiplication-digits.md#1-reciprocal-polynomials).

## 1. Stationarity at a gap

Write \(d=\deg_Y F,\ \delta=H_n-W_p\bmod p,\ k=p-1-n\) and \(\sigma=(-1)^{n+1}\). The paired polynomial is \(Y^d F(-1-X,\sigma/Y)\). At a good square row \(n\), the paired square condition is
\[
 \delta=-F_X(n,n!)/(n!F_Y(n,n!))\pmod p .
\]
If \(\alpha(X)\) is the \(p\)-adic analytic root of \(F(X,Y)\) near \(n\) lifting \(n!\), this says \(\delta=\alpha'(n)/\alpha(n)\bmod p\). Hensel lifting gives \(\alpha(n)\equiv n!\bmod p^2\). At another stationary square row \(n+h\), let \(\beta\) denote the corresponding local root there. For \(P_h(X)=\prod_{i=1}^h(X+i)\), the branch difference
\[
 D_h(X)=P_h(X)\alpha(X)-\beta(X+h)
\]
has value zero modulo \(p^2\) and derivative zero modulo \(p\) at \(n\); for the derivative use \(H_{n+h}-H_n=P_h'(n)/P_h(n)\).

One may count the irreducible \(\mathbb Q(X)[Y]\)-factors separately, clearing denominators and omitting the finitely many fixed exceptional residue polynomials from the factors and pairwise resultants. Good contacts inherit the derivative condition on their own factor. Thus assume \(F\) irreducible over \(\mathbb Q(X)\). Then
\[
 R_h(X)=\operatorname{Res}_Y(F(X,Y),F(X+h,P_h(X)Y))
\]
is not identically zero: otherwise the two transformed irreducibles associate and the product of the roots \(N(X)\in\mathbb Q(X)^\times\) would satisfy \(N(X+h)=P_h(X)^dN(X)\), contrary to degrees at infinity. The resultant has degree \(O_F(h)\) and log height \(O_F(h\log(2h))\), by its determinant. We will use its primitive squarefree part, not assume the resultant itself separable.

## 2. Transversality of each branch pair for large gaps

Let \(S\) be the fixed finite complex locus of singular or nonunit root branches, namely the zeros of the three excluded coefficient polynomials. Off \(S\cup(S-h)\), a branch pair intersection is
\[
 P_h(X)=\beta(X+h)/\alpha(X).
\]
For large \(h\) every such intersection is transverse. First, the ordinary and reciprocal polynomial root bounds show that the right-hand side and its inverse are bounded by a fixed power of \(|X|+h\) away from fixed-radius disks around \(S,S-h\). For \(|X|\ge C h\) this is smaller than \(|P_h(X)|\ge(|X|/2)^h\). In the remaining region, choose disjoint fixed-radius disks (also disjoint after doubling radii) about the lattice points \(-1,\ldots,-h\) and \(S,S-h\), merging coincident centers. This is possible uniformly for integral \(h\) and fixed \(S\). Outside the disks the lattice product is at least \(\exp(h\log h-O_F(h))\), by ordering distances to the lattice, so there are no intersections there.

In a lattice disk containing no point of \(S\cup(S-h)\), the branch ratio \(\lambda=\beta(X+h)/\alpha(X)\) and its inverse are bounded by fixed powers of \(h\) on the doubled disk. The same is true for \(\lambda'/\lambda\) on the inner disk, by Cauchy. At an intersection \(X+i\) is exponentially small, as the remaining lattice factors have factorial-exponential product. The term \(1/(X+i)\) in \(P_h'/P_h\) dominates both the sum of reciprocals of those factors and \(\lambda'/\lambda\); it cannot cancel.

At a center \(z\) of \(S\cup(S-h)\), at most one branch is near its fixed singular set for large \(h\). Use a Puiseux parameter \(X-z=t^e\) for that branch. The ratio becomes \(t^b L_h(t)\), where \(b,e\) range over fixed finite sets and \(L_h\) is regular and nonvanishing on a small disk, with it, its inverse and its log derivative bounded by fixed powers of \(h\) on the inner disk. Indeed this is the fixed Puiseux unit times the unit of the other branch at a distant translated argument, estimated by the same root bounds and Cauchy. Meanwhile \(P_h=t^{e\nu}U_h(t^e)\), with \(\nu=0\) or 1 and \(U_h\) factorial-exponentially large with logarithmic derivative \(O_F(\log h)\) in \(X\). At a noncenter solution, \(t^{e\nu-b}U_h=L_h\). If \(e\nu-b\le0\) this is impossible for large \(h\); otherwise \(t\) is exponentially small, and the logarithmic derivative difference has nonzero dominant term \((e\nu-b)/t\). This proves transversality at all regular points; different regular pairs may still have the same abscissa.

## 3. The discriminant only needs the radical

At a good residue \(n\bmod p\), the series \(D_h(n+t)\) is not identically zero modulo \(p\) for \(h>2\deg_X F\): otherwise the ratio of two algebraic roots over \(\mathbb F_p(X)\) would equal \(P_h\). Normalize the valuation at infinity by \(v(X)=-1\). The valuations of the roots on both sides lie in \([-\deg_X F,\deg_X F]\) by the two endpoint coefficient bounds (the constant and leading coefficients reduce to nonzero polynomials). Their ratio cannot have valuation \(-h\).

Weierstrass preparation gives a monic distinguished factor \(W_n(t)\) with roots in the open \(p\)-adic unit disk, and with constant term divisible by \(p^2\) and derivative at zero divisible by \(p\). Each root is a zero of \(R_h(n+t)\). None lie in \(S\) or \(S-h\), since the bad branch polynomials are units at the center and remain so throughout the disk. Each is simple as a zero of \(D_h\): a multiple branch intersection would give, after embedding its algebraic coordinates into \(\mathbb C\), a nontransverse regular branch pair, contradicting §2. The implicit derivatives are algebraic at such regular points. Consequently \(W_n(X-n)\) divides the squarefree part \(R_h^{\mathrm{sf}}\) over \(\mathbb Q_p\), hence integrally by monic division.

For distinct significant residues, these monic factors have unit pairwise resultants. Each contributes at least two to the discriminant valuation, by the quadratic constant-term test for degree two or by the derivative-multiplication determinant modulo \(p\) for higher degree. Thus the ordinary integer discriminant of the primitive \(R_h^{\mathrm{sf}}\) counts all significant residues simultaneously, even if its leading coefficient is divisible by \(p\). The log height of the primitive squarefree part is \(O_F(h\log(2h))\) by the usual factor height bound, so its discriminant has log size \(O_F(h^2\log(2h))\).

For the finitely many small gaps below the characteristic-zero threshold, the fixed nonzero \(R_h\) costs \(O_F(M)\) starting residues for sufficiently large primes. The remaining short gaps \(h\le H\) cost \(O_F(H^3\log(2H)/\log P)\). First contacts per interval cost \(MR\) and long gaps cost \(O(V/H)\). Balancing the last two variable terms gives the stated estimate. No assumption of random branch values or Wilson quotients is used.
