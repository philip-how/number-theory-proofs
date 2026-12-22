# The density of the four-factorial class

This proves
\[
 \lim_{X\to\infty}\frac{D_4(X)}X=1-\frac6{\pi^2},
\]
where \(D_4\) is the four-factorial class in Fedir Yudin, [*Square products of factorials and a conjecture of Erdős and Graham*](https://arxiv.org/abs/2610.01899), arXiv:2610.01899v1, 1 October 2026. This answers the \(k=4\) part of Question 8.1 in that paper (and the squarefree \(F(n)=4\) density question discussed immediately before it). The limits for \(k=5,6\) are not settled here. The stronger representation statement below, that all but a zero-density set of squarefree integers admit no four-factorial representation, also addresses the expectation expressed by Erdős and Graham in their original paper, [*On products of factorials*, p. 346 (1976)](https://www.renyi.hu/~p_erdos/1976-25.pdf#page=10), that almost every squarefree integer lies outside \(F_4\).

The proof is unconditional, using the [pointwise short-block theorem answering Yudin Question 8.2](factorial-short-blocks-yudin-question-8-2.md) and the Matomäki–Radziwiłł theorem on short averages of multiplicative functions. The proof was separately checked in AI mathematical reasoning passes; it has not been human peer reviewed or Lean-formalized. This is an adjacent factorial result, not a solution of the fixed-shift Erdős #1102 cases.

## 1. Reformulation

Write \(P_h(t)=\prod_{j=0}^{h-1}(t-j)\), and write \(s(A)\) and \(z(A)\) for the squarefree component and square-root of the square part of a positive integer \(A\), so that \(A=s(A)z(A)^2\). A four-factorial square representation of largest index \(n\) is equivalent to
\[
 P_{\ell_1}(n)P_{\ell_2}(m)=\square,\qquad
 n>n-\ell_1>m>m-\ell_2\ge1 .
 \tag{1}
\]
Thus the two falling-factorial products have the same squarefree component \(D\).

By the pointwise short-block theorem, uniformly over all such representations with \(X\le n\le2X\), both lengths are at most \(L_X=X^{o(1)}\). Here one can take \(L_X\) to be the maximum actual length in this range (or 1 if there is no representation). We will show that all but \(o(X)\) squarefree integers \(n\in[X,2X]\) have no (1).

## 2. The upper length is tight

We first prove tightness of the upper-block length in density: for every \(\epsilon>0\) a fixed \(K\) exists such that
\[
 \limsup_{X\to\infty} X^{-1}
 \#\{n\in[X,2X]:\exists\ (1)\text{ with }\ell_1>K\}<\epsilon .
 \tag{2}
\]
No squarefreeness assumption on \(n\) is needed for (2).

Fix a small constant \(0<\alpha<1/10\). Let \(h=h(X)\to\infty\) with \(h\le\log X\). By the uniform real-multiplicative-function short-interval theorem of [Matomäki–Radziwiłł, Annals of Mathematics 183 (2016), Theorem 1](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf), applied to the completely multiplicative function
\[
 f_X(u)=1_{P^+(u)\le X^{1-\alpha}},
\]
all but \(o_\alpha(X)\) integers \(n\in[X,2X]\) have \(\gg\alpha h\) labels \(u\in[n-h+1,n]\) with a prime factor \(p>X^{1-\alpha}\). The long average is given by the elementary fixed-parameter smooth-number asymptotic (or the Dickman function on \(1\le u\le2\)): the proportion with such a prime exceeds a constant times \(\alpha\). The theorem is uniform over bounded real multiplicative functions; its explicit error tends to zero for any \(h\to\infty\) with \(h\le\log X\) and fixed tolerance chosen small compared to \(\alpha\). The backwards rather than forwards intervals cost only \(O(h)\) boundary choices. Alternatively, the long-average lower bound follows by summing the prime number theorem over cofactors \(a\le X^\alpha/2\); primes above \(\sqrt{2X}\) occur uniquely and the harmonic sum is of order \(\alpha\log X\).

We require additionally that the neighbor \(w=u-1\) has some prime \(q>X^{3\alpha}\) of odd valuation. Call \(w\in[X-h,2X]\) bad if it fails this. Its square part \(z(w)\) exceeds \(X^\alpha\) for only \(O(X^{1-\alpha})\) labels, by summing the number of multiples of \(z^2\) for \(z>X^\alpha\). For other bad labels, \(s(w)\gg X^{1-2\alpha}\) is \(X^{3\alpha}\)-smooth. The total number of bad labels is \(O(\alpha^2X)+o_\alpha(X)\), by the following elementary second moment (so no uniform Dickman tail estimate is required).

For \(Y=X^{3\alpha}\), put
\[
 L_Y(w)=\sum_{q\le Y,\ q\ {\rm prime}} v_q(w)\log q .
\]
Over \(w\le 2X\), its second moment is \(O(X(\log Y)^2)\). Indeed write \(v_q(w)=\sum_{j\ge1}1_{q^j\mid w}\). For distinct primes the cross divisibility count is at most \(2X/(q^j r^k)\), giving a bound by the square of the mean sum \(\sum_{q\le Y}\log q/(q-1)=O(\log Y)\) times \(O(X)\). For a common prime, summing \(q^{-\max(j,k)}\) gives \(O(1/q)\), hence \(O(X\sum_{q\le Y}(\log q)^2/q)=O(X(\log Y)^2)\). A bad \(w\asymp X\) with \(z(w)\le X^\alpha\) satisfies \(L_Y(w)\ge\log s(w)\ge(1-2\alpha)\log X-O(1)\). The second moment proves the claimed count.

Averaging the bad-neighbor counts in the last \(h\) labels and using Markov's inequality, the fraction of endpoints with more than a sufficiently small constant times \(\alpha h\) bad neighbors is \(O(\alpha)+o_\alpha(1)\). Combine with the short-interval large-prime count, and discard the one bottom endpoint to ensure \(w=u-1\) also belongs to the interval. Thus, outside \(O(\alpha X)+o_\alpha(X)\) endpoints, the last \(h\) labels contain adjacent \(w=u-1,u\) with primes
\[
 p\mid u,\quad p>X^{1-\alpha},\qquad q\mid s(w),\quad q>X^{3\alpha}.
\]

Suppose an upper block in (1) has \(\ell_1\ge h\), so it contains this pair. Write \(u=ap\) with \(a\le2X^\alpha\). Since \(p^2>2X\) and both lengths are \(X^{o(1)}\), \(p\) occurs exactly once in the upper block. The square equation forces a unique lower label \(v=tp\) with \(1\le t<a\). The prime \(q\) occurs to an odd valuation in \(w\) and nowhere else in the upper block, again because \(q>\ell_1\). It must divide a lower label \(v'\). But then
\[
 q\mid a v'-t w=a(v'-v)+t .
\]
The right-hand integer is nonzero since \(0<t<a\), and its absolute value is at most \(a\ell_2+t<X^{3\alpha}\) for all large \(X\), a contradiction.

Thus for **every** \(h(X)\to\infty\) with \(h\le\log X\), the upper density of endpoints admitting an upper length at least \(h\) is \(O(\alpha)\) for each fixed small \(\alpha\). Let \(\alpha\downarrow0\); this upper density is zero. To deduce (2), if it failed for some \(\epsilon>0\), choose successively \(K_j\to\infty\) and arbitrarily large \(X_j\to\infty\) with at least \(\epsilon X_j\) endpoints having upper length greater than \(K_j\), and choose a function \(h(X)\to\infty\), \(h\le\log X\), with \(h(X_j)\le K_j\). This contradicts the preceding zero-density result.

## 3. The lower length is tight once the upper length is bounded

An elementary square-part estimate used several times below is
\[
 \log z(P_h(t))\le\sum_{j<h}\log z(t-j)+O(h\log(2h)).
 \tag{3}
\]
For a prime \(q>h\) at most one term is divisible by \(q\), so the individual square parts account for its whole contribution. For \(q\le h\), the excess valuation in \(z(P_h(t))\) over the sum of the individual square parts is half the number of odd valuations rounded down, bounded by \((h/q+1)/2\). Sum the latter times \(\log q\) over such primes to obtain the error in (3). In particular, for any fixed \(h\) and \(\delta>0\), all but \(O_{h,\delta}(X^{1-c_{h,\delta}})\) labels \(t\le2X\) have \(z(P_h(t))\le X^\delta\), for some \(c_{h,\delta}>0\). Indeed outside a power-saving exceptional set every one of the \(h\) labels has \(z(t-j)\le X^{\delta/(2h)}\), by the square-divisor count above, and (3) finishes. The negligible finitely many labels \(t<h\) are omitted.

Fix an upper-length bound \(K\). Outside \(o(X)\) endpoints, for all upper lengths \(\ell_1\le K\) the square part \(x=z(P_{\ell_1}(n))\le X^\delta\), with any fixed sufficiently small \(\delta>0\). For a given lower pair \((m,\ell_2)\), the kernel \(D=s(P_{\ell_2}(m))\) is fixed, and there are at most \(K X^\delta\) such upper endpoints that can match it: for each \(\ell_1\le K\) and positive integer \(x\le X^\delta\), the equation \(P_{\ell_1}(n)=D x^2\) has at most one solution \(n\ge \ell_1\) by monotonicity.

Choose a fixed \(0<\delta_0<1/2\). If \(m<X^{\delta_0}\), the number of these possible upper endpoints, summed over \(\ell_2\le X^{o(1)}\), is at most \(X^{\delta_0+\delta+o(1)}=o(X)\). If \(m\ge X^{\delta_0}\), each term of the lower block is at least \(X^{\delta_0}/2\). For \(\ell_2\) above a sufficiently large constant \(C_K\) depending on \(K,\delta_0\), we have
\[
 \log P_{\ell_2}(m)\ge(\delta_0/2)\ell_2\log X,\qquad
 \log D\le K\log(2X)\le(\delta_0/4)\ell_2\log X .
\]
Hence \(\log z(P_{\ell_2}(m))\ge(\delta_0/8)\ell_2\log X\). Because \(\ell_2\le X^{o(1)}\), the error in (3) is \(o(\ell_2\log X)\). Some lower label then has \(z(m-j)\ge X^{\delta_0/16}\). The number of possible \(m\) with such a label within \(X^{o(1)}\) preceding positions is \(O(X^{1-\delta_0/16+o(1)})\), again from summing over large square divisors. For each \(m\) there are at most \(X^{o(1)}\) choices of length, and each pair gives at most \(KX^\delta\) upper endpoints as before. Taking \(\delta<\delta_0/32\) makes this \(o(X)\).

We conclude that for each fixed \(K\), all but \(o(X)\) endpoints admitting (1) with \(\ell_1\le K\) have both lengths bounded by a fixed constant depending on \(K\). Together with (2), the two lengths are jointly tight.

## 4. Any fixed nontrivial lengths give zero density on squarefree upper endpoints

Fix positive lengths \(a=\ell_1,b=\ell_2\). By the fixed-length consequence of (3), on all but a power-saving exceptional set of upper endpoints \(n\in[X,2X]\) we have \(x=z(P_a(n))\le X^\delta\), for any fixed small \(\delta>0\).

If \(a>b\), then for \(\delta<1/4\) the common kernel \(D\gg X^{a-2\delta}\) exceeds \(P_b(m)\le(2X)^b\), impossible.

If \(a<b\), choose a fixed small \(\delta'>0\) with \(a+2\delta'<b\). Unless \(m\) lies in its power-saving exceptional set, \(y=z(P_b(m))\le X^{\delta'}\). The equation \(P_b(m)=D y^2\le (2X)^a X^{2\delta'}\) then gives \(m\ll X^{(a+2\delta')/b}\). For each lower \(m\), at most \(X^\delta\) typical \(n\) can share its kernel, by monotonicity as above. Summing over the bounded lower range, and separately over the power-saving exceptional set for \(y\), gives \(o(X)\) after choosing \(\delta\) sufficiently small compared to these fixed savings.

It remains to treat \(a=b=h\). If \(h=1\) and \(n\) is squarefree, \(nm\) square would imply \(n\mid m\), impossible for \(m<n\). For fixed \(h\ge2\), put
\[
 U=n-(h-1)/2,\quad V=m-(h-1)/2,\qquad
 F_h(Z)=\prod_{j=0}^{h-1}\left(Z+(h-1)/2-j\right).
\]
The polynomial \(F_h\) is monic with zero coefficient of \(Z^{h-1}\) and a nonzero coefficient of \(Z^{h-2}\), namely minus half the sum of squares of its centered roots.

The square condition is \(y^2 F_h(U)=x^2 F_h(V)\). Since \(m<n\) we have \(y<x\le X^\delta\), and \(V\gg_h X^{1-2\delta/h}\) by the size of \(F_h(U)\) and \(y\ge1\). From \(F_h(Z)=Z^h(1+O_h(Z^{-2}))\) we obtain
\[
 \left|\frac{V}{U}-\left(\frac yx\right)^{2/h}\right|
 \ll_h \frac1{UV}
 \ll_h X^{-2+2\delta/h}.
\]
For each fixed positive integer pair \(x,y\), all candidate rational ratios \(\lambda=V/U\) have denominators at most \(4X\), so distinct choices are separated by at least \(1/(16X^2)\). Thus there are \(O_h(X^{2\delta/h})\) possible ratios. For each such ratio \(0<\lambda<1\), the equation
\[
 y^2 F_h(U)-x^2 F_h(\lambda U)=0
\]
has at most \(h\) roots: if it were identically zero, comparison of coefficients of \(U^h\) and \(U^{h-2}\) would force \(\lambda^2=1\), a contradiction. Summing over \(x,y\le X^\delta\) gives \(O_h(X^{2\delta+2\delta/h})=o(X)\) for small fixed \(\delta\). The atypical upper endpoints are already \(o(X)\). This handles all fixed equal lengths \(h\ge2\), odd or even.

## 5. Density conclusion

For any target exceptional proportion, joint tightness from §§2–3 reduces all but that proportion of endpoints in (1) to finitely many fixed length pairs. Section 4 shows that these pairs yield \(o(X)\) squarefree upper labels. Letting the exceptional proportion tend to zero gives
\[
 \#\{n\in[X,2X]:n\text{ squarefree and admits a four-factorial representation}\}=o(X).
\]
Dyadic subdivision gives the analogous count up to \(X\).

For non-squarefree nonsquare \(n\), write \(n=d t^2\) with \(d=s(n)\ge2\), \(t\ge2\). Then
\[
 n!(n-1)!d!(d-1)!=nd\,((n-1)!(d-1)!)^2
\]
is a square using four distinct positive factorials, so \(F(n)\le4\). The two-factorial class is the squares (by Erdős–Selfridge), and the three-factorial class is \(o(X)\) by Yudin's Theorem 1.1. Consequently, up to a density-zero exception, \(F(n)=4\) holds exactly at the non-squarefree integers. The classical squarefree density \(6/\pi^2\) now yields the stated limit for \(D_4(X)/X\).
