# Actual factorial square divisors at prime neighbors of small squarefree kernel

*AI-assisted proof note. These bounds exclude a sparse, explicitly defined family of actual prime-square witnesses, without assuming a phase or a companion witness.*

Fix \(c\in\mathbb Z\setminus\{0\}\), physical rows \(X\le n<2X\), and \(p>n\). All divisibility below is at actual \(n!+c\); there is no phase condition, and no assumption of a second owner. Write \(\operatorname{sf}(m)\) for the positive squarefree core of \(|m|\) for nonzero m.

For any designated prime menu with \(M\) primes (regardless of location), the number of ordinary owner incidences is \(O_c(M X^{2/3})\), hence the same for square owners. Indeed, among R consecutive visits for one prime, at least \((R-1)/2\) of the gaps are \(h\ll X/R\). Every start at gap h gives the monic polynomial congruence \((n+1)\cdots(n+h)-1\equiv0\bmod p\), with at most h starts since all physical starts are distinct mod p. Sum over h to get \(R^3\ll X^2\). Primes dividing fixed c can be discarded for large X since p>n. This is the classical [Luca–Shparlinski close-gap argument](https://doi.org/10.1112/S0024609305004923), Lemma 4. If \(p^2\) owners only are considered and the prime menu belongs to \(p\asymp Y\ge X\), the same nonzero product imposes gaps \(\gg \log Y/\log X\), yielding the combined bound
\[
 O_c\!\left(M\min\{X^{2/3},1+X\log X/\log Y\}\right).
\]
An \(o(X)\) incidence count proves density-zero such rows. If restricting to prime physical rows and asking relative density zero, use \(o(X/\log X)\) instead.

## Quadratic or quadratic-composite neighboring norms, fixed dyadic prime band

Take \(F(T)=A G(T)^2+B G(T)+C\) for a fixed nonconstant integer polynomial G, nonzero integer A, and fixed integers B,C with \(\Delta=B^2-4AC\ne0\). For any positive \(a\), the count of all integers \(p\in[Y,2Y]\) with \(\operatorname{sf}(F(p))=a\) is \(O_F(1)\), uniformly in a and Y, with finitely small Y absorbed. Indeed the sign of F(p) is the sign of A for large Y, and \(F(p)=\operatorname{sgn}(A)\,a y^2\) yields
\[
 (2A G(p)+B)^2-4|A|a y^2=\Delta.
\]
If \(4|A|a\) is a square, factor the left side over the integers; the nonzero fixed right side gives a fixed bound. Otherwise put \(D=4|A|a\), \(u=|2A G(p)+B|\), and use the algebraic integer \(\xi=u+y\sqrt D\) of norm \(\Delta\) in \(\mathbb Q(\sqrt D)\). There are at most \(\tau(|\Delta|)\) ideals of norm \(|\Delta|\) (factor each rational prime, with at most e+1 choices at exponent e). Generators of one integral principal ideal differ by a unit, and ratios here are positive norm-one units. The smallest nonidentity such unit greater than one is at least \((3+\sqrt5)/2\) by its integer trace. All these positive \(\xi\) lie in a real interval \([c_F Y^{\deg G},C_F Y^{\deg G}]\), because \(u\asymp_FY^{\deg G}\) and \(y\sqrt D=\sqrt{u^2-\Delta}\). The ratio of endpoints is bounded independent of a,Y. Thus there are \(O_F(1)\) admissible generators, and p is recovered up to a fixed degree bound (or by eventual monotonicity).

Consequently for any fixed c, among the entire physical row range \([X,2X)\) there are \(o(X)\) rows with an actual square owner \(p\asymp Y\ge X\) satisfying \(\operatorname{sf}(F(p))\le A_X=o(X^{1/3})\). No location around an anchor \(p/n\) is needed. For relative density-zero in prime physical rows, \(A_X=o(X^{1/3}/\log X)\) suffices. Examples: \(F=(T-u)(T-v)\) for fixed distinct u,v, permitting genuinely double-large square divisors in translated prime neighbors, and \(F=T^{2j}\pm1\) for fixed j, permitting small kernel in a higher polynomial neighbor.

If \(\Delta\) is nonsquare, every odd prime \(r\mid a\) outside the fixed factors of \(\Delta\) must split in \(\mathbb Q(\sqrt\Delta)\), since \(u^2\equiv\Delta\bmod r\). The ordinary upper-bound sieve for integers avoiding the inert primes gives \(O_F(A/\sqrt{\log(2+A)})\) possible a≤A: the inert-prime Mertens weight is one-half of the total, by fixed-progressions PNT. Thus in this case the sufficient thresholds for all / prime physical rows gain \(\sqrt{\log(2+A_X)}\). Finitely fixed primes do not change that asymptotic.

There is a moving-error variant \(F(p)=\operatorname{sgn}(A)\,a y^2+b\), with \(a\le A_X,\ |b|\le B_X\) and \(B_X=O(Y^{\deg G})\), **excluding** the degenerate b with \(\Delta+4A b=0\). Completing the square changes the norm to the nonzero \(\Delta+4A b\), giving \(O_F(\tau(|\Delta+4A b|))\) per (a,b) in the same dyad. Summing the divisor function over this fixed linear progression in b gives \(M\ll_F A_X(1+B_X)\log(2+B_X)\). Indeed count divisors at most the square root using the congruence \(4Ab\equiv-\Delta\bmod d\), with its bounded gcd multiplier, and sum the harmonic series; larger divisors are paired. This gives full-row density-zero when that product is \(o(X^{1/3})\). The degeneracy exclusion is necessary: a translated exact polynomial square can have all prime inputs eligible. For several pairwise coprime fixed such polynomials, the product of the individual cores is at most a fixed factor times the core of their product (shared primes divide their fixed pairwise resultants). Thus a small product core \(A_X^r\) forces at least one individual core \(O(A_X)\), and a finite union suffices.

## Cubic or cubic-composite neighboring norms, global prime range

Let \(F_0(T)=aT^3+bT^2+dT+f\) be a fixed separable integral cubic with a≠0, and \(G\) a fixed nonconstant integral polynomial. Write \(F(p)=F_0(G(p))\). By reversing the inner sign and changing the outer sign if necessary we may assume \(G(p)>0\) and a>0 eventually; the absolute squarefree core is unchanged. Put
\[
 x=3aG(p)+b,\quad P=9ad-3b^2,\quad Q=27a^2f-9abd+2b^3.
\]
Then \(x^3+Px+Q=27 a^2F(p)\). For \(F(p)=k e^2>0\) with k squarefree, set \(D=\operatorname{sf}(3k)\), \(3k=D h^2\), where h is 1 or 3. The integer pair
\[
 X_D=D x,\qquad Y_D=D^2 h(3a e)
\]
is an integral point with nonzero y-coordinate of
\[
 E_D:\quad Y^2=X^3+D^2P X+D^3Q.
\]
In particular it is not one of the affine rational 2-torsion points. The map \(k\mapsto D\) toggles the 3 factor and is injective, with \(D\le3k\); for fixed k each resulting x has at most \(\deg G\) preimages p. Separability ensures \(4P^3+27Q^2\ne0\).

By [Browning–Chan, arXiv:2401.04375](https://arxiv.org/pdf/2401.04375), Theorems 2.5 (Smith's rank exponential moment) and 2.6 (Hindry–Silverman) with the uniformly bounded twist Szpiro ratio in their proof of Theorem 2.4, every fixed power of the number of integral points has bounded average over squarefree twists of this fixed curve. In particular \(\sum_{0<D\le 3A}|E_D(\mathbb Z)|\ll_F A\), unconditionally, including partial rational 2-torsion. (See also Choi's bounded average in [arXiv:2509.03274](https://arxiv.org/pdf/2509.03274).) Hence the total prime menu with \(\operatorname{sf}(F(p))\le A_X\) is \(O_F(A_X)\) **over all p**, not merely within a dyadic band. It follows that for \(A_X=o(X^{1/3})\), all but \(o(X)\) physical rows \([X,2X)\) have no square owner p>n of this type anywhere in the entire possible prime range.

Their Theorems 2.1, 2.2 and 2.4 sharpen the global menu to \(O_{F,\epsilon}(A_X(\log A_X)^{-\kappa+\epsilon})\) with \(\kappa=1/3\) for an irreducible cubic and \(\kappa=1/8\) for a fully split separable cubic. Theorem 2.3 plus the same moment argument gives \(\kappa=1/8\) unconditionally in its listed partial-torsion cases \(Q_0<0\) or \(Q_0\) a rational square, where \(Q_0=R(r)\) for \(x^3+Px+Q=(x-r)R(x)\). None of these statements invoke a conjectural rank distribution.

In the remaining partial-torsion case \(Q_0>0\) nonsquare, the alternative unconditional statement in Theorem 2.3 counts twists having an integral point with \(X_D Q_0\) nonsquare. Its log saving extends by Hölder to the number of points on this qualifying subset, by the unconditional bounded higher moments just cited. If instead our \(X_D Q_0\) is square, square classes give that \(Q_0x(x^3+Px+Q)\) is square. When \(Q\ne0\) this is a fixed squarefree quartic equation, with finitely many integral x by Siegel; when \(Q=0\) the rational root is zero and \(Q_0=P>0\) is nonsquare, and cancellation of x² yields the fixed Pell equation \(z^2-Px^2=P^2\). This gives \(O_F(1)\) p per dyadic band by the same unit argument. Thus the \(\kappa=1/8\) saving holds unconditionally in each such band, with an additional \(O_F(1)\). For the full unbounded range one can always use the unconditional \(O_F(A_X)\) estimate above.

These theorems bound actual isolated owners under a **small-core restriction on an explicit polynomial in p**, not on the cofactor of \(n!+c\), and not on a Wilson phase. This is a sparse prime family. No assertion is made for unrestricted intermediate primes or that any fixed shifted factorial has infinitely many entirely squarefree terms.