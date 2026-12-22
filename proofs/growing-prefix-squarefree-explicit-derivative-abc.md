# Substantially smaller translating integers for full factorial and dyadic prefixes

*AI-assisted proof note. Uses the exact externally kernel-checked effective rational abc statement cited below. All conclusions concern a translating integer that can vary with the length of the prefix. Neither fixed-shift property-P question for Erdős #1102 is resolved.*

Write \(\log_j x\) for the \(j\)-fold natural logarithm, when defined. Let \(T_n=n!\) or \(T_n=2^n\), \(n\ge1\), and optionally add any fixed integral offset \(c_0\). The finitely many nonpositive initial offsets may be retained, since \(t\) is positive and tends to infinity. For each fixed \(\epsilon>0\) and every sufficiently large \(N\), there is a positive integer \(t\) such that every \(T_n+c_0+t\), \(n\le N\), is squarefree and
\[
 \boxed{\quad t\le \exp\left((\log 2+\epsilon)
                   \frac{\log T_N}{\log_4 T_N}\right).\quad} \tag{1}
\]
For every fixed integer \(r\ge3\), the analogous \(r\)-free conclusion holds with
\[
 \boxed{\quad t\le \exp\left(
          \left(\frac{12\log2}{r-2}+\epsilon\right)
          \frac{\log T_N}{\log_3 T_N}\right).\quad} \tag{2}
\]
Section 5 improves (1) by the uniform Karatsuba estimate to \(\log t=O(\log T_N/(\log_3 T_N)^{1/3})\); this supersedes the explicit classical-derivative bound asymptotically.

Only the values and offsets in an admissible single branch (or an admissible fixed finite menu) are asserted jointly. The argument below actually proves a uniform asymptotic number of translating integers in \([X,2X]\) for prefixes at the stated heights. For squarefreeness this improves the order of the translating logarithm in the previous [explicit shrinking-prefix estimate](factorial-effective-prefix-and-contact-packing.md), from \(O(\log T_N/\sqrt{\log_4 T_N})\) to \(O(\log T_N/\log_4 T_N)\). The new ingredient is an explicit, hence growing-order, derivative bound in the high-prime tail.

## 1. Uniform low and medium prime sieve

Let \(L=\log X\), \(A=A(X)\) be specified below, and \(B\) consist of all the desired \(T_n+c_0\) with \(T_n\le X^A\). Its cardinality \(K=O(A L)\). Each single unsigned branch is \(r\)-admissible: for powers of two, odd primes miss zero and powers modulo \(2^r\) do not occupy all classes. For factorials, the residue set at \(p^r\) stabilizes by \(rp\), so it has at most \(rp<p^r\) entries except \(p=r=2\); that case misses class 3. Translation by a fixed offset preserves admissibility, as does deletion of any unwanted initial terms. Fixed admissible finite menus have the same cardinality bound; the residue counting does not require the finitely many initial shifts to be positive.

Write \(D(B)=\prod_p(1-|B\bmod p^r|/p^r)\). The small-prime argument of the [banded CRT proof](prime-power-free-tuples-banded-crt.md) gives \(\log D(B)\ge-O_r(K^{1/r})\). Let \(Z=X^\beta\), with any fixed \(\beta<1\). Our choices of \(A\) always give \(K=o(L^r)\). Choose \(y=\alpha L\), \(r\alpha<1-\beta\), and use the dyadic Bonferroni/CRT bounds from sections 2–4 of that proof, stopping at \(Z\). The bound there on the product of band errors is \(E=X^{o(1)}\) since \(K=o(L^r)\); the small-prime modulus has logarithmic height \((r\alpha+o(1))L\). Thus the same CRT argument, including the additional bad-prime test for the range beyond \(P=L^{r+1}\), gives
\[
 \#\{X\le t\le2X:\ p^r\nmid t+b
        \text{ for all }b\in B,\ p\le Z\}
   =(1+o(1)) X D(B). \tag{3}
\]
No bound on the height of the shifts is needed for these CRT steps. The factor beyond \(Z\) in \(D(B)\) makes only a relative \(o(1)\) contribution, by \(K\sum_{p>Z}p^{-r}=o(1)\).

## 2. The checked abc bound for high divisors

