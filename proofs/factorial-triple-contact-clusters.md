# Sharp height of the signed factorial triple resultant

*AI-assisted refinement of the [triple-resultant method](factorial-average-residue-multiplicity-resultants.md). This constrains three contacts sharing one prime; it does not exclude a singleton square divisor.*

Let \(G_m(u)=\prod_{j=0}^{m-1}(u+j)\) and, for \(s,t\in\{-1,1\}\), put
\[
 R_{a,k;s,t}=\operatorname{Res}(G_a(u)-s,G_k(1-u)-t),\qquad
 B(a,k)=\prod_{i=0}^{a-1}\prod_{j=0}^{k-1}(1+i+j).
\]
For \(a\ge k\ge2\), as \(a\) tends to infinity,
\[
 \log |R_{a,k;s,t}|=\log B(a,k)+
 O\!\left(\log(2k)\frac{4^{a-1}}{(a-1)!}+\frac{1}{(k-1)!}\right)
\]
uniformly in the signs and \(k\). In particular \(|R|/B\to1\) uniformly as both gaps grow. For fixed \(k\ge2\), the more precise ratio limit is
\[
 \lim_{a\to\infty}|R_{a,k;s,t}|/B(a,k)=
 \prod_{i=0}^{\infty}\left(1-\frac{t\, i!}{(i+k)!}\right).
\]
Swapping the gaps also swaps the roles of the signs, without changing the absolute resultant, by the substitution \(u\mapsto1-u\).

## Real roots and their locations

For \(m\ge5\), the \(m\) roots of \(G_m(u)=s\) are real, one in each interval of radius \(1/2\) about \(-j,\ 0\le j<m\). At an interior separating half-integer the absolute product is \(L_rL_{m-r}\), where \(L_r=\prod_{i=0}^{r-1}(i+1/2)\). The ratio of consecutive products is \((r+1/2)/(m-r-1/2)\), so the minimum is at a central split. It equals \(45/32\) at \(m=5\) and increases with \(m\). The exterior endpoints have absolute value \(L_m>1\). Subtracting either sign preserves the alternating endpoint signs, giving the roots in the stated intervals.

Write the roots of \(G_a(u)=s\) as \(-i+z_i\), with \(|z_i|<1/2\). At such a root the \(j\)-th factor for \(j\ne i\) has absolute value at least \(|i-j|/2\), so
\[
 |z_i|\le \frac{2^{a-1}}{i!(a-1-i)!},\qquad
 \sum_i |z_i| \le \frac{4^{a-1}}{(a-1)!}.
\]
This also gives an alternative proof that the two polynomials defining \(R\) are coprime for all positive gaps. A common root would have \(0\le \operatorname{Re}u\le1\), since on each side some factor has absolute value at most one. For \(m\le4\), all nonreal roots of \(G_m(u)=s\) have negative real part: this is immediate for \(m=1,2\); for \(m=3\), use \(v=u+1\), so \(v^3-v=s\) and, if nonreal roots exist, their real parts in the \(u\)-variable are \(-1-v_0/2<0\) for the real root \(v_0\in(-3/2,3/2)\); for \(m=4\), set \(v=u+3/2\), so \(v^2=5/4\pm\sqrt{1+s}\). Hence a common solution would be real and strictly between 0 and 1. Both products must be \(+1\). The unique positive roots \(u_m\) of \(G_m(u_m)=1\) strictly decrease, with \(u_1=1,\ 1/2<u_2<2/3,\ u_3<1/3\). Whether one index is 1, both are 2, or both are at least 2 with one at least 3, these inequalities rule out \(u_a+u_k=1\).

## Computing the height

In the root product for \(R\) let \(D_i=G_k(1+i-z_i)>0\), \(b_i=G_k(1+i)=(i+k)!/i!\). For all sufficiently large \(a\), every \(|z_i|\le1/10\). The difference between \(\sum \log D_i\) and \(\log B=\sum\log b_i\) is bounded by \(2\sum_i|z_i|\sum_{j=0}^{k-1}1/(1+j)\). Also
\[
 D_i\ge(i+0.9)(i+1.9)(k-1)!,\qquad D_i\ge1.71,
\]
where the factorial comes from the remaining factors, and is one if \(k=2\). Thus
\[
 \sum_{i<a}|\log(1-t/D_i)|\ll\sum_{i<a}1/D_i\ll1/(k-1)! .
\]
The identity \(\log|R|=\sum_i\log D_i+\sum_i\log(1-t/D_i)\) proves the height estimate. At fixed \(k\ge2\), \(D_i\to b_i\) for every fixed \(i\); the summable bound by a constant times \((i+1)^{-2}\) in the last display proves the limit. For a gap of one, put it second by reflection; the linear polynomial instead gives the exact resultant magnitude \(|G_a(1-t)-s|\), which is one for \(t=1\) and \(|(a+1)!-s|\) for \(t=-1\).

