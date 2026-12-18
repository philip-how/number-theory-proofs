# A single factorial square witness constrains two Wilson companions

*AI-assisted research note. This does not exclude the original square witness.*

Let \(p=2M+1\ge5\) be prime, \(n=M\pm h\), \(s=M\mp h\) with \(1\le h\le M\), and \(p\nmid c\). If \(p^2\mid n!+c\), then two actual companion integers are divisible by \(p\):
\[
 C_p=(M!)^2-(-1)^{M+1},\qquad
 B_{p,s,c}=c\,s!-(-1)^s .
\]
Set \(A_h=2\sum_{i=1}^h(2i-1)^{-1}\), an ordinary positive rational number with denominator prime to \(p\). If \(A_h\not\equiv0\bmod p\), at least one of the two companions has valuation **exactly one**. More generally, if \(p^3\mid n!+c\) and \(v_p(A_h)\le1\), then at least one companion has valuation at most \(1+v_p(A_h)\). If \(p\equiv3\bmod4\), the central companion has exactly the valuation of the unique shifted \(M!\pm1\) divisible by \(p\). If \(c=\pm1\), the reflected companion also differs at most by sign from a factorial shift of this same two-sign menu.

## Exact anchored transfer

Wilson's theorem gives \((M!)^2\equiv(-1)^{M+1}\bmod p\) and \(n!s!\equiv(-1)^{s+1}\bmod p\). In particular the hypothesis implies \(c\,s!\equiv(-1)^s\bmod p\). The factorial quotient is an exact rational identity:
\[
 \frac{(M+h)!(M-h)!}{(M!)^2}
 =\prod_{i=1}^{h}\frac{M+i}{M-i+1}
 =(-1)^h U_h,\qquad
 U_h=\prod_{i=1}^h\frac{1+p/(2i-1)}{1-p/(2i-1)}.
\]
Define the three units \(D=n!/(-c)\), \(V=c\,s!/(-1)^s\), and \(Z=(M!)^2/(-1)^{M+1}\) in \(1+p\mathbb Z_p\). Since \(s\equiv M+h\bmod2\), the exact relation is \(DV=ZU_h\). In particular
\[
 \log V-\log Z=\log U_h-\log D,\qquad
 \log U_h=2\sum_{j\ge0}\frac{p^{2j+1}}{2j+1}
                    \sum_{i=1}^h(2i-1)^{-2j-1}.
\]
For \(p\ge5\) this is congruent to \(p A_h\) modulo \(p^3\). Also the logarithm preserves the valuation of the difference from 1. If \(D\equiv1\bmod p^2\) and \(A_h\) is nonzero modulo \(p\), the left side has valuation exactly one. If \(D\equiv1\bmod p^3\) and \(v_p(A_h)\le1\), it has valuation exactly \(1+v_p(A_h)\). Thus the two summands cannot both have larger valuation. The \(M!\) interpretation when \(p\equiv3\bmod4\) follows by factoring \((M!)^2-1=(M!-1)(M!+1)\), of which exactly one factor is divisible by \(p\).

## Uniform window around the midpoint

For primes \(Y<p\le2Y\) and integers \(1\le h\le H=o(Y)\), every denominator above is a unit for all large \(Y\). The reduced numerator of \(A_h\) is positive and bounded by \(O(\log(h+1))\,\operatorname{lcm}(1,3,\ldots,2h-1)\). By the prime number theorem the logarithm of its product over \(1\le h\le H\) is at most \((1+o(1))H^2\) as \(H\to\infty\). Each prime for which some numerator is divisible by \(p\) consumes at least \(\log Y\) from this height. Thus the square-witness transfer holds on the whole window simultaneously outside at most
\[
 (1+o(1))\,H^2/\log Y
\]
exceptional primes. If \(H=o(\sqrt Y)\) the exception is density zero in the band; if \(H=C\sqrt Y\) its upper relative proportion is at most \(C^2\). If restricting to primes \(3\bmod4\), the latter bound is \(2C^2\) by the prime number theorem in that progression. For the cube-witness conclusion use divisibility by \(p^2\) instead; the upper exceptional count is halved. Also for every sufficiently large prime the first transfer holds pointwise throughout \(h\le(1/2-\epsilon)\log p\), since the same numerator bound is then strictly below \(p\).

The argument starts from one actual witness and restricts two actual companions, not independently adjustable lifts. It does not distinguish which companion is simple, does not assert squarefreeness of any row, and for \(c\ne\pm1\) the reflected integer is a scaled affine form, not the original fixed shift.
