# Exact reciprocal-word complexity of actual factorial square cofactors

Partial result for fixed shifted factorials. It concerns actual exterior square divisors and does not assume a sparse representation of their cofactors. It does not imply that there are no such divisors.

Let \(c\ge1\) be a fixed integer, \(s\in\{-1,1\}\), \(F=n!/c\) (an integer for all sufficiently large \(n\)), \(S=F+s>0\). Let \(p>n\) be a prime such that \(p^2\mid S\), and write \(Q=S/p^2\). This is the exterior square-divisor condition for \(n!+sc\) as well once \(n\) exceeds all prime factors of \(c\).

## 1. Exact reciprocal-word complexity

Fix any integer base \(b\ge2\) with \(p\nmid b\), and let
\[
 K=\max\{k\ge0:b^k\mid F\},\qquad
 L=\lceil\log_b(p^2)\rceil,\qquad D=\operatorname{ord}_{p^2}(b).
\]
If \(K>L\), consider the \(K\) low base-\(b\) digits of \(Q\), including leading zeros within this fixed-length low block. Write \(V_j=Q\bmod b^j\) for the representative in \([0,b^j-1]\). The identity \(p^2Q=F+s\) implies
\[
 r_j=\frac{p^2V_j-s}{b^j}\in\mathbb Z,\qquad
 r_j\equiv-sb^{-j}\pmod{p^2}\quad(1\le j\le K).
\]
In fact \(1\le r_j\le p^2-1\): the defining quotient is strictly between \(-1\) and \(p^2\), and cannot vanish as \(p^2V_j=s\) is impossible.

For \(1\le j\le K-L\), define the length-\(L\) digit word by the integer
\[
 W_j=\frac{V_{j+L}-V_j}{b^j}\in[0,b^L-1].
\]
It satisfies \(b^Lr_{j+L}=r_j+p^2W_j\). Thus \(W_j\) is determined uniquely by \(r_j\), reducing this relation modulo \(b^L\). Conversely if \(W_j=W_k\), subtraction shows \(b^L\mid r_j-r_k\); since \(b^L\ge p^2\) and both states lie in \([1,p^2-1]\), it follows that \(r_j=r_k\). The explicit residues of \(r_j\) modulo \(p^2\) show
\[
 W_j=W_k\iff r_j=r_k\iff j\equiv k\pmod D.                 \tag{1}
\]
In particular the number of distinct length-\(L\) words starting at positions \(1,\ldots,K-L\) is exactly \(\min(D,K-L)\). Each word occurs at most \(\lceil(K-L)/D\rceil\) times.

A related exact periodicity screen: a consecutive digit block starting at position \(j\ge1\), ending no later than digit position \(K-1\) (positions start at zero), and of length at least \(T+L\), cannot have period \(T\) unless \(D\mid T\). Indeed its two length-\(L\) words at positions \(j\) and \(j+T\) agree, so (1) applies. This is about digit-word repetition, not numerical size of \(Q\).

## 2. Quantitative low-digit entropy

For \(0<a<(b-1)/b\), let
\[
 E_b(a)=\frac{-a\log a-(1-a)\log(1-a)+a\log(b-1)}{\log b}.
\]
The number of length-\(L\) base-\(b\) words with at most \(aL\) nonzero digits is at most \((L+1)b^{L E_b(a)}\). This follows from the binomial bound \(\binom Li\le\exp(LH(i/L))\), with \(H(x)=-x\log x-(1-x)\log(1-x)\), and monotonicity of \(H(x)+x\log(b-1)\) for \(0\le x\le(b-1)/b\). Exactly the same estimate counts words differing from the all-\((b-1)\) word in at most \(aL\) positions.

Put \(J=K-L>0\) and \(M=\min(D,J)\). By (1), the fraction of starts with a word of at most \(aL\) nonzero digits is at most
\[
 \frac{\lceil J/D\rceil(L+1)b^{L E_b(a)}}{J}
 \le \frac{2(L+1)b^{L E_b(a)}}{M}.                         \tag{2}
\]
The same holds for the fraction with at most \(aL\) nonmaximal digits (digits not equal to \(b-1\)). If the right side of (2) tends to zero, summing Hamming weights over all starts yields at least \((1-o(1))aLJ\) nonzero-digit incidences. Each digit belongs to at most \(L\) windows. Thus at least \((a-o(1))J\) of the \(K\) low digits are nonzero, and at least \((a-o(1))J\) are nonmaximal. If \(L=o(K)\), each lower bound is \((a-o(1))K\).