Use the exact rational inequality in [AbcInequalityRationals.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), independently kernel-checked in [Sutherland's verification report](https://math.mit.edu/~drew/alpoge-anon-claude/). As derived explicitly in the [radical-deficit note, equation (4)](factorial-radical-deficit-checked-abc.md), for a primitive positive abc triple of logarithmic height \(L_0\to\infty\),
\[
 \log\operatorname{rad}(abc)
 \ge L_0-\left(12\log2+o(1)\right)\frac{L_0}{\log\log L_0}.
 \tag{4}
\]
The uniform remainder follows from the stated explicit constants in that formal inequality.

Fix any \(T=T_n\) in a prefix and put \(u=t+c_0\asymp X\), \(g=\gcd(T,u)\). For \(p>Z\) as considered below, \(p\nmid T\): this is clear for \(T=2^n\), and for factorials \(n=O(A L/\log L)\ll Z\). Thus \(p\nmid g\). If \(p^r\mid T+u\), then for the primitive triple \((T/g,u/g,(T+u)/g)\), its radical is at most
\[
 \operatorname{rad}(T)\,u\,\frac{(T+u)/g}{p^{r-1}}.
\]
Let \(L_0=\log((T+u)/g)\). In every application of (4) below, \(L_0\gg L\) and \(L_0\le A L+O(1)\). Since \(\log\log L_0\sim\log_3 X\) uniformly in these ranges, and \(\log\operatorname{rad}(T)=O(A L/\log L)\) for factorials (bounded for powers of two), it follows that
\[
 (r-1)\log p\le
 L+\left(12\log2+o(1)\right)\frac{A L}{\log_3 X}.
 \tag{5}
\]
All constants from offsets and from \(\log u\le L+O(1)\) are absorbed in the error. We use (5) only where the reduced height is indeed large.

## 3. Squarefreeness: a growing-order high-prime sieve

Fix \(0<a<1/\log2\) and set \(A=a\log_4 X\). Choose \(\beta\) with \(\max(0.8,a\log2)<\beta<1\). We show that the high-prime failures omitted from (3) have size \(o(XD(B))\).

For \(T\le X^{5/2}\), we need no abc. Write \(T+u=d p^2\) and invert the interval for \(p>Z\). For each \(d\le (T+3X)/Z^2\), the allowed interval for the positive square root \(p\) has length \(O(X/(\sqrt d\sqrt{T+X}))\). Summing these lengths plus one gives \(O(X/Z+(T+X)/Z^2)\) for each shift, a fixed power saving in \(X\) since \(\beta>0.8\).

For \(X^{5/2}<T\le X^A\), one has \(L_0\ge 1.5L-O(1)\) since \(g\le u\le3X\); apply (5) with \(r=2\). All actual bad primes therefore lie in
\[
 Z<p\le X^{1+\eta_X},\qquad
 \eta_X=O(A/\log_3 X). \tag{6}
\]
Consider a dyadic block \(P<p\le2P\) in this range, allowing the last block to extend up to twice the stated upper endpoint. For each prime \(p\) in the block there is at most one \(t\in[X,2X]\) with \(p^2\mid T+t+c_0\), since \(p^2>X\). It is necessary that the fractional part of \(T/p^2\) be in the interval next to 1 of length at most \(3X/P^2\). We count even all integer \(p\) in this block with that property.

Take \(d\) to be the least even integer at least \(A/\beta+10\), and \(D=2^d\). Then
\[
 D=(\log_3 X)^{a\log2/\beta+o(1)},\qquad
 D\eta_X=o(1),\qquad D=X^{o(1)}.
\]
Use the explicit van der Corput derivative theorem of [Arias de Reyna, arXiv:2407.02094, Theorem (2)](https://arxiv.org/pdf/2407.02094), whose three constants are all less than 11 for every \(d\). For \(1\le h\le X^{1/(10D)}\), apply it to \(f(x)=hT/x^2\) on \((P,2P]\). Since \(d\) is even, the derivative is positive and satisfies \(\lambda\le f^{(d)}(x)\le\Lambda\), where
\[
 \lambda=(d+1)!hT/(2P)^{d+2},\qquad
 \Lambda=2^{d+2}\lambda.
\]
The three bases in his bound on the normalized sum are
\[
 \frac{\Lambda}{\lambda P}=\frac{2^{d+2}}P,\quad
 \frac{\Lambda^2}{\lambda}
   =\frac{2^{d+2}(d+1)!hT}{P^{d+2}},\quad
 \lambda P^d=\frac{(d+1)!hT}{2^{d+2}P^2}.
\]
Their exponents in the derivative theorem are \(2/D,1/(D-2),-2/D\), respectively. Uniformly in the block and \(h\), the first base is at most \(X^{-0.79}\), the second is at most \(X^{-5}\) (use \(\beta(d+2)\ge A+12\beta\)), and the third is at least \(X^{0.4}\) by \(T>X^{2.5}\) and (6). Here the factorial and powers of two in \(d\) have logarithmic size \(O(d\log d)=o(L)\). We obtain
\[
 \left|\sum_{P<m\le2P} e(hT/m^2)\right|
 \le 11P X^{-0.7/D}.
\]
Erdős–Turán with cutoff \(\lfloor X^{1/(10D)}\rfloor\) now bounds the required count in the block by
\[
 O(X/P+P X^{-1/(20D)}).
\]
Indeed the \(P/H\) term and the harmonic sum of the displayed exponential bounds are dominated by the latter error; \(L/D\) tends to infinity much faster than \(\log L\). By \(D\eta_X=o(1)\), summing over \(O(\log X)\) blocks and \(K=O(A L)\) shifts still gives \(O(X^{1-1/(40D)})\) for sufficiently large \(X\) (the small-\(T\) inversion tail is smaller). Since \(D\sqrt K=o(L)\), (3) dominates this error by its singular-series bound. This proves
\[
 \#\{X\le t\le2X:\text{all the prefix values are squarefree}\}
    =(1+o(1))X D(B)
 \quad\text{through }T_n\le X^{a\log_4 X}. \tag{7}
\]

For (1), choose \(b\) strictly between \(\log2\) and \(\log2+\epsilon\) and choose \(a<1/\log2\) with \(ab>1\). For \(T=T_N\), put \(X=\exp(b\log T/\log_4 T)\). Then \(\log_4 X\sim\log_4 T\) and \(A(X)\log X>\log T\) eventually. Formula (7) supplies \(t\le2X\), giving (1).

## 4. All higher powers: no derivative tail required

Let \(r\ge3\) and take \(A=a\log_3 X\) with \(0<a<(r-2)/(12\log2)\). Fix \(\beta<1\) sufficiently close to 1 that \((r-1)\beta>1+12a\log2\). If \(p>Z=X^\beta\) and \(p^r\mid T+t+c_0\), the normalized third member in (4) is at least \(p^r/(3X)\), since \(p\nmid g\). In particular \(L_0\gg L\), so (5) applies and yields
\[
 (r-1)\log p\le(1+12a\log2+o(1))L,
\]
contradicting the choice of \(\beta\). Thus there are no high-prime failures at all in this range. Formula (3) gives the uniform asymptotic for \(r\)-free prefixes through \(T_n\le X^{a\log_3 X}\). Inverting as before (with \(a\) approaching \((r-2)/(12\log2)\) from below) proves (2).

The bounds rely on the stated effective rational abc inequality; the analytic derivative and CRT parts are unconditional. There is no inference that one fixed positive \(t\) works for infinitely many terms, or that any unrestricted singleton square divisor of a fixed shifted factorial is impossible.

## 5. A stronger squarefree height using the uniform Karatsuba estimate

The explicit classical derivative test above can be replaced by the following higher-order Vinogradov estimate. In particular, (1) further improves to
\[
 \boxed{\qquad \log t\ll
    \frac{\log T_N}{(\log_3 T_N)^{1/3}}\qquad} \tag{8}
\]
with an absolute implied constant for either single branch (and any fixed offset). The proof gives the same simultaneous-count asymptotic, not just existence.

The precise input is [Karatsuba, *Estimates for trigonometric sums by Vinogradov's method and some applications*, Proc. Steklov Inst. Math. 112 (1971), Theorem 1, Russian p. 244](https://www.mathnet.ru/rus/tm3044), whose scanned statement was checked directly. In the notation of that theorem: a phase on a length-\(P\) interval with continuous derivative of order \(n+1\) has normalized derivative of order \(n+1\) bounded by \(P^{-c_1(n+1)}\). If, for at least \(c_0n\) distinct orders \(2\le s\le n\), the magnitude of its normalized derivative lies between \(P^{-c_2s}\) and \(P^{-c_3s}\), and the fixed positive constants satisfy \(c_0<1,c_1<1,c_2+c_4<c_1\), then the sum on that interval is \(O(P^{1-\gamma/n^2})\), with positive absolute constants once those parameters are fixed. We use the exponent \(\gamma/n^2\) in the scanned statement (not an incorrectly OCR'd \(1/n\)).

Let \(A=a_0(\log_3 X)^{1/3}\), with a sufficiently small fixed constant \(a_0>0\) to be selected. Fix \(0.8<\beta<1\), e.g. \(\beta=0.9\), and repeat (3), the small-\(T\) inversion argument and (6). These steps hold without alteration at this larger \(A\). For high \(T\), consider \(h\le X^{1/(A+1)^2}\) and \(U=hT/P^2\) on an integer dyadic block \([P,2P)\); rounding the initial block to an integer and allowing the last block to be entire are harmless in (6). Put \(R=\log U/\log P\). Uniformly \(R\gg1\) and \(R=O(A+1)\); more precisely the lower bound \(T>X^{2.5}\), \(P\le 2X^{1+o(1)}\) gives \(R>0.4\) for large \(X\).

When \(R<15\), a fixed even derivative order \(d=30\) in the theorem of Arias de Reyna gives a fixed power saving in \(P\), since \(\lambda P^d\gg P^{0.4-o(1)}\) and \(\Lambda^2/\lambda\ll P^{15-d+o(1)}\). Otherwise take \(n=\lfloor3R\rfloor\ge45\) and all integral derivative orders \(s\in[n/2,3n/4]\). There are at least \(n/5\) such orders. For \(f(x)=hT/x^2\) and \(P\le x\le2P\),
\[
 \left|\frac{f^{(s)}(x)}{s!}\right|
 = (s+1)P^{R-s}(P/x)^{s+2}.
\]
The inequalities \(n/3\le R<(n+1)/3\) give
\[
 R-s\ge-5s/9,\qquad R-s<-s/3+1/3
 \quad(n/2\le s\le3n/4).
\]
Consequently, uniformly for large \(P\), these normalized derivatives are between \(P^{-0.58s}\) and \(P^{-0.25s}\): the factors \((s+1)2^{-s-2}\) and \(s+1\) are absorbed by the strict exponent margins. For order \(n+1\), \(R-(n+1)<-2(n+1)/3\), so the normalized derivative is at most \(P^{-0.64(n+1)}\). Invoke Karatsuba with
\[
 (c_0,c_1,c_2,c_3,c_4)=(0.20,0.64,0.58,0.25,0.05).
\]
These are fixed and satisfy \(0.58+0.05<0.64\). The derivative orders \(n=O(A+1)\) meet all conditions uniformly. Thus, in both cases,
\[
 \left|\sum_{P\le m<2P}e(hT/m^2)\right|
 \ll P^{1-c/(A+1)^2}
\]
for an absolute \(c>0\) (reduce it if necessary to at most 1). All blocks have \(P\ge X^\beta\), so this is at most \(O(PX^{-c\beta/(A+1)^2})\).

Apply Erdős–Turán with integer cutoff \(\lfloor X^{c\beta/(4(A+1)^2)}\rfloor\), within the frequency range just considered. The count in one block is \(O(X/P+PX^{-c_*/(A+1)^2})\) for some absolute \(c_*>0\); the harmonic factor in Erdős–Turán is negligible. In (6) the checked abc bound gives \(\eta_X\le C_0 A/\log_3 X\) for an absolute \(C_0\) eventually, including the negligible factorial radical contribution. Choose \(a_0>0\) so small that \(2 C_0 a_0^3<c_*/4\). Then \(\eta_X(A+1)^2<c_*/4\) for large \(X\). It follows that the total count of high-prime failures, even after summing the dyadic blocks and every prefix member, is \(O(X^{1-c_*/(2(A+1)^2)})\) after a harmless reduction of the constant. Because \((A+1)^2\sqrt K=o(L)\), this is \(o(XD(B))\). Formula (3) now proves the squarefree asymptotic through \(T_n\le X^{a_0(\log_3 X)^{1/3}}\).

Taking \(X=\exp((2/a_0)\log T_N/(\log_3 T_N)^{1/3})\), and noting \(\log_3 X\sim\log_3 T_N\), gives (8). The Karatsuba input is unconditional; the checked rational abc input remains essential for restricting the actual prime-square heights. No fixed translating integer is obtained.

## 6. Prime translating integers under Dirichlet GRH as well

With the additional hypothesis of GRH for Dirichlet \(L\)-functions, the same prefix bounds (2) and (8) hold with \(t\) prime for the **unsigned factorial** branch. More generally the asymptotic below applies to any of the fixed menus in the foregoing argument that omit at least one **unit** residue class of translating integers modulo every \(p^r\). Ordinary admissibility alone does not suffice for prime translates.

Write \(d'_p\) for the number of distinct bad translating classes \(-b\bmod p^r\), \(b\in B\), that are units, and set
\[
 D_{\rm prime}(B)=\prod_p(1-d'_p/\varphi(p^r)).
\]
The additional unit-admissibility ensures \(D_{\rm prime}(B)>0\), with \(\log D_{\rm prime}(B)\ge-O_r(K^{1/r})\) by the same small-prime/tail split (use \(d'_p\le K\) and \(\varphi(p^r)\ge p^r/2\)). The unsigned factorial is unit-admissible: only indices \(n<p\) represent units modulo \(p^r\), and there are at most \(p-1<\varphi(p^r)\) such classes. This does not assert prime translating integers for arbitrary offsets; for example, with \(r=2\) the entire positive dyadic branch \(2^n+1\) covers both odd bad translating classes modulo 4.

Here are the modifications to (3). Choose the small prime threshold \(y=\alpha L\) with \(r\alpha<0.1\) and use the same banded Bonferroni sieve through \(P=L^{r+1}\), replacing \(d_p/p^r\) by \(d'_p/\varphi(p^r)\). One may use upper means \(2K\sum p^{-r}\) for the band truncation parameters; since \(K=o(L^r)\), the band error factor is still \(E=X^{o(1)}\). For each CRT unit class modulo \(m\) the GRH prime-counting error on \([X,2X]\) is \(O(X^{1/2}\log^2(Xm))\) by the explicit formula for Dirichlet characters. All monomial moduli have \(\log m=O(L)\): the sum of truncation orders is \(O(K/(y^{r-1}\log y)+(\log L)^2)\), and their primes are at most \(P\). The main term in (4) becomes \((\operatorname{li}(2X)-\operatorname{li}(X))D_{{\rm prime},y}\prod_{p\in S}d'_p/\varphi(p^r)\); its endpoint error is replaced by the GRH error times at most \(M\prod_{p\in S}d'_p\). The absolute error through the bands is therefore \(X^{1/2+r\alpha+o(1)}\). In the additional-prime test sum only through \(Z_1=X^{1/5}\); this multiplies the error by at most \(KZ_1\), still negligible compared with \(XD_{\rm prime}(B)/\log X\). The relative loss from its main term is \(o(1)\).

All failures with \(Z_1<p\le Z=X^\beta\) can now be bounded just by counting *integer* translates, costing \(O_r(K(X/Z_1^{r-1}+Z))\). This is also a fixed power saving. The estimates for the actual high primes \(p>Z\) in sections 4–5 count even integer translates and apply unchanged, giving a relative \(o(1)\) error also against \(XD_{\rm prime}(B)/\log X\).

Consequently, under the named effective abc inequality **and Dirichlet GRH**, the prime translating count in \([X,2X]\) for unit-admissible menus at the heights in sections 4–5 is asymptotic to
\[
 (\operatorname{li}(2X)-\operatorname{li}(X))D_{\rm prime}(B).
\]
For the unsigned factorial this proves the asserted prime version of the shrinking bounds. No prime-translate assertion is made without the additional GRH hypothesis.


## 7. Uniform witness gaps near a large translating integer

The squarefree argument also gives a short-window form at the same growing height \(T_n\le X^{a_0(\log_3 X)^{1/3}}\), after decreasing the fixed positive \(a_0\) if necessary. There is an absolute \(d_0>0\) such that uniformly for every consecutive interval \(I\subset[X,2X]\) of length
\[
 H\ge X\exp\left(-\frac{d_0\log X}{(\log_3 X)^{2/3}}\right)
\]
the simultaneous squarefree count is \((1+o(1))H D(B)\).

Indeed the banded CRT main term in (3) is linear in the interval length, with the same absolute CRT errors. They are negligible since \(H=X^{1-o(1)}\) while the exponent of the errors is bounded away from 1. The high-prime exceptional count in section 5 bounds failures across the entire interval \([X,2X]\) by \(O(X^{1-c_*/(2(A+1)^2)})\), so it bounds failures in \(I\) too. Choosing \(d_0\) smaller than the corresponding fixed positive saving coefficient, and using \((A+1)^2\sqrt K=o(L)\), proves the assertion. With the additional Dirichlet GRH of section 6 the same short-window argument applies to the prime translating count on unit-admissible menus.

For \(r\ge3\), at height \(T_n\le X^{a\log_3 X}\) with \(a<(r-2)/(12\log2)\), the integer translate asymptotic holds on each interval \(I\subset[X,2X]\) of length \(H\ge X^\theta\), for any fixed
\[
 \frac{1+12a\log2}{r-1}<\theta\le1.
\]
Choose \(\beta\) strictly between the left side and \(\theta\), then choose small fixed \(\alpha>0\) with \(r\alpha+\beta<\theta\). The same medium CRT error comparison applies (the tuple cardinality is still \(o(L^r)\)), and section 4 excludes all actual higher-power failures above \(Z=X^\beta\). This is a witness-gap bound for growing prefixes; it does not resolve a single fixed translate.
