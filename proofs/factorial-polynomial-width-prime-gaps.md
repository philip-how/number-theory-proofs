# Polynomial-width gaps for large prime factors of shifted factorials

Fix $B\ge1$ and a real slope $\lambda\ge1$. For almost every positive integer $n$, none of the shifted factorials $n!+c$ with $0<|c|\le B$ has a prime divisor $p>n$ in the band
$$
 |p-\lambda n|\le w(n)
$$
whenever $w(n)=o(n^{1/4}\log n)$. For rational $\lambda$, the width can be $o(n^{1/3}(\log n)^{2/3})$. These statements exclude prime divisors, not merely squared prime divisors, and hold even if the shift is chosen separately at every row from the finite menu.

No conclusion is drawn about primes away from the band. In particular this does not prove squarefree infinitude for any fixed shift.

## Arbitrary real slopes

We use the [resultant obstruction for three nearby hits](shifted-factorial-prime-hit-corridors.md). There is an integer $L=L(B)$ such that if the positive gaps $a,b$ between three hit rows are both at least $L$, then a prime $p$ larger than each row must divide the nonzero resultant
$$
 R_{a,b;\mathbf c} =
 \operatorname{Res}_x\left(c_0\prod_{j=1}^a(x+j)-c_1,\
                c_1\prod_{j=1}^b(x+a+j)-c_2\right)
$$
for their three shifts $\mathbf c=(c_0,c_1,c_2)$. This resultant has logarithmic absolute value $O_B((a+b)^2\log(2+a+b))$.

Use the [resultant valuation bound](factorial-residue-fibre-average.md): for fixed $a,b,\mathbf c$, the number of distinct authentic starting rows modulo $p$ is at most $v_p(R_{a,b;\mathbf c})$. One proof makes the first transfer polynomial monic over $\mathbb Z_p$ (its leading coefficient is a unit at an authentic hit). Multiplication by the second polynomial on its quotient module has determinant equal to the resultant up to a unit. Evaluation at the distinct common roots gives a surjection of its cokernel onto one copy of $\mathbb F_p$ per root. The starting rows are distinct modulo $p$ because they are smaller than $p$. Summing valuations times $\log p$ over $p>X$ therefore gives a total of at most $O_B(D^4\log(2D)/\log X)$ authentic triples of span at most $D$: there are $O_B(D^2)$ choices of the two gaps and shifts.

For each prime the set of eligible row indices in $[X,2X]$ is an interval of length $O_\lambda(w+1)$. Assign one allowable shift to each hit, list its hits in increasing order, and split the list into $L$ sublists according to list position modulo $L$. Consecutive rows in each sublist are separated by at least $L$. Apart from the first two hits in a sublist, each hit completes a consecutive triple. In a sublist the sum of the triple spans is at most twice its interval length, so $O_\lambda(w/D)$ triples per sublist can be longer than $D$. The same short triple cannot be counted in two sublists.

There are $O_\lambda(X/\log X)$ relevant primes for $1\le w\le X$. Summing their first hits and long triples, and adding the short-triple count, gives
$$
 \#\{(n,p):\text{witness in the band}\}
 \ll_{B,\lambda}\frac{X}{\log X}(1+w/D)
       +\frac{D^4\log(2D)}{\log X}.
$$
Taking $D$ comparable to $(wX/\log X)^{1/5}$ gives the bound
$$
 \ll_{B,\lambda}\frac{X}{\log X}
       +\left(\frac{wX}{\log X}\right)^{4/5}.
$$
At the stated widths this is $o(X)$. Applying the estimate on dyadic intervals gives an exceptional set of natural density zero. The valuation argument is useful here because bounding only the number of exceptional primes would lose the possible number of starting rows at each prime.

## Rational slopes: a two-hit argument

Write $\lambda=a/b$ with positive integers $a,b$, and set $s=an-bp$ for the first row of a pair of hits for $p$. If the gap to the next hit in the band is $h$, then $|s|\le bw$ and the divisibilities at both hits imply
$$
 p\ \bigg|\ F_{s,h;c_0,c_1}
 :=c_0\prod_{j=1}^h(s+aj)-c_1a^h .
$$
This follows by cancelling $n!$ modulo $p$ and reducing $an$ to $s$ modulo $p$.

There is a fixed $L'=L'(B,a)$ such that no $F_{s,h;c_0,c_1}$ vanishes for $h\ge L'$. Indeed a zero would give a rising product at the rational argument $s/a$ equal to $c_1/c_0\ne0$. The [nearest-root bound](shifted-factorial-prime-hit-corridors.md) puts $s/a$ within $B4^{h-1}/(h-1)!$ of a negative integer index of the product. Once this is less than $1/a$, it would force exact coincidence and a zero product, which is impossible.

