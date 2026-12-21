# Nonsquare discriminants of shifted falling-factorial polynomials

AI-assisted proof note, 21 December 2026.

Fix an integer \(c\ne0\), and put
\[
f_{n,c}(T)=\prod_{i=1}^n(T-i)+(-1)^n c,\qquad
D_{n,c}=\operatorname{disc}(f_{n,c}).
\]
Then \(D_{n,c}\) is nonsquare for every sufficiently large even \(n\), and
\[
\#\{n\le X:n\text{ odd},\ D_{n,c}\text{ square}\}
 \ll_c X/\sqrt{\log X}.
\]
Here zero counts as a square for the upper bound, which does not assume irreducibility. For the large rows in question the polynomial is irreducible and separable by the usual small-value criterion or the elementary root argument, so this is a statement that the Galois group contains an odd permutation on density-one rows. It does not establish the full symmetric group in density one or say anything about generic square divisors of \(n!+c\).

## 1. Odd indices: local discriminant character

Let \(n\) be odd and let \(\ell\) be an odd prime not dividing \(c\), with \(n=\ell k\) and \(\ell\nmid k\). Each label residue modulo \(\ell\) occurs exactly \(k\) times, so
\[
 f_{n,c}(T)\equiv (T^\ell-T)^k-c,\quad
 f'_{n,c}(T)\equiv -k(T^\ell-T)^{k-1}\pmod\ell.
\]
The reduction is separable because \(k,c\) are units. Since \(k\) is odd, \(k-1\) is even. In the product of derivatives over the \(n\) roots \(\beta\) of the reduction, the factors \((\beta^\ell-\beta)^{k-1}\) have square product in \(\mathbb F_\ell^\times\): the product of the \(\beta^\ell-\beta\) is Galois-invariant and nonzero. The discriminant therefore has squareclass
\[
 (-1)^{n(n-1)/2}(-k)^n =
 \begin{cases}
 -k & (n\equiv1\bmod4),\\
 k &(n\equiv3\bmod4)
 \end{cases}
 \quad\text{in }\mathbb F_\ell^\times/\mathbb F_\ell^{\times2}.
\]
Thus in each fixed odd class modulo 4 a square integer discriminant must avoid a set \(\Omega_\ell\) of exactly \((\ell-1)/2\) residue classes modulo \(\ell^2\): these are \(n\equiv\ell k\bmod\ell^2\) with the indicated squareclass nonsquare. This considers only \(v_\ell(n)=1\); other classes impose no constraint in this sieve. Omit the finitely many primes dividing \(2c\).

## 2. Elementary Selberg upper-bound diagonalization

Write \(\nu_\ell=|\Omega_\ell|/\ell^2=(\ell-1)/(2\ell^2)\) and \(g_\ell=\nu_\ell/(1-\nu_\ell)\); extend these multiplicatively to squarefree products of the allowed primes. For such \(d\), the simultaneous forbidden condition at all \(\ell\mid d\) occupies \(\prod_{\ell\mid d}|\Omega_\ell|\le d\) classes modulo \(d^2\). In a fixed odd class \(b\bmod4\), CRT gives its count as \(X\nu(d)/4+O(d)\).

