# Generic normalized integrality of sparse pure Kummer supports

Let \(r\ge2\) be fixed, let \(c\in\mathbb Z\setminus\{0\}\) be fixed, and run \(n\) through integers for which \(T^n+c\) is irreducible over \(\mathbb Q\). Write \(\theta^n=-c\) and
\[
d_m=\prod_{p\mid c}p^{\lfloor m v_p(c)/n\rfloor}\qquad(0\le m<n).
\]
For every algebraic integer of the form
\[
\gamma=\sum_{i=1}^r b_i\theta^{m_i},\qquad b_i\in\mathbb Q,\quad 0\le m_1<\cdots<m_r<n,
\]
one has \(b_i d_{m_i}\in\mathbb Z\) for all \(i\), outside a set of at most \(O_{c,r}(n^{r-1}\log(2n))\) supports. If the first exponent is required to be zero, the corresponding exception bound is \(O_{c,r}(n^{r-2}\log(2n))\) among those supports. The exceptional sets depend only on the exponents, not on the coefficients.

In particular, for squarefree \(c\), \(d_m=1\) for every \(m<n\); hence all rational coefficients of actual integral sparse profiles are integers on a density-one set of supports, without any restriction on the least prime factor of \(n\) or coprimality of \(c,n\). For arbitrary fixed \(c\), this is normalized integrality in the natural monomial basis, not ordinary integral coefficients.

## Proof

Use the exact inverse Vandermonde inequality from [rational coefficients in arbitrary sparse supports](pure-kummer-rational-sparse-support-integrality.md):
\[
v_p(b_i)\ge -\left\lfloor {m_i v_p(c)\over n}+\sum_{j\ne i}v_p(1-\zeta_n^{m_j-m_i})\right\rfloor
\]
for nonzero \(b_i\), where primitive \(\zeta_n\) is considered in a \(p\)-adic closure and \(v_p(p)=1\). A zero coefficient is harmless. If \(p\nmid n\), the sum is zero. At \(p\mid n\) a nonzero summand is possible only when the additive order \(D=n/\gcd(n,m_j-m_i)\) of the difference is a positive power of \(p\) (necessarily \(D\ge2\)); in that case the summand is \(1/\varphi(D)\).

Let \(e=v_p(c)\ge0\) and \(\delta_i=1-\{m_i e/n\}\in(0,1]\). The floor can exceed \(\lfloor m_i e/n\rfloor\) only if for some \(j\ne i\),
\[
v_p(1-\zeta_n^{m_j-m_i})\ge {\delta_i\over r-1}.
\]
Consequently \(D=p^a\mid n\) and \(D\le 2(r-1)/\delta_i\). For a fixed \(m_i\), the number of possible residues \(m_j\pmod n\) with pure \(p\)-power additive order satisfying this bound is
\[
\sum_{p^a\mid n,\ 2\le p^a\le2(r-1)/\delta_i}\varphi(p^a)\le {2(r-1)\over\delta_i}.
\]

If \(p\nmid c\), then \(e=0\), \(\delta_i=1\), and necessarily \(p\le2(r-1)\). Thus only finitely many such primes, depending on \(r\), can contribute. For each there are \(O_r(n)\) ordered pairs of distinct exponents satisfying the condition. If \(p\mid c\), then \(e\ge1\) is fixed, and, writing \(g=\gcd(e,n)\), the fractional parts \(m e/n\) over \(0\le m<n\) run through all \(j/(n/g)\), \(0\le j<n/g\), each exactly \(g\) times. Hence
\[
\sum_{m=0}^{n-1}{1\over 1-\{me/n\}}=n H_{n/g}\ll n\log(2n).
\]
The number of offending ordered pairs, summed over the finite prime divisors of \(c\) and over the additional primes \(\le2(r-1)\), is \(O_{c,r}(n\log(2n))\).

For unrestricted supports, each offending ordered pair can be completed by at most \(n^{r-2}\) choices for the remaining exponents. Deleting these supports gives the first exception bound. For a support with first exponent zero, a bad pair of two nonzero exponents can be completed with at most \(n^{r-3}\) choices when \(r\ge3\). It remains to count bad pairs involving zero itself. If the distinguished exponent \(m_i=0\), then \(\delta_i=1\) and the additive order of the other exponent is at most \(2(r-1)\); there are \(O_r(1)\) such residues. If instead \(m_j=0\), write \(m_i/n=a/D\) in lowest terms, \(0<a<D\), where \(D=p^h\mid n\). For \(e=0\) the same finite-order bound applies. For fixed positive \(e\), the inequality for the floor loss reads
\[
D-(ae\bmod D)\le(r-1){p\over p-1}\le2(r-1),
\]
where the least nonnegative remainder convention also handles integral \(ae/D\). For a given \(D\), there are at most \(2(r-1)\gcd(e,D)\le2(r-1)e\) residues \(a\pmod D\) satisfying this condition. The number of powers \(D=p^h\mid n\) is \(O(\log(2n))\). Summing over the finitely many possible primes yields \(O_{c,r}(\log(2n))\) bad pairs involving zero, each extendable by at most \(n^{r-2}\) choices. This gives the anchored bound, including \(r=2\) where there are no pairs of two nonzero exponents.

Outside the deleted supports all the original floors equal \(\lfloor m_i v_p(c)/n\rfloor\). Applying the inequality at each prime proves \(v_p(b_i d_{m_i})\ge0\), hence \(b_i d_{m_i}\in\mathbb Z\). The same normalization is sufficient for integrality in every support: \((\theta^m/d_m)^n=(-c)^m/d_m^n\in\mathbb Z\), so \(\theta^m/d_m\) is itself integral. Thus on retained supports the normalized monomials give precisely the full integral lattice within their rational span. For squarefree \(c\) each exponent \(m<n\) gives \(d_m=1\).

This is an exact density-one integrality result for all coefficient heights. It does not bound the height or exclude an arbitrary integral divisor among the retained profiles; additional norm estimates are needed to give divisor obstructions. The exceptional supports could contain all relevant actual owner generators.

AI-assisted research note; no independent human or formal verification is claimed.
