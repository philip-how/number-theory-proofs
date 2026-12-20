# The law of square failures in growing factorial windows at prime parameters

*AI-assisted proof note. The result compares actual integer windows at sampled prime shifts. The shift varies with the sampling interval and no assertion is made about infinitely many rows for one fixed shift.*

Put \(\theta_0=1/5-2/90935\). Fix \(1<\beta<1/\theta_0\) and a positive even integer \(B\). Sample \(q\) uniformly from the primes in \((X,2X]\), and let \(2\le n\le H\), where \(H!\le X^\beta\). We use either of two conditions:

- **Squarefree base:** \(Bq-1\) and \(Bq+1\) are squarefree.
- **Rough base:** the same condition, and no prime \(p\le Y\) divides \((Bq-1)(Bq+1)\), where \(2H\le Y\le\exp((\log X)^{1/3})\). For this version assume \(6\mid B\).

For each sign and each row, record the smallest prime whose square divides \(Bq+n!\pm1\), or zero if there is none. The **entire vector** of these labels, conditionally on the chosen base condition, has total variation distance \(o(1)\) from the following independent-prime model:

- Use independent uniform unit residues \(Q_p\bmod p^2\).
- At every prime reject residues with \(BQ_p\equiv\pm1\bmod p^2\). For the rough base also reject \(BQ_p\equiv\pm1\bmod p\) when \(p\le Y\). Sample uniformly from the remaining local residues.
- Define the same smallest-owner labels using \(p^2\mid BQ_p+n!\pm1\).

The total variation statement includes the locations, signs and first owners of the failing rows. It is not a claim of independence of the rows. If \(H\to\infty\), the number \(D_H\) of rows on which at least one sign fails has conditional expectation
\[
 \mathbb E D_H=
 \begin{cases}
  4\log\log H+C_{B,0}+o(1), &\text{squarefree base},\\
  2\log\log H+C_{B,1}+o(1), &\text{rough base}.
 \end{cases}
\]
The constants are given by convergent sums below. In particular \(D_H/(1+\log\log H)\) is bounded in probability. The different coefficients reflect genuine owners in \(p\le n<2p\): they contribute to the first law and are absent in the second. For fixed \(H\) the expected count instead tends to the exact model expectation at that \(H\).

The probability of the conditioning event itself is asymptotic to the product of its reduced-residue fractions. The squarefree-base product is a positive constant. For the rough base the product is
\[
 \prod_{\substack{p\le Y\\p\nmid B}}\left(1-\frac2{p-1}\right)
 \prod_{\substack{p>Y\\p\nmid B}}\left(1-\frac2{p(p-1)}\right)
 \asymp_B (\log Y)^{-2}.
\]
All asymptotics are as \(X\to\infty\), uniformly for the stated horizons.

## 1. Removing large primes without requiring a short-interval theorem in progressions

Write \(L=\log X\), \(R=\exp(L^{1/3})\) and \(P=\exp(L/(100k_0))\), where \(k_0=\lceil10\log L\rceil\). We have \(H=O_\beta(L/\log L)\). For any one of the signed expressions, including the two base expressions, the probability of a square owner \(R<p\le P\) is \(O_B(1/(R\log R))\). Indeed \(p\nmid B\) for large \(X\), and Brun–Titchmarsh for a reduced class modulo \(p^2\) in an interval of length \(X\) is \(O(X/(p^2\log X))\). A non-reduced class contributes no \(q\in(X,2X]\) at these moduli. Divide by the number of sampled primes and sum \(p^{-2}\).

