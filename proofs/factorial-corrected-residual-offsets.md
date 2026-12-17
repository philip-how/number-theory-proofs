# Recovering factorial offsets from corrected Wilson residues

*AI-assisted proof note, December 2026. The result is recovery from a specific arithmetic residue, not a distribution theorem for that residue. Short-window uniqueness of actual contacts can often already be proved by comparing factorial products; the point here is injectivity of the rational square-gate certificates, without assuming their tame factorial roots actually occur.*

We use an anchor \(r=(p-1)/e\), with a fixed step \(e\ge2\). Let \(c\ne0\) range over a fixed finite set of integer shifts. Suppose the square gate at this anchor takes the form
\[
 L\equiv\varepsilon T[1+\lambda p(H_n-W+C_0)]\pmod{p^2},
 \qquad L=B_p(-c)^g U^g,\quad T=V^g ,
 \tag{1}
\]
where \(\varepsilon=\pm1\) is fixed or selected by the tame marker, \(p\nmid B_p\), the coefficient \(C_0\) depends on \(p\) but not the offset or shift, and \(\lambda=1\) or \(1/2\). Here \(W=((p-1)!+1)/p\), \(H_j=\sum_{i=1}^j1/i\bmod p\), and \(V/U\) is the signed tame transfer from \(r!\) to \(n!\). The factorial's own tame root is required to turn (1) into a sufficient square test. The discussion below only assumes the integer marker \(p\mid L-\varepsilon T\) when defining possible certificates.

These gates include the [thirds, quarters and sixths congruences](factorial-jacobi-anchor-square-gates.md), the [octic signed gate](factorial-octic-anchor-square-test.md), and the [fifth Gauss-trace gate](factorial-rational-anchor-gauss-lifts.md). The following generic size bounds suffice:
\[
\begin{array}{c|c|c|c|c}
 e&g&B_p&\lambda& |B_p|\ll p^\tau\\ \hline
3&3&A&1&\tau=1/2\\
4&2&2b&1/2&\tau=1/2\\
5&5&T_{\rm G}&1&\tau=3/2\\
6\ (r\ {\rm odd})&3&A^2&1/2&\tau=1\\
8&4&8a^2d&1/2&\tau=3/2 .
\end{array}
\]
Here \(A\) is the cubic trace, \(b\) the even Gaussian coordinate at quarters, \(T_{\rm G}\) the integer Gauss trace, and \(a,d\) the indicated octic coordinates in that note. At quarters the equivalent normalization
\[
 4b^2(n!U/V)^4\equiv 1+p(H_n-W+1/(2b^2))
\]
follows from the usual coefficient \(4a^2\) by \(a^2+b^2=p\); taking the signed square root gives (1). For sixths with odd \(r\) the usual sign in the sixth-power gate is \(+1\), and its coefficient \(A^4\) is a square, so the signed square root again gives (1).

## Backward offset recovery

Write \(n=r-h\), \(h\ge0\), so that \(V=e^h\), \(U=\prod_{i=0}^{h-1}(-ei-1)\), and define
\[
 Z=H_r-W+C_0\bmod p,\qquad
 O_h=\sum_{i=0}^{h-1}\frac1{ei+1},\qquad k=\frac{L-\varepsilon T}{p}.
\]
Since \(H_{r-h}\equiv H_r+eO_h\bmod p\), the square-gate certificate is the rational
\[
 Z_h=\frac{\varepsilon k}{\lambda e^{g h}}-e O_h\equiv Z\pmod p.
 \tag{2}
\]
The essential normalization is to put the fixed Gaussian, Jacobi or Gauss correction inside \(Z\). Leaving it in the representative needlessly introduces large denominators.

Suppose \(0\le h\le \alpha\log p/\log\log p\) and \(\tau+g\alpha<2\). The denominators of both terms in (2) are \(p^{o(1)}\): the harmonic denominator divides the least common multiple through \(eh+1\). Its numerator is at most \(p^{\max(0,\tau+g\alpha-1)+o(1)}\) because \(\log |U|\le h\log h+O_e(h)\). Thus any two certificates in the menu that reduce to the same \(Z\) must be **equal as rationals**, by cross multiplication and the strict height slack. The same comparison identifies the least denominator among representatives with a sufficiently short numerator.

