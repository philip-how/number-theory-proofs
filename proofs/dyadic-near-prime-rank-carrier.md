# Near-prime ranks on abundant ordinary-safe exponents

*AI-assisted proof note for Erdős #1102. The first theorem is unconditional. The intermediate-cutoff supplement uses the checked \(31/32\) Dedekind zero-free strip. Neither removes large Wieferich owners of near-prime ranks.*

Fix \(1/2<a<1\) and \(0<\kappa<2a-1\). Set
\[
 t_q=\log\log q,\qquad \beta(t)=t^{-a},\qquad \eta(t)=e^{-t^\kappa}.
\]
There is a fixed set \(S\) of odd primes with relative counting density asymptotic to \(\beta(\log\log x)\) in every fixed-ratio prime interval at \(x\). For all sufficiently large \(X\), it gives
\[
 \gg \frac{X\beta(T)}{\log X}\exp(J_S(X)),\qquad
 T=\log\log X,\quad J_S(X)=\sum_{\substack{q\in S\\q\le X}}\frac1q
        \sim\frac{T^{1-a}}{1-a},
 \tag{1}
\]
squarefree odd exponents \(n\in(X/2,X]\) with these properties:

- There are no ordinary prime-square factors of \(2^{2^s n}-1\) or \(2^{2^s n}+1\) for **any** \(s\ge0\).
- Every divisor \(d>1\) of \(n\), with \(q=P^+(d)\), satisfies
  \[
                       d\le q^{1+\eta(t_q)}.
  \tag{2}
  \]
  Thus a Wieferich square factor with nontrivial odd order rank \(d\) must have a largest order prime this close to the whole odd rank. A repeated seed factor (odd rank one) is not affected. In any fixed color with a squarefree seed it does not arise.

The right side of (1) grows faster than \(X(\log\log X)^B/\log X\) for every fixed \(B\); imposing (2) is not merely restricting to bounded almost-prime order. The theorem does not exclude prime ranks.

## Thin the ordinary-safe alphabet

Start from the unconditional [prime-density-one ordinary-safe support](dyadic-ordinary-free-semigroups.md), which remains ordinary-safe in all colors by the same odd-order marker. Partition the primes into bands \((2^j,2^{j+1}]\). From the prime-density-one set retain an evenly spaced fraction \(\beta(\log\log 2^j)\) in the prime index, for example by differences of floors of that fraction times the index. Counts in subintervals differ from the desired fraction of the original counts by at most two per band. PNT and prime density one imply the stated fixed-ratio asymptotic, also uniformly as the lower endpoint tends to infinity. Partial summation gives the formula for \(J_S\), the local upper reciprocal mass \(O(\beta(t))\) on a unit interval of \(t\), and
\[
            \sum_{\substack{p\le e^{e^t}\\p\in S}}\frac{\log p}{p}
                         \ll \beta(t)e^t .
 \tag{3}
\]
For (3), the contribution from prime times below \(t/2\) is negligible, and the remaining time intervals have \(\beta\) comparable to \(\beta(t)\) and powers of \(e^t\) in geometric progression.

## A summable prefix test

Select primes in \(S\) independently with probability \(1/(p+1)\). Conditional on selection of \(q\) at time \(t\), split the earlier selected primes at \(t-h\), \(h=t^\kappa\). The chance that the recent subinterval \((t-h,t)\) contains even one selection is \(O(\beta(t)(1+h))\). The expected log product from the older range is \(O(\beta(t-h)e^{t-h})\) by (3); Markov shows its chance of exceeding \(\eta(t)\log q=e^{t-h}\) is \(O(\beta(t))\). Thus conditional probability of a bad prefix is \(O(\beta(t)(1+h))\). The sum of unconditional bad-pivot probabilities is finite, because
\[
                  \int^\infty \beta(t)^2(1+t^\kappa)\,dt<\infty.
\]
After dropping all selected primes up to a sufficiently large fixed threshold, the independent probability of no bad prefix is positive. More explicitly, avoid the small primes and intersect with avoidance of the bad tail, whose probability can be taken greater than \(1/2\). Both are decreasing events, so Harris gives a positive lower bound. A prefix bound on all selected primes bounds every subset of a prefix as well.

For these power laws the condition is sharp for the independent prefix model. At \(\kappa=2a-1\), take disjoint time intervals of width \(t^\kappa/4\), starting at times \(t\) tending to infinity. Two selections in any such interval violate (2) at the second pivot. The probability of two is \(\gg(\beta(t)t^\kappa)^2\), by the elementary squarefree pair sum (the individual means are tiny). Summing over the intervals is comparable to \(\int\beta(t)^2t^\kappa\,dt=\infty\). Independence proves infinitely many violations. Larger \(\kappa\) only strengthens the restriction.

## Transfer with one large prime

Take \(Y=X^{c\eta(T)}\) for fixed small \(c>0\). On squarefree \(m\) supported on \(S\cap[1,Y]\), normalize the weights \(1/m\); they give exactly the independent selection scheme. A positive fraction satisfies every prefix bound, uniformly after truncation, since removing coordinates preserves it. At the same time \(\mathbb E\log m\ll\beta(\log\log Y)\log Y\), so all but \(o(1)\) of the weight has \(\log m\le(\eta(T)/4)\log X\). Moreover \(\log\log Y=T-T^\kappa+O(1)\) and
\[
 J_S(X)-J_S(Y)\ll \beta(T)(1+T^\kappa)=o(1),
\]
because \(\kappa<2a-1<a\). Consequently the surviving total reciprocal weight is \(\gg\exp(J_S(X))\). Append a prime \(\ell\in S\cap(X/(2m),X/m]\). There are \(\gg\beta(T)X/(m\log X)\) choices, and \(\ell\) is uniquely the largest prime. At \(\ell\) the new prefix still satisfies (2), since \(\eta(t_\ell)\ge\eta(T)\), \(\log \ell\sim\log X\), and the entire old product has the stated small logarithmic size. This proves (1). Odd rank divisibility and LTE now give the conclusions for actual squares.

