# A sharp smooth-core threshold for sets of multiples

*AI-assisted proof note, December 2026. The threshold removes one class of possible Wieferich obstructions, not all such obstructions.*

For a squarefree integer \(m>1\), put \(q=P^+(m)\) and
\[
 T(q)=(\log q)\frac{\log^{(3)} q}{\log^{(4)}q},
\]
with iterated logarithms bounded below by one. For any fixed \(\epsilon>0\), the family of squarefree \(m\) with \(\log m\ge(1+\epsilon)T(q)\) has an avoidance set of **positive natural density**. The statement holds also after restricting both the \(m\)'s and the surviving integers to odd numbers. In fact the upper natural density covered by those with \(q\ge Y\) is \(O_\epsilon((\log\log Y)^{-c\epsilon})\) for all sufficiently large \(Y\), for an absolute \(c>0\) and \(0<\epsilon\le1\). Larger fixed \(\epsilon\) can use the bound for \(\epsilon=1\).

The coefficient is sharp for unrestricted families: for \(0<\epsilon<1\), all squarefree \(m>1\) satisfying \(\log m\ge(1-\epsilon)T(P^+(m))\) form a Behrend family, meaning that their multiples have natural density one. The same is true using odd cores only and restricting to odd integers. There are positive-density avoidance examples on the upper side with **divergent** reciprocal sum of the cores.

## Uniform upper estimate

Take independent Bernoulli variables \(X_\ell\) of mean \(1/\ell\) at primes \(\ell\). Write
\[
 S(y)=\frac1{\log y}\sum_{\ell\le y}(\log\ell)X_\ell .
\]
The same moment upper bound below holds if \(X_\ell\) is instead the indicator that \(\ell\) divides a uniformly chosen integer \(n\le X\), for every \(X\ge1\). In fact, expand the positive product for the exponential moment. Under integer sampling any simultaneous set of divisibilities by distinct primes in a finite set has probability at most the reciprocal of their product, exactly its probability in the independent model.

For \(\lambda\ge0\), convexity gives \(e^{\lambda x}-1\le x(e^\lambda-1)\) for \(x\in[0,1]\). Therefore
\[
 \log\mathbf E e^{\lambda S(y)}
   \le \sum_{\ell\le y}\frac{e^{\lambda\log\ell/\log y}-1}{\ell}
   \ll e^\lambda
\]
by \(\sum_{\ell\le y}\log\ell/\ell\ll\log y\). Taking \(\lambda=\log u\), one obtains \(\mathbf P(S(y)\ge u)\le\exp(-u\log u+O(u))\), uniformly in integer sampling and in the independent model.

