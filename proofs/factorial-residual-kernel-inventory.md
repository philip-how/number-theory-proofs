# How many small kernels can occur in a factorial residual?

The [sieve–Burgess note](factorial-near-square-residual-kernels.md) excludes all nontrivial small kernels in a range \(|s|\le n^{\kappa n}\) with sufficiently small \(\kappa\). Here the height coefficient may be any \(\kappa<1/2\), with a counting conclusion instead. We also give an exact obstruction establishing why \(1/2\) is a natural boundary when the multiplier of \(n!\) is unrestricted.

## A sparse inventory up to polynomial height

Fix \(0<\kappa<1/2\) and \(A>0\). For each sufficiently large \(n\), among nonzero residuals
\[
s=z^2-Ln!,\qquad L\in\mathbb Z_{>0},\quad |s|\le n^{\kappa n},
\]
there are only \(O_{\kappa,A}((\log n)^{B_{\kappa,A}})\) possible signed squarefree kernels \(t\) with \(|t|\le n^A\), for a constant \(B_{\kappa,A}\). The count is of possible kernels for one \(n\), not of residuals or multipliers.

Choose fixed \(0<a_0<a_1<1\) with \(a_1-a_0>2\kappa\). For a given residual, call \(p\le n\) bad if \(v_p(s)\ge v_p(n!)\). As in the [preceding note](factorial-near-square-residual-kernels.md), all good odd primes have \(\chi_t(p)=1\), where \(\chi_t\) is its fundamental-discriminant character. In \([n^{a_0},n^{a_1}]\), uniformly \(v_p(n!)\ge(1-o(1))n/p\); therefore the bad primes there obey
\[
\sum_{\text{bad }p}\frac{\log p}{p}\le(\kappa+o(1))\log n .
\]
The corresponding sum over all primes is \((a_1-a_0+o(1))\log n\) by Mertens. Divide the interval into multiplicative shells of fixed ratio \(1+\eta\), ignoring at most an end shell of bounded total weight. For some shell the weighted bad fraction is below \(1/2\) by a fixed margin. With \(\eta\) sufficiently small relative to the margin, \(\log p/p\) varies too little within a shell to erase the margin in the unweighted fraction. Thus the residual's character has
\[
\sum_{p\in I}\chi_t(p)\ge c_0 P_I
\tag{2}
\]
on one of \(O_\kappa(\log n)\) predetermined shells \(I\), where \(P_I\) counts the primes there and \(c_0>0\) depends only on \(\kappa\) and the chosen parameters.

For one shell with upper endpoint \(z_I\), choose a fixed integer \(r\) so large that \(z_I^r\ge16n^{2A}\) uniformly over the shells. In the \(r\)-th power of its prime sum, the coefficient \(a_m\) of \(\chi(m)\) counts ordered products of \(r\) shell primes. Thus \(\sum a_m=P_I^r\) and \(\sum a_m^2\le r!\,P_I^r\) by unique factorization. The classical multiplicative large sieve gives
\[
\sum_{q\le4n^A}\frac{q}{\varphi(q)}
 \sum_{\chi\bmod q}^{*}\left|\sum_{p\in I}\chi(p)\right|^{2r}
\ll (16n^{2A}+z_I^r)\,r! P_I^r .
\]
Except for \(t=1\), different signed squarefree kernels give distinct primitive characters of conductor at most \(4n^A\). By (2), the number of them for this shell is at most
\[
O_{\kappa,A}\left((z_I/P_I)^r\right)=
O_{\kappa,A}((\log n)^r),
\]
using the prime number theorem in the fixed-ratio shell. The union over the shells proves the assertion, with \(B_{\kappa,A}=r+1\). This is a count even when the set of bad primes varies with the multiplier and the residual.

## Exact minimum for a fixed kernel

For a signed squarefree integer \(t\ne0\), define \(b_p(t)\) as the greatest integer \(j\ge0\) for which \(t\) is a square modulo \(p^j\), using \(b_p(t)=\infty\) if \(t\) is a square in \(\mathbb Q_p\). For finite \(b_p(t)\) use the ordinary ceiling, and for infinite \(b_p(t)\) interpret the exponent below as zero. Let \(a_p=v_p(n!)\). The least absolute nonzero residual of signed squarefree kernel \(t\), allowing arbitrary positive integral \(L\), is exactly
\[
|t|\prod_{p\le n}p^{2\max\{0,\lceil(a_p-b_p(t))/2\rceil\}}.
\tag{3}
\]
Indeed \(t w^2\) is a square modulo \(p^{a_p}\) if and only if \(a_p\le 2v_p(w)+b_p(t)\). When \(a_p>2v_p(w)\), divide a candidate square congruence by \(p^{2v_p(w)}\) and by the remaining unit square from \(w\); when \(a_p\le2v_p(w)\) the congruence is trivial. These are independent conditions giving the least positive \(w\) by prime factorization. Conversely CRT constructs \(z\bmod n!\) for that \(w\), and replacing \(z\) by a sufficiently large integer in its class makes \(L=(z^2-tw^2)/n!\) positive, proving equality.

If \(t\ne1\) is fixed, then at every odd prime \(p\nmid t\) the exponent parameter \(b_p(t)\) is \(0\) for \(\chi_t(p)=-1\), and infinite for \(\chi_t(p)=1\). The fixed primes dividing \(2t\) alter the logarithm of (3) by at most \(O_t(n)\). Also
\[
\sum_{\substack{p\le n\\\chi_t(p)=-1}} v_p(n!)\log p
=n\sum_{\substack{p\le n\\\chi_t(p)=-1}}\frac{\log p}{p}+O_t(n).
\]
Here the prime-power corrections have bounded total after division by \(n\), from \(\sum_p \log p/(p(p-1))<\infty\), and the floor errors are \(O(n)\). By the prime number theorem in the fixed residue classes of \(\chi_t\), the remaining sum is \((1/2+o(1))\log n\). Thus the logarithm of the exact minimum is \((1/2+o(1))n\log n\). In particular no fixed nontrivial kernel occurs below \(n^{(1/2-\varepsilon)n}\) for large \(n\); all fixed signed squarefree kernels become available near the square-root factorial scale when one may choose \(L\) freely.

The construction in (3) does not impose \(L\) fixed or bounded, and cannot be transferred to an actual isolated prime-square owner without controlling that multiplier. The inventory likewise does not impose a squarefreeness conclusion on shifted factorials.
