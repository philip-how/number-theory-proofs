# Most rows have no factorial prime owner in a moving corridor

*AI-assisted proof note.* Fix a nonzero integer \(c\). Let \(\mathcal P\subset[P,CP]\) be a set of \(M\) primes, \(C\) fixed. For each \(p\in\mathcal P\) make any set \(I_p\subset\{0,\ldots,p-1\}\) of eligible rows of diameter at most \(W\). For \(2\le D<P/2\), uniformly in the sets \(I_p\),
\[
\#\{(n,p):p\in\mathcal P,\ n\in I_p,\quad p\mid n!+c\}
\ll M(1+W/D)+\frac{D^4\log(2D)}{\log P}.
\tag{1}
\]
In particular this bounds actual prime-square incidences, with no restriction on Wilson or other lift data. The implied constant can be taken absolute.

## Proof

Write \(A_h(T)=\prod_{j=1}^h(T+j)-1\). Each \(A_h\) is irreducible over \(\mathbb Q\): otherwise write \(A_h=UV\) with nonconstant monic integral factors, and note that \(U(-j)V(-j)=-1\) for \(1\le j\le h\), so \(U+V\) vanishes at all \(h\) distinct integers. This contradicts \(\deg(U+V)<h\) and monicity, including when the two degrees agree.

For each \(p\), order all its eligible contacts and partition into successive disjoint triples, with at most two leftovers. Each triple that contains a gap \(>D\) consumes more than \(D\) of the total available span \(W\), so there are at most \(W/D\) of them. If a triple is \(n,n+h,n+h+k\) with \(h,k\le D\), invertibility of factorials below \(p\) gives
\[
A_h(n)\equiv A_k(n+h)\equiv0\pmod p .
\]
There is no need to exclude gap 1. The two polynomials \(A_h(T)\) and \(A_k(T+h)\) are monic irreducibles and distinct: different degrees suffice if \(h\ne k\), and for \(h=k\) the translation adds \(kh\ne0\) to the coefficient of \(T^{k-1}\). Their integer resultant \(R_{h,k}\) is nonzero.

For fixed \(p,h,k\), distinct starts \(n\in[0,p-1]\) are distinct common roots over \(\mathbb F_p\). Their number is at most \(v_p(R_{h,k})\). Indeed, the Sylvester linear map \((U,V)\mapsto U A_h+V A_k(T+h)\), with \(\deg U<k,\deg V<h\), has image mod \(p\) in the codimension-\(r\) space vanishing at \(r\) distinct common roots. Its determinant, the resultant up to sign, is divisible by \(p^r\) (lift row operations, or use Smith normal form).

The Sylvester matrix has \(k\) rows of norm at most \(2(h+1)!\) and \(h\) rows of norm at most \(2(2D+1)^k\); more precisely the former bound is \((h+1)!+1\) and the latter is \(\prod_{j=1}^{k}(h+j+1)+1\). Hadamard thus gives \(\log|R_{h,k}|\ll hk\log(2D)\). For each \(h,k\), sum \(v_p(R_{h,k})\le\log|R_{h,k}|/\log P\) over \(p\ge P\). Then sum \(h,k\le D\), giving \(O(D^4\log(2D)/\log P)\). Multiplying triple counts by 3 and including leftovers proves (1).

## Moving-window consequence

Take \(X\le n\le 2X\) and \(p>n\), with \(p\asymp X\) in fixed comparison bounds. Let \(f_X:[X,2X]\to\mathbb R\) be arbitrary subject to \(|f_X(u)-f_X(v)|\ge\rho|u-v|\) for all \(u,v\) and a fixed \(\rho>0\). Use the window \(|p-f_X(n)|\le w\). Any two eligible rows for a given \(p\) then differ by at most \(2w/\rho\). Taking \(W=2w/\rho\) and \(M\ll X/\log X\) in (1) yields the bound
\[
O_\rho\!\left(\frac{X}{\log X}
+\left(\frac{X(1+w)}{\log X}\right)^{4/5}\right)
\]
whenever \(w=O(X)\): choose \(D\) comparable to \((X(1+w)/\log X)^{1/5}\), so \(D<p/2\) for sufficiently large \(X\); the resultant term is \(O(D^4)\). Hence if \(w=o(X^{1/4}\log X)\), the number of rows with even one prime owner in the window is \(o(X)\). This applies to \(f_X(n)=\lambda n\) at any fixed \(\lambda>1\), irrational or rational, or to moving and nonlinear curves with the same uniform separation condition. It does not exclude isolated owners outside the window.

