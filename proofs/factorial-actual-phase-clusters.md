# Actual Wilson–harmonic phase clusters at rational anchors

*AI-assisted proof note. These statements count screened actual phases, and do not impose a distribution on the unscreened ones.*

This counts occurrences of a rational phase screen on the actual factorial phases, irrespective of ownership. It is distinct from candidate-digit grid counts, and does not assume equidistribution or a Gauss/Jacobi anchor formula.

For odd prime \(p\) and \(0\le s<p\), put
\[
C_{p,s}=-(p-1)!\prod_{i=1}^s(1-p/i)^{-1}\in1+p\mathbb Z_p,\qquad
\Xi_p(s)=p^{-1}\log C_{p,s}\in\mathbb Z_p.
\]
Then \(\Xi_p(s)\equiv H_s-W_p\equiv H_n-W_p\bmod p\) for physical row \(n=p-1-s\). If \(p^{k+1}\mid n!+c\) with \(p\nmid c\), exact reflection gives \(C_{p,s}\equiv(-1)^s c s!\pmod{p^{k+1}}\), and therefore \(\Xi_p(s)\equiv p^{-1}\log[(-1)^s c s!]\pmod{p^k}\); the integer in the logarithm belongs to \(1+p\mathbb Z_p\) at a contact.

Fix reduced \(0\le a/d<1\) and fixed \(k\ge1\). Write \(m=\lfloor ap/d\rfloor\), \(\rho=ap-dm\), and \(x_j=dj-\rho\). For \(H\le j<j+h\le2H\) and \(s=m+j\), take \(p\) sufficiently large that these are physical complements and \(p>k+2\). Since \(1-p/(m+j+l)=(x_{j+l}+(a-d)p)/(x_{j+l}+ap)\), the exact relative phase is
\[
\Xi_p(s+h)-\Xi_p(s)\equiv
T_p(j,h):=\sum_{\nu=1}^k
\frac{(-1)^{\nu+1}(a^\nu-(a-d)^\nu)}{\nu}\,
p^{\nu-1}\sum_{l=1}^h x_{j+l}^{-\nu}
\pmod{p^k}.
\]
This uses the p-adic logarithmic series; all omitted terms have valuation at least \(k\) after division by \(p\) since \(p>k+2\). Write \(k'\) for the largest \(\nu\le k\) with \(a^\nu-(a-d)^\nu\ne0\). Normally \(k'=k\); for midpoint \(a/d=1/2\) with even \(k\), \(k'=k-1\). In particular \(k'\ge1\).

