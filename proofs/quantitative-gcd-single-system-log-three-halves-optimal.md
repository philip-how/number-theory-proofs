# Single-system quantitative gcd and exact log-three-halves prime-grid cutoff

1 January 2027. This sharpens the [preceding quantitative gcd bound](quantitative-gcd-and-polylog-prime-seed-period.md) by eliminating its entire discretization cost. The normalized inequalities all have simultaneously explicit coefficients depending on just a single common height parameter. It yields a genuine prime-grid cutoff of order \((\log L)^{3/2}\) on any prescribed fixed positive fraction of seeds, and an almost-all cutoff with arbitrarily slowly diverging loss. It is not a fixed-shift squarefree-infinitude theorem.

## 1. Quantitative gcd exception count

Fix multiplicatively independent positive integers \(A,B>1\), \(C=\log(AB)\), and \(0<\tau<1\) sufficiently small. We prove
\[
 \#\{N\ge1:\log\gcd(A^N-1,B^N-1)\ge\tau N\}
                      \le\exp(O_{A,B}(\tau^{-2})).
\]
As in the earlier proof take \(m=\lceil 2C/\tau\rceil+1\), \(r=(m+1)^2-1\). At a candidate exponent \(N\) put \(G=\gcd(A^N-1,B^N-1)\), \(X=A^N,Y=B^N\), and the primitive integer vector with coordinates
\[
 x_{ij}=(X^iY^j-1)/G,\qquad 0\le i,j\le m,\quad(i,j)\ne(0,0).
\]
The vector is primitive by its coordinates \(x_{10},x_{01}\); put \(x_{00}=0\) for notation. Its height \(H=(e^{mCN}-1)/G\) satisfies
\[
                       \log H\le N(mC-\tau).
\]
Use the coordinate forms at the real place and the forms \(x_{ij}-x_{mm}\), indexed by \((i,j)\ne(m,m)\) including \((0,0)\), at every prime dividing \(AB\), exactly as in the preceding proof. The latter forms give a unimodular system; \(p\nmid G\) at these primes, and each local vector max norm is 1. All forms have coefficients \(0,\pm1\), form height 1, degree 1, determinant absolute value 1, with at most \(2r\) distinct forms. Multiplicative independence ensures all actually evaluated forms are nonzero.

Write \(t_{ij}=i\log A+j\log B\). For the archimedean normalized ratio there is the exact inequality
\[
 \frac{|x_{ij}|}{H}
   = \frac{e^{Nt_{ij}}-1}{e^{NmC}-1}
   \le e^{-N(mC-t_{ij})},
\]
because \(0<t_{ij}\le mC\) for the indicated coordinates. At a finite place \(p\mid AB\), the normalized ratio is at most
\[
 |(X^iY^j-X^mY^m)/G|_p
  \le |X^iY^j|_p
  =\exp(-N(i v_p(A)+j v_p(B))\log p).
\]
Introduce nonnegative fixed weights \(w_{iv}\) for all forms and places, namely \(mC-t_{ij}\) at infinity and \((i v_p(A)+j v_p(B))\log p\) at finite \(p\). The sum of these weights is exactly
\[
 W=\sum_{v,i}w_{iv}=(r-1)mC.
\]
Indeed the real coordinate sum is \(rmC-\sum_{(i,j)\ne(0,0)}t_{ij}\), while summing the finite-place weights over all such places recovers \(\sum_{(i,j)\ne(m,m)}t_{ij}\); the latter omits precisely the \(mC\) term and includes the zero term.

For each candidate with \(H>1\), every logarithmic normalized form ratio divided by \(\log H\) is therefore at most \(-w_{iv}/(mC-\tau)\). The choice of \(m\) ensures \(r\tau\ge2mC\), hence \((r+1)\tau\ge2mC\) and
\[
                       \frac{W}{mC-\tau}\ge r+1.
\]
Set a single fixed system of real exponents
\[
                       d_{iv}=-(r+1/2)w_{iv}/W.
\]
Its sum is exactly \(-r-1/2\); all \(d_{iv}\le0\); and each is at least the corresponding actual normalized logarithmic ratio. Thus EVERY candidate satisfies the same normalized form inequalities, without capping, rounding, or selecting any grid.

