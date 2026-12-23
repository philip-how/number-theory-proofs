# Sharp exponential apertures for moving shifted-power kernels

*AI-assisted partial result, 23 December 2026. This is an elementary separation theorem for the genuine full power-free kernels of moving integer shifts, not a fixed-shift squarefree-infinitude result. The fixed-shift quadratic pointwise bound in [the earlier note](shifted-powers-pointwise-square-kernel.md) is stronger in its own range; the new scope is simultaneous, potentially exponentially many shifts and arbitrary fixed power.*

Fix an integer base \(B\ge2\) and an integer \(r\ge2\). For a positive integer \(N\) write its full \(r\)-power-free kernel as \(D_r(N)=\prod_p p^{v_p(N)\bmod r}\), so \(N=D_r(N)y^r\) with \(y\ge1\). All shifts considered below satisfy \(\gcd(c,B)=1\). This coprimality, not squarefreeness of the shift, is essential.

## 1. An exact gap between collisions, including different shifts and residues

Suppose \(m>n\), \(|c_1|\le B^n/2\), \(|c_2|\le B^m/2\), and
\[
 B^n+c_1=D y_1^r,\qquad B^m+c_2=D y_2^r.
\]
Here \(D\) may even be any common positive integer in these representations. Define \(s=\gcd(r,m-n)\) and \(\delta_1=c_1/B^n,\ \delta_2=c_2/B^m\). Then
\[
 \boxed{\displaystyle
    D\le \frac{2^{s-1}}{s^s} B^m\,|\delta_2-\delta_1|^s .}
 \tag{1}
\]
In particular, for \(|c_i|\le C\), this implies
\[
 m\ge s n+\log_B D-s\log_B(4C/s).
 \tag{2}
\]
If \(|c_i|\le B^{\gamma n_i}\), where \(n_1=n,n_2=m\) and \(0\le\gamma<1\), it instead gives
\[
 m\ge s(1-\gamma)n+\log_B D-s\log_B(4/s).
 \tag{3}
\]

Proof: let \(z_i=y_i^{r/s}\) and \(q=B^{(m-n)/s}z_1\), both integers. Since \(B^m+c_2\) is prime to every prime factor of \(B\), \(z_2\) is also, whereas \(q\) is divisible by every prime factor of \(B\). In particular \(z_2\ne q\). The exact difference equation is
\[
 D(z_2^s-q^s)=c_2-B^{m-n}c_1=B^m(\delta_2-\delta_1).
\]
Both positive integers \(q,z_2\) are at least \((B^m/(2D))^{1/s}\). Factoring their difference of powers, its absolute value is at least
\[
 |z_2-q|\,s\min(z_2,q)^{s-1}
 \ge s(B^m/(2D))^{(s-1)/s}.
\]
This proves (1) directly, even for \(s=1\). Equations (2) and (3) follow by bounding the normalized difference by \(2C B^{-n}\) and \(2B^{-(1-\gamma)n}\), respectively. The displayed constants in (2)–(3) are slightly relaxed for simplicity.

For a fixed row \(n\), two different shifts in a common kernel representation would give two different positive \(y_1,y_2\). As long as \(|c_i|\le B^n/2\), their difference satisfies
\[
 |c_2-c_1|=D|y_2^r-y_1^r|
  \ge r 2^{-(r-1)/r}D^{1/r}B^{(1-1/r)n}.
 \tag{4}
\]
Thus shifts in a strictly smaller aperture cannot share any kernel at the same exponent.

## 2. Uniformly clear every shift in a subcritical exponential aperture

Fix \(0\le\gamma<1-1/r\). For any \(K\ge1\), the number of **pairs** \((n,c)\) satisfying
\[
 X<n\le2X,\quad |c|\le B^{\gamma n},\quad (c,B)=1,
 \qquad D_r(B^n+c)\le K
\]
is \(O_{B,r,\gamma}(K)\), for all sufficiently large \(X\). The bound is independent of the number of shifts in the menu: it counts all admissible shifts, not just a fixed or randomly chosen one.

Indeed (4) ensures at most one shift at each exponent for a specified kernel. Partition the exponent rows by their residue modulo \(r\). Within any such class, (3) has \(s=r\), so consecutive occurrences of the same kernel have
\[
 m\ge r(1-\gamma)n-O_r(1).
\]
The multiplier \(r(1-\gamma)>1\) is fixed. For large \(X\) this is a multiplicative gap bounded away from one, hence there are only \(O_{r,\gamma}(1)\) occurrences in a dyad, for each kernel and each of the \(r\) residue classes. There are at most \(\lfloor K\rfloor\) positive integer kernels. This proves the assertion.