Assign one shift to each hit and split each prime's increasing list of hits into $L'$ sublists by their list positions modulo $L'$. Each consecutive pair within a sublist has gap $h\ge L'$. If $h\le D$, use the nonzero $F_{s,h;c_0,c_1}$. Its logarithmic absolute value is $O_{B,a,b}(h\log(2+w+D))$. Each tuple $(s,h,c_0,c_1,p)$ determines at most one starting row $n=(s+bp)/a$. Summing over the $O_b(w+1)$ possible $s$, the finite menu and $h\le D$ gives
$$
 O_{B,a,b}\!\left(\frac{(w+1)D^2\log(2+w+D)}{\log X}\right)
$$
short pairs. Each prime has at most $O_{B,\lambda}(1+w/D)$ first hits and long gaps among its sublists. Taking $D$ comparable to $(X/\log X)^{1/3}$ therefore gives
$$
 \#\{(n,p):\text{witness in the band}\}
 \ll_{B,a,b}\frac{X}{\log X}
      +\frac{wX^{2/3}}{(\log X)^{2/3}}.
$$
This is $o(X)$ at the claimed widths, uniformly over the shift menu.

## A metric bound for almost every slope

For Lebesgue-almost every real $\lambda\ge1$, the same density-one conclusion holds for the wider band
$$
 w(n)=n^{2/5}/(\log n)^{1/5+\epsilon}
 \qquad(\epsilon>0).
$$
Indeed, on any fixed compact range $1\le\lambda\le C$, the total number of possible witness pairs $(n,p)$ with $X\le n\le2X$ and $n<p\le(2C+1)X$ is $O_{B,C}(X^{8/5}/(\log X)^{4/5})$. This follows by the same short-triple count and sublists over the entire length-$X$ row interval at each prime, taking $D$ comparable to $(X^2/\log X)^{1/5}$. A given witness pair lies in a width-$w$ band for a set of slopes of measure at most $2w/X$. Thus the integral of the exceptional-row proportion over that compact range is
$$
 \ll_{B,C} w X^{-2/5}/(\log X)^{4/5}.
$$
With the indicated width this is summable on dyadic intervals. Tonelli's theorem implies the exceptional-row proportion tends to zero for almost every slope on the compact range. Taking a countable union of compact ranges and a countable sequence of positive $\epsilon$ tending to zero proves the assertion.

## Power-sized, row-dependent shifts

The arguments also give a uniform statement with a growing menu. On $[X,2X]$, let $B\le X^\tau$ and $w\le X^\beta$, with fixed $\tau,\beta\ge0$. The exceptional set is still $o(X)$ when
$$
 4\beta+3\tau<1
 \quad\text{for any fixed real slope},\qquad
 3\beta+2\tau<1
 \quad\text{for any fixed rational slope}.
$$
In particular, any $B=X^{o(1)}$ is allowed with fixed $\beta<1/4$ or $\beta<1/3$, respectively.

For a real slope, pick a power cutoff $D_0=X^d$ with $\beta<d<(1-3\tau)/4$. The separation threshold can be chosen $L=O(1+\log(2B)/\log\log(3B))=O(\log X/\log\log X)$, by Stirling. The resultant count picks up a factor $O(B^3)$ for the possible shift triples. The general absolute bound
$$
 |R_{a,b;\mathbf c}|\le B^{a+b}(a+b+B+1)^{ab}
$$
from the preceding note has logarithm $O(D^2\log X)$ at scales $a+b\le D\le 2D_0$. The short triples therefore give $O(B^3D_0^4)=o(X)$ pairs. The first hits and long triples give $O_\lambda((LX/\log X)(1+w/D_0))=o(X)$.

For rational $\lambda=a/b$, instead choose $\beta<d<(1-2\tau-\beta)/2$. Now $L'=O_a(1+\log(2B)/\log\log(3B))$ suffices to exclude exact zeros, and the two-hit count picks up a factor $O(B^2)$. The short pairs give $O_{a,b}(B^2(w+1)D_0^2)=o(X)$, and the first hits and long gaps give $O_{a,b}((L'X/\log X)(1+w/D_0))=o(X)$. This permits a different choice of nonzero shift at every row without assuming independence or randomness.


## Superlinear centres