The use of shared-hit conditions is only in the counting proof. Every possible owner in the corridor is counted, including singleton owners; singleton and doubleton leftovers cost \(O(M)\), swamped by \(X\) because the primes here have size comparable to \(X\). Earlier local no-three-contact conditions do not by themselves give this \(X^{1/4}\)-scale vertical-band bound. The argument also applies to any fixed nonzero finite menu of shifts by a finite union, and to an arbitrary single uniform shift \(c=c(X)\) across all rows, since no constants depend on \(c\).

## A larger aperture near a rational direction

Take \(X\le n\le2X\), \(p>n\) with \(p\asymp X\), and eligible rows specified by
\[
|bn-ap-L|\le bW,
\]
where \(a\) is an integer, \(1\le b\le X^{1/2}\) integral, \(L\) can be real with \(|L|\) at most a fixed power of \(X\), and \(1\le W\le X\). The parameters may vary with \(X\). In this setting the unconditional incidence count is
\[
\ll \frac{X}{\log X}+b^{1/3}W\!\left(\frac{X}{\log X}\right)^{2/3},
\tag{2}
\]
where constants may depend on the comparison bounds for \(p\) and the fixed power bounding \(|L|\), but not on \(a,b,W,L,c\). Thus \(W=o((X/b)^{1/3}(\log X)^{2/3})\) gives density-one exclusion of prime owners, including square owners.

For each prime order the hits. There are at most one first hit and \(2W/D\) consecutive gaps longer than \(D\). For a shorter gap \(h\), put \(m=bn-ap\) at its starting row. The gap-one case is impossible (otherwise \(n+1\equiv1\pmod p\), contradicting \(1\le n<p\)). The other gaps give
\[
p\mid U_{m,h}:=\prod_{j=1}^h(m+bj)-b^h=b^h A_h(m/b).
\]
The irreducibility above shows \(U_{m,h}\ne0\) for every integer \(m\) and \(h\ge2\). For fixed \(m,h,p\) the starting row is unique. There are \(O(bW)\) eligible integers \(m\) and the number of prime divisors \(p\asymp X\) of each \(U_{m,h}\) is at most \(\log|U_{m,h}|/\log(\inf p)\), which is \(O(h)\) because all factors are polynomially bounded when \(D\le X\). Therefore short gaps contribute \(O(bWD^2)\), and all other incidences are \(O((X/\log X)(1+W/D))\). Choose \(D\) comparable to \((X/(b\log X))^{1/3}\) to obtain (2).

For every fixed rational slope there is consequently a larger \(X^{1/3}(\log X)^{2/3}\) scale, with little-oh width. The rational line may be translated independently at every scale via \(L\). For slopes written as \(n=\theta p+L/b\), an approximation \(|\theta-a/b|\le\delta\) gains the same conclusion with \(W\) enlarged by \(O(X\delta)\). This is not claimed to improve the unrestricted irrational-direction bound for all \(\theta\).

### Two optional variants

The raw estimate is in the prime scale \(P\), not the row scale. If instead \(X\le n\le2X\), \(p\asymp Y\ge X\) and a lower-Lipschitz graph \(p=f_X(n)\) defines the corridor, replace \(X\) by \(Y\) in the incidence bound above. This is \(o(X)\), for example when \(Y=o(X\log X)\) and \(w=o(X^{5/4}\log Y/Y)\).

If contacts require \(p^e\mid n!+c\) with a common \(e\), the resultant term in (1) improves by a factor \(e\): evaluation at the distinct starts has a Vandermonde minor invertible over \(\mathbb Z/p^e\mathbb Z\), so each of the \(r\) independent evaluation coordinates cuts the Sylvester map by \(p^e\). This refinement does not apply to the short-gap term in (2), where the substitution \(bn=m+ap\) is only modulo \(p\).

### Cover each vertical fiber by multiple intervals

For each prime let eligible rows be covered by \(K_p\) intervals whose diameters sum to \(V_p\), with \(K=\sum_p K_p\), \(V=\sum_p V_p\). Then (1) becomes
\[
O\!\left(K+V/D+\frac{D^4\log(2D)}{\log P}\right).
\]
Assign each hit to any one of its covering intervals and group by threes separately per interval. Long gaps collectively cost \(V/D\) and starts for the short triples remain distinct for fixed \(p,h,k\), because assignment is unique. Thus for \(P\asymp X\), each collection satisfying \(K=o(X)\) and \(V=o(X^{5/4})\) excludes owners from density-one rows (choose \(D\asymp(1+V)^{1/5}\), at least 2). This covers simultaneous moving corridors with nonuniform widths, multiple vertical branches, or completely adaptive choices of the covering intervals. For example, \(o(\log X)\) arbitrary curves with fixed uniform lower-Lipschitz constant may be combined whenever their summed widths are \(o(X^{1/4}\log X)\). This is a bound on incidences in a union, not on the entire region between its extreme slopes.
