# Distinct factorial jets modulo a prime

*AI-assisted proof note. These are coefficients of formal polynomials over \(\mathbb F_p\), not digits of \(n!\) modulo \(p^k\). The exclusion of formal collisions does not exclude an unpaired prime-square divisor of \(n!+c\).*

For an odd prime \(p\), define
\[
 J_n(T)=\prod_{i=1}^n(T+i)\pmod{T^k},\qquad 1\le n<p,\quad 2\le k<p .
\]
If \(I\subset[1,p-1]\) is an interval of \(N\) rows, let \(m\) be its number of different jets, with or without identifying signs. With \(h_2\) the binary entropy, for \(N\ge2\),
\[
 m \ \ge\ N^{k/(k+1)}
 \exp\!\left(-\frac{k h_2(1/N)+\log 2}{k+1}\right),
\]
where the \(\log2\) can be omitted when signs are not identified. Thus \(k\sim\log N\) already gives at least \((e^{-1}+o(1))N\) distinct classes and \(k/\log N\to\infty\) gives \((1-o(1))N\). A variable-length argument below improves the deficit to \(O_\theta(1)\) when \(k\ge\theta N\) for any fixed \(\theta>0\). For \(k=2\), the independent incidence bound \(N-1\le3m^{4/3}+2m\) holds for unsigned classes.

At large jet depth the structure is much more rigid:

- If \(6k>p+8\), any signed collision \(J_m=\pm J_n\) between distinct rows has \(m=p-1-n\). Every such fiber has size at most two, and its factorial coordinate satisfies \(a^2=\pm1\). Independently of the entropy bound, this limits such collisions to \(O(N^{2/3})\) rows of an \(N\)-row interval.
- In any signed collision the circular gap \(\min(|m-n|,p-|m-n|)\) is at least \(2k-2\). In particular all jets on \(1\le n<p\) are distinct up to sign for \(k\ge\lfloor(p-1)/4\rfloor+2\).

## Edge walks and entropy

By Newton's identities a jet is equivalent to \((a,b_1,\ldots,b_{k-1})\), where \(a=n!\bmod p\) and \(b_s=\sum_{i=1}^n i^{-s}\bmod p\). Use the different tuples as vertices and the \(N-1\) consecutive changes as directed edges. The edge at step \(j\) multiplies the first coordinate by \(j\) and adds \(j^{-s}\) to the remaining coordinates; its label \(j\) identifies the edge. We may take the first coordinate up to sign throughout.

No nonempty true closed walk has length less than \(k\): the reciprocal power sums through its length would all vanish, forcing the elementary product of nonzero reciprocals to be zero. Thus a true walk of length at most \(k\) is a simple path or a simple cycle. From its endpoints and its length the reciprocal power sums through order \(k-1\), together with the product if needed, determine the unordered multiset of labels. From a specified start those edges reconstruct a simple path or cycle uniquely. For a true walk of length at most \(k-1\), even the length is unnecessary: pad the reciprocal multiset with zeros up to size \(k-1\), recover it by Newton's identities, and discard zeros. For length \(k\) exactly, the product is known up to sign in the signed graph, allowing at most two true walks.

Add a distinguished closing edge to balance the directed multigraph. Let \(\pi(v)=d(v)/N\), proportional to the out-degree, and \(\delta=\log N-H(\pi)\ge0\). Start a walk in stationarity and choose outgoing edges uniformly. At each position the closing edge has probability \(1/N\). For a fixed length \(k\) the entropy is \(H(\pi)+k\delta\). Specify the two endpoints and the binary mask of closing-edge positions. If the mask contains a closing edge, each true segment is shorter than \(k\) and uniquely determined. Otherwise the one entire segment is determined, with at most one extra bit in the signed case. Thus \((k+1)\delta\le\log N+k h_2(1/N)\) with the extra \(\log2\) only for signed classes, proving the first bound.

