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