The method also works with other slowly varying rates. For example \(\beta(t)=t^{-1/2}(\log t)^{-b}\) and \(h=(\log t)^c\) work when \(2b>c+1\), with \(\eta=e^{-h}\). The same argument uses \(\int\beta^2(1+h)<\infty\), \(\beta(t-h)\asymp\beta(t)\), and \(\beta(t)h=o(1)\).

## Supplement: exclude an initial segment of actual primitive factors at every rank

Assume the same checked \(31/32\) fixed strip as in the [primitive rank sieve](dyadic-greedy-carrier-large-rank-cutoffs.md). Fix \(\epsilon>0\) and define \(\delta(t)=e^{-J_S(e^{e^t})}t^{-1-\epsilon}\) at large times. One may also require, for each fixed finite menu of \(L=2^e\), that every rank \(d>1\) of the exponents in (1) have **no** prime of exact order \(Ld\) through
\[
                      p\le Ld\exp(c\,\delta(t_q)\log d),\qquad q=P^+(d),
 \tag{4}
\]
where \(c>0\) is a fixed constant. The result uses the same order of lower bound (1). One may handle all colors with the common absolute cutoff \(p\le d\exp(c\sqrt{\delta(t_q)\log d})\) instead.

Here are details of the extra sieve. Write \(d=mq\), \(q\in(Y,2Y]\) prime, \(m\le Y^{o(1)}\) as permitted by (2). An actual factor has \(p=1+Lkmq\) with 2 a \(k\)-th power mod \(p\). For fixed \(m,k\), impose test divisors \(b\mid q\), coprime to \(2mk\), by complete splitting in \(\mathbb Q(\zeta_{Lmkb},2^{1/k})\). Just as in the linked proof the radical degree is at least \(k/2\), and the normalized logarithmic discriminant is \(O(\log(2Lmkb))\). At the test primes not dividing \(2mk\), the split density gains \(1/(\ell-1)\); sifting \(q\) to primes gives a Selberg denominator \(\gg \log Y\) divided by \(\prod_{\ell\mid 2mk,\ \ell>2}(\ell-1)/(\ell-2)\). With the main split count and the conversion from log weights, this bounds the candidates for each \(k\) by
\[
 \ll \frac{Y}{\log^2 Y}\cdot\frac{m}{\varphi(m)}
       \prod_{\ell\mid m,\ \ell>2}\frac{\ell-1}{\ell-2}
       \cdot\frac1{\varphi(k)}
       \prod_{\ell\mid k,\ \ell>2}\frac{\ell-1}{\ell-2}
\]
plus a summed power-saving error. To see that the latter is uniform, the elementary count is used at scale \(P\asymp LmkY\), and the level can be any sufficiently small fixed power of \(Y\). The \(31/32\) exponent leaves a fixed saving after the squared weights and \(k\)-sum, since \(m,k=Y^{o(1)}\). The same applies to the allowed \(L\)'s for the common absolute cutoff. The sum of the \(k\)-factor is \(O(\log(2K))\) for \(k\le K\) by its elementary Euler convolution. With \(F(m)=(m/\varphi(m))\prod_{\ell\mid m,\ell>2}(\ell-1)/(\ell-2)\), summing over \(k\) therefore gives \(O(YF(m)\delta(\log\log Y)/\log Y)\). For the absolute all-color cutoff, \(\sum_{2^e\le H}\log(2H/2^e)=O((\log(2H))^2)\) gives the same bound. In either case the exponential multiplier grows, so rounding and the power-saving error are harmless uniformly.

Call a squarefree supported rank bad if it obeys (2) but admits a factor in (4) (or its all-color variant). In the independent Euler model the probability of selecting all primes of \(mq\) is at most \(1/(mq)\). Summing possible bad ranks on the current \(q\)-band costs
\[
 \ll \frac{\delta(\log\log Y)}{\log Y}
     \sum_{\substack{m\le Y^{o(1)}\\m\text{ squarefree, supported}}}\frac{F(m)}m
 \ll \frac{\delta(\log\log Y)e^{J_S(Y)}}{\log Y}.
\]
The last bound uses \(F(\ell)=1+O(1/\ell)\) on odd primes. The dyadic band costs sum, by \(\int \delta(t)e^{J_S(e^{e^t})}\,dt<\infty\). Tail avoidance is decreasing, so it can be imposed on the small Euler part along with (2), still with positive probability by Harris after excluding a fixed finite set of small primes.

Finally, for bad ranks involving the appended prime write the old part as \(m'v\), with rank \(m'\ell\). Use the same prime count at \(Y\asymp X/(m'v)\), and sum over \(m',v\) with reciprocal factors \(F(m')/m'\) and \(1/v\). All Euler sums cost at most constant times \(e^{2J_S(X)}\); the resulting loss is \(O(X\delta(T)e^{2J_S(X)}/\log X)\). Relative to (1) this is \(O(T^{a-1-\epsilon})=o(1)\), so the desired abundance remains. The proof screens actual prime factors, not just possible tame orders. Large primitive squares in the remaining near-prime ranks are still open.
