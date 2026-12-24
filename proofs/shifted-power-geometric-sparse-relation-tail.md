# Geometric sparse-relation exclusion for actual high-index contact primes

AI-assisted proof note, 24 December 2026. The arithmetic support estimate is elementary and unconditional; it applies to actual shifted-power prime or square contacts of arbitrary residual index. Its simultaneous use with the ERH polynomial menu from the AC0 note has that menu's stated ERH assumption. It removes specified sparse relation shapes, not the unrestricted fixed-shift singleton problem.

Let \(a,v\) be fixed nonzero rational bases with independent rational-prime valuation vectors, where in the shifted-power application \(a\ge2\), \(v=-c/a^{n_0}\), \((a,|c|)\) multiplicatively independent, and the seed \(a^{n_0}+c\ne0\). For a prime outside the fixed base support set put
\[
 \Lambda_p=\{(u,w)\in\mathbb Z^2:a^u v^w\equiv1\bmod p\}.
\]
At an actual soluble tame phase on \(n=n_0+Mr\), the target v belongs to \(\langle a^M\bmod p\rangle\). Put \(d=\operatorname{ord}_p(a)\), \(h=(d,M)\), \(b=d/h\). Thus \(v^b\equiv1\bmod p\), \(b\gg\log p\) by the fixed nonzero numerator marker for \(v^b-1\), and \(\Lambda_p\) has covolume d. No assumption on h, i, the compressed K, or roughness of b is needed.

### 1. Moving multiplicative directions of small order

Fix \(\gamma,\delta\ge0\) with \(3\gamma+2\delta<1\), and a fixed \(C>0\). Consider every actual phase for which there exists a nonzero primitive integer vector \((u,w)\), of sup norm at most \(C b^\gamma\), such that
\[
                         \operatorname{ord}_p(a^u v^w)\le C b^\delta.       \tag{1}
\]
A primitive vector means \(\gcd(|u|,|w|)=1\) (vectors with one coordinate zero are allowed). In fact the proof does not need primitivity. Then the number of such actual distinct prime records with \(B<b\le2B\) satisfies
\[
                              O_{a,v,C}(B^{3\gamma+2\delta}).                \tag{2}
\]
This is uniform in M, the prime heights and the actual phase residues. To see it, enumerate all \(O(B^{2\gamma})\) nonzero vectors in the prescribed box, and all integers \(1\le t\le C(2B)^\delta\). Every p in (1) divides the numerator of
\[
                               (a^u v^w)^t-1 .
\]
Each numerator is nonzero by multiplicative independence, with log absolute size \(O_{a,v}(B^{\gamma+\delta})\) by fixed-base height bounds. Their nonzero product therefore has logarithmic magnitude \(O(B^{3\gamma+2\delta})\), proving (2) by counting its distinct prime divisors. The possible signs only multiply this count by a fixed constant. At any such prime, there is at most one actual core phase for the fixed shift and anchor.

The same bound controls a square-contact variant where the order in (1) is taken modulo \(p^2\) (for a prime actually owning a square), since reduction modulo p only decreases the order. In that variant every marker is divisible by \(p^2\); one could also count the repeated logarithmic mass instead of just the number of distinct primes. In particular no assumption about ordinary or native nonordinary depth is involved.

Here is a useful special case with no moving order parameter: if the shortest nonzero vector of \(\Lambda_p\) has sup norm at most \(C b^\gamma\), \(\gamma<1/3\), then take \(\delta=0\), \(t=1\) or apply the same marker enumeration directly to that vector. Thus all geometrically skewed original relation lattices with this short-vector threshold have a power-saving dyadic support count. This is stronger than merely requiring high residual index: the support-count conclusion is valid however large K is.

The old rank-one sparse-order argument for a fixed target [phase sparse-order wings](plus3-sparse-order-wings.md) uses just one direction; the present estimate permits all directions in a growing two-dimensional box and combines their heights and orders. The short-marker product is the standard rank-two collision argument (also used in [balanced labeled lifts](shifted-powers-balanced-labeled-lifts.md)); the point here is its uniform **compressed-rank** count for arbitrary h and its application simultaneously to full CRT void rows, including native squares.