For the variable-length refinement, take \(2\le k\le N\), choose the length uniformly in \(0,\ldots,k-1\), and set \(\ell=(k-1)/2\). The entropy, including the initial vertex even at length zero, is \(\log k+H(\pi)+\ell\delta\). Endpoints and the number \(R\) of closing edges determine the entire walk: the successive true segments have prescribed endpoints and length \(<k\), and the just-proved reconstruction works without specifying their lengths. Since \(\mathbb E R=\ell/N\), its entropy is at most \(g(\ell/N)\), where \(g(x)=(1+x)\log(1+x)-x\log x\); compare with the geometric distribution of that mean by nonnegativity of relative entropy. Therefore
\[
 \delta\le\frac{\log(N/k)+g(\ell/N)}{\ell+1}.
\]
Also \(N-m\le N\delta/(2\log2)\) because \(d\log d\ge(2\log2)(d-1)\) for positive integer \(d\). This gives the stated bounded deficit. If \(k>N\), jets are all distinct by degree, since an interval gap is \(<k\).

Over the full rows \(n=0,\ldots,p-1\) with unsigned coordinates, the method sharpens further. Here \(N=p\), the closing edge adds no harmonic coordinates and multiplies the factorial coordinate by \(-1\) by Wilson's theorem. A walk of length at most \(k-1\) cannot cross this edge twice: the intervening true segment would connect the first row to the last with zero harmonic differences, so Newton's identities force an empty segment, but the endpoint factorial coordinates differ. The pair of endpoints recovers the genuine multiset from the harmonic power sums and determines whether the closing edge occurs from the sign of the factorial-coordinate ratio divided by the true product. Thus the endpoints alone reconstruct the walk, even if its length is unspecified. Applying the entropy argument to any length distribution on \(0,\ldots,k-1\), and choosing the distribution proportional to \(\exp(j\delta)\), gives \(\sum_{j=1}^k\exp(j\delta)\le p\).

