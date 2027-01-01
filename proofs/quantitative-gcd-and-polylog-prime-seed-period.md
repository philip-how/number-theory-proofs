# Quantitative gcd exceptions and a polylogarithmic true prime-seed period cutoff

31 December 2026. This strengthens the previously unconditional diagonal period exclusion on prime-seed grids: one may take any fixed exponent below \(1/4\) of the logarithm, discarding only \(L^{o(1)}\) auxiliary primes. The proof uses the named quantitative Subspace Theorem of Evertse–Ferretti, with an elementary monomial-vector construction and explicit control on the number (not locations) of exceptional exponents. It is not an effective uniform-in-every-auxiliary bound and does not settle fixed-shift squarefreeness.

## 1. A quantitative form of the classical gcd statement

Fix multiplicatively independent positive integers \(A,B>1\). Put \(G_N=\gcd(A^N-1,B^N-1)\). For every sufficiently small \(0<\tau<1\),
\[
 \boxed{\quad
 \#\{N\ge1:\log G_N\ge \tau N\}
       \le \exp\!\left(O_{A,B}(\tau^{-2}\log(2/\tau))\right).
 \quad} \tag{1}
\]
Only cardinality is bounded; we do not assert any effective largest exceptional exponent. The ordinary classical Bugeaud–Corvaja–Zannier theorem gives finiteness; the following argument obtains the quantitative cardinality bound needed here.

Let \(C=\log(AB)\), \(m=\lceil2C/\tau\rceil+1\), \(r=(m+1)^2-1\). At a candidate exponent \(N\), write \(X=A^N,Y=B^N,G=G_N\), and form the vector of \(r\) integers
\[
 x_{ij}=(X^iY^j-1)/G,\qquad 0\le i,j\le m,\quad (i,j)\ne(0,0).
\]
Put \(x_{00}=0\) as a notational convention. The vector is primitive since \(x_{10},x_{01}\) have gcd one. Denote by \(H(x)\) its usual projective height (for this primitive integer vector, the maximum absolute coordinate). With \(S\) the real place and all primes dividing \(AB\), use as real linear forms its \(r\) coordinate functions, and at each finite \(p\in S\) use the \(r\) forms \(x_{ij}-x_{mm}\), now indexed by \((i,j)\ne(m,m)\), including the form \(-x_{mm}\) for \((0,0)\). Each finite-place system is unimodular: \(-x_{mm}\) and the remaining differences recover every coordinate integrally. All forms have coefficients in \(\{0,\pm1\}\), inhomogeneous height 1, degree 1, and determinant absolute value 1 at every place.

At the real place the product is at most \(G^{-r}\prod_{(i,j)\ne(0,0)}X^iY^j\). At \(p\mid AB\), \(p\nmid G\) since at least one of \(A^N-1,B^N-1\) is a unit at \(p\). The corresponding differences have absolute value
\[
 |(X^iY^j-X^mY^m)/G|_p\le |X^iY^j|_p,
\]
since \(i,j\le m\). Thus their product over all these finite places cancels the Archimedean monomial products except the maximum monomial \(X^mY^m\): the omitted index was \((0,0)\) at infinity and \((m,m)\) at finite places. Using that every monomial is an \(S\)-unit gives
\[
 \prod_{v\in S}\prod_{i=1}^r |L_i^{(v)}(x)|_v
               \le (AB)^{mN}G^{-r}.
\]
If \(\log G\ge\tau N\), then \(r\tau\ge2mC\) by the choice of \(m\). The right side is at most \(e^{-mCN}\le H(x)^{-1}\), since \(H(x)\le e^{mCN}\). In particular
\[
 \prod_{v\in S}\prod_{i=1}^r\frac{|L_i^{(v)}(x)|_v}{\|x\|_v}
                         \le H(x)^{-r-1}. \tag{2}
\]
Here all finite vector max norms equal one because of primitivity, so the denominator product is \(H(x)^r\).

