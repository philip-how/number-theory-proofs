# GRH weighted higher-power class-code obstruction for normalized factorials

*AI-assisted conditional partial result, 23 December 2026. This applies a smoothed prime-ideal formula and a weighted finite-field code argument to actual small-prime modularly powered classes. It is not a fixed-shift squarefree-infinitude theorem.*

Fix an odd prime \(r\) and \(N\to\infty\). Suppose nonzero signed integers \(A_1,\ldots,A_m\) all satisfy \(A_i\equiv1\pmod p\) for every prime \(p\le N\). For example take fixed signed normalized factorial translates \(1\pm n!/|c|\) with \(n\ge N\) sufficiently large. Let \(D\) be the positive \(r\)-power-free integer representative of a nonzero class in their multiplicative \(\mathbb F_r\)-span in \(\mathbb Q^\times/\mathbb Q^{\times r}\). A sign is itself an \(r\)-th power. Assume Dedekind GRH for the pure degree-\(r\) fields \(K=\mathbb Q(D^{1/r})\) for these nonzero classes. Then, uniformly,
\[
 \boxed{\log\operatorname{rad} D\ \ge\
        \left(\frac{\sqrt3}{2(r-1)}-o_r(1)\right)\sqrt N.} \tag{1}
\]
No cap is imposed on the number of inputs or their heights. This bounds the radical of the entire higher-power class, not just its numerical representative.

If the class span has dimension \(k\), and \(\mathcal P\) is the union of coordinate prime supports of its representatives, put \(\mathcal L=\sum_{p\in\mathcal P}\log p\). For each fixed \(\varepsilon>0\) and all sufficiently large \(N\),
\[
 \boxed{\mathcal L\ge\sum_{j=0}^{k-1}
 \max\left(\left(\frac{\sqrt3}{2(r-1)}-\varepsilon\right)r^{-j}\sqrt N,\log N\right).} \tag{2}
\]
The dimension can vary arbitrarily. The quadratic counterpart uses a sharper known least-prime bound in the [weighted squareclass note](factorial-grh-weighted-squareclass-code.md). The odd-prime radical bound is a conditional strengthening in the small-prime modularly powered setting, not an assertion that the ordinary full value is power-free.

## 1. Actual local roots and field discriminant

Represent a class by an integral product with exponents in \(\{0,\ldots,r-1\}\) and remove its sign and integer \(r\)-th powers to produce \(D\). For every \(p\le N\), \(p\nmid D\) and \(D\) is an \(r\)-th power in \(\mathbb F_p^\times\). The latter statement follows because the original product is \(1\bmod p\), and the removed factors are \(r\)-th powers of units. If the class is nonzero then there is a prime dividing \(D\) to exponent \(j\in\{1,\ldots,r-1\}\), so a root has valuation \(j/r\) there. Its local ramification index is divisible by \(r\), proving the degree is \(r\). At every prime \(p\mid D\) we have \(p>N\ge r\), so this local extension is totally and tamely ramified of degree \(r\); its discriminant exponent is \(r-1\). All other primes except possibly \(r\) do not divide the polynomial discriminant \(\pm r^r D^{r-1}\). At \(r\), because \(D\) is a unit, the field discriminant exponent is at most \(r\) by that same polynomial discriminant. Hence
\[
 \log|\Delta_K|\le (r-1)\log\operatorname{rad}D+r\log r. \tag{3}
\]

For \(p\le N\), \(p\ne r\), the polynomial is separable modulo \(p\), and its discriminant is a unit there. Its degree-one factors modulo \(p\) correspond to degree-one prime ideals in \(K\), exactly \(\gcd(r,p-1)=1+(r-1)\mathbf1_{p\equiv1\bmod r}\) of them. By the PNT and the fixed-modulus PNT in progressions, their weighted first-prime-power sum through \(N\), with weight \(N-p\), is
\[
 \sum_{\substack{p\le N\\p\ne r}}(N-p)\log p\,[1+(r-1)\mathbf1_{p\equiv1\bmod r}]
                    =(1+o_r(1))N^2. \tag{4}
\]
All terms are nonnegative; they occur in
\(\Psi_K^{(1)}(N)=\int_0^N\psi_K(t)dt\), where \(\psi_K\) is the usual prime-ideal-power Chebyshev function. Thus (4) is its lower bound. No hypothesis about a prime of \(D\) in a specific residue class is made.

