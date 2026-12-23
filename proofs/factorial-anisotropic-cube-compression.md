# Full principal correction at optimized rational height beyond the proportional factorial band

*AI-assisted partial result, 23 December 2026. This note proves actual rational congruence compression, not exclusion of an arbitrary prime-square owner or a fixed-shift squarefree infinitude theorem.*

The [previous rational lift-compression note](factorial-genuine-rational-lift-compression.md) proves a smooth rational compression with a first principal correction and an optimized archimedean height bound for \(p=n^{\kappa+o(1)}\), \(\kappa<2\). It also cancels the complete correction through cube depth in the narrower proportional band \(n>(1/2+\epsilon)p\), using two centered inverse choices. Here two genuine rational approximants with determinant \(p\), in an anisotropic lattice box, provide the same cancellation in the larger band \(n\ge p^{2/3+\epsilon}\), without sacrificing the earlier optimized height exponent. No distribution theorem for inverses of primes is needed.

## 1. Result

Fix \(\epsilon>0\) and \(\eta>0\). Let \(p\to\infty\) be prime and \(p^{2/3+\epsilon}\le n<p\) an integer. Choose a real parameter \(B\) with
\[
 \sqrt p\le B\le n^{1-\eta},\qquad R=p/B.
\]
The statement is vacuous if this interval is empty. Define \(T=\exp(\log p/\sqrt{\log\log p})=p^{o(1)}\), \(D=\lceil4BT\rceil\) and \(E=\lceil4RT\rceil\). For all sufficiently large \(p\) there is a signed nonzero rational number \(U\), both of whose numerator and denominator are \(D\)-smooth and prime to \(p\), such that
\[
 U\equiv n!\pmod{p^3}. \tag{1}
\]
Moreover
\[
 \begin{split}
 \log|\operatorname{num} U|&\le
   \sum_{\ell\le D}v_\ell(n!)\log\ell
     +(\log E)\sum_{D<\ell\le n}v_\ell(n!),\\
 \log\operatorname{den} U&\le
   (\log D)\sum_{D<\ell\le n}v_\ell(n!),
 \end{split} \tag{2}
\]
where \(\ell\) ranges over primes. Congruences of rationals here and below are in the \(p\)-local ring, which is legitimate because all denominators are \(p\)-units.

In particular suppose \(\log p/\log n\to\kappa\in[1,3/2)\), and take any fixed \(\gamma\) with \(\kappa/2<\gamma<1\), \(B=n^\gamma\). Then, for the usual rational height \(H(U)=\max(|\operatorname{num}U|,\operatorname{den}U)\),
\[
 \log H(U)\le
 \bigl[\gamma+(\kappa-\gamma)\log(1/\gamma)+o(1)\bigr]\,n\log n. \tag{3}
\]
The coefficient has the same optimum as the first-correction theorem, attained at the unique \(\gamma_\kappa\in(\kappa/2,1)\) with
\[
 \gamma_\kappa(2+\log\gamma_\kappa)=\kappa.
\]
For \(\kappa=1\), the value is about \(0.800654\), at \(\gamma_1\approx0.642201\). Thus exact cube-depth compression holds at that optimized exponent even when \(p\) and \(n\) are merely logarithmically comparable, and equally for every fixed \(\kappa<3/2\). The output depends on actual \(n,p\) and chosen approximants, not a hypothetical residue model.

## 2. Two actual lattice approximants for many distinct prime labels

For a prime \(\ell<p\) put
\[
 \Lambda_\ell=\{(k,r)\in\mathbb Z^2:r\equiv k\ell\pmod p\}.
\]
It is a full rank lattice of determinant \(p\) (a basis consists of \((1,\ell),(0,p)\)). Scale it to
\(\{(k/B,r/R):(k,r)\in\Lambda_\ell\}\), of determinant one since \(BR=p\). Call a label \(\ell\) in \((n/2,n]\) bad if this normalized lattice has a nonzero vector with both coordinate absolute values at most \(1/T\). Such a vector has \(k\ne0\), since \(k=0\) forces \(p\mid r\) and \(|r|<p\). Reversing its sign if needed, one has
\[
 1\le k\le B/T,\quad |r|\le R/T,\qquad k\ell=mp+r.
\]
Here \(m\ge1\) for large \(p\): the alternative \(m=0\) or \(m<0\) is impossible because \(\ell>n/2>R/T\) and \(k\ge1\). Moreover \(r\ne0\) (otherwise \(p\mid k\ell\)) and \(m\le Bn/(pT)+1\). For any pair \(m,r\) in these ranges the integer \(mp+r\) is positive whenever it corresponds to an actual label, and is \(O(p^2)\). Thus the number of possible labels \(\ell\), even without requiring primality, is bounded by
\[
 O\!\left[\left(\frac{n}{T^2}+\frac{R}{T}\right)
           \exp(O(\log p/\log\log p))\right]=o(n/\log n). \tag{4}
\]
Indeed each \(\ell\) is a positive divisor of one such \(mp+r\); the number of integer pairs is \(O((Bn/(pT)+1)R/T)\). Here \(R/T\to\infty\) since \(B\le n^{1-\eta}\le p^{1-\eta}\); if it were below one there would be no such nonzero \(r\). The elementary uniform divisor bound \(\tau(m)\le\exp(O_A(\log p/\log\log p))\) for \(1\le m\le p^A\), fixed \(A\), is sufficient: split prime divisors at \((\log p)^{1/2}\). Below the split each exponent is \(O_A(\log p)\), and the number of such prime labels is at most \((\log p)^{1/2}\); above the split the total exponent sum is \(O_A(\log p/\log\log p)\), and each exponent \(a\) contributes \(a+1\le2^a\). Since \(\log T=\log p/\sqrt{\log\log p}\) dominates the divisor logarithmic bound, and \(R\le\sqrt p=o(n)\), (4) follows with the indicated logarithmic margin.

By the prime number theorem on \((n/2,n]\), there are consequently \(M\gg n/\log n\) nonbad prime labels in this interval. In particular \(M\ge p^{2/3+\epsilon-o(1)}\) uniformly in the specified band. Each has \(v_\ell(n!)=1\), and each exceeds \(D\) since \(D\le 5B T=o(n)\).

For every nonbad label its determinant-one normalized lattice has shortest Euclidean vector of length \(>1/T\), and length \(<3\) by the elementary planar Minkowski bound (the square \([-2,2]^2\) has area greater than four). A shortest vector is primitive as a lattice element, hence extends to a basis. Subtract an integral multiple of it from the second basis vector so that the parallel component has magnitude at most half the first length. The perpendicular component is exactly the inverse first length (the determinant is one), at most \(T\). Hence both basis vectors have all coordinates bounded by \(3T\) for large \(p\). Undo scaling. Each vector \((k_i,r_i)\), \(i=1,2\), has \(0<|k_i|\le D\), \(0<|r_i|\le E\), since a zero \(k_i\) or \(r_i\) would force the other to be a nonzero multiple of \(p\), whereas both bounds are \(o(p)\). Flip each sign if needed to make \(k_i>0\); swap the two basis vectors if needed to make
\[
 k_1r_2-k_2r_1=p. \tag{5}
\]
Thus each supplies an identity
\[
 \ell=\frac{r_i}{k_i}\,Q_i,\qquad
 Q_i=1+\frac{p a_i}{r_i},\qquad a_i=(k_i\ell-r_i)/p\in\mathbb Z.
\]
The \(Q_i\) are genuine principal units in \(1+p\mathbb Z_p\).