For fixed \(b\), Legendre's formula gives
\[
 K=\kappa_b n+O_{b,c}(\log n),\qquad
 \kappa_b=\min_{\ell\mid b,\ \ell\ {\rm prime}}\frac1{(\ell-1)v_\ell(b)}>0. \tag{3}
\]
Indeed \(K=\min_{\ell\mid b}\lfloor v_\ell(F)/v_\ell(b)\rfloor\), and \(v_\ell(n!)=n/(\ell-1)+O_\ell(\log n)\). In particular \(K<n\) for large \(n\): if \(2\mid b\), \(K\le v_2(n!)=n-s_2(n)<n\), while any odd prime divisor gives \(K\le n/2\). Fix \(C>1\) and assume \(n<p\le n^C\). Then \(L=O_{b,C}(\log n)\) and
\[
 (L+1)b^{L E_b(a)}\ll_{b,C,a}(\log n)n^{2C E_b(a)}.       \tag{4}
\]
If \(b^{p-1}\not\equiv1\pmod{p^2}\), reduction of \((\mathbb Z/p^2\mathbb Z)^\times\) onto \((\mathbb Z/p\mathbb Z)^\times\), whose kernel has order \(p\), gives \(D=p\operatorname{ord}_p(b)\ge p>n\). Hence \(M=J\asymp_b n\), and whenever \(2CE_b(a)<1\), (2)--(4) prove
\[
 \#\{\text{nonzero low digits}\},\
 \#\{\text{nonmaximal low digits}\}
 \ \ge (a-o(1))K.                                        \tag{5}
\]
This holds for every actual square owner in the indicated height range which is not base-\(b\) Wieferich, uniformly as \(n\to\infty\).

## 3. Density-one fixed-base result, including Wieferich owners

There is an elementary way to remove the base-\(b\) Wieferich restriction on a density-one set of rows, at some loss in entropy. We first bound the contacts of a single exterior prime.

Let \(X\ge2\), and fix a prime \(p>X\). Among integers \(X\le n\le2X\) with \(n<p\), there are \(O(X^{2/3})\) solutions of \(n!\equiv-sc\pmod p\), with an absolute implied constant for large \(X\) (in particular \(p\nmid c\)). List the solutions in increasing order. The sum of consecutive gaps is at most \(X+1\), so at most \((X+1)/H\) gaps exceed a positive integer \(H\). If a consecutive gap equals \(d\le H\), the earlier solution \(u\) satisfies
\[
 (u+1)(u+2)\cdots(u+d)-1\equiv0\pmod p.
\]
This monic polynomial of degree \(d\) has at most \(d\) roots modulo \(p\). Different earlier rows are distinct modulo \(p\), since all lie below \(p\). Therefore at most \(\sum_{d\le H}d\) consecutive gaps are at most \(H\). Take \(H=\lceil X^{1/3}\rceil\), which proves the claim. Square contacts are a subset of these ordinary contacts.

For a positive real \(T\), all primes \(p>X\) not dividing \(b\) with \(\operatorname{ord}_{p^2}(b)\le T\) have \(p^2\) dividing
\[
 \prod_{1\le k\le\lfloor T\rfloor}(b^k-1).
\]
Taking logarithms, their number is \(O_b(T^2/\log X)\), with no upper bound on \(p\). Combining with the contact estimate, the number of rows \(n\in[X,2X]\) which have any exterior prime-square owner with \(\operatorname{ord}_{p^2}(b)\le T\) is \(O_{b,c}(X^{2/3}T^2/\log X)\). In particular with any fixed \(0<\delta<1/6\) and \(T=X^{1/6-\delta}\), the number of exceptional rows is
\[
 O_{b,c}(X^{1-2\delta}/\log X).                             \tag{6}
\]
Rows outside this exception have \(D>X^{1/6-\delta}\) simultaneously at every exterior square owner. No theorem about the density of Wieferich primes is used.

Now fix \(C>1\) and \(0<a<(b-1)/b\) satisfying \(2CE_b(a)<1/6\). Choose \(\delta>0\) sufficiently small that \(2CE_b(a)<1/6-\delta\). For every \(n\in[X,2X]\) outside (6), simultaneously for every actual \(n<p\le n^C\), we have \(M\gg_b X^{1/6-\delta}\). Equations (2) and (4) tend to zero uniformly over those owners, and (5) follows with a uniform \(o(1)\). The dyadic exceptional estimate implies a density-one set of positive integer rows, by summing a geometric series over dyadic intervals. Thus every fixed base \(b\ge2\) and polynomial height exponent \(C>1\) admit a positive constant \(a\) such that, on density-one rows, the low \(K\) digits of every actual polynomial-height square cofactor contain at least \((a-o(1))K\) nonzero digits and at least that many nonmaximal digits.

