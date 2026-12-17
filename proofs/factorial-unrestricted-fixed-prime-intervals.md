# Unrestricted fixed high-prime intervals for factorial prime-power owners

*AI-assisted proof note.* Fix \(e\ge1\) and a nonzero integer \(c\). Take \(X\le n\le2X\), \(P=\exp L\), with \(L\ge X^\sigma\) for any fixed \(\sigma>0\), and consider **all primes** \(p\in[P,P+U]\), with no prime shape, phase, or dependence of \(p\) on \(n\). If \(U=o(L)\), then only \(o(X)\) rows have any such prime with \(p^e\mid n!+c\). This remains true simultaneously for all nonzero squarefree shifts \(|c|\le\exp(\theta L)\), with fixed \(0\le\theta<e\).

Thus at \(P=\exp(\tau X\log X)\) with fixed \(0<\tau<2/e\), the theorem clears an entire prime interval of width \(o(X\log X)\) over density-one rows. These windows are much shorter than \(P\), but there is no translated graph or congruence shape restriction.

## Proof and explicit aperture

If a witness occurs, \(P^e\le (2X)!+|c|\); in the simultaneous version \(|c|\le\exp(\theta L)=o(P^e)\). Thus in either case \(L=O(X\log X)\), else there is nothing to prove. Let \(M\) be the number of candidate primes in the entire interval. When \(U=o(L)\) and \(U\ge X^{\sigma/2}\), interval Brun–Titchmarsh gives \(M\ll U/\log X=o(L/\log X)\). When \(U<X^{\sigma/2}\), the trivial \(M\le U+1\) also gives \(M=o(L/\log X)\).

For fixed \(c\), two physical rows \(n<m\) with the same \(p^e\) have
\[
p^e\mid m!/n!-1.
\]
Here \(p>2X\) for large \(X\), so factorial units may be divided; the numerator is nonzero. Its size is less than \((2X)^{m-n}\). Every successive pair therefore occupies gap \(>eL/\log(2X)\), giving at most \(1+X\log(2X)/(eL)\) owner rows per prime. Multiplying by \(M\) gives \(o(X)\).

For the varying squarefree shifts, when \(p^e\mid n!+c,m!+d\) we have \(p^e\mid c(m!/n!)-d\). If \(m-n\ge4\), the numerator is nonzero because the product contains a multiple of 4 whereas \(d\) is squarefree (meaning its absolute value is squarefree). Its modulus is at most \(2\exp(\theta L)(2X)^{m-n}\). Partition the ordered owner rows of a prime into four index classes; in each class every successive pair occupies gap at least \(((e-\theta)L-\log 2)/\log(2X)\). Thus the candidate-prime multiplier is at most \(4(1+X\log(2X)/((e-\theta)L-\log 2))\), yielding the same density-one conclusion. Odd shifts (even if not squarefree) require only two index classes; shifts free of every fixed \(r\)-th prime power require at most \(2^r\).

More quantitatively, let \(U=C L\), \(\kappa=\lim \log L/\log X>0\), and \(\tau=\lim L/(X\log X)\) (finite whenever nontrivial). Interval Brun–Titchmarsh then gives \(M\le(2C/\kappa+o(1))L/\log X\). The limsup owner fraction for a fixed shift is at most
\[
\min\!\left(1,\frac{2C}{\kappa}(\tau+1/e)\right).
\]
For the simultaneous squarefree menu replace \(\tau+1/e\) by \(4(\tau+1/(e-\theta))\). Thus an explicit sufficiently small positive \(C\) already gives positive-density clearance at the full \(L\)-width scale.

## Sharpening at the very top

Use the factorial-height coordinate \(F(n)=\log(n!)\). A first actual owner has \(F(n)\ge eL-o(1)\), and each subsequent same-prime owner at a fixed shift requires height difference at least \(eL\) itself, since \(m!/n!-1\ge p^e\). For \(\tau>0\), this gives the following integer cap for large \(X\) whenever \(\tau\le 2/e\):
\[
\#\{\text{owner rows per prime}\}\le
1+\left\lfloor\frac{2-\max(1,e\tau)}{e\tau}\right\rfloor.
\]
For \(\tau>2/e\), no owners exist. Indeed \(F(X)/(X\log X)\to1\), \(F(2X)/(X\log X)\to2\), and the bounded integer count has limsup at most the floor of the limiting gap ratio plus one. Therefore at \(U=C L\), \(\tau>0\), the coefficient \(\tau+1/e\) can be replaced by \(\tau\) times this integer cap. In particular for \(1/e<\tau\le2/e\) there can be at most one owner per prime. At these same heights there is also at most one such prime per fixed-shift row, since the product of two \(p^e\)'s has logarithm exceeding \((2+o(1))X\log X\). Thus the top-height owner incidence graph is a matching. Nothing here claims absence across arbitrary **full** high prime scale ranges, or forces any reverse infinite supply.

## Full scale combination and pointwise interpolation

Without assuming \(L\ge X^\sigma\), fix a prime \(p\) and a shift \(c\). Late physical matches other than fixed primes with \(p^e\mid c\) all have \(p>n\). (For squarefree \(c\) and \(e\ge2\) there are no such fixed exceptions.) List its contacts and group by successive gap. A gap \(h\) forces a root of the monic degree-\(h\) polynomial \(\prod_{j=1}^h(T+j)-1\bmod p\). The starts are distinct modulo \(p\), so at most \(h\) occurrences of that gap are possible. Counting short gaps \(h\le D\) by \(\sum_{h\le D}h\) and long gaps by the total available span \(X\) gives the per-prime bound \(O(X^{2/3})\) with \(D\asymp X^{1/3}\). Together with the height-gap bound this gives
\[
O\!\left(\min\left\{X^{2/3},\,1+\frac{X\log X}{e L}\right\}\right)
\]
per candidate prime in an interval with lower endpoint \(P=e^L\). The elementary prime menu count \(M\ll 1+U/\log(2+U)\) therefore proves density-one exclusion for a fixed nonzero shift in every interval satisfying
\[
U=o\!\left(\max\{X^{1/3}\log X,\, eL\}\right).
\]
If the second scale is larger, \(M=o(eL/\log X)\); if the first is larger, \(M=o(X^{1/3})\). One may always first drop the trivial no-owner case \(eL>(2+o(1))X\log X\). This spans polynomial to exponential prime sizes uniformly (and also works for changing \(e\) with the same physical-size cap).

At the critical interval width \(U=CX^{1/3}\log X\), the [even-gap multiplicity bound](factorial-divided-difference-multiplicity.md) gives actual square-owner clearance on a positive proportion of rows already for \(C<4/(9\cdot4^{2/3})\), after removing the fixed primes whose square divides \(c\). That note also gives a better explicit constant when the candidate primes have stretched-exponential height.
