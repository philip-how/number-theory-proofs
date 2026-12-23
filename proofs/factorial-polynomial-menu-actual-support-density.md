# Simultaneous exterior power-freeness of polynomial shifted factorials under sparse actual support

*AI-assisted partial result, 23 December 2026. No priority claim. This is a conditional implication from an actual-support bound, not a proof of that bound or of Erdős #1102.*

Let \(C_1,\ldots,C_k\in\mathbb Z[T]\) be a fixed finite collection of nonzero polynomials **of the same degree** \(D\ge0\). Fix \(r\ge2\). Define the joint actual exterior support
\[
 {\cal W}=\{p:\ p\text{ prime},\ \exists n<p,\ n\ge1,\ i\le k,\ 0\ne n!+C_i(n),\ p^r\mid n!+C_i(n)\},
 \quad W(Y)=\#({\cal W}\cap[2,Y]).
\]
Write \(L=\limsup_{Y\to\infty} W(Y)(\log\log Y)^2/\log Y\) and, omitting finitely many small primes, set
\[
 L^{\rm av}=\liminf_{Y\to\infty}\frac{\sum_{p\in{\cal W},p\le Y,\log\log p>1}(\log\log p)/\log p}{\log\log\log Y}.
\]
The upper natural density of rows having an exterior depth-\(r\) contact for **at least one** of the polynomials is at most \(\min(1,((2-\log3)/r)L)\). Under the weaker weighted hypothesis the upper natural density of rows avoiding all exterior contacts is at least \(\max(0,1-((2-\log3)/r)L^{\rm av})\). The constant is independent of \(k,D\); error terms may depend on the fixed collection. This extends the private-prime gap argument of [the fixed-shift support theorem](factorial-actual-square-owner-support-density.md), without claiming individual prime support sparsity.

## Joint short-gap bound

In a row dyad \(X\le n<2X\), for large \(X\), every label value is nonzero and all ratios \(|C_i(n)/C_j(m)|\) for rows \(n,m\) in the dyad lie between two fixed positive constants. At each actual contact \(p>n\) the label is a \(p\)-unit since \(n!\) is. For a fixed \(p\) order all contacting rows, choosing one actual label per row arbitrarily. For a gap of length \(h\) from \(n\) to \(n+h\), write \(A=C_i(n)\), \(B=C_j(n+h)\), \(R=\prod_{t=1}^h(n+t)\). Cancellation gives \(AR-B\equiv0\pmod{p^r}\). It cannot be zero for large \(X\), because \(R\ge X\) whereas \(|B/A|\) is bounded. For any fixed length \(h\) and two labels, the transfer polynomial
\[
 C_i(T)\prod_{t=1}^h(T+t)-C_j(T+h)
\]
has degree \(D+h\) and fixed nonzero leading coefficient from \(C_i\). It remains nonzero modulo every sufficiently large \(p\). The physical starts are distinct modulo \(p\), so at most \(D+h\) starts occur for that ordered label pair and length. Thus gaps \(h\le H\) number \(O_k(H^2+DH)\), and larger gaps number \(O(X/H)\). Taking \(H\asymp X^{1/3}\) gives \(O_{\mathcal C}(X^{2/3})\) actual union contacts at every \(p\).

## Private prime separation across labels

By Zaccagnini's unconditional [prime number theorem in almost all short intervals](https://matwbn.icm.edu.pl/ksiazki/aa/aa84/aa8432.pdf), for all but \(o(X)\) integers \(n\) in the dyad the backward interval \((n-\lfloor X^{1/4}\rfloor,n]\) contains \((1+o(1))X^{1/4}/\log n\) primes. Retain only rows with at least \(8D+8\) such primes, discarding one common \(o(X)\) exceptional set, not one set per owner.

Fix a large actual prime with \(u=\log p\ge X^{1/3}\), list its retained union contacts \(n_0<\dots<n_m<p\), and put \(h_j=n_j-n_{j-1}\), \(R_j=n_j!/n_{j-1}!\), \(A_j=C_{i(n_{j-1})}(n_{j-1})\), \(B_j=C_{i(n_j)}(n_j)\). Each \(A_jR_j-B_j\ne0\) is divisible by \(p^r\). Choose a fixed constant \(C>0\), depending only on the collection, so for all large \(X\)
\[
 \log|A_jR_j-B_j|\le h_j\log(2X)+C\log X,\qquad
 \log[2\max_{i,j}(|A_iB_j|)]\le C\log X.
\]
Consequently \(h_j\ge a=(ru-C\log X)/\log(2X)\) and \(a\asymp ru/\log X\gg X^{1/4}\). Every gap therefore contains at least \(8D+8\) primes \(q>X\) from its good right endpoint's short interval. Since \(2q>2X\), each such prime divides exactly its own block product among all disjoint gap products.

