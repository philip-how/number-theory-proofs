# Ordinary-prime exclusion near thirds, quarters and sixths of the modulus

This is a partial result for shifted factorials and [Erdős problem #1102](https://www.erdosproblems.com/1102). It excludes actual prime divisors (and hence square divisors) in growing, specifically congruent corridors. It does not exclude prime divisors at arbitrary exterior primes or prove fixed-shift squarefree infinitude.

## 1. A polynomial-width corridor theorem

Fix a nonzero integer \(c\), and let \(X\to\infty\), \(1\le T\le X/10\). For \(d=3,4,6\), consider actual contacts
\[
 X\le n\le2X,\qquad p\equiv1\pmod d,\quad
 n=(p-1)/d+t,\quad |t|\le T,\quad p\mid n!+c.
\]
The number of pairs \((n,p)\) is
\[
 O_c\left(\sqrt X (T+1)\left[1+\frac{T\log(2+T)}{\log X}\right]\right). \tag{1}
\]
In particular with \(T=X^{1/4-\epsilon}\), for any fixed \(0<\epsilon<1/4\), all but \(O_c(X^{1-2\epsilon})\) rows are clean at all three corridors. The condition \(p\equiv1\pmod d\) is essential to the statement. A union over \(|c|\le X^\eta\), excluding zero, is also valid with an exceptional bound \(O_{\eta}(X^\eta\sqrt X(T+1)[1+T\log(2+T)/\log X])\); thus \(\eta+2\delta<1/2\) works for \(T=X^\delta\).

Put \(m=(p-1)/d\). Here \(p\asymp X\), \(n<p\), and the integer factors in the following reduced signed rational \(A/B\) are prime to \(p\) (with \(B>0\)):
\[
 \frac{n!}{m!}\equiv A/B\pmod p,\qquad
 (A,B)=
 \begin{cases}
 (\prod_{j=1}^{t}(dj-1),d^t), &t\ge0,\\
 ((-d)^u,\prod_{j=0}^{u-1}(dj+1)), &t=-u<0 .
 \end{cases}
\]
The two entries are coprime; empty products equal 1. Thus \(m!\equiv-c B/A\). A contact also implies \(p\nmid c\).

### Thirds

Write \(p=3m+1\), with \(m\) even. Jacobi's classical binomial congruence gives
\[
 4p=L^2+27M^2,\quad L\equiv1\pmod3,\quad
 {2m\choose m}\equiv-L\pmod p .
\]
Wilson reflection gives \((2m)!\equiv-1/m!\), hence
\[
 p\mid c^3 B^3 L+A^3.\tag{2}
\]
Here \(|L|\le2\sqrt p\). If the integer in (2) vanishes, coprimality forces \(B=1\); this occurs only at \(t=0,-1\). Then \(c\mid A\), and the trace condition leaves precisely the possibilities \((t,c,L)=(0,-1,1),(-1,3,1)\). Each gives \(O(\sqrt X)\) possibilities for \(p\) from the norm identity. These are necessary, not sufficient, conditions.

### Quarters

Write \(p=4m+1=a^2+b^2\) with \(a\equiv1\pmod4\). Gauss's classical congruence gives \({2m\choose m}\equiv2a\), and Wilson gives \(((2m)!)^2\equiv-1\). Hence
\[
 4c^4B^4a^2+A^4\equiv0\pmod p.
\]
Since \(a^2\equiv-b^2\), at least one sign yields the *linear* trace constraint
\[
 p\mid A^2\pm 2c^2 B^2 b.\tag{3}
\]
The possible integer zeros force \(B=1\) and \(|b|=A^2/(2c^2B^2)\). If \(t\ge0\), the numerator is odd and the denominator even, impossible. If \(t<0\), coprimality implies \(t=-1\), where \(A=-4,B=1\); necessarily \(c=\pm1,\pm2\), with \(|b|=8,2\) respectively. These fixed \(b\) cases again give \(O(\sqrt X)\) possible \(p\). One can alternatively count using the nonzero integer \(4c^4B^4 a^2+A^4\), without handling zeros at all.

### Sixths

Write \(p=6m+1\), \(f=m!,g=(2m)!,h=(3m)!\). In the product for \(g\), the even factors give \(2^m f\); reflection of the odd factors in \(p\) gives \((-2)^m h/g\). Therefore
\[
 g^2\equiv(-4)^m f h,\quad h^2\equiv(-1)^{m+1},\quad
 g^{12}\equiv(-1)^{m+1}f^6\pmod p .
\]
The last equality uses \(2^{12m}\equiv1\). Applying the third identity at \(2m\) gives \(g^{-3}\equiv L\), with the same Jacobi norm and trace convention. Consequently
\[
 p\mid c^6 B^6 L^4-(-1)^{m+1}A^6.\tag{4}
\]
An integer zero requires odd \(m\), \(B=1\), and \(|L|^2=(|A|/|c|)^3\). For \(t=0\) this forces \(c=\pm1,L=1\); for \(t=-1\) it forces \(c=\pm6,L=1\), since 6 is squarefree. Thus all integer zeros have \(O(\sqrt X)\) possibilities.

### Counting

In each case, there are \(O(\sqrt X)\) traces, \(O(T+1)\) offsets and at most two signs. Every nonzero integer in (2), (3) or (4) has logarithmic absolute value
\[
 O(\log X+\log(2+|c|)+T\log(2+T)).
\]
Since every eligible prime is \(\gg X\), the number of distinct such prime divisors of that integer is bounded by its logarithm divided by \(\log(X/C)\) for an absolute \(C\). Once \(t,p\) are fixed, the row \(n\) is fixed. Summing, and including the finitely many integer-zero cases above, proves (1) and its asserted uniform variant.

## 2. Sharper inner corridors

The same identities give pointwise or stronger counting bounds in logarithmic-width subcorridors. In this section \(c\) is fixed, \(\epsilon>0\) is fixed, and the bounds apply to all sufficiently large \(X\).

For thirds, if
\[
 0\le t\le(1/3-\epsilon)\frac{\log X}{\log\log X}
 \quad\text{or}\quad
 0<-t\le(1/6-\epsilon)\frac{\log X}{\log\log X},
\]
the integer in (2) is smaller than \(p\) in absolute value: in the positive direction \(B=X^{o(1)}, |A|^3\le X^{1-3\epsilon+o(1)}\); in the negative direction \(|A|=X^{o(1)}, B^3|L|\le X^{1-3\epsilon+o(1)}\). Thus only the two integer-zero cases in Section 1 can occur. In particular, for \(c=1\) there are **no** ordinary contacts in these two subcorridors.

For quarters, (3) similarly has absolute value strictly less than \(p\) when
\[
 0\le t\le(1/2-\epsilon)\frac{\log X}{\log\log X}
 \quad\text{or}\quad
 0<-t\le(1/4-\epsilon)\frac{\log X}{\log\log X}.
\]
There are no positive-direction contacts, for any fixed nonzero integer shift. The negative direction allows only the integer-zero exceptions \(t=-1, c=\pm1,\pm2\); these contribute at most \(O(\sqrt X)\) pairs. In particular for fixed \(c=1\), all nonnegative offsets here, and negative offsets other than \(-1\), are pointwise clean.

For sixths with \(m\) odd (\(p\equiv7\pmod{12}\)), there is an additional Pell refinement. Set \(D=|c|^3 B^3, E=|A|^3\). Equation (4) gives a sign \(\sigma\in\{-1,1\}\) and an integer \(k\) with
\[
 D L^2+\sigma E=kp.
\]
For \(|t|\le(1/3-\epsilon)\log X/\log\log X\), we have \(E<p\) and \(0\le k\le4D\). The case \(k=0\) is exactly the sixth integer-zero case above. If \(k=4D\), then \(\sigma=1\) and \(27D M^2=E\). Coprimality forces \(B=1\); since \(3\mid E\), necessarily \(t=-1\), \(|c|^3 M^2=8\), so \(c=\pm2,M=\pm1\). These exceptional cases have at most \(O(\sqrt X)\) pairs.

For \(0<k<4D\), substitution of the norm relation gives
\[
 (27kM)^2-27k(4D-k)L^2=108k\sigma E.\tag{5}
\]
For each fixed \(t,k,\sigma\) the right side is a nonzero integer of polynomial height in \(X\) and the variables and coefficients have polynomial height. If the coefficient of \(L^2\) is a square, factor the left side into two integers; the divisor bound gives \(X^{o(1)}\) possibilities. Otherwise write this coefficient as \(s^2D_0\) with squarefree \(D_0>1\). The algebraic integer with coordinates \((27kM,sL)\) in \(\mathbb Q(\sqrt{D_0})\) generates an integral ideal of norm \(|108kE|\). There are at most \(\tau(|108kE|)\) such ideals (Euler factors in a quadratic field). For each principal ideal, the possible generators differ by units; both real absolute values are polynomially bounded above, and bounded away from zero by an inverse polynomial via the nonzero integer norm. The minimum positive logarithm of a real quadratic fundamental unit is at least \(\log((1+\sqrt5)/2)\), so there are \(O(\log X)\) generators in these bounds, uniformly in \(D_0\). Thus (5) has \(X^{o(1)}\) solutions per \(t,k,\sigma\).

There are only \(X^{o(1)}\) choices of \(k\) for nonnegative \(t\), since \(B=6^t=X^{o(1)}\), and at most \(X^{1-3\epsilon+o(1)}\) for negative \(t\) by the product bound for \(B\). Excluding the listed integer-zero cases, the resulting contact counts are respectively \(X^{o(1)}\) and \(X^{1-3\epsilon+o(1)}\). We have not proved that the listed exceptions are sufficient or that they actually have square depth.

## Attribution and limitation

The only binomial identities from outside the proof are the classical Gauss and Jacobi identities, in precisely their signed forms in J. B. Cosgrave and K. Dilcher, [*Mod p³ analogues of theorems of Gauss and Jacobi on binomial coefficients*](https://doi.org/10.4064/aa142-2-1), Acta Arithmetica 142 (2010), Theorems 1 and 4. Their applications to central factorial values are classical; see also their [*An Introduction to Gauss Factorials*](https://johnbcosgrave.com/media/files/02-introduction-gauss-factorials-cosgrave-dilcher.pdf), Section 6. The additional conclusions here concern growing offset windows, trace-bank counting and the sixth-corridor Pell count. No priority claim is made. All statements only concern the specified fractions and exterior primes with the specified congruence.