Apply directly the Evertse–Ferretti quantitative Subspace Theorem, Theorem 3.1, formulas (3.1)–(3.10), Ann. of Math. 177 (2013), 513–590, [doi:10.4007/annals.2013.177.2.4](https://doi.org/10.4007/annals.2013.177.2.4), with its parameter \(1/2\), form height and degree 1, determinant constants 1, and \(R\le2r\) distinct forms. All field data are rational, so Galois suprema are trivial. Above its height threshold \(r^{2r}\), this ONE system lies in at most
\[
 10^9\,2^{2r}r^{14}(1/2)^{-3}
 \log(3(1/2)^{-1}R)\log((1/2)^{-1}\log(3R))=\exp(O(r))
\]
proper rational subspaces. The coefficients \(d_{iv}\) are legitimate real exponents; no rational approximation or dependence on \(N\) is involved.

Each such proper subspace has a nonzero rational linear relation among the coordinates. Multiplying by \(G\) gives a nonzero exponential polynomial in \(N\) with at most \(r+1\) pairwise distinct positive bases \(A^iB^j\) including 1. By dividing by the smallest nonzero-coefficient base and applying Rolle's theorem inductively to the derivative, such a polynomial has at most \(r\) distinct real zeros. Hence at most \(r\exp(O(r))\) candidate integers have height above the threshold.

At smaller height (including \(H=1\) and possible equality at the threshold), \(G\le\min(A^N,B^N)\) yields \(H\ge\tfrac12\exp(mCN/2)\). Therefore \(H\le r^{2r}\) implies \(N=O_{A,B}(m\log m)\). Combining gives the claimed \(\exp(O_{A,B}(\tau^{-2}))\) bound because \(r=O_{A,B}(\tau^{-2})\). Again the result controls the NUMBER of exceptional exponents, not their largest location.

## 2. Almost-all cutoff with arbitrarily slowly divergent loss

Apply this stronger result to the [prime-weighted seed-grid theorem](prime-weighted-seed-period-log-three-halves.md) with \(A=a,B=|c|^2\) and \(Y=\lfloor\exp((\log L)^2)\rfloor\). Let \(g(L)\to\infty\) be any positive function with \(g(L)=o(\sqrt{\log L})\) (it can diverge arbitrarily slowly). Take
\[
    \tau=\frac{\sqrt{g(L)}}{\sqrt{\log L}},\qquad
    T=\left\lfloor\frac{(\log L)^{3/2}}{g(L)}\right\rfloor.
\]
Then \(\tau\to0,\ T<L,\ \tau T/\log L=O(g(L)^{-1/2})\to0\). The improved exceptional exponent count is \(\exp(O(\log L/g(L)))=L^{o(1)}\), so only that many auxiliaries are removed. The full preceding proof applies unchanged: both low-period types are included, prime-weighted hole/depth exceptions are \(o(Y/\log Y)\) as above, and \(H\le T^T=Y^{o(1)}\), \(\ell\nmid H\) and \(\log Y=o(\sqrt L)\). The total source inventory remains \(O(L(\log L)^3)\), as used for large-modulus spacing. Thus almost every prime seed at each retained ordinary auxiliary requires a nonzero weighted low-residue source with \(e>T\). The source-union lower bound is
\[
       \gg \frac{L}{\log L}\frac{T}{\log\log(3T)}
       \gg \frac{L\sqrt{\log L}}{g(L)\log\log L}
\]
under positive-density ordinary supply, at logarithmic prime height \(O_{a,c}(YL)\). The earlier polynomial-height regime still permits \(T\asymp\log L\).

## 3. Exact order \((\log L)^{3/2}\) on any fixed desired fraction

For any fixed \(0<\eta<1\), choose an absolute-for-\(a,c\) constant \(K>0\) large enough that the improved gcd bound with \(\tau=K/\sqrt{\log L}\) is at most \(L^{1/2}\). Then use \(T=\lfloor\kappa(\log L)^{3/2}\rfloor\) with \(\kappa>0\) a sufficiently small constant depending on \(a,c,\eta,K\).

The same prime-weighted anomaly proof gives \(\ll_{a,c}(\tau T/\log L)Y/\log Y+o(Y/\log Y)=O_{a,c}(K\kappa)Y/\log Y+o(Y/\log Y)\) possible prime exceptions. The other target matching and spacing errors remain little-o, with constants uniform over all retained ordinary auxiliaries. By the prime number theorem \(\pi(Y)-\pi(Y/2)\sim Y/(2\log Y)\). Take \(\kappa\) small enough to bound the first term by at most, say, \(\eta Y/(4\log Y)\). Then for all sufficiently large \(L\), each ordinary auxiliary outside the discarded at most \(L^{1/2}\) primes has at least a fraction \(1-\eta\) of these prime seeds requiring an actual nonzero low-residue source of normalized period \(e>\kappa(\log L)^{3/2}-1\).

For positive-density ordinary supply, the resulting union contains \(\gg L\sqrt{\log L}/\log\log L\) distinct actual primes at logarithmic height \(O_{a,c}(YL)\), by the capacity proof of the preceding note. No fixed-shift squarefree conclusion follows; this is a quantitative rate in a real-prime incidence theorem.