Let \(D=\lfloor X^{1/10}\rfloor\), and use real sieve weights \(\lambda_d\) supported on squarefree allowed \(d\le D\), with \(\lambda_1=1\). The square of the sum of \(\lambda_d\) over simultaneous forbidden conditions majorizes the survivor indicator. Its main term is \(X/4\) times
\[
Q=\sum_{d,e}\lambda_d\lambda_e\nu([d,e]).
\]
Put \(y_r=\sum_{r\mid d}\lambda_d\nu(d)\). The identity
\(\nu([d,e])=\nu(d)\nu(e)\sum_{r\mid d,e}1/g(r)\)
gives \(Q=\sum_r y_r^2/g(r)\), with \(g(1)=1\). Möbius inversion gives \(\lambda_1=\sum_r\mu(r)y_r\). Define \(G(D)=\sum_{r\le D}g(r)\), over squarefree allowed \(r\), and take \(y_r=\mu(r)g(r)/G(D)\). Then \(\lambda_1=1\), \(Q=1/G(D)\), and inversion explicitly yields
\[
|\lambda_d|
= \frac{g(d)}{\nu(d)}\,\frac{\sum_{s\le D/d,\ (s,d)=1}g(s)}{G(D)}
\le \prod_{\ell\mid d}(1-\nu_\ell)^{-1}\ll_c\sqrt{\log(2D)} .
\]
Here the sum in the numerator is on the same squarefree support, and the last bound follows from Mertens. The accumulated endpoint error is \(O_c(D^4\log(2D))\), using \([d,e]\le D^2\) and at most \(D^2\) pairs.

Finally \(G(D)\gg_c\sqrt{\log D}\). To see this directly, expand \(\prod_{\ell\le D^{1/2}}(1+g_\ell)\) over the allowed primes, which is \(\asymp_c\sqrt{\log D}\) by Mertens. Under the normalized weights, prime inclusion is independent with probability \(g_\ell/(1+g_\ell)=\nu_\ell\). The expected \(\log d\) is \(\sum_{\ell\le D^{1/2}}\nu_\ell\log\ell=(1/4+o(1))\log D\), so Markov's inequality leaves a fixed positive mass at \(d\le D\). This gives the lower bound and hence \(O_c(X/\sqrt{\log X})\) survivors after summing the two odd parity classes.

## 3. Even indices: reflection

For \(n=2d\), center at \(s=(n+1)/2\). Then
\[
f_{n,c}(s+Y)=Q(Y^2),\quad
Q(Z)=\prod_{j=1}^{d}(Z-(j-\tfrac12)^2)+c .
\]
Write \(\beta_1,\ldots,\beta_d\) for the roots of \(Q\). Computing the products of root differences among \(\pm\sqrt{\beta_j}\) gives
\[
\operatorname{disc}(Q(Y^2))
 =4^d\left(\prod_j\beta_j\right)\operatorname{disc}(Q)^2 .
\]
For sufficiently large \(n\) the roots are simple: brackets of radius \(1/4\) around each of the integer labels have endpoint \(|P_n|\gg (3/4)^{n-1}\lfloor(n-1)/2\rfloor!^2\), dominating fixed \(|c|\), so the shifted polynomial has one simple real root in each bracket. Taking \(a=(2d-1)!!\), the first factor outside the discriminant square is
\[
4^d\prod_j\beta_j=4^d(-1)^d Q(0)=a^2+(-1)^d4^d c .
\]
The perturbation is nonzero and has absolute value less than \(2a-1\) for all large \(d\). Thus this positive integer is strictly between the adjacent squares on the corresponding side of \(a^2\), so is nonsquare, including as a rational number. The argument is uniform for \(0<|c|\le(n!)^{1/2-\epsilon}\), each fixed \(\epsilon>0\), since \(\log a=\frac12n\log n+O(n)\).

## 4. Optional varying-shift sieve statement

The odd-index estimate is uniform for any set of individually fixed test shifts \(c\) with \(|c|\le X^B\), \(B\) fixed, up to a factor which is at most a power of \(\log\log X\). Indeed the only discarded local tests are at \(\ell\mid 2c\), and the lower bound on the Euler product in §2 loses at most
\(\prod_{\ell\mid2c}(1+g_\ell)\ll_B\sqrt{\log\log(X+3)}\):
split at \(\ell\le\log X\) (Mertens) and larger primes (there are \(O_B(\log X/\log\log X)\), each contributing \(O(1/\log X)\) to the log product). The rest of the proof is uniform, giving
\(O_B(X\sqrt{\log\log(X+3)}/\sqrt{\log X})\)
for each such scalar \(c\). It is not uniform for an adversarial choice \(c=c(n)\) varying row by row, since the excluded test primes would then depend on the row.