In particular if \(K(X)=o(X)\), all but \(o(X)\) rows in \((X,2X]\) have
\[
 D_r(B^n+c)>K(X)
 \quad\text{simultaneously for every integer }c\text{ with }(c,B)=1,
 \ |c|\le B^{\gamma n}.
 \tag{5}
\]
Any whole \(r\)-th power divisor \(u^r\mid B^n+c\), prime or composite, then satisfies
\[
 u^r\le (B^n+c)/D_r(B^n+c)<(B^n+c)/K(X).
\]
This is a high-tail restriction on powers, not a singleton power-divisor exclusion.

For subexponential menus \(\log C=o(X)\) the stronger simple multiplicities follow directly from (2): at most two exponents per residue when \(r=2\), and at most one when \(r\ge3\). Thus the pair count in that range is at most \(2r\lfloor K\rfloor\) for all sufficiently large \(X\) (at most \(r\lfloor K\rfloor\) for \(r\ge3\)). There is no dependence on the number of permitted shifts.

## 3. The boundary aperture and sharp exponential threshold

Let \(L=L(X)\to\infty\) be any positive function. Restrict the moving shifts instead to
\[
  |c|\le B^{(1-1/r)n}/L(X),\qquad X<n\le2X .
\]
At a fixed \(D\) and residue modulo \(r\), (1) gives a consecutive gap
\[
 m-n\ge \log_B D+r\log_B L-O_r(1).
\]
In fact \(|\delta_2-\delta_1|\le 2B^{-n/r}/L\), and the same-row uniqueness is again guaranteed by (4). Summing the resulting packing bound over \(D\le K\) yields
\[
 \#\{(n,c): D_r(B^n+c)\le K\}
 \ll_{B,r} K+X\sum_{1\le D\le K}\frac1{\log L+\log(2D)}
 \ll_{B,r} K+\frac{XK}{\log L+\log(2K)} .
 \tag{6}
\]
The second inequality follows by splitting at \(\sqrt K\): the smaller segment costs \(\sqrt K/\log L\), which is absorbed for \(L\ge2\), and the larger segment has denominator comparable to \(\log L+\log(2K)\). Consequently the uniform conclusion (5) remains true within this boundary aperture when \(K=o(\min(X,\log L))\).

The exponential threshold \(1-1/r\) is sharp. For every \(n\), choose the next integer \(y>B^{n/r}\) with \(y\equiv1\pmod{\operatorname{rad}(B)}\). Then
\[
 c=y^r-B^n>0,\qquad (c,B)=1,\qquad
 c\ll_{B,r} B^{(1-1/r)n},\qquad D_r(B^n+c)=1.
\]
The size bound follows because the gap from \(B^{n/r}\) to this \(y\) is at most \(\operatorname{rad}(B)\). Thus a constant multiple of the boundary aperture can have a wholly perfect-power value at every row, whereas narrowing it by an exponential factor gives (5), and narrowing it by any growing \(L\) gives (6) for slowly growing \(K\). This statement concerns sharpness of the exponential scale, not of its multiplicative constant.

## 4. Relation to earlier fixed-shift results

For fixed \(c>0\) and \(r=2\), every odd prime factor of the kernel outside the fixed support of \(Bc\) splits in the imaginary quadratic field determined by \(-cB^{-u}\), where \(u=n\bmod2\). The standard upper-bound sieve for split-prime integers counts \(O_{B,c}(K/\sqrt{\log(2K)})\) such squarefree kernels. Combined with the preceding elementary gap and packing argument this also yields the weaker fixed-shift density-one bound \(D_2(B^n+c)>X(\log X)^{1/2-\epsilon}\). It is **not** an improvement over the prior pointwise fixed-shift result linked above. The elementary moving and arbitrary-power apertures, for which the pointwise fixed-shift constants do not apply, are the focus here.

The inequalities are exact and the proof was independently checked. As a sanity check, integer arithmetic over 10,930 shifted-power rows for bases 2–7, powers 2–6 and small signed coprime shifts verified all 188 applicable distinct-exponent collision inequalities (2); the count is illustrative, not part of the proof.

Neither (5) nor (6) controls a singleton prime-square divisor of polynomial size in a fixed shift. They do not establish Erdős #1102 in either family and no priority claim is made.

## 5. Bounded signed-weight relations and growing-prime Kummer banks

There is a related exact separation theorem for products of fixed shifted powers, proved by combining the rational gap with an elementary congruence. Fix \(c\ne0\), \((c,B)=1\). Let \(r\ge2\), \(1\le k<r\), \(\lambda>0\), with
\[
                         k(1+\lambda)<r .
\]
Use indices in \([X,(1+\lambda)X]\) divisible by \(r\) and spaced by at least \(H\), where \(H\) is a multiple of \(r\) with \(B^H>k\). For all sufficiently large \(X\) there is no nonzero integer relation
\[
 \prod_n(B^n+c)^{e_n}\in\mathbb Q^{\times r},\qquad
 \sum_{e_n>0}e_n\le k,\qquad \sum_{e_n<0}|e_n|\le k .
 \tag{7}
\]
The signed bound is the assertion; unrestricted linear independence is not claimed.