For every remaining prime \(D<\ell\le n\), we need just one approximant. The smallest circular gap among residues \(0,\ell,\ldots,\lfloor B\rfloor\ell\bmod p\) gives integers \(1\le k\le\lfloor B\rfloor\), \(0<|r|\le p/(\lfloor B\rfloor+1)<R\), and \(k\ell=ap+r\) for some integer \(a\). The circular wrap-around only affects the sign of \(r\). These bounds are smaller than \(D,E\).

## 3. Actual cube-depth correction by uniform subset frequencies

For each good label start with choice \(i=2\), and permit a switch to \(i=1\). From (5), putting \(w=r_1k_2\), the exact ratio of principal factors is
\[
 \frac{Q_1}{Q_2}=\frac{k_1r_2}{k_2r_1}=\frac{w+p}{w}.
\]
The signed integer \(w\) is a \(p\)-unit, \(w+p\ne0\), and \(|w|,|w+p|\le DE=O(pT^2)=p^{1+o(1)}\). Its actual divided principal logarithm is
\[
 d(w)=p^{-1}\log(1+p/w)
       \equiv w^{-1}-p/(2w^2)
       \equiv 2/(2w+p)\pmod{p^2}, \tag{6}
\]
for \(p\ge5\); all higher log terms have \(p\)-adic valuation at least two after division by \(p\).

Each fixed integer \(w\) can occur for at most
\(\tau(|w|)\tau(|w+p|)=\exp(O(\log p/\log\log p))=p^{o(1)}\) good prime labels. Indeed the signed factor pairs \(w=r_1k_2,\ w+p=r_2k_1\), with positive \(k_i\), give at most that many possible ordered bases; each determines \(\ell\bmod p\) uniquely by \(r_1/k_1\).

Fix a frequency \(t\) with \(1\le t<p^2\) (no restriction that it be primitive). Say a label is concentrated if \(\|t d(w)/p^2\|\le p^{-1/3}\), using any integer representative of (6). Then a centered representative \(z\) of \(t d(w)\) has \(|z|\le p^{5/3}\); by (6)
\[
 (2w+p)z=2t+jp^2,\qquad |j|\ll p^{2/3}T^2+2. \tag{7}
\]
The right-hand side never vanishes (as \(p\) is odd and \(p^2\nmid t\)), and its magnitude is \(p^{8/3+o(1)}\). Thus for each \(j\), \(2w+p\) is a nonzero signed divisor of that integer, leaving only \(p^{o(1)}\) choices. The preceding multiplicity bound yields at most \(p^{2/3+o(1)}=o(M)\) concentrated prime labels, uniformly for **every** nonzero frequency modulo \(p^2\), including imprimitive ones.

Choose switches independently with probability \(1/2\) each. The nontrivial Fourier coefficient of their sum distribution in \(\mathbb Z/p^2\mathbb Z\) has absolute value
\[
 \prod_w\left|\frac{1+\exp(2\pi i\,t d(w)/p^2)}2\right|
 \le \exp(-c M p^{-2/3})
 \le \exp(-p^{\epsilon/2})
\]
for sufficiently large \(p\), where the product counts good prime labels with multiplicity. This uses that at least half the labels are nonconcentrated uniformly in \(t\), and \(|\cos(\pi x)|\le 1-c_0\|x\|^2\) for real \(x\). Fourier inversion therefore gives probability \((1+o(1))/p^2\) at each residue class, uniformly. In particular some choice of switches realizes the negative of the actual baseline complete divided principal logarithm modulo \(p^2\).

For every prime \(\ell\le D\), retain \(\ell^{v_\ell(n!)}\) unchanged. For the others, use the chosen approximation. This gives the exact rational factorization
\[
 n!=U Q,\qquad
 U=\prod_{\ell\le D}\ell^{v_\ell(n!)}
        \prod_{D<\ell\le n}(r_\ell/k_\ell)^{v_\ell(n!)},\quad
 Q=\prod_{D<\ell\le n}(1+p a_\ell/r_\ell)^{v_\ell(n!)}.
\]
Every switched label exceeds \(n/2\), so its valuation is exactly one. Hence our switch choice gives \(p^{-1}\log Q\equiv0\bmod p^2\). The p-adic logarithm preserves valuations on \(1+p\mathbb Z_p\) for odd \(p\), so \(Q\equiv1\bmod p^3\), proving (1) because \(U\) is a \(p\)-unit. The bounds (2) follow from the unreduced positive denominator and absolute numerator products and remain valid upon reducing the fraction.

## 4. Height calculation and exact scope

For the parameters after (2), \(\log D=(\gamma+o(1))\log n\), \(\log E=(\kappa-\gamma+o(1))\log n\), \(D>\sqrt n\) and \(D=n^{\gamma+o(1)}\). By Legendre's formula and the usual prime harmonic estimates,
\[
 \sum_{\ell\le D} v_\ell(n!)\log\ell=n\log D+O(n),\qquad
 \sum_{D<\ell\le n}v_\ell(n!)=n\log(1/\gamma)+o(n).
\]
For the first formula use \(v_\ell=n/(\ell-1)+O(\log n/\log\ell+1)\) and \(\sum_{\ell\le D}\log\ell/(\ell-1)=\log D+O(1)\); the rounding error \(O(\pi(D)\log n)\) is \(o(n)\) since \(\gamma<1\). For the second use \(v_\ell=\lfloor n/\ell\rfloor\) above \(\sqrt n\), Mertens' prime harmonic formula and \(\pi(n)=O(n/\log n)\). The denominator coefficient in (2) is at most \(\gamma\log(1/\gamma)<\gamma\), since \(\gamma\ge1/2\). The numerator dominates the upper bounds and has coefficient as in (3). Its derivative is \(2+\log\gamma-\kappa/\gamma\), strictly increasing, negative at \(\gamma=\kappa/2\) and positive at \(\gamma=1\), yielding the stated optimum.

For any fixed nonzero integer shift \(c\), the constructed \(U\) therefore satisfies \(p^j\mid n!+c\) if and only if \(U+c\equiv0\bmod p^j\) for each \(1\le j\le3\), with the actual dependent rational approximants and their archimedean height bound. This is a genuinely stronger rational reformulation than cancellation only at proportional \(p\); it does not prove that \(U+c\) is nonzero modulo \(p^2\), nor control the arbitrary singleton owner outside these congruence and height reductions. The unrestricted fixed-shift squarefree-infinitude cases remain open.

## 5. Exact square-depth correction throughout the full range \(\kappa<2\)

The threshold \(n\ge p^{2/3+\epsilon}\) in the cube-depth argument is only needed for the Fourier product on \(\mathbb Z/p^2\mathbb Z\). The same actual rational approximation construction can cancel the first principal digit throughout the larger range
\[
 p^{1/2+\epsilon}\le n<p. \tag{8}
\]
Keep all other parameters in Sections 1–2: fixed \(\eta>0\), \(\sqrt p\le B\le n^{1-\eta}\), \(R=p/B\), \(T\) as defined, \(D=\lceil4BT\rceil\), \(E=\lceil4RT\rceil\). The conclusion is now \(U\equiv n!\pmod{p^2}\) with the same bounds (2).

