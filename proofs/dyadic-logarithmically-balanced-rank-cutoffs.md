# All-divisor primitive cutoffs for logarithmically balanced products

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). The cutoff uses only the cited checked fixed Dedekind strip. The logarithmic version below does not use the strip. Neither version excludes larger potential Wieferich squares.*

Fix \(t\ge2\). For a fixed \(0\le\beta<1/(t-1)\), put \(w=(\log X)^{-\beta}\) (use a small fixed \(w\) when \(\beta=0\)). There are
\[
                       \gg_t \frac{X w^{t-1}}{\log X}
\]
squarefree odd exponents in \([X,2X]\) with exactly \(t\) prime factors, all of logarithmic size \(1/t+O_t(w)\) relative to \(\log X\), and with **every ordinary square** absent in signed dyadic colors. They can be chosen so that simultaneously at every divisor rank \(d>1\):

- at each of any fixed finite list of colors \(L=2^e\), no actual prime of order \(Ld\) lies through \(Ld\exp(c(\log d)^{1-\beta(t-1)})\);
- for every color, with a common absolute cutoff, none lies through \(d\exp(c(\log d)^{(1-\beta(t-1))/2})\);
- without the strip, the common cutoff can be taken to be \(c d(\log d)^{1-\beta(t-1)}\).

Constants can depend on the fixed parameters. These are near-balanced **logarithmic** windows, not fixed-ratio windows. The latter are treated for much smaller constructed families in the [balanced Rankin construction](dyadic-balanced-products-ordinary-squarefree.md). The new ingredient here is a sieve on the whole rough divisor rank, not a use of one prime slot as a long free variable after fixing a small preceding product.

## Rough-rank sieve

Suppose \(Y<d\le2Y\) and all primes dividing \(d\) exceed \(Y^\eta\), with \(\eta>0\) fixed. At fixed \(k,L\), a primitive factor \(p=1+Lkd\) requires splitting in \(\mathbb Q(\zeta_{Lk},2^{1/k})\). Imposing an odd squarefree sieve divisor \(a\mid d\) adds \(\zeta_{Lka}\). Its radical degree is unchanged for odd \(a\) and between \(k/2\) and \(k\); the local densities in \(d\) are \(\varphi(Lk)/\varphi(Lka)\). Use the [smoothed split count from the fixed strip](fermat-prime-power-order-support.md#deductions-from-the-curetonthorner-zero-free-strip) and a Selberg sieve over all odd primes through a small polynomial level \(Y^\kappa\), \(\kappa<\eta\). The local density at each such prime is at least its reciprocal, so the denominator is \(\gg_\eta\log Y\) by Euler-product truncation. The per-\(k\) main bound is \(O_L(Y/(\varphi(k)\log^2Y))\). The errors have total size \(O(Y^{1-\xi})\) for a fixed \(\xi>0\) after summing \(k\le Y^\delta\), with sufficiently small fixed \(\kappa,\delta\): the split error is \((LkY)^{31/32}\) times logarithms and the two sieve weight sums cost at most \(Y^{4\kappa}\). The same is uniform for \(L\le Y^\delta\) after a further absolute reduction of \(\delta\); normalization cancels the \(L\) in the prime height since \(\varphi(L)\asymp L\).

It follows that for fixed \(L\) the number of rough ranks with \(k\le K\) is
\[
                  O_\eta(Y\log(2K)/\log^2Y)+O(Y^{1-\xi}).
\]
For common \(Lk\le K\) sum over the powers \(L=2^e\); the log factor becomes \(\log^2(2K)\). For the unconditional version, sift the two conditions that \(d\) be rough and that \(1+Lkd\) be prime. At odd sieve primes not dividing \(Lk\) the two excluded classes are distinct, and at any odd prime dividing \(k\) there is just the roughness class. The ordinary two-dimensional upper sieve bounds this number by
\[
            O_\eta\bigl(Y B(k)/\log^2Y\bigr),
 \qquad B(k)=\prod_{\substack{q\mid k\\q>2,\ q\ {\rm prime}}}(1+O(1/q)),
\]
with power-saving counting remainder. Its coefficient cost is harmless since the roots modulo a sieve modulus are just these two residue classes, regardless of the coefficients' height. The function \(B\) has bounded mean, by expanding its squarefree-divisor convolution and summing reciprocals. For common \(Lk\le K\), summing this bound over the dyadic \(L\) therefore costs \(O_\eta(YK/\log^2Y)\).

## Assigning the prime slots and all divisor ranks

Choose disjoint ordered logarithmic windows of width a small constant times \(w\), with their centers \(1/t+O_t(w)\) summing to 1. Choose the first \(t-1\) primes in their windows, with widths narrow enough that the final interval \((X/u,2X/u]\), where \(u\) is their product, fits in its own last window. Require all prime factors to lie in the fixed prime-density-one [ordinary-safe support](dyadic-greedy-marker-exact-asymptotic.md) (the all-order gate). Each earlier window has allowed reciprocal mass comparable to \(w\): the prime number theorem for a fixed density-one subset gives this by partial summation, uniformly across endpoints, since \(w\gg(\log X)^{-1}\). The last interval gives \(\gg X/(u\log X)\) choices. Unique ordered windows give the stated count, before excluding primitive factors.

For any nonempty subset of prime slots, fix the complementary product \(v\). The subset rank \(d\) lies in \((X/v,2X/v]\) and is \(Y^\eta\)-rough there for a fixed \(\eta>0\) depending only on \(t\), since all the chosen primes exceed \(X^{1/(2t)}\). The omitted \(v\) choices have total reciprocal mass \(O_t(w^{t-j})\) for a subset of size \(j\); if the last slot is omitted, upper-bound its reciprocal mass in its entire designated window. Also \(Y=X/v\ge X^{1/(2t)}\) in all retained choices, so the error terms remain negligible after summing over complements.

For the fixed-color cutoff take \(\log K=cw^{t-1}\log Y\); for common colors take its square root, with adjusted \(c\); and for the unconditional cutoff take \(K=cw^{t-1}\log Y\). The respective main bounds show that each subset costs at most \(O_t(c\,X w^{t-1}/\log X)+o(X w^{t-1}/\log X)\), with \(c\) replaced by a constant multiple of \(c^2\) if appropriate. Here the error from a constant-size or rounded multiplier is harmless because \(w^{t-1}\log X\to\infty\). Sum over the finitely many subsets and choose \(c\) small. The remaining family has the asserted simultaneous genuine primitive-factor exclusions. Fixed seed factors at rank one must be treated separately if one wishes to infer anything about all square factors.
