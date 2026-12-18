# Growing numbers of exact prime-power witnesses in shifted factorials

*AI-assisted proof note. The shift is allowed to vary. This result does not prove infinitely many nonsquarefree values at any one prescribed squarefree shift.*

Fix an integer \(e\ge2\), a fixed reduced residue class \(a_0\bmod D\), and a constant \(0<\lambda\le3/(4(e+1))\). For sufficiently large \(X\), put
\[
 N=\big\lfloor(\log X)^{(e+1)/e}\big\rfloor,\qquad
 K=\left\lfloor\lambda\frac{\log X}{\log\log X}\right\rfloor .
\]
There are at least \(X^{1-\lambda(e-1/e)-o(1)}\) squarefree shifts \(c\in[X,2X]\), \(c\equiv a_0\bmod D\), for which there exist \(K\) distinct primes \(p_i\in[N,2N]\) and \(K\) distinct physical rows \(n_i\) with
\[
 \lceil p_i/2\rceil\le n_i<p_i,\qquad v_{p_i}(n_i!+c)=e .
\]
In particular, at square depth, \(\lambda=1/4\) gives \(\lfloor\log X/(4\log\log X)\rfloor\) growing witnesses for at least \(X^{5/8-o(1)}\) squarefree shifts. The same proof works slightly beyond the displayed \(\lambda\) endpoint by the ultrasmooth-modulus theorem below. An elementary version gives the claim for \(0<\lambda<1/(2(e+1))\).

## Select distinct primes and physical rows

The [late factorial image bound](factorial-residues-prime-power-girth.md) gives
\[
 \#\{n!\pmod {p^e}: \lceil p/2\rceil\le n<p\}
 \ \gg_e (p/\log p)^{e/(e+1)} .
\]
For each of the \(P\asymp N/\log N\) primes in \([N,2N]\), select exactly \(R\asymp_e (N/\log N)^{e/(e+1)}\) distinct unit residues and retain one late representative row per residue. Use a sufficiently small fixed constant in \(R\) to make this possible for every prime. Then \(R/K\to\infty\), since \(R\asymp_e\log X/(\log\log X)^{e/(e+1)}\). For any \(K\) distinct primes, the greedy selection of one row at each prime while avoiding earlier rows gives at least \((R-K)^K\) assignments of distinct rows.

## Count squarefree shifts with exact depths

For one assignment use the Chinese remainder theorem on \(c\equiv-n_i!\pmod {p_i^e}\) and the fixed initial congruence. This gives a reduced class modulo \(Q=D\prod_{i=1}^K p_i^e\), where \(p_i\nmid D\) for sufficiently large \(X\). We have \(Q\le X^{(e+1)\lambda+o(1)}\), and the largest prime-power factor of \(Q\) is polylogarithmic in \(X\).

We use [Mangerel, *Squarefree Integers in Arithmetic Progressions to Smooth Moduli*, Theorem 1.5 and its all-ultrasmooth-moduli refinement](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/squarefree-integers-in-arithmetic-progressions-to-smooth-moduli/775AB0CC7F91196125280810A63F0FD1): there is \(\kappa>0\) such that the cited squarefree asymptotic holds in every reduced class for \(Q\le X^{3/4+\kappa}\) when the complete prime-power factors of \(Q\) are \(X^\eta\)-bounded for a fixed sufficiently small \(\eta>0\). Apply it at \(X\) and \(2X\), using the fixed positive exponent margin in our range. The main density is bounded below by \(6/\pi^2\), since it is \(\prod_{\ell\nmid Q}(1-\ell^{-2})\) times the density of the progression. Hence the squarefree count in the assigned class is \(\gg X/Q\), uniformly. In the elementary range, the same follows from Möbius inversion with error \(O(\sqrt X)\).

For a selected \(p_i\), a hit of depth \(e+1\) removes just one of the \(p_i\) lifts of this class. Even without a squarefree restriction that removes only \(O(X/(Qp_i)+1)\) shifts. The summed cost is \(O(XK/(QN)+K)=o(X/Q)\), since \(K/N\to0\) and \(Q\le X^{3/4+o(1)}\). This gives the exact-depth result for each assignment. Write \(u(c)\) for the number of assignments that succeed for squarefree \(c\) in the fixed initial class; then
\[
 S:=\sum_c u(c)
 \gg X\binom PK \left(\frac{R-K}{(2N)^e}\right)^K
 = X^{1-\lambda(e-1/e)-o(1)}
\]
where the last equality specifies the exponential scale of the lower bound. Indeed \(\log P=((e+1)/e+o(1))\log\log X\) while \(\log R\) and \(\log K\) are both \((1+o(1))\log\log X\). The constant \(D\) is absorbed.

## Bound multiplicity when the number of witnesses grows

Let \(m(c)\) count all primes in the interval for which \(c\) matches any one of the selected unit residues, without demanding squarefreeness, exactness, or distinct rows. Each prime supplies at most one of its representative rows, so \(u(c)\le\binom{m(c)}K\). Choose a fixed small \(\delta>0\) with \((1+\delta)(e+1)\lambda<1\), and put \(T=\lceil(1+\delta)K\rceil\). If \(m\ge T\), then \(\binom mK\le\binom TK\binom mT\). A \(T\)-fold assignment has modulus \(<X\), and its class contains at most \(2X/\prod p_i^e\) shifts irrespective of squarefreeness. Consequently
\[
 \sum_{c:\,m(c)\ge T}u(c)
 \ll X\binom TK\binom PT(R/N^e)^T
 \le X^{1-(1+\delta)\lambda(e-1/e)+o(1)}
 =o(S).
\]
For \(m(c)<T\), the multiplicity is at most \(\binom TK=\exp(O(K))=X^{o(1)}\). Hence there are at least \(X^{1-\lambda(e-1/e)-o(1)}\) distinct shifts, as claimed.

This extends the [earlier fixed-number count](factorial-residues-prime-power-girth.md#a-count-of-squarefree-shifts-with-several-late-witnesses). The factorial image input is unchanged. The new part is that the number of **distinct exact-depth witnesses grows**, and the counting argument remains uniform at that scale without discarding the distinct-row requirement. None of the counted primes is forced to recur as the shift changes.
