# Near-quadratic exclusion for square witnesses with smooth residual index

*AI-assisted proof note. The polynomial-height estimates use Dedekind GRH; the logarithmic-height results near the end are unconditional. This excludes a specified class of actual square divisors, not unrestricted square divisors or fixed-shift squarefreeness.*

Put \(t_p=\operatorname{ord}_p(2)\) and \(k_p=(p-1)/t_p\) for \(p\ge5\). The \(y\)-smooth part of \(k_p\) is the product of its full prime-power factors with prime at most \(y\). It is a part of the **index**, not of the order. Other factors of \(k_p\) are unrestricted.

## Polynomial ranges

Fix \(A,\delta>0\) and \(\beta>1\). Put
\[
 y=(\log X)^A,\quad D=X^\delta,\quad
 \sigma=\max(0,1-1/A),\quad
 b=\max\{\beta-(3-\sigma)\delta,\ \beta/2+\sigma\delta\}.
\]
If \(b<1\), then all but \(o(X/\log X)\) integers \(n\le X\) have no base-2 ordinary witness
\[
 X<p\le X^\beta,\qquad p^2\mid 2^n+3,
 \qquad \text{the \(y\)-smooth part of \(k_p\) is at least \(D\)}.
\]
In particular this holds on a relative-density-one set of prime exponents. For \(A\le1\), every \(\beta<2\) is allowed with \(\delta>(\beta-1)/3\). In general, admissible \(\delta\) exist for \(\beta<6/(3+\sigma)\).

In this same class, for any fixed \(\tau>b\), the same density-one exclusion applies to **prime factors, not only squares**, if \(t_p\ge X^\tau\). Thus it also excludes common-Wieferich squares in that large-order branch.

## Proof

Let \(\mathcal H\) be the \(y\)-smooth integers in \([D,Dy]\). Multiplying the prime factors of the smooth part one by one, stopping at the first product at least \(D\), supplies an \(h\in\mathcal H\) dividing \(k_p\). This does not impose any bound or smoothness on \(k_p/h\).

