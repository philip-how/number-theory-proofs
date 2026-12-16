# Sparse factoradic divisors of shifted factorials

*AI-assisted proof note, 16 December 2026. This is an unconditional restriction on actual divisors. It is not a bound for general singleton square witnesses.*

Write an integer in ordinary factoradic expansion \(D=\sum_i d_i i!\), \(0\le d_i\le i\), using \(i\ge1\). Fix a nonzero integer shift \(c\) and an integer \(K\ge2\). For large \(n\), put \(E_n=(n!+c)/|c|\). There is a constant \(C_{K,c}>0\) such that if \(D\mid n!+c\), \(D\) has at most \(K\) nonzero factoradic digits, and its largest occupied position \(a\) satisfies
\[
 a\ \ge\ C_{K,c}\,n
       \left(\frac{\log\log n}{\log n}\right)^{1/(K-1)},
\]
then \(E_n\mid D\). In particular for \(c=\pm1\), no such \(D\) is a proper divisor. For every fixed \(c\) no such \(D\) can have \(D^2\mid n!+c\). Equivalently, for each \(B<1/(K-1)\), the exclusion applies whenever \(a\ge n/(\log n)^B\) for all sufficiently large \(n\). The proof uses the same resultant strategy as the [binary grid argument](dyadic-sparse-exponential-divisors.md), but handles the changing factorial ratios through prime valuations.

## 1. Building a grid for the factorial arguments

The lowest occupied position \(i_0\) obeys \(i_0!\mid D\), hence \(i_0!\mid c\) for large \(n\); it is bounded in terms of \(c\). Absorb that term into a bounded constant. The term at position \(a\) ensures \(D\ge a!\), and \(D\le n!+c\) gives \(a\le n\) for large \(n\).

Set \(Q=\lceil 100 n/a\rceil\). Simultaneous Dirichlet approximation of the at most \(K-2\) interior positions \(i/a\) gives \(1\le t\le Q^{K-2}\) and integers \(j_i\), \(0\le j_i\le t\), with \(|ti/a-j_i|\le 1/Q\). Include the endpoints at \(0,t\) exactly; take \(t=1\) if there are no interior positions. Put \(m=\lfloor a/t\rfloor\) and \(\Delta=m/Q+t+2\), so \(|i-j_i m|\le\Delta\). In the indicated range \(a\ge n/(\log n)^B\) for some fixed \(B\), \(t\) and \(n/m\) are at most fixed powers of \(\log n\); in particular \(m\ge\sqrt n\) for large \(n\).

Write
\[
 D=A(m!),\qquad A(T)=\sum_i d_i\frac{i!}{(m!)^{j_i}}T^{j_i},
\]
where the bounded constant is assigned exponent zero. The rational polynomial has degree at most \(t\). There is a common denominator \(L\), supported on primes \(\le m\), for which
\[
 \log\|LA\|_2\le
 2\Delta\log m+O\!\left(a(1+\log t)+\log(Kn)\right).
 \tag{1}
\]
To check this bound, for \(p\le m\) use Legendre's formula:
\[
 \left|v_p(i!)-j_i v_p(m!)\right|
 \le \frac{\Delta}{p-1}
      +O\!\left((t+1)\left(1+\frac{\log n}{\log p}\right)\right).
\]
Choose \(v_p(L)\) as the maximum of the denominator valuations. The bound above applies to that maximum too, uniformly in \(i\). The total log contribution to the scaled coefficients at \(p\le m\) is at most \(2\Delta\log m+O(\Delta+tm)\), using Mertens' prime sum and \(\pi(m)\log n\ll m\) for \(m\ge\sqrt n\). For \(p>m\) there is no denominator, and the maximum contribution is bounded by that of \(a!\), at most \(a(\log(a/m)+O(1))\) by summing \(\log p/(p-1)\) on \(m<p\le a\). Since \(tm\asymp a\), and the digit and term-count factors contribute \(O(\log(Kn))\), this proves (1).

## 2. A factorial binomial on the same grid

Take \(h\) nearest to \(n/m\), breaking a tie either way. Put \(g=\gcd(n!,(m!)^h)\), \(W=n!/g\), and \(V=(m!)^h/g\). The integral polynomial
\[
 B(T)=W T^h+cV
\]
has \(B(m!)=V(n!+c)\). Using the same weighted valuation estimate with \(|n-hm|\le m/2\), first at \(p\le m\) and then at \(m<p\le n\), gives
\[
 \log\|B\|_2\le \tfrac12 m\log m+
       O_c\!\left(n(1+\log(n/m))\right).                 \tag{2}
\]
Here \(hm\asymp n\); the large-prime contribution is \(n(\log(n/m)+O(1))\), not \(h\) times that amount.

The polynomial is irreducible over \(\mathbb Q\). It is linear if \(h=1\). If \(h\ge2\), then \(m\le2n/3\), and for large \(n\) a prime \(p\in(3n/4,n]\) exceeds \(m\) and \(|c|\). Its valuation in \(W\) is exactly one, and it does not divide \(V\). The reciprocal polynomial \(cV T^h+W\) is therefore Eisenstein at \(p\).

## 3. The resultant and the actual divisor

