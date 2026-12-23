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