Put \(y_i=\exp(b^i)\) with \(1<b<1+\epsilon/2\). If a core at largest prime \(y_i<q\le y_{i+1}\) divides the sampled integer (or all of its primes are selected in the independent model), then
\[
 S(y_{i+1})\ge \frac{1+\epsilon}{b}\,
                   \frac{\log^{(3)}y_i}{\log^{(4)}y_i}
          \sim \frac{1+\epsilon}{b}\frac{\log i}{\log\log i}.
\]
Here \(T\) is increasing for sufficiently large arguments. The exponent in the probability bound is at most \(-(1+c'\epsilon)\log i\) for all sufficiently large \(i\), for an absolute \(c'>0\). Summing from \(i\gg_\epsilon\log\log Y\) proves the claimed uniform tail. Conditioning on odd integers costs at most an asymptotic factor two in this bound; for the odd-prime model simply omit \(2\).

Only finitely many squarefree cores use primes at most a fixed \(Y\), so the tail bound uniformly transfers their finite CRT densities to a natural density. For positivity choose \(Y_0\) making the independent probability of any tail hit less than \(1/2\). Avoid all primes through \(Y_0\) to avoid the finite head. Both this event and avoidance of the tail are decreasing in the independent coordinates, so Harris's inequality gives an intersection of probability at least \(\tfrac12\prod_{\ell\le Y_0}(1-1/\ell)>0\). Finite CRT approximation and the uniform tail identify that positive probability with the natural density.

## Sharpness in the independent model

The preceding upper bound and the first Borel–Cantelli lemma give, almost surely,
\[
 \limsup_{y\to\infty}
     S(y)\frac{\log^{(4)}y}{\log^{(3)}y}\le1 .
\]
For the reverse, take fixed \(b>1\) and the disjoint windows \(y_i^{1/b}<\ell\le y_i\) with \(y_i=\exp(b^i)\). The sum of the Bernoulli means in each window tends to \(\log b>0\), and the largest mean is at most \(y_i^{-1/b}\). For \(k=\lfloor(1-\delta)\log i/\log\log i\rfloor\), the probability of selecting exactly \(k\) primes in a window is at least \(\exp(-k\log k+O_b(k))\). Indeed the probability of no selections is bounded below, and the elementary symmetric sum of the odds of selection is at least a fixed constant to the \(k\)-th power divided by \(2k!\): in the expansion of the \(k\)-th power of their sum, repeated primes contribute a negligible proportion, by the bound on the largest odd. These probabilities are nonsummable. The windows are independent, so the second Borel–Cantelli lemma gives infinitely many successes. Each selected prime contributes at least \(1/b\) to \(S(y_i)\); take \(b\downarrow1\) and \(\delta\downarrow0\) over countable choices. This proves that the limsup equals \(1\) almost surely.

For the lower-side family take the product of the selected primes up to a successful cutoff. Its largest prime is at most that cutoff, so by monotonicity of \(T\) the product belongs to the family. It follows that the independent avoidance probability is zero. The [Davenport–Erdős theorem](https://www.renyi.hu/~p_erdos/1936-04.pdf) identifies this probability with logarithmic density of the avoidance set; since the complementary multiples have lower natural density equal to their logarithmic density, they have natural density one. The argument uses only arbitrarily large prime windows and so is unchanged on odd coordinates.

To see the divergent-reciprocal example explicitly, choose \(b>2\) and in \((y_i^{1/2},y_i]\) take products of \(k_i=\lceil C\log i/\log\log i\rceil\) primes, for \(C>2(1+\epsilon)\). Multiply by any squarefree product of primes at most \(y_i^{1/2}\). All resulting cores lie on the upper side for large \(i\); their largest-prime windows are disjoint, and the small-prime harmonic product is \(\asymp\log y_i\) by Mertens. The reciprocal sum in a window is at least \(\exp(-k_i\log k_i+O(k_i))\log y_i\), which grows without bound. Their positive natural avoidance density nevertheless follows from the upper estimate.

## Application to the fixed \(+1\) problem

In the [uniform power sieve](fermat-uniform-power-ordinary-sieve.md), every Wieferich owner contributes a squarefree core \(m=\operatorname{rad}(\operatorname{oddpart}\operatorname{ord}_p(2))\). The cores on the upper side of the threshold can be discarded at a positive multiplicative density cost: by Harris, positivity for the remaining cores is equivalent to positivity after adding these smooth ones and the ordinary moduli. Thus the unresolved cores may be restricted, for large \(m\), to those with
\[
 P^+(m)\ge m^{\,\frac{1}{1+\epsilon}\frac{\log^{(4)}m}{\log^{(3)}m}}.
\]
Indeed \(\log^{(4)}x/\log^{(3)}x\) is eventually decreasing. From the uniform order tail, primes \(p\asymp X\) with \(m\le X^{1/2-\delta}\) number \(O_\eta(X^{1-\delta+\eta})\) for every fixed \(\delta,\eta>0\), since each such owner contributes at least \(1/(2X^{3/2-\delta})\) there. This separates a sparse low-radical class and the residual cores with a relatively large prime divisor. No positivity for the remaining Wieferich cores follows; in particular prime cores are not discarded by this theorem.

The same deletion can be applied to **every prime prefix** of a core, not only its whole product. If \(d_y=\prod_{\ell\mid m,\ \ell\le y}\ell>1\) has \(\log d_y\ge(1+\epsilon)T(y)\) at a sufficiently large \(y\), then \(T(P^+(d_y))\le T(y)\), so \(d_y\) belongs to the excluded upper-side family. Any multiple of \(m\) is a multiple of \(d_y\). Thus, after the same positive-density restriction, only cores that pass the size test at every prime prefix can remain. This removes some cores whose largest prime alone would not trigger the whole-core test.

There is also an elementary discard at the opposite extreme, where a core prime is very close to the owner size. For fixed \(\epsilon>0\), the odd primes \(q\) for which there exists a prime \(p\) with
\[
 q\mid p-1,\qquad (p-1)/q\le \frac{\log p}{(\log\log p)^{1+\epsilon}}
\]
have a convergent reciprocal sum, regardless of the Wieferich condition. To prove this, take \(P<p\le2P\), \(p=mq+1\), and \(m\le M\ll \log P/(\log\log P)^{1+\epsilon}\). The [two-linear upper sieve](https://www.ford126.web.illinois.edu/wwwpapers/HR_shift.pdf) bounds the number for each \(m\) by \(O((m/\varphi(m))(P/m)/\log^2 P)\), uniformly for this small multiplier, since \(q\asymp P/m\). Give each incidence weight \(1/q\ll m/P\). Then the total in the block is \(O(M/\log^2 P)\), as \(\sum_{m\le M}m/\varphi(m)\ll M\). These block bounds are summable. Hence all cores containing a prime \(q\) in this set can be removed at positive density cost by avoiding those primes altogether; for the largest core prime, this gives a complementary exclusion to the smooth-prefix criterion. Neither restriction covers general prime cores.
