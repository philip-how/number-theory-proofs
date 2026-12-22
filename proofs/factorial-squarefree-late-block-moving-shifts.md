# Almost all moving squarefree shifts give a long clean factorial block

This is a finite, moving-shift result, not an infinitude result for a fixed translate.

**Theorem.** Fix \(A>1\) and \(1<\lambda<(1/5-2/90935)^{-1}\). Put \(L=\lfloor\log X/(\log\log X)^A\rfloor\) and \(N=\lfloor\lambda\log X/\log\log X\rfloor\). There is a fixed \(\delta>0\) such that, uniformly for \(1\le C\le X^\lambda\), \(1\le Q\le X^\delta\), and \((a,Q)=1\), provided every prime dividing \(Q\) is at most \(L/2\), the number of \(c\in(C,C+X]\) congruent to \(a\bmod Q\) for which \(c\) and every \(n!+c\), \(L\le n\le N\), are squarefree is
\[
\frac XQ\prod_{p\nmid Q}(1-p^{-2})
+O_{A,\lambda}\left(\frac XQ\,\frac{\log\log\log X}{\log\log X}\right).
\]

**Uniform single-interval count.** By Mayank Pandey, [*Squarefree numbers in short intervals: explicit and formalized*](https://arxiv.org/abs/2608.06682), for every fixed \(0<\varepsilon\le 1/90935\), the squarefree count in the interval of length \(y^\theta\) starting at \(y\) has main term \(6y^\theta/\pi^2\) and error \(O_\varepsilon(y^\theta y^{-\varepsilon/10^{25}})\) for sufficiently large \(y\), where \(\theta=1/5-2/90935+\varepsilon\). Choose \(\varepsilon\) so \(\lambda\theta<1\). Uniformly in every positive interval of length \(X\) starting at \(O(X^\lambda)\), the count is then \(6X/\pi^2+O(X^{1-\eta})\) with some fixed \(\eta>0\): discard any part below \(X^{1/2}\), tile greedily by consecutive intervals of length \(y^\theta\) based on their starts, and discard the final incomplete block of length \(O(X^{\lambda\theta})\). Endpoint rounding costs \(O(X^{1-\theta/2})\), and complete-block errors summed over the interval are \(O_\varepsilon(X^{1-\varepsilon/(2\cdot10^{25})})\). Stirling gives \(N!\le X^\lambda\) for large \(X\), so this applies to the reference interval and all its factorial translates.

**Large-square residual.** Put \(Y=X^\sigma\), \(D=\sqrt X\), with fixed \(0<\sigma<\min(\eta,1/8)\). In an interval of length \(X\), test absence of squares of primes \(p\le Y\) by truncating the Möbius sum for that test to \(d\le D\) supported on primes \(p\le Y\), with \(d^2\mid m\). Any error implies some omitted squarefree \(d>D\) and hence a factor \(D/Y<e\le D\) with \(e^2\mid m\): order the prime factors and take the product immediately before first crossing \(D\). Summing \(X/e^2+O(1)\) shows at most \(O(XY/D+D)\) such \(m\), each with discrepancy at most \(1+\tau(m)=X^{o(1)}\) uniformly for \(m\ll X^\lambda\). Averaging the truncated sum has rounding cost \(O(D)\) and replacing its main-term sum by the Euler product costs \(O(X/D)\). Thus the count with no square from \(p\le Y\) is \(X\prod_{p\le Y}(1-p^{-2})+O(X^{1-\gamma})\) for some \(\gamma>0\). Subtracting the uniform squarefree count above, and bounding the Euler product tail by \(O(1/Y)\), shows that the residual count with no small square but some larger prime square is \(O(X^{1-\gamma'})\) for some \(\gamma'>0\), even when restricted to a progression.

Exactly the same truncated calculation on the reference progression has main term \((X/Q)\prod_{p\le Y,\ p\nmid Q}(1-p^{-2})\), since \((a,Q)=1\) removes terms with \((d,Q)>1\), and CRT counts the others in a single class modulo \(Qd^2\). Its errors are bounded by the same absolute power savings; the residual bound is still valid there. This proves the claimed main term for squarefree \(c\) in the reference progression, with an absolute power-saving error.

**Union over the factorial block.** For squarefree \(c\), any prime square dividing \(n!+c\) must have \(p>n/2\), since otherwise \(p^2\mid n!\). If \(n/2<p\le Y\), then \(p\nmid Q\), giving \(X/(Qp^2)+O(1)\) potential shifts by CRT. The PNT gives \(\sum_{p>n/2}p^{-2}\ll 1/(n\log n)\). Summing over \(L\le n\le N\) bounds the loss from small squares by
\[
O\!\left(\frac XQ\sum_{n=L}^{N}\frac1{n\log n}+NY\right)
=O_A\!\left(\frac XQ\frac{\log\log\log X}{\log\log X}+NY\right).
\]
Those rows with a large square and no small square cost at most \(O(NX^{1-\gamma'})\) by the residual bound. Choose \(\delta\) smaller than the fixed power savings, so the absolute errors, including the reference count error, are negligible uniformly for \(Q\le X^\delta\). This proves the result.

For \(Q=1\), almost all squarefree shifts in every allowed length-\(X\) interval have a clean consecutive late block of length \((\lambda+o(1))\log X/\log\log X\). Neither a fixed shift nor a clean prefix is asserted.

## Corollary: growing numbers of prescribed earlier square witnesses

Put \(M=\lfloor L/(5\log L)\rfloor\). For all sufficiently large \(X\), one can prescribe pairwise distinct primes \(p_n\in(L/4,L/2]\) for every \(1\le n\le M\), and there are \(X^{1-o(1)}\) squarefree shifts \(c\in(C,C+X]\) for which
\[
 v_{p_n}(n!+c)=2\quad(1\le n\le M),\qquad
 n!+c\ \text{is squarefree}\quad(L\le n\le N).
\]
The prime number theorem supplies the primes since their number is asymptotic to \(L/(4\log L)\); in particular \(p_n>n\). Impose \(c\equiv-n!+p_n^2\bmod p_n^3\) and combine by CRT. The resulting progression is reduced because \(p_n>n\). Its modulus satisfies \(\log Q=O(L)=o(\log X)\), and its prime divisors are all at most \(L/2\). The theorem gives a count asymptotic to \((X/Q)\prod_{p\nmid Q}(1-p^{-2})\), and each imposed valuation is exactly two. The same argument permits arbitrary exact exponents \(e_n\ge2\) when the total of \((e_n+1)\log p_n\) is \(o(\log X)\), using moduli \(p_n^{e_n+1}\).

## Prime translating shifts

In \((X,2X]\), the same late-block conclusion holds for all but \(O_{A,B,\lambda}((X/(\varphi(Q)\log X))\log\log\log X/\log\log X)\) primes in each reduced progression with \(Q\le(\log X)^B\) and prime factors at most \(L/2\), for any fixed \(B\). Indeed, Siegel–Walfisz counts the starting primes with main term \((\operatorname{Li}(2X)-\operatorname{Li}(X))/\varphi(Q)\). The same absolute power-saving residual controls rows with no small square. For a possible small square \(n/2<p\le Y\), the CRT progression has modulus \(Qp^2<X^{1/2}\) for large \(X\) with the above choice of \(\sigma\). If reduced, Brun–Titchmarsh bounds the prime shifts in it by \(O(X/(\varphi(Q)p(p-1)\log X))\); if not reduced, it contains no prime above \(X\), since every prime dividing its modulus is smaller than \(X\). Summing \(1/(p(p-1))\) gives the same reciprocal-prime-square bound as before.

Thus the planted-early-witness corollary also has a prime-shift version with a growing number of rows, for instance every \(n\le M'=\lfloor\log\log\log X\rfloor\). Take distinct \(p_n\in[M'^2,2M'^2]\), available by the PNT. These are at most \(L/2\), and the cubic-modulus product \(Q=\exp(O(M'\log M'))\) is \((\log X)^{o(1)}\). Almost all primes in the resulting reduced progression have the same late clean block and satisfy every imposed earlier exact square. No assertion is made about squarefree prefixes or fixed prime shifts.
