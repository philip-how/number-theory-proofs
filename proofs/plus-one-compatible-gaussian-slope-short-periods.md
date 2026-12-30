# Compatible quadratic Gaussian slope and short-period exclusions for actual +1 square owners

AI-assisted proof note, 30 December 2026. Scope: unconditional high-height exclusions on specific compatible-phase continued-fraction and Gaussian-coordinate profiles; NOT a general native-owner exclusion. The exact Gaussian congruence below is also a profile-free necessary inequality.

Let \(n\ge2\) be even, \(X=2^{n/2}\), and let \(p\ge5\) be any prime with \(p^2\mid X^2+1=2^n+1\). Put \(R=(X^2+1)/p^2\). The results apply to actual native Wieferich owners of prime-rank rows \(n=2^s r\) for every fixed \(s\ge1\), with no primality hypothesis on the cofactor \(R\).

## 1. Actual Gaussian certificate and rational slope

Since \(p\mid X^2+1\), \(p\equiv1\bmod4\). In the Gaussian integers choose, by multiplying by a unit, the prime over \(p\) dividing \(X+i\) in the form \(\pi=a+ib\) with \(a,b>0\). This is always possible (neither coordinate is zero). We have \(p=a^2+b^2\) and \(\pi^2\mid X+i\): the two conjugate factors \(X\pm i\) are coprime at odd primes, and \(p^2\mid N(X+i)\). Write
\[
 \gamma=c+id=(X+i)/\pi^2\in\mathbb Z[i].
\]
Then
\[
 2ab c+(a^2-b^2)d=1,\qquad
 2abX=a^2-b^2-p^2d,\qquad
 |\gamma|=\sqrt{X^2+1}/p.
\tag{1}
\]
Here \(d<0\): the numerator of \(d=(a^2-b^2-2abX)/p^2\) is strictly negative since \(X\ge p-1\), \(2ab\ge2\), \(a^2-b^2\le p\). In particular \(|d|\le2X/p\).

