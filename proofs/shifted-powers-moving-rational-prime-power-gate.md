# A moving rational gate for large prime-power divisors of shifted powers

*AI-assisted proof note. Unconditional and effective. This excludes an explicit family of rational windows at subexponential scales, not generic large square divisors.*

Fix an integer \(c\ne0\) and \(e\ge2\). Write
\[
 n=dk+s,\qquad d\ge e+1,\quad s\ge0,\quad Y=2^k.
\]
Let \(p\) be odd, and let \(a,b\) be positive coprime integers with \(p\nmid a\), where \(p\) is prime. Write \(A=bp-aY\), so \(A\ne0\). There is an effective constant \(C_{e,c}\) such that if \(k>C_{e,c}d\log(2d)\) and
\[
 |c|a^d+
 2^s\sum_{j=0}^{e-1}\binom dj (bp)^j |A|^{d-j}<p^e, \tag{1}
\]
then \(p^e\nmid2^n+c\). The more general odd-integer version replaces \(p\nmid a\) by \((p,a)=1\).

The hypothesis permits the rational center \(a/b\), the Taylor depth \(d\), and the dyadic scale to grow together. It also gives a direct depth-\(e\) congruence, distinct from the [bounded short relations and rank chains](dyadic-short-relations-and-rank-chains.md) and from the [fixed polynomial sparsity criterion](shifted-powers-exponent-aligned-resultants.md).

## Proof

Suppose \(p^e\mid2^n+c\). Expand \(a^d(2^n+c)=c a^d+2^s(bp-A)^d\), discarding terms divisible by \(p^e\). The integer
\[
 F=c a^d+2^s\sum_{j=0}^{e-1}\binom dj (bp)^j(-A)^{d-j}
\]
is divisible by \(p^e\). Condition (1) forces \(F=0\). Put \(h=d-e+1\). Since \((A,a)=1\), this implies \(|A|^h\mid |c|\), in particular \(1\le|A|\le|c|\).

After factoring out \(A^h\), substitute \(bp=aY+A\) and call the remaining polynomial \(B(aY)\). Its degree is \(e-1\), with leading coefficient \(\pm\binom d{e-1}\), and its constant coefficient is
\[
 B(0)=\pm\binom{d-1}{e-1}A^{e-1}.
\]
The latter follows from the alternating partial binomial sum. In \(c a^d+2^s A^h B(aY)=0\), reduce modulo the odd part of \(a\). This odd part must divide \(\binom{d-1}{e-1}\), since \(A\) is coprime to \(a\). As \(k\gg_{e,c}\log(2d)\), every nonconstant term in \(B(aY)\) is divisible by a higher power of 2 than \(B(0)\). Thus \(v_2(B(aY))=v_2(B(0))=O_{e,c}(\log(2d))\). On odd parts the same equality shows that the odd part of \(|B(aY)|\) divides \(|c|\) times the \(d\)-th power of the odd part of \(a\). These bounds show \(|B(aY)|\le\exp(O_{e,c}(d\log(2d)))\).

But its nonleading coefficients are \(O_{e,c}(d^{e-1})\), while \(aY\ge Y\). Its leading term dominates for sufficiently large \(k\), giving \(|B(aY)|\gg_e Y^{e-1}\). For \(k>C_{e,c}d\log(2d)\) this contradicts the upper bound.

## Adaptive windows with no restriction on the remainder

Let \(L=\log_2 p\), \(d=\lfloor n/L\rfloor\ge e+1\), \(k=\lfloor n/d\rfloor\), \(Y=2^k\), and \(s=n-dk<d\). Then
\[
 Y^{d/(d+1)}<p<2Y.
\]
Along any regime in which \(k/(d\log(2d))\to\infty\) and \(d\to\infty\), choose fixed \(0<\alpha<1\) and \(0<\beta<e\). If \(p^e\mid 2^n+c\), there is no coprime positive pair \(a,b\) satisfying
\[
 b\le Y^{\beta/d},
 \qquad |bp-aY|\le Y^{\alpha/(d-e+1)}. \tag{2}
\]
Indeed \(a\le3b<p\) for large parameters. Dividing the first term of (1) by \(p^e\) gives at most \(Y^{\beta-ed/(d+1)+o(1)}\); here \(3^d=Y^{o(1)}\). In the remaining terms \(|A|\le bp\), so their normalized sum is at most
\[
 O_e\left(\frac{2^s d^{e-1}b^{e-1}|A|^{d-e+1}}p\right)
 \le Y^{\alpha+(e-1)\beta/d-d/(d+1)+o(1)} .
\]
Both tend to zero. The same proof works with fixed \(d\ge e+1\) as \(k\to\infty\) if \(\beta<ed/(d+1)\) and \(\alpha+(e-1)\beta/d<d/(d+1)\).

For example, if \(\log_2 p\) is comparable to \(n^\theta\) for a fixed \(1/2<\theta<1\), then \(k\asymp n^\theta\), \(d\asymp n^{1-\theta}\), and the denominator and linear-error bounds in (2) are each exponential in a constant times \(n^{2\theta-1}\). In particular at square depth these are growing, genuinely subexponential rational windows. They do not cover all primes in the shell; generic rational approximation at this denominator range gives errors far larger than (2).