Indeed the proof of (4) applies without change under (8), because its only uses of the lower height constraint are \(n\gg\sqrt p\,p^\epsilon\) and \(R\le\sqrt p\). Thus there are still \(M\gg n/\log n\) genuine good prime labels in \((n/2,n]\), each with the same two determinant-\(p\) approximants. Their first switch digits satisfy \(d(w)\equiv w^{-1}\bmod p\). For a fixed residue \(z\in\mathbb F_p^\times\), there are \(O(T^2+1)=p^{o(1)}\) possible integers \(w\) of size \(O(pT^2)\) with \(w^{-1}\equiv z\bmod p\). For each such integer there are at most \(\tau(|w|)\tau(|w+p|)=p^{o(1)}\) good labels, by Section 3. It follows that among the good labels there are at least
\[
 m\ge M\,p^{-o(1)}\ge p^{1/2+\epsilon-o(1)}
\]
distinct first switch digits. Choose one prime label for each distinct digit and hold all remaining labels at their baseline choices. Applying the [restricted sumset theorem of Dias da Silva and Hamidoune](https://doi.org/10.1112/blms/26.2.140) to this set \(A\subset\mathbb F_p\) of size \(m\), the sums of exactly \(j=\lfloor m/2\rfloor\) distinct elements occupy at least \(\min(p,j(m-j)+1)=p\) residues. Thus a genuine subset of these switches realizes the negative actual baseline divided principal logarithm modulo \(p\).

The same exact identity \(n!=UQ\) used in Section 3 now has \(p^{-1}\log Q\equiv0\bmod p\), so \(Q\equiv1\bmod p^2\) and \(U\equiv n!\bmod p^2\). The approximant sizes are unchanged. Thus the optimized coefficient (3), originally a bound for a rational compression with a nonzero principal correction, is achieved with the first correction identically zero modulo \(p\) for every fixed \(1\le\kappa<2\): choose \(\epsilon>0\) with \(1/\kappa>1/2+\epsilon\) and then \(\gamma\in(\kappa/2,1)\) and suitable fixed \(\eta>0\).

In this full polynomial range the actual square-owner test is exactly
\[
 p^2\mid n!+c\quad\Longleftrightarrow\quad U+c\equiv0\pmod{p^2}.
\]
The smoother \(U\) has been assembled only from actual signed rational approximants to the prime factors of \(n!\); there is no unrelated smooth multiplier selected from the whole residue class group. Its numerator and denominator still depend on \(n,p\) and the genuine switch choices. This establishes a sharper target-sensitive reformulation in the actual square depth, not nonvanishing of the resulting rational target.

## 6. Centered factor-bank correction through the full range \(\kappa<7/4\)

A second construction extends exact cube-depth compression further, to \(n\ge p^{4/7+\epsilon}\), without changing the leading optimized rational height coefficient (3). Unlike Sections 2–3, it exploits genuine **grouped factors of the actual factorial**, rather than requiring two approximants to a prime label. The smoothness bound may be enlarged to the larger of the original \(D\) and a second bound \(O(p^\beta)\), for any fixed
\[
 \frac47<\beta<\min(1,\frac47+\epsilon).
\]
Both bounds are \(o(n)\). We keep the assumptions on \(B,R,T,D,E\) from Section 1, except for the relaxed lower bound on \(n\).

Put \(K=\lfloor p^{1-\beta}\rfloor\), and \(F=\lceil 2p/K\rceil\). For each ordered pair of distinct primes \(k,k'\in[K,2K]\), choose the integer \(q'\) nearest \(p/(2k')\) in the residue class \(p/k'\bmod k\). (The inverse of \(k'\) exists modulo \(k\).) Define \(q=(p-k'q')/k\). Then
\[
 kq+k'q'=p,\qquad |q'-p/(2k')|\le k/2\le K .
\]
Since \(K^2=o(p)\), both \(q,q'\) are positive and at most \(F=O(p^\beta)=o(n)\). The associated signed quantities
\[
 b=k'q',\qquad a=kq=p-b,\qquad w=-b,\qquad v=2w+p=p-2b
\]
satisfy \(a,b\asymp p\), \(v\ne0\) because \(p\) is odd, and \(|v|\le4K^2=o(p)\).

Construct a bipartite graph with left labels \(k'\) and right labels \(q'\), retaining an edge whenever this procedure produces that pair. Each distinct prime \(k'\) yields at least \(Kp^{-o(1)}\) distinct right neighbors, because there are \(\gg K/\log K\) possible primes \(k\) and for each \(q'\) those \(k\) must divide the positive integer \(p-k'q'<p\). Here and throughout, the uniform elementary divisor bound proved in Section 2 supplies all \(p^{o(1)}\) factors. Thus there are at least \(K^2p^{-o(1)}\) edges. The left degrees are \(O(K)\) by the interval for \(q'\). The right degrees are
\[
 O(1+K^3/p),
\]
because any adjacent \(k'\) satisfies \(|2k'q'-p|\le4K^2\), and \(q'\gg p/K\), leaving an interval of length \(O(K^3/p)\) for \(k'\).

Set \(L=\lfloor n/(32K)\rfloor\), which tends to infinity. Select a maximal set of edges subject to capacities \(L\) at each left vertex and one at each right vertex, and let its size be \(M\). Every graph edge has a saturated endpoint, by maximality. At most \(M/L\) left vertices and \(M\) right vertices are saturated, so the degree bounds imply
\[
 M\gg \frac{K^2p^{-o(1)}}{K/L+1+K^3/p}
       \ge p^{m-o(1)},\qquad
 m=\min(\beta,2-2\beta).
\]
Indeed \(K^2/(K/L)\gg n\), \(K^2=p^{2-2\beta+o(1)}\), \(K^2/(K^3/p)=p^{\beta+o(1)}\), and \(n\gg p^\beta\). Also \(M\le F=o(n)\), since the selected right labels \(q'\) are all distinct.

For the selected edges the **actual product** \(W=\prod b=\prod k'q'\) divides \(n!\). For each prime \(\ell\), the distinct right labels divide \(F!\) in product and the left labels divide \(((2K)!)^L\) in product. Hence
\[
 v_\ell(W)\le (F+2KL)/(\ell-1).
\]
For all sufficiently large \(p\), \(F+2KL\le n/8\). For a prime divisor \(\ell\) of \(W\), \(\ell\le\max(2K,F)=o(n)\), so \(v_\ell(n!)\ge\lfloor n/\ell\rfloor\ge n/(2\ell)\), whereas the preceding bound is at most \(n/(4\ell)\). Other primes contribute zero to \(W\). This proves the divisibility claim without supposing an independent set of arbitrary smooth residue multipliers.

Factor the actual integer \(n!/W\). For every prime label \(\ell\le D\) keep it unchanged and for each label \(\ell>D\) use the one circular-gap approximant in Section 2, with its actual residual multiplicity in \(n!/W\). Multiply the resulting signed rational by all the baseline factors \(b\), giving \(U_0\), and let \(Q_0=n!/U_0\in1+p\mathbb Z_p\). Independently for each selected edge one may **replace its reserved actual factor** \(b\) by \(-a=b-p\). This multiplies \(U_0\) by \(1+p/w=(w+p)/w\), where \(w=-b\), and divides \(Q_0\) by that same unit. The denominator and numerator remain \(p\)-units; the inserted factor \(-a=-kq\) and retained factor \(b=k'q'\) are both smooth with bound \(F\).

It remains to show that these actual choices can cancel the complete principal correction modulo \(p^3\). As in (6),
\[
 d(w)=p^{-1}\log(1+p/w)\equiv 2/v\pmod{p^2}.
\]
Each signed integer \(v\) occurs for at most \(p^{o(1)}\) edges: it fixes \(b=(p-v)/2\), for which the number of factorizations \(b=k'q'\) is at most \(\tau(b)\). Choose a fixed real \(\delta\) with
\[
 \max(0,2-2\beta-m)<\delta<m/2 .
\]
Such a choice exists: if \(\beta\ge2/3\), then \(m=2-2\beta>0\); if \(4/7<\beta<2/3\), then \(m=\beta\) and \(2-3\beta<\beta/2\).

Fix any nonzero frequency \(t\) modulo \(p^2\), represented by \(1\le t<p^2\). If \(\|td(w)/p^2\|\le p^{-\delta}\), then a centered integer representative \(z\) has \(|z|\le p^{2-\delta}\) and
\[
 vz=2t+jp^2,\qquad |j|\ll K^2p^{-\delta}+2 .
\]
The right-hand side is nonzero and has magnitude \(O(p^4)\). Uniform divisor counting, followed by the multiplicity bound, gives at most
\[
 (K^2p^{-\delta}+1)p^{o(1)}=o(M)
\]
concentrated edges, uniformly at all frequencies, including imprimitive ones. Bernoulli selection and Fourier inversion exactly as in Section 3 therefore bound each nontrivial characteristic factor by a product \(\exp(-cMp^{-2\delta})\), superpolynomially small because \(m>2\delta\). Some subset realizes the **actual** target \(p^{-1}\log Q_0\bmod p^2\). The corresponding switched rational \(U\) has \(p^{-1}\log(n!/U)\equiv0\bmod p^2\), hence \(U\equiv n!\bmod p^3\).

The unreduced numerator of \(U\) has the bound in (2) with an additional \(M\log p=o(n\log n)\), accounting for all retained or switched factors of magnitude \(<p\), because the residual factorial multiplicities never exceed the original ones. The denominator bound in (2) holds unchanged. Thus (3), with its same optimum, now holds for every fixed \(\kappa\in[1,7/4)\). Smoothness is bounded by \(\max(D,F)\), still \(o(n)\), and switching only uses the explicit reserved factors of the factorial. This is exact actual cube-depth rational compression with unchanged leading height coefficient, not a nonvanishing theorem for the resulting rational target \(U+c\).

## 7. Actual quartic-depth correction by repeated symmetric switches

Exact correction through modulus \(p^4\) is also possible in the range \(n\ge p^{4/5+\epsilon}\), with the same leading optimized height coefficient (3). This uses genuinely repeated factors of \(n!\) and symmetric pairs of approximants, rather than a third-order inverse formula for the single switches. Assume the original conditions on \(B,R,T,D,E\); avoid reusing \(R=p/B\) as a multiplicity below. Choose fixed \(\beta\) with
\[
 4/5<\beta<\min(1,4/5+\epsilon)
\]
and put \(K=\lfloor p^{1-\beta}\rfloor\), \(V=\lceil2K^2\rceil\), \(F=\lceil4p/K\rceil\). These satisfy \(V=p^{\nu+o(1)}\), \(\nu=2-2\beta\), and \(F=o(n)\). Write \(\alpha_0=4/5+\epsilon\), so \(\alpha_0>2\nu\).

For distinct primes \(k,k'\in[K,2K]\), solve
\[
 kq+k'q'=2p
\]
by taking \(q'\) nearest \(p/k'\) in the class \(2p/k'\bmod k\), and \(q=(2p-k'q')/k\). Both are positive and \(\le F\) for sufficiently large \(p\), since \(|q'-p/k'|\le k/2\le K\) and \(K^2=o(p)\). Put \(w=p-k'q'\), which is nonzero: \(w=0\) would give \(k'\mid p\), absurd. Then \(|w|\le 2K^2\le V\), and both \(p+w=kq\), \(p-w=k'q'\) are \(F\)-smooth. The number of different positive integers \(x=|w|\) so obtained is
\[
 M\ge K^2p^{-o(1)}=p^{\nu-o(1)}.
\]
Indeed there are \(\gg K^2/(\log K)^2\) ordered pairs, and any fixed signed \(w\) has at most \(\tau(p+w)\tau(p-w)=p^{o(1)}\) such representations. Taking absolute values costs at most a factor two. Let \(\mathcal X\subset[1,V]\) be these distinct positive integers.

Set \(J=\lfloor n/(32V\log p)\rfloor\). Reserve the genuine integer divisor
\[
 W=\prod_{x\in\mathcal X} x^{2J}
\]
from \(n!\). Since the \(x\)'s are distinct, \(v_\ell(W)\le 2Jv_\ell(V!)\le 2JV/(\ell-1)\le n/[16(\ell-1)\log p]\) for primes \(\ell\le V\). As \(V=o(n)\), \(v_\ell(n!)\ge n/(2\ell)\) in this range; hence \(W\mid n!\). Primes above \(V\) have no multiplicity in \(W\).

Apply the square-depth construction of Section 5 to the prime multiplicities of \(n!/W\), using the reserved \(2J\) copies of each \(x\) as untouched baseline factors. This remains valid: all good prime labels in \((n/2,n]\) have exactly their original multiplicity one because \(V=o(n)\); the proof of the first principal correction used only those labels and fixed one approximant for the remaining primes. Thus the resulting \(U_0\), including the reserved factors, has \(Q_0=n!/U_0\equiv1\bmod p^2\). This baseline construction has the bounds (2) with numerator overhead at most \(2JM\log V\); the overhead is \(O(n)\) since \(M\le V\).

For each \(x\in\mathcal X\), independently permit \(j\) of its \(J\) reserved pairs \(x,x\) to be changed into \(x+p,x-p\) for any integer \(0\le j\le J\). These are actual signed integer approximants to the two reserved factors, congruent to them modulo \(p\), and both are \(F\)-smooth in absolute value. The change multiplies \(U_0\) by
\[
 (1-p^2/x^2)^j
\]
and divides \(Q_0\) by that same principal unit. Its divided principal logarithm is
\[
 e(x)=p^{-2}\log(1-p^2/x^2)\equiv -x^{-2}\pmod{p^2}
\]
for all sufficiently large primes \(p\): every non-leading log term has valuation at least two after division by \(p^2\).

Choose fixed \(\delta\) with \(\nu<\delta<\alpha_0-\nu\), possible because \(\alpha_0>2\nu\). For any nonzero frequency \(t\bmod p^2\), represented by \(1\le t<p^2\), a concentrated \(x\) with \(\|te(x)/p^2\|\le p^{-\delta}\) has centered representative \(z\), \(|z|\le p^{2-\delta}\), satisfying
\[
 x^2z=-t+hp^2,\qquad |h|\ll V^2p^{-\delta}+2 .
\]
The right-hand side is never zero and has magnitude \(O(p^4)\). The uniform divisor bound of Section 2 now gives at most \((V^2p^{-\delta}+1)p^{o(1)}=o(M)\) concentrated \(x\), since \(\delta>\nu\) and the \(x\)'s are distinct.

For independent uniform \(j\in\{0,\ldots,J\}\) at each \(x\), the corresponding nontrivial Fourier factor is bounded in absolute value by
\[
 \left|\frac1{J+1}\sum_{j=0}^J
              \exp(2\pi i\,tj e(x)/p^2)\right|
 \le\min\left(1,\frac1{2(J+1)\|te(x)/p^2\|}\right).
\]
At every nonconcentrated \(x\) this is \(O(p^\delta/J)=p^{-\Omega(1)}\), since \(J\ge p^{\alpha_0-\nu-o(1)}\). Therefore the product over \(\mathcal X\) is superpolynomially small uniformly at every nontrivial frequency, including imprimitive frequencies. Fourier inversion shows that every class modulo \(p^2\) occurs as a sum \(\sum j_x e(x)\). Choose the exact target \(p^{-2}\log Q_0\bmod p^2\), which exists since \(Q_0\equiv1\bmod p^2\).

The resulting \(U\) has \(p^{-2}\log(n!/U)\equiv0\bmod p^2\) and hence \(U\equiv n!\bmod p^4\). All reserved or switched factors have absolute magnitude \(<2p\), so their entire contribution to the unreduced numerator is at most \(2JM\log(2p)=O(n)\); the denominator bound in (2) is unchanged. Both numerator and denominator are \(\max(D,F)\)-smooth and \(p\)-units. Consequently (3), at exactly the same leading optimum, holds with quartic-depth congruence for every fixed \(\kappa\in[1,5/4)\). This establishes actual higher-depth compression, not exclusion of arbitrary prime owners.

## 8. Actual sextic-depth correction using second-moment cancellation

For \(n\ge p^{10/11+\epsilon}\) one may cancel still two more principal digits, retaining the leading height coefficient (3). This uses actual repeated pairs from Section 7, but with a second independent bank that cancels its first logarithmic term exactly as a rational identity.

Choose fixed \(\beta\) with \(10/11<\beta<\min(1,10/11+\epsilon)\), put \(\alpha_0=10/11+\epsilon\) and \(\nu=2-2\beta\). In particular \(\alpha_0>5\nu\). Use \(K,V,F,\mathcal X,M\) from Section 7 with this choice of \(\beta\), dropping one label if necessary to make \(M=|\mathcal X|\) even. Thus \(V=p^{\nu+o(1)}\), \(M=p^{\nu-o(1)}\) in logarithmic scale, and \(p\pm x\) are \(F\)-smooth for every \(x\in\mathcal X\). Set \(J=\lfloor n/(64V\log p)\rfloor\). Reserve two separate banks of \(J\) pairs \(x,x\) for every \(x\in\mathcal X\). Their actual total product is \(\prod_x x^{4J}\), whose valuation is at most \(4JV/(\ell-1)\le n/[16(\ell-1)\log p]\) at every prime \(\ell\). As in Section 7 this product divides \(n!\), with no use of primes above \(V=o(n)\).

Let \(S_x=1-p^2/x^2\), the exact ratio replacing \(x,x\) by \(x+p,x-p\). In the second bank start with \(\lfloor J/2\rfloor\) pairs already switched at each \(x\), leaving both switched and unswitched actual copies. Construct the rational approximation to the remaining factorial prime multiplicities with the square-depth method in Section 5; multiply it by all the reserved baseline factors from both banks (including the already-switched ones). The good high prime labels are unchanged, and the already-switched ratios are in \(1+p^2\mathbb Z_p\), so the exact initial quotient is still \(1\bmod p^2\). Apply the first bank by the same Fourier argument in Section 7 to cancel the next two digits, yielding a baseline rational \(U_1\) with \(Q_1=n!/U_1\equiv1\bmod p^4\). This construction has unchanged leading height because all the reserved baseline and switched factors together contribute \(O(JM\log p)=O(n)\).

For distinct \(x,y\in\mathcal X\), form the actual second-bank change
\[
 G_{x,y}=S_x^{x^2}S_y^{-y^2}.
\]
It changes the number of switched pairs at \(x\) upward by \(x^2\), and at \(y\) downward by \(y^2\). Its logarithm satisfies
\[
 \log G_{x,y}
  =-\frac{p^4}{2}(x^{-2}-y^{-2})
    -\sum_{h\ge3}\frac{p^{2h}}h
         (x^{2-2h}-y^{2-2h}).
\]
The \(p^2\) term vanishes exactly because \(x^2/x^2=y^2/y^2=1\). Hence \(G_{x,y}\in1+p^4\mathbb Z_p\), and
\[
 p^{-4}\log G_{x,y}\equiv -\tfrac12(x^{-2}-y^{-2})\pmod{p^2}.
\]
The \(h\ge3\) terms have valuation at least six before division, for all sufficiently large \(p\).

We next construct a single pairing of the labels good for every nonzero frequency modulo \(p^2\). Choose a fixed \(\delta\) with
\[
 2\nu<\delta<\alpha_0-3\nu.
\]
In particular \(\delta<1\) in any nonvacuous range \(n<p\). For any nonzero frequency \(t\bmod p^2\) and any real center \(\theta\bmod1\), there are \(o(M)\) elements \(x\) with
\[
 \bigl\| -t/(2x^2p^2)-\theta\bigr\|\le p^{-\delta}, \tag{8}
\]
where \(-1/(2x^2)\) inside this phase denotes its residue modulo \(p^2\), not the real rational. To prove this uniformly in \(t,\theta\), let \(H=\lfloor p^{\delta/2}\rfloor\). By the elementary circular-gap argument there is \(1\le u\le H\) with \(\|u\theta\|\le1/(H+1)\). Since \(H<p\), \(ut\not\equiv0\bmod p^2\). Any \(x\) counted by (8) therefore has centered phase for \(ut\) of size at most \(3p^{-\delta/2}\). The divisor estimate of Section 7 applies to this frequency with the unit factor \(1/2\) absorbed into it, showing that the count of such \(x\)'s is at most \((V^2p^{-\delta/2}+1)p^{o(1)}=o(M)\), because \(\delta/2>\nu\).

Call an unordered pair \(\{x,y\}\) bad for \(t\) if the phase of \(t(-x^{-2}/2+y^{-2}/2)\) modulo \(p^2\) is within \(p^{-\delta}\) of an integer. Each \(x\) has \(o(M)\) bad partners, uniformly in \(x,t\), by (8) with the center given by the phase at \(x\). Form a uniformly random perfect matching of \(\mathcal X\) sequentially by selecting the first unmatched label and a uniformly random unmatched partner. During the first \(\lfloor M/4\rfloor\) selections there are at least \(M/2-1\) available partners, and each conditional probability of a bad pair is bounded by a uniform \(r_p=o(1)\). For a fixed \(t\), the probability that at least \(\lfloor M/8\rfloor\) of those selections are bad is bounded by \(2^{\lfloor M/4\rfloor}r_p^{\lfloor M/8\rfloor}\), by the union bound on specified bad steps (using their conditional probability bound). This is \(o(p^{-2})\). A union bound over all \(p^2-1\) frequencies proves that some single matching has \(\gg M\) nonbad pairs at every nonzero frequency. Fix that matching; orient pairs arbitrarily because distances of signed phases to the integers do not depend on orientation.

For each oriented pair independently vary the number of its changes \(G_{x,y}\) from zero to
\[
 I=\left\lfloor J/(4V^2)\right\rfloor .
\]
These are genuine available switches of the second bank: each \(x\) is in only one pair, and its switch-count displacement is at most \(IV^2\le J/4\), leaving all counts between zero and \(J\) from the initial midpoint. The divided logarithms add. At a nonbad pair its uniform characteristic factor is at most \([2(I+1)p^{-\delta}]^{-1}=p^{-\Omega(1)}\), by the geometric-series bound of Section 7 and \(I\ge p^{\alpha_0-3\nu-o(1)}\). There are \(\gg M\) such factors uniformly for each frequency. Fourier inversion thus shows every class modulo \(p^2\) occurs in the sum of these actual divided logarithms. Realize the exact target \(p^{-4}\log Q_1\bmod p^2\).

This final switched rational \(U\) has \(U\equiv n!\bmod p^6\); all the changes were among the reserved actual factorial factors. The original denominator bound and the numerator bound with an \(O(n)\) overhead still hold. All factors are \(\max(D,F)\)-smooth and \(p\)-units, with \(\max(D,F)=o(n)\). Thus the unchanged optimized coefficient (3) is attained at sextic depth for every fixed \(\kappa\in[1,11/10)\). No assertion is made about nonvanishing of the resulting compressed rational target or fixed-shift squarefree infinitude.

## 9. All fixed principal depths in logarithmically comparable ranges

The symmetric factor bank admits an arbitrary fixed number of moment cancellations. For each integer \(r\ge1\), put
\[
 C_r=3(r-1)^2+2.
\]
If \(p\to\infty\) is prime, \(n<p\) and the fixed parameters satisfy
\[
 n\ge p^{\alpha_0},\qquad 2C_r/(2C_r+1)<\alpha_0<1,
\]
then actual rational compression with the optimized leading height coefficient (3) is possible through modulus \(p^{2r+2}\), with smoothness bound \(o(n)\). In particular for every fixed \(r\) this extends to every fixed logarithmic height ratio
\[
 \kappa<1+\frac1{2C_r}.
\]
At \(\kappa=1\) this gives arbitrarily deep **fixed** moduli \(p^h\), not a claim with an unrestricted growing depth.

Choose fixed \(\beta<\alpha_0\) sufficiently close to \(\alpha_0\) that \(\beta>1/2\) and \(\alpha_0>C_r\nu\), where \(\nu=2-2\beta\). Use \(K,V,F,\mathcal X,M\) from Section 7 with this \(\beta\); the construction there of the distinct \(x\)'s and their smooth \(p\pm x\) requires only \(\beta>1/2\). Thus \(V=p^{\nu+o(1)}\), \(p^{\nu-o(1)}\le M\le V\), \(V=o(n)\), and in fact \(V^2<p\) for large \(p\) (since the present parameters force \(\beta>3/4\)). Put
\[
 J=\left\lfloor\frac{n}{32rV\log p}\right\rfloor .
\]
Reserve \(r\) separate banks of \(J\) genuine pairs \(x,x\) for every \(x\in\mathcal X\). The product \(\prod_x x^{2rJ}\) divides \(n!\) by exactly the valuation argument in Section 7, since \(2rJV\le n/(16\log p)\). In each bank start with \(\lfloor J/2\rfloor\) pairs switched, i.e. changed from \(x,x\) to \(x+p,x-p\). Recall that the exact ratio \(S_x=1-p^2/x^2\) is a principal unit of depth two. Complete the square-depth rational compression for the prime factors of the remaining factorial quotient, as in Section 5; the high prime labels in \((n/2,n]\) are unchanged and these already-switched ratios do not interfere with the first principal digit. Including all the baseline reserved factors thus gives \(Q_0=n!/U_0\equiv1\bmod p^2\), with a total numerator overhead \(O(rJM\log p)=O(n)\).

### Exact moment-cancelling switch for bank \(s\)

For bank \(s\), \(1\le s\le r\), take a group of \(s\) distinct labels \(x_1,\ldots,x_s\) and put \(y_i=x_i^2\). All \(y_i\) are distinct positive integers less than \(p\). Define
\[
 C=\prod_{1\le i<j\le s}(y_i-y_j),\qquad
 m_i=y_i^{s-1}\frac{C}{\prod_{j\ne i}(y_i-y_j)} .
\]
Empty products are one. The \(m_i\) are signed integers with \(|m_i|\le V^{s(s-1)}\), since the denominator divides \(C\) up to sign and the remaining product has \((s-1)(s-2)/2\) factors. By polynomial Lagrange interpolation and partial fractions,
\[
 \sum_i m_i y_i^{-h}=0\quad(1\le h<s),\qquad
 \sum_i m_i y_i^{-s}=(-1)^{s-1}\frac{C}{\prod_i y_i}.
\]
Indeed for \(h<s\) the sum after division by \(C\) is the leading coefficient of the degree \(<s-1\) polynomial \(Y^{s-1-h}\) interpolated at these points. For \(h=s\) it is the sum of \(1/[y_i\prod_{j\ne i}(y_i-y_j)]\), obtained by evaluating the partial fractions of \(1/\prod_i(Y-y_i)\) at \(Y=0\).

The genuine change \(G=\prod_i S_{x_i}^{m_i}\) shifts the counts of switched pairs at \(x_i\) by those signed integers. Its logarithm
\[
 \log G=-\sum_{h\ge1}\frac{p^{2h}}h \sum_i m_i y_i^{-h}
\]
has all terms \(h<s\) identically zero as rational numbers. Hence \(G\in1+p^{2s}\mathbb Z_p\) and
\[
 e_s=p^{-2s}\log G\equiv
       \frac{(-1)^s C}{s\prod_i y_i}\pmod{p^2}.
       \tag{9}
\]
Here sufficiently large \(p\) exceeds \(2r+2\), so terms \(h\ge s+1\) have valuation at least \(2s+2\) before division, including the terms \(h\ge p\). In particular all the factors in the leading numerator and denominator of (9) are \(p\)-units.

### Uniform Fourier anti-concentration for every fixed bank

For \(s=1\), (9) is \(-x^{-2}\). The proof of Section 7 applies: take fixed \(\nu<\delta<\alpha_0-\nu\), and the number of \(x\)'s with phase \(\|t e_1/p^2\|\le p^{-\delta}\) is \(o(M)\) uniformly at nonzero frequencies \(t\bmod p^2\).

For \(2\le s\le r\), choose positive fixed \(\rho,\delta\) with
\[
 \rho/(s-1)>(2s-3)\nu,\qquad
 \delta-\rho>\nu,\qquad
 \delta<\alpha_0-[1+s(s-1)]\nu . \tag{10}
\]
Such parameters exist because the combined lower and upper bounds require only
\(\alpha_0>[3(s-1)^2+2]\nu\), which follows from \(\alpha_0>C_r\nu\). Also \(\rho<\delta<1\).

Fix any \(s-1\) distinct labels in a group, and let the last label \(x\) vary over the remaining elements of \(\mathcal X\). As a rational function of \(x\), the right side of (9) is
\[
 A/x^2+\sum_{j=0}^{s-2} B_j x^{2j}
\]
with rational coefficients in the \(p\)-local ring and \(A\) a \(p\)-unit. This follows by factoring the Vandermonde into its fixed-anchor product and the additional factors \(y_i-x^2\), then dividing that polynomial by \(x^2\); its constant term before division is a \(p\)-unit. Fix any \(1\le t<p^2\). By the simultaneous pigeonhole argument applied to the \(s-1\) phases \(tB_j/p^2\) (using representatives modulo \(p^2\)), there is an integer \(1\le u\le p^\rho<p\) for which each centered representative \(b_j\) of \(utB_j\) satisfies \(|b_j|\ll p^{2-\rho/(s-1)}\). Explicitly partition the \((s-1)\)-dimensional torus into cubes of side \(1/\lfloor p^{\rho/(s-1)}\rfloor\) and take the difference of two of one more multiples than there are cubes. Since \(u<p\), the centered representative \(a\) of \(utA\bmod p^2\) is nonzero, even if \(t\) is imprimitive.

If \(x\) is concentrated, \(\|t e_s/p^2\|\le p^{-\delta}\), then there is a centered representative \(z\) of \(ut e_s\bmod p^2\) with \(|z|\le p^{2-\delta+\rho}\), because \(\delta>\rho\). Multiplying by \(x^2\) gives
\[
 x^2\Bigl(z-\sum_{j=0}^{s-2} b_j x^{2j}\Bigr)=a+hp^2,\qquad
 |h|\ll_r V^2p^{\rho-\delta}
        +V^{2(s-1)}p^{-\rho/(s-1)}+1 .
\]
For each possible integer \(h\), the right side is nonzero and has magnitude \(p^{O_r(1)}\), and \(x^2\) divides it. The divisor bound in Section 2, followed by (10), now gives \(o(M)\) concentrated labels, uniformly over the \(s-1\) fixed distinct anchors and every nonzero frequency \(t\).

Discard at most \(s-1\) labels from this bank to make the group count integral (leave their baseline pairs unchanged). Construct a random grouping sequentially: take the first \(s-1\) unassigned labels and a uniformly random unassigned final label. For the first \(\lfloor M/(2s)\rfloor\) groups there are at least \(M/2-O(r)\) choices for that final label. For a fixed frequency the conditional probability of a concentrated group is \(o(1)\), uniformly by the preceding estimate. As in Section 8, the probability that at least half of these first groups are concentrated is bounded by \(2^{O(M)}(o(1))^{\lfloor M/(4s)\rfloor}=o(p^{-2})\). Union over all nonzero frequencies gives a single grouping with \(\gg_r M\) nonconcentrated groups at every nonzero frequency. Fix that grouping. At \(s=1\) use the singleton groups with the previously established direct estimate.

### Incremental correction through each depth

For each group independently vary the number of copies of \(G\) from zero to \(I_s=\lfloor J/(4V^{s(s-1)})\rfloor\). Every such variation is genuinely available in the bank: each label occurs in only one group, and its signed count displacement is at most \(J/4\) from the initial midpoint, so no count leaves \([0,J]\). At every nonconcentrated group the corresponding uniform Fourier factor has absolute value at most
\[
 [2(I_s+1)p^{-\delta}]^{-1}=p^{-\Omega(1)}
\]
by the geometric-series estimate in Section 7, since \(I_s\ge p^{\alpha_0-[1+s(s-1)]\nu-o(1)}\) and \(\delta\) satisfies the strict upper bound. Fourier inversion gives every class modulo \(p^2\) as a sum of the actual divided logarithms (9) with these admissible multiplicities.

Now proceed in order \(s=1,\ldots,r\). Before stage \(s\), the exact current quotient \(Q=n!/U\) satisfies \(Q\equiv1\bmod p^{2s}\). Realize the exact target \(p^{-2s}\log Q\bmod p^2\) with the switches of bank \(s\), multiplying \(U\) by their product and dividing \(Q\) accordingly. This yields \(Q\equiv1\bmod p^{2s+2}\), and subsequent banks preserve that depth. At the last stage this proves \(U\equiv n!\bmod p^{2r+2}\).

The reserved factors were all actual divisors of the factorial, and each changed factor is an explicit signed integer of magnitudes \(<2p\) with prime factors \(\le F\). The denominator bound in (2) is unchanged, and its numerator bound gains at most \(O(rJM\log p)=O(n)\). The final congruence therefore has precisely the same leading optimized height (3), with smoothness bound \(\max(D,F)=o(n)\) and numerator/denominator \(p\)-units. Neither this higher-depth rational compression nor any earlier section proves nonvanishing of \(U+c\) modulo \(p^2\) or fixed-shift squarefree infinitude.

## 10. A growing principal depth when \(\log n/\log p\to1\)

The preceding fixed-depth result is uniform enough to allow a slowly growing depth in the logarithmically comparable band. Suppose \(n<p\) and \(\alpha=\log n/\log p\to1\). Set
\[
 \nu=\sqrt{\max(1-\alpha,1/\log\log p)},\qquad
 \beta=1-\nu/2,\qquad
 r=\left\lfloor (10\sqrt\nu)^{-1}\right\rfloor .
\]
For all sufficiently large \(p\), \(r\ge1\) and the actual construction gives \(U\equiv n!\bmod p^{2r+2}\) with the optimal leading height coefficient in (3) at \(\kappa=1\), namely approximately \(0.800654\), and smoothness bound \(o(n)\). Consequently the depth tends to infinity, and is \(\gg\min((1-\alpha)^{-1/4},(\log\log p)^{1/4})\).

Here are the needed uniformities in Section 9. First \(\nu\to0\), \(\nu\gg(\log\log p)^{-1/2}\), \(K=\lfloor p^{\nu/2}\rfloor\to\infty\), \(V=\lceil2K^2\rceil\le3p^\nu\), and \(F=O(p^{1-\nu/2})=o(n)\), since \(1-\alpha\le\nu^2=o(\nu)\). Also \(V^2<p\). The elementary uniform divisor bound \(p^{O(1/\log\log p)}\) for integers of height \(p^{O(1)}\) is \(p^{o(\nu)}\), yielding
\[
 p^{\nu-o(\nu)}\le M\le 3p^\nu
\]
from the distinct smooth symmetric pairs in Section 7; the losses from the prime number theorem in the interval \([K,2K]\) are also \(p^{o(\nu)}\). Rounding errors and factors exponential in \(O(r)\) or polynomial in \(r,\log p\) are \(p^{o(\nu)}\), since \(r=O(\nu^{-1/2})\) and \(\nu\log p\to\infty\).

For \(s=1\) take \(\delta=2\nu\). For \(2\le s\le r\) choose
\[
 \rho=(s-1)(2s-1)\nu,\qquad \delta=\rho+2\nu .
\]
These satisfy \(\rho<\delta<1\) and
\[
 \delta+[1+s(s-1)]\nu
  =[ (s-1)(3s-1)+3 ]\nu
  \le 3r^2\nu+3\nu<1/10
\]
eventually (the same upper bound is true at \(s=1\)). With the chosen \(\rho,\delta\) the divisor count in Section 9 has \(V^2p^{\rho-\delta}\ll1\) and \(V^{2(s-1)}p^{-\rho/(s-1)}\le 3^{2s}p^{-\nu}=o(1)\). The simultaneous pigeonhole constants can be taken universal, because the side length of the partition is the reciprocal of the same integer on every coordinate; the sum of polynomial terms costs at most \(O(r)\). Thus \(|h|\le p^{o(\nu)}\), all nonzero integers \(a+hp^2\) have height \(p^{O(1)}\) uniformly, and the number of concentrated last labels is at most \(p^{o(\nu)}=o(M)\), uniformly in \(s\), anchors and frequencies. This also holds at \(s=1\) from \(V^2p^{-\delta}\ll1\).

The grouping construction still works: at the first \(\lfloor M/(2s)\rfloor\) groups the bad-partner conditional probability is at most \(p^{-\nu+o(\nu)}\); the bound for half of these groups to be concentrated is \(2^{O(M/s)}p^{-(\nu+o(\nu))\lfloor M/(4s)\rfloor}=o(p^{-2})\) uniformly over \(s\le r\). Hence choose a suitable grouping for each stage, with \(\gg M/s\) nonconcentrated factors per frequency. The reserve size is now \(J=\lfloor n/(32rV\log p)\rfloor\) and the available repetitions satisfy \(I_s\ge p^{\alpha-[1+s(s-1)]\nu-o(\nu)}\); factors such as \(3^{s(s-1)}\) in this estimate are \(p^{o(\nu)}\). The displayed upper bound on \(\delta+[1+s(s-1)]\nu\), together with \(\alpha\to1\), gives a common fixed power margin \(I_s p^{-\delta}\ge p^{1/2}\) at all stages. Thus each nonconcentrated uniform Fourier factor is at most \(p^{-1/2}\), and the product over \(\gg M/s\) such groups is superpolynomially small. All exact logarithmic cancellations are still valid, since \(p>2r+2\).

Finally, reserve valuation and height estimates in Section 9 depended on \(r\) only through \(rJ\), so the same actual divisibility and \(O(rJM\log p)=O(n)\) overhead are valid. The square-depth starting construction may use the fixed optimal \(B=n^{\gamma_1}\), since \(\alpha\to1\) still supplies its fixed positive margin above \(p^{1/2}\). This proves the asserted gradually growing depth at the same leading height. It remains a genuine congruence compression only; it is not a fixed-shift squarefree theorem.

## 11. Sharper growing depth via short divisors

In the band \(n<p\), \(\alpha=\log n/\log p\to1\), the growth rate in Section 10 can be strengthened to depth
\[
 \gg\min\bigl((1-\alpha)^{-1/2},\sqrt{\log p}/\log\log p\bigr)
\]
at the very same leading optimal height, by counting **short divisors** rather than all divisors.

Set \(\nu_0=\max(4(1-\alpha),100(\log\log p)^2/\log p)\), \(K=\lfloor p^{\nu_0/2}\rfloor\), \(V=\lceil2K^2\rceil\), and now set \(\nu=\log V/\log p\) exactly. Put \(F=\lceil4p/K\rceil\), \(r=\lfloor1/(10\sqrt\nu)\rfloor\). Then \(\nu\to0\), \(r\to\infty\), \(\log V\ge 100(\log\log p)^2\) for large \(p\) (the floor and factor two give this inequality), \(V^2<p\), \(F=o(n)\), and \(\nu=\nu_0+O(1/\log p)\). Use the same genuine symmetric factors from Section 7. Their distinct label count now satisfies
\[
 M\gg K^2/(\log p)^2\gg V/(\log p)^2.
\]
Indeed the \(\gg K^2/(\log K)^2\) ordered prime pairs in \([K,2K]\) produce signed \(w\) with \(|w|\le V\) and \(p\pm w\) divisible by the corresponding primes. For any fixed signed \(w\), each of \(p\pm w\) is at most \(2p\) and has at most \(\log(2p)/\log K\) prime divisors in \([K,2K]\). Thus the number of representations per \(w\) is at most \((\log(2p)/\log K)^2\); taking absolute values costs at most a factor two.

For every nonzero integer \(N\) of magnitude \(\le p^3\), we claim uniformly
\[
 \#\{d\in[1,V]: d\mid N\}\ll V/(\log p)^8. \tag{11}
\]
Let \(Y=(\log p)^{10}\). The divisors in this range with a prime factor \(q>Y\) are at most \(V\sum_{q\mid N,\ q>Y}q^{-1}\ll V\log p/(Y\log Y)\), by the bound \(\log|N|/\log Y\) on the number of such prime factors. The remaining divisors are all \(Y\)-smooth. For \(\sigma=1-1/\log Y\), the elementary Rankin estimate gives their number at most
\[
 \Psi(V,Y)\le V^\sigma\prod_{q\le Y}(1-q^{-\sigma})^{-1}
 \le V \exp(-\log V/\log Y)(\log Y)^{O(1)}
 \ll V/(\log p)^9.
\]
Here the prime product bound follows by taking logarithms, using \(q^{-\sigma}\le e/q\), handling the finitely many small primes separately, and the prime harmonic sum \(O(\log\log Y)\). Also \(\log V/\log Y\ge10\log\log p\). This proves (11).

Run the entire actual bank construction of Section 9 with these parameters, choosing \(J=\lfloor n/(32rV\log p)\rfloor\) as before. For \(s=1\) take \(\delta=2\nu\), and for \(2\le s\le r\) use \(\rho=(s-1)(2s-1)\nu\), \(\delta=\rho+2\nu\). These satisfy the same geometric-series margin as in Section 10: \(\delta+[1+s(s-1)]\nu<1/10\) for all \(s\le r\), eventually. Because \(\nu\) was defined from \(V\) exactly, the integer \(h\) in the divisor equation for a concentrated label obeys a **uniform bounded range**. Indeed
\[
 V^2p^{\rho-\delta}=1,\qquad
 \sum_{j=0}^{s-2} V^{2j+2}p^{-\rho/(s-1)}
 \le O(s/V)=o(1),
\]
and the simultaneous pigeonhole constants in each coordinate are universal. At \(s=1\) use \(V^2p^{-\delta}=1\) directly. Thus the nonzero integer \(a+hp^2\) in every such equation has magnitude \(O(p^2)<p^3\). A concentrated \(x\le V\) must divide that integer (indeed \(x^2\) must), so (11) bounds its count by \(O(V/(\log p)^8)=o(M)\), uniformly over fixed other anchors, all frequencies, and all stages. This replaces the full divisor estimate in Section 10.

During random grouping the conditional probability of a concentrated group is therefore \(O((\log p)^{-6})\); the earlier union bound \(2^{O(M/s)}r_p^{\lfloor M/(4s)\rfloor}\) is \(o(p^{-2})\) uniformly, since \(M/s\gg V/((\log p)^2 r)\) and \(\log V\ge100(\log\log p)^2\). At each frequency \(\gg M/s\) groups are nonconcentrated. The available repetitions \(I_s=\lfloor J/(4V^{s(s-1)})\rfloor\) satisfy \(I_s p^{-\delta}\ge p^{1/2}\) uniformly for large \(p\), from \(\alpha\to1\), the bound \(1/10\) above, and \(\log(r\log p)=O(\log\log p)\). Consequently the Fourier products are again superpolynomially small. The actual divisibility, bank availability, valuation and numerator overhead \(O(rJM\log p)=O(n)\), and exact stage-by-stage log cancellation are unchanged from Section 9 (and \(p>2r+2\)).

The resulting rational \(U\) therefore satisfies \(U\equiv n!\bmod p^{2r+2}\) with the same leading optimal height at \(\kappa=1\), \(0.800654\ldots\,n\log n\), and smoothness cap \(o(n)\). In the proportional band the depth is now at least on order \(\sqrt{\log p}/\log\log p\). This is actual high-depth congruence compression only, not nonvanishing of the rational target or squarefree infinitude.
