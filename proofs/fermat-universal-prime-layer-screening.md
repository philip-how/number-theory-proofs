# Universal primitive-prime gaps at many prime layer indices

*AI-assisted partial result for Erdős #1102, December 2026. The theorem excludes genuine factors below a stronger initial envelope, including actual Wieferich square owners there. It does not exclude larger isolated repeated factors.*

Write \(\log_i\) for the \(i\)-fold iterated logarithm. Fix a positive integer \(R\), and fix \(0\le\delta<5/37\) and \(\varepsilon>0\). There is \(c>0\) such that for every sufficiently large \(J\), putting
\[
 T=\left\lfloor c\log J\frac{\log_2 J}{\log_3 J}\right\rfloor,
\]
at least \(\gg_{R,\delta,\varepsilon}J^{1-\delta-\varepsilon}/\log J\) prime integers \(j\in[J,J+J^{1-\delta}]\) with \(j\equiv1\pmod R\) have the following universal property:
\[
 a\ge2,\quad k\ge1,\quad 1+ka\le T
 \quad\Longrightarrow\quad 1+ka^j\text{ is composite.}
\]
No upper bound on a menu size is needed; the same index works for all the bases and coefficients in the displayed implication.

In particular, for every odd prime \(r\) and every \(s\ge0\), a genuine primitive prime divisor \(p\) of \(\Phi_{2^{s+1}r^j}(2)\) must satisfy
\[
 p-1>(T-1)r^{j-1}.
\]
The same lower envelope holds for primitive factors of \(\Phi_{r^j}(2)\), and indeed for any prime \(p\) with \(r^j\mid p-1\). The statement is pointwise at the chosen layer, uniform in \(r,s\), including growing choices. For fixed \(r,s\), the excluded coefficient range in \(p=1+2^{s+1}kr^j\) is consequently of order \(\log J\log_2 J/\log_3 J\). This improves the previous fixed-ray logarithmic integer-index and square-root-logarithmic prime-index cutoffs in the unrestricted exponent class (or the fixed class 1); the [earlier theorem](fermat-fixed-prime-power-ray-screening.md) permits arbitrary fixed reduced prime-index classes.

## 1. The shifted-prime least common multiple

Let
\[
 L(T)=\operatorname{lcm}_{q\le T, q\text{ prime}}(q-1).
\]
Then
\[
 \log L(T)\ll T\frac{\log\log T}{\log T} . \tag{1}
\]
This uses an ordinary two-dimensional upper-bound sieve; no unproved shifted-prime asymptotic is required.

The contribution of all prime-power levels \(t^b\le T\), \(b\ge2\), to the logarithm is \(O(\sqrt T)\), by the elementary Chebyshev estimate summed over \(b\). Put \(Y=T/\log T\). Prime factors \(t\le Y\) contribute \(O(T/\log T)\) at their first levels. Each remaining prime factor \(t>Y\) divides \(q-1\) for a prime \(q\le T\); write \(q=at+1\) with \(1\le a\le\log T\). Necessarily \(a\) is even for these large primes.

For each even \(a\), with \(U=T/a\), the Selberg upper-bound sieve for the forms \(t,at+1\) gives, uniformly in this range,
\[
 \#\{Y<t\le U:t,at+1\text{ prime}\}
 \ll \frac{U}{(\log U)^2}S(a)+O(U^{1/2}),\qquad
 S(a)=\prod_{\ell\mid a,\ \ell>2,\ \ell\text{ prime}}
                       \frac{\ell-1}{\ell-2}.
\]
For clarity, use Selberg weights with support \(d\le U^{1/12}\), with sieving primes at most \(U^{\theta/12}\) for a small fixed \(\theta>0\). True candidates exceed that sieve cutoff. There is one forbidden class at primes dividing \(a\) and two otherwise. The elementary intersection-count error, with weights bounded in absolute value by \(d\), totals at most \(O(U^{1/2})\). The Euler mass for the sieve denominator is \(\gg(\log U)^2/S(a)\): the probability distribution on squarefree divisors of the sieving product with independent inclusion probability \(\nu(\ell)/\ell\) has expected log divisor \(O(\theta\log U)\), where \(\nu(\ell)\) is the number of forbidden classes. Markov therefore retains at least half the Euler mass at divisors within the weight support when \(\theta\) is sufficiently small; Mertens gives the asserted size of the mass.

