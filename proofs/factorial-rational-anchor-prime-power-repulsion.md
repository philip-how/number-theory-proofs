# Repulsion of repeated factorial square hits near rational cutoffs

*AI-assisted proof note, December 2026. This is an exclusion of nearby pairs of actual prime-power contacts. It does not control the isolated owner in a cutoff window.*

Let \(e\ge2\) be fixed, and let \(a/m\in(0,1)\) be reduced. Set \(r=\lfloor ap/m\rfloor\); no congruence restriction on \(p\bmod m\) is required. Take a fixed \(B>0\) and offsets \(|h_i|\le B\log p/\log\log p\). If two distinct offsets \(h_1<h_2\) both have actual contacts
\[
 p^e\mid (r+h_i)!+c_i \quad(i=1,2),
\]
with fixed nonzero shifts and \(c_1\) squarefree, then for fixed denominator \(m\) their gap is greater than
\[
 (e-\varepsilon)\frac{\log p}{\log\log p}
\]
for every fixed \(\varepsilon>0\) and all large \(p\). The same assertion is uniform when \(\log m=o(\log\log p)\). The squarefree condition here can be replaced by prime-to-\(m\), but is convenient for menus containing many shifts.

## The exact transfer and its denominator

Write \(b=ap-mr\) and \(u_j=mj-b\), so \((b,m)=1\) for prime \(p>m\). Let \(g=h_2-h_1\), \(U=\prod_{h_1<j\le h_2}u_j\) and \(L=\operatorname{lcm}_{h_1<j\le h_2}|u_j|\). In the windows used here all \(u_j\) are nonzero \(p\)-units, and the physical rows lie in \([0,p)\). The ratio of the true factorials is \(\prod(u_j+ap)/m^g\). Its inverse-factor expansion at depth \(e\) gives
\[
 c_1 U\equiv c_2 m^g R_e(p)\pmod{p^e},\qquad
 R_e(T)=\sum_{i=0}^{e-1}(-aT)^i h_i(1/u_{h_1+1},\ldots,1/u_{h_2}),
 \tag{1}
\]
where \(h_i\) on the right denotes the complete homogeneous polynomial. Its denominators are cleared by \(L^{e-1}\).

A useful generic bound on this least common multiple is
\[
 L\ \bigm|\ \frac{|U|}{(g!)_{(m)}}\operatorname{lcm}(1,\ldots,g),
 \tag{2}
\]
where \((g!)_{(m)}\) removes the factors at primes dividing \(m\). For a prime \(\ell\nmid m\), every full level \(\ell^k\le g\) supplies at least \(\lfloor g/\ell^k\rfloor\) multiples in the progression. Each level above \(g\) up to the largest power in a term supplies at least one. This proves (2) by valuations, since primes dividing \(m\) divide no \(u_j\). If \(H=B\log p/\log\log p\), it follows that \(\log L=O(H(1+\log m))\), by Stirling and \(g\log(H/g)=O(H)\).

For fixed or subpower-logarithmic \(m\), \(\log L=o(\log p)\). In the claimed gap range \(|U|\le p^{e-\varepsilon+o(1)}\), \(m^g=p^{o(1)}\), and \(|R_e(p)|\le p^{e-1+o(1)}\). Thus the cleared difference in (1) is smaller in magnitude than \(p^e\); the congruence must be exact rational equality. If \(g\ge2\), take any prime \(\ell\mid m\). Every \(u_j\) is an \(\ell\)-unit, so \(R_e(p)\) is integral at \(\ell\); the right side has valuation at least \(g\), but the left side has valuation at most 1. If \(g=1\), the ratio \(|ap/u_{h_2}|=p^{1-o(1)}\) makes the last term of \(R_e(p)\) dominate, ruling out equality by size. This proves the repulsion.

## Growing denominators and a major-arc consequence

If instead \(m\le(\log p)^A\) for fixed \(A>0\), then \(\log L\le A g\log\log p+o(\log p)\). To check the stronger bound, use (2) and
\(\sum_{\ell\mid m}\log\ell/(\ell-1)=O(\log\log(3m))\): split at \(\log m\), bound the lower prime sum by the elementary Chebyshev estimate and partial summation, and the upper tail by \(\log m/(\log m-1)\). The same proof gives repulsion at gap \(\kappa\log p/\log\log p\) whenever
\[
 \kappa<\min\{e/(1+eA),\,1/(eA)\}.
\]
The two bounds make each side of (1) smaller than \(p^e\) after denominator clearing.

For example, fix \(0<\gamma<1\) and \(B>0\). For all but \(o(X)\) rows \(X\le n\le2X\), **no** positive squarefree shift \(c\le X^\gamma\) has a square owner \(p>n\) in the anchored windows
\[
 \left|n-\frac{ap}{m}\right|\le B\frac{\log p}{\log\log p},
 \qquad 0<a<m,\quad (a,m)=1,\quad
 m\le Q=o\!\left(\sqrt{\frac{\log X}{\log\log X}}\right).
\]
Indeed take \(e=2\) and \(A=1/2\), allowing an extra \(\gamma\) in both cleared height exponents. Any fixed \(\kappa<1-\gamma\) then gives a repulsion distance, even for distinct shifts in the permitted range. Each prime and anchor has \(O_{\gamma,B}(1)\) owner rows. Such primes have \(X<p\ll QX\), and a prime \(p\) has \(O(Q^2X/p+Q)\) possible anchors in the row block. Summing this against the elementary prime-count bound gives \(O_{\gamma,B}(Q^2X\log(2Q)/\log X)=o(X)\). This leaves the minor arcs and the unrestricted isolated-owner problem open.

## Fixed shifts that are not squarefree

For fixed nonzero \(c_1,c_2\), any exact equality in (1) with \(g\ge2\) forces \(m^g\mid c_1\). Thus only bounded \(m,g\) need extra consideration. In that regime all coefficients of \(R_e\) have polylogarithmic numerator and denominator heights; any nonconstant \(R_e(p)\) has size at least \(p^{1-o(1)}\), and cannot equal the polylogarithmic left side after dividing by \(m^g\). For \(e\ge3\), \(R_e\) is always nonconstant: if its linear coefficient vanishes then \(h_1(1/u_j)=0\), while \(2h_2=h_1^2+\sum_j u_j^{-2}>0\). Hence the fixed-window repulsion for \(e\ge3\) also holds for arbitrary fixed nonzero shifts.

For \(e=2\), constancy occurs exactly when \(\sum_j1/u_j=0\). If an odd prime \(\ell\) divides \(m\), a complete block of length \(\ell^k\) in this progression has reciprocal sum congruent to \(\ell^k/U_0\bmod\ell^{k+1}\), where \(U_0\) is its first (unit) denominator. This follows by splitting into \(\ell\) equal subblocks and expanding in the shift between them: the linear shifts sum to a multiple of \(\ell\). The same doubling argument works at 2 if \(4\mid m\). For a general number of terms \(g\), consecutive blocks of length \(\ell^{v_\ell(g)}\) have the same scaled residue modulo \(\ell\), so the sum has finite valuation \(v_\ell(g)\), and is nonzero. Only \(m=2\) remains. Then \(u_j=2j-1\) and the reciprocal sum vanishes exactly when the interval is paired symmetrically into opposite odd denominators. In that case the fixed ratios \(c_1 U=c_2 2^g\) really can produce a shared reflected square; it is the exact transfer exception, and is impossible for squarefree \(c_1\) when \(g\ge2\).
