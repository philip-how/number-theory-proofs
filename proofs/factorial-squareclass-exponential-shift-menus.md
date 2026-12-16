# Exponentially wide factorial shifts in one squareclass

*AI-assisted proof note. This counts actual values whose squarefree kernel is small. It controls square divisors near the square root of the whole value, not generic intermediate square divisors.*

There is an absolute \(\eta>0\) with the following property. Fix \(0<k<2\). For each \(N\), one may prescribe **any** signed squarefree integer \(s_N\). The number of triples
\[
 N\le n\le2N,\qquad 0<|A|\le e^{\eta N},\qquad
 \operatorname{sf}(A)=s_N,\qquad n!+A=D y^2,\qquad
 0<D\le\exp\!\left(k\frac{(\log N)^2}{\log\log N}\right)
\]
with \(D\) squarefree is at most \(N^{k/2+o(1)}\), uniformly in the prescribed class. In particular the menu can contain every positive square shift up to \(e^{\eta N}\). The size of \(A\) does not enter the conductor cutoff.

## Shared local character data

Put \(L=\log N\), \(\ell=\log\log N\). Assume there is at least one actual triple; otherwise there is nothing to count. For each triple call a prime \(p\le N\) bad if \(v_p(A)\ge v_p(n!)\). Using \(v_p(n!)\ge\lfloor N/p\rfloor\ge N/(2p)\),
\[
 \sum_{p\ {\rm bad}}\frac{\log p}{p}\le 2\eta.
 \tag{1}
\]
At an odd prime good for the triple, \(v_p(D)\equiv v_p(A)\bmod2\). If the parity is odd, \(p\mid D\). Otherwise \(D\) is a unit and \((D/p)=(s_N/p)\), from the unit equation after dividing by \(p^{v_p(A)}\). Thus the character data are shared except at row-specific bad primes.

Separate the \(D\)'s by \(v_2(D)\) and by the residue of their odd part \(R=D/2^{v_2(D)}\bmod4\). In one such sector put \(R^*=(-1)^{(R-1)/2}R\) and let \(\chi_D=\chi_{R^*}\), the quadratic character of odd squarefree conductor \(R\). At odd primes the change from \((D/p)\) is by a common nonzero factor for the sector. In particular good primes for two rows give equal character values, including zeros. Distinct \(D\) in the sector give distinct characters.

Choose one actual \(D_0\) in the sector. Fix \(B\) with \(k/2<B<1\), put \(M=\lceil \exp(B L^2/\ell)\rceil\), and let \(t=L^3\). Let \(V_t\) be the number of \(N\)-smooth integers at most \(M\) not divisible by any prime at most \(t\). On this support use the test vector \(w(j)=\chi_{D_0}(j)\), and set it to zero elsewhere.

## Retaining the smooth mass after sieving

