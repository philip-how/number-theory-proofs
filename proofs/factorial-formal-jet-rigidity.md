# Distinct factorial jets modulo a prime

*AI-assisted proof note. These are coefficients of formal polynomials over \(\mathbb F_p\), not digits of \(n!\) modulo \(p^k\). The exclusion of formal collisions does not exclude an unpaired prime-square divisor of \(n!+c\).*

For an odd prime \(p\), define
\[
 J_n(T)=\prod_{i=1}^n(T+i)\pmod{T^k},\qquad 1\le n<p,\quad 2\le k<p .
\]
If \(I\subset[1,p-1]\) is an interval of \(N\) rows and \(m=|\{J_n:n\in I\}|\), then
\[
 m\ \ge\ \frac{NA}{N+A},\qquad
 A=(N^k/k!)^{1/(k+1)} .
\]
For \(k=2\), the sharper incidence estimate \(N-1\le3m^{4/3}+2m\) holds. These general bounds already give \(\gg N/\log N\) values for \(k\) near \(\log N\).

At large jet depth the structure is much more rigid:

- If \(6k>p+8\), any signed collision \(J_m=\pm J_n\) between distinct rows has \(m=p-1-n\). Every such fiber has size at most two; on an interval of \(N\) rows there are \(N-O(N^{2/3})\) distinct jets even after identifying both signs.
- In any signed collision the circular gap \(\min(|m-n|,p-|m-n|)\) is at least \(2k-2\). In particular all jets on \(1\le n<p\) are distinct up to sign for \(k\ge\lfloor(p-1)/4\rfloor+2\).

## Lower bounds via edges

By Newton's identities a jet is equivalent to \((a,b_1,\ldots,b_{k-1})\), where \(a=n!\bmod p\) and \(b_s=\sum_{i=1}^n i^{-s}\bmod p\). Use as vertices the different tuples, and as directed edges the \(N-1\) consecutive changes. An edge at step \(j\) multiplies the first coordinate by \(j\) and adds \(j^{-s}\) to the remaining coordinates. Its label \(j\) identifies the edge. Given the endpoints of a length-\(k\) walk, they identify the product of its labels and the first \(k-1\) power sums of their inverses. They therefore determine the unordered multiset of all \(k\) labels, and at most \(k!\) walks.

Delete a simple directed path from the initial to the terminal vertex, obtained by loop-erasing the original trail; if these vertices coincide there is nothing to delete. The remaining directed multigraph is balanced and has \(M\ge N-m\) edges. If \(M=0\) the desired bound is immediate. Otherwise take the stationary random walk whose initial vertex has probability \(d(v)/M\) and each outgoing edge is chosen uniformly. For \(k\) steps the entropy of the edge sequence is
\[
 \log M+(k-1)\sum_v(d(v)/M)\log d(v)
 \ \ge\ \log M+(k-1)\log(M/m).
\]
The inequality follows from the entropy of a distribution on at most \(m\) vertices. The support therefore contains at least \(M^k/m^{k-1}\) walks. Comparing with \(k!m^2\) yields \(m\ge A(1-m/N)^{k/(k+1)}\ge A(1-m/N)\) and the claimed estimate.

For \(k=2\) use the points \((1/a',b')\) and the lines \(y=ax+b\) from the same state set. A true edge produces the incidence \(b'=b+a/a'\), and distinct true edges produce distinct incidences since the pair determines \(j=a'/a\). Apply [Lewko, Theorem 1(3)](https://arxiv.org/html/2609.27023v3#Thmtheorem1), in the range \(m^2\le p^2\), to get the displayed bound.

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