For \(k=2\), use the points \((1/a',b')\) and lines \(y=ax+b\) from the unsigned state set. A true edge gives \(b'=b+a/a'\); distinct edges give distinct incidences since the pair determines \(j=a'/a\). Apply [Lewko, Theorem 1(3)](https://arxiv.org/html/2609.27023v3), in the range \(m^2\le p^2\), to get \(N-1\le3m^{4/3}+2m\).

## Off-center rigidity at precision greater than \((p+8)/6\)

Write \(h=m-n\) for a putative signed collision, and let
\[
 D(X)=\prod_{j=n+1}^{n+h}(X-j),\qquad
 B(X)=\prod_{j\in\mathbb F_p\setminus\{n+1,\ldots,n+h\}}(X-j),\qquad
 \ell=p-h .
\]
Thus \(DB=X^p-X\). Here \(D(X)\equiv c_0\bmod X^k\) for \(c_0=(-1)^h\sigma\ne0\), and \(B(X)\equiv -c_0^{-1}X\bmod X^{k+1}\). The roots of each polynomial are consecutive along its respective arc in \(\mathbb F_p\), with both arcs symmetric under \(X\mapsto a-X\), where \(a=2n+h+1\) in \(\mathbb F_p\).

Suppose \(a\ne0\). The derivative \(D'\) has zeros of order at least \(k-1\) at \(0,a\), as does \(B''\). Both are nonzero: \(1\le h\le p-2\) and \(2\le\ell<p\). Put \(W=[X(X-a)]^{k-1}\), \(U=D'/W\), \(V=B''/W\); then \(h\ge2k-1\), \(\ell\ge2k\), and \(r=\deg U+\deg V=p-4k+1\).

At all roots \(t\) of \(B\) except \(0,a\), differentiating \(DB=X^p-X\) once and twice gives \(D(t)^2 V(t)=2U(t)\). On adjacent roots \(t,t+1\) of \(B\), the ratio \(D(t+1)/D(t)\) is \((t-n)/(t-n-h)=R_1(t)/R_2(t)\); neither factor vanishes on such a pair. Of the \(\ell-1\) adjacent pairs on the complementary arc, at most four touch \(0\) or \(a\). Consequently
\[
 \Phi(X)=U(X+1)V(X)R_2(X)^2-U(X)V(X+1)R_1(X)^2
\]
vanishes at at least \(\ell-5\) distinct points. If \(6k>p+8\), then \(\ell-5>r+2\ge\deg\Phi\). Therefore \(\Phi=0\) and \(U/(VD^2)\) is invariant under translation by one. Its valuation is the same integer \(\nu\) at every \(t\in\mathbb F_p\), so
\[
 r\ \ge\ \sum_{t\in\mathbb F_p}|v_t(U/V)|
   =h|2+\nu|+\ell|\nu|
   \ \ge\ 2\min(h,\ell)\ \ge\ 4k-2.
\]
This contradicts \(r=p-4k+1\).

For a separate restriction at any depth, write \(t\) for the least absolute representative of \(a\). Symmetry gives \(D(X+a)/D(X)\equiv(-1)^h\bmod X^k\). After cancellation the quotient has numerator and denominator degrees at most \(|t|\), because a cyclic interval and its translate differ by at most \(|t|\) roots on either side. If \(0<|t|<k\), the flatness would make the quotient constant, contrary to a proper nonempty root set being translation-invariant. Thus an off-center collision also needs \(|t|\ge k\).

Under the asserted large-depth condition \(a=0\), which for genuine rows means \(n+m+1=p\). Wilson's theorem gives \(n!m!\equiv(-1)^{n+1}\bmod p\), so any row in a signed collision has \(n!\) among at most four values, the solutions of \(z^2=\pm1\). For each fixed nonzero value, sort its occurrences in the interval: the number of adjacent gaps \(h\le H\) is at most \(\sum_{h\le H} h\), since \(P_h(n)=1\) has at most \(h\) starts. There are at most \(N/H\) longer gaps. With \(H\) of order \(N^{1/3}\), at most \(O(N^{2/3})\) rows belong to the candidate values. Each row has only one possible reflected partner. This proves the near-injectivity statement.

## Short gaps and a consecutive-root moment matrix

For any set of \(s\) consecutive points modulo \(p\), its moment matrix indexed \(0\le i,j\le d\), with entries equal to the sum of powers of order \(i+j\), is nonsingular if \(d<s\) and \(s+d<p\). Translation does not affect the determinant. For the set \(0,1,\dots,s-1\), the monic degree-\(j\) orthogonal polynomial is the monic normalization of
\[
 \Delta^j[(x)_{\underline j}(x-s)_{\underline j}],
\]
where \(\Delta f(x)=f(x+1)-f(x)\) and \((x)_{\underline j}=x(x-1)\cdots(x-j+1)\). Summation by parts \(j\) times has no boundary terms since the bracket vanishes on \(0,\ldots,j-1\) and \(s,\ldots,s+j-1\). The leading coefficient is \((2j)!/j!\). Pairing against \(x^j\) and using Vandermonde's binomial convolution gives the squared monic norm
\[
 \frac{(j!)^4}{(2j)!}\binom{s+j}{2j+1}
 =\frac{(s+j)!}{(s-j-1)!(2j+1)\binom{2j}{j}^2}.
\]
All these norms are nonzero under the stated inequalities. Their product is the moment determinant.

If the original arc is the shorter one and \(h\le2k-3\), compare \(D\) and \(D-c_0\). If \(k>h\) the latter cannot be divisible by \(X^k\). Otherwise use \(d=h-k+1\). The first \(2d\le h-1\) power sums agree by Newton's identities, so their moment matrices coincide. But \(D-c_0\) has at most \(h-k+1=d\) distinct roots over the algebraic closure due to the multiple zero at the origin. Its matrix has rank at most \(d\), a contradiction because \(h\le(p-1)/2\) gives the nonsingularity conditions.

If the complementary arc is the shorter one and \(\ell\le2k-2\), compare \(B\) and \(B+c_0^{-1}X\), whose first \(\ell-2\) power sums agree. This time the multiple zero has order at least \(k+1\). If \(k+1>\ell\) we are done by degree; otherwise take \(d=\ell-k\). Again \(2d\le\ell-2\), the consecutive-root matrix has full rank and the new matrix has rank at most \(d\). This proves the asserted short-gap and injectivity bounds. It makes no claim about the integer factorials' second digits. A separate direct coefficient recurrence checked the two threshold statements for every prime from 5 to 997; no signed collision occurred at either threshold in that finite check.
