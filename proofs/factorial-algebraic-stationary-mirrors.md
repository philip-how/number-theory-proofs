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


## 4. Uniformity for polynomial-height algebraic families

For one primitive \(F\) of bounded bidegree \(D\), with integer coefficient heights at most \(P^K\), allowed to change with the band, the same argument gives the bound
\[
 \ll_{D,K} MR+M\left(\frac{\log P}{\log\log P}\right)^2+V^{3/4}+P^{2/3}.
\]
Assume as before that \(F\) is squarefree in \(Y\) over \(\mathbb Q(X)\), with nonzero constant term in \(Y\). Count its distinct primitive irreducible factors separately after removing \(X\)-content. These factors have heights \(P^{O_{D,K}(1)}\) by fixed-degree factor bounds.

For the complex argument, all fixed-degree bad-locus polynomials and their \(h\)-translates have polynomial height, uniformly for \(h\le2P\). Distinct centers among their roots and the lattice points are polynomially separated by the fixed-degree root separation bound (adjoin one linear factor for comparison to a lattice point). Thus all disks in §2 may be taken with radii \(P^{-J}\) for a fixed large \(J(D,K)\). Outside those disks and within a sufficiently large polynomial radius, root and reciprocal-root bounds are polynomial in \(P\), while the lattice product is at least \(\exp(h\log h-O_{D,K}(h+\log P))\). Outside the large radius the direct monic lattice product dominates the power bound for the branch ratio as before.

Now both branches can have a singularity at the same center. On a punctured disk remove their finite monodromy simultaneously with \(X-z=t^e\), for \(e\le(D!)^2\). The endpoint coefficient bounds show that both branches have at worst poles at \(t=0\), with vanishing or pole orders bounded in terms of \(D,e\). On the outer \(t\)-circle the roots and inverses are bounded by a polynomial in \(P\). After factoring out their respective powers of \(t\), the resulting holomorphic units and their inverses satisfy polynomial bounds throughout by the maximum modulus principle and have polynomial logarithmic derivative bounds on an inner disk by Cauchy. A noncenter solution therefore again has \(t^{e\nu-b} D_h(t^e)=L_h(t)\). A nonpositive exponent is impossible, and otherwise \(t\) is smaller than any fixed polynomial loss, provided \(h\ge C_{D,K}\log P/\log\log P\) with a large enough constant. The logarithmic derivative difference then cannot vanish. Between the inner and outer disks the direct size bound rules out intersections. The radical discriminant bound is now \(O_{D,K}(h^2\log P)\) on this range.

For smaller \(h>2D\), the infinity valuation argument already keeps the mod-\(p\) resultant nonzero at a prime where the endpoint coefficient polynomials are nonzero. For the fixed gaps \(h\le2D\), the characteristic-zero resultants of the individual irreducible factors are nonzero and have heights \(P^{O_{D,K}(1)}\). Therefore only \(O_{D,K}(1)\) primes in the band can annihilate one of these entire polynomials or one of the fixed-degree excluded coefficient polynomials. Outside these primes, the small gaps cost \(O_{D,K}(M(\log P/\log\log P)^2)\) using the degree bound \(O_D(h)\). The large gaps cost \(O_{D,K}(H^3)\) and the long gaps \(O(V/H)\).

At an exceptional prime the original primitive polynomial has nonzero reduction. Remove its \(X\)-content and \(Y\)-power, costing at most \(O_D(1)\) row residues (the factorial argument is a unit). The remaining tame contacts number \(O_D(P^{2/3})\): select every \((2D+1)\)-st of them in order, so each gap exceeds \(2D\). Their resultant modulo \(p\) is nonzero by the same infinity valuation argument with the reduced endpoint coefficients. Count the short gaps using the \(O_D(h)\) degree bound and long gaps using their lengths, and balance at \(H\asymp P^{1/3}\). The finitely many exceptional primes thus cost \(O_{D,K}(P^{2/3})\), as asserted. No corresponding uniform \(o(P)\) bound on nonstationary square contacts is implied.