## Uniform span cutoff

Let \(H=a+k\). The product \(B(a,k)\) is maximum at a balanced split for fixed \(H\): \(B(a+1,k-1)/B(a,k)=(k-1)!/a!\). It follows that for some absolute constant \(C\) and every \(H\ge2\),
\[
 \log |R_{a,k;s,t}|\le
 \log B(\lfloor H/2\rfloor,\lceil H/2\rceil)+C .
\]
For gaps both at least two this follows from the height estimate, with the finitely many smaller \(a\) absorbed in \(C\). For gap one, the bound \(|(a+1)!-s|\le H!+1\) is dominated for large \(H\) by \(B(2,H-2)=(H-2)!(H-1)!\), which is at most the balanced product. A fully explicit bound, without any unspecified constant, is
\[
 \log |R_{a,k;s,t}|\le
 \log B(\lfloor H/2\rfloor,\lceil H/2\rceil)+(3/2)H,\qquad H\ge9 .
\]
Indeed at least one gap is at least five, so evaluate the root product on that side. The envelope at the \(i\)-th root is \(2\prod_{j<k}(1+i+j+1/2)\). Relative to \(B(a,k)\) its total log correction is at most \(a\log 2+\frac12\sum_{i,j}1/(1+i+j)<3H/2\), since the \(d\)-th diagonal has at most \(d\) terms.

For all sufficiently large \(H\), the actual maximum of \(|R|\) over the signed gap splits occurs at a balanced split and \(s=t=-1\). The uniform \(O(1)\) error for gaps at least two makes the nearest unbalanced split lose: its \(B\)-value is smaller by a factor \(m\) if \(H=2m\), or by \(m(m+1)\) if \(H=2m+1\). All farther splits lose at least as much, and gap one was handled above. For a balanced split of large \(H\), the numbers \(D_i\) are all \(>1\); for fixed \(s\), replacing \(t=1\) by \(t=-1\) increases every factor of \(|R|\). Swapping the two sides gives the same strict comparison in \(s\). In particular, the maximum log-resultant differs from \(\log B(\lfloor H/2\rfloor,\lceil H/2\rceil)\) by \(o(1)\).

At a balanced split, Stirling summation of \(\log B(a,k)=\sum_{i<a}\big(\log(i+k)!-\log i!\big)\) gives
\[
 \log B(\lfloor H/2\rfloor,\lceil H/2\rceil)
 =\frac{H^2}{4}(\log H+\log 2-3/2)+O(H\log H).
\]
For \(H=2m\), substitute \(\log j!=j\log j-j+O(\log(j+2))\) and approximate the sums by integrals, with error \(O(H\log H)\). The two integrals over \([m,2m]\) and \([0,m]\) give \(m^2(\log m+2\log 2-3/2)\). Changing \(H\) by one changes the log product by \(O(H\log H)\), giving the odd case.

If three rows \(0\le n-a<n<n+k<p\) have factorials congruent up to sign to a common unit modulo \(p^e\), their two factorial ratios at \(u=-n\) give a common zero of the defining polynomials for some signs. Thus \(p^e\mid R\) by the integral resultant identity. In particular every span \(H\ge9\) with \(\log B(\lfloor H/2\rfloor,\lceil H/2\rceil)+(3/2)H<e\log p\) is excluded. More explicitly, for fixed \(e\), put \(L=\log\log p\) and \(C_e=\log(32e)-3\). For any fixed \(\epsilon>0\), the excluded spans include all
\[
 H\le \sqrt{\frac{8e\log p}{L}}\left[1+\frac{\log L-C_e-\epsilon}{2L}\right]
\]
for large enough \(p\). At the right-hand boundary the balanced main term is \(e\log p\,\{1-\epsilon/L+O((\log L)^2/L^2)\}\), and the \(O(H\log H)\) error is \(o(\log p/L)\). Monotonicity of the exact balanced product with \(H\) then covers smaller spans (the finitely many \(H<9\) use the nonzero fixed resultants). The exclusion applies at every location to the combined signed shifted-factorial contacts \(p^e\mid n!\pm c\), \(p\nmid c\).

The aggregate multiplicity estimates remain those of the [earlier triple-resultant note](factorial-average-residue-multiplicity-resultants.md). The new input here is the sharp factorial-product height, its fixed-gap limit and the explicit span bound; no improved aggregate exponent or priority is claimed.