To prove it, put \(P=\prod_{e_n>0}(B^n+c)^{e_n}\), \(N=\prod_{e_n<0}(B^n+c)^{|e_n|}\), and \(S_\pm\) for the corresponding sums of the positive integer exponents \(n\) with multiplicity. If \(P/N=(u/v)^r\) in lowest positive terms, then \(v^r\mid N\). Since \(S=S_+-S_-\) is divisible by \(r\), the rational number
\[
 w=\frac{u/v}{B^{S/r}}
 =\left(\prod_n(1+cB^{-n})^{e_n}\right)^{1/r}
 =1+O_{B,c,r,k}(B^{-X})
\]
has denominator at most \(v\max(1,B^{S/r})\ll B^{\max(S_+,S_-)/r}\). Thus if \(w\ne1\), its distance from one is \(\gg B^{-k(1+\lambda)X/r}\), contradicting the strict exponent inequality.

If \(w=1\), the ratio \(P/N=B^S\) and coprimality of all factors to \(B\) force \(S=0\). Write \(a=\sum_{e_n>0}e_n, b=\sum_{e_n<0}|e_n|\). The equality \(P=N\) implies \(c^a\equiv c^b\pmod {B^{n_0}}\), where \(n_0\) is the smallest active index. For large \(X\) this forces equality of the two fixed constants. The first nonconstant term in \(P-N\), modulo \(B^{n_0+H}\), is then
\[
                         \pm |e_{n_0}|c^{d-1} B^{n_0},
\]
where \(d\ge1\) is the factor count on the side containing the unique index \(n_0\). Other indices are at least \(n_0+H\), and terms of second degree or higher are divisible by \(B^{2n_0}\). The displayed coefficient is not divisible by \(B^H\), because \(0<|e_{n_0}|\le k<B^H\) and \((c,B)=1\). This contradicts \(P=N\) and finishes the proof.

Consequently all products of exactly \(k\) of the bank's entries, including repetitions and ignoring order, are distinct in \(\mathbb Q^\times/\mathbb Q^{\times r}\): two distinct multisets of size \(k\) would give (7) after canceling common factors. With \(J\) bank entries the generated subgroup has at least \(\binom{J+k-1}{k}\) elements. When \(r\) is prime this gives dimension at least
\[
             \frac{\log\binom{J+k-1}{k}}{\log r}
             \quad\text{over }\mathbb F_r .
\]

The same proof is uniform for growing prime \(r\le X^{1/2-\epsilon}\) with fixed \(\epsilon>0\). Take \(k=\lfloor r/2\rfloor\), \(\lambda=1/2\), \(H=r\), and the full bank of multiples of \(r\) in \([X,1.5X]\). The logarithm of the correction product, divided by \(r\), is \(O_c(kB^{-X}/r)=O_c(B^{-X})\); the denominator bound has constant independent of \(r\), and exponent at most \(3X/4\). Also unequal constants have difference at most \(2\max(1,|c|)^k=\exp(O_c(r))=o(B^X)\). The congruence proof is unchanged since \(B^r>k\) and \(r<X\). Here \(J\asymp X/r\) and \(\binom{J+k-1}{k}\ge (J/k)^k\). For growing \(r\) this proves an unconditional dimension lower bound \(\gg_\epsilon r\), since \(J/k\gg X/r^2\ge X^{2\epsilon}\). More precisely the displayed binomial bound holds without the asymptotic simplification.

Independence also holds locally for **every** subset of at most \(t\) bank classes whenever \((2t+1)^t<r\) in this growing-prime construction. If a subset of size \(j\le t\) supported a nonzero relation modulo \(r\), multiply its coefficient vector by all \(r\) scalars in \(\mathbb F_r\) and represent the coordinates in \([0,r)\). Partition each axis into \(2t+1\) equal half-open intervals. There are fewer than \(r\) boxes, so two distinct scalars give vectors in the same box. Their difference is a nonzero scalar multiple of the relation with integer representatives of absolute value less than \(r/(2t+1)\). Their total absolute weight is less than \(r/2\); both signed sums are at most \(\lfloor r/2\rfloor\), contradicting (7). In particular one can take \(t=(1-o(1))\log r/\log\log r\) as \(r\to\infty\).

These are actual shifted-power classes; the argument does not replace them by random labels. The result gives bounded-weight separation and lower bounds on the size of a kernel class subgroup, not generic squarefree values. The growing-prime assertion and the short-subset independence argument were independently checked.
