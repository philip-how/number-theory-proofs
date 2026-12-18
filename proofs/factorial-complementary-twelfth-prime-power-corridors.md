# Complementary factorial twelfths and their exact square-level digits

*AI-assisted proof note. For selected primes, one entire window excludes even a single prime factor of a fixed shift. On the compatible window the square-level equations below still contain actual factorial digits; their distribution is not assumed.*

Let \(p=12m+11\) be prime and put \(M=6m+5,\ Q=3m+2,\ B=2m+1,\ V=5m+4\). The two twelfth anchors are \(m=(p-11)/12\) and \(V=(5p-7)/12\). When \(p\equiv11\bmod24\), their factorials have opposite quadratic characters. For every fixed \(c\) with \(p\nmid c\), at least one of these individual indices therefore misses \(p\mid n!+c\), independently of all companion rows. On the prime sets below, a whole window at one of those anchors misses \(p\mid n!+c\), and about half the nearby quarter rows do as well.

## Opposite signs and two complementary windows

Put \(\chi=(\cdot/p)\), \(S(x)=\sum_{0<j<px}\chi(j)\), and \(E=S(1/2)\). For \(p\equiv11\bmod24\) one has \(\chi(-1)=-1,\ \chi(2)=-1,\ \chi(3)=1\). The dilation and reflection identities from [the rational-anchor note](factorial-inert-quarter-corridors.md) give:
- \(d=3,x=1/2\) gives \(S(1/6)=S(1/3)\);
- \(d=2,x=1/3\) then gives both as \(E/3\);
- \(d=2,x=1/6\) gives \(S(1/12)+S(5/12)=2E/3\).

Here \(E/3\) is odd because \(E\) is an odd integer and these relations make it divisible by 3. Also \(m+V=6m+4\) is divisible by 4 when \(p\equiv11\bmod24\). Hence
\[
       \chi(m!V!)=(-1)^{(m+V)/2-E/3}=-1 .
\]

For an integer \(H\), impose \(\chi(\ell)=\chi_4(\ell)\) for odd primes \(\ell\le12H+11\), other than 3, where \(\chi_4\) is the nontrivial character modulo 4. These conditions are equivalently that \(p\) is a nonzero square modulo each listed \(\ell\). The short step numerators \(12j-11\) and \(12j-7\) at the two anchors are both 1 modulo 4 and coprime to 6, for positive or negative offsets. Since \(\chi(12)=1\), their factorial character is constant throughout both radius-\(H\) windows. The missing condition at 3 is essential: \(\chi(3)=1\ne\chi_4(3)\), but 3 does not divide those numerators. Exactly one window has its character opposite \(\chi(-c)\).