For larger owners we only need the event that an expression survives all checks up to \(P\), but is not squarefree. For an interval of **all integers** of length \(BX+O(1)\) ranging from \(\gg_B X\) to \(O_B(X^\beta)\), the count avoiding all squares with primes at most \(P\) is its length times \(\prod_{p\le P}(1-p^{-2})\) with error \(O_B(XL^{-100})\). An odd and even Bonferroni truncation at orders \(k_0+O(1)\) proves this: intersections have count length/\(d^2+O(1)\); there are at most \((1+P)^{k_0+O(1)}=X^{1/100+o(1)}\) such terms, and the tails of their product main terms are bounded using \((\sum_p p^{-2})^k/k!\). The actual squarefree count is its length times \(6/\pi^2\) with power-saving error by [Mayank Pandey, Theorem 1.1](https://arxiv.org/abs/2608.06682). To apply his specified length, fix \(\theta>\theta_0\) in the theorem's range with \(\beta\theta<1\), and subdivide into successive intervals of length \(t^\theta\) starting at the current endpoint \(t\); rounding costs \(O(1)\) per interval and the final fragment is \(O_B(X^{\beta\theta})\). The sum of relative errors is power-small since \(t\gg_B X\). Subtract the two counts, using that actual squarefree integers are a subset of the sifted integers. The sampled prime parameters causing the event inject into these exceptional integers, so division by \(\#\{X<q\le2X\}\) costs only a factor \(O(\log X)\) relative to integer sampling.

Over all expressions, the probability that truncation at \(R\) changes a smallest-prime label or a base flag is therefore \(O_{B,\beta}(L^{-90})\). For the product model the same conclusion follows directly by summing \(O(1/p^2)\) per expression beyond \(R\). All the roughness tests already lie below \(R\). Using the smallest rather than all owners matters here: a new large owner cannot change a nonzero label from a smaller prime.

## 2. Sparse local records, including the effect of an exceptional character

For each \(p\le R\), retain its unit residue if it flags any base condition or any signed row, and otherwise store one symbol called unmarked. Under the independent unconditioned model let the probability of a mark be \(v_p\). For \(p\nmid B\), at most \(O(\min(H,p)+1)\) residues are marked by base-square or row tests, since \(p^2\mid n!\) for \(n\ge2p\); the added rough rule costs at most \(2p\) residues and is used only when \(p\le Y\). The fixed primes dividing \(B\) are harmless. Thus \(v_p=O_B(1/p)\) and \(\lambda=\sum_{p\le R}v_p=O_B(1+\log\log R)\).

Use the classical prime number theorem in progressions with its possible real-zero term, in the uniform range \(m\le\exp(c\sqrt L)\); see [Montgomery–Vaughan, §11.3](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf). Landau–Page gives at most one relevant primitive real conductor. Let \(r\) be its largest prime factor, if it exists. The standard lower bound \(r\gg\log\log X\) is explained in [Maynard, proof of Theorem 3.5](https://doi.org/10.1112/S0010437X16007296). Drop its coordinate if \(r\le R\). No modulus made from the remaining primes now carries the exceptional term.

Here are details of the joint comparison after dropping \(r\). For any at most \(K+1\) specified nonzero marks, with \(K\) a sufficiently large constant times \(\log L\), the corresponding intersections are progression counts at moduli at most \(R^{2(K+1)}=\exp(o(\sqrt L))\). Their main terms are the independent model probabilities, multiplied by the ordinary prime count before normalization. The absolute normalized progression errors are \(\exp(-c'\sqrt L)\); the number of specified cylinders, counting also choices of signs of inclusion–exclusion, is \(R^{O(K)}\), so the summed cost is exponentially small in \(\sqrt L\). To recover an exact marked pattern with specified nonzero set \(S\), \(|S|\le K\), use inclusion–exclusion for all other coordinates up to total order \(K\). The absolute remainder is at most the sum of intersections on \(K+1\) marked coordinates containing \(S\). Summing over all such exact patterns incurs at most a factor \(2^{K+1}\) times the \((K+1)\)-st factorial moment \(\mathbb E\binom{N}{K+1}\) of the number \(N\) of marks. In the model it is at most \(\lambda^{K+1}/(K+1)!\), and the summed progression errors above give the same bound up to negligible error for actual primes. The mass on more than \(K\) marks is at most the same moment. Increasing the constant in \(K\) makes the resulting total variation error \(O(L^{-60})\).

Write \(A'\) for the conjunction of all chosen truncated base restrictions excluding \(r\), and \(P'\) for its product probability. These restrictions exclude \(O(1/p)\) of unit residues at each prime, and their displayed products give \(P'\gg_B L^{-2/3}\). Conditioning the preceding total variation bound on \(A'\) still gives a power of \(L\) saving.

We also need a **relative** estimate for restoring the dropped coordinate, since the rough-base condition may be rare. For an event at \(r\), and optionally an event at one other prime \(p\) together with the admissibility restriction at \(p\), impose the remaining factors of \(A'\) via an even upper Bonferroni polynomial. For \(Z\) failed restrictions this is \(\sum_{j=0}^k(-1)^j\binom Zj\) with even \(k\) of the above size. It is nonnegative and majorizes \(1_{Z=0}\). In the progression calculation the main term, on units of a common multiple of the moduli and the exceptional conductor, is the average with weight \(1-\tau\chi_*\), where
\[
 \tau=\frac{\int_X^{2X} t^{\beta_*-1}\,dt/\log t}{\int_X^{2X}dt/\log t}\in[0,1].
\]
Indeed averaging the primitive character \(\chi_*\) over a residue class kills it unless the conductor divides that modulus. This weight is between zero and two. By nonnegativity, the weighted upper bound is at most twice the ordinary independent-model upper bound. The latter is \((1+O(L^{-60}))P'\) times the specified probability at \(r\) and, if present, the specified conditional probability at \(p\). The Bonferroni tail has this *same local probability factor* by independence; the additional absolute progression error is \(\exp(-c''\sqrt L)\), summable even over \(O(HR)\) choices. Dividing by the actual prime count introduces only a negligible factor.

In particular, given \(A'\) the probability of a mark at \(r\) is \(O_B(1/r)+o(1)\), for both actual primes and the model. Restoring the omitted base condition changes the conditioning probability by a relative \(o(1)\), and restoring the labels changes conditional total variation by \(o(1)\). If \(r>R\) or none exists, no restoration is needed. Combining this with §1 proves the joint law and the conditioning probabilities.

## 3. The first moment, including the contribution of the omitted prime

Total variation \(o(1)\) alone is not sufficient for expectations of a count bounded by the growing \(H\). Before conditioning on the squarefree base count only owners with \(p>n/2\), and before conditioning on the rough base count only owners with \(p>n\). These are the true counts on the respective admissible events: in the first case \(p^2\mid n!\) for every excluded small prime; in the second case every excluded small prime divides \(n!\) and is forbidden to divide either base value. The truncation error of §1 times \(H\), even after dividing by the base probability, is \(o(1)\). The same is true of the \(O(L^{-60})\) comparison after dropping \(r\).

For the omitted prime, its active row events affect the conditional expected count by \(O_B(\min(H,2r)/r^2)+o(1)=o(1)\), using §2 on each row (eventually \(r\nmid B\)). The probability of the dropped base restriction failing is \(O(1/r)\) given \(A'\). To bound the lost first moment, majorize other active row counts by the sum of their individual prime-row events and use the two-prime version of §2. Conditional on \(A'\), their model total is \(O_B(1+\log\log H)\): outside the fixed primes dividing \(B\) and the finite small primes, there are at most two relevant classes per row and at most \(\min(H,2p)\) active rows per prime. Thus the first-moment loss and the renormalization cost are \(O_B((1+\log\log H)/r)+o(1)=o(1)\), since \(r\gg\log\log X\). This proves equality to the corresponding model expectation up to \(o(1)\), not just comparison in distribution.

## 4. Compute the model expectation

For the squarefree base use its fixed local condition at every prime. For the rough base define a fixed product model excluding \(BQ_p\equiv\pm1\bmod p\) at every prime; this means specifying independent local laws, not conditioning on one event of positive probability on infinitely many primes. The horizon-dependent rough model differs from it only at \(p>Y\); the sum of the row-event probabilities there, in either model, is \(O_B(H\sum_{p>Y}p^{-2})=O_B(1/\log H)\). This change costs \(o(1)\) for the expectation.

Let \(a_{n,p}\) be the probability of either sign having a square owner at \(p\) in the appropriate fixed product model, and \(s_p=\sum_{n\ge2}a_{n,p}\). For \(p\nmid 2B\) sufficiently large, the high strip \(2\le n<p\) has two candidate residues per row, except when one is not a unit or violates the base condition. Such losses require \(n!\equiv\pm1\) or \(\pm2\bmod p\). For each fixed target the number of contacts below \(p\) is \(O(p^{2/3})\): two successive hits at gap \(h\) give \(\prod_{j=1}^{h}(n+j)-1\equiv0\bmod p\), so gaps at most \(T\) contribute at most \(\sum_{h\le T}h\) starts and larger gaps at most \(p/T\). Take \(T\asymp p^{1/3}\). The candidate count in the high strip is therefore \(2p+O(p^{2/3})\).

For the squarefree base, in \(p\le n<2p\) both candidates are admissible units: \(n!\) is a nonzero multiple of \(p\) modulo \(p^2\). These rows contribute another \(2p\) candidates, and all rows \(n\ge2p\) have none. For the rough base every row \(n\ge p\) has none. The local denominator in either model is \(p^2+O(p)\), so \(s_p=g/p+O_B(p^{-4/3})\), where \(g=4\) or \(g=2\) respectively. At the finitely many primes dividing \(2B\) the local probability definition suffices. The difference between the double sum over \(n\le H\) and \(\sum_{p\le H}s_p\) is \(O_B(1/\log H)\): only the boundary band \((H/2,H]\) and the tail \(p>H\) can cause a difference.

For each row the events at distinct primes are independent in the conditioned model, and their summed probability is \(O_B(1/(n\log(2n)))\) for large \(n\), by \(p>n/2\). The difference between their sum and their union probability is at most the sum of pairwise products and is summable over the rows. With \(M_{\mathbb P}=\lim_{u\to\infty}(\sum_{p\le u}1/p-\log\log u)\), one explicit formula is
\[
 C_{B,j}=gM_{\mathbb P}+
 \sum_p(s_p-g/p)
 -\sum_{n\ge2}\left[\sum_p a_{n,p}-1+\prod_p(1-a_{n,p})\right],
\]
with both series absolutely convergent. This completes the first-moment calculation. In both regimes the parameter must still be sampled from a growing interval; neither law implies eventual squarefreeness or squarefree infinitude at a fixed positive translate.
