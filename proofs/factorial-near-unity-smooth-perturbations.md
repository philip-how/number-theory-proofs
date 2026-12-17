# Near-unity smooth perturbations of factorial square contacts

*AI-assisted proof note. Unconditional. These are actual nearby smooth integers, not values of the factorial sequence; the result neither adds nor removes a square divisor of \(n!+c\) itself.*

A factorial's prime support, its normalized local data at small primes, and even high relative precision in its size do not determine the next digit at a larger prime. The perturbation below keeps the ratio to \(n!\) arbitrarily close to 1 within a stated power range. This complements the [principal-unit construction](factorial-principal-unit-smooth-lifts.md), which works with more or higher-depth primes but allows a multiplier much larger than \(1+o(1)\).

## Main statement

Fix \(\delta>0,\gamma\ge0,\kappa>0\) with
\[
 \delta+\gamma+\kappa/4<1 .
\]
Let \(n\) be sufficiently large, \(1\le M\le n^\gamma\), and let \(Q\le n^\kappa\) be a cube-free integer all of whose prime factors exceed \(n\), with \((Q,M)=1\). For any unit \(u\bmod Q\), there is an \(n\)-smooth positive integer \(N\) with
\[
 N\equiv u\pmod Q,\qquad
 N/n!=1+O(n^{-\delta}),\qquad
 N/n!\equiv1\pmod M .
\]
The last congruence is for the rational quotient with denominator coprime to \(M\). In particular every prime of \(M\) has exactly its factorial valuation, and its normalized factorial unit is preserved modulo the power given by \(M\). Furthermore,
\[
 \sum_{\ell\ \mathrm{prime}}
 \left|v_\ell(N)-v_\ell(n!)\right|\log\ell=O(\log n).
\]
The changes are confined to prime factors of a bounded number of integers at most \(n\). The construction also works on the other side of \(n!\) with the same precision.

For example, take \(Q=p^2\) and any \(n<p\le n^\beta\), with \(\delta+\gamma+\beta/2<1\). For any fixed nonzero \(c\), the congruence \(p^2\mid N+c\) can be turned on or off arbitrarily. If \(p\mid n!+c\), this can be done while keeping the first residue modulo \(p\) identical to that of \(n!\). A single compatible smaller-prime data set is kept in either case. One can take \(M=\operatorname{lcm}(1,\ldots,\lfloor a\log n\rfloor)\) for \(a<1-\delta-\beta/2\), with the slightly larger exponent \(\gamma\) chosen by the prime number theorem for the Chebyshev function. With two independent primes \(p,q\asymp n\) above \(n\), the same proof handles \(Q=p^2q\) if \(\delta+\gamma<1/4\), so the square digit at one prime and the first digit at the other can be assigned simultaneously. It does not handle \(Q=p^2q^2\) for two such primes.

## Proof

Choose \(b=q^2\in[n/8,n/4]\) for a prime \(q\nmid M\). The prime number theorem supplies many such \(q\); only \(O_\gamma(1)\) primes in that interval on the square-root scale divide \(M\). We have \(v_q(n!)\ge\lfloor n/q\rfloor\gg\sqrt n\).