The same method excludes actual first-power divisors, hence also square divisors, in the following growing bands. None covers every prime in the intermediate range.

**Smooth centres.** For fixed \(\lambda\ge1\), \(0\le a<1\), and \(F(n)=\lambda n(\log n)^a\), for almost every \(n\) there is no divisor \(p>n\) of any \(n!+c\), \(0<|c|\le B\), with \(|p-F(n)|\le w(n)=o(n^{1/4}\log n)\). On \(n\in[X,2X]\) the inverse image of \([p-w,p+w]\) has length \(O(w/(\log X)^a)\), since \(F'(n)\asymp(\log X)^a\). There are \(O(X(\log X)^{a-1})\) eligible primes. Thus the first and long triples together cost \(O(X(\log X)^{a-1}+Xw/(D\log X))\) by the earlier sublist argument. The aggregate short-triple bound is unchanged at \(O_B(D^4\log(2D)/\log X)\). With \(D\asymp((w+1)X/\log X)^{1/5}\), the witness bound is
\[
 O_{B,\lambda,a}\!\left(X(\log X)^{a-1}
                +((w+1)X/\log X)^{4/5}\right)=o(X).
\]

**Varying rational centres for the two unit shifts.** Restrict the shifts to \(+1,-1\). Allow a possibly different rational slope \(\lambda=A/Q\ge1\) on each block \([X,2X]\), where \(1\le Q\le X/\log X\) and \(\lambda=o(\log X)\). Uniformly in \(w\le X\), the witness count in \(|p-\lambda n|\le w\) is
\[
 O\!\left(\frac{\lambda X}{\log X}
  + (Q^{1/3}w+Q^{-2/3})\frac{X^{2/3}}{(\log X)^{2/3}}\right).
\]
For consecutive witnesses at distance \(h\) within a prime's sublist, the transfer numerator with \(s=An-Qp\) is \(\prod_{i=1}^h(s+Ai)-\tau A^h\), \(\tau\in\{-1,1\}\). At \(h\ge2\) this never vanishes: a rational root \(s/A\) of the monic rising product minus \(\tau\) would be integral, and a nonzero product of at least two consecutive integers has absolute value at least two. Splitting into two sublists by position ensures \(h\ge2\). There are \(O(Qw+1)\) possibilities for \(s\); the numerator has logarithmic size \(O(h\log X)\), so short pairs contribute \(O((Qw+1)D^2)\). The first and long pairs cost \(O(\lambda X/\log X+Xw/(D\log X))\): the prime range has upper endpoint \(O(\lambda X)\) and the inverse interval length is \(O(w/\lambda)\). Choose \(D\asymp(X/(Q\log X))^{1/3}\), with rounding up to at least two. This proves the estimate. In particular for integer \(J=o(\log X)\), width \(o(X^{1/3}(\log X)^{2/3})\) is allowed uniformly. One may take \(J=\lfloor(\log n)^a\rfloor\) for any fixed \(0<a<1\), since at most two successive values occur on a dyadic block eventually. Summing the integer-slope bounds gives simultaneous exclusion for \(1\le J\le K=o(\sqrt{\log X})\) and width \(o(X^{1/3}(\log X)^{2/3}/K)\).

**Metric centres with a subpower factor.** Let \(L(n)\) be eventually at least one and nondecreasing, \(L(2n)\asymp L(n)\), \(L(n)=n^{o(1)}\). For almost every fixed \(\lambda\ge1\), the density-one exclusion for any fixed menu \(0<|c|\le B\) holds in
\[
 |p-\lambda nL(n)|\le \frac{n^{2/5}L(n)^{1/5}}{(\log n)^{1/5+\epsilon}}
 \qquad(\epsilon>0).
\]
On \(\lambda\in[1,C]\) all eligible primes lie below \(O_C(XL(X))\), and each has the whole length-\(X\) interval of potentially eligible rows. The short-triple estimate with \(D\asymp(X^2L(X)/\log X)^{1/5}\) gives \(O_{B,C}((X^2L(X)/\log X)^{4/5})\) authentic witness pairs before restricting \(\lambda\). A given pair occupies slope measure at most \(2w/(XL(X))\), where \(w\) bounds the width on the block. Integrating the exceptional fraction gives \(O(w X^{-2/5}L(X)^{-1/5}(\log X)^{-4/5})\), summable over dyadic \(X\) with the displayed width. Tonelli and dyadic summation give the assertion. Examples include \(L(n)=(\log n)^a\) for \(a\ge0\), and \(L(n)=\exp((\log n)^a)\) for \(0<a<1\).
