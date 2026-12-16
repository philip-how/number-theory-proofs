# Exact linear and quadratic fibres of the local factorial lift

*AI-assisted proof note, December 2026. These are fibres of a \(p\)-adic interpolation, not a squarefree-values theorem for actual factorials.*

Fix a prime \(p\ge5\) and \(0\le n<p\), and normalize Morita's signed unit factorial by
\[
 G(m)=(-1)^m\prod_{\substack{1\le i\le m\\p\nmid i}}i,
 \qquad
 V_n(t)=G(n+pt)/G(n).
\]
The latter ratio for \(t\ge0\) extends to \(t\in\mathbb Z_p\), takes values in \(1+p\mathbb Z_p\), and \(V_n(0)=1\). This normalization is equivalent to Morita's function at argument \(m+1\), up to a constant sign; see [Morita](https://cir.nii.ac.jp/crid/1390853649532240000) and [Barsky](https://doi.org/10.1017/S030500410005790X) for the underlying function and local analyticity.

Set \(W_p=((p-1)!+1)/p\), \(H_n=\sum_{i=1}^n i^{-1}\), and \(K_n=\sum_{i=1}^n i^{-2}\) in \(\mathbb Z_p\). Also set \(B=-\prod_{n<h\le n+p,\ p\nmid h}h\). We prove:
1. If \(H_n-W_p\not\equiv0\bmod p\), \(\log V_n(t)/p\) is a bijective isometry \(\mathbb Z_p\to\mathbb Z_p\).
2. If \(H_n-W_p\equiv0\bmod p\) and \(K_n\not\equiv0\bmod p\), \(\log V_n(t)/p^2\) is exactly a unit times a square plus a constant, after a bijective isometric change of variable on the full ball. If \(K_n\equiv0\bmod p\) but \((B-1)/p^2\not\equiv0\bmod p\), this normalized function is instead a bijective isometry.
3. Without restrictions on \(H_n\) and \(K_n\), every full \(\mathbb Z_p\)-fibre has at most \(p\) points. There is an integer \(\nu\in[1,p-2]\) such that for precision \(p^k\) with \(k>\nu\), each approximate fibre is contained in at most \(p\) residue classes modulo \(p^{\lceil(k-\nu)/p\rceil}\).

Neither the generic one-point fibre nor the estimates in the critical cases identify whether the genuine factorial index \(t=0\) lies in a particular fibre.

## Expansion on the full residue ball

For \(S_j=\sum_{n<h\le n+p,\ p\nmid h}h^{-j}\) and the power-sum polynomial \(F_j(t)=\sum_{k=0}^{t-1}k^j\), multiplying the shifted blocks and taking the \(p\)-adic logarithm gives
\[
 L(t):=\log V_n(t)
   =t\log B+\sum_{j\ge1}\frac{(-1)^{j+1}p^j S_j}{j} F_j(t).
\tag{1}
\]
This is a restricted power series: writing \(F_j\) in falling factorials gives
\[
 F_j(t)=\sum_{\ell=0}^j {j\brace \ell}
             \frac{t(t-1)\cdots(t-\ell)}{\ell+1}.
\]
Thus the coefficient valuations in the \(j\)-th term of (1) are at least \(j-v_p(j)-\lfloor\log_p(j+1)\rfloor+v_p(S_j)\), which tends to infinity. Formula (1) holds first at nonnegative integers and then on the full residue ball by continuity (or by defining the interpolation as \(\exp L\)).

The residues in the displayed block form all of \(\mathbb F_p^\times\), so \(S_2\equiv0\bmod p\). Writing the shifted block as \(1,\ldots,p-1\) with \(i\le n\) replaced by \(i+p\), we get \(S_1\equiv-pK_n\bmod p^2\): the full reciprocal sum \(\sum_{i=1}^{p-1}i^{-1}\) vanishes modulo \(p^2\) by pairing \(i\) with \(p-i\) and using the vanishing reciprocal-square sum modulo \(p\). Also
\[
 B\equiv1+p(H_n-W_p)\pmod{p^2}.
\]
For \(j\ge3\) the coefficient bound in (1) is at least \(3\) (including \(j=p-1,p\) for \(p=5\)). Hence
\[
 L(t)\equiv t\log B-p^2 K_n\binom{t}{2}\pmod{p^3}
\]
as restricted series, not just as values at integral \(t\). In the noncritical case \(L/p\) reduces to a nonzero linear map modulo \(p\). Any such restricted series is a bijective isometry: after an affine normalization it is \(t+p g(t)\) with \(g\) integral and \(1\)-Lipschitz; the inverse equation is a contraction. This proves the first claim and the linear alternative in the second.

## Exact quadratic critical form

