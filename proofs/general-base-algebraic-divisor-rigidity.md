# General-base signed-shift divisor rigidity

This is an extension of the algebraic block and digit-run method in [Dyadic algebraic block divisor rigidity](https://github.com/philip-how/number-theory-proofs/blob/c385e572e37f6c84f3310193d09953de3c78e246/proofs/dyadic-algebraic-block-divisor-rigidity.md), which covers base 2 and positive odd shifts. The following works for every fixed base, including perfect-power bases, and either sign of a coprime shift, under the stated valuation gcd hypothesis. The proof has been independently checked. It is a restriction on actual divisors and square-owner cofactors, not a general squarefree or singleton-owner exclusion.

## Theorem

Fix integers \(A\ge2\) and \(C\ne0\), with \(|C|>1\) and \(\gcd(A,C)=1\). For a positive integer \(a>1\), write \(g_a=\gcd_{\ell\mid a}v_\ell(a)\), over prime \(\ell\). Suppose \(n\ge3\), \(A^n\ge2|C|\), and
\[
\gcd(ng_A,g_{|C|})=1.
\]
In particular this last hypothesis holds for every \(n\) if \(|C|\) is not a perfect power. For a proper divisor \(1<U<N=A^n+C\), let
\[
V=N/U,\quad L=\log_AU,\quad R=\log_AV,\quad
t=w_{\pm,A}(U),\quad
K=\lceil2n/R\rceil,\quad Z=\lceil5n/(2L)\rceil,\quad H=\max(A+1,|C|).
\]
Here \(w_{\pm,A}\) is the minimum number of signed nonnegative integer powers of \(A\) summing to the indicated integer, allowing repetitions. Then
\[
\boxed{KZ^{t-1}\log_A(Ht)>L/16.}\tag{1}
\]
In particular
\[
L\ll_{A,C}(t+1)\log_A(Ht)Z^{t-1}.\tag{2}
\]
For any fixed \(\varepsilon>0\), if \(L\ge\varepsilon n\) along eligible exponents tending to infinity, then
\[
t\ge(1-o(1))\frac{\log n}{\log\lceil5/(2\varepsilon)\rceil}.\tag{3}
\]
When \(L=n-o(n)\), the denominator can be replaced by \(\log 3\). Bounded signed weight \(t\) forces
\[
L=O_{A,C,t}\big(n^{(t-1)/t}\big).\tag{4}
\]
All statements apply to any actual proper divisor, in particular \(U=Q\) when \(N=p^eQ\) for an actual \(p^e\mid N\) and \(Q>1\). No squarefreeness of \(Q\), primality of either factor, order of \(p\), or density pruning is assumed.

## Algebraic blocks and the resultant

A shortest expansion \(U=\sum_{i=1}^t\epsilon_i A^{a_i}\), with \(\epsilon_i=\pm1\), has normalized digit coefficients \(d_j\) satisfying \(|d_j|\le A-1\): opposite terms cancel and \(A\) equal-sign terms at an exponent could otherwise combine. If its highest exponent \(M\) satisfies \(M\ge\lfloor L\rfloor+2\), then \(0<U<A^{M-1}\). The highest coefficient must be positive, since the absolute sum of all lower terms is at most \(A^M-1\). For \(U<A^{M-1}\), that coefficient must be 1 and \(d_{M-1}=-(A-1)\), because otherwise \(U\ge A^{M-1}+1\). But combining \(A^M-(A-1)A^{M-1}=A^{M-1}\) shortens the expansion. Thus \(0\le a_i\le L+1\). Moreover \(A\) is coprime to \(U\), so at least one \(a_i=0\). In particular \(t\ge2\), because \(U>1\) and a single signed power coprime to \(A\) could only represent \(1\).

Suppose the reverse of (1) holds. Divide each of \(t-1\) unit-interval coordinates into \(Z\) equal boxes, using the fractional parts of \(qK a_i/n\), \(q=0,\ldots,Z^{t-1}\). Omit one coordinate with \(a_i=0\). The pigeonhole principle gives \(1\le q\le Z^{t-1}\), \(m=Kq\), and integers \(j_i\) with
\[
|ma_i/n-j_i|\le1/Z.
\]
For the omitted coordinate put \(j_i=0\). Since \(N\le 3A^n/2\), we have \(L+R<n+1\). Also \(Z\ge2\), and
\[
\frac mn\le\frac{L}{16n\log_A(Ht)}
<\frac{n+1}{16n}<1/8.
\]
Using \(mR/n\ge2\), the exponent bound and the approximation show
\[
0\le j_i\le \frac{m(n-R+2)}n+\frac1Z
\le m-2+2m/n+1/Z<m.
\]

Set \(\theta=A^{1/m}\), \(K_1=\mathbb Q(\theta)\), \(B=\theta^n\), \(\Delta_i=ma_i-nj_i\), and \(s_0=-\min_i\Delta_i\). Since an omitted coordinate has \(\Delta_i=0\), \(s_0\ge0\); every \(s_0+\Delta_i\) lies in \([0,2n/Z]\). Define
\[
F(T)=T^m+C,\qquad
f(T)=\sum_i\epsilon_i\theta^{s_0+\Delta_i}T^{j_i}\in\mathcal O_{K_1}[T].
\]
Then \(F(B)=N\), \(f(B)=\theta^{s_0}U\), and \(f\ne0\), of degree \(<m\).

We prove coprimality even when \([K_1:\mathbb Q]<m\) (which may happen for perfect-power bases). Let \(E\) contain the splitting field of \(F\) and the \(m\)-th roots of unity. The extension \(E(\theta)/E\) is Galois and cyclic, a subgroup of the \(m\)-th roots of unity under the multiplier action on \(\theta\). Write \(\delta=[E(\theta):E]\mid m\). Then \(\theta^\delta\in E\); the powers of \(\theta\) with exponents \(0,\ldots,\delta-1\) are an \(E\)-basis. Put \(h=\delta/\gcd(n,\delta)\), so \(h\mid m\). The powers \(\theta^{-nj_0}\), \(0\le j_0<h\), are linearly independent over \(E\) because their exponents are distinct modulo \(\delta\), and \(\theta^{nh}\in E\).

For any root \(\zeta\) of \(F\), let \(\gamma=\zeta^h/\theta^{nh}\in E\) and \(D=m/h\). Then
\[
\gamma^D=-C/A^n.
\]
If \(d=[\mathbb Q(\gamma):\mathbb Q]\), the rational field norm gives \(N(\gamma)^D=(-C/A^n)^d\). Thus \(D\mid d\,v_\ell(C/A^n)\) at every prime \(\ell\). Coprimality of \(A,C\) and the valuation gcd hypothesis imply \(\gcd_\ell v_\ell(C/A^n)=1\) (taking absolute gcd), so \(D\mid d\). The displayed binomial gives \(d\le D\), hence \(d=D\).

Writing \(A_j=\sum_{i:j_i=j}\epsilon_i A^{a_i}\in\mathbb Z\), we have \(\sum_jA_j=U>0\) and
\[
\theta^{-s_0} f(\zeta)
=\sum_{j_0=0}^{h-1}\zeta^{j_0}\theta^{-nj_0}
\left(\sum_{j\equiv j_0\pmod h}A_j\gamma^{(j-j_0)/h}\right).
\]
Not all inner polynomials are zero, and each has degree less than \(D\); a nonzero one therefore cannot vanish at \(\gamma\). Basis independence yields \(f(\zeta)\ne0\). This is true for all roots of \(F\), so \(\mathcal R=\operatorname{Res}(F,f)\) is a nonzero algebraic integer.

The integral resultant Bézout identity evaluated at \(B\) gives \(\mathcal R\in U\mathcal O_{K_1}\), since both evaluations are multiples of \(U\) in that ring. Thus \(|N_{K_1/\mathbb Q}(\mathcal R)|\ge U^{[K_1:\mathbb Q]}\). Every conjugate of \(\theta\) has absolute value \(A^{1/m}\), and every root of \(F\) has absolute value \(|C|^{1/m}\). For each embedding \(\sigma\) of \(K_1\), the monic root product gives
\[
|\mathcal R^\sigma|=\prod_{F(\zeta)=0}|f^\sigma(\zeta)|
\le \big(HtA^{2n/(mZ)}\big)^m.
\]
Average logarithms in base \(A\) over the actual \([K_1:\mathbb Q]\) embeddings. The lower norm bound and upper archimedean estimate yield
\[
L\le 2n/Z+m\log_A(Ht)\le (4/5+1/16)L<L,
\]
a contradiction. This proves (1).

## General-base digit-run estimate, including signed shifts

Let \(k=\lceil C/V\rceil\); then \(|k|\le |C|\) and
\[
Q=U-k=\lfloor A^n/V\rfloor.
\]
Represent \(Q\) by the expansion of \(U\) and at most \(|C|\) extra signed powers (even powers \(A^0\) suffice). Denote the resulting weight by \(w\le t+|C|\). Since \(A^n\ge2|C|\) and \(U\ge2\), \(V\le3A^n/4\), so \(1\le Q<A^n\). Thus the padded \(n\)-digit base-\(A\) word of \(Q\) is precisely the first \(n\) fractional digits of \(1/V\).

Long-division remainders \(r\) are nonzero because \(\gcd(A,V)=1\), and lie between \(1\) and \(V-1\). A run of \(u\) zero digits repeatedly replaces \(r\) by \(Ar<V\); a run of \(u\) digits \(A-1\) repeatedly replaces the deficit \(V-r\) by \(A(V-r)<V\). As the initial positive remainder or deficit is at least \(1\), either run has length at most \(\lceil R\rceil\).

For a padded base-\(A\) word let \(I\) be the count of intermediate digits \(1,\ldots,A-2\), and \(T\) the count of adjacent differing pairs consisting of two extreme digits \(0,A-1\). For \(A=2\) the intermediate count is identically zero. Start from zero; add all positive signed terms, then subtract all negative terms, which keeps intermediate integers nonnegative because the final value is nonnegative. Use a common padded width large enough for every step. Adding or subtracting one power of \(A\) flips a uniform run of extreme digits and changes one endpoint digit (or changes a lone digit). Thus \(I\) changes by at most 1, and \(T\) changes at only the at most three interfaces of the modified run and endpoint, each by at most 1. In particular \(I+T\le4w\) at the end. Passing to the final \(n\) digits cannot increase either count. Each maximal constant extreme-digit run is begun either at the word's beginning, immediately following an intermediate digit, or at an extreme transition; their number is at most \(T+I+1\). Hence
\[
n\le I+(T+I+1)\lceil R\rceil
\le(8w+1)\lceil R\rceil.
\tag{5}
\]
This recovers a low-height bound \(t\ge n/(8\lceil R\rceil)-O_C(1)\) directly. Since \(R\ge\log_A2\), (5) implies \(K\ll_{A,C}t+1\) (the constant need not be uniform in the base). Combining (1) with this estimate proves (2). If \(L\ge\varepsilon n\), put \(Z_0=\lceil5/(2\varepsilon)\rceil\); then \(n\ll_{A,C,\varepsilon}(t+1)\log_A(Ht)Z_0^{t-1}\). Either \(t>\log n/\log Z_0\) already, or the prefactor contributes only \(O(\log\log n)\) after logarithms, proving (3). If \(L=n-o(n)\), then \(Z=3\) eventually. Finally, \(Z\ll n/L\) because \(L<n+1\); for bounded \(t\), (2) yields \(L^t\ll_{A,C,t}n^{t-1}\), proving (4).

## Interpretation

For any fixed eligible base/shift, a proper square-owner cofactor of linear logarithmic height has diverging signed-digit complexity at *every* prime height, with no prime-rank or smoothness assumption. The fixed-shift positive/negative scope and generalized digit metric are new relative to the positive-odd base-2 proof linked above. The old +1 dyadic cyclotomic/limb cases are not subsumed by this theorem, which assumes \(|C|>1\). The elementary low-mask estimate may remain much stronger for small owners; no improvement there is claimed. The new inequalities are structural, and do not exclude a generic large-complexity actual cofactor. No unrestricted singleton exclusion, fixed-shift squarefree infinitude, or complete Erdős #1102 case follows.


## Sharpening: simultaneous approximation in the oscillation norm

One can improve the logarithmic leading constant in (3) without changing the number-theoretic coprimality argument. Fix \(\alpha\in(0,1/8)\), let \(b=t-1\), and put
\[
\rho=(1-\alpha)\min(1,L/n),\qquad
Q_0=\frac{2^{b+1}}{(b+1)\rho^b}.
\]
With one exponent \(a_i=0\) omitted as before, the lattice of real vectors \((q,qKa_i/n-j_i)_{i=1}^b\) with integer \(q,j_i\) has determinant one. The symmetric convex body
\[
|q|\le Q_0,\qquad\max(0,x_1,\ldots,x_b)-\min(0,x_1,\ldots,x_b)\le\rho
\]
has volume \(2Q_0(b+1)\rho^b=2^{b+2}>2^{b+1}\). The oscillation cross-section volume follows by partitioning according to the unique minimum among the \(b+1\) coordinates including 0, ignoring ties. If the minimum is 0, the \(b\) independent coordinates range over \([0,\rho]\), giving volume \(\rho^b\). If the minimum is \(x_i=-u\), integrate \(u\) from 0 to \(\rho\), with each of the other \(b-1\) coordinates in \([-u,-u+\rho]\), giving the same volume. Minkowski's convex body theorem gives a nonzero lattice point. It cannot have \(q=0\), since all errors would be integral and the oscillation less than 1, forcing them all zero. Flip signs if needed to obtain \(q>0\).

Now assume, instead of the reverse of (1), that
\[
K Q_0\log_A(Ht)\le\alpha L/2.
\]
Set \(m=Kq\); it satisfies \(mR/n\ge2\) and \(m/n<1/8\) as above (indeed \(\alpha L/(2n\log_A(Ht))<1/8\)). All errors \(ma_i/n-j_i\) lie in an interval of width \(\rho<1\) containing 0. Therefore \(j_i\ge0\), \(j_i\le m-2+2m/n+\rho<m\). After the common integral shift \(s_0=-\min_i(ma_i-nj_i)\), the exponents of \(\theta\) in the coefficients lie in \([0,n\rho]\). The same coprimality, integral resultant, and normalized norm proof now yields
\[
L\le n\rho+m\log_A(Ht)\le(1-\alpha/2)L<L.
\]
Consequently the sharper exact bound is
\[
\boxed{\frac{2K}{t}\left(\frac2\rho\right)^{t-1}\log_A(Ht)>\alpha L/2.}\tag{6}
\]
Applying \(K\ll_{A,C}t+1\) from the digit-run argument gives
\[
L\ll_{A,C,\alpha}\log_A(Ht)
  \left(\frac2{(1-\alpha)\min(1,L/n)}\right)^{t-1}.
\tag{7}
\]
For fixed \(0<\varepsilon\le1\) and \(L\ge\varepsilon n\), take logarithms as in (3) then let the arbitrary fixed \(\alpha\downarrow0\) after the asymptotic limit in \(n\). This proves
\[
\liminf\frac{t}{\log n}\ge\frac1{\log(2/\varepsilon)},
\qquad\text{in particular } t\ge(1-o(1))\log_2 n
\quad\text{if }L=n-o(n).
\]
The fixed-weight exponent in (4) is unchanged. This geometry-of-numbers refinement is independent of the earlier elementary box approximation and gives a genuinely stronger leading coefficient, while still not a singleton-square exclusion.