### 2. Narrow directions, early and reverse actual phases

There are analogous savings for sparse direction sets. Suppose the admitted vectors in a rank dyad form a predetermined set of cardinality \(O(B^\xi)\) and sup norm \(O(B^\gamma)\), independent of the primes but possibly depending on the anchor and the dyad. If their orders are at most \(O(B^\delta)\), then the identical product argument gives \(O(B^{\xi+\gamma+2\delta})\) possible prime records. This also permits a set of pairs \(((u,w),t)\) of smaller cardinality by using the total log height of just these pairs. Whenever the exponent in the bound is less than 1, the simultaneous transfer below applies. For example, a rectangle \(|u|\le B^{\gamma_1},\ |w|\le B^{\gamma_2}\) gives exponent \(\gamma_1+\gamma_2+\max(\gamma_1,\gamma_2)+2\delta\).

For an actual tame phase, the least nonnegative **uncompressed** discrete logarithm \(l_p\in[0,d)\) defined by \(a^{l_p}\equiv v\bmod p\) exists. A phase-soluble relation is \((l_p,-1)\). Thus if \(l_p\le C b^\gamma,\ \gamma<1/2\), the count is \(O(B^{2\gamma})\) by the one-dimensional set of these exact marker directions, i.e. the previous criterion with \(\xi=\gamma,\delta=0\). The same bound holds if \(d-l_p\le C b^\gamma\), using negative exponents, or for the least reverse log \(l_p'\) with \(v^{l_p'}\equiv a\bmod p\) when it exists. (Existence of that reverse log holds when the two orders are equal, but is not assumed otherwise.) A genuinely sparse set of such early or reverse log values of dyadic counting exponent \(\sigma<1\) improves the count for log values at most \(C b^\gamma\) to \(O(B^{(1+\sigma)\gamma})\), using the count and the total height rather than all integers up to that bound. The condition is on the actual log class in the full order d, not on a formal CRT sample or a core residue whose multiplication by a large anchor M could change its height.

One may also use directly the logarithmic height product with a specified restriction on p. If all the counted primes satisfy \(\log p\gg B^\zeta\), the bound (2) and its sparse-direction counterpart gain \(B^{-\zeta}\), just by dividing the log budget by the minimum log prime. No such high-height condition is used in the basic results.

### 3. Actual simultaneous avoidance

On any of the anchors of the [finite-interval CRT void theorem](finite-interval-ac0-crt-void-transfer.md) with its §8 auxiliary-family transfer, including the ERH polynomial menu through \(b\le\exp((\log X)^\alpha)\) of §10, apply the appropriate dyadic count above. If its exponent is \(\rho<1\), then for any fixed \(0<\eta<1\) all these actual tame phases through
\[
                              b\le X^{(1-\eta)/\rho}                       \tag{3}
\]
can be removed on the very same actual rows (when \(\rho=0\), use any fixed positive \(\rho'<1\) as an upper exponent). In particular the horizon is superlinear in compressed rank if \(\eta<1-\rho\), with arbitrary index K and prime height. For an unconditioned ordinary or native square owner, a square hit necessarily gives the associated tame hit, so removing those tame phases clears the square contacts too.

To verify §8's hypotheses, the minimum b of any phase with \(p>P_0\) tends to infinity because \(b\gg\log p\); it need not be rough. The dyadic power-saving count implies total harmonic tail \(o(1)\) even after the uniform conditional LLL inflation \(b^{o(1)}\) of §8. Summing (2) to the cutoff (3) gives \(O(X^{1-\eta})\) records, so the joint actual-CRT error (5) is negligible relative to the retained CRT void. This argument does not require conditional mean decorrelation of these individual geometric shapes. It extends the already simultaneous ordinary and selected high-index phase menus on the same rows, rather than supplying only an unrelated positive-density family.

These exclusions are genuine extra support restrictions independent of the size of the residual index. They do not force every high-index prime to have a geometrically short relation in the ranges above. In particular, roughly balanced two-dimensional relation lattices with neither log direction sparse, and the actual high ordinary owners on large unhandled periods, remain outside this argument.
