# Rational factorial bands with polynomial targets

*AI-assisted proof note. This concerns prime divisors in specified bands and does not settle any fixed translate in Erdős #1102.*

Fix a degree \(d\ge1\) and a fixed monic \(P\in\mathbb Z[T]\). On the dyad \(X\le n\le 2X\), allow any integer \(|u|\le B\), \(B\ge1\), chosen separately at each row, and consider \(n!+P(n)+u\). One can also allow \(-P\), or any fixed finite family of monic or negative-monic polynomials of the same degree, with the same bounds and constants depending on that family. Let \(p>n\), \(2\le D<X\), \(1\le H\le X/2\), and look for \(p\mid n!+P(n)+u\) at any reduced anchor \(0<a/b<1\) with \(b\le D\) and \(|n-ap/b|\le H\).

For any integer \(J\ge1\), the number of rows having such a hit is
\[
 O_P\!\left(
 \frac{XD^2\log(2D)}{\log X}(1+H/J)
 +\frac{(1+B)^2D^2 H J}{\log X}
       \{(J+d)\log(2DH)+\log(2B)\}
 \right).
\]
In particular, with \(D=o(\sqrt{\log X/\log\log X})\), \(H=X^\nu\), \(B\le X^\beta\), and \(2\beta+3\nu<1\), all the bands are free of even first-power hits for all the listed polynomial targets on almost every row. The parameter \(B\) measures the additive variation, not the actual target size \(P(n)+u\), which can be of order \(X^d\).

For two hits \(n,n+h\) using polynomials \(P_0+u_0,P_1+u_1\), use \(r=bn-ap\), \(F(R)=\prod_{i=1}^h(R+bi)\), and
\[
 G_0=b^d\{P_0(r/b)+u_0\},\qquad
 G_1=b^d\{P_1((r+bh)/b)+u_1\}.
\]
Transfer gives \(p\mid G_0F(r)-b^hG_1\). This marker never vanishes, since \(G_0F(r)\) is a unit modulo \(b\): the lower polynomial has leading coefficient \(1\) or \(-1\), all lower-degree contributions are multiples of \(b\), and \((r,b)=1\). Its nonzero logarithmic height is \(O_P((h+d)\log(2DH)+\log(2B))\). Indeed \(r\) and \(r+bh\) are each bounded by \(bH\) in absolute value. At fixed \((b,r,h,P_0,P_1,u_0,u_1,p)\), both \(a\) and \(n\) are determined: \(ap\equiv-r\bmod b\) gives the unique permitted \(a\), and then \(n=(r+ap)/b\). Count possible labels with \(h\le J\), and count the prime divisors of each marker above \(X\) by its logarithmic height divided by \(\log X\). This yields the second term. Choose one polynomial target per hit row and list the hits for each band in order: its initial hit and the gaps longer than \(J\) supply only \(O(1+H/J)\) uncharged hits per band. Summing \(O(Xb/(a\log X))\) primes per anchor gives the first term, exactly as in the constant-target argument. Taking \(J\asymp H\) proves the stated consequence.

The same proof gives pointwise exclusion of pairs for every \(p\) in logarithmic bands. With \(L=\log p/\log\log p\), \(b\ll(\log p)^\alpha\), \(B\le p^\beta\) for fixed \(\beta<1\), and endpoints within \(KL\) of \(ap/b\), no two hits can have gap at most \(((1-\beta)/(1+\alpha)-\epsilon)L\), with the usual strict margin. Indeed their nonzero marker has absolute value \(<p\). It also gives prime-by-prime occupancy of at most one at all denominators \(D\le X^\delta\) for density-one primes \(p\in[X,2X]\) with \(2\delta+2\beta+3\nu<1,\ H\le X^\nu,\ \nu>0\), by counting the prime divisors of short-pair markers (for physical rows \(0\le n<p\) in each band). There is no corresponding assertion of density-one factorial rows for those polynomially growing denominators.

## Fixed menus of arbitrary degrees and leading coefficients

For any fixed finite menu \(\mathcal P\) of nonzero integer polynomials, including differing degrees and leading coefficients, the row estimate holds without the factor \((1+B)^2\) or term \(\log(2B)\), with constants depending on \(\mathcal P\) and \(d=\max_{Q\in\mathcal P}\deg Q\). Here there is no variable additive offset. Use the exact rational marker \(P_0(x)P_h(x)-P_1(x+h)\), where \(x=r/b\) and \(P_h(T)=\prod_{i=1}^h(T+i)\), and clear by \(b^{\max(\deg P_0+h,\deg P_1)}\). A genuine hit ensures that both target values, when evaluated at \(x,x+h\), are \(p\)-adic units. It suffices to prove that this rational marker never vanishes for such hits once \(h\) exceeds a constant depending only on \(\mathcal P\).

