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


## A binary refinement: long signatures in a polynomial high-prime range

For each actual witness let \(s=v_2(b)\) and define
\[
                \mathcal L=s+\lfloor\log_2(p/|a|)\rfloor .
\]
This is a specified forward signature of the canonical Euclidean crossing, not the longest possible such signature. For \(T,2T,\ldots,2^s T\) the crossing remainder remains \(|a|\) while its denominator is \(b,b/2,\ldots,b/2^s\), by the same numerator congruence. After that, hold the denominator \(b/2^s\) fixed and double the remainder until it exceeds \(p\). Every stated step is a convergent by the strict Legendre criterion and is the canonical crossing: after \(s\) steps the denominator is at most \(p/(2\sqrt D)\), so the preceding remainder exceeds \(p^2/(b/2^s)-p>p\). Coprimality of the convergent numerator and denominator persists.

For each fixed \(K>1\), in dyadic bands \(X<P\le X^K\), witnesses satisfying
\[
                       2^{\mathcal L}\ \ge\ C (P/X)(\log X)^2
\tag{2}
\]
occur on \(o(X)\) rows in total, for a fixed absolute \(C\). Here is the joint angular and binary sieve giving the gain. Since \(a\) is odd and \(b\) even, the integers \((p-a)/2,(p+a)/2\) are coprime and their product is \(D(b/2)^2\). Thus
\[
             p=Ar^2+Bs_0^2,\quad a=Bs_0^2-Ar^2,\quad b=2rs_0,
\]
where \(A,B\) are coprime squarefree with \(AB=D\). Write \(L=\lceil\log_2((P/X)(\log X)^2)\rceil\), and set \(J=P/2^L\asymp X/(\log X)^2\). We count the branch \(\mathcal L\ge L\), adjusting a fixed constant in (2) if necessary.

If \(s\ge L-3\), one coordinate is a multiple of \(2^{L-4}\), since the coordinates are coprime. Fix it and use the one-variable upper Selberg sieve for the other coordinate in an interval of length \(O(\sqrt P)\). The quadratic form has two roots at split odd primes not dividing the fixed coordinate or \(2D\); the correction factor for the omitted primes of that coordinate is at most a constant times \(\prod_{q\mid j}(1+6/q)\), where \(j\) is the quotient by the required 2-power. This product has bounded average over positive \(j\le Y\), by expansion and \(\sum_{d}\mu^2(d)6^{\omega(d)}/d^2<\infty\). The count is \(O_K(J/\log X)\), or zero if the large 2-power exceeds the coordinate range.

For a prescribed \(s<L-3\), the condition forces \(|a|\le H=2P\,2^{s-L}\). The coordinates are comparable to \(\sqrt P\), and one is divisible by \(M=2^{s-1}\). Use it as the independent coordinate, writing it \(Mj\). The strip has width \(O(H/\sqrt P)\), length \(O(\sqrt P/M)\) in \(j\), and area \(O(H/M)=O(J)\). Its rotation slope is \(M\alpha\), for one of two fixed quadratic irrationals \(\alpha\). [Ridout's theorem](https://doi.org/10.1112/S0025579300001339), with the prime 2, gives
\[
              \|M\alpha k\|\gg_{\eta,\alpha} M^{-\eta}k^{-1-\eta}.
\]
Indeed apply Ridout to the reduced fraction for the nearest integer divided by \(Mk\); if reduction cancels \(g\), the gain from reducing its square denominator more than pays for the lost 2-part. Continued-fraction block decomposition then gives rotation discrepancy \(O_{\eta,\alpha}((MN)^\eta\log(2N))\) on length \(N\): each partial quotient up to that length is \(O((MN)^\eta)\). In any odd residue pair modulo an index \(d\) the remaining rotation length satisfies \(MN\ll\sqrt P\). Thus the error per residue pair is \(O_{K,\eta}(P^\eta\log P+H/(d\sqrt P))\), including floor errors at the strip boundaries.

Take a small fixed sieve parameter \(z=X^\tau\). If \(M\le\sqrt P/z^8\), sum the strip residue errors as in (1), giving \(O(z^4P^\eta(\log P)^{O(1)}+(H/\sqrt P)z^2(\log P)^{O(1)})\). Choose \(\eta,\tau>0\) sufficiently small relative to \(K\). Both errors are \(o(J/\log X)\); the dimension-one sieve main term is \(O(J/\log X)\). If \(M>\sqrt P/z^8\), fix each of the \(O(\sqrt P/M)\) divisible coordinates and apply the one-variable sieve to the other in its strip interval, of length \(O(H/\sqrt P)\) and with available bound at least a constant times \(J/z^8\). This length is polynomial in \(X\), so a sufficiently small power of \(X\) as sieve range gives a uniform \(O_K((H/\sqrt P)/\log X)\) bound times the same bounded-average prime-factor correction. The sum over fixed coordinates is again \(O_K(J/\log X)\).

There are \(O_K(\log X)\) possibilities for \(s\) and \(O_K(\log X)\) prime bands, so the total is \(O_K(X/\log X)\). Each ordinary \(p>X\) can contribute only one row in \([X,2X]\). This excludes a long-signature subset of the actual high ordinary tail; typical short signatures remain unbounded.