For arbitrary integers \(u,v\) with \(v>0\), set \(w=av-bu\). Expanding
\[
 v^2=\Im\big((v\pi)^2\gamma\big)
 =b^2\Im\big((u+iv)^2\gamma\big)+2bw\Im\big((u+iv)\gamma\big)+w^2d
\]
shows that the strictly positive integer \(v^2+|d|w^2\) is divisible by \(b\). Hence
\[
 \boxed{\ v^2+|d|(av-bu)^2\ge b.\ }\tag{2}
\]
In particular for \(v^2\le b/2\),
\[
 \left|\frac ab-\frac uv\right|\ge \frac1{2v}\sqrt{\frac{p}{bX}}.
\tag{3}
\]
If \(u/v\) is a regular continued-fraction convergent of \(a/b\) with next denominator \(v'\) and \(v^2\le b/2\), the standard upper bound \(|a/b-u/v|\le1/(vv')\) gives \(v'\le2\sqrt{bX/p}\). Thus a short denominator with an excessively large next digit cannot occur in the actual Gaussian slope, even in the compatible rational phase of the cofactor.

In the other direction use \(u\pi=a(u+iv)-iw\). Expanding its imaginary product yields the exact congruence \(u^2\equiv -w^2d=|d|w^2\pmod a\). If \(|d|\) is not a square and \(u^2<a\), the difference is nonzero (the equality would force either \(|d|\) square or \(u=w=0\), impossible) and cannot be a positive multiple of \(a\). Hence \(|d|w^2\ge a+u^2\ge a\). This gives the symmetric conditional slope bound \( |w|\ge\sqrt{a/|d|}\), with the stated nonsquare exception. In particular, for comparable \(a,b\), (2) improves the older H-ray bound \(H|w|\gg p^{3/2}/X\) when \(H\asymp v>p^{3/4}/\sqrt X\), and avoids the H-small cutoff in the older variable-ray depth bound \(p\ll\max(H^6,\sqrt{|w|^3X})\). It is not uniformly stronger in every parameter range. These comparisons concern the [rational ray certificates](dyadic-rational-ray-and-cofactor-certificates.md) and [pointwise angle/depth theorem](dyadic-plus3-pointwise-owner-angle-depth.md).

## 2. Small-coordinate bound (recalled special case of prior pointwise theorem)

Put \(m=\min(a,b)\), \(M=\max(a,b)\). If \(m\ge2\), (1) gives
\[
 |d|\ge(M-1)/m^2.
\]
Indeed for \(a\ge b\ge2\), the congruence \(b^2|d|-1\equiv0\pmod a\) has a strictly positive left side, so \(|d|\ge(a+1)/b^2\). For \(b\ge a\ge2\), the congruence \(a^2|d|+1\equiv0\pmod b\) gives \(|d|\ge(b-1)/a^2\). By (1),
\[
 2mMX\ge p^2(M-1)/m^2-p\ge p^2 M/(4m^2)
\]
since \(M\ge2\), \(p\ge2m^2\), \(M-1\ge M/2\). Thus \(X\ge p^2/(8m^3)\).

For \(b=1\), \(a\) is even, and (1) modulo \(2a\), using that \(a\) is even, gives \(d=-1+2ak\) for an integer \(k\). The exceptional \(d=-1\) would give \(c=a/2\) and \(X=a(a^2+3)/2\), not a power of two since \(a\) is positive even and \(a^2+3>1\) odd. Thus \(d\le-1-2a\), giving \(X\ge p^2\) by (1). For \(a=1\), \(b\) is even and (1) modulo \(2b\) gives \(d=1-2bk\) with \(k\ge1\) because \(d<0\); hence \(2bX\ge (2b-1)p^2-p\) and \(X\ge p^2/2\).

For use in the period consequences below, the direct special-case calculation proves in all cases
\[
 \boxed{\ X\ge p^2/(8m^3),\qquad m=1\Longrightarrow X\ge p^2/2.\ }\tag{4}
\]
The bound (4), up to constants, is already established in [pointwise owner angle and depth](dyadic-plus3-pointwise-owner-angle-depth.md), §§5–6, for general fixed positive shifts. Thus a Gaussian owner with \(m\le p^\eta\), \(0\le\eta<1/3\), must obey \(p\le(8X)^{1/(2-3\eta)}\), a strict high-owner exclusion. No assertion that a general owner has a small Gaussian coordinate.

## 3. Compatible negative-Pell periods 3 and 5

The rational anchor \(X/p\) is the least solution of the negative Pell equation \(X^2-Rp^2=-1\) in \(\mathbb Z[\sqrt R]\); \(R\) is a positive nonsquare (otherwise two positive squares differ by 1, impossible for \(X\ge2\)). To see minimality, any solution of negative norm is an odd power of the least positive negative-norm unit \(\varepsilon=u+v\sqrt R>1\). For odd \(k\ge1\) let \(x_k=(\varepsilon^k+\bar\varepsilon^k)/2\). Then the subsequence \(x_k/u\) for odd \(k\) consists of odd positive integers, starting from 1 and \(4u^2+3\), and satisfying the recurrence \(x_{k+2}/u=(4u^2+2)x_k/u-x_{k-2}/u\). The terms strictly increase. Consequently \(x_k\) cannot be a power of 2 for odd \(k>1\). This proves the assertion, without assuming \(R\) squarefree. (The [exact plus-one Pell note](dyadic-plus-one-fundamental-pell-cofactors.md) establishes the corresponding maximal-order primitivity.)

Let the minimal regular continued-fraction period of \(\sqrt R\) have odd length \(\ell=2t+1\). Standard negative-Pell theory identifies the least solution \(X/p\) with the penultimate period convergent, and the digits before the final \(2\lfloor\sqrt R\rfloor\) form an even palindrome. Write
\[
 \begin{pmatrix}A&B\\C&E\end{pmatrix}
 =\prod_{j=1}^t\begin{pmatrix}a_j&1\\1&0\end{pmatrix}.
\]
The full palindromic matrix is its product with its transpose, so
\[
 p=A^2+B^2,\qquad X=a_0p+AC+BE,qquad
 X B\equiv-A\det\begin{pmatrix}A&B\\C&E\end{pmatrix}\pmod p.
\]
Thus when \(t\) is odd the selected Gaussian owner in (1) has \((a,b)=(A,B)\), and when \(t\) is even it has \((a,b)=(B,A)\): in each case \(X\equiv a/b\bmod p\), giving \(a+ib\mid X+i\), and hence its square divides \(X+i\). Period length 1 is impossible because its least denominator is 1.

For \(\ell=3\), the half period has one digit \(a_1\), giving \(p=a_1^2+1\) and \(b=1\). In particular the sharper asymmetric case above gives
\[
 \boxed{\ \ell=3\Longrightarrow p^2\le X,\quad p\le2^{n/4}.\ }\tag{5}
\]

For \(\ell=5\), put \(k=a_1\ge1\), \(l=a_2\ge1\). The owner orientation is \(a=k,b=kl+1\), so (1) gives \(d\equiv-1\bmod k\). We claim \(d=-1\) is impossible. If it held, the imaginary equation reduces to
\[
 2(kl+1)c=k(1-l^2)-2l,
 \quad 2c=-l+\frac{k-l}{kl+1}.
\]
Since \(|k-l|<kl+1\), integrality forces \(k=l\), hence \(l\) even and \(c=-l/2\). The real equation then gives
\[
 X=\frac l2(l^4+5l^2+5),
\]
again impossible for a power of 2 due to its odd factor greater than 1. Thus \(|d|\ge k+1\), so \(X\ge pk/2\) since \(|d|\le2X/p\). For \(k\ge2\), (4) also gives \(X\ge p^2/(8k^3)\). Combining by \(k\le2X/p\) yields \(p^5\le64X^4\); for \(k=1\) the stronger small-coordinate result handles the same inequality. Therefore
\[
 \boxed{\ \ell=5\Longrightarrow p\le 2^{6/5}X^{4/5}=2^{6/5+2n/5}.\ }\tag{6}
\]
These restrictions exclude sufficiently large actual square owners in the two shortest possible compatible negative-Pell periods, rather than the incompatible-phase bounded-period condition of [the rational near-power gap](shifted-power-rational-near-power-cofactor-gap.md).

## Scope and overlap

The existing plus-three [rational ray/cofactor certificates](dyadic-rational-ray-and-cofactor-certificates.md) and [all-direction CF-digit sieve](plus-three-all-direction-cf-digit-exclusions.md) use a different ordinary-owner representation and prime-coordinate sieve; they do not contain (2), the actual Gaussian positive-multiple residue bound, or (5)-(6). The [Aurifeuillian Gaussian branches](aurifeuillian-gaussian-branches-and-cofactor-depth.md) use the same Gaussian factorization algebra for strong divisibility and cofactor depth but do not give these compatible-phase height exclusions. The ordinary fundamental-unit and palindromic CF structure are classical and credited. The prior [pointwise angle/depth bound](dyadic-plus3-pointwise-owner-angle-depth.md) already gives the general small-coordinate estimate (4) and treats fixed-coordinate exceptions; (4) is recalled, not a claimed new restriction. The remaining new ingredients are the actual (\pi^2\) imaginary-coordinate equation forcing positive integer divisibility, together with the impossibility of the small exceptional coordinate (d=-1\) at a power-of-two real part. These are genuine restrictions on actual owners, not a claim that p-ranks with those profiles must occur or that arbitrary cofactors have small period. No priority claim, no fixed-shift closure.
