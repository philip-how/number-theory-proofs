# Rational power sums in cofactor representations of shifted factorials

*AI-assisted proof note, using the checked [SharpHigherABC and truncated Vojta inequalities](https://math.mit.edu/~drew/abc/) through the [fixed-field radical and curve argument](factorial-algebraic-factor-spacing.md#1-signed-radical-rigidity-over-a-fixed-field-without-a-denominator-cap).*

Fix \(c\in\mathbb Z\setminus\{0\}\), \(a,b\in\mathbb Q^\times\), and integers \(d,e\ge2\) with \(1/d+1/e<1\). Put \(\ell=\operatorname{lcm}(d,e)\). For all sufficiently large \(n\), no powerful divisor \(B\mid n!+c\) and nonzero rationals \(s,t\) satisfy
\[
                n!+c=B(a s^d+b t^e)
\]
under either of these conditions:
\[
 \frac1d+\frac1e+\frac1\ell<1;
 \qquad\text{or, at equality, the common reduced denominator of }
 Ba s^d,\ Bb t^e\text{ is at most }(n!)^C
\]
for a fixed constant \(C\). In the first case there is no bound on denominators, numerators, or cancellation. The equality cases are precisely \((d,e)=(2,3),(2,4),(3,3)\) up to order; without the indicated denominator condition this argument does not handle them. This applies to actual square multipliers without a size cap, but does not exclude arbitrary cofactors.

## 1. Forcing a fixed plane curve

Write \(x=n!\), \(N=x+c\), \(u=Ba s^d\), \(v=Bb t^e\). Since \(B\) is powerful, \(\log B=o(\log x)\) by ordinary abc applied to \(x+c\).

Because \(u+v=N\) is integral, \(u,v\) have the same reduced positive denominator \(D\). Write \(u=U/D,v=V/D\) with \(\gcd(U,D)=\gcd(V,D)=1\), and set \(H=\log\max(xD,|c|D,|U|,|V|)\). The tuple height of \((x,c,-u,-v)\) is at least \(H-\log|c|\), since its representing integer gcd is coprime to \(D\) and divides \(cD\).

Outside the primes of \(B\) and the fixed supports of \(a,b\), the primes of \(U\) have valuation divisible by \(d\), those of \(V\) by \(e\), and the negative valuations in the common denominator are divisible by \(\ell\). Hence the logarithmic radical of the four-term tuple satisfies
\[
 \mathcal R(x,c,-u,-v)
 \le \frac{\log|U|}{d}+\frac{\log|V|}{e}+\frac{\log D}{\ell}
                  +O(n+\log B).
\]
This counts a denominator prime just once; bounding the support of a rational by only its projective height would not justify the estimate. In the strict case the right-hand side is \((1-\eta)H+o(H)\) for some fixed \(\eta>0\). At equality it still has a fixed gap because \(D\le x^C\) and \(H\ge\log x+\log D\), giving \(\log D\le C H/(1+C)\). Four-term SharpHigherABC then forces a fixed plane curve in \(x,u\).

By the [denominator-free curve reduction](factorial-algebraic-factor-spacing.md#1-signed-radical-rigidity-over-a-fixed-field-without-a-denominator-cap), marking only zeros and poles of the factorial coordinate, all sufficiently large rows on this curve satisfy \(u=Q(x)\), \(v=P(x)=x+c-Q(x)\) for one of finitely many pairs of fixed rational functions. This conclusion does not presuppose a bound on the height of \(u\).

## 2. Multiplicities and a rational Fermat obstruction

Every finite nonzero zero or pole \(\alpha\) of \(Q\) has signed order divisible by \(d\). To see this, use a fixed splitting field of the pair \(P,Q\). Three-term checked abc on \((x,-\alpha,\alpha-x)\) gives good-prime radical weight \((1-o(1))\log x\) for \(x-\alpha\) after subtracting the support of \(x\) and fixed bad primes. The total positive valuation mass of \(x-\alpha\) is \(\log x+O(1)\), by its norm, so the primes with valuation exactly one still carry \((1-o(1))\log x\). Omit ramified primes, primes of coefficient denominators, and primes where distinct zeros or poles collide; these are fixed. Omit also the primes dividing \(B\), whose total weight is \(o(\log x)\). At a remaining valuation-one prime, the rational prime order of \(u=Q(x)\) equals the signed order of \(\alpha\) in \(Q\), and must be divisible by \(d\). The same argument gives the \(e\)-divisibility assertion for \(P\). At \(\alpha=0\) the assertions follow by a good prime in \((n/2,n]\) not dividing \(c\), which cannot divide \(B\mid x+c\). Orders at infinity follow from the sum of orders being zero.

Consequently over \(\mathbb C\) there are nonzero constants \(A,C_1\) and rational functions \(F_1,G_1\) with \(Q=A F_1^d\), \(P=C_1G_1^e\). In the identity \(Q(x)+P(x)=x+c\), substitute \(x=z^\ell-c\) and divide by \(z^\ell\). This gives a rational function \(\psi(z)\) and its complement
\[
 \psi=A\left(\frac{F_1(z^\ell-c)}{z^{\ell/d}}\right)^d,\qquad
 1-\psi=C_1\left(\frac{G_1(z^\ell-c)}{z^{\ell/e}}\right)^e .
\]
Neither function is identically zero, and \(\psi\) is nonconstant: otherwise \(F_1(z^\ell-c)\) would be a nonzero constant times \(z^{\ell/d}\), not invariant under a primitive \(\ell\)-th root of unity. Every zero of \(\psi\) has order divisible by \(d\); every zero of \(1-\psi\) by \(e\); and their common poles have order divisible by \(\ell\). If the degree of \(\psi\) is \(M\), there are at most \(M(1/d+1/e+1/\ell)\) distinct points above \(0,1,\infty\). But Riemann–Hurwitz for the rational map requires at least \(M+2\) such points: otherwise the ramification over these three fibers alone would exceed \(2M-2\). This contradicts \(1/d+1/e+1/\ell\le1\) and completes the proof.

At an equality pair, the argument specifies what would be needed to evade the conclusion. Along any infinite family of solutions the common denominator and both numerators must satisfy
\[
 \frac{\log x}{H}\to0,\qquad
 \frac{\log D}{H},\frac{\log|U|}{H},\frac{\log|V|}{H}\to1.
\]
Moreover the respective normalized radical logs must approach \(1/\ell,1/d,1/e\). Otherwise a subsequence with a fixed positive radical deficit would force a fixed curve and the same rational Fermat contradiction. This is a necessary condition, not an exclusion of the general equality case.

## 3. Rational full terms without exact powers

The same method handles rational \(S_1,S_2\) in \(N=B(S_1+S_2)\), still with a powerful divisor \(B\mid N\), if every nonzero prime valuation of \(S_1,S_2\) has absolute value at least \(d,e\), respectively, outside a fixed prime set. In this version a sufficient strict condition is
\[
                   \frac1d+\frac1e+\frac1{\max(d,e)}<1 .
\]
Indeed the negative common denominator valuations are at least \(\max(d,e)\) outside the bad set, so Section 1 works with that number in place of \(\ell\). On a fixed graph, exact-once prime tests as in Section 2 imply that all finite zeros and poles of \(Q,P\) have multiplicity at least \(d,e\). For the map \(\phi=Q/(x+c)\), a point above \(0,1,\infty\) outside the two points \(x=-c,\infty\) then has multiplicity at least \(d,e,\max(d,e)\), respectively (a pole of \(Q\) there is also a pole of \(P\)). Thus Riemann–Hurwitz gives \(M+2\le M(1/d+1/e+1/\max(d,e))+2\), impossible for a nonconstant map. A constant \(\phi\) would make \(Q,P\) nonzero proportional functions to \(x+c\), with a simple zero at \(-c\), again contradictory.

## 4. Uniform algebraic powers in fields of low discriminant

The power result extends to \(a,b,s,t\in E^\times\), where \(E\) can vary with \(n\) under a fixed degree bound and
\[
       \log |D_E|+h(a)+h(b)\le \kappa n
\]
for some sufficiently small fixed \(\kappa>0\). The divisor \(B\) is still powerful and divides \(n!+c\). Replace the rational denominator condition at equality by the analogous normalized log denominator bound \(\log N\mathfrak D/[E:\mathbb Q]\le C\log(n!)\) for the common denominator ideal \(\mathfrak D\) of \(u=Bas^d,v=Bbt^e\). There is no denominator condition in the strict case.

Here are the changes in detail. Write \(F=\log(n!)\) and \(H=h(x:c:u:v)\). The common negative-valuation mass \(D_0=\log N\mathfrak D/[E:\mathbb Q]\) satisfies \(H\ge F+D_0-O_c(1)\): the archimedean contribution to height includes \(x=n!\), and any negative finite contribution at a place where all coordinates are nonunits is bounded by the fixed coordinate \(c\). The normalized positive-valuation mass of \(u\) is \(D_0+\log|\operatorname{Norm}(u)|/[E:\mathbb Q]\le H+O_c(1)\), and the same holds for \(v\). Outside primes of \(Bab\), positive valuations are divisible by \(d,e\), and negative valuations by \(\ell\). The normalized support is therefore at most
\[
 (1/d+1/e)H+D_0/\ell+O_c(n+\log B+h(a)+h(b)).
\]
The extra relative ramification charge is bounded by the log root discriminant of \(E\), so SharpHigherABC over base \(\mathbb Q\) again forces a fixed exceptional plane curve. In the equality case, use \(D_0/H\le C/(1+C)+o(1)\).

Normalize its components over fixed coefficient fields and mark just the zeros and poles of \(x\). The actual point field is contained in the compositum of \(E\) with one of these fixed fields, away from finitely many excluded fibers. The logarithmic discriminant of that compositum is \(O(\log|D_E|+1)\); its degree is bounded. Truncated Vojta excludes the positive log-canonical cases because the marked count is \(O(n)\), independent of the denominator of \(u\), and the coordinate \(x=n!\) has height \(\log(n!)\). The remaining genus-zero components give \(x=\lambda z^m\) over fixed fields. Take a prime \(q\in(n/2,n]\) unramified in the point field and outside the fixed support of \(\lambda\). The excluded rational primes have total log weight \(O(\kappa n+1)\) by the discriminant bound, so a suitable prime exists after shrinking \(\kappa\) for the finitely many fixed fields. Its valuation forces \(m=1\), hence the point lies on one of the fixed rational-function graphs.

To recover the signed order at a nonzero zero or pole \(\alpha\) of a graph function, pass to the bounded-degree compositum containing \(\alpha\). Use three-term SharpHigherABC over \(\mathbb Q\) and the normalized valuation-mass argument of Section 2, with extra log ramification \(O(n)\). At least \((1-o(1))F\) normalized weight occurs at valuation one for \(x-\alpha\). Omit the places of \(Bab\) and the fixed coefficient bad places; their weight is \(o(F)\). The desired divisibility follows. At zero choose a prime in \((n/2,n]\) also outside the rational primes below the support of \(a,b\), whose total log cost is \(O(\kappa n)\) by bounded degree. It cannot divide \(B\), because it does not divide \(c\). This recovers the divisibility at zero and completes the same rational-function Fermat obstruction as before. The constant \(\kappa\) is taken after the finite exceptional curves have been fixed, using the fixed radical gap to select those curves first.