This rational equality recovers \(h\), \(|c|\), and the marker sign without any hypothesis on the small-prime valuations of \(B_p\). If \(h_1<h_2\), the difference of the first terms in (2) lies in \(\mathbb Z[1/e,1/\lambda]\), which is contained in \(\mathbb Z[1/e]\) for these gates (the only nonintegral \(\lambda\) is \(1/2\), whose inverse is 2). Meanwhile the denominators of \(O_{h_2}-O_{h_1}\) are coprime to \(e\). Equality would imply that this reciprocal sum is an integer. For a progression of length at least two this contradicts [Erdős’s 1932 reciprocal progression theorem](https://real-j.mtak.hu/7288/1/MTA_MatematikaiEsPhysikaiLapok_39.pdf#page=34); a one-term progression with denominator \(>1\) is immediate. The sole exception is the pair \(h_1=0,h_2=1\), when the reciprocal difference is 1. Both offsets have \(U\) of absolute value 1, so equality in (2), using (1), would force
\[
 B_p\big(\varepsilon_2 c_2^g-\varepsilon_1 e^g(-c_1)^g\big)
   =\lambda p e^{g+1}.
\]
The bracket is a fixed integer in a finite menu and would be divisible by \(p\); if it is zero the equality is impossible as well. Signs from the fixed \(U=-1\) at offset 1 are included here. If \(h_1=h_2\), equal certificates directly require \(\varepsilon_1(-c_1)^g=\varepsilon_2(-c_2)^g\), since the common factor \(B_pU^g\) is nonzero. Thus \(|c|\) is recovered, and the corresponding signed coefficient is recovered (for odd \(g\) in the table the marker sign is fixed).

There is also an explicit denominator digit. Let \(\ell\) be any prime dividing \(e\). If \(gh\,v_\ell(e)>v_\ell(B_p)+g v_\ell(c)+v_\ell(1/\lambda)\), the reduced denominator of (2) has exponent
\[
 gh\,v_\ell(e)-v_\ell(B_p)-g v_\ell(c)-v_\ell(1/\lambda)
\]
at \(\ell\), since \(U\) is prime to \(e\) and the harmonic term is integral there. At primes not dividing \(e\), the denominator retains exactly the factors of the reduced denominator of \(O_h\). Thus a short representative with an incompatible digit cannot come from such a square contact. The generic backward radii for the five table rows are respectively \(\alpha<1/2,\ 3/4,\ 1/10,\ 1/3,\ 1/8\). In the octic row one may instead use \(B_p=-16b^2d\): replacing \(a^2\) by \(p-2b^2\) changes \(C_0\) by \(-2/a^2\). This improves the radius when the other trace is smaller.

## Forward offsets in logarithmic blocks

For \(n=r+h\), \(U=e^h\), \(V_h=\prod_{j=1}^h(ej-1)\), the certificate is
\[
 Z_h=\frac{\varepsilon B_p(-c)^g e^{gh}/V_h^g-1}{\lambda p}
       - e\sum_{j=1}^h\frac1{ej-1}.
\]
The marker makes the first numerator divisible by \(p\) after multiplication by \(V_h^g\); the full representative has denominator dividing \(V_h^g\). Suppose \(h\le\alpha\log p/\log\log p\) with \(g\alpha<1\), and compare two offsets in a block of length at most \(\delta\log p/\log\log p\) with \(\tau+g\delta<2\). If \(h_1\le h_2\), use the common denominator \(V_{h_2}^g\). The difference has numerator
\[
 O\!\left((1+\log(h_2+1))V_{h_2}^g+
 \frac{|B_p|}{p}e^{g h_1}\left(\frac{V_{h_2}}{V_{h_1}}\right)^g+
 \frac{|B_p|}{p}e^{g h_2}\right)=o(p).
\]
Thus equal residues again give rational equality. For \(h_2>h_1\), put \(D=V_{h_2}/V_{h_1}\). Clearing the equality and reducing modulo \(p\) implies
\[
 p\mid \varepsilon_2(-c_2)^g e^{g(h_2-h_1)}-\varepsilon_1(-c_1)^g D^g .
\]
The integer is smaller than \(p\) in absolute value, so it is zero. But this makes the two perturbation terms exactly equal and leaves a positive harmonic difference, a contradiction. At equal offset the signed coefficient is recovered as above. These are separate numerical constraints on the actual corrected residue in each block, not bounds for squares at unanchored rows.
