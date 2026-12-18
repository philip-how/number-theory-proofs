# Common affine markers for actual lifted factorial pairs

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). This compares actual repeated contacts, not isolated squares. The fixed-lag one-prime cutoff is already in [the earlier pair and triple note](factorial-repeated-square-contact-patterns.md#pairs-and-triples); the new feature here is a shared-prime CRT budget and its uniform high-depth form.*

Let \(a,b\) be fixed positive integers, \(s>0\), \(h\ge2\), and put
\[
 F(U)=\prod_{i=1}^h(U+ai)-a^h,\qquad f(T)=F(s+bT).
\]
For a fixed nonzero shift \(c\), take a collection \(\mathcal P\) of primes \(P<p\le2P\), \(p\nmid ac\), such that \(n=(s+bp)/a\) is an integer with \(1\le n<n+h<p\), and \(p^e\) divides both \(n!+c\) and \((n+h)!+c\). The two genuine contacts give \(P_h(n)\equiv1\bmod p^e\), so \(p^e\mid f(p)\). In particular \(e<h\), since \(0<P_h(n)-1<p^h\).

## 1. The pooled coefficient budget

Write \(Q=\prod_{p\in\mathcal P}p\). For every \(0\le j<e\) the number
\[
      A_j=[T^j]f(T)\prod_{p\in\mathcal P}(1-T/p)^{-1}
\]
is an integer divisible by \(Q\). Indeed for each \(p\in\mathcal P\), the coefficient in degree \(i\le j\) of \(f(T)/(1-T/p)\) is \(p^{-i}\sum_{k\le i}f_k p^k\); the numerator is \(0\bmod p^{i+1}\) by \(p^e\mid f(p)\). The other inverse factors are \(p\)-integral, and no primes outside \(\mathcal P\) can occur in denominators. This proves the claim. In particular
\[
                 Q\mid F(s)\sum_{p\in\mathcal P}1/p+bF'(s)
\]
at square depth. In general let \(U=\sum_{i=1}^h(s+ai)^{-1}\) and \(V=\sum_{p\in\mathcal P}1/p\). With \(\mathcal P\ne\varnothing\), all coefficients are positive through the indicated range. The bound \(\prod_i(s+ai)\le2F(s)\) gives \(f_k\le2F(s)(bU)^k/k!\). The homogeneous coefficients of the inverse product are at most \(V^i\), or, by comparing its logarithm coefficientwise to \(-PV\log(1-T/P)\), at most \((V+j/P)^i/i!\) for \(i\le j\). It follows both that \(Q\le2F(s)(bU+V)^j\) and that
\[
                       Q\le 2F(s)\frac{(bU+V+j/P)^j}{j!}.
\]
For mixed depths \(e_p\), apply each inequality with \(\mathcal P_j=\{p:e_p>j\}\) and \(j<e_p\). For instance \(Q\mid F(s)\) at degree zero, so \(V\le\log F(s)/(P\log P)\). Set \(\varrho=bU+\log F(s)/(P\log P)\). When \(\varrho<1\), summing the positive part of \(\log(2F(s))+j\log\varrho\) gives
\[
 \sum_{p\in\mathcal P}e_p\log p
          \le\frac{(\log(2F(s)))^2}{2|\log\varrho|}+O(\log(2F(s))).
\]
This is a total depth bound across actual primes at a common affine offset, rather than a size argument applied separately at each prime.

## 2. Saturated depth near a growing gap

Write \(j=e-1=h-d\), so \(d=h-e+1\ge2\). Using instead \(f_k\le 2F(s)\binom hk(b/s)^k\) and
\(\binom h{j-i}/\binom hj\le(h/(d+1))^i\), put \(z=hs/(b(d+1))\). If \(z<P\), the positive homogeneous sums give
\[
 Q\le2F(s)\binom hd(b/s)^{e-1}
                          \prod_{p\in\mathcal P}(1-z/p)^{-1}.
 \tag{1}
\]
When \(z\le P/2\), the logarithm of the last factor is \(O(z V)\). In the range \(s,h\le O(P)\) the seed estimate \(Q\mid F(s)\) gives \(|\mathcal P|=O_{a,b}(h)\), so this correction is \(O_{a,b}(h^2s/((d+1)P))\). Also \(F(s)\le s^h\exp(O_a(h^2/s))\). In particular for \(s\in[W,2W]\), \(h\le H\), \(H^2\ll W\) and \(H^2 W\ll P\), (1) gives
\[
                  Q\ll_{a,b} b^{e-1}s^d\binom hd .
 \tag{2}
\]
The use of \(s^d\) rather than \(W^d\) keeps the bound uniform in growing \(d\). For \(b=1\), summing the short-gap logarithmic budgets over \(s,h\) yields an actual pair count at most \(O_a(W(H-e)_+^2\log(2WH)/\log P)\). Here each distinct prime for fixed \(s,h\) determines just one pair. In particular, if \(b=1\), \(s\asymp P^\beta\), \(h\asymp P^\theta\), \(d\ge2\) is fixed, \(2\theta\le\min(\beta,1-\beta)\), and \(d(\beta+\theta)<1\), then (2) is smaller than \(P\) for sufficiently large \(P\), so no genuine pair exists at depth \(e=h-d+1\). This allows growing depths and nearly minimal gaps, for example \(s\asymp P^{1/3}\), \(h=e+1\asymp P^{1/6-\epsilon}\). It does not change the mean exponent at square depth.

## 3. A separate local discriminant gain for stationary pairs

Let \(f\) be monic integral at \(p\) and let \(x_i\) be distinct residues modulo \(p\) with \(v_p f(x_i)\ge e_i\) and \(v_p f'(x_i)\ge d_i\). Then
\[
                      v_p\operatorname{disc}(f)\ge\sum_i\min(e_i,2d_i).
\]
To see this, split the polynomial over \(\mathbb Z_p\) by its coprime residue-root clusters; cross-resultants are units. In the cluster at \(x_i\), translate \(x_i\) to zero and write the monic factor as \(g\). The other factors are units there, so \(v_p g(0)\ge e_i\) and \(v_p g'(0)\ge\min(d_i,e_i)\). As a polynomial in the coefficients, the discriminant lies in the ideal \((g(0),g'(0)^2)\): specializing the constant coefficient to zero gives \(g=XG\), with discriminant \(G(0)^2\operatorname{disc}(G)\). This gives the claimed local contribution at every cluster. A unit leading coefficient can be normalized without changing valuations.

For actual factorial pairs of gap \(h\), the transfer polynomial derivative at a unit root is \(P_h(n)\sum_{j=1}^h1/(n+j)\). Thus a true pair at square depth with equal harmonic digits modulo \(p\) contributes two, not one, per distinct start to the discriminant's valuation. This can sharpen constants in [stationary fibre estimates](factorial-residue-fibre-average.md), but still treats repeated rather than singleton contacts.