Now assume \(H_n-W_p\equiv0\bmod p\) and \(K_n\not\equiv0\bmod p\). Put \(f=L/p^2\). Its reduction is
\[
 \frac{B-1}{p^2}t-K_n\binom{t}{2}\pmod p,
\]
whose quadratic coefficient is a unit. Its derivative reduces to an affine bijection, so there is a unique critical point \(t_*\in\mathbb Z_p\). Translating the restricted series and dividing its vanishing constant and linear terms gives
\[
 f(t)-f(t_*)=(t-t_*)^2 u(t),\qquad u(t)\equiv-K_n/2\bmod p.
\]
In the restricted power-series ring, \(u(t)/u(t_*)\in1+p\mathbb Z_p\langle t\rangle\) has a square root congruent to \(1\bmod p\), by the binomial series. The change \(w=(t-t_*)\sqrt{u(t)/u(t_*)}\) differs from \(t-t_*\) by \(p\) times a \(1\)-Lipschitz function, so is again a bijective isometry. Therefore \(f(t)=f(t_*)+u(t_*)w^2\) exactly. For example, to count a compatible target modulo \(p^k\), \(k>2\), reduce to \(w^2\equiv s\bmod p^{k-2}\), where \(s\) is the translated target divided by the unit \(u(t_*)\). For precision \(m=k-2\), there are \(p^{\lfloor m/2\rfloor}\) classes of \(w\bmod p^m\) when \(s\equiv0\bmod p^m\); for \(v_p(s)=2d<m\) and square leading unit there are \(2p^d\); otherwise there are none.

## A uniform bound even at degenerate fibres

The coefficient of \(t^p\) in (1) has exact valuation \(p-2\). The term \(j=p-1\) gives \(p^{p-1}S_{p-1}/((p-1)p)\) up to sign, a unit times \(p^{p-2}\), because the leading coefficient of \(F_{p-1}\) is \(1/p\) and \(S_{p-1}\equiv-1\bmod p\). Earlier terms have degree less than \(p\). The \(j=p\) term has all valuations at least \(p-1\) since \(S_p\equiv0\bmod p\); the coefficient bound is at least \(p-1\) for \(j\ge p+1\). This also shows that *all* coefficients above degree \(p\) have valuation at least \(p-1\).

Take \(\nu\) to be the minimum valuation of the nonconstant coefficients of \(L\), so \(1\le\nu\le p-2\). A target compatible with \(p^k\), \(k>\nu\), must belong to \(1+p^\nu\mathbb Z_p\). The reduction of \(p^{-\nu}L\) has some degree \(D\in[1,p]\), unchanged by subtraction of the normalized logarithm of any such target. Weierstrass preparation in \(\mathbb Z_p\langle t\rangle\) expresses that difference as a monic degree-\(D\) polynomial times an analytic unit. Hence at most \(D\) exact roots exist. For an approximate root the sum of its valuations of distances from the \(D\) algebraic roots is at least \(k-\nu\); one distance has valuation at least \((k-\nu)/D\). The intersection of its ball with \(\mathbb Z_p\), if nonempty, lies in one residue class modulo \(p^{\lceil(k-\nu)/D\rceil}\). This yields the stated covering bound. Congruences for \(\log V_n\) agree with congruences for \(V_n\) at positive precision since the \(p\)-adic logarithm is an isometry on the principal units.

## Spacing of degenerate rows

In an interval of \(M_0\le p\) rows inside \(0,\ldots,p-1\), there are \(O(M_0^{2/3}+1)\) critical rows \(H_n=W_p\bmod p\). Indeed consecutive critical rows at distance \(h\) give a zero of \(P_h'\), where \(P_h(X)=\prod_{i=1}^h(X+i)\). There are at most \(h-1\) such starts at each \(h<p\); gaps exceeding \(D_0\) contribute at most \(M_0/D_0\). Sum over \(h\le D_0\) and take \(D_0\asymp M_0^{1/3}\).

Moreover, a pair of rows at gap \(h\) with both \(H_n\) and \(K_n\) equal modulo \(p\) must give a common zero of \(P_h'\) and \(P_h''\), since their denominators are units. For \(h\ge2\) the integer resultant is nonzero by the simple real roots of \(P_h'\) (Rolle's theorem); its logarithmic size is \(O(h^2\log(h+2))\) by the Sylvester determinant and \(\|P_h\|_1=(h+1)!\). For \(h=1\) no equality of \(H_n\) is possible. Thus there is an absolute \(c>0\) for which no pair at positive gap \(h\le c\sqrt{\log p/\log\log p}\) has the same pair \((H_n,K_n)\). This gives, in particular, spacing of the doubly critical rows \(H_n=W_p,\ K_n=0\bmod p\); it does not count isolated actual hits of \(p^2\mid n!+c\).
