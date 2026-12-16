# Squarefree odd orders and ordinary squares on dyadic prime ranks

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

For an odd prime \(p\), write \(\operatorname{ord}_p(2)=2^{e(p)}d(p)\) with \(d(p)\) odd. For each fixed \(e\ge1\), a positive natural relative density of all primes have \(e(p)=e\), squarefree \(d(p)\), and the following property: the number \(2^{2^{e-1}d(p)}+1\) has **no square divisor from a base-2 non-Wieferich prime**. This includes square divisors of every size in that class. It does not exclude Wieferich squares, including a square of \(p\) itself if \(p\) is Wieferich.

A separate application of the published determinant inequality gives positive lower relative density of **non-Wieferich primes** with squarefree \(d(p)\) and \(e(p)\in\{1,2,3\}\). These two density statements are not claimed to hold on the same set of primes.

## Distribution of the rank

Let \(V_\ell=v_\ell(\operatorname{ord}_p(2))\), for an odd prime \(\ell\). Its limiting law is
\[
 \Pr(V_\ell\ge j)=\frac{\ell^{2-j}}{\ell^2-1}\quad(j\ge1).
\]
Conditional on \(a=v_\ell(p-1)\ge j\), this event means that 2 is not an \(\ell^{a-j+1}\)-th power mod \(p\). The density of exact \(a\) is \(\ell^{-a}\), and the omitted proportion in that layer is \(\ell^{-(a-j+1)}\). Summing \(\ell^{-a}(1-\ell^{-(a-j+1)})\) proves the formula.

For distinct odd \(\ell\) these laws are independent, jointly with the dyadic law. To see this, first prescribe finitely many exact values of \(v_\ell(p-1)\) and \(v_2(p-1)\). In the common cyclotomic field containing the next levels and \(\zeta_8\), the valuation of 2 at primes over 2 is a power of two, so the \(\ell\)-radical Kummer extension has the full odd prime-power degree. At 2 the radical degree for a \(2^k\)-th root of 2 is \(2^{k-1}\) for \(k\ge1\): 2 is a square but not a fourth power in this abelian field. Indeed an abelian field cannot contain the nonnormal field \(\mathbb Q(2^{1/4})\); since it contains the fourth roots of unity, any fourth root would give the positive real one. The degrees are coprime, so the radical tests are independent in each permitted cyclotomic Frobenius fiber. More explicitly, for a test with \(k\le v_\ell(p-1)\), the Frobenius fiber fixes the \(\ell^k\)-th roots of unity, and a proportion \(1/\ell^k\) of its elements fixes one, hence all, of the \(\ell^k\)-th roots of 2. The dyadic fraction is \(1/2^{k-1}\) in the layers \(v_2(p-1)\ge3\); where \(v_2(p-1)=1,2\), the quadratic residue law of 2 gives the result directly. Use Chebotarev for finitely many bounded layers and then the prime number theorem in each fixed progression to let the layer cutoffs tend to infinity. The cyclotomic exact-layer weights factor by the Chinese remainder theorem.

Writing \(a=v_2(p-1)\), the layers \(a=1,2\) give \(e=0,1\) each with density \(1/4\) from \(p\equiv7,3\bmod8\), and \(e=2\) with density \(1/4\) from \(p\equiv5\bmod8\). For \(a\ge3\) the density of exact \(a\) is \(2^{-a}\), and the conditional chance that \(a-e\ge k\) is \(2^{1-k}\) for \(1\le k\le a\). Summation gives
\[
 \Pr(e=0)=\Pr(e=1)=7/24,\qquad
 \Pr(e=2)=1/3,\qquad
 \Pr(e=j)=\frac{2^{-j}}3\quad(j\ge3).
\]

The squarefree condition on the odd part passes to the infinite product. The discarded primes for \(\ell>Y\) lie in \(p\equiv1\bmod\ell^2\). For \(\ell\le X^{1/4}\), Brun–Titchmarsh gives a total \(O((X/\log X)\sum_{\ell>Y}1/\phi(\ell^2))\). For larger \(\ell\) the integer count is at most \(X\sum_{\ell>X^{1/4}}\ell^{-2}=O(X^{3/4})\). Thus the natural density of squarefree odd part, independent of any fixed dyadic condition, is
\[
 C=\prod_{\ell\ \mathrm{odd\ prime}}\left(1-\frac1{\ell^2-1}\right).
\]

## Ordinary squares at the actual primitive exponent

Fix \(e\). For an ordinary (non-Wieferich) prime \(r\) with \(e(r)=e\), lifting the exponent gives
\[
 r^2\mid 2^{2^{e-1}d}+1
 \quad\Longleftrightarrow\quad r\,d(r)\mid d
 \qquad (d\text{ odd}).
\]
Indeed divisibility by \(r\) requires \(d(r)\mid d\), the primitive factor has \(r\)-adic valuation one, and the new valuation is \(1+v_r(d/d(r))\). An odd prime of another dyadic color gives no hit, and the values are odd. Accordingly impose \(r d(r)\nmid d(p)\) for every ordinary \(r\) of color \(e\), in addition to \(\ell^2\nmid d(p)\) for all odd \(\ell\).