For \(i\ne j\), the integer
\[
 \Delta_{ij}=A_i B_j R_i-A_j B_i R_j
\]
is divisible by \(p^r\), since \(A_iR_i/B_i\equiv A_jR_j/B_j\equiv1\pmod{p^r}\). It is nonzero: each of the four nonzero label integers has at most \(D+1\) prime divisors exceeding \(X\) for large \(X\), since its absolute value is \(O(X^D)\). Select a private prime of block \(i\) outside the union of these at most \(4(D+1)\) primes. It divides the first term and not the second. The integer \(\min(h_i,h_j)!\) divides both terms and is coprime to \(p\). Hence
\[
 ru-C\log X \le\max(h_i,h_j)\log(2X)-\log(\min(h_i,h_j)!).
\]
Normalize \(x_j=h_j/a\), \(S=X/a\) and \(\tau=(\log a-1)/\log(2X)\). Every gap has \(x_j\ge1\), their sum is at most \(S\), and every distinct pair has
\[
 \max(x_i,x_j)\ge 1+\tau\min(x_i,x_j).
\]
Uniformly for actual high primes \(0<\tau<1\) for large \(X\): the owner satisfies \(ru\le\log((\lfloor2X\rfloor)!+O(X^D))\), and \(a\le2X+o(1)\). Cap \(\tau'=\min(\tau,1-\eta)\) for fixed \(0<\eta<1/3\). Sorting the gaps and iterating \(x_{(j+1)}\ge1+\tau' x_{(j)}\) yields \(x_{(j)}\ge(1-\tau'^j)/(1-\tau')\). Summing this geometric progression shows
\[
 J_p^{\rm good}\le1+(1-\tau')S+1/(1-\tau')\le1+\eta^{-1}+\frac{X\log(2X)}{ru-C\log X}\max(1-\tau,\eta).
\]
The extra \(C\log X\) in the denominator is negligible uniformly, since \(u\ge X^{1/3}\), and \(\tau=\log u/\log X+o(1)\) uniformly. Thus the same capped monotone Lipschitz weight \(\max(1-b,\eta)/r\) as in the fixed-shift proof applies to the per-prime contribution, with uniform \(o(1)\) error.

## Joint support summation

If \(L<\infty\), the common \(o(X)\) deletion is lost only once. For \(u\le X^{1/3}\), the joint short-gap bound gives \(O_{\mathcal C}(X^{2/3}W(e^{X^{1/3}}))=o(X)\). Sum the high-prime additive constants over \(W(e^U)=o(X)\), where \(U=r^{-1}\log((\lfloor2X\rfloor)!+O(X^D))\), and apply the exact Stieltjes argument [in Sections 5 and 10 of the fixed-shift support theorem](factorial-actual-square-owner-support-density.md) to the capped kernel. It yields dyadic upper bad fraction at most
\[
 \frac{L+\varepsilon}{r}\int_{1/3}^1\max(1-b,\eta)b^{-2}\,db+o(1).
\]
The integral equals \(2-\log3-\eta-\log(1-\eta)\). Send \(\varepsilon,\eta\downarrow0\) and sum dyads to obtain the asserted upper natural density. The weighted-liminf version uses the same argument of Section 8 there: the common deleted proportion is uniformly \(o(1)\) on the log-log averaging interval, the low/contact additive errors are identical, and the Lipschitz capped kernel absorbs the uniform asymptotic change in the denominator and in \(\tau\). The exact row-prefix/dyad identity then gives the asserted upper density of good rows.

## Internal prime consequences

If \(C_i\) are constant nonzero \(r\)-power-free integers, internal primes cannot obstruct sufficiently large rows, so all the conclusions apply to simultaneous full \(r\)-power-freeness, not merely exterior clearance. For example, if \(L<r/(2-\log3)\), there are infinitely many rows on which **every** one of the fixed shifts is \(r\)-power-free; this is not a sparsity proof.

More generally let \(\delta\) be the lower natural density of rows where every \(C_i(n)\) itself is \(r\)-power-free. Up to a common density-zero exceptional set, whenever all labels are \(r\)-power-free, no internal prime can obstruct any translate. Indeed \(p\le n/r\) implies \(p^r\mid n!\), so the assertion is immediate. For \(n/r<p\le n\), an internal obstruction would imply \(p\mid C_i(n)\). On \(X\le n<2X\) such primes are in \((X/r,2X]\), and for each sufficiently large prime, a nonzero polynomial of fixed degree \(D\) contributes at most \(O_r(D)\) actual rows in that dyad. The prime number theorem bounds the joint exception count by \(O_{r,\mathcal C}(X/\log X)=o(X)\). Therefore when \(L<\infty\) the lower natural density of simultaneous whole \(r\)-power-free values \(n!+C_i(n)\) is at least
\[
 \max(0,\delta-((2-\log3)/r)L).
\]
The analogous statement with \(L^{\rm av}\) bounds the **upper** natural density from below, by taking the subsequence of prefixes where exterior bad density obeys the weighted bound and applying the definition of \(\delta\).

For fixed linear labels \(a_i n+b_i\), \(a_i\ne0\), with no local obstruction, the joint \(r\)-power-free density \(\delta\) is explicitly the convergent Euler product \(\prod_p(1-\nu_p/p^r)\), where \(\nu_p\) counts residues modulo \(p^r\) on which at least one linear label vanishes. The local obstruction means \(\nu_p=p^r\) for some \(p\). To verify the formula, use CRT for a fixed finite prime cutoff. For large \(p\), the leading coefficients are units, so \(\nu_p\le k\). For \(n\le X\), a nonzero label has absolute value \(O(X)\); thus no \(p^r>O(X)\) can divide it. The union over primes above the fixed cutoff \(P\) therefore costs at most \(O_{\mathcal C}(X\sum_{p>P}p^{-r}+X^{1/r})\) rows, plus finitely many zero labels. Let \(X\to\infty\) then \(P\to\infty\). The product is positive when no local factor vanishes. This offers a concrete simultaneous implication for varying polynomial shifts, but no bound for the required *actual exterior* support.

No fixed-shift infinitude is claimed unconditionally from this implication, and no conclusion on nonuniform arbitrary polynomial height/degree menus is drawn.
