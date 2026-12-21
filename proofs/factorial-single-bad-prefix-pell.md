# A prescribed single nonsquarefree row in a full factorial prefix, at subfactorial height

AI-assisted proof note, 21 December 2026. The shift is allowed to move with the prescribed row and prefix. This is not an all-good or eventual-all-good theorem for a fixed shift.

## Theorem

Fix \(\epsilon>0\). For every \(1\le m\le N\) there are positive squarefree integers \(c,t\), an exterior prime \(\ell>N\) dividing \(t\), and a number
\[
 u_m=\begin{cases}3,& m=2,\\7,&m=3,\\1,&m\notin\{2,3\},\end{cases}
\]
such that
\[
 m!+c=u_m t^2,\qquad (u_m,t)=1,\qquad
 n!+c\text{ is squarefree for all }1\le n\le N,\ n\ne m .
\]
In particular \(v_\ell(m!+c)=2\), and \(m\) is the least nonsquarefree row. Moreover one can arrange
\[
 c\ll_\epsilon \sqrt{m!}\,(N!)^{1/3+\epsilon}+(N!)^{2/3+\epsilon}.
\]
For large \(N\), \(\ell\) can be chosen in \([N^4,2N^4]\). Thus for \(m=N\ge4\) the exceptional row is a pure square and \(c\ll_\epsilon (m!)^{5/6+\epsilon}\). The factors \(u_2,u_3\) handle small local obstructions; for example a pure square at row 3 forces \(c\equiv2\) or \(3\bmod4\), contradicting squarefreeness at row 2 or 1.

## 1. Summed Pell bound

