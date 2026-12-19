# Prime-powerclass independence for separated factorial indices

*AI-assisted proof note. Unconditional. This gives multiplicative independence after including the factorial factors; it is not a claim of independence of the unmodified \(n!+c\) or of fixed-shift squarefree infinitude.*

Fix \(r\ge1\), a prime \(\ell\), \(0<\epsilon<1\), and \(A>0\). Suppose \(n_1,\dots,n_r\) are distinct integers in \([X^\epsilon,X]\) with every gap \(|n_i-n_j|\ge X^\epsilon\). For all sufficiently large \(X\), the classes of \(n_i!\) in \(\mathbb Q^\times/\mathbb Q^{\times\ell}\) are linearly independent. The same is true of the classes of
\[
                           n_i!(n_i!+c_i)
\]
for arbitrary nonzero integer shifts \(|c_i|\le X^A\), chosen separately for the rows. More quantitatively, fix \(0<a<b<\epsilon\). For every nonzero exponent vector \(e\in\mathbb F_\ell^r\), the primes \(p\in[X^a,X^b]\) detecting its nonzero valuation modulo \(\ell\) have total \(\log p/p\) weight \(\gg_{r,\ell,\epsilon,a,b,A}\log X\).

## Subsequential torus symmetries

Suppose the uniform weight assertion failed. Take a sequence of tuples along which the detecting weight divided by \(\log X\) tends to zero, and pass to a fixed nonzero \(e\). For each fixed integer vector \(h\in\mathbb Z^r\), by a diagonal subsequence there is a limit
\[
  \tau(h)=\lim \frac{\log(1+|h\cdot(n_1,\ldots,n_r)|)}{\log X}\in[0,1].
\]
Take a fixed \(\delta\) with \(b<\delta<\epsilon\) and let \(R=\{h:\tau(h)<\delta\}\). It is a saturated subgroup of \(\mathbb Z^r\): the triangle inequality gives the addition property, and multiplication by a fixed nonzero integer preserves the exponent. The subgroup contains no \(e_i\) and no \(e_i\pm e_j\), where these denote standard basis vectors and their sums or differences, by the size and gap conditions. Saturation means it is the intersection of its rational span with the integer lattice. Thus the real space \(R^\perp\) is not contained in any of the finitely many hyperplanes \(v_i=0\) or \(v_i=\pm v_j\). Choose \(v\in R^\perp\) with nonzero coordinates whose absolute values are pairwise distinct. Let \(H\) be the annihilator of \(R\) in the \(r\)-torus; the line \(t v\bmod1\) lies in \(H\).

Let \(\beta_i=\lim\log n_i/\log X\), which exists by the choice of subsequence for the coordinate vectors. Inside \((a,b)\) choose a closed subinterval \([a',b']\) of positive width avoiding the finitely many values \(\beta_i/j\) for \(1\le j\le 1/a\). For every prime \(p\in[X^{a'},X^{b'}]\) there is then a fixed number \(J_i\ge1\) of active powers in the factorial at index \(n_i\), for all sufficiently large \(X\). Form probability measures on the resulting torus by weighting the primes of this subband by \(\log p/p\), normalizing by their total weight, and sending \(p\) to the coordinates
\[
                    x_{ij}=\{n_i/(\ell p^j)\}\quad
                         (1\le i\le r,\ 1\le j\le J_i).
\]
The detecting weight still tends to zero under this normalization, since the subband has weight \((b'-a'+o(1))\log X\). Pass to a weak limit \(\mu\). It is invariant under translation by \(H\) in the first block (those coordinates with \(j=1\)); all its individual coordinate marginals are uniform.

