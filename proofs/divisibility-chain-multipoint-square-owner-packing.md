# Multipoint determinant packing at lower square-owner heights along actual divisibility chains

AI-assisted partial result, 29 December 2026. This complements [the high two-point packing hierarchy](divisibility-chain-square-owner-two-point-packing.md), whose base threshold is the fixed logarithmic owner height \(1/4\) and whose higher levels give stronger packing near the root. Here a higher-dimensional elementary divided-difference determinant gives a nontrivial width at **every fixed positive logarithmic owner height**, and even at certain subpower heights. The only inputs are actual square divisibilities and a genuine divisibility chain. No statement about arbitrary isolated owners or fixed-shift squarefree infinitude is made.

## 1. Exact integer determinant

Fix a nonzero integer \(c\). Take a finite increasing list of positive integer row values \(F_1<\cdots<F_N=F_*\), each dividing the next, with \(F_1>|c|\). A prime \(p\) is an actual square owner if \(p^2\mid F_i+c\) at some row in this list. Put \(K=F_*/F_1\). Let \(h\ge2\) be an integer, possibly growing, and \(P\ge2\), \(0<W\le P\) be positive real numbers. Write \(M=h(h-1)/2\), \(M'=(h-1)(h-2)/2\).

Suppose \(h\) distinct primes \(p_1,\ldots,p_h\) in \([P,P+W]\) are actual owners; choose an associated actual row \(F_{i_j}\) for each. Different primes may be at the same row. Transfer each true cofactor to the common actual parent:
\[
 Q_j=\frac{F_*}{F_{i_j}}\frac{F_{i_j}+c}{p_j^2}
     =\frac{F_*+c F_*/F_{i_j}}{p_j^2}\in\mathbb Z_{>0}.
\]
Order the primes increasingly for now. The determinant
\[
 \mathcal D=\det\big[(1,p_j,p_j^2,\ldots,p_j^{h-2},Q_j)\big]_{j=1}^h
 \ \in\mathbb Z
\]
is exactly the Vandermonde product \(V=\prod_{i<j}(p_j-p_i)\) times the highest divided difference of the last column:
\[
 \frac{\mathcal D}{V}
 =F_*\sum_{j=1}^h
    \frac{p_j^{-2}}{\prod_{i\ne j}(p_j-p_i)}
 +c\sum_{j=1}^h \frac{(F_*/F_{i_j}) p_j^{-2}}
                             {\prod_{i\ne j}(p_j-p_i)} .       \tag{1}
\]
In particular the denominator is cleared by one common chain parent, not by a product of row denominators. This integrality is important for growing blocks.

The exact reciprocal divided difference is
\[
 \sum_{j=1}^h \frac{p_j^{-2}}{\prod_{i\ne j}(p_j-p_i)}
 =(-1)^{h-1}\frac{\sum_{j=1}^h p_j^{-1}}{\prod_{j=1}^h p_j}.     \tag{2}
\]
Indeed the divided difference of \(1/(p_j-z)\) is \((-1)^{h-1}/\prod_j(p_j-z)\), by elementary partial fractions; differentiate in \(z\) at zero. Since distinct integer primes satisfy \(|p_j-p_i|\ge|j-i|\), the magnitude of the second sum in (1), including \(c\), is at most
\[
 \frac{|c|K}{P^2}\sum_{j=1}^h\frac1{(j-1)!(h-j)!}
 =\frac{|c|K\,2^{h-1}}{(h-1)!P^2}.                            \tag{3}
\]
The first term in (1) has magnitude between \(hF_*/(2P)^{h+1}\) and \(hF_*/P^{h+1}\), as \(W\le P\). In particular, under the explicit conditions
\[
 F_1\ge 2^{2h+1}(|c|+1) P^{h-1},\qquad
 W^M\le \frac{P^{h+1}}{2hF_*},                               \tag{4}
\]
the error (3) is at most half the first term (use \(F_*=KF_1\)). Thus (1) is nonzero, while
\[
 0<|\mathcal D|
 \le W^M\,\frac{3hF_*}{2P^{h+1}}\le\frac34 .
\]
This contradicts the integer determinant.

**Multipoint packing theorem.** Under (4) every interval \([P,P+W]\) contains at most \(h-1\) distinct genuine owner primes across the entire chain. It does not matter whether the assignation of primes to actual rows follows prime order, and multiple primes in one row have not been forbidden. When \(P>|c|\) and \(K\le P^2\), the same prime cannot own two distinct rows: subtraction would give \(p^2\mid c(F_j/F_i-1)\), with \(0<F_j/F_i-1<K\le P^2\le p^2\). Hence in that range this also bounds the number of distinct actual rows with such an owner.

One may replace the constant in the first condition of (4) by the sharper value from (3); the displayed conservative version is uniform and sufficient below.

## 2. Every fixed positive power height, including linearly growing blocks

Take parameters \(P=F_1^{\alpha+o(1)}\), \(\log K\le(\lambda+o(1))\log F_1\), with fixed \(0<\alpha\le1/2\), \(\lambda\ge0\), and let \(h\ge2\) be any fixed integer with
\[
 \alpha(h-1)<1,\qquad 1+\lambda<\alpha(h+1).
\]
For any fixed
\[
 0<\beta<\min\!\left(\alpha,\frac{\alpha(h+1)-1-\lambda}{M}\right),
                                                                    \tag{5}
\]
the width \(W=F_1^\beta\) satisfies (4) eventually. Also \(\lambda<2\alpha\) by the two strict inequalities, so the actual owner count equals or exceeds the count of distinct owner rows. In particular each such corridor contains at most \(h-1\) actual owner primes and at most \(h-1\) actual rows.

For every fixed \(0<\alpha\le1/2\), taking \(h=\lfloor1/\alpha\rfloor\) gives \(h\ge2\) and both strict inequalities with \(\lambda=0\); it permits any sufficiently small positive \(\lambda\) as well. For \(\alpha\le1/4\) the resulting positive-power corridor is outside the base threshold of the earlier two-point hierarchy. At high heights that earlier hierarchy can be sharper, so no uniform improvement is claimed there.

For an actual factorial block \(n_0\le n\le n_0+H\) one may take \(F_1=n_0!\) and \(F_*=(n_0+H)!\), including or omitting intermediate rows. If \(H\le\gamma n_0\) for fixed \(\gamma\), Stirling implies \(\log K/\log F_1\le\gamma+o(1)\); thus (5) permits blocks with a positive fraction of the starting index whenever \(\gamma<\alpha(h+1)-1\). For dyadic rows \(2^n+c\), the corresponding bound is exact \(\log K/\log F_1=H/n_0\). The theorem does not treat an arbitrary family of unrelated row values as a divisibility chain.

## 3. Growing determinant dimension and subpower owner heights

There is also a uniform consequence with growing \(h\). Put \(L=\log F_1,\ \ell=\log P\), and assume as \(L\to\infty\) that
\[
 \ell=o(L),\qquad \frac{\ell^3}{L^2\log L}\longrightarrow\infty,\qquad
 \log K\le\ell/4.                                             \tag{6}
\]
In particular \(P=\exp(\ell)\) may have subpower height in \(F_1\), with \(\ell\) just above \(L^{2/3}(\log L)^{1/3}\).

Choose \(h\) as a nearest integer to \(L/\ell\); for large \(L\), \(h\ge2\), \(h\sim L/\ell\), and
\[
 (h-1)\ell\le L-\ell/2,\qquad (h+1)\ell\ge L+\ell/2.
\]
The assumption implies \(\ell/h\to\infty\), so
\(\log(2^{2h+1}(|c|+1))=O_c(h)=o(\ell)\) and the first condition of (4) holds. For example choose
\[
                W=\exp\!\left(\frac{\ell^3}{8L^2}\right).    \tag{7}
\]
Then \(W\le P\) and \(M\log W=(1+o(1))\ell/16\), whereas
\[
  \log\!\left(\frac{P^{h+1}}{2hF_*}\right)
      =(h+1)\ell-L-\log K-\log(2h)
      \ge\ell/4-o(\ell).
\]
This proves the second condition of (4). Therefore the interval contains at most \(h-1=O(L/\ell)\) genuine owner primes, or actual owner rows since \(\log K<2\ell\). The width (7) grows faster than any fixed power of \(L\) by (6), so this is a genuinely nontrivial packing bound, not just a width smaller than the number of possible integers. It still does not reach unrestricted polynomial-height primes.

For example in a factorial block the boundary \(\log K\le\ell/4\) allows a block of length roughly \(\ell/(4\log n_0)\); to avoid endpoint constants one can take any smaller fixed fraction, since (6) has \(\ell=o(L)\) and thus the block is \(o(n_0)\). In a dyadic block the same condition is \(H\log 2\le\ell/4\).

## 4. Exact last-transfer obstruction when the determinant vanishes

The actual chain also gives an independent structure theorem without the lower bound on \(F_1/P^{h-1}\) in (4). In the same notation, suppose merely that
\[
 \frac{hF_*W^M}{P^{h+1}}
       +\frac{h|c| K W^{M'}}{P^2}<1.                          \tag{8}
\]
Indeed (1)–(2) bound the main determinant magnitude by the first term. Expand the error determinant along its last column. The corresponding \((h-1)\)-point Vandermonde minors have magnitude at most \(W^{M'}\). This bounds the error by the second term, regardless of whether it dominates the main term. Thus every such integer determinant is zero.

Choose \(h\) owners on **distinct actual rows** in chronological order \(F_{i_1}<\cdots<F_{i_h}\). Use the last chosen row as their actual common parent (rather than \(F_*\)); it only decreases the upper bounds in (8). Set \(R=F_{i_h}/F_{i_{h-1}}>1\). Every transferred cofactor of an earlier row is divisible by \(R\), since it is an integer cofactor multiplied by a parent ratio divisible by \(R\). The last cofactor satisfies \(p_h^2Q_h=F_{i_h}+c\equiv c\pmod R\). Expanding the zero determinant modulo \(R\) along its last column gives the exact divisibility
\[
 R\mid c\prod_{1\le u<v<h}(p_v-p_u) ,
 \qquad
 R\le |c|W^{M'}.                                               \tag{9}
\]
The Vandermonde product is nonzero because the primes are distinct; its sign does not matter in chronological order. No coprimality with the transfer ratio is needed: earlier cofactors are already integers before transfer, and multiplying the final congruence by \(p_h^2\) suffices. Only the distinctness of chosen primes and rows is needed.

In particular, when \(P>|c|\), \(K\le P^2\), the no-repeat argument after (4) applies under (8) as well. If the corridor then has at least \(h\) actual owner rows, retain its first \(h-1\) distinct such rows, and compare with every later one using (9). All rows other than the first \(h-2\) must lie between the \((h-1)\)-st such row and a parent ratio at most \(|c|W^{M'}\) above it. For \(W\ge1\), this bounds the total number of actual factorial owner rows in the corridor by
\[
 h-1+\frac{\log |c|+M'\log W}{\log(n_0+1)}                    \tag{10}
\]
(with integer rounding down), and the analogous dyadic bound replaces \(\log(n_0+1)\) by \(\log 2\). If \(|c|W^{M'}<1\), there cannot have been \(h\) rows to start with. This is a restriction on chronological spread, rather than the strict \(h-1\) prime count in (4).

For instance, (8) can be imposed without the lower-height restriction in (4) for \(P=F_1^{\alpha+o(1)}\), \(\log K=(\lambda+o(1))\log F_1\) with \(\lambda<2\alpha\): choose an integer \(h\) sufficiently large that \(\alpha(h+1)>1+\lambda\), then take any sufficiently small fixed \(\beta>0\) so that \(M\beta<\alpha(h+1)-1-\lambda\), \(M'\beta<2\alpha-\lambda\), and \(\beta<\alpha\), and put \(W=F_1^\beta\). If \(M'=0\) the latter inequality follows simply from \(\lambda<2\alpha\). This version constrains the chronological concentration of the actual owners on these wider blocks, without claiming the same strict prime cardinality.

The contrast between (4) and (8)–(9) is that the former proves the determinant nonzero by exact rational interpolation; the latter uses exact divisibility by the last transfer to extract arithmetic information even when it is zero. Neither forces any particular owner into a sufficiently thin corridor, and a scattered selection of isolated owner primes on all rows is compatible with the results. The fixed-shift squarefree-infinitude question remains open.


## 5. Higher genuine contact depths and a growing-depth corridor improvement

The same proof works when the chosen primes all have actual depth at least an integer \(e\ge2\), not necessarily fixed. Take \(Q_j=(F_*+cF_*/F_{i_j})/p_j^e\), an integer by the actual depth-\(e\) hypothesis. Put
\[
 B=\binom{h+e-2}{e-1}.
\]
Differentiating the reciprocal partial-fraction identity \(e-1\) times and dividing by \((e-1)!\) gives
\[
 \sum_{j=1}^h \frac{p_j^{-e}}{\prod_{i\ne j}(p_j-p_i)}
 = \frac{(-1)^{h-1}}{\prod_j p_j}
     \sum_{\substack{\nu_1,\ldots,\nu_h\ge0\\
                     \nu_1+\cdots+\nu_h=e-1}}
                  \prod_j p_j^{-\nu_j}.
\]
There are exactly \(B\) positive monomials in this sum. The main term in (1) therefore has absolute value between \(F_* B/(2P)^{h+e-1}\) and \(F_* B/P^{h+e-1}\). The error is at most \(|c|K\,2^{h-1}/[(h-1)!P^e]\), so its ratio to the main term is bounded by
\[
       \frac{|c|\,2^{2h+e-2}}{(h-1)!\,B}\,
                           \frac{P^{h-1}}{F_1}.
\]
In particular the following explicit conditions force \(0<|\mathcal D|<1\), impossible:
\[
 F_1\ge2^{2h+e}(|c|+1)P^{h-1},
       \qquad
 W^M\le\frac{P^{h+e-1}}{2B F_*},\qquad W\le P.               \tag{11}
\]
Thus there are at most \(h-1\) distinct actual depth-\(e\) owners in the interval. When \(P>|c|\), \(K\le P^e\), no such owner can repeat at two rows, by the same subtraction as in Section 1 with \(p^e\) in place of \(p^2\).

For fixed \(e\) this already improves the allowable corridor width and block span at higher actual depths: instead of \(\alpha(h+1)\) in (5) use \(\alpha(h+e-1)\), retaining the strict lower-side bound \(\alpha(h-1)<1\); and the resulting restriction on the block span ensures \(\lambda<e\alpha\), as needed for the no-repeat claim. In particular actual depth-\(e\) owners near their root scale can use smaller determinant dimensions than the square-depth argument.

For growing depths there is also a useful subpower refinement. Put \(L=\log F_1,\ \ell=\log P\) as in Section 3, and now assume
\[
 \ell=o(L),\qquad \ell^2/L\longrightarrow\infty,\qquad
 \frac{e\ell^3}{L^2\log L}\longrightarrow\infty,\qquad
 \log K\le\ell/4.
\]
If any actual depth-\(e\) owner exists in the interval, \(P^e\le F_*+|c|\), so \(e\le L/\ell+O(1)\); if none exists the packing assertion is immediate. Choose \(h\) nearest to \(L/\ell\), as before. Then \(h\sim L/\ell\), \(e=O(h)\), and \(\log(2^{2h+e}(|c|+1))=O_c(h)=o(\ell)\), establishing the first condition in (11). Also \(\log(2B)=O(h+e)=o(\ell)\). The second margin obeys
\[
 (h+e-1)\ell-L-\log K-\log(2B)
   \ge(e-3/2)\ell-\ell/4-o(\ell)
   \ge e\ell/16
\]
eventually for every \(e\ge2\). We may therefore take
\[
              W=\exp\!\left(\frac{e\ell^3}{64L^2}\right).
\]
In fact \(M\log W=(1+o(1))e\ell/128\), below the available margin, and \(W\le P\) since \(e=O(L/\ell)\), \(\ell=o(L)\). This gives at most \(h-1=O(L/\ell)\) actual depth-\(e\) primes (and actual rows). The third assumption ensures that this width grows faster than any fixed power of \(L\).

At the near-maximal growing-depth scale \(e\asymp L/\ell\) the nontrivial width condition reduces to \(\ell^2/(L\log L)\to\infty\), rather than \(\ell^3/(L^2\log L)\to\infty\) for fixed \(e\). This is an additional actual high-depth packing bound, not a means of assuming arbitrary square owners have growing depth.