Let \(W=\lfloor n^{1-\delta}\rfloor\) and let
\[
 R=\{b+Mt:0\le t\le\lfloor W/M\rfloor\},\qquad H=|R|.
\]
All elements lie in \([1,n]\) and are units modulo \(Q\). For every nonprincipal Dirichlet character modulo \(Q\), its primitive inducing character has cube-free conductor \(f\mid Q\). On these units it has the same values as the original character. The identity
\[
 \chi_f(b+Mt)=\chi_f(M)\chi_f(t+bM^{-1}\bmod f)
\]
lets us apply [Burgess's character-sum bound](https://doi.org/10.1112/plms/s3-13.1.524) on an interval of length \(H\), with arbitrary fixed Burgess parameter \(r\) for a cube-free conductor. In particular,
\[
 \left|\sum_{a\in R}\chi(a)\right|
 \ll_{r,\epsilon} H^{1-1/r} f^{(r+1)/(4r^2)+\epsilon}.
\]
If \(H>f\), complete periods of the primitive nonprincipal sum vanish and the same upper bound applies to the remaining interval. Since \(H\gg n^{1-\delta-\gamma}\), choose \(r\) large and then \(\epsilon>0\) small to get \(O(Hn^{-\eta})\) with fixed \(\eta>0\), uniformly over nonprincipal characters.

For any unit \(v\bmod Q\), character orthogonality counts ordered \(m\)-tuples from \(R\) with product \(v\) as
\[
 \frac{H^m}{\varphi(Q)}+O_m(H^m n^{-m\eta}).
\]
Take fixed \(m\) large enough that \(m\eta>\kappa\). The error is \(o(H^m/\varphi(Q))\), uniformly in \(v\); choose a product \(A\) for \(v=u b^m/(n!)\bmod Q\). The integer \(N=n!A/b^m\) is positive and \(n\)-smooth since \(q^{2m}\mid n!\). Each factor of \(A\) is \(b(1+O(n^{-\delta}))\) and is \(b\bmod M\), proving both quotient assertions. The weighted cost is at most \(\log A+m\log b=O(\log n)\). For the below-factorial version use \(b-Mt\) instead; the Burgess interval is merely reversed up to a constant character value.

In fact the tuple count gives at least \(H^m/(\varphi(Q)n^{o(1)})\) distinct allowable quotients up to a constant, since any product \(A\le n^m\) has at most \(d_m(A)=n^{o(1)}\) ordered factorizations for fixed \(m\).

## Keeping all prime valuations modulo a prescribed integer

Fix also \(0\le\theta<1/2\) with \(\delta+\gamma+\theta+\kappa/4<1\). Suppose \(1\le K\le n^\theta\) and that the prescribed residue \(u\) agrees with \(n!\) modulo \(\operatorname{rad}(Q)\). Then \(N\) can additionally satisfy
\[
 v_\ell(N)\equiv v_\ell(n!)\pmod K\qquad\text{for every prime }\ell .
\]
Use the interval width \(W=\lfloor n^{1-\delta}/K\rfloor\). It still gives \(H\gg n^{1-\delta-\gamma-\theta}\) and a fixed Burgess saving. The kernel of reduction from the units modulo \(Q\) to those modulo \(\operatorname{rad}(Q)\) is a product of groups of orders \(p\), one for each \(p^2\Vert Q\). Since \(K<p\) for all these primes, \(u/(n!)\) has a unique \(K\)-th root \(v\) in this kernel. Select \(A\equiv vb^m\bmod Q\) as above and set
\[
 N=n!\,(A/b^m)^K .
\]
Now \(q^{2mK}\mid n!\) because \(K\le n^\theta=o(\sqrt n)\). The smaller width guarantees \((A/b^m)^K=1+O(n^{-\delta})\); the congruence modulo \(M\) persists. All valuation changes are multiples of \(K\), and their total weighted cost is \(O(K\log n)\), rather than the \(O(\log n)\) obtained for \(K=1\).

For a concrete consequence, \(K=2\) leaves the parity kernel of the perturbed integer exactly the same as that of \(n!\). If a selected \(p\) is already a tame contact \(p\mid n!+c\), one can nevertheless choose either \(p^2\mid N+c\) or \(v_p(N+c)=1\), without altering that parity kernel, the specified small-prime data, or the relative height bound. This identifies a limitation of these data for predicting square contacts, not a bound on actual factorial square contacts.


## Blockwise recurrence

The chosen rational multiplier can be held fixed on a whole block \(n\le m<2n\): put \(N_m=m!(N/n!)\). Its denominator divides \(n!\), all its factors are at most \(n\), and \(N_{m+1}=(m+1)N_m\) holds inside the block. The relative precision is \(O(m^{-\delta})\), and the same small-prime normalized data remain unchanged. If all target primes exceed \(2n\), one may prescribe the residue at any one row \(m\) in the block instead of its first row, by dividing the target by the unit \(m!/n!\) before the construction. Taking independent multipliers on dyadic blocks gives comparator sequences that obey the factorial recurrence between block boundaries and differ on designated square contacts. It does not yield independent arbitrary assignments at multiple rows of the same block, where the recurrence imposes compatibility, nor does it say other prime squares are absent.