Let \(M\) be the least common multiple of the absolute leading coefficients in \(\mathcal P\). If \(b\nmid M\), select \(q\mid b\) such that \(v_q(b)>v_q(M)\). At any rational \(x\) of reduced denominator \(b\), the leading term of each polynomial then has strictly smaller \(q\)-adic valuation than any lower term. Also \(x+h\) has the same reduced denominator and \(v_q(P_h(x))=-hv_q(b)\). Exact equality would require
\[
 h=\deg P_1-\deg P_0+
       \frac{v_q(\operatorname{lc}(P_0))-v_q(\operatorname{lc}(P_1))}
             {v_q(b)}.
\]
The fraction has magnitude \(<1\) and must be integral, so \(h\le d\). If \(b\mid M\), there are only finitely many denominators. For \(|x|\le2h\), one has \(|P_1(x+h)/P_0(x)|\ll_{\mathcal P,b}(1+h)^d\), using \(|P_0(x)|\ge b^{-d}\) whenever nonzero. In contrast \(|P_h(x)|\ge (h-1)!/(b2^{h-1})\): the first progression factor in absolute-value order has magnitude at least \(1/b\), and the \(j\)th has magnitude at least \((j-1)/2\) for \(j\ge2\). For \(|x|>2h\) and sufficiently large \(h\), the quotient is \(O_{\mathcal P}((1+|x|)^d)\) but \(|P_h(x)|\ge(|x|/2)^h\), again precluding equality. This gives a uniform fixed gap threshold. Split each band's ordered rows into that many sublists by ordinal position, then charge their consecutive pairs with gap \(\le J\) as before. The height of the cleared marker is \(O_{\mathcal P}((h+d)\log(2DH))\). The corresponding prime-by-prime occupancy statement now has a constant bound depending on the menu rather than a bound of one.

Pointwise, in the same logarithmic short intervals with fixed targets (take \(\beta=0\)), the cleared marker is smaller than \(p\), so any pair must be an exact rational transfer. When \(b\nmid M\), the preceding valuation equation says that the degree of the hit polynomial minus its row is constant on the hit list. Thus there are at most as many hit rows as distinct degrees in the menu, and at most one for a common-degree menu. At the finitely many \(b\mid M\), all the hit rows in that short interval instead have bounded span, by the factorial lower bound above.

## Uniform clean intervals at every prime, including growing polynomial menus

The rational-transfer reconstruction above has a further elementary consequence at arbitrary subpolynomial denominators. It does not require choosing a favorable prime or character pattern, or fixing the polynomial at all rows.

Fix \(0\le\gamma<1\) and \(0<\varepsilon<1-\gamma\). Let \(p\) tend to infinity through **all** primes and let \(2\le D=D(p)=p^{o(1)}\). Put
\[
 H=\left\lfloor\frac{(1-\gamma-\varepsilon)\log p}
                           {2\log(2D\log p)}\right\rfloor,\qquad K=o(H).
\]
At each row allow an arbitrary polynomial \(P\in\mathbb Z[T]\) of any positive degree \(d\le K\), leading coefficient \(+1\) or \(-1\), all other coefficients of magnitude at most \(p^\gamma\); additive offsets \(|u|\le p^\gamma\) may also vary freely. For **every** reduced anchor \(a/e,\ 0<a<e,\ (a,e)=1,\ e\le D\), consider the actual rows
\[
             n_0=\lfloor ap/e\rfloor,\qquad |n-n_0|\le H .
\]
Those rows for which *any* of the allowed shifts \(P(n)+u\) gives \(p\mid n!+P(n)+u\) have span at most \(K-1\). In particular on **each** side of every anchor there is a complete consecutive interval of length at least
\(\lfloor(H-K)/2\rfloor\) on which the selected prime is excluded for **all** these polynomial choices and offsets, simultaneously. For common degree, there is at most one possibly bad row in the entire cell, regardless of how the lower coefficients vary.

### Proof

