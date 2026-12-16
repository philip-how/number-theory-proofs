# A shaped subset of high ordinary square witnesses for \(2^n+3\)

There is an exact norm-and-continued-fraction description of every prime-square witness to \(2^n+3\). Using it, the number of ordinary witness primes in a single dyadic band \(P<p\le2P\) with norm error numerator \(|a|\le H\) is
\[
                 O\!\left(\frac{H+1}{\log(2+H/\log P)}\right)
                    \qquad(1\le H\le P/10).
\tag{1}
\]
Here ordinary means \(2^{p-1}\not\equiv1\bmod p^2\); the prime count itself does not need that restriction. If \(P>X\), an ordinary prime can hit at most one \(n\in[X,2X]\), since the order of 2 modulo \(p^2\) is a multiple of \(p\). Thus (1) bounds a subset of *actual* high singleton rows for the one fixed translate, not an average over translates. It does not control the generic case \(|a|\asymp p\).

## The exact norm certificate

For \(n=2m\) put \((D,T)=(3,2^m)\); for \(n=2m+1\) put \((D,T)=(6,2^{m+1})\). Then \(p^2\mid 2^n+3\) for \(p\ge5\) is equivalent to \(T^2\equiv-D\bmod p^2\). In particular \(p\) splits in \(\mathbb Q(\sqrt{-D})\). There is a primitive norm representation
\[
             p^2=a^2+Db^2,\qquad b>0,\quad \gcd(a,b)=1,
\]
from a generator of one of the split prime-ideal squares. For \(D=6\) the class number is 2 (the reduced forms of discriminant \(-24\) are \([1,0,6]\) and \([2,0,3]\)), so the prime-ideal square is principal. For \(D=3\) one can square the integral generator of norm \(p=x^2+3y^2\): in the Eisenstein integer ring, units permit an integral-coordinate generator, since multiplication by units acts transitively on the three nonzero residue classes modulo 2. The primitive assertion follows from \((p)=\mathfrak p\bar{\mathfrak p}\ne\mathfrak p^2\), so \(p\) cannot divide both coordinates. Also \(p\nmid b\), since the norm equation would then give \(p\mid a\).