For precision about the named quantitative input, use Evertse and Ferretti, *A further improvement of the Quantitative Subspace Theorem*, Annals of Mathematics 177 (2013), 513–590, [doi:10.4007/annals.2013.177.2.4](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf), Theorem 3.1, formulas (3.1)–(3.10) on pp. 523–524. The theorem treats linear forms with a normalized system of inequalities and bounds the number of exceptional subspaces. We spell out a discretization to use that exact theorem rather than an unspecified product-inequality variant.

Let \(s=|S|\). Each normalized local ratio in (2) is at most 1, since at infinity it is a coordinate ratio and at finite places the ultrametric inequality bounds the differences by the max norm. None of the actual forms vanish because all monomials are distinct positive real values at \(N\ge1\) (multiplicative independence). Write the \(rs\) log ratios divided by \(\log H(x)\) as \(b_{iv}\le0\), with sum at most \(-r-1\), at all \(H(x)>1\). Cap them below by \(-(r+2)\). If any is capped the resulting sum is at most \(-r-2\); otherwise it remains at most \(-r-1\). Round each upward to the grid step \(1/(4rs)\), obtaining a sum at most \(-r-3/4\). Increase grid entries, never above 0, until the sum is exactly \(-r-1/2\); this is possible because the target is a grid multiple. The resulting \(d_{iv}\) satisfy \(b_{iv}\le d_{iv}\le0\) and the exact sum required by Theorem 3.1 with its \(\varepsilon=1/2\). The number of possible grids is at most
\[
                    (1+4rs(r+2))^{rs}=\exp(O_s(r\log r)).
\]
For a fixed grid, all the Galois suprema in the quoted theorem are trivial over \(\mathbb Q\), determinant constants \(A_v=1\), linear form height \(H^*=1\), coefficient field degree \(D=1\), and the number \(R\) of distinct forms is at most \(2r\) (coordinate and difference systems). Thus for \(H(x)\ge r^{2r}\), Theorem 3.1 bounds the number of proper rational subspaces by its expression (3.10), namely
\[
 10^9\,2^{2r}r^{14}(1/2)^{-3}
   \log(3(1/2)^{-1}R)\log((1/2)^{-1}\log(3R))
                      =\exp(O(r\log r)).
\]
Multiple grids still give at most \(\exp(O_s(r\log r))\) subspaces.

A proper subspace has a nonzero rational linear relation in the coordinates. Multiplying by \(G\), this gives a nonzero exponential polynomial
\[
             \sum_{(i,j)\ne(0,0)}h_{ij}(A^iB^j)^N
                          -\sum h_{ij}=0.
\]
Its bases including 1 are positive and pairwise distinct, by multiplicative independence. A nonzero combination of at most \(r+1\) distinct positive exponential bases has at most \(r\) distinct real zeros: divide by the smallest occurring exponential base and apply Rolle's theorem inductively to the derivative. Thus each subspace contains at most \(r\) exponent indices, even though its coefficients need not be effectively located.

Small heights give only \(O_{A,B}(m\log m)\) indices: the maximum coordinate \(x_{mm}=(e^{mCN}-1)/G\) is at least \(\tfrac12 e^{(mC-\min(\log A,\log B))N}\ge\tfrac12 e^{mCN/2}\), using \(G\le \min(X,Y)\). The threshold \(r^{2r}\) therefore forces \(N=O_{A,B}(m\log m)\). Combining both ranges gives (1), since \(r=O_{A,B}(\tau^{-2})\). This proof requires only the named quantitative Subspace Theorem, not an effective version of the classical gcd theorem or any unproved zero estimate.

## 2. Explicit-rate period exclusion on actual prime grids

Retain the previous prime-seed grid with fixed coprime \(a\ge2,\ |c|>1\) multiplicatively independent, primes \(n\in[L/2,L]\), ordinary-to-\(a\) auxiliaries \(\ell\in[L,4L]\), and sources \(q\ne\ell\) of \(\Phi_{2\ell}(a^n,c)\). Fix any \(0<\theta<1/4\), choose \(2\theta<\eta<1/2\), and put
\[
             T=\lfloor(\log L)^\theta\rfloor,\qquad
             \tau=(\log L)^{-\eta}.
\]
Apply (1) with \(A=a,B=|c|^2\). The number of exponents exceptional at parameter \(\tau\) is at most
\[
        \exp(O_{a,c}((\log L)^{2\eta}\log\log L))=L^{o(1)}.
\]
Discard every auxiliary for which any exponent \(N=\ell e\) with \(1\le e\le T\) is exceptional. At most \(L^{o(1)}\) auxiliary primes are discarded: such an \(N\) has \(\ell\) as its largest prime factor because \(e<T<L\le\ell\). On every remaining auxiliary, all the gcd bounds for \(e\le T\) are good.