As in the [quarter-corridor count](factorial-inert-quarter-corridors.md#counting-the-primes), writing \(\mathcal Q\) for the product of the listed primes, the compatible classes have index \(8\cdot2^{\omega(\mathcal Q)}\). Siegel–Walfisz gives \(X/(\log X)^{1+o(1)}\) eligible primes in \([X,2X]\) at \(H=A\log\log X\) for fixed \(A\). The [Linnik bound with exponent 5](https://www.mathnet.ru/eng/cheb681) applied to each favorable class yields \(X^{1/5-12\delta+o(1)}\) eligible primes up to \(X\) for \(H=(1/60-\delta)\log X\), discarding primes too small for both physical windows. With the [checked Dirichlet ERH input](https://math.mit.edu/~drew/erh/), character expansion gives the asymptotic \(X/(8\cdot2^{\omega(\mathcal Q)}\log X)\) in a dyad at \(H=A\log X\log\log X\) for \(A<1/(24\log2)\). These counts do not presume which of the two anchors has which sign.

## Quarter rows on the same prime set

At the quarter anchor \(Q=(p-3)/4\), the short step numerators are \(4j-3\). The only deviation from applying \(\chi_4\) to these numerators is their power of 3. Thus on the same prime set,
\[
 \chi((Q+h)!)=\chi(Q!)\,(-1)^{v_3((Q+h)!)-v_3(Q!)} .
\]
The sign \(f(k)=(-1)^{v_3(k!)}\) has sum \(O(\sqrt N)\) over every interval of \(N\) consecutive nonnegative integers. Indeed Legendre's formula makes the parity of \(v_3(k!)\) the sum of the ternary digits in odd positions. On each aligned block of size \(3^j\) the higher digits are fixed, and the absolute sign sum is \(3^{\lceil j/2\rceil}\); an arbitrary interval decomposes into boundedly many aligned blocks at each scale. The geometric sum of their square-root lengths is \(O(\sqrt N)\). Therefore at least \(H-O(\sqrt H)\) of the quarter rows are also clear of \(p\mid n!+c\), simultaneously with the entire clear twelfth window.

## Exact \(p^2\) lifts at the twelfth anchors

For all primes \(p=12m+11\), write \(H_j=\sum_{i=1}^j1/i\bmod p\), \(u=(H_M-H_V)/2\), \(t=(H_V-H_Q)/3\). Split \(B!\) into its even and odd factors. Each odd factor is \(p-2k\) for precisely one \(V<k\le M\), which gives
\[
 B!\equiv (-1)^{m+1}2^B\, m!\,M!/V!\;(1-pu)\pmod{p^2}.
\]
For \(Q!\), split the factors modulo 3. The multiples contribute \(3^m m!\); the other two classes are \(p-3k\) for \(Q<k\le4m+3\) and \(3k-p\) for \(4m+3<k\le V\), respectively. Both give the same relative first-order correction, and exactly \(m+1\) have the negative sign. Consequently
\[
 Q!\equiv (-1)^{m+1}3^Q\,m!\,V!/Q!\;(1-pt)\pmod{p^2}.
\]
Combining gives
\[
\begin{aligned}
 (m!)^2&\equiv 3^{-Q}2^{-B}(Q!)^2 B!/M!\,[1+p(u+t)],\\
 (V!)^2&\equiv 3^{-Q}2^B(Q!)^2 M!/B!\,[1+p(t-u)]\pmod{p^2}.
\end{aligned}
\]
Once \(n!\equiv-c\bmod p\) has been checked, \(p^2\mid n!+c\) is equivalent to the corresponding square expression being \(c^2\bmod p^2\), since the other signed factor is a \(p\)-unit. The equations retain lower-order physical factorial digits; they do not reduce to a single Wilson-prime test.

The same formula gives any offset digit exactly. For a rational anchor \(n_0=(a p-b)/d\), write the product over \(j=1,\ldots,h\) of \((dj-b)/d\) as \(R_h\), and the sum of \(1/(dj-b)\) as \(L_h\), using inverse products and negative sums over the backward path for \(h<0\). Then as long as the physical multipliers are units,
\[
       (n_0+h)!^2\equiv (n_0!)^2 R_h^2(1+2apL_h)\pmod{p^2}.
\]
The two instances here are \((a,b,d)=(1,11,12),(5,7,12)\).

## Spacing even in the compatible window

At an anchor \((ap-b)/d\) with \(d\ge2,\ \gcd(b,d)=1\), suppose two offsets \(h_1<h_2\) in \([-H,H]\) hit the same nonzero target modulo \(p\), with physical indices below \(p\). Their intervening product gives
\[
                  p\mid\prod_{j=h_1+1}^{h_2}(dj-b)-d^{h_2-h_1}.
\]
The integer on the right is nonzero: its product term is a unit at every prime divisor of \(d\). Its absolute value is at most \(2(dH+|b|+d)^{h_2-h_1}\), so
\[
             h_2-h_1\ge
             \frac{\log(p/2)}{\log(dH+|b|+d)}.
\]
The number of contacts in either window is therefore at most \(1+2H\log(dH+|b|+d)/\log(p/2)\), including actual square hits. For \(H\asymp\log p\), the compatible twelfth window has only \(O(\log\log p)\) candidates while the other has none on the stated prime set. For \(H\asymp\log p\log\log p\) the corresponding bound is \(O((\log\log p)^2)\). This is a rational-anchor bound only.

The opposite signs were checked at all 642 primes \(p\le50{,}000\) congruent to \(11\bmod24\); both splitting formulas and the square-level identities were checked at 109 primes \(p\le3000\) congruent to \(11\bmod12\).