Here is the Fourier verification. Put \(J=\max_i J_i\), padding frequency entries for inactive coordinates by zeros. A frequency with blocks \(h_j\in\mathbb Z^r\) gives a phase \(\sum_{j=1}^J (h_j\cdot n)p^{-j}/\ell\). If \(h_1\notin R\), the maximum of the affine functions
\[
                             \tau(h_j)-j\theta
\]
is uniformly positive for \(a'\le\theta\le b'\), since its first term is at least \(\delta-b>0\). Remove arbitrarily small fixed neighborhoods of the finitely many crossing points of these lines. Off those neighborhoods, for dyadic \(P\) with \(\theta=\log P/\log X\), one term has a fixed positive exponent gap over all others. Its scale is between fixed positive powers of \(P\). The prime exponential-sum proof in the [pointwise factorial valuation note](factorial-valuation-mass-pell-primitivity.md#1-full-valuation-mass-at-every-factorial-index) then applies with this dominant monomial. The proof only needs dominance in derivative sizes: in Type I the \(r'\)-th derivative of each monomial multiplies its scale by a constant times the common \(T^{-r'}\); in Type II the difference of its two reciprocal arguments also contributes the common relative separation factor, by the mean value theorem. The fixed exponent gap therefore gives the required derivative comparability for the dominant term, even if it is not the smallest \(j\). Abel summation and the prime powers error give negligible total contribution off the removed bands. Inside them the trivial weighted bound tends to zero with their total logarithmic width. Thus the limit Fourier coefficient vanishes whenever \(h_1\notin R\). This proves translation invariance, since all remaining characters are unchanged by \(H\) acting in the first block. For an individual active coordinate \(x_{ij}\), the single active term has exponent \(\beta_i-j\theta>0\) throughout the subband, so its nonconstant Fourier coefficients vanish as well.

## Why every coset has a detectable pattern

Write \(g(x)=\lfloor\ell\{x\}\rfloor\bmod\ell\). Since the subband has exactly \(J_i\) active powers for row \(i\), the valuation combination is
\[
                          \sum_{i,j} e_i g(x_{ij}).
\]
Its discontinuities lie in the coordinate hyperplanes \(x_{ij}=k/\ell\), which have \(\mu\)-measure zero because the marginals are uniform. It suffices to show that on each coset of the first-block \(H\)-action this combination is nonzero on a relatively open subset, holding the other blocks fixed. Along the line \(t v\) the discontinuities of coordinate \(i\) occur on an arithmetic progression with step \(1/(\ell |v_i|)\). Each such jump adds \(\operatorname{sgn}(v_i)e_i\) modulo \(\ell\), including at a wrap.

We use the following elementary observation. For a finite nonempty collection of progressions on the real line having pairwise distinct step sizes, with nonzero weights in \(\mathbb F_\ell\), there are infinitely many times at which the sum of weights of progressions through that time is nonzero. Partition the steps into classes of rational commensurability. Progressions from different classes intersect at most once per pair. Within a class choose a common step unit so every progression has an integer step. Further partition by offsets modulo that unit; different offset parts never meet. In a nonempty part, choose lattice coordinates and denote the resulting distinct integer moduli by \(m_i\), the least residues by \(a_i\), and the weights by \(e_i\). The formal series
\[
                   \sum_i \frac{e_i x^{a_i}}{1-x^{m_i}}
\]
over \(\mathbb F_\ell\) is not zero. Indeed choose a modulus \(m_i=\ell^u m_0\), with \(\ell\nmid m_0\), maximal under divisibility. At a primitive \(m_0\)-th root of unity in the algebraic closure of \(\mathbb F_\ell\), its term has a pole of order \(\ell^u\). Every other term with a pole there has smaller order, since otherwise \(m_i\) would divide its modulus. The leading coefficient cannot cancel. The periodic jump sum therefore takes a nonzero value infinitely often, and the finitely many crossings with other classes cannot erase them all.

Apply this observation only to the coordinates with \(e_i\ne0\). The residue sum is nonconstant along the line and is nonzero somewhere away from its jumps, regardless of the constant contribution from the higher blocks. This gives a nonempty relatively open subset of the first-block coset, of positive Haar measure. Average over translations in \(H\) using the invariant probability \(\mu\): the whole detecting set consequently has positive \(\mu\)-measure. Since its boundary has measure zero, weak convergence contradicts the assumed vanishing detecting weight. This proves the asserted uniform lower bound.

Finally, throughout the prime band one has \(p<n_i\) for large \(X\). If \(p\nmid c_i\), then \(v_p(n_i!+c_i)=0\) exactly. Each \(|c_i|\le X^A\) has only \(O_{a,A}(1)\) prime divisors in the band, whose harmonic prime weight tends to zero. Omitting their union transfers the same bound to the twisted factorial products. No argument here forbids prime squares outside this detecting band.

The polynomial bound on the shifts can be replaced by \(\log(2+|c_i|)\le X^\gamma\) for fixed \(\gamma<\epsilon\): choose \(a>\gamma\), and then the total \(\log p/p\) weight of all primes in the band dividing some shift is at most \(O_r(X^{\gamma-a})=o(1)\).

The prime-modulus statement also gives independence modulo every fixed composite power \(d\ge2\). For an exponent vector nonzero modulo \(d\), choose a prime \(\ell\mid d\) at which some exponent has valuation below \(v_\ell(d)\). Divide all exponents by their common minimum power of \(\ell\) and apply the prime case. A nonzero resulting valuation modulo \(\ell\) detects a nonzero original valuation modulo \(d\).
