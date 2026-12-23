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

## 5. Mixed polynomial degrees, with the exact transfer-chain factor

The same theorem extends to arbitrary fixed finite nonzero polynomial menus. The only additional loss is a finite and explicitly computable exact-transfer multiplicity. For ordered labels \(i,j\) put an edge \(i\to j\) if for an integer \(h\ge1\) the polynomial identity
\[
 C_j(T+h)=C_i(T)\prod_{t=1}^h(T+t)
 \tag{5}
\]
holds in \(\mathbb Z[T]\). Necessarily \(h=\deg C_j-\deg C_i>0\), so there is at most one possible \(h\) per ordered pair. The directed graph is acyclic, and let \(B\) be the maximum number of vertices on any directed path (including the one-vertex paths). It is calculable by exact polynomial multiplication and comparison. Thus \(1\le B\le\#\{\deg C_i\}\), and \(B=1\) whenever there are no positive-length exact transfers, even if degrees differ.

All preceding support-density conclusions for the joint exterior support then hold with \((2-\log3)/r\) replaced by \(B(2-\log3)/r\). In particular the lower-density result for whole polynomial translates is \(\max(0,\delta-B(2-\log3)L/r)\), with the analogous upper-density result under the joint weighted-liminf hypothesis. There is no change to the upper bound on exceptional internal rows. This is still conditional on actual-support sparsity.

To prove this, choose one actual label at each row for a fixed prime in a dyad as before. Write \(D_{\max},D_{\min}\) for the extreme menu degrees. For all sufficiently large dyads an equality
\[
 \frac{n!}{C_i(n)}=\frac{m!}{C_j(m)},\qquad X\le n<m<2X,
 \tag{6}
\]
forces \(h=m-n\le D_{\max}-D_{\min}\): indeed \(|C_j(m)/C_i(n)|\ll_{\mathcal C}X^{D_{\max}-D_{\min}}\), whereas \(m!/n!\ge X^h\). There are now only finitely many possible ordered label pairs and positive \(h\). A nonzero transfer polynomial for any such triple has only finitely many integer zeros, so once \(X\) exceeds their common bound, (6) forces the exact identity (5). In each equality class of the rational values \(n!/C_{i(n)}(n)\), order the rows increasingly. Each consecutive pair gives an edge of the transfer graph; hence their number is at most \(B\). This statement does not concern equality of residues modulo \(p^r\); it concerns exact equality of nonzero rational numbers, with signs included.

Select a single representative of each exact equality class. Distinct representative values now guarantee \(AR-B'\ne0\) for all their transfer gaps (here \(B'\) is the endpoint label value, not the graph path length). In the low-prime argument, the transfer polynomial cannot be identically zero for a pair of distinct representatives. For \(h>D_{\max}-D_{\min}\) its leading coefficient is that of \(C_i\); for smaller \(h\) the possible nonzero polynomials form a fixed finite list. Thus in both cases the polynomial remains nonzero modulo every sufficiently large \(p\), and its degree is at most \(h+D_{\max}\). The degree-root bound gives \(O_{\mathcal C}(X^{2/3})\) representatives, hence at most \(B\) times this many contacting rows.

For the high-prime argument first delete the common exceptional physical rows, and then choose the exact equality representatives from the remaining good rows at each prime. All surviving endpoints are still good. The high gap lower bound follows from nonzero transfers, using the fixed upper bound \(O(X^{D_{\max}})\) for every label integer; the same bound replaces \(D\) in the private-prime choice with \(D_{\max}\). The cross-multiplied two-gap expression is nonzero for exactly the same private-prime reason, without any reliance on equality of degrees. The sorted-gap and capped-kernel bounds therefore count all representatives, while their multiplicities cost at most the single factor \(B\). The low-support and high-support summations, including the weighted-liminf version, work with that factor and the common \(o(X)\) deletion still counted only once. Finally the proof in the preceding section about internal primes uses only the fixed degree upper bound, not same-degree hypotheses, and is unchanged.

For example, menu labels that are polynomials in \(n\) of distinct degrees but are not related by the finitely many identities (5) incur no multiplicity loss. In contrast a menu containing \(C(T)\) and \(T\,C(T-1)\) has an edge of length one; a true factorial ratio contact automatically transfers across that pair (provided the rows remain physical and the labels are units). The graph explicitly accounts for this obstruction rather than silently assuming all label contacts are distinct.

## 6. The extreme-height coefficient also transfers to polynomial menus