## 2. A coefficient-explicit smoothed prime-ideal upper bound

Use Grenié–Molteni, [Explicit versions of the prime ideal theorem](https://arxiv.org/pdf/1312.4463), (2.6)–(2.8), Lemma 2.2 and the displayed integrated formula preceding (4.2). On Dedekind GRH all nontrivial zeros are \(\rho=1/2+it\). Their function
\[
 f_K(s)=\sum_\rho\operatorname{Re}\frac{2}{s-\rho}
      =\log|\Delta_K|+2\frac{\zeta'_K}{\zeta_K}(s)+O_r(1)
\]
for fixed real \(s>1\) satisfies \(f_K(s)\le\log|\Delta_K|+O_r(1)\) because the Euler-product logarithmic derivative is nonpositive. At \(s=(1+\sqrt3)/2\) the real summand is \(\sqrt3/(3/4+t^2)\), and
\[
 \frac1{|\rho(\rho+1)|}
 =\frac1{\sqrt{(1/4+t^2)(9/4+t^2)}}
 \le\frac1{3/4+t^2}.
\]
This follows by squaring, since the difference of the denominator squares is \(t^2\). Consequently
\[
 \sum_\rho\frac1{|\rho(\rho+1)|}
       \le\frac{1}{\sqrt3}f_K((1+\sqrt3)/2)
       \le\frac{\log|\Delta_K|+O_r(1)}{\sqrt3}.
\]
The same source's smoothed formula is
\[
 \Psi_K^{(1)}(N)=\tfrac12N^2-\sum_\rho
 \frac{N^{\rho+1}}{\rho(\rho+1)}-N r_K+r'_K+R_{r_1,r_2}(N).
\]
Here \(r_K\) is bounded by \(O_r(\log|\Delta_K|+1)\) by (2.8), and \(r'_K\) likewise by (2.7), the absolutely convergent Euler product at 2, and fixed degree. The elementary signature-dependent remainder is \(O_r(N\log N)\); this also follows by integrating the derivative bound of Lemma 2.2 from 3 to \(N\). Therefore
\[
 \Psi_K^{(1)}(N)\le\tfrac12N^2+\frac{N^{3/2}}{\sqrt3}(\log|\Delta_K|+O_r(1))
      +O_r(N\log|\Delta_K|+N\log N).
\]
Comparing (4), dividing by \(N^{3/2}\) and absorbing the \(O(N\log|\Delta_K|)\) term gives \(\log|\Delta_K|\ge(\sqrt3/2-o_r(1))\sqrt N\). Apply (3) to prove (1). Every bound in this comparison is uniform in \(D\) of the stated form and fixed \(r\).

## 3. Weighted \(r\)-ary class code

Prime-exponent vectors modulo \(r\) identify the given class span with a linear code over \(\mathbb F_r\); for odd \(r\), there is no separate sign obstruction. Give prime coordinate \(p\) the positive weight \(\log p\). Every nonzero word has weighted support at least \(d_0=(\sqrt3/(2(r-1))-\varepsilon)\sqrt N\) by (1); every coordinate has weight \(>\log N\).

The weighted puncturing proof works over \(\mathbb F_r\). Choose a minimum-weight nonzero word \(c\) of weight \(d\) and puncture its support. The kernel is precisely the span of \(c\): if a second independent word supported there existed, subtracting a scalar multiple of \(c\) would cancel one coordinate while leaving a nonzero word, contradicting minimality. For each nonzero punctured word, its \(r\) original representatives \(a+t c\) are all nonzero. At each coordinate of the support of \(c\), exactly \(r-1\) representatives are nonzero; outside that support all representatives agree. Thus if the punctured word has weight \(u\), the original weights sum to \(r u+(r-1)d\ge r d\), hence \(u\ge d/r\). Also \(u\ge\log N\). Repeating until dimension zero yields disjoint removed supports whose weights sum to at least the right side of (2), proving the claim.

For fixed \(r\) this gives explicit pointwise radical size and joint inventory limitations after arbitrary \(r\)-th-power removal. It is unchanged by removing higher-power factors of actual fixed-shift rows; it still cannot distinguish valuation zero from valuation two at an arbitrary square owner.

## 4. Uniform growing odd-prime exponents

There is a uniform version when the odd prime \(r=r(N)\) grows, provided
\[
                     r\log N=o(\sqrt N).
\]
Assume Dedekind GRH both for the pure fields above and for \(\mathbb Q(\zeta_r)\). Then (1) holds in the uniform form
\[
      \log\operatorname{rad}D\ \ge\
       \frac{(\sqrt3/2-o(1))\sqrt N}{r-1}, \tag{5}
\]
and (2) holds with \(d_0=(\sqrt3/2-\varepsilon)\sqrt N/(r-1)\) and the same coordinate lower weight \(\log N\).

For details, in the explicit formula of §2 every \(O_r(1)\) there can be replaced by \(O(r)\) with absolute constants. The gamma factors at fixed \(s=(1+\sqrt3)/2\) are linear in the signature; the log derivative at 2 is \(O(r)\) by grouping Euler terms by the underlying rational prime, with total residue degrees at most \(r\). The bound on \(r_K\) in (2.8) is explicitly linear in \(\log|\Delta_K|\), degree, and a constant. The signature remainder in Lemma 2.2 is \(O(rN\log N)\) (its value at 3 is \(O(r)\) by the displayed elementary functions there). Hence, for a field of degree \(d\) and discriminant \(\Delta\), the same argument gives
\[
 \left|\Psi^{(1)}(N)-\tfrac12 N^2\right|
 \le\frac{N^{3/2}}{\sqrt3}(\log|\Delta|+O(d))
       +O(N\log|\Delta|+dN\log N). \tag{6}
\]
Apply (6) to \(F=\mathbb Q(\zeta_r)\), of degree \(r-1\) and discriminant of absolute value \(r^{r-2}\). For \(p\ne r\), the degree-one primes are precisely the \(r-1\) primes over \(p\equiv1\bmod r\). All terms other than degree-one first powers either lie over \(p=r\) or have underlying rational prime \(p\le\sqrt N\). The latter cost \(O(r N^{3/2}\log N)\): for each such \(p\), the sum of residue degrees over prime ideals is at most \(r-1\), each has at most \(\log N/\log p\) powers and each term's smoothing weight is at most \(N\). The terms over \(p=r\) cost \(O(rN\log N)\) by the same bound. Thus
\[
 (r-1)\sum_{\substack{p\le N\\p\equiv1\bmod r}}(N-p)\log p
       =\tfrac12 N^2+O(rN^{3/2}\log N)
       =(\tfrac12+o(1))N^2.
\]
The ordinary all-prime weighted sum is \((1/2+o(1))N^2\) by PNT; omission of \(p=r\) is negligible. This replaces the fixed-modulus input in (4). Apply (6) to \(K\), compare the same lower bound \((1+o(1))N^2\), and use \(r\log N=o(\sqrt N)\) to obtain \(\log|\Delta_K|\ge(\sqrt3/2-o(1))\sqrt N\) uniformly. Finally, (3)'s \(r\log r=o(\sqrt N)\) shows (5). The finite-field puncturing proof did not require fixed field size. This gives the uniform statement even for a moving class family and growing prime exponent; the hypotheses still do not imply that any complete factorial translate is squarefree.