The condition is exactly \(Tb\equiv\pm a\bmod p^2\). Indeed \(a/b\bmod p^2\) is one root of the quadratic and the two signs exhaust its roots. If \(k=(Tb\mp a)/p^2\), then \(\gcd(k,b)=1\) and
\[
    \left|\frac{T}{p^2}-\frac{k}{b}\right|
      =\frac{|a|}{bp^2}\le\frac1{2\sqrt D\,b^2}<\frac1{2b^2}.
\]
Thus \(k/b\) is a continued-fraction convergent. The condition singles out its exact error numerator, not merely the existence of an approximant. In [Cornacchia's Euclidean formulation](https://people.math.carleton.ca/~williams/papers/pdf/165.pdf), it is the first remainder \(r\le p\) of \((p^2,T\bmod p^2)\): if \(r=|a|\) is a witness with denominator \(b\), the preceding remainder exceeds \((p^2-rb)/b>p\). The last inequality follows on writing \(x=r/b\), since \(x^2+D-x-\sqrt{x^2+D}\ge D-\sqrt D-1>0\). At that crossing a witness must satisfy exactly \(r^2+Db^2=p^2\). As a quick filter, \(r\) is odd in both cases and \(b\) is divisible by \(4\) for \(D=3\) and by \(2\) for \(D=6\), from reduction modulo 8.

## Counting the narrow norm strip

Factor \((p-a)(p+a)=D b^2\). Since \(\gcd(p-a,p+a)\mid2\), the factors have the form \(A r^2,B s^2\) with \(A,B\) from a fixed finite set of squarefree integers supported on primes dividing \(2D\), and \(AB\) has squareclass \(D\). In a band \(p\asymp P\), \(|a|\le H\le P/10\) implies \(r,s\asymp\sqrt P\) and
\[
                 |r-\alpha s|\ll H/\sqrt P,\qquad
                 \alpha=\sqrt{B/A}.
\]
The quadratic irrational \(\alpha\) is badly approximable. For \(H\le\sqrt P\), distinct fractional parts of \(\alpha s\) with \(s\ll\sqrt P\) are separated by \(\gg1/\sqrt P\); for larger \(H\) sum the interval sizes over \(s\). This gives \(O(H+1)\) pairs even before checking for primes.

For the logarithmic gain, enlarge to a strip given by fixed bounds \(c\sqrt P\le s\le C\sqrt P\), \(|r-\alpha s|\le C H/\sqrt P\). In a residue pair modulo \(d\), put \(r=r_0+di,\ s=s_0+dj\). Bounded partial quotients of \(\alpha\) give an interval discrepancy \(O(\log P)\) for the rotation in \(j\) (decompose into blocks of continued-fraction denominator lengths). Thus one residue pair contributes area divided by \(d^2\), with error
\[
                       O(\log P+H/(d\sqrt P)).
\]
The second error accounts for endpoint rounding in the \(s\)-interval. We must have \((Ar^2+Bs^2)/2=p\) prime. For an odd prime \(\ell\nmid2AB\), the number \(\rho(\ell)\) of zeros of \(Ar^2+Bs^2\) modulo \(\ell\) is \(2\ell-1\) if \(-AB\) is a square and 1 otherwise. The density \(\rho(\ell)/\ell^2\) has sieve dimension one by the prime number theorem in fixed progressions.

Apply the upper Selberg sieve up to \(z=(H/\log P)^{1/10}\) when \(H/\log P\) is large; otherwise use the elementary pair count. The normalizer is \(\gg\log z\). For instance, truncate its multiplicative Euler product at primes up to \(z^\gamma\), with small fixed \(\gamma>0\). This product is \(\asymp\log z\); under the associated normalized squarefree weights the average of \(\log d\) is \(O(\gamma\log z)\), so a fixed proportion remains at \(d\le z\). The standard upper Selberg weights have at most a polylogarithmic bound by the local Euler factors. Since \(\rho(d)\le d\,2^{\omega(d)}\) for squarefree \(d\), summing the errors on least common multiples of the sieve indices costs
\[
 O\left(z^4\log P\,(\log(2z))^{O(1)}
          +(H/\sqrt P)z^2(\log(2z))^{O(1)}\right).
\]
Both terms are absorbed by \(O(H/\log z)\), using \(H\le P/10\). This proves (1). The Selberg upper-bound quadratic form is standard; see [Ford's sieve notes](https://ford126.web.illinois.edu/sieve2023.pdf).

## A uniform shaped consequence over the high range

As an illustrative summable profile, suppose \(P>X\) and \(\log P\le C X/L(X)\) for some \(L(X)\to\infty\). In each dyadic band restrict to
\[
 |a|\ \le\ H(P,X)
     =\frac{X}{\log P\,(\log (X/\log P))^{1+\eta}},
       \qquad \eta>0 \text{ fixed}.
\]
Taking the integer part, and giving zero contribution when \(H<1\), the elementary \(O(H)\) count already sums to \(O_\eta(X/(\log L(X))^\eta)=o(X)\): integrate \(X/[t(\log(X/t))^{1+\eta}]\) over the dyadic log-scale \(t=\log P\). This applies in particular to the [existing effective rational-abc high-prime cap](plus-three-multi-translate-high-cover.md), with a suitable diverging \(L\). For a **single** band (1) can instead handle much larger errors, e.g. \(|a|\le X\) when \(\log P=o(X)\) (if \(P\le10X\), the ordinary prime count itself suffices). Neither statement handles the most numerous angular range with \(|a|\) comparable to \(p\).

*AI-assisted proof note. These bounds replace one precisely specified part of the ordinary high tail; Wieferich squares and the unstructured ordinary tail remain open.*