Let \(u=\log M/L\), let \(\xi(u)>0\) solve \(e^{\xi}=1+u\xi\), and put \(\alpha=1-\xi(u)/L\). The [uniform Hildebrand estimate](https://doi.org/10.1016/0022-314X(86)90013-2) and the [local Dickman ratio asymptotic, Lemmas 3.1–3.2](https://academic.oup.com/qjmath/article/77/2/397/8677316) give
\[
 \frac{\Psi(M/(pd),N)}{\Psi(M,N)}
   =(pd)^{-\alpha}\big(1+O(\ell/L+1/u)\big)
 \tag{2}
\]
uniformly for \(p=1\) or a prime at most \(N\), and squarefree \(d\) supported on at most \(h+1\) primes through \(t\), where \(h=\lceil\ell^2\rceil\). Indeed \(\log d=O(\ell^3)\) and \(\log(pd)/L\le1+o(1)\); this is the bounded-shift range of the Dickman ratio.

The upper and lower Bonferroni sums at consecutive levels \(h,h+1\) prove
\[
 V_t=(1+o(1))\Psi(M,N)\prod_{q\le t}(1-q^{-\alpha}),\qquad
 \frac{\#\{j\ {\rm on\ the\ support}:p\mid j\}}{V_t}
  =(1+o(1))p^{-\alpha}\quad(t<p\le N).
\]
In fact the relative loss from the errors in (2) is at most \(O(\ell/L+1/u)\prod_{q\le t}(1+q^{-\alpha})/(1-q^{-\alpha})=o(1)\). The product here is \(O((\log t)^2)\) by Mertens' theorem and \(q^{-\alpha}=(1+O(\ell^2/L))/q\) for \(q\le t\). The truncation of the Euler product adds a negligible error since \(\sum_{q\le t}q^{-\alpha}=O(\log\ell)\), and the degree-\(h\) elementary symmetric sum is bounded by the \(h\)-th power of this quantity divided by \(h!\). De Bruijn's asymptotic gives \(V_t/M=N^{-B+o(1)}\).

Loss of support from zeros of \(\chi_{D_0}\) is \(o(V_t)\): the sum of \(p^{-\alpha}\) for \(p>t\) dividing \(D_0\) is at most \((\log D_0)t^{-\alpha}/\log t=o(1)\), since \(x^{-\alpha}/\log x\) decreases. On the remaining support all primes good for both rows contribute product \(+1\) to \(\chi_{D_0}(j)\chi_D(j)\). The possibly harmful part is bounded in relative mass by \(O(\eta)\): apply (1) to the two rows and use
\[
 \max_{2\le p\le N}\frac{p^{1-\alpha}}{\log p}=O(1).
\]
The maximum is at an endpoint by convexity of \(\log(e^{(\xi(u)/L)z}/z)\) as a function of \(z=\log p\), and \(e^{\xi(u)}=1+u\xi(u)=O(L)\). Hence \(\langle w,\chi_D\rangle\gg V_t\) uniformly if \(\eta\) is a sufficiently small fixed constant, while \(\|w\|^2\le V_t\).

## Character and arithmetic Gram bounds

For distinct \(D\) in a sector, their character product has nonprincipal primitive quadratic part of squarefree conductor \(q\le Q^2\), \(Q=\exp(kL^2/\ell)\), and a coprimality indicator at the shared conductor primes \(g\le Q\). Möbius expansion of the latter and the fixed-parameter Burgess bound for squarefree moduli give off-diagonal correlation \(M\exp(-cL^2/\ell)\) for some fixed \(c>0\). Explicitly for sufficiently large fixed integer \(r\) the power of \(Q\) in the normalized bound is
\[
 -\frac{B}{kr}+\frac{r+1}{2r^2}+o(1)<0.
\]
The divisor factor for \(g\) and the other fixed-parameter losses are \(Q^{o(1)}\). One may use [the explicit Burgess theorem](https://arxiv.org/abs/2511.17778) for large \(q\); small \(q\) is covered by Pólya–Vinogradov after the same expansion. Thus the error is \(o(V_t)\). For \(J\) distinct characters, taking their inner products with \(w\) and applying Cauchy–Schwarz gives \(J\ll M/V_t=N^{B+o(1)}\).

For each fixed \(D\), the signed class \(S=\operatorname{sf}(A D)\) is fixed. Apply the short-window sign-vector proof in [the factorial character differencing note](factorial-kernels-growing-character-differencing.md#arithmetic-reduction-and-the-smooth-test-vector). Its size and denominator losses are now \(O(\log |A|+\log D)=O(\eta N+o(N))\); they are still smaller than half the weight of the 2-adic coordinate on choosing \(\eta\) and the window constant small. It gives \(O(L^2)\) distinct labels \(n!/A\) per \(D\). If a label occurs twice at \(i<j\), then \(j!/i!=A_j/A_i\) is a rational square because the shifts share their signed squareclass. Being an integer, it is an integer square, and [Erdős–Selfridge](https://doi.org/10.1215/ijm/1256050816) implies \(j-i\le1\). So each label occurs at most twice. The polynomial factor in \(L\) does not affect the exponent. The argument holds for every fixed \(B>k/2\), which yields the stated upper exponent.

**Larger kernels with specified prime-factor structure.** Suppose \(\log D\le K L^2\) under (1) in the [growing differencing note](factorial-kernels-growing-character-differencing.md). Require the product of prime factors of \(D\) exceeding \(M^\gamma\) to be at most \(M^{1-\delta}\). Use the same sieved test vector: its zero-tail bound holds for \(\log D\le K L^2\), and the row-specific bad-prime bound is identical. Apply the [stronger terminal lemma](factorial-kernels-growing-character-differencing.md#stronger-terminal-lemma-squares-not-collisions) to the odd conductors \(R\); it treats small conductor primes by truncated inclusion–exclusion and requires no restriction on their number. The same \(N^{B+o(1)}\) count follows. In particular every fixed \(K<1/(2\log2)\) is allowed if the prime factors of \(D\) are bounded by a fixed power of \(N\).

**An independent bound using checked Dirichlet GRH.** There are absolute \(\eta,c>0\) such that, in the same exponentially wide prescribed-squareclass menu and with \(D\le e^{c\sqrt N}\), there is at most one \(D\) for each signed shift class. This argument uses [the independently checked Dirichlet GRH theorem](https://math.mit.edu/~drew/erh/), not the growing differencing result. Suppose two different squarefree \(D\)'s occur; use the primitive quadratic characters of their positive fundamental discriminants, and the primitive nonprincipal part \(\chi\) of their product, of conductor \(q\le16 D_1D_2\). On odd primes at most \(N\) good for both rows, either both values agree and are nonzero, or the prime divides their conductors. The total logarithmic weight of the exceptional good-prime zeros is \(O(\log(D_1D_2))\), and that of the bad union is at most \(4\eta N\), by (1). Consequently \(\sum_{p\le N}\chi(p)(1-p/N)\log p\) is at least \(N/2-8\eta N+o(N)\), using the prime number theorem. But the smoothed explicit formula under GRH bounds \(\sum_{m\le N}\Lambda(m)\chi(m)(1-m/N)\) by \(O(\sqrt N\log(q+2))\); the prime powers cost \(o(N)\). The bound follows with smoothing kernel \(1/(s(s+1))\) since the absolute sum of reciprocal \(|\rho(\rho+1)|\) over zeros is \(O(\log(q+2))\). Small absolute \(c,\eta\) give a contradiction. The short-window arithmetic count then allows only \(O(\log^2 N)\) triples. The [checked abc argument](factorial-radical-deficit-checked-abc.md) gives a still stronger pointwise near-root exclusion; this paragraph records what the character comparison itself yields independently of that theorem.