If \(p\mid 2^n+3\), then \(-3\in\langle 2\bmod p\rangle\). Since \(h\mid k_p\), both \(2\) and \(-3\) are \(h\)-th powers modulo \(p\), and \(p\equiv1\bmod h\). Hence \(p\) splits completely in
\[
 K_h=\mathbb Q(\zeta_h,2^{1/h},(-3)^{1/h}).
\]
The [mixed Kummer degree calculation](plus-three-mixed-index-period-summability.md) gives \([K_h:\mathbb Q]\gg h^2\varphi(h)\) and \(\log\operatorname{rd}(K_h)\ll\log(2h)\). Use the [smoothed Grenié–Molteni prime-ideal theorem](https://arxiv.org/abs/1312.4465), Theorem 1.1, at \(3P\). Each split rational prime in \([P,2P]\) supplies \([K_h:\mathbb Q]\) degree-one prime ideals, each contributing at least \(P\log P\) to \(\psi^{(1)}_{K_h}(3P)\). The remaining terms are nonnegative. The main term is \(O(P^2)\) and the error is \(O(P^{3/2}(\log|\Delta_{K_h}|+[K_h:\mathbb Q])+[K_h:\mathbb Q]P\log P)\). With the root discriminant bound this gives, uniformly for \(h\) bounded by a fixed power of \(P\),
\[
 \#\{P\le p\le 2P:\ p\text{ splits in }K_h\}
 \ll \frac{P}{h^2\varphi(h)\log P}+\sqrt P.
\]
This is the same splitting mechanism as in the [unrestricted-index and exact-band estimates](plus-three-high-residual-index-exclusions.md), with a smoothed error bound. The main change is summing over a sparse divisor menu instead of all indices in a band.

For every fixed \(u\in(\sigma,1)\), Rankin's bound gives
\[
 |\mathcal H|\le (Dy)^u\prod_{\ell\le y,\ \ell\ \mathrm{prime}}(1-\ell^{-u})^{-1}
 \le X^{u\delta+o(1)}.
\]
Indeed the logarithm of the product is \(O_u(1+y^{1-u})=o(\log X)\). Thus \(|\mathcal H|\le X^{\sigma\delta+\eta}\) for any fixed \(\eta>0\) and all sufficiently large \(X\). Also \(h^2\varphi(h)\ge X^{3\delta-o(1)}\) throughout this menu. Sum the splitting bounds over \(\mathcal H\) and over dyadic blocks with \(X<p\le X^\beta\). The total number of primes is \(O_\eta(X^{b+\eta})\), for every \(\eta>0\).

For an ordinary \(p\), the period of the square-hit phase is \(pt_p>X\); each prime gives at most one row \(n\le X\). This proves the ordinary assertion. Independently, all first-level hits for a supporting \(p\) lie in a single class modulo \(t_p\), so the number of rows for \(t_p\ge X^\tau\) is at most \(1+X^{1-\tau}\) per prime. Choose \(\eta\) so that \(b+\eta<\min(1,\tau)\). This proves the first-level assertion. The same proof works with \(2^n-3\) by using \(3\) in place of \(-3\).

## Endpoints closer to a quadratic prime cutoff

One may take \(D=X^{1/3}\) throughout. The argument also allows the smaller stated thresholds.

* **A fixed prime alphabet.** Suppose the part of \(k_p\) supported on a fixed nonempty set of \(s\) primes is at least \(D=X^{1/3}/(\log X)^{(s+1)/3}\). The same greedy argument gives a divisor in \([D,MD]\), with \(M\) the largest prime in the set. This menu has \(O((\log X)^{s-1})\) elements: after fixing the first \(s-1\) exponents, the last exponent is in an interval of bounded length. Also \(h/\varphi(h)\) is bounded. For \(X<p\le Y\le X^2\), summing over dyadic \(P\) yields
\[
 O\!\left(\frac{Y}{X}(\log X)^{2s-1}+\sqrt{Y}(\log X)^{s-1}\right)
\]
possible supporting primes. It is \(o(X/\log X)\) for \(Y=o(X^2/(\log X)^{2s})\). This includes the case of one prescribed prime, with \(Y=o(X^2/\log^4 X)\).

* **The primes up to \(\log X\).** Put \(S=\log X\,\log_3 X/\log_2 X\), where subscripts denote iterated natural logs, and take \(D=X^{1/3}\exp(-S/9)\). Take \(y=\log X\) and \(u=\log_3 X/\log_2 X\) in Rankin's inequality. The log of its Euler product is \(o(S)\): primes at most \(\sqrt y\) contribute \(O(\sqrt y\log\log y)\), and primes above \(\sqrt y\) contribute \(O(y/(\log y)^{3/2})\) by the prime number theorem. It follows that \(|\mathcal H|\le\exp((1/3+o(1))S)\). Furthermore \(h^2\varphi(h)\gg X\exp(-S/3)/\log\log X\). Setting
\[
 Y=X^2\exp(-(2/3+\epsilon)S)
\]
for any fixed \(\epsilon>0\), the summed main and error terms are respectively at most \(X\exp(-(\epsilon+o(1))S)\) and \(X\exp(-(\epsilon/2+o(1))S)\), with powers of \(\log X\) absorbed in \(o(S)\).

* **The primes up to \((\log X)^A\), for \(0<A<1\).** Keep \(D=X^{1/3}\), and write \(L=\log X\). Every candidate in \([D,D L^A]\) is specified by \(K=\pi(L^A)\) nonnegative prime exponents summing to at most \(R=O(L)\). The bound \(\binom{K+R}{K}\le(e(K+R)/K)^K\) and the prime number theorem give a menu of size at most \(\exp(((1-A)/A+o(1))L^A)\). Its summed splitting estimate is \(o(X/\log X)\) for \(Y=X^2\exp(-(2(1-A)/A+\epsilon)L^A)\), for each fixed \(\epsilon>0\).

These endpoints exclude actual ordinary square hits outside \(o(X/\log X)\) rows. They also exclude actual first-power factors, regardless of their square behavior, in the same menu if \(t_p\ge X\), when each prime hits at most two rows. On prime exponents \(n\), they also exclude actual first-power factors in the nonunit tame class: \(\gcd(a_p,t_p)=t_p/u_p>1\) must divide \(n\), so it equals \(n\) and each \(p\) accounts for at most one prime row. This last assertion does not need any cap on \(j_p\). The structured index restrictions do not exclude an isolated witness with generic index and order.

## First-level phases and summable reciprocal target orders

For this section set the smooth threshold separately for each prime: the \((\log p)^A\)-smooth part of \(k_p\) must be at least \(p^\delta\). Write \(u_p=\operatorname{ord}_p(-3)\), \(j_p=(p-1)/u_p\), and impose \(j_p\le p^\theta\). Put
\[
 a=\max\{1-(3-\sigma)\delta,\ 1/2+\sigma\delta\}.
\]
On a dyadic block \(p\asymp P\), the preceding argument (with \(X=P\) in the divisor menu) bounds the number of supporting primes by \(O_\eta(P^{a+\eta})\) for every \(\eta>0\). Constant factors in the menu endpoints do not change the exponents. Since \(1/u_p\ll P^{\theta-1}\), the sum of \(1/u_p\) over all supporting primes in this class converges if \(\theta<1-a\). This conditional statement does not require a sparsity conjecture for common-Wieferich primes.

If \(\theta<1-a\) and \(\beta a<1\), then for any fixed \(0<\nu<\beta\), all but \(o(X/\log X)\) rows \(n\le X\) have no **first-power factor** in this class with \(X^\nu<p\le X^\beta\). Each prime contributes at most \(1+X/u_p\) rows, since \(u_p\mid t_p\). Summing the first term costs \(O_\eta(X^{\beta(a+\eta)})\), and the second costs \(O_\eta(X^{1-\nu(1-a-\theta-\eta)})\). Both save a fixed power with sufficiently small \(\eta>0\). This applies in particular to actual common-Wieferich square factors in the class. Taking \(\delta=1/6\) gives \(a=(3+\sigma)/6\); the nonvacuous range is \(1/6\le\theta<(3-\sigma)/6\), with \(\beta<6/(3+\sigma)\). For \(A\le1\) this reaches any fixed cutoff exponent below \(2\) and allows target indices up to \(p^{1/2-\epsilon}\). The analogous statements for \(2^n-3\) use the target \(3\).

The three near-quadratic endpoints above also hold for actual first-power factors with \(j_p\le p^\theta\), for any fixed \(\theta<1/2\). For \(X<p\le Y\le X^2\), every endpoint menu implies a \((\log p)\)-smooth part of \(k_p\) at least \(p^{1/6-\eta}\) for any fixed small \(\eta>0\) and all large \(X\). Indeed the endpoint thresholds are \(X^{1/3-o(1)}\), and the permitted prime alphabets lie below \(\log p\). The preceding dyadic reciprocal bound with \(\sigma=0,\ \delta=1/6-\eta\) gives \(\sum_{p>X}1/u_p=O(X^{-\kappa})\) for some \(\kappa>0\) on the resulting class, taking \(2\eta<1/2-\theta\) and the counting error exponent smaller still. The incidence bound \(1+X/u_p\), summed using the endpoint prime counts for the first term and this reciprocal tail for the second, is \(o(X/\log X)\). In particular the endpoints cover common-Wieferich squares in this moderate-target-index branch without assuming that their tame phases are nonunit.

Small primes can be included in an ordered-limit statement on strides. Put \(M_B=\operatorname{lcm}(1,\dots,B)\) and take rows \(n=M_B m\), \(1\le m\le X\). No first-level phase with \(t_p\le B\) is compatible. For the others, if \(n\equiv a_p\bmod t_p\) is a hit, then \(\gcd(a_p,t_p)=t_p/u_p\). Compatibility forces \(\gcd(M_B,t_p)\mid a_p\), so the surviving \(m\)-period is at least \(u_p\). Hence the relative loss for \(p\le X^\beta\) in this class is at most
\[
 \sum_{p>B}1/u_p+O_\eta(X^{\beta(a+\eta)-1}).
\]
It goes to zero as \(X\to\infty\) followed by \(B\to\infty\). This extends the [mixed-index reciprocal sum](plus-three-mixed-index-period-summability.md) to larger target indices in the specific smooth-residual-divisor branch; it does not cover generic indices.

## A companion target-index sieve

If only the smooth part of \(j_p=(p-1)/u_p\) is large, with no smoothness assumption on \(k_p\), the same method uses \(\mathbb Q(\zeta_h,(-3)^{1/h})\) for \(h\mid j_p\). The Kummer degree is \(\gg h\varphi(h)\) (the positive radical in an abelian field has degree at most two); the root-discriminant and smoothed error estimates are unchanged. Thus the polynomial exponent \(b\) is replaced by \(\max\{\beta-(2-\sigma)\delta,\beta/2+\sigma\delta\}\). The same ordinary and large-order first-level transfers work; feasible \(\beta\) reach any fixed value below \(4/(2+\sigma)\).

The fixed-alphabet endpoint \(Y=o(X^2/\log^{2s}X)\) still holds with \(D=X^{1/2}/(\log X)^{(s+1)/2}\). The count of divisors is unchanged, and the main term now is \(O(YD^{-2}(\log X)^{s-2})\). For \(y=\log X\), take \(D=X^{1/2}\exp(-S/4)\) and \(Y=X^2\exp(-(1+\epsilon)S)\): the menu size is \(\exp((1/2+o(1))S)\), giving \(o(X/\log X)\) after multiplication by either split-prime term. For these endpoints the moderate target-index condition \(j_p\le p^\theta\), \(\theta<1/2\), again gives first-level clearance. With the \(p\)-wise threshold at \(\delta=1/4-\eta\), the number of supporting primes in a dyadic block is \(O(P^{1/2+2\eta+o(1)})\), so the reciprocal target-order tail is power-saving for small \(\eta>0\). The endpoint menus on \(X<p\le X^2\) imply that weaker \(p\)-wise threshold. First powers on nonunit prime phases are again counted at most once per \(p\).

## Unconditional logarithmic-height clearance

Write \(L=\log X\). Let \(A>0\), \(0<\delta<1\), \(\sigma=\max(0,1-1/A)\) and \(\lambda=(3-\sigma)\delta\). Require the \((\log L)^A\)-smooth part of \(k_p\) to be at least \(L^\delta\). Without GRH, for fixed \(\epsilon>0\) in the nonempty ranges, this clears actual ordinary square witnesses for
\[
 X<p\le X L^{\lambda-\epsilon}
\]
on all but \(o(X/\log X)\) rows, or through \(X L^{1+\lambda-\epsilon}\) outside \(o(X)\) integer rows. On prime rows the first range also clears actual first-power factors with nonunit tame phase, regardless of Wieferich status.

To prove this, apply [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf) with the abelian Kummer subgroup over \(E=\mathbb Q(\zeta_h)\) and the identity Frobenius class. For every finite place \(w\) of \(E\), local reciprocity sends \(h\)-th powers to the identity in the Kummer group, since the latter has exponent dividing \(h\). The conductor exponent of each local character is at most \(2v_w(h)+1\): if \(v_w(z)>2v_w(h)\), Hensel's lemma at \(1\) solves \(T^h=1+z\). Outside primes dividing \(6h\) the extension is unramified by the binomial discriminants. If \(Q\) is the maximum norm of a Hecke conductor for this abelian extension, it follows that
\[
 \log Q\le [E:\mathbb Q](2\log h+\log\operatorname{rad}(6h)).
\]
Together with \(\log|\Delta_E|\le [E:\mathbb Q]\log h\), the size parameter in that theorem has log \(O(h\log(2h))\). For \(h\le c\log P/\log\log P\), sufficiently small absolute \(c>0\), the theorem therefore applies at \(2P\) with bounded relative error. Its possible exceptional term subtracts in the identity class. It gives the unconditional upper bound \(O(P/(h^2\varphi(h)\log P))\) for split primes in \([P,2P]\).

The greedy divisor \(h\in[L^\delta,L^\delta(\log L)^A]\) fits this range for \(P\ge X\). Rankin applied using \(L\) in place of \(X\) gives at most \(L^{\sigma\delta+o(1)}\) possible \(h\). Summing the split-prime bound gives \(O(P L^{-1-\lambda+o(1)})\) primes per dyadic block, and \(O(Y L^{-1-\lambda+o(1)})\) through \(Y\) in the asserted ranges. Use the one-row transfers for ordinary squares or nonunit prime phases.

For a fixed alphabet of \(s\) primes, choose instead \(D=c_0 L/\log L\), with \(c_0\) small enough that the greedy divisor for that alphabet fits Thorner–Zaman's range. The \(O((\log L)^{s-1})\) values of \(h\) contribute \(O(Y(\log L)^{s+2}/L^4)\) supporting primes. Thus one can take \(Y=o(XL^3/(\log L)^{s+2})\) on prime rows, or \(Y=o(XL^4/(\log L)^{s+2})\) on unrestricted integer rows for ordinary squares.

There is also an unconditional first-level and common-Wieferich branch. When the smooth threshold is scaled to \(p\) instead of \(X\), require \(j_p\le(\log p)^B\) with \(B<\lambda\). Weighting the dyadic prime bound by \(1/u_p\ll(\log P)^B/P\) shows that \(\sum 1/u_p\) converges: each dyadic shell costs \(O((\log P)^{B-1-\lambda+o(1)})\). For \(X<p\le XL^{\lambda-\epsilon}\), this weighted sum is \(o(1/\log X)\) (there are \(O(\log L)\) shells), so \(1+X/u_p\) bounds actual first-power incidence by \(o(X/\log X)\). The same fixed-stride argument above controls small primes in the ordered limits \(X\to\infty\) then \(B_0\to\infty\) with stride \(\operatorname{lcm}(1,\dots,B_0)\).

The \(\pm3\) rank-one target-index branch has the same unconditional proof with \(\lambda=(2-\sigma)\delta\), or the fixed-alphabet prime-row cutoff \(Y=o(XL^2/(\log L)^{s+1})\). It requires no large smooth component in \(k_p\).

There is a parallel unconditional prime-rank statement for the Fermat/Mersenne side. Fix a dyadic color \(s\) and a prime exponent \(r\in[X,2X]\). For a primitive prime factor of \(2^{2^s r}+1\), the exact order is \(2^{s+1}r\); for \(2^r-1\), it is \(r\). Let \(k=(p-1)/\operatorname{ord}_p(2)\). The same rank-one estimate now uses \(\mathbb Q(\zeta_h,2^{1/h})\) with \(h\mid k\). It clears all such prime factors, not only squares, if the smooth part of \(k\) passes the rank-one threshold and \(X<p\le X(\log X)^{(2-\sigma)\delta-\epsilon}\), outside \(o(X/\log X)\) prime exponents. In the fixed-alphabet case use the preceding rank-one logarithmic endpoint. The transfer is valid because each \(p\) has one exact order and therefore selects at most one prime \(r\) in a fixed color. This differs from the [unstructured explicit logarithmic cutoffs](dyadic-kummer-unconditional-log-cutoffs.md): it reaches nearly a squared logarithm, but only for the specified smooth components.

## Moving prime alphabets

The fixed alphabet need not be known or fixed if the smooth part is supported on at most \(s\) primes for a fixed \(s\ge1\). Let \(y=(\log X)^A\) for any fixed \(A>0\), write \(L=\log X\), and use \(D=X^{1/3}\). The greedy divisor is still supported on at most \(s\) primes. There are at most
\[
 M_s\ll_{A,s}\frac{L^{s(A+1)-1}}{(\log L)^{2s-1}}
\]
possibilities. Indeed, for a chosen list of \(k\le s\) primes \(q_i\le y\), the first \(k-1\) positive exponents have \(O(L/\log q_i)\) choices each, and the final exponent has \(O(\log y/\log q_k)\) choices because \(\log h\) lies in a window of length \(\log y\). Sum over lists using \(\sum_{q\le y}1/\log q\ll y/(\log y)^2\). The \(k=s\) bound dominates. For fixed \(s\), \(h/\varphi(h)\) is bounded. Under GRH the summed splitting estimate is
\[
 O\!\left(M_s\left(\frac{Y}{X\log X}+\sqrt Y\right)\right).
\]
Consequently the ordinary square and nonunit prime-phase clearances extend to
\[
 Y=o\!\left(\frac{X^2(\log\log X)^{4s-2}}{(\log X)^{2s(A+1)}}\right).
\]
The rank-one companion uses \(D=X^{1/2}\) and gives the same prime cutoff. The moderate-target-index condition \(j_p\le p^\theta,\ \theta<1/2\), again gives first-power clearance: the endpoint hypotheses imply the \(p\)-wise threshold \(p^{1/6}\) in rank two or \(p^{1/4}\) in rank one. At these balanced thresholds the dyadic prime count is \(\sqrt P(\log P)^{O(1)}\), so the reciprocal target-order tail above \(X\) saves a power of \(X\).

For an **unconditional** companion, take \(y=(\log\log X)^A\) and \(D=cL/(\log L)^{A+1}\) with sufficiently small \(c>0\). Then \(h\le Dy=cL/\log L\) fits Thorner–Zaman's range, and the same menu count uses \(\log L\) in place of \(L\). For rank two it gives
\[
 Y=o\!\left(\frac{X(\log X)^3(\log_3 X)^{2s-1}}
                   {(\log_2 X)^{(s+3)(A+1)-1}}\right)
\]
for the prime-row clearance, with a further factor \(\log X\) for the ordinary integer-row cutoff. The rank-one version replaces \(3\) by \(2\) in both appearances of the rank parameter (the power of \(\log X\), and \(s+3\) in the denominator). Here the prime-shell bound is the menu size times \(O(P/(D^3\log P))\) in rank two, or \(O(P/(D^2\log P))\) in rank one. It also gives the unconditional first-level transfer above \(X\) when \(j_p\le(\log p)^B\), for fixed \(B<3\) in rank two or \(B<2\) in rank one, by the same reciprocal-period argument.

Finally, the allowed number of support primes can grow. For \(y=L^A\), any candidate with \(k\le s=s(X)\) support primes has total exponent \(R=O(L)\). Count first its support and then its exponent vector using
\[
 \sum_{k\le s}\binom{\pi(y)}{k}\binom{R+k}{k}.
\]
This is \(X^{o(1)}\) whenever \(s=o(L/\log L)\), for every fixed \(A\). Thus the GRH clearance reaches any fixed prime-height exponent below 2 in this branch, with \(D=X^{1/3}\) in rank two or \(D=X^{1/2}\) in rank one. For \(A>1\) and \(s=(c+o(1))L/\log L\) the count is at most \(X^{(A-1)c+o(1)}\): the exponent vectors cost only \(\exp(o(L))\), and the dominant binomial support bound is \(\exp(((A-1)c+o(1))L)\). If \(D=X^\delta\), use the smaller of this exponent and the Rankin exponent, namely \(\lambda_*=\min((A-1)c,\sigma\delta)\). The splitting transfer now requires \(\max(\beta-3\delta+\lambda_*,\beta/2+\lambda_*)<1\) in rank two, with \(3\delta\) replaced by \(2\delta\) in rank one. In particular this gives \(\beta<2-2(A-1)c\) with \(\delta>(\beta-1+(A-1)c)/3\) or \((\beta-1+(A-1)c)/2\), respectively.