As before, a low-residue source has \(v_\ell(q-1)=1\) and \(d=\operatorname{ord}_q(a)=\ell^b e,\ b=0,1,\ \ell\nmid e\). In the c-only case \(b=0,\ e\le T\), \(q\mid a^e-1\), impossible for large \(L\) since \(a^T=L^{o(1)}<\ell<q\). In the selected case \(b=1,\ e\le T\), the actual contact implies \(q\mid\gcd(a^{\ell e}-1,|c|^{2\ell e}-1)\). Consequently the total low-period inventory \(B_\ell\), over the entire integer prefix, satisfies
\[
 B_\ell\le\sum_{e=1}^T \frac{\tau\ell e}{\log(\ell+1)}
       \ll \tau T^2 L/\log L=o(L/\log L)
\]
uniformly on all remaining auxiliaries.

One improvement over the fixed-\(H\) partition proof is to count valuation anomalies on the **whole** prefix rather than once per residue progression. For each counted selected \(q\), the possible norm contacts are all \(n\) in one class modulo \(e\), with a single hole class modulo \(\ell\). In the length-\(L\le\ell\) prefix the latter excludes at most one position. For any distinct active \(n,n'\) in that \(e\)-class, the difference of their ratio \(\ell\)-th powers has exact \(q\)-adic valuation \(v_q(a^d-1)\): indeed \(d=\ell e\mid\ell(n-n')\), and no factor \(q\) divides the multiplier since \(q>\ell\ge L>|n-n'|\), also \(q\nmid d\). LTE gives the assertion. Therefore their actual norm valuations are constant until at most one exceptional position, since if any valuation is less than this difference depth all are equal, and otherwise at most one is larger. The argument covers arbitrary actual depths and the possible case of fewer than two active positions by choosing their observed baseline. Thus the weighted low-residue contribution of the entire period-\(\le T\) inventory is a sum of constant multiples of residue indicators modulo \(e\), with at most \(2B_\ell\) exceptional positions globally. In particular the baseline is periodic modulo
\[
                       H=\operatorname{lcm}(1,\ldots,T)
                             \le T^T=L^{o(1)}.
\]

On each residue progression \(n=r+Hj\) in the prefix the periodic baseline is constant. The elementary norm identity target has nonzero affine coefficient \(\beta_\ell(a)H\), since \(\ell\) is ordinary and \(H<\ell\). Its constant-matching bound is at most \(2+\sqrt{2\ell}\) per progression, by the same affine-exponential pair-difference proof, including the singular case. Hence the number of positions that can avoid a genuinely nonzero low-residue source with \(e>T\) is at most
\[
                    2B_\ell+H(2+\sqrt{2\ell})=o(L/\log L).
\]
This integer-prefix exception bound implies that almost all actual prime seeds have a required source with \(e>(\log L)^\theta\) up to the floor convention, for all but \(L^{o(1)}\) ordinary auxiliary primes. With base 2, the verified named Ogarko ordinary positive-density theorem shows that the discarded auxiliaries are negligible in the aggregate.

The separate exact two-color capacity theorem now applies to these selected incidences. For monochromatic sources with \(e>T\), Brun–Titchmarsh and \(\varphi(e)\ge\sqrt{e/2}\) give maximum prime-seed occurrence \(O(L/((\log L)\sqrt T)+\sqrt L)\); multi-color sources have at most two occurrences. Thus there is also a source-union lower bound \(\gg (L/\log L)\sqrt T\) at logarithmic height \(O(L^2)\) when ordinary auxiliary supply has positive density. The important advance is a quantitative growing period cutoff and only \(L^{o(1)}\) lost auxiliaries, not a claimed upper restriction on the unrestricted source bank. No original fixed-shift squarefree theorem follows.