Let \(N,B,D\ge1\), and screen reduced rational representatives \(u/v\) with \(|u|\le N\), \(1\le v\le B\), \(p\nmid v\), and all prime factors of \(v\) at most \(D\). Set \(L=\operatorname{lcm}(1,\ldots,2dH)\) and \(K=\operatorname{lcm}(1,\ldots,k)\). There is a fixed \(C=C(a,d,k)\) such that \(|T_p(j,h)|\le C p^{k'-1}\) (all \(x\ge H\), at most \(H\) terms). Assume
\[
K L^{k'}(2NB+C B^2p^{k'-1})<p^k,\qquad 2dH<p.
\]
For two screened \(s,s+h\), their rational representatives differ by \(T_p(j,h)\) as an exact rational equality: clear \(K L^{k'}v_1v_2\), a p-unit, and bound the resulting integer discrepancy strictly below \(p^k\).

Now take \(h\ge D\) and \(h\ge d_0\), where \(d_0\) is any fixed integer at least \(k\) and every prime divisor of the nonzero \(a^{k'}-(a-d)^{k'}\). The arithmetic progression \(x_{j+1},\ldots,x_{j+h}\) has least term \(\ge dH+1\ge d+h\). By [Sylvester's arithmetic-progression theorem, as stated in Shorey–Tijdeman](https://pub.math.leidenuniv.nl/~tijdemanr/shoretij.pdf#page=1), its product has a prime factor \(\ell>h\). The progression terms are coprime to \(d\) since \(\gcd(\rho,d)=1\) for \(d>1\), with \(d=1\) trivial. Thus \(\ell\nmid d\), and \(\ell\) divides exactly one of the \(h\) terms. Also \(\ell<p\) and \(\ell>k\). The unique \(\nu=k'\) term at this divisor has valuation \(-k'v_\ell(x_{j+l})\); all other terms have larger valuations. Hence \(T_p(j,h)\) has reduced denominator divisible by \(\ell>D\), unlike the difference of screened representatives. Contradiction.

It follows that all screened actual offsets at each prime lie in an interval of length \(<\max(D,d_0)\), so there are at most \(\lceil\max(D,d_0)\rceil\) of them. This is pointwise in the real phases, including any attached common anchor correction independent of \(s\), since it cancels in differences. It imposes no condition on c, and applies to all actual rows, not just contacts. For physical complements, a backward block is identical when \(|x_j|\) stay on one side of zero and their minimum is at least \(d+h\); choosing offsets \(-2H-1\le j\le-H-1\) is sufficient for nonnegative \(\rho\). One may allow denominators only sharing a smooth divisor set: the same bound uses the largest allowed prime factor, not the size of the denominator.

## Logarithmic physical windows

Since \(\log L=(1+o(1))2dH\) by the prime number theorem, for \(H\le \kappa\log p\), \(N\le p^\eta\), \(B\le p^\delta\), the strict inequality above holds whenever
\[
2dk'\kappa+\max(\eta+\delta,\,2\delta+k'-1)<k.
\]
For unrestricted rational anchors at \(k=1\), this allows \(\delta<1/2\), \(\eta+\delta<1\) for sufficiently small positive \(\kappa\); \(D\) can be \(o(\log p)\) while the denominator itself grows as \(p^\delta\). For midpoint at even \(k\) the second term gains one power and permits \(\delta<1\) before the fixed \(\kappa\)-margin. Taking any \(D_X=o(\log X)\) uniformly for \(X\le p\le2X\), the actual screened prime-row incidences in the indicated windows are \(O_{a,d,k}((1+D_X)X/\log X)=o(X)\), by the prime number theorem. As \(p\mapsto n=p-1-s\) is within a fixed linear factor for fixed \(a/d<1\), the same counts bound candidate physical rows on this scale. No assumption on how many actual owners enter the screen, and no exclusion of unscreened phases, are made.

## Checks and prior-work distinction

BigInt direct Wilson-product and logarithm calculations verified all relative identities within sample forward blocks at \((p,a,d,k)=(67,1,2,4),(71,1,3,3),(89,2,5,5),(107,0,1,5)\); this includes the all-even-order midpoint coefficient cancellations. Existing factorial-corrected-residual-offsets.md reconstructs a common corrected label for particular Gauss/Jacobi contact markers, uses rational equality and Erdős reciprocal progression nonintegrality to recover offset under its restrictions. The present argument allows distinct small-smooth-denominator representatives of the actual raw phases even without any contact, all rational anchors, and all fixed p-adic depths. It uses the classical Sylvester progression theorem, not a new large-prime-factor result.


## Arbitrary subexponential denominators, without smoothness

The same exact rational identity forces \(\ell^{k'}\mid \operatorname{lcm}(v_1,v_2)\) for the isolated Sylvester prime \(\ell>h\); in fact its exponent is \(k'v_\ell(x_{j+l})\). Therefore at least one \(v_i\ge \ell^{k'}>h^{k'}\). Without any smoothness restriction, the screened offsets at a prime still have diameter \(<\max(d_0,B^{1/k'})\). For a width \(H\asymp\log p\), this gives density zero if \(B=o((\log p)^{k'})\).

In fact density zero extends to **all denominators up to \(B=\exp(o(H))\)**, still with the same height inequality. For every fixed \(\epsilon>0\), a gap \(h\ge\epsilon H\) includes an interval of progression terms \(x_j\) of length \(dh\) lying at scale \(H\) in the reduced residue class \(-\rho\bmod d\). The prime number theorem in this fixed progression gives
\[
\sum_{\substack{x_{j+l}\ \mathrm{prime}\\1\le l\le h}}\log x_{j+l}
=\left(\frac d{\varphi(d)}+o_{d,\epsilon}(1)\right)h
\]
uniformly in such gaps. All these primes exceed \(h\) (since \(x_{j+l}>H\)), are distinct, and avoid the fixed coefficients for large \(H\). Each occurs to order \(k'\) in the reduced denominator of the exact phase difference by the same unique-term valuation. Their product to order \(k'\) must divide \(\operatorname{lcm}(v_1,v_2)\le B^2\). Consequently
\[
2\log B\ \ge\ \left(\frac{d k'}{\varphi(d)}+o_{d,k,\epsilon}(1)\right)h.
\]
If \(\log B=o(H)\), this rules out every diameter \(\ge\epsilon H\) for large \(p\), giving \(o(H)\) actual screened phases per prime. In particular when \(H\asymp\kappa\log p\) within the strict height margin, it covers \(B=\exp((\log p)^\gamma)\) for every fixed \(\gamma<1\), with arbitrary primes in the denominators. A fixed-progression PNT error of the form \(O_d(H e^{-c_d\sqrt{\log H}})\) also yields diameter \(O_{a,d,k}(\log B+H e^{-c_d\sqrt{\log H}}+1)\) by splitting smaller gaps and using the same mass of prime terms for larger gaps.
