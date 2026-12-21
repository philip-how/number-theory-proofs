# Unconditional quadratic-class sieve for actual rational factorial-packet owners

*AI-assisted proof note. The results below concern genuine isolated prime-square owners near specified high-height rational centers. They do not eliminate unrestricted intermediate square owners.*

Let \(c\ne0\) be fixed. Let \(t\ge e\ge2\) be even, \(t<n/2\), \(W\) a positive integer, and write \(n!/W^t=U/D\) in lowest terms. For coprime positive integers \(u,v\) and a prime \(p>n\), put \(a=vp-uW\). If \(p^e\mid n!+c\), the [rational packet remainder](factorial-product-packet-owner-windows.md#high-height-reduced-rational-centers-and-compulsory-quotient-factors) gives an integer
\[
 k={cDu^t+U\sum_{i<e}\binom ti(vp)^i(-a)^{t-i}\over p^e}.
\]
Assume first that \(W\) is a product of factorials with all components of index at most \(n/2\), or that \(W^t\mid n!\). Then \(v_q(U)=1,\ q\nmid DW\) for every prime \(n/2<q\le n\). In particular \(k\ne0\). The arguments below do not need a small offset hypothesis to classify the possible quotient squareclasses. The size bound in the linked remainder theorem can be used separately to bound \(|k|\) in a proposed window.

Write \(d=\operatorname{sf}_{\pm}(kcD)\), the signed squarefree representative of the nonzero integer \(kcD\).

## 1. A large-prime numerator restriction with no GRH

Fix \(0<\alpha<1/4\), and set \(Y=\exp(\alpha(\log n)^2/\log\log n)\). There is a set of only \(n^{4\alpha+o(1)}\) exceptional primes in \((n/2,n]\), independent of the packet, \(u,v,t,e\), such that the following holds: **if \(u\) is divisible by any nonexceptional prime in that interval, an actual owner must have \(|d|>Y\)**. This bounds the squareclass alone, without a bound on the potentially much larger square part of \(k\) or on \(u,v\). In particular it excludes windows having \(|k|\operatorname{sf}(D)\ll Y\) and a numerator divisible by one of these primes.

For fixed \(A>0\), at the smaller cutoff \(|d|\le n^A\) the exceptional set is only polylogarithmic in \(n\). Thus one may take \(|k|\le n^{A_1}\) and \(\operatorname{sf}(D)\le n^{A_2}\) for arbitrary fixed exponents, with no restriction \(A_1+A_2<2\).

### Local signs at a genuine owner

Put \(R_e=\sum_{i<e}\binom ti(vp)^i(-a)^{t-i}\). For \(q\in(n/2,n]\), prime to fixed \(c\) for large \(n\), the linked valuation calculation gives \(v_q(k)=1\) if \(q\mid u\), and \(v_q(k)=0\) otherwise. When \(q\nmid u\), reduction of \(kp^e=cDu^t+UR_e\) modulo \(q\), with even \(t,e\), gives
\[
                             (d/q)=1.
\]
When \(q\mid u\) the character is zero, and \(q\mid d\). Thus every prime in the high factorial interval has character \(+1\) or \(0\), with the zeros precisely the large primes dividing the numerator. If \(|d|\le Y\), there are at most \(\log Y/\log(n/2)\) zeros.

### A product-prime amplification

Here we give the large-sieve count explicitly. Let \(\mathcal Q\) be the primes \(n/2<q\le n\), \(P=|\mathcal Q|\), and take
\[
 r=\max(1,\lceil2\log(4Y)/\log n\rceil),\qquad N=n^r,\quad S=\binom P r.
\]
Use the sequence with coefficient 1 at every product of \(r\) distinct primes of \(\mathcal Q\), zero elsewhere. Its size is \(S\) and all products are distinct by unique factorization. For each signed squarefree \(d\ne1\), the primitive quadratic character associated with its fundamental discriminant has conductor at most \(4|d|\); these characters are distinct. For a class with all signs \(+1\) or \(0\) on \(\mathcal Q\), and \(|d|\le Y\), its sum over the product sequence is \(\binom{P-z}r=(1-o(1))S\), where \(z\le\log Y/\log(n/2)\). The error is uniform since \(rz/P=o(1)\).

The ordinary primitive-character large sieve, in the form
\[
 \sum_{\ell\le Q}\ \sum_{\chi\bmod\ell}^{*}
 \left|\sum_{m\le N}a_m\chi(m)\right|^2
                  \ll (Q^2+N)\sum_m|a_m|^2,
\]
has no growing \(\varepsilon\)-loss. See equation (3) on the first page of [Heath-Brown, Acta Arithmetica 72 (1995), 235–275](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/72/3/108575/a-mean-value-estimate-for-real-character-sums). Since \(N\ge(4Y)^2\), the number of possible classes is \(O(N/S+1)\), including the principal class separately. By PNT and the binomial estimate,
\[
 \log(N/S)\le r(\log\log n+\log r+O(1))
                 =(4\alpha+o(1))\log n .
\]
For \(Y=n^A\) the length exponent \(r\) is bounded, so \(N/S\ll_A(\log n)^r\). Each nonprincipal class contains at most \(\log Y/\log(n/2)\) high prime divisors, and the principal one contains none. Define the exceptional primes to be the union of these high prime divisors over the counted classes. This proves the assertions.

Even the endpoint \(\alpha=1/4\) gives a density-zero exceptional set: writing \(L=\log n,\ l=\log\log n,\ l_2=\log\log\log n\), one has \(r=(1/2+o(1))L/l\), and Stirling gives the more precise bound \(\log(N/S)\le L-(1/2+o(1))L l_2/l+O(L/l)\). This dominates the polylogarithmic cost of forming the union.

A second consequence of the fixed polynomial-height count is an unconditional quotient-count alternative. For fixed \(c,D\), each possible signed class \(d\) determines the signed squarefree class of \(k\), so there are \(O(\sqrt{K}+1)\) possible nonzero \(k\) of magnitude \(\le K\) per class. When \(K\operatorname{sf}(D)\) is bounded by a fixed power of \(n\), this gives \(O_A((\log n)^{O_A(1)}(\sqrt K+1))\) possible quotients. For fixed \(W,U,D,u,v,t,e\), the equation \(R=kp^e\) is a polynomial in \(p\) of degree at most \(t\) and is nonzero at \(p=0\), where \(R=Du^t(n!+c)\ne0\). Thus the number of offsets with such a quotient is at most \(t\) times the quotient bound. This is a local count without GRH.

## 2. Larger cutoff for all exact packings

Now assume \(W^t\mid n!\), so \(D=1\). Let \(t,e\) be even as above and, for any fixed \(0<\theta_0<1\), assume \(t\le n^{\theta_0}\). We can improve the threshold to **any fixed \(\alpha<1/2\)**. More precisely, there is a density-one set of primes \(q_0\in(n/2,n]\), independent of every exact packing and its rational multipliers, such that \(q_0\mid u\) at an actual owner forces
\[
    |\operatorname{sf}_{\pm}(kc)|>
                     \exp\!\left(\alpha\,\frac{(\log n)^2}{\log\log n}\right).
\tag{1}
\]
This is still a signed squareclass bound, not a quotient-height bound.

There is an additional useful local sign identity. Let \(q>t\) be a prime of **odd positive valuation** \(s\) in \(U\), with \(q\nmid cD\) as before. If \(q\nmid u\), the constant term is a unit and yields \((d/q)=+1\). If \(q\mid u\), the truncated sum \(R_e\) is a unit modulo \(q\), since \(a\equiv vp\bmod q\), regardless of whether \(q\mid W\). The two terms in the remainder have valuations \(s\) and \(t v_q(u)\), which are unequal since one is odd and the other even. When \(s\) is smaller, \(v_q(k)=s\) is odd, so \(q\mid d\). Otherwise \(v_q(k)=t v_q(u)\) is even; divide the remainder equality by this power of \(q\) and reduce modulo \(q\). The surviving constant is \(cD(u/q^{v_q(u)})^t\), giving a quadratic-residue unit after multiplying by \(cD\) and dividing by \(p^e\). Removing the other square factors does not change the character, so again \((d/q)=+1\). In conclusion at every such prime the character is \(+1\) or \(0\), with zeros exactly at prime divisors of \(d\). This is why an upper bound on the square part of \(k\) is unnecessary.

### A reciprocal-weighted amplification

Choose a fixed
\(\max(1/2,2\alpha,\theta_0)<\theta<1\) and a small fixed \(\delta>0\) with \(\theta<1-\delta\). Let \(\mathcal P\) consist of primes
\[
 n^\theta\le q\le n^{1-\delta},
                         \qquad\lfloor n/q\rfloor\ {\rm odd}.
\]
The set is independent of the packing. The pointwise high-prime-band equidistribution of factorial valuations from the [valuation-mass theorem](factorial-valuation-mass-pell-primitivity.md), with one active floor and modulus 2, implies that
\[
                       S_n=\sum_{q\in\mathcal P}1/q\asymp_{\theta,\delta}1.
\]
Indeed the \((\log q)/q\) mass in the odd class is a positive fixed fraction of \(\log n\) in this band, and \(\log q\asymp\log n\). All these primes exceed \(\sqrt n\) and \(t\), so \(v_q(n!)=\lfloor n/q\rfloor\) is odd. Because \(t\) is even and \(U=n!/W^t\) is integral, \(v_q(U)\) is odd and positive. The preceding local sign identity therefore applies at every prime of \(\mathcal P\), uniformly over the packing.

Set \(Y=\exp(\alpha(\log n)^2/\log\log n)\), and
\[
                  r=\left\lceil\frac{2\log(4Y)}{\theta\log n}\right\rceil.
\]
Consider products \(Q_*=q_1\cdots q_r\) of distinct primes in \(\mathcal P\). Each is at least \((4Y)^2\) and at most \(n^r\). Their total reciprocal mass is at least
\[
                   (1-o(1))S_n^r/r!,
\]
since ordered tuples with a repeated prime have weight at most
\(\binom r2 n^{-\theta}S_n^{r-1}\), negligible compared to \(S_n^r\). Split the products into dyadic bins; there are \(J=O(r\log n)\) such bins. Choose one \([Z,2Z)\) with reciprocal mass \(\mathcal B\ge(1-o(1))S_n^r/(Jr!)\). It contains \(T\ge Z\mathcal B\) distinct products and \(2Z\ge(4Y)^2\).

For any candidate class \(|d|\le Y\) with the local sign conditions, the omitted primes (those dividing \(d\)) have reciprocal mass
\[
 O\big(n^{-\theta}\log Y/(\theta\log n)\big).
\]
The reciprocal mass of all products containing at least one omitted prime is at most this quantity times \(S_n^{r-1}/(r-1)!\). Relative to the mass in the chosen bin the ratio is \(O(Jr\log Y/(n^\theta S_n\log n))=o(1)\). Multiplying by \(2Z\) shows that at most \(o(T)\) products in the bin contain an omitted prime. Thus the character sum of every such \(d\) over the bin is at least \((1-o(1))T\). Apply the ordinary primitive large sieve to the indicator of these products, at length at most \(2Z\) and conductor bound \(4Y\); the number of possible classes is
\[
 \ll Z/T+1\ll 1/\mathcal B+1
       \ll Jr!/S_n^r+1
       = n^{2\alpha/\theta+o(1)} .
\]
In the last bound, \(\log(r!)=r\log r+O(r)\) and \(r=(2\alpha/\theta+o(1))\log n/\log\log n\). Since \(2\alpha/\theta<1\), the union of the primes in \((n/2,n]\) dividing any such \(d\) has size \(o(n/\log n)\). It depends only on \(n,\alpha,\theta,\delta\), not on the packet or multipliers. A numerator divisible by any other high prime forces that prime into \(d\) by (5) of the rational window theorem, contradiction. This proves (1).

### Width consequence for actual prime-square candidates

For illustration take exact-packing centers with even \(t\), \(e=2\), and choose \(u=q_0,\ v=q_0+1\) with \(q_0\in(n/2,n]\) outside the exceptional set of (1). Set
\[
 A_0=\left(\frac{W\exp(\alpha(\log n)^2/\log\log n)}
                       {C_c U t\,u}\right)^{1/(t-1)}
\]
for a sufficiently large fixed \(C_c\), in the regime \(1\le A_0=o(uW)\) and \(u/W\to0\). Within \(|vp-uW|\le A_0\), the explicit remainder-size bound gives
\[
 |k|\le \frac{2Ut\max(1,|a|)^{t-1}v^2}{uW}
                  + (4/3)^2|c|u^{t-2}v^2/W^2 .
\]
In using a growing \(t\), the second term must also be \(o(\exp(\alpha(\log n)^2/\log\log n))\); this holds in the following populated packet regime because \(\log W\gg n\log\log n\) and \(t\log u=O((\log n)^2/\log\log n)\). With \(C_c\) large enough, \(|kc|\le Y\), hence (1) rules out every actual square-owner candidate throughout the rational window.

For example the [growing exact-packing packet construction](factorial-product-packet-owner-windows.md#explicit-populated-band-with-a-growing-repetition-parameter) uses even \(t\asymp\log n/\log\log n\), \(m=\lceil n/(\log n)^B\rceil\), \(W=(m!)^{\lfloor n/(tm)\rfloor}\) with suitable constants. There \(\log(W/U)\gg n\log n/t\) and \(\log W\asymp n\log\log n\); the radius \(A_0\) is well within the relative bound, and this is not merely the very top square-root range. Compared with the strict quotient-size criterion with \(G=O_c(q_0)\), the new radius is larger by a factor of order \((Y/n)^{1/(t-1)}\). For fixed \(t=e=2\) and \(W=\lfloor n/2\rfloor!\) this factor is superpolynomial in \(n\); at the growing packet values just described it is a positive power of \(n\).

The gain is an unconditional restriction on high-height rational centers with appropriate numerator factors. A generic prime owner need not be in one of the enlarged windows. In particular imposing such a numerator factor in a Dirichlet approximation introduces a lattice-spacing cost; the squareclass bound does not currently turn that approximation into full coverage of intermediate prime heights.
