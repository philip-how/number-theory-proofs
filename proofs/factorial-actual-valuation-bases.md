# Independent actual factorial shifts and exact-once primes in short blocks

*AI-assisted proof note. The pointwise sharp-scale constants below use the classical abc statement independently checked in Lean. The density-one logarithmic-scale result does not use abc. Neither result excludes an isolated prime square.*

Let \(I=[X,X+H]\cap\mathbb Z\) consist of consecutive rows, with up to \(r\) distinct nonzero integer shifts at each row. Round \(X,H\) to integers without changing the asymptotics. Put \(B_{n,c}=n!+c\), and suppose the whole menu has \(|c|\le S\). For the possibly moving menu require that \(t\ne c\,m!/n!\) at distinct rows \(m>n\). This holds for fixed shifts once \(X\) is large; it also holds if the absolute shifts are in a single dyadic interval. Assume \(H=o(X)\), and that
\[
r(H+1)\log(2S)=o(X\log X).
\]

**Pointwise from the checked classical abc input.** With fixed \(\epsilon>0\), if
\[
r\left\lfloor\frac{(H+1)^2}{4}\right\rfloor\le(1-\epsilon)X,
\]
the actual integers \(B_{n,c}\) form an independent family modulo rational \(d\)-th powers for **every** integer \(d\ge2\), and are multiplicatively independent over the integers. For the stronger condition \(rH(H+1)/2\le(1-\epsilon)X\), every label has \(\gg_\epsilon X\log X\) log mass of its own valuation-one primes, dividing no other label in the whole block. These are results about the actual integers, not normalized \(1+c/n!\). For a fixed menu with \(r\) entries per row, the interval-length constants can approach \(2/\sqrt r\) and \(\sqrt{2/r}\) at scale \(\sqrt X\), respectively.

**Unconditionally without abc, at a smaller scale.** Fix a finite menu of \(r\) shifts, distinct and nonzero. For every \(\lambda<\sqrt{8/r}\), the actual integers on the interval \([X,X+\lambda\sqrt{\log X/\log\log X}]\) have independent squareclasses for a density-one set of integer starts \(X\). Moreover, using the [checked effective Ridout input](effective-ridout-smooth-backbone-powerfree-kernels.md) instead of abc, every sufficiently large block of length \(c\sqrt X\) has actual squareclass independence for sufficiently small fixed \(c>0\). The median argument below allows a factor \(\sqrt 2\) in the block-length constant relative to requiring each row to have a private odd-valuation prime from the same uniform lower bound on its parity-kernel height.

## 1. How much prime support can one label share?

For distinct labels \((n,c),(m,t)\), with \(m\ge n\), the common divisor divides
\[
t-c\prod_{j=n+1}^m j .
\]
This difference is nonzero by assumption (if \(m=n\), the labels have distinct shifts). Its logarithmic size is at most \(|m-n|\log(X+H)+\log(2S)\). Thus for a fixed label and any set of other labels, the log mass of primes shared with them is bounded by the corresponding sum of distances times \(\log(X+H)\), plus \(r(H+1)\log(2S)\).

For a nonempty subset of the labels, choose a median **among the selected labels** ordered by their row. The sum of row distances from that median is the sum of the differences in the paired smallest and largest positions, ignoring a middle position if the size is odd. Each such sum is at most the one obtained from the whole interval with each row repeated \(r\) times: the \(i\)-th largest selected position is at most the \(i\)-th largest whole position, and the \(i\)-th smallest is at least the corresponding whole position. The whole sum is \(r\lfloor(H+1)^2/4\rfloor\), by pairing extreme rows. For any label without a median condition, the whole sum is at most \(rH(H+1)/2\): the function of the selected position is convex and attains its maximum at an endpoint.

## 2. Pointwise exact-once mass

If \(N=n!+c\), the [independently Lean-checked classical abc inequality](https://math.mit.edu/~drew/abc/) applied after division by \(\gcd(n!,c)\) (rearranging the positive sum for negative \(c\)) gives
\[
\log\operatorname{rad}(N)=(1-o(1))\log n!
\]
uniformly in this menu. Indeed, the largest summand after normalization has logarithm \(\log n!-O(\log(2S))\); the radical of the other two summands costs at most \(\vartheta(n)+\log(2S)=o(X\log X)\). Choose the abc exponent arbitrarily small but fixed before taking the limit. The upper bound follows from \(\operatorname{rad}(N)\le N\). The log mass of the primes of exact valuation one is at least \(2\log\operatorname{rad}(N)-\log N=(1-o(1))X\log X\), since valuation at least two costs at least two copies in \(\log N\).

Given a putative relation \(\prod B_{n,c}^{a_{n,c}}\in(\mathbb Q^\times)^d\), take the median of the labels with \(a_{n,c}\not\equiv0\bmod d\); labels whose exponent is a multiple of \(d\) can be deleted. The shared log mass bound is strictly smaller than the available exact-once mass. A prime of valuation one in that median label and absent from all other active labels yields valuation \(a_{n,c}\not\equiv0\bmod d\), a contradiction. The same argument with nonzero integral coefficients and exact valuations proves multiplicative independence. For the whole-block private-prime assertion use the nonmedian shared-weight bound instead; subtracting it leaves \(\gg_\epsilon X\log X\) of private exact-once primes.

## 3. Density-one intervals with no abc input

The [factorial parity-kernel count](factorial-squares-polylogarithmic-count.md) shows that for each \(b<2\), every fixed nonzero shift has parity kernel larger than \(\exp(b(\log X)^2/\log\log X)\) on \(X<n\le2X\) outside at most \(O(X^{b/2+\eta})\) rows, with arbitrarily small fixed \(\eta>0\). Harmless endpoint and uniformity variations follow by using a slightly larger \(b'<2\) in that result. Taking \(b>r\lambda^2/4\), the shared-prime log mass for a median in a block of the asserted length is smaller than this lower bound. All labels satisfy the lower bound for density one of starting indices by the union bound over the fixed menu and \(O(\sqrt{\log X/\log\log X})\) positions per block. A private odd-valuation prime relative to the support of any proposed square relation contradicts it. The parallel claim using effective Ridout follows by substituting its positive lower bound for the parity kernel as a fixed power of \(n!\). Neither argument makes any assertion about exact valuation one without the additional input in §2.
