# Pointwise fourth-power-scale squarefree kernels on Aurifeuilian rows

*AI-assisted proof note. The squarefree kernel means the factor left after removing the largest square divisor. The results do not imply that any row itself is squarefree.*

For \(h\ge3\) put \(A_\pm=2^{2h}+(2^h\pm1)^2\). Each of these Aurifeuilian factors satisfies the effective bound
\[
 \operatorname{sf}(A_\pm)\gg h^2/\log^2(h+2).
\]
They are coprime (their difference is a power of 2 and they are odd), and their product is \(2^{2r}+1\) for \(r=2h+1\). In particular
\[
 \operatorname{sf}(2^{2r}+1)\gg r^4/\log^4(r+2)
\]
for every odd \(r\), with an absolute effective constant. When \(r\ge7\) is prime, removing the seed \(5\) changes this by only a factor of 5, giving the same bound for \(\Phi_{4r}(2)\). An actual square-prime owner in either limb must satisfy \(p\ll 2^{(r-1)/2}\log(r+2)/r\); this rules out large near-root squares even on individual rows, but not smaller primitive Wieferich owners.

## Proof

Write \(A_\pm=mY^2\), \(m\) odd and squarefree, and \(x=2^{h+1}\pm1\). Then \(x^2-2mY^2=-1\). In the real quadratic field \(K=\mathbb Q(\sqrt{2m})\), write \(x+Y\sqrt{2m}=\varepsilon^k\) for the full positive fundamental unit, \(k\ge1\), and put \(R=\log\varepsilon\). Since \(x+\sqrt{x^2+1}=2x+O(1/x)\),
\[
 0<|\Lambda|=|kR-(h+2)\log2|\ll 2^{-h}.
\]
It is nonzero by comparing the norms of the multiplicatively independent numbers \(2,\varepsilon\). In Laurent's [two-logarithm estimate, Corollary 2](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/133/4/82485/linear-forms-in-two-logarithms-and-interpolation-determinants-ii), take \(D=2\), logarithmic height parameters \(\log2\) and \(\max(R,1)\asymp R\). The **normalized** coefficient bound is \(b'\ll (h+2)/R+k\ll k\), because \(kR=(h+2)\log2+O(2^{-h})\). The estimate gives \(-\log|\Lambda|\ll R\log^2(k+2)\), whereas the displayed upper bound gives \(-\log|\Lambda|\gg h\asymp kR\), allowing harmless treatment of bounded \(h\). Thus \(k\) is bounded absolutely and effectively, and \(R\gg h\).

The real quadratic class-number formula is \(2h_K R=\sqrt{\Delta}L(1,\chi_\Delta)\) for the ordinary class number \(h_K\) and \(\Delta=8m\). The elementary estimate \(L(1,\chi_\Delta)\ll\log(2\Delta)\) follows by separating the first period and bounding the tail by partial summation and periodicity. So \(h\ll\sqrt m\log(2m)/h_K\). If \(m\ge h^2\) the claimed bound is immediate; otherwise \(\log(2m)\ll\log(h+2)\). This proves the result. For prime \(r\ge7\), \(v_5(4^r+1)=1\) by lifting the exponent and \(4^r+1=5\Phi_{4r}(2)\).

In fact the Pell unit above is the full fundamental unit for all sufficiently large \(h\), effectively. Its norm is \(-1\), so any proper index \(k\) is odd and at least 3, in the finite range just proved. With \(t=\operatorname{Tr}\varepsilon\) and \(P_0=2,\ P_1=T,\ P_{j+2}=TP_{j+1}+P_j\), we have \(P_k(t)\mp2=2^{h+2}\), which is either a square or twice a square. For odd \(k\), the identity \((T^2+4)P'_k(T)^2=k^2(P_k(T)^2+4)\) follows by substituting \(T=w-w^{-1}\). It shows \(P_k(T)\mp2\) is separable. Effective integral-point bounds for the resulting degree-\(k\) hyperelliptic equations (e.g. [Bérczes, Evertse and Győry, Theorem 2.2](https://arxiv.org/abs/1301.7168)) give finitely many possible \(t\) and \(h\) for each exceptional \(k\).

## General fixed odd shifts

For any fixed nonzero odd \(c\), there is also a pointwise bound \(\operatorname{sf}(2^n+c)\gg_c n/\log^3(n+2)\) for all sufficiently large \(n\). If \(2^n+c=mY^2\), take \(\alpha=2^{n/2}+Y\sqrt m\) for \(n\) even, and \(\alpha=(2^{n/2}+Y\sqrt m)^2\) for \(n\) odd. In the even case \(m=1\) is eventually impossible by consecutive square gaps; otherwise the field is real quadratic (\(\mathbb Q(\sqrt m)\) or \(\mathbb Q(\sqrt{2m})\) respectively). The norm is \(-c\) or \(c^2\), and
\[
 0<|\alpha 2^{-L}-1|\ll_c2^{-n},\qquad L=n/2+1\text{ or }n+2
\]
by expansion and the norms. Write \(\alpha=\gamma\varepsilon^k\) with \(1\le\gamma<\varepsilon\); \(\gamma\) is integral of fixed absolute norm, so its logarithmic height is \(O_c(R)\), as is that of \(\varepsilon\). Here \(k=O_c(n)\). Applying the standard real [Matveev product bound](https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n3-p05.pdf) in degree two to \(\gamma\varepsilon^k2^{-L}-1\), omitting any trivial factor, gives \(n\ll_c R^2\log(n+2)\). The class-number upper bound on \(R\) implies \(n\ll_c m\log^2(2m)\log(n+2)\). Split into \(m\ge n\) and \(m<n\) to conclude. This gives a near-root square-divisor exclusion even on exceptional rows, complementary to the stronger [density-one cutoff](shifted-powers-typical-square-divisor-cutoffs.md).