The singular product has bounded reciprocal-weighted mean on the logarithmic scale:
\[
 \sum_{a\le A}\frac{S(a)}a
 \ll\log(2A).
\]
Expand the product over squarefree odd divisors \(d\mid a\); the coefficients are \(\prod_{\ell\mid d}(\ell-2)^{-1}\), whose sum weighted by \(1/d\) converges, since \(\prod_{\ell>2}(1+1/(\ell(\ell-2)))<\infty\). Sum the sieve estimate over \(a\le\log T\) and weight each counted \(t\) by at most \(\log T\). As \(\log U\asymp\log T\), the result is
\[
 \ll\frac{T}{\log T}\log\log T
       +O(\sqrt T(\log T)^{3/2}).
\]
Together with the low prime and higher power levels this proves (1).

## 2. Universal screening

Every integer \(j>1\) satisfying \(j\equiv1\pmod{L(T)}\) has the asserted property. Indeed choose any prime \(q\mid1+ka\) for \(1+ka\le T\). Then \(q\nmid a\), \(q-1\mid L(T)\), and
\[
 1+ka^j\equiv1+ka\equiv0\pmod q.
\]
The chosen prime is strictly smaller than \(1+ka^j\). Taking \(a=r\) proves the primitive-prime envelope since \(r^j\mid p-1\) and the quotient coefficient is a positive integer. If the rank is \(2^{s+1}r^j\), its quotient coefficient is also divisible by \(2^{s+1}\), giving the more specific fixed-ray cutoff.

This gives \(\gg J^{1-\delta-\varepsilon}\) integer indices in the same short intervals directly from a progression of modulus \(\le J^\varepsilon\), when the constant in \(T\) is small enough. Finding many **prime** indices requires the following unconditional input.

## 3. Prime indices in every short interval

Use [Thorner and Zaman, arXiv:2108.10878v2, Theorem 1.1 and (1.7), (1.8)](https://arxiv.org/pdf/2108.10878). Their theorem gives a uniform prime count with an explicit exceptional-zero main term; it does not require GRH.

By (1), we can choose \(c=c(R,\delta,\varepsilon)\) so small that \(D=\operatorname{lcm}(R,L(T))\le J^\eta\), where \(\eta>0\) can be any prescribed sufficiently small constant. Put \(h=J^{1-\delta}\), \(x=J+h\). In the theorem use class \(1\) modulo \(D\). Its worst exponent threshold is \(\theta=32/37\). The effective lower bound for the exceptional-zero factor gives \(\lambda\gg D^{-1/2}\) even if the exceptional real zero exists; without one \(\lambda=1\). Consequently its expected log-weighted count is
\[
 \frac{\lambda h}{\varphi(D)}\gg h D^{-3/2}
       \ge J^{1-\delta-3\eta/2}.
\]
Since \(\delta<5/37\), choosing \(\eta\) small enough makes the exponent strictly larger than \(32/37+\epsilon_0\) for some fixed \(\epsilon_0>0\), the condition of Theorem 1.1.

In its relative error bound the denominator in the exponential is \(\log D+o(\log J)\) for each fixed \(\delta\), hence at most \(2\eta\log J\) eventually. First fix a positive admissible \(\epsilon_0\) depending only on \(\delta\), then take \(\eta\) small enough that the theorem's implied constant times \(\exp(-c_{\epsilon_0}/(2\eta))\) is below one half. This proves a lower bound of constant times the displayed expected count. Dividing by \(\log(2J)\), and taking \(3\eta/2<\varepsilon\), proves the required number of prime indices in the interval.

The key improvement is both the reduced logarithmic cost (1) and the positive anchor at index 1, which allows the progression to remain reduced for prime **layer** indices even with the full common modulus.

## 4. Exact scope for square divisors

The normalized top-layer quotient
\[
 \frac{2^{2^s r^j}+1}{2^{2^s r^{j-1}}+1}
       =\Phi_{2^{s+1}r^j}(2)
\]
has no square-prime factor at or below the stated lower envelope. A nonprimitive prime factor of this cyclotomic quotient can only be \(r\), whose contribution is exactly one by LTE if it occurred in the preceding layer; it is harmless at square depth in the quotient. All other primes have the new exact primitive rank and obey the proven envelope. The identical reasoning applies to the minus quotient \((2^{r^j}-1)/(2^{r^{j-1}}-1)\).

As a finite arithmetic check, for T=150 the exact least common multiple is 19711697888282400; all 619 choices of integers a≥2,k≥1 with 1+ka≤150 satisfy the asserted modular divisibility at j=L(T)+1 (direct repeated squaring), including a=2 and composite bases. This is a sanity check of the elementary identity, not evidence for a full squarefree theorem.

Neither statement excludes larger square factors, or inherited repeated primes from lower layers of the whole plus or minus value. The direct fixed-shift squarefree-infinitude question is therefore still open.