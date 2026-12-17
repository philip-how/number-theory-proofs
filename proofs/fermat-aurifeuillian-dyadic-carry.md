# A 2-adic bound on actual primitive squares in the split \(2^{2r}+1\) rows

*AI-assisted proof note. The result restricts the 2-primary part of the residual index of an actual square owner. It does not exclude a generic Wieferich factor.*

For sufficiently large odd primes \(r\), any prime \(p\) of exact base-2 order \(4r\) with \(p^2\mid2^{2r}+1\) satisfies
\[
                           v_2(p-1)<\frac r5.
\]
More precisely, put \(n=2r\), \(t=v_2(p-1)\) and \(h=\lceil n/t\rceil\). The bands \(h\le10\) are absent.
Compare the [general affine carry note](dyadic-affine-modulus-carry-exclusion.md) and the [source-reported Fermat seed analyses](https://www.proofatlas.ai/collaboration/fermat-numbers-are-square-free/). The argument here uses the particular integer split on prime multiplier \(r\), not the general Fermat seeds.

## An odd-modulus carry

Write \(p=1+2^t a\) with \(a\) odd, \(L=\log_2 p\), \(\delta=ht-n\in[0,t)\), and \(R=2^\delta\). The integer
\[
 \frac{(p-1)^h}{2^n}=R a^h=\kappa(1-hp)+j p^2,\qquad
 \kappa=(-1)^{h+1},
\]
comes from \(2^n\equiv-1\bmod p^2\). Reducing modulo \(a\) gives \(j=\kappa(h-1)+a u\). After division by \(a\) the exact equality is
\[
 R a^{h-1}=\kappa\,2^t((h-1)p-1)+u p^2 .
\]
Thus \(u\equiv R a^{h-1}\bmod2^t\), so \(v_2(u)=\delta\) and \(|u|\ge R\). When \(aR\ge2h\), this gives \(|j|\ge aR/2\). Since \(p\ge2n+1\), \(h\le n\) and \(a\ge3\), positivity and the displayed identity give \(R a^h\ge aR p^2/4\). Thus
\[
               a^{h-1}\ge p^2/4,\qquad
               (h-3)L\ge(h-1)t-O(1).                 \tag{1}
\]
In the bounded \(h\) ranges used here, \(r\mid a\) and \(r\to\infty\) guarantee \(aR\ge2h\). The extra factor \(R\) in the carry bound comes from retaining the congruence after division by the odd part \(a\).

## The two halves and a cofactor constraint

Set \(m=(r-1)/2\), \(x=2^m\), so \(n=4m+2\). The [classical Aurifeuillian split](https://maths-people.anu.edu.au/brent/pub/pub135.html) is the identity
\[
 2^{2r}+1=L_+ L_-,\qquad L_\epsilon=2x^2+2\epsilon x+1.
\]
The two odd factors are coprime since their difference is \(4x\). Neither is a square for \(r>5\): a square would make \(x,x+\epsilon\) the two legs of a primitive Pythagorean triangle. The even leg \(x=2^m\) forces the parameters \(2^{m-1},1\), whose odd leg \(2^{2m-2}-1\) is not \(x+\epsilon\) for \(m\ge3\).

Hence \(M=L_\epsilon/p^2>1\) is an odd integer in the relevant half. Also \(t<m\), since for \(t\ge m\) one has \(p\ge x+1\) and \(L_\epsilon<2p^2\), which would force \(M=1\). Here \(t\ge2\) from the exact rank. Comparison of \(v_2(L_\epsilon-1)=m+1\) and \(v_2(p^2-1)=t+1\) gives \(v_2(M-1)=t+1\). In particular \(M\ge1+2^{t+1}\), and
\[
                        L\le m-t/2+O(1).               \tag{2}
\]
Combining (1) and (2) already excludes \(h\le7\). For \(h\le3\) this is immediate from growing \(t\). For \(4\le h\le7\), it forces \(t\le 2(h-3)m/(3h-5)+O(1)\), incompatible with \(t\ge(4m+2)/h\).

If \(h=8\), (1) gives \(L\ge7t/5-O(1)\ge 7m/10-O(1)\), so \(M=o(2^m)\). Since \(2t\ge m+1\),
\[
 M\equiv 1-2^{t+1}a\pmod {2^{m+1}}
\]
by linear inverse-square expansion. Thus \(a\equiv-(M-1)/2^{t+1}\bmod 2^{m-t}\). The fraction is a positive integer smaller than the modulus, so \(p\ge2^m-(M-1)/2+1\), incompatible with (2).

If \(h=9\), then \(2t\le m\), and \(L\ge4t/3-O(1)\) by (1). This gives \(M=o(2^{2t})\), since \(t\ge n/9\). Now the same linear expansion modulo \(2^{2t}\) gives \(p\ge 2^{2t-1}-(M-1)/2+1\). It contradicts (2) as \(5t/2-m\) grows linearly in \(n\). Thus \(h\ge10\), proving \(t<n/9\).

## Closing the tenth carry band

Let \(h=10\), \(A=2^t\), and suppose \(p\ge A^2/4\). Since \(n\le10t\), the half-size bound forces \(M=O(A)\), so \(b_0=(M-1)/(2A)\) is bounded. Also \(p\le(2^{-1/2}+o(1))A^2\) by \(M\ge1+2^{t+1}\) and \(2m\le5t-1\). The linear inverse expansion shows
\[
             J=\frac{M+2p-3}{A^2}
\]
is a positive integer less than 2, hence 1. This forces \(a=A/2-b_0\). But expanding to the quadratic term modulo \(2^{m+1}\) gives
\[
           J\equiv 3a^2\equiv 3b_0^2\pmod {2^{m-2t+1}},
\]
because \(t<n/9\), \(t\ge n/10\), and hence \(3t\ge m+1\), \(m-2t+1\le t-1\). The modulus grows exponentially and \(b_0\) is bounded, so \(J=1\) is impossible. It follows \(p<A^2/4\); positivity of the same integer \(J\) now gives \(M>A^2/2\), hence \(L\le m-t+O(1)\). We now exclude this remaining range as well.

Put \(D=x/A^2=2^{m-2t}\), an integer power of 2 tending to infinity. We have \(D^2/A=2^{2m-5t}\le1/2\). The lower bound on \(M\) already gives \(a=O(D)=O(\sqrt A)\), and consequently
\[
 M/A^2=J+o(1),\qquad J a^2=(2+o(1))D^2
\]
by \(p^2M=L_\epsilon\). Also (1) gives \(L\ge9t/7-O(1)\), so
\(M\ll 2^{2m-18t/7}\ll A^{17/7}\) and \(J=o(A)\). We have \(D=o(A)\) as well.

Substitute \(M=1-2Aa+A^2J\) and \(p=1+Aa\) in the exact half identity, and divide by \(A^2\):
\[
 J-3a^2-2\epsilon D+2Aa(J-a^2)+A^2(a^2J-2D^2)=0.
\]
The first three terms \(J-3a^2-2\epsilon D\) together are a multiple of \(A\), but not zero. If they vanished, the remaining equation would imply \(A\mid4a(a^2+\epsilon D)\), impossible since \(a,a^2+\epsilon D\) are odd. Therefore \(3a^2\ge(1-o(1))A\) by \(J,D=o(A)\) and positivity. The same congruence gives \(J\equiv3\bmod8\), so \(J\ge3\). On the other hand
\[
 J\le(6+o(1)) D^2/A
    =(3+o(1))\,2^{-(10t-n)/2}.
\]
As \(10t-n\) is nonnegative and even, it must be zero. But \(n=2r\) with large prime \(r\), so \(10t=n\) is impossible. This closes \(h=10\). The next band is not covered by this proof.

## Two-color consequence

If both squarefree seed colors \(3\) and \(5\) fail eventually, then every sufficiently large prime \(r\) needs a Wieferich \(p_0\) of order \(2r\) squaring into \(2^r+1\), and a distinct Wieferich \(p_1\) of order \(4r\) squaring into \(2^{2r}+1\). The ordinary seed factors stay simple by LTE. Both have size at most \((1+o(1))2^{r/2}\), by the full size of the first row and the half size of the second. Thus \(N=p_0p_1\le(1+o(1))2^r\). The order of 16 modulo either prime square is exactly \(r\), hence the same is true modulo \(N^2\); and \(N\equiv1\bmod r\). It follows \(N^2\mid16^{N-1}-1\). Distinct \(r\)'s give distinct \(N\), so eventual failure would force at least
\[
             (1/\log 2+o(1))\,\frac{\log Y}{\log\log Y}
\]
such semiprimes at most \(Y\). This is a necessary lower count, not an upper bound or a squarefreeness proof.

## The upper part of the eleventh band

In the band \(h=11\), one also has \(t\le3m/8+O(1)\). Suppose instead that \(8t-3m\to+\infty\); thus \(D^3/A^2=o(1)\) for \(A=2^t,D=x/A^2\). Use \(J=(M+2p-3)/A^2\), \(b_0=(M-1)/(2A)\) and set \(E_0=D^2/A\), a power of two. Here \(t<n/10\) and \(n=4m+2\) is even, so \(5t\le2m\) and \(E_0\) is integral.

If \(p\ge A^2/4\), then \(M\ll D^2\), \(b_0\ll D^2/A\), and (2) gives \(J=O(D/\sqrt A+1)\). The same quadratic inverse expansion as before gives \(J\equiv3 b_0^2\bmod 2D\). Both are \(o(D)\), the second by \(D^3/A^2=o(1)\), so \(J=3b_0^2\). But \(p=A^2J/2-Ab_0+1\), \(M=2Ab_0+1\). Dividing the half identity by \(A^5/2\) yields \(b_0 J^2=4E_0+o(1)\): the relative errors in the two factors are \(O(b_0/(AJ)+1/(Ab_0))\), and \(E_0=o(A^{1/3})\), \(b_0=O(E_0)\). The two sides before the error are integers, so \(9b_0^5=4E_0\), impossible by divisibility by 3.

If \(p<A^2/4\), then \(M\ge A^2/2\), so \(a=O(D)\), \(J a^2=(2+o(1))D^2\). By (1), \(L\ge 5t/4-O(1)\), and \(J=O(1+2^{2m-9t/2})=o(A)\) in this upper band. Define \(k=(3a^2+2\epsilon D-J)/A\). The exact expansion in the preceding section proves \(k>0\) (zero is impossible, and \(J,D=o(A)\)) and \(k\equiv4\bmod8\), while \(J\equiv3\bmod8\). Consequently \(a^2\gg A\), \(J=O(D^2/A)\). Substituting \(3a^2=A k+J-2\epsilon D\) back into that expansion gives
\[
  J k-6E_0
    =-\frac{J(J-2\epsilon D)}{A}
       +\frac{3[k-2a(J-a^2)]}{A^2}=o(1),
\]
using \(a=O(D)\), \(J=O(D^2/A)\), \(D^3/A^2=o(1)\). Hence \(Jk=6E_0\). Since \(J\) is odd and \(J\equiv3\bmod8\), this forces \(J=3\); and \(k\equiv4\bmod8\) then forces \(k=4,E_0=2\). These values themselves contradict the same identity: \(a^2/A\to4/3\), \(D/\sqrt A=\sqrt2\), and division of \(3[k-2a(J-a^2)]=A J(J-2\epsilon D)\) by \(6 A^{3/2}\) would give \((4/3)^{3/2}=-\epsilon\sqrt2\).

Both branches exclude divergence of \(8t-3m\). In particular the pointwise upper bound from the two halves is \(t\le3(r-1)/16+O(1)\) for sufficiently large \(r\). This still leaves lower carry bands, including part of the eleventh band, and gives no bound excluding a generic residual index.