As \(D\) divides \((LA)(m!)\) and \(B(m!)\), it divides the integral resultant of these two polynomials. By Hadamard on the Sylvester rows, (1)–(2) bound the logarithm of a nonzero resultant by
\[
 h\log\|LA\|_2+t\log\|B\|_2
 \le \tfrac12 a\log m+\frac{4n}{Q}\log m+
 O_c\!\left(\frac{n t^2}{a}\log n+
       nt(1+\log(n/m))+\frac{nt}{a}\log(Kn)\right).
\]
The first two terms are at most \(0.54a\log a\). Set \(x=n/a\), so \(t\le (101x)^{K-2}\) and \(n/m\ll xt\). The error \(nt(1+\log(n/m))\), divided by \(a\log a\), is bounded by a constant depending on \(K,c\) times \(x^{K-1}\log(2x)/\log n\) in the stated range. Taking \(C_{K,c}\) large makes this ratio small. The other two error terms are \(o(a\log a)\) there, because \(t,x\) are polylogarithmic. Consequently the bound is strictly below \(\log(a!)\le\log D\). The resultant must vanish.

Irreducibility gives \(B\mid LA\) over \(\mathbb Q\). Over the localization of \(\mathbb Z\) at primes \(\le n\), \(B\) has unit leading coefficient \(W\) and \(L,V\) are units. Polynomial division gives \(B\mid LA\) in that ring. Evaluation forces \(n!+c\) to divide \(D\) in the localization. Every prime \(p\le n\) has valuation in \(n!+c\) exactly \(v_p(c)\) for all sufficiently large \(n\), so \(E_n\) is coprime to every inverted prime. Hence \(E_n\mid D\) in the integers. The square-divisor claim follows since \(E_n^2>n!+c\) for large \(n\).

The same estimates also show that when \(a\ge\epsilon n\), the number of nonzero factoradic digits of a square root \(D\) as above must grow at least as a positive constant times \(\log\log n\): \(Q\) is bounded in terms of \(\epsilon\), so take \(K\le\kappa_\epsilon\log\log n\) with \(\kappa_\epsilon\) small enough that \(t\le(\log n)^{1/2}\). Then all three error terms are \(o(a\log a)\). This still leaves high-complexity factors and smaller divisors unresolved.

## Small moving shifts

The same conclusion applies uniformly on sequences of nonzero integer shifts \(c_n\) with \(\log|c_n|=o(n)\), including fixed nonzero polynomial shifts wherever their values are nonzero. It forces **the part of \(n!+c_n\) supported on primes \(>n\)** to divide \(D\); no formula for the part supported on smaller primes is needed.

Here one must normalize before taking the grid. If \(i_0\) is the lowest occupied position, \(i_0!\mid c_n\). Divide both \(D\) and the target by \(i_0!\). Write \(D_0=D/i_0!\), \(N_0=n!/i_0!\), and \(c_0=c_n/i_0!\). The lowest digit now contributes just its original coefficient. Use the same simultaneous approximation on the relative positions \(i-i_0\) with top endpoint \(a'=a-i_0\). The coefficient ratios become \((i!/i_0!)/(m!)^{j_i}\), and the valuation proof of (1) uses \(|i-i_0-j_i m|\le\Delta\); subtracting the additional factorial costs only one more Legendre error. For the target use \(h\) nearest to \((n-i_0)/m\), comparing \(N_0\) with \((m!)^h\) exactly as in (2). Since \(\log(i_0!)\le\log|c_n|=o(n)\), we have \(i_0=o(n/\log n)=o(a)\) and \(\log D_0\ge\log(a!)-o(n)\). The change \(a\mapsto a'\) leaves the strictly smaller resultant bound intact if the cutoff constant is taken large enough. The only extra target coefficient cost is \(\log|c_0|=o(n)\), which is absorbed by the existing \(O(nt(1+\log(n/m)))\) error after taking the resultant.

If \(h\ge2\), the Eisenstein prime can be chosen in \((3n/4,n]\) exceeding both \(m\) and \(i_0\) and not dividing \(c_0\): the log product of primes in this interval is \(\asymp n\), while \(\log|c_0|=o(n)\). Localization then forces the part above \(n\) to divide \(D_0\), and hence \(D\). In particular an actual squared prime \(p^2\mid n!+c_n\) with \(p>n\) cannot itself have the sparse-factoradic expansion in the theorem: the part supported on primes \(>n\) would contain \(p^2\) and could not divide \(p\).

## The complementary quotient for an intermediate square

There is an elementary restriction in the opposite direction as well. Suppose \(M\mid n!+c\), \(M>|c|\), and \(D=(n!+c)/M\). If the factoradic digits of \(D\) at \(i,\ldots,i+h-1\) are all zero, with \(i+h\le n\), then
\[
 (i+1)(i+2)\cdots(i+h)\le M+|c|/i!.
\]
Indeed \(S=D\bmod i!\) lies in \([0,i!)\) and is also congruent to \(D\bmod(i+h)!\). Consequently \((i+h)!\mid MS-c\), which is nonzero because \(c\ne0\) and \(M>|c|\), and its absolute value is at most \(Mi!+|c|\). A run of maximal digits \(d_j=j\) has the same bound, using the representative \(S-i!\) since \(\sum_{j=i}^{i+h-1}j\,j!=(i+h)!-i!\).

More generally put \(X=D\bmod j!\) for \(j\le n\). For integers \(a,b\), \(b>0\), if \(|bX-a j!|\le i!\) and \(M>b|c|\), the same argument applied to \(M(bX-a j!)-bc\) gives \(j!/i!\le M+b|c|/i!\). This bounds how closely these complementary residues can approach a fixed rational within a long factoradic block.

In particular, for an actual \(p^2\mid n!+c\) with \(n<p\le n^C\), use \(M=p^2\). Runs of zero or maximal digits starting above \(n/2\) have bounded length \(O_C(1)\), and the quotient \((n!+c)/p^2\) has \(\gg_C n\) nonzero factoradic digits there. These are necessary conditions on the actual quotient, not a proof that the square cannot occur.