This also forces \(\min(D,K-L)\gg_b n^{1/6-\delta}\) distinct length-\(L\) words on those rows, for polynomial-height owners including base-\(b\) Wieferich owners. Any period \(T'<X^{1/6-\delta}\) in the low digits is excluded in a block of length at least \(T'+L\) positioned as in Section 1.

## 4. Unconditional pointwise result with a small adaptive prime base

For every sufficiently large prime \(p\), there is a prime
\[
 \ell\le16(\log p)^2\quad\text{such that}\quad
 \ell^{p-1}\not\equiv1\pmod{p^2}.                          \tag{7}
\]
Here is an elementary proof. Put \(y=16(\log p)^2\) and \(m=\lfloor2\log p/\log y\rfloor\). If every prime \(\ell\le y\) were in the subgroup of \((\mathbb Z/p^2\mathbb Z)^\times\) defined by \(x^{p-1}=1\), then all products of \(m\) distinct primes \(\le y\) would be in that subgroup, which has exactly \(p-1\) elements. These products are distinct positive integers, at most \(y^m\le p^2\); none equals \(p^2\) because their prime factors are \(<p\), hence they give distinct residues modulo \(p^2\).

Write \(U=\log p\), \(V=\log U\), \(A=16\), so \(\log y=2V+\log A\). By the prime number theorem,
\[
 \pi(y)=(1+o(1))\frac{AU^2}{2V+\log A},\qquad
 m=\frac{2U}{2V+\log A}+O(1).
\]
Using \(\binom Nm\ge(N/m)^m\), we obtain
\[
 \begin{aligned}
 \log\binom{\pi(y)}m
 &\ge m\log(\pi(y)/m)\\
 &=\left(\frac{2U}{2V+\log A}+O(1)\right)
       \left(V+\log(A/2)+o(1)\right)\\
 &=U+\frac{(\log A-2\log2+o(1))U}{2V+\log A}.
 \end{aligned}
\]
The last expression exceeds \(U=\log p\) for large \(p\) because \(A=16>4\); the additive \(O(V)\) from rounding is absorbed in \(o(U/V)\). Thus the subgroup would contain more than \(p\) distinct residues, a contradiction, proving (7).

Fix \(C>1\). For any actual \(n<p\le n^C\), choose a prime \(\ell\) satisfying (7) and take the adaptive base \(b=\ell\). Then \(b=O_C((\log n)^2)\) and \(b<n\) for large \(n\). By the first term of Legendre's formula,
\[
 K=v_\ell(F)\ge\lfloor n/\ell\rfloor-v_\ell(c)
             \gg_{c,C}n/(\log n)^2,
\]
uniformly in the chosen prime. Also \(K<n\), \(D\ge p>n\), and \(L\le2C\log_2n+1=o(K)\).

To apply (2) with growing base, fix \(0<a<1/2\) so small that
\[
 2C\left(a+\frac{H(a)}{\log2}\right)<1.
\]
For every base \(b\ge2\), \(E_b(a)\le a+H(a)/\log2=:e\). Because \(b^L<bp^2\), we have, uniformly in this adaptive base,
\[
 (L+1)b^{LE_b(a)}
 \le(L+1)(bp^2)^e
 \ll_{C,a}(\log n)^{1+2e} n^{2Ce}=o(n/(\log n)^2).
\]
Thus (2) proves that at least \((a-o(1))K\) of the low digits of \(Q\) in this small prime base are nonzero, and at least that many nonmaximal, uniformly for every polynomial-height actual square owner. In particular each count is
\[
 \gg_{c,C}n/(\log n)^2.
\]
Moreover all its \(K-L\) indicated length-\(L\) words are distinct, by (1), since \(D>n>K\). There is no density-one qualifier in this adaptive-base conclusion.

## Scope

These are necessary complexity constraints on the actual integer cofactor \(Q=(n!/c+s)/p^2\), without a hypothesis that it has a prescribed digit expansion, short multiplicative expression or small kernel. They show that repeated or low-entropy digits cannot account for a polynomial-height square owner in the specified low-digit region, except for the explicit small-order exceptional set in the fixed-base statement. The pointwise adaptive-base version removes that exception. No assertion is made about the high digits of \(Q\), and the constraints do not exclude a general cofactor with sufficiently complex digits. In particular this does not solve the fixed-shift squarefreeness question in Erdős #1102.