The rows are physical because \(D=p^{o(1)}\) and \(H=O(\log p)\). If \(n_1<n_2=n_1+h\) are two contacts, take the polynomials actually witnessing them, of degrees \(d_1,d_2\). Put \(r=en_1-ap,\ x_i=(en_i-ap)/e\), and let
\[
 C_i=e^{d_i}(P_i(x_i)+u_i)\in\mathbb Z,\qquad
 F=\prod_{j=1}^h(r+ej).
\]
Each \(C_i\) is coprime to \(e\), because modulo every prime divisor of \(e\) only its leading monomial remains, with coefficient \(\pm1\) and unit argument. Also \((F,e)=1\). Transfer of the factorial congruence gives
\[
                  C_1 F e^{d_2}-C_2 e^{d_1+h}=0\pmod p .
\]
Each factor of \(F\) has magnitude \(O(e(H+1))\). The coefficient bound gives
\(\log(2+|C_i|)\le\gamma\log p+O(K\log(e(H+1))+\log(K+1))\).
Thus the absolute marker is at most
\(\exp(\gamma\log p+(h+O(K))\log(2D(H+1))+O(\log(K+1)))<p\)
for large \(p\), by the definition of \(H\), the uniform margin \(\varepsilon\), and \(K=o(H)\). The congruence is an integer equality. Comparing the valuation at any prime divisor of \(e\) yields
\[
                               d_2=d_1+h .
\]
For any pair of distinct contact rows the degree minus the row is constant; hence their span is at most \(K-1\). Deleting an interval of at most \(K\) rows from either side leaves a consecutive clean interval of at least the claimed length. There is no need to count the enormous polynomial menu.

For a fixed menu of nonmonic positive-degree polynomials, the same assertion with \(\gamma<1\) holds at every denominator \(e\) not dividing the least common multiple \(A\) of the absolute leading coefficients. Choose \(q\mid e\) with \(v_q(e)>v_q(A)\). Then the lead term is uniquely of least valuation and \(v_q(C_i)=v_q(\operatorname{lc}(P_i))<v_q(e)\), even with the additive offsets. In the equality the difference of these two leading-coefficient valuations has magnitude smaller than \(v_q(e)\), hence is zero and again \(d_2-d_1=h\). Only the finitely many denominators \(e\mid A\) are not handled by this version. For arbitrary fixed polynomials including constants, and offsets bounded instead by \(B=\exp(o(H))\) (or \(H^A\) for any fixed exponent \(A\)), one can clear using the common maximum degree. With the same height margin and \(\gamma=0\), equality forces \(e^h\mid C_1\) and hence \(h=O_{\mathcal P}(1+\log(H+1)+\log(B+1))=o(H)\). Thus each side again contains a full clean interval of length \((1/2-o(1))H\). This includes fixed signed integer shift menus.

### A simultaneous arbitrary-prime Farey array for polynomial targets

Take \(M=p^{o(1)}\to\infty\), \(0\le\gamma<1\), and now allow common positive degree \(d=d(p)\) with \(d\log(2M)=o(\log p)\); leading coefficient \(\pm1\) and all remaining coefficients/offsets bounded by \(p^\gamma\), changing independently at every row. Use the radius \(H_e=\lfloor M/e\rfloor\) at all reduced rational anchors of denominator
\[
            e_0\le e\le M,\quad
 e_0=\max\{2,\lceil4M\log(2M)/((1-\gamma)\log p)\rceil\}.
\]
The same integer marker has magnitude \(p^{\gamma+o(1)}M^h<p\), since \(h\le2M/e\). Consequently every cell has **at most one possibly bad row for the entire polynomial menu**, because two distinct rows of common degree cannot satisfy \(d=d+h\). All these cells are disjoint for large \(p\) by Farey separation at least \(1/M^2\). The elementary identity \(\sum_{e\le M}\varphi(e)\lfloor M/e\rfloor=M(M+1)/2\) counts the radius sum; with denominator 1 and \(e<e_0=o(M)\) omitted, the total number of clean rows is at least
\[
                               (1-o(1))M^2 .
\]
This holds for every sufficiently large prime, without selecting prime residue classes, and the number of polynomials does not enter the bound.

These statements sharpen the local clean intervals of the [character-prescription construction](factorial-clean-rational-anchor-intervals.md) for fixed or monic positive-degree targets, with no prescribed character values. They remain local **selected-prime** exclusions: the positions of the possible prime-square owners outside the specified rational bands are unrestricted.