The use of Pell equations to handle large prime squares in quadratic values is classical; see [Friedlander and Iwaniec, *Square-free values of quadratic polynomials*](https://www.cambridge.org/core/journals/proceedings-of-the-edinburgh-mathematical-society/article/squarefree-values-of-quadratic-polynomials/F7023D0C01F0F50F6BDDCB6586475B63), §2. We use an elementary uniform bound for primitive solutions with signed constant. For nonzero integer \(D\), \(V>\sqrt{|D|}\), and \(K\ge1\), the number of pairs \((x,y)\) and indices \(1\le b\le K\) solving
\[
 V<x\le2V,\qquad y\ge1,\qquad (x,y)=1,\qquad x^2-by^2=D
\]
is \(O(K|D|^{o(1)})\), meaning \(O_\delta(K|D|^\delta)\) for every fixed \(\delta>0\). In fact the same holds when the interval is contained in a dyadic interval and all its elements satisfy \(x>\sqrt{|D|}\).

If \(b\) is square, the factorization \((x-\sqrt b\,y)(x+\sqrt b\,y)=D\) gives at most \(O(\tau(|D|))\) solutions. Now take nonsquare \(b\). By primitivity, \(y\) is a unit modulo \(|D|\), and the residue \(r=x/y\bmod |D|\) satisfies \(r^2\equiv b\bmod |D|\). For two solutions with the same \(r\), the ratio
\[
 \frac{x'+y'\sqrt b}{x+y\sqrt b}
 =\frac{x'x-by'y+(xy'-x'y)\sqrt b}{D}
\]
lies in \(\mathbb Z[\sqrt b]\), since both numerators vanish modulo \(|D|\), and has norm one. If the ratio is greater than \(1\), its integer constant coefficient is at least \(2\), hence it is at least \(2+\sqrt3\). But \(x+y\sqrt b=x+\sqrt{x^2-D}\) varies by at most an absolute factor on the dyadic interval, for either sign of \(D\). Thus at most \(O(1)\) solutions share a root. The root bound
\[
 \#\{r\bmod |D|:r^2\equiv b\}\le
 2^{\omega(|D|)+1}\sqrt{\gcd(b,|D|)}
\]
follows prime-power by prime-power: if \(v_p(b)\ge v_p(D)\), there are \(p^{\lfloor v_p(D)/2\rfloor}\) roots; otherwise a possible valuation is half the even valuation of \(b\), and the remaining unit equation gives at most two roots for odd \(p\), four for \(p=2\), before the \(p^{v_p(b)/2}\) lift factor. Moreover
\[
 \sum_{b\le K}\sqrt{\gcd(b,|D|)}
 \le\sum_{d\mid |D|}\sqrt d\,\lfloor K/d\rfloor
 \le K\tau(|D|).
\]
The claim follows by the elementary divisor bound. The argument includes \(|D|=1\).

## 2. Parameter interval and local conditions

Put \(M=m!\), \(Q=N!\), let \(0<\eta<\min(\epsilon/3,1/6)\), \(H=Q^{1/3+\eta}\), and use the interval
\[
 I=(\sqrt{M/u_m}+H,\ \sqrt{M/u_m}+2H].
\]
Let \(D_0=M\) (so that index \(0\) tests \(c\) itself), and \(D_j=M-j!\) for \(1\le j\le N,\ j\ne m\). All these \(D_j\) are nonzero and \(|D_j|\le Q\). For \(t\in I\) put \(c=u_m t^2-M>0\); then \(n!+c=u_m t^2-D_n\) at the other indices, and every such value is positive and \(O(Q)\). Also \(c\ll\sqrt M H+H^2\), giving the stated bound.

Choose \(\ell\in[N^4,2N^4]\) prime such that \(\ell^2\) divides none of the \(D_j\). Existence for large \(N\) follows from PNT and \(\log\prod_j|D_j|\ll N^2\log N\), so only \(O(N^2)\) primes in the interval can divide the product. Require \(t\equiv\ell\bmod\ell^2\). This forces exact valuation \(1\) at \(\ell\) for \(t\), and every \(u_m t^2-D_j\) is nonzero modulo \(\ell^2\).

At other primes sieve the simultaneous conditions that \(t\) and every \(u_m t^2-D_j\) are squarefree, and that \((t,u_m)=1\). This has no local obstruction:

* At 2 when \(m=1\) choose \(t\equiv2\bmod4\); then \(c\equiv3\bmod4\) and all rows other than 1 are allowed. When \(m=2,3\) choose \(t\) odd, giving \(c\equiv1\bmod4\). When \(m\ge4\) choose \(t\) odd, again \(c\equiv1\bmod4\).
* At 3 when \(m=1\) choose \(t\equiv3\bmod9\), giving \(c\equiv8\bmod9\); only the omitted row 1 would fail. When \(m=2\), choose \(3\nmid t\); then \(u_m t^2\equiv3\bmod9\), \(c\equiv1\bmod9\); when \(m=3\), choose \(t\equiv1\bmod9\), again \(c\equiv1\bmod9\). At \(m=4\) choose \(t^2\equiv1\bmod9\) and get \(c\equiv4\bmod9\); at \(m=5\) choose \(t^2\equiv4\bmod9\), giving \(c\equiv1\bmod9\); at \(m\ge6\) choose \(t^2\equiv1\bmod9\) and get \(c\equiv1\bmod9\). In every case inspect \(j!\bmod9\in\{1,2,6,3,0\}\). These choices also ensure \(9\nmid t\).
* The only coefficient prime \(\ge5\) is 7 when \(m=3\). Of the non-omitted indices, only \(j=6\) can have \(j!\equiv6\bmod7\); then \(D_j=6-720\equiv21\bmod49\), not a residue of \(7t^2\bmod49\). Thus choose \(7\nmid t\).
* At every other \(p\ge5\) the image \(u_m(\mathbb Z/p^2\mathbb Z)^{\times 2}\) has \(p(p-1)/2\) elements. The residues of \(0,1!,\ldots,N!\) occupy at most \(2p-1\) classes mod \(p^2\): the rows \(\ge2p\) are zero, and \(p!, (p+1)!\) coincide if both rows are included (otherwise the count is already \(\le2p-1\)). The same upper bound applies to the targets \(D_j\). Since \(p(p-1)/2>2p-1\), some unit class of \(t\) avoids them all and \(p^2\nmid t\). The imposed class at \(\ell\) was separately verified.

## 3. Finite sieve and intermediate primes

Take \(Z=N^C\) for a sufficiently large fixed constant \(C\ge10\). Write \(t=\ell+\ell^2 a\), with \(a\) ranging over an interval of length \(H_0=H/\ell^2\). At \(p\ne\ell\) this is an invertible affine change of classes mod \(p^2\). Let \(\nu(p)\) be the number of forbidden classes on this parameter modulo \(p^2\). Then \(\nu(p)<p^2\) by the admissibility check, and \(\nu(p)\le5p\) away from \(2,3,7\): a target exactly of valuation one contributes no root, a target zero mod \(p^2\) contributes the single condition \(t\equiv0\bmod p\) of size \(p\) shared by all such targets, and at most \(2p-1\) unit targets each have at most two roots, in addition to the one class for \(p^2\mid t\). For \(p\mid u_m\) the finitely many conditions have already been included as forbidden classes.

By CRT the average counting error at a squarefree divisor \(d\) is \(O(\nu(d))\), where \(\nu(d)=\prod_{p\mid d}\nu(p)\). The dimension-five fundamental lemma of the sieve, [Tao, Notes 4: Some sieve theory, Lemma 17 and Corollary 19](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/), with level \(D_{\rm sieve}=H_0^{2/5}\) and sifting range \(Z\), thus leaves
\[
(1+o(1)) H_0\prod_{\substack{p\le Z\\p\ne\ell}}(1-\nu(p)/p^2)\gg H_0/(\log N)^5
\]
parameters. The dimension-five product bound and lower product estimate follow from Mertens and \(g(p)=\nu(p)/p^2\le5/p\) outside a fixed finite set with \(g(p)<1\). The remainder is \(O(D_{\rm sieve}^2(\log D_{\rm sieve})^4)\) by \(\nu(d)\ll d5^{\omega(d)}\le d\tau_5(d)\) up to a fixed factor and the divisor-sum bound. The sifting parameter \(\log D_{\rm sieve}/\log Z\) tends to infinity.

For any \(p>Z\) dividing some \(D_j\) to order at least two, separately remove the nonunit root condition \(t\equiv0\bmod p\); there are \(O(N^2)\) such primes by the product-size bound. Their cost in the \(a\) interval is \(O(N^2(H_0/Z+1))\) since \(p\ne\ell\). All remaining roots for \(p>Z\) are units for the quadratic values. For \(Z<p\le H_0^{1-\delta}\), their total cost, including \(p^2\mid t\), is
\[
 O(NH_0/Z+N H_0^{1-\delta}).
\]
Choose \(C\) large and fixed, so these errors are \(o(H_0/(\log N)^5)\).

## 4. All remaining large prime squares

Take \(\delta>0\) sufficiently small in terms of \(\eta\). There is no \(p^2\mid t\) with \(p>H_0^{1-\delta}\), since \(t\ll Q^{1/2}\) and \(H_0^{2-2\delta}=Q^{(1/3+\eta)(2-2\delta)-o(1)}\gg Q^{1/2}\), choosing \(\delta\) small.

If a remaining large square occurs in \(u_m t^2-D_j\), write \(u_m t^2-bp^2=D_j\) with \(b=O(Q/H_0^{2-2\delta})\). Then
\[
 (u_m t)^2-u_m b p^2=u_m D_j .
\]
This is a primitive solution in variables \(u_m t,p\): \(p>Z>u_m\), and \(p\mid t\) would be the already removed nonunit square root. The positive \(u_m t\) lies in a dyadic interval; if \(D_j>0\) it exceeds \(\sqrt{u_mD_j}\) because the shifted value is positive. If \(D_j<0\), the Pell argument in Section 1 does not need \(x>\sqrt{|D|}\), because \(x+\sqrt{x^2+|D|}\) has ratio at most \(2\) on any dyadic interval. Applying the bound to all \(b\) (absorbing the bounded \(u_m\)) and all \(j\), even ignoring the progression condition, the number of remaining large hits is
\[
 O\bigl(N\,Q^{1+o(1)} H_0^{-2+2\delta}\bigr)=o(H_0/(\log N)^5).
\]
Here \(H_0=Q^{1/3+\eta-o(1)}\), and \(\delta\) can be chosen so \(QH_0^{-3+2\delta}=Q^{-\Omega_\eta(1)}\). Thus some \(t\) survives the full sieve. The chosen \(\ell\) gives the claimed exterior prime of exact depth two, and \(n!+c\) at the designated row is \(u_m t^2\) itself. For the finitely many small \(N\), choose an exterior \(\ell\) avoiding the \(D_j\) without a range requirement and take \(t\in(T,2T]\) with the same progression as \(T\to\infty\). Use the same finite sieve at \(Z=(\log T)^{10}\) and the large-prime cutoff \((T/\ell^2)^{1-\delta}\), where \(0<\delta<1/4\). The \(D_j\) are fixed and the values are \(O_N(T^2)\), so the final Pell error is \(O_N(T^{2\delta})\), negligible compared with the sieve main term. This proves existence for them as well, and they are absorbed into the constant in the height bound.
