# Two-adic factorial units along primes and progressions

Let \(E(n)=v_2(n!)\bmod2\) and \(U(n)=n!/2^{v_2(n!)}\bmod8\). These are the two coordinates for the [factorial cofactor gates](factorial-two-adic-cofactor-gates.md). The norm-denominator hypothesis remains a separate condition on the cofactor.

1. For every interval \(I\) of \(H\) consecutive nonnegative integers, modulus \(Q\ge1\), and residue \(r\bmod Q\),
\[
\#\{n\in I:n\equiv r\bmod Q,\ E(n)=a,\ U(n)=u\}
=\frac14\#\{n\in I:n\equiv r\bmod Q,\ E(n)=a\}+O(\sqrt H)
\tag{1}
\]
for \(a\bmod2\) and \(u\in\{1,3,5,7\}\). The error is uniform even in \(Q,r\). This distributes the unit conditional on the valuation parity; it does not assert a square-root bound for the valuation parity itself in every progression.

2. There is an absolute \(\eta>0\) such that for each residue class modulo any \(Q\),
\[
\#\{p\le X:p\equiv r\bmod Q,\ E(p)=a,\ U(p)=u\}
=\tfrac18\,\#\{p\le X:p\equiv r\bmod Q\}+O(X^{1-\eta}),
\tag{2}
\]
with a uniform absolute constant. In particular the eight classes have equal relative density among prime indices in each fixed reduced progression. Along these primes the integral-norm floor from the cofactor note thus has its improved parity regime on \(5/8\) of the indices, without imposing the independent cofactor divisor-gap hypothesis.

## Binary transfer matrices

Write \(b_j\) for the binary digits of \(n\), padded with zeros. The [binary formulas](factorial-two-adic-cofactor-gates.md#frequency-of-the-regimes-a-sharp-square-root-discrepancy) give the exponents
\[
E=\sum_{j\ge1}b_j,\qquad
Q_1=\sum_{j\ge0}(b_{j+2}+b_jb_{j+1}),\qquad
Q_2=\sum_{j\ge0}(b_jb_{j+2}+b_{j+1}b_{j+2}).
\]
For \(\lambda,\mu,\nu\in\{0,1\}\) set \(f(n)=(-1)^{\lambda E+\mu Q_1+\nu Q_2}\). If \(\nu=1\), the quadratic exponent has a coefficient 1 at every distance-two pair, arbitrary coefficients at distance one, and no longer interactions. On a free digit block, keep the two previous bits \(a,b\) in the state and introduce a new bit \(c\). The transition to \((b,c)\) has weight
\[
(-1)^{c(a+\epsilon_j b)}w_j^c,
\]
where \(\epsilon_j\in\{0,1\}\) and \(|w_j|=1\) may depend on position. For fixed \(b\) the two-by-two matrix from bits \(a\) to bits \(c\) is a Hadamard matrix with a row multiplied by a unit phase. The full matrix, regrouping states by \(b\), is therefore \(\sqrt2\) times a unitary matrix. If \(\nu=0,\mu=1\), the same argument uses a single previous bit and distance one. Fixed outside bits introduce at most boundary phases of modulus one, including those on the final states.

Consequently the sum of \(f\) on any aligned dyadic block of length \(2^L\), even with an additive twist \(e(tn)=\exp(2\pi i t n)\), is \(O(2^{L/2})\), uniformly in real \(t\). An additive twist just changes the individual \(w_j\). The conclusion also holds for free bits in positions \(\kappa,\ldots,\kappa+L-1\), with the remaining bits fixed and twists in the free block value. Dyadic decomposition extends the former bound to \(O(\sqrt H)\) in every interval of length \(H\). Expand the congruence by additive character orthogonality, and expand the condition on \(E,U\) by the three sign characters. In the difference in (1) every remaining term has \((\mu,\nu)\ne(0,0)\), so all are covered by the square-root bound.

## Prime indices

Apply [Mauduit–Rivat, Definitions 1–2 and Theorem 1](https://ems.press/content/serial-article-files/32075?nt=1) to each of the seven nontrivial signs. Here are the two required uniform estimates.

* **Carries.** In the notation of their Definition 1 with base 2, consider adding \(k_2<2^\kappa\) to \(n=l2^\kappa+k_1\) with \(k_1<2^\kappa\), and truncating to \(\kappa+\rho\) bits. For \(\rho\ge2\), if the block \(l\) is not \(-1\bmod 2^{\rho-2}\), any carry stops strictly below the top two retained bits (when \(\rho=2\) one may simply classify every block as potentially exceptional). Thus those two bits and all higher bits agree before and after addition. The change in the exponent is the same with or without truncation: terms that cross the truncation boundary have interaction distance at most two and do not see a changed bit. At most \(4\cdot2^{L-\rho}\) of the \(2^L\) blocks \(l\) can be exceptional. For \(\rho=0,1\) the same bound follows trivially.
* **Uniform Fourier decay.** The free-block estimate above gives \(O(2^{-L/2})\) for the normalized sum in Definition 2 when \((\mu,\nu)\ne(0,0)\). In the remaining case \(f(n)=(-1)^{E(n)}\), direct factorization gives products of \((1-e(2^j t))/2\), except for at most one low bit which may instead contribute a bounded plus factor. Each pair of consecutive minus factors has magnitude at most \(\max_v|\sin v\sin(2v)|=4/(3\sqrt3)<1\). This gives exponential decay in \(L\), uniformly in the starting position and the twist.

Thus these signs have the carry property and belong to the required Fourier class with \(\gamma(L)=\delta L-O(1)\) for an absolute \(\delta>0\). Mauduit–Rivat yield \(\sum_{n\le X}\Lambda(n)f(n)e(tn)=O(X^{1-\eta_0})\) uniformly in \(t\) for some \(\eta_0>0\). Remove higher prime powers and use partial summation to get the same form with some \(\eta>0\) for \(\sum_{p\le X}f(p)e(tp)\). Finally use sign and additive orthogonality as above. The trivial sign gives exactly one eighth of the prime count in the progression, and averaging the uniform twist bounds does not worsen their constant. This proves (2).