For completeness the [prefix triangular-independence criterion in Section 13 of the fixed-shift note](factorial-actual-square-owner-support-density.md) extends to this same polynomial menu, including its mixed-degree exact transfer graph. Let \(\mathcal B\) be any fixed prime family (one can take the actual joint support), write \(M_{\mathcal B}(u)=\#\{p\in\mathcal B:\log p\le u\}\), and set
\[
 L_1=\limsup_{u\to\infty}M_{\mathcal B}(u)\frac{\log u}{u},\qquad
 L_1^{\rm av}=\liminf_{Y\to\infty}
 \frac{\sum_{p\in\mathcal B,\ p\le Y,\ \log\log p>1}1/\log p}{\log\log\log Y}.
\]
For any fixed \(K\ge0\), put \(C_E=\sum_{j\ge1}(2^j-1)^{-1}\). The upper natural density of rows with at least one actual exterior depth-\(r\) owner from \(\mathcal B\) satisfying \(\log p\ge n\exp(-K\sqrt{\log n})\), for any menu label, is at most
\[
 \min(1,B(C_E+K^2/2)L_1/r).
\]
The upper natural density of rows avoiding all these high-band owners is at least \(\max(0,1-B(C_E+K^2/2)L_1^{\rm av}/r)\). Here \(B\) is the exact-transfer path length of Section 5, in particular \(B=1\) when there are no exact transfer edges. No bound on unrestricted prime support is asserted.

Only the initial block and triangular witness choice require a modified proof. In a prefix through \(X\), write \(v=\log X\), delete \(n<X/v\), and retain only good rows whose preceding interval of length \(\lfloor n^{1/4}\rfloor\) contains at least \(c_0 n^{1/4}/\log n\) primes, for a fixed small absolute \(c_0>0\). By the same almost-all short-interval theorem applied on dyads, a common \(o(X)\) set is deleted. A high owner then satisfies \(u=\log p\ge X e^{-K\sqrt v}/v\). For that prime choose one label per contacting good row, and one representative per exact rational value \(n!/C_i(n)\) as before. The equality-class bound \(B\) still holds in this entire truncated prefix: if two normalized rationals agree for rows \(X/v\le n<m\le X\), their label ratio is \(O(X^{D_{\max}-D_{\min}}v^{D_{\min}})\), and their factorial ratio is at least \((X/v)^h\). Hence \(h\le D_{\max}-D_{\min}\) eventually and the same finite transfer-polynomial argument applies.

List the \(J\) retained representatives in increasing order \(n_0<\cdots<n_{J-1}\), with labels \(A_j=C_{i(n_j)}(n_j)\). Take \(P_0=n_0!\), \(Q_0=-P_0/A_0\), and for \(j\ge1\) take \(P_j=n_j!/n_{j-1}!\), \(Q_j=A_{j-1}P_j/A_j\). Put \(h_0=n_0,\ h_j=n_j-n_{j-1}\). All \(Q_j\) are congruent to 1 modulo \(p^r\) as rational numbers with unit denominators, and each is different from 1. The nonzero cross-multiplied transfer for a single gap and the initial factorial congruence thus give \(h_j\ge(ru-O_{\mathcal C}(v))/v\). Since \(\sum_j h_j\le X\), we obtain \(J=O_{K,r,\mathcal C}(v^2 e^{K\sqrt v})=X^{o(1)}\).

Every later gap has length far above \(X^{1/4}\) for sufficiently large \(X\), so it contains \(\gg X^{1/4-o(1)}\) primes supplied by its good right endpoint. These primes exceed \(X/(2v)\), hence each polynomial label integer, of magnitude at most \(O_{\mathcal C}(X^{D_{\max}})\), has only \(O_{\mathcal C}(1)\) distinct prime divisors among them. From each gap choose a prime \(q_j>n_{j-1}\) that avoids **all** \(J\) label integers. There are enough because \(J=X^{o(1)}\). In any comparison of products of distinct subsets of the rational \(Q_j\), cancel common indices and take the largest remaining index. If it is \(j\ge1\), its witness divides \(P_j\), divides no earlier factorial product, and divides no label integer. Thus its rational valuation distinguishes the two products. If only index zero remains they are distinct because \(Q_0\ne1\).

The integer difference after clearing denominators of two disjoint subset products, of total factorial lengths \(H_A,H_B\), is a nonzero multiple of \(p^r\), has absolute size at most \(X^{\max(H_A,H_B)}\exp(O_{\mathcal C}(Jv))\), and is divisible by \(\gcd(P_A,P_B)\), which is coprime to \(p\). Here \(P_A,P_B\) are the products of their respective factorial blocks. Choose
\[
 a=\frac{ru-X^{1/8}v}{v},\qquad S=X/a,\qquad
 t_*=1-\frac{\log a-C_0}{v},
\]
with the fixed \(C_0\) from the factorial-mass bound (E5) in the fixed-shift note. The \(X^{1/8}v\) margin exceeds all denominator/numerator-label overhead \(O_{\mathcal C}(Jv)\) for sufficiently large \(X\), uniformly in the prime range, and its ratio to \(ru\) is \(X^{-7/8+o(1)}\). In particular all \(h_j\ge a\), \(0<t_*<1\), and the identical elementary prime-power floor estimate gives
\[
 \log\gcd(P_A,P_B)\ge\min(H_A,H_B)(\log a-C_0).
\]
It yields the normalized subset-sum separation (H3) for the representative blocks, including the initial one. The sorted and exponential packing bounds (H4)–(H5) therefore count \(J\). Their analysis of upper and lower height layers carries over verbatim: \(S=(1+o(1))Xv/(ru)\) uniformly and the bounded factorial height satisfies \(r\log p\le\log(\lfloor X\rfloor!+O_{\mathcal C}(X^{D_{\max}}))<Xv\) for large \(X\). Thus the upper-range layer integral is \(C_E/r\), the lower-range integral \(K^2/(2r)\), and the square-root error negligible after the fixed high-range partition parameter tends to infinity, in both the pointwise and weighted-liminf versions. The relative margin in \(a\) contributes only uniform \(o(1)\) errors in those computations, and the representative multiplicity costs at most the one factor \(B\). This proves the displayed joint high-band bounds without changing the common deleted set.