The conditions can be imposed in the limiting order law without losing all the density. Every condition is a decreasing event in independent coordinates \(V_\ell\). For finitely many conditions their intersection has probability at least the product of their individual probabilities. This is the positive-association inequality for product measures: for one variable it follows by multiplying differences of two functions monotone in the same direction and taking the expectation over independent copies; induction conditions on one coordinate, and then iterates over the events. The chance that a given odd integer \(q\) divides \(d(p)\) is at most \(1/\phi(q)\), by the displayed valuation formula and independence. Each forbidden probability is strictly below one.

For convergence, for \(P<r\le2P\) of color \(e\) the number with \(d(r)\le T\) is \(O_e(T^2/\log P)\), since each divides \(\prod_{1\le d\le T}(2^{2^{e-1}d}+1)\). Splitting at \(\sqrt P\), summing smaller values in dyadic bins and using \(O(P/\log P)\) primes above the split gives \(\sum_{P<r\le2P,e(r)=e}1/d(r)\ll_e \sqrt P/\log P\). In particular \(\sum_{r:e(r)=e}1/\phi(r d(r))\) converges, using \(q/\phi(q)\ll\log\log(3q)\). The independent-coordinate product lower bound is therefore positive.

To see that its limiting probability is indeed a natural prime density, discard \(r>Y\). The primes \(p\le X\) that can be lost lie in \(p\equiv1\bmod r d(r)\). For \(Y<r\le X^{1/3}\), \(r d(r)\le X^{2/3}\), so Brun–Titchmarsh bounds the error by \(O((X/\log X)\sum_{r>Y,e(r)=e}1/\phi(r d(r)))\). For \(r>X^{1/3}\) the integer count is at most \(X\sum_{r>X^{1/3},e(r)=e}1/(r d(r))\ll_e X^{5/6}\) by the same dyadic estimate. Together with the squarefree-odd-part tail above, this justifies the infinite limit. A fixed \(d(p)\) is realized by only finitely many primes, since they divide one fixed integer. Thus these positive-density sets supply infinitely many distinct primitive exponents of each fixed color.

For comparison, let \(W_e\) be the set of **distinct** odd ranks of base-2 Wieferich primes with color \(e\). If the seed \(2^{2^{e-1}}+1\) is squarefree and
\[
 \sum_{d\in W_e}\frac{\log(2d)}{\phi(d)}<\infty,
\]
the same argument conditionally gives positive relative density with **whole** squarefreeness. Add \(d\nmid d(p)\) for \(d\in W_e\). The seed condition excludes \(d=1\); a Wieferich witness occurs whenever its rank divides the exponent's odd part. For the finite-prime tail, apply Brun–Titchmarsh to \(Y<d\le X^{1/2}\), and bound the remaining integer count by \(X\sum_{d>X^{1/2}}1/d=o(X/\log X)\) from the assumed logarithmic moment. The summability is not known.

## Transfer of the non-Wieferich determinant to squarefree ranks

The [weighted determinant inequality](non-wieferich-density-asymmetric.md) in its normalized scale can be written
\[
 \sum_{p\ {\rm ordinary}} v(p/x)\log p\ge(\lambda+o(1))x,
 \qquad \mu=\int_0^1 v(t)\,dt,
 \qquad 1-\lambda/\mu<0.52683,
\]
where \(v\) is the piecewise linear function in the [five-scale certificate](non-wieferich-density-tail-certificate.md). Here \(\lambda=\Delta_\alpha/(12m^2)\), \(\mu=(2807/704-19/448)/(12m^2)\), and \(m=15/16\). Integer rounding of the earlier determinant size costs \(o(x)\). For a prime set \(T\) of natural relative density \(t\), the weighted prime number theorem subtracts the complement's maximum \((1-t)\mu x\). If \(t>0.52683\), this gives a positive lower relative density of ordinary primes in \(T\), since \(v\) is bounded and supported in \([0,1]\).

The finite product for odd primes through 257, multiplied by \(1-1/516\), exceeds \(0.794988\). The multiplier is a lower bound for the omitted product: over **all** odd \(k\ge259\), \(\sum 1/(k^2-1)=1/516\), by telescoping. Hence \(t=(2/3)C>0.52999\) for squarefree \(d\) and \(e\in\{1,2,3\}\); for squarefree \(d\) and any positive \(e\), \(t=(17/24)C>0.56311\). This proves the separate non-Wieferich assertion.

One can also obtain a stronger logarithmic density bound directly. Integrate the inequality restricted to \(T\) against \(dx/(x^2\log x)\) from a fixed large constant to \(X\). On substituting \(z=p/x\) in each prime's contribution, it is at most \((1/p)\int_0^1 v(z)\,dz\), because \(\log p/\log(p/z)\le1\). Consequently
\[
 \liminf_{X\to\infty}\frac{\sum_{p\le X,\ p\in T,\ p\ {\rm ordinary}}1/p}{\log\log X}
 \ge \lambda/\mu-(1-t).
\]
For the first three colors with squarefree odd rank this exceeds \(0.00316\); for any positive color with squarefree odd rank it exceeds \(0.03628\). The same argument without rank restriction gives a lower relative logarithmic density greater than \(0.47317\) for ordinary primes overall. These are transfers of prime distribution, not exclusions of the unresolved Wieferich rank covers.
