# Primitive dyadic factors in mildly separated semiprime boxes

*AI-assisted proof note. The Kummer prime counts use the independently checked Dedekind ERH. Bounds concern actual first-power factors, not unrestricted squarefree infinitude.*

The [supported-rank Kummer–Selberg argument](dyadic-kummer-selberg-primitive-factor-cutoffs.md#supported-ranks) used \(z=X^a(Rk)^{-3/4}\) for an odd supported rank \(Rr\) with \(r\) prime in \((X,2X]\). The square-root error only costs \(R^{1/2}\), so the same aggregate error permits a larger sieve level with \(R^{-1/4}\). This suffices even when the two prime-factor boxes are separated by only a sufficiently large polylogarithmic ratio.

## 1. A moving near-balanced range

Fix an integer \(e\ge3\), and put \(L=2^e\). Let \(F=X^{o(1)}\) and assume \(F/(\log X)^D\to\infty\) for a sufficiently large absolute \(D\). There is a positive proportion of semiprimes \(n=qr\), \(q\in(X/F,2X/F]\), \(r\in(X,2X]\), such that at every \(d\in\{q,r,qr\}\) there is no prime of exact order \(Ld\) below
\[
                         Ld\left(\frac{F}{(\log X)^D}\right)^\lambda
\]
whenever \(0<\lambda<(1-\exp(-3/2))/3\). The proportion is relative to this box. For a squarefree Fermat seed of color \(e\), remaining square factors are genuine Wieferich factors, outside these rank-dependent bounds.

To prove this, fix \(R\) odd, with \(F_R=X/R\), \(F_R=X^{o(1)}\), \(H_R=F_R/(\log X)^{D_0}\to\infty\), and \(R/\varphi(R)=O(1)\). We will later take \(R=q\) and \(D>D_0\) to absorb constants in the two boxes. A prime of exact order \(LRr\) has the form \(1+LRkr\) with \(k\) even, by the quadratic character of 2. As in the earlier note, sift the primes obeying the difference of the \(k\)-th and \(2k\)-th power splitting tests. The Selberg bound at level \(z\) is
\[
 \frac{(1+O(1/\log X))RX}
        {\varphi(Rk)\log(LRkX)\,G_{Rk}(z)}
       +O\big(z^2\sqrt{LRkX}(\log X)^{C_0}\big),
\]
where \(G_{Rk}(z)=C(Rk)\log z+O(1)\) and \(C(Rk)\) is the earlier bounded Euler factor. The error is uniform for the present ranges (the conductors have logarithm \(O(\log X)\)). The harmonic coefficient is
\[
 \sum_{\substack{k\le K\\2\mid k}}\frac{R}{\varphi(Rk)C(Rk)}
                  =\frac{R}{\varphi(R)}(\log K+O(1)).
\]
For \(k\le H_R^\lambda\), set \(z=H_R^{1/4}k^{-3/4}\). Then \(\log z\ge (1-3\lambda)\log H_R/4\) and the error sums to \(O(X(\log X)^{C_0+1-D_0/2})=o(X/\log X)\). Partial summation in the main term, where \(\log(LRkX)\sim 2\log X\), bounds the relative bad fraction by
\[
 \frac{R}{\varphi(R)}\left\{\frac23\log\frac1{1-3\lambda}+o(1)\right\}.
\]
Indeed \(\int_0^{\lambda\log H_R}4\,dv/(\log H_R-3v)=\tfrac43\log(1/(1-3\lambda))\). The harmonic \(O(1)\) error and the bounded error in \(G\) each contribute \(o(1)\) after normalization. This is strictly below one for \(R=q\) prime and the stated \(\lambda\). Actual \(p\le LRr H_R^\lambda\) force \(k\le H_R^\lambda\).

The separate ranks \(q,r\) are clear on a proportion tending to one at the same subpower multiplier, by the earlier single-prime cutoff. Discard \(r\equiv1\bmod q\) at a relative \(o(1)\) cost (there are at most \(X/q+1\) candidates). No exponent prime can then own an ordinary square in a nonseed rank, and for the fixed color the finitely many seed primes are smaller than both exponent primes. Select \(D>D_0\) large enough that \(F/(\log X)^D\le H_q\) uniformly. For each of a proportion tending to one of the \(q\)'s there is a positive relative proportion of \(r\)'s satisfying all three constraints; summing gives the theorem.

### All colors in the moving range

There is also an all-color cutoff \(p\le d\exp(c\sqrt{\log(F/(\log X)^D)})\) for any fixed \(0<c<\sqrt{\log 2}\) on a positive proportion of the same box. Set \(U=\exp(c\sqrt{\log H_R})\), take \(k\le U/L\), and use \(z=H_R^{1/4}(Lk)^{-3/4}\). The error sum now has the factor \(\sum_{e,k}1/(Lk)=O(\log U)\), still negligible. In the main term \(\log z\sim \tfrac14\log H_R\), while \(\sum_{e\ge3}\log(U/2^e)_+=(\log U)^2/(2\log 2)+O(\log U)\). This gives relative bad fraction at most \((R/\varphi(R))(c^2/\log2+o(1))\). Colors \(e=0,1,2\) cost \(O(\log U/\log H_R)=o(1)\) by the single splitting filter with odd sieve divisors, exactly as in the earlier note. The separate ranks \(q,r\) are within the density-one all-color subthreshold there. To remove pure dyadic exponent primes simultaneously, use the \(O(\sqrt X)\) bound in the [balanced rank note](dyadic-balanced-divisor-rank-cutoffs.md#3-ordinary-squares-and-the-seed-caveat) in each box, with its own scale \(X\) or \(X/F\). This also handles the odd-order minus rank; intrinsic seed squares in colors without a squarefree seed are not removed.

## 2. Fixed polynomial imbalance

For each fixed \(0<\alpha<1/2\), take \(q\asymp T^\alpha\), \(r\asymp T^{1-\alpha}\), in two fixed multiplicative boxes. For sufficiently small \(\theta>0\) a positive fraction of these semiprimes have all three ranks free of exact-order-\(Ld\) primes through \(Ld^{1+\theta}\). Thus the polynomial result holds with any fixed imbalance, however close to balance.

In the preceding supported count write \(u=\log R/\log X\), take \(z=X^aR^{-1/4}k^{-3/4}\) with \(a<1/4\) fixed, and take \(k\le(2RX)^\theta\). The error is \(O(X^{1/2+2a}(\log X)^{C_0}/k)\) per \(k\), so it remains negligible. For \(\theta(1+u)<(4a-u)/3\), the usual harmonic summation gives main relative bound
\[
 \frac{R}{\varphi(R)}
 \int_0^{\theta(1+u)}
   \frac{dv}{(1+u+v)(a-u/4-3v/4)}+o(1).
\]
For \(R=q\) in these boxes, \(u\to\alpha/(1-\alpha)\). The limit when \(a\uparrow1/4\) is
\[
 \frac{2(1-\alpha)}{2-\alpha}
 \log\!\left(\frac{(1-2\alpha)(1+\theta)}{1-2\alpha-3\theta}\right).
\]
It tends to zero as \(\theta\downarrow0\). The two single-rank constraints each cost at most \(\log((1+\theta)/(1-3\theta))+o(1)\) at the optimized level. Choose \(\theta>0\) small and then \(a<1/4\) close enough that the combined bound stays below one. In the prime-pair box, the relation \(r\equiv1\bmod q\) has negligible relative frequency, as before. The same fixed-seed restriction applies to ordinary squares.

None of these square-root-error calculations gives a polynomial cutoff at **exact** balance \(q,r\in(X,2X]\). At that balance the [separate unconditional product-box sieve](dyadic-balanced-divisor-rank-cutoffs.md) gives simultaneous logarithmic cutoffs, including growing numbers of exponent factors. All the arguments leave arbitrary larger Wieferich witnesses unresolved.
