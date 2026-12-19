# Factorial valuation mass in actual cofactor residual rays

*AI-assisted proof note, 19 December 2026. Unconditional. The residual itself need not be small. This is a restriction on one specified shape of cofactor, not an exclusion of arbitrary prime-power divisors.*

Fix an integer \(c\ne0\) and write \(F=n!\). Let \(R\ge2\) be even, \(p>n\) a prime with \(p^R\mid F+c\), and \(q=(F+c)/p^R\). For any positive integers \(a,b,k\) with \(\Delta=aq-bk^R>0\), set
\[
          S=(bpk)^R-a b^{R-1}F=b^{R-1}(ac-p^R\Delta).
\]
Write \(T\) for the signed squarefree part of \(S\), when \(S\ne0\). All estimates below are uniform in \(R,a,b,k\). In the given owner ranges \(S<0\) for large \(n\), so \(T\ne1\).

* **A multiplier obstruction at every owner size.** There are absolute \(\eta_0,c_0>0\) such that a nontrivial kernel \(1\ne T\), \(|T|\le n^{\eta_0}\), requires \(\log\operatorname{sf}(ab)\ge c_0 n\). Hence no such kernel occurs for fixed multipliers, even at small owners. For small enough \(\log\operatorname{sf}(ab)\le c_B n\), at most polylogarithmically many possible kernels of size \(n^B\) occur across a dyad. Here the positive squarefree part \(\operatorname{sf}(ab)\) may be small even if the radical of \(ab\) is large. For subpolynomial nontrivial kernels the lower bound is \((\tfrac12\log2-o(1))n\). These assertions apply to either sign of the residual.
* For each fixed \(\epsilon>0\) there is \(\eta>0\) such that if \(p^R/a\ge F^{1/2+\epsilon}\), then \(|T|>n^\eta\). In particular even subpolynomial signed kernels are excluded. For \(R=2,a=b=1\) this works for \(p\ge F^{1/4+\epsilon}\), after rescaling \(\epsilon\).
* For each fixed \(0<\epsilon<4\sqrt{\mathrm e}\) there is \(\lambda>0\) such that if \(p^R/a\ge F^{1-\lambda}\), then \(|T|>n^{4\sqrt{\mathrm e}-\epsilon}\).
* For every \(\epsilon>0\) and fixed \(B>0\), there are at most \(O_{B,\epsilon}((\log n)^{C_{B,\epsilon}})\) possible \(T\)'s with \(|T|\le n^B\) among all the rays at a given \(n\) satisfying \(p^R/a\ge F^{1/2+\epsilon}\).
* For each fixed nontrivial \(T\), a more precise upper bound is \(p^R/a\le\sqrt F\exp(-C_T n+o_T(n))\) along any such rays with that \(T\), where \(C_T\) is given below.

Earlier [near-square residual estimates](factorial-near-square-residual-kernels.md) and [kernel inventories](factorial-residual-kernel-inventory.md) constrain the magnitude of \(S\). The statements here have no bound on \(|S|\) or on its square factor: they use the actual small center \(bk^R\) rather than a small residual. They also allow the multipliers \(a,b\) to vary arbitrarily subject to the stated coefficient \(p^R/a\).

## Where primes must go

For an odd prime \(\ell\le n\), call it bad if \(v_\ell(S)\ge v_\ell(a b^{R-1}F)\). If it is not bad, the congruence
\[
             S\equiv(bpk)^R\bmod \ell^{v_\ell(a b^{R-1}F)}
\]
holds with precision strictly greater than \(v_\ell(S)\). Its valuation is even and its unit part is a square, because \(R\) is even. Consequently \(\chi_T(\ell)=1\), where \(\chi_T\) is the primitive character of the fundamental discriminant of \(T\). In particular every inert odd prime up to \(n\) is bad, as are odd primes at which \(\chi_T\) is zero.

For a bad prime, since \(p>n\), the same congruence at the full modulus instead gives
\[
          v_\ell(b)+R v_\ell(k)\ \ge\ v_\ell(a)+v_\ell(F).
\]
Thus the single integer \(bk^R\) is divisible by the full factorial valuation product of *all* bad odd primes. In particular
\[
 \sum_{\ell\ {\rm bad},\ 2<\ell\le n}v_\ell(F)\log\ell
                 \le\log(bk^R)<\log\!\left(a(F+c)/p^R\right).
 \tag{1}
\]
There is no need to divide out common factors of \(a\) and \(b\). For any subset \(\mathcal E\) of bad primes, put \(M=\prod_{\ell\in\mathcal E}\ell^{v_\ell(a F)}\). The exact local inequality even gives \(M/\gcd(M,b)\mid k^R\), hence \(p^R<a(F+c)\gcd(M,b)/(bM)\). Also, whenever \(p^R/a\) exceeds a positive power of \(F\), positivity and integrality of \(\Delta\) imply \(ac-p^R\Delta<0\) for fixed \(c\) and all sufficiently large \(n\).

At an inert odd prime there is also a parity obstruction. The identity writes \(a b^{R-1}F=(bpk)^R-Tw^2\) for \(S=Tw^2\). Both summands have even \(\ell\)-valuation; if these valuations agree, their normalized leading terms cannot cancel because \(T\) is not a square modulo \(\ell\). Thus \(v_\ell(a)+(R-1)v_\ell(b)+v_\ell(F)\) is even. For \(\ell\in(n/2,n]\) this forces \(\ell\mid\operatorname{sf}(ab)\), where \(\operatorname{sf}\) denotes the squarefree part modulo squares. The same quadratic Chebotarev estimate used next gives \(\gg n/\log n\) inert primes in this interval uniformly for \(|T|\le n^{\eta_0}\), for \(\eta_0\) small enough. Indeed its relative error at \(n/2,n\) can be chosen less than any small absolute constant, and the additive exceptional-zero main term is nonnegative on the increment. Their product has logarithm \(\gg n\), proving the multiplier obstruction without any size assumption on the owner or actual residual. For the subpolynomial refinement use all fixed intervals \((n/(m+1),n/m]\) with odd \(m\), where \(v_\ell(F)=m\) for large \(n\). The same quadratic estimate has uniform relative error \(o(1)\) on each such fixed interval and its additive exceptional term gives at least the ordinary inert half. Hence for each fixed cutoff \(H\),
\[
 \log\operatorname{sf}(ab)\ \ge\
 \left(\frac12\sum_{\substack{1\le m\le H\\m\ \mathrm{odd}}}\frac1{m(m+1)}-o_H(1)\right)n .
\]
Let \(H\) grow after taking the limit; the sum tends to \(\log2\). For any fixed loss from the limiting constant, the same proof works in a sufficiently small fixed polynomial kernel range.

For the dyadic inventory at small multipliers, cover \(X\le n\le2X\) by \([X,1.5X]\) and \([1.5X,2X]\); each has a common test interval inside \((n/2,n]\), namely \((0.8X,0.95X]\) or \((1.05X,1.45X]\). For each candidate \(T\) pick one witnessing label. All but at most \(O(c_B X/\log X+\log X)\) test primes have \(\chi_T(\ell)=1\), by the multiplier obstruction at each inert prime and the conductor bound for primes with \(\chi_T(\ell)=0\). With any fixed integer \(j>2B\), take tests given by products of \(j\) distinct interval primes. Take \(c_B\) sufficiently small so that, by a union bound on prime factors for this fixed \(j\), at least \(3/4\) of the tests give character value one for each candidate. Their sum has magnitude at least half the test count. The ordinary multiplicative large sieve with length \(O(X^j)\), conductors \(O_B(X^B)\), and the indicator coefficients gives \(O_{B,j}((\log X)^j)\) possible nontrivial \(T\)'s: the test count is \(\gg_j X^j/(\log X)^j\). This argument permits different small multipliers at different labels. It counts kernels, not rows.

## Half the factorial mass from small nontrivial kernels

For \(T\ne1\) and \(|T|\le n^\eta\), apply [Thorner–Zaman, Theorem 1.4](https://arxiv.org/abs/1803.02823) to the nonidentity class of the quadratic field. Its exceptional-zero main term, if present, is additive. For any fixed \(\delta>0\) and target error \(\tau>0\), choosing \(\eta\) sufficiently small relative to \(\delta,\tau\) yields
\[
              \theta_-(x,T):=\sum_{\substack{\ell\le x\\\chi_T(\ell)=-1}}
                                 \log\ell\ \ge\ (1/2-\tau)x
                   \qquad(n^\delta\le x\le n)
\]
for all sufficiently large \(n\). Indeed the theorem first gives the bound for \(\pi_-(x,T)\) with a small relative error; the contribution below \(x/(\log x)^2\) can be discarded using the prime number theorem upper bound, and all other primes have weight at least \((1-o(1))\log x\). With \(|T|\le n^{o(1)}\) the relative error tends to zero for every fixed \(\delta>0\).

Partial summation, with an \(O(1)\) boundary term, gives
\[
         \sum_{\substack{n^\delta<\ell\le n\\\chi_T(\ell)=-1}}
                   \frac{\log\ell}{\ell}
              \ \ge\ (1/2-\tau)(1-\delta)\log n-O(1).
\]
As \(v_\ell(F)\ge n/\ell-1\), the total inert factorial mass is at least \((1/2-\tau)(1-\delta)n\log n-O(n)\). Given \(\epsilon\), take \(\tau,\delta\) small enough relative to it. This contradicts (1) if \(p^R/a\ge F^{1/2+\epsilon}\).

For fixed \(T\), define \(f_T(\ell)=1_{\chi_T(\ell)=-1}-1/2\) for odd primes and \(f_T(2)=-1/2\) (since 2 is not counted). Set
\[
                    C_T=\sum_{\ell\ {\rm prime}}
                           \frac{f_T(\ell)\log\ell}{\ell-1}.
\]
This converges by the prime number theorem in fixed progressions. The inert odd prime product has logarithm \(\frac12\log F+C_T n+o_T(n)\). For a verification, expand \(v_\ell(F)=\sum_{j\ge1}\lfloor n/\ell^j\rfloor\). The \(j\ge2\) terms divided by \(n\) converge absolutely by domination. For \(j=1\) truncate at \(U\), take the limit for the finitely many primes, and bound the tail uniformly: \(A(x)=\sum_{\ell\le x} f_T(\ell)\log\ell=O_T(x\exp(-d_T\sqrt{\log x}))\) by the fixed-modulus prime number theorem for some \(d_T>0\). The tail equals
\[
          \frac1n\sum_{m\le n/U}(A(n/m)-A(U)),
\]
whose absolute value is \(o_T(1)\) as \(U\to\infty\), uniformly for \(n\ge U\). This follows by bounding \(|A(U)|/U\) and grouping \(n/m\) in dyads beginning at \(U\): each dyad has bounded harmonic mass in \(m\), and the errors decrease like \(\exp(-d_T\sqrt{\log(2^j U)})\). Substituting the product into (1) proves the fixed-\(T\) bound.

## Larger powers of \(n\): a sieve bound and an inventory

The [earlier rough-test sieve and Burgess argument](factorial-near-square-residual-kernels.md#good-primes-and-rough-tests) has the following input form: for a nonprincipal quadratic \(\chi_T\) of signed kernel \(|T|\le n^{4\sqrt{\mathrm e}-\epsilon}\), any set of good primes through \(n\) on which \(\chi_T=1\) must omit primes of reciprocal mass at least \(\rho_\epsilon>0\) in \(n^{\beta_\epsilon}<\ell\le n\), for some fixed \(\beta_\epsilon>0\). In that proof the residual-height hypothesis was used only to bound the omitted reciprocal mass in equation (2). If the mass were sufficiently small, a positive majority of the rough tests up to \(n^u\), \(u<\sqrt{\mathrm e}\), would use only good primes, and the lower bound would contradict the displayed Burgess cancellation. Thus the input form applies to the good primes just defined, independently of \(|S|\). Now \(v_\ell(F)\ge n/(2\ell)\) at every \(\ell\le n\), so (1) gives
\[
                    \log(bk^R)\ \ge\ 
                    \tfrac12\beta_\epsilon\rho_\epsilon n\log n.
\]
Choosing \(\lambda<\tfrac12\beta_\epsilon\rho_\epsilon\) proves the second bound.

For the inventory, use the [earlier shell and larger-moment argument](factorial-residual-kernel-inventory.md#a-sparse-inventory-up-to-polynomial-height). Its only size input is an upper bound \((\kappa+o(1))\log n\) for \(\sum_{\ell\ {\rm bad}}\log\ell/\ell\) in a fixed subrange \([n^{u_0},n^{u_1}]\), with \(0<u_0<u_1<1\), \(u_1-u_0>2\kappa\), and \(\kappa<1/2\). This follows now from (1) and \(v_\ell(F)\ge(1-o(1))n/\ell\) in that subrange, taking \(\kappa=1/2-\epsilon/2\) when \(0<\epsilon<1/2\). One predetermined shell must have positive mean \(\chi_T\) bounded below by a fixed amount. A fixed high even moment of the shell character sum and the multiplicative large sieve then leave at most a fixed power of \(\log n\) candidates across the shells for \(|T|\le n^B\), as in the linked argument. If \(\epsilon\ge1/2\), the bound follows by decreasing \(\epsilon\) first.

## Exact mass at fixed higher-power depth

Fix \(R\ge2\), and write \(S=t z^R\) with \(t\) a fixed \(R\)-power-free representative (signed if \(R\) is even). Let \(\delta_{R,t}\) denote the proportion of derangements in the action of the splitting group of \(X^R-t\) on its \(R\) roots. This paragraph works also for odd \(R\), provided \(S\ne0\).

For a prime \(\ell\nmid Rt\), if \(v_\ell(S)<v_\ell(a b^{R-1}F)\), then \(\ell\nmid t\) and the normalized unit comparison modulo \(\ell\) makes \(t\) an \(R\)-th power in its residue field. Thus primes outside \(Rt\) at which \(X^R-t\) has no root are all bad in (1). Fixed-field Chebotarev and the same factorial-mass argument as above yield
\[
             \frac{p^R}{a}\ \le\
             F^{1-\delta_{R,t}}\exp(-C_{R,t}n+o_{R,t}(n)).
\]
There is simultaneously a multiplier constraint: at each \(\ell\in\mathcal D_{R,t}\), the valuation of \(a b^{R-1}F=(bpk)^R-tz^R\) is divisible by \(R\). If the two terms have unequal valuation this follows by taking the minimum; if equal, cancellation would give a root and is impossible. Hence \(v_\ell(a)-v_\ell(b)\equiv-v_\ell(F)\bmod R\), and \(v_\ell(ab)\) is at least the distance \(d_R(v_\ell(F))\) from \(v_\ell(F)\) to the nearest multiple of \(R\). In particular
\[
              \log(ab)\ \ge\ \bigl(\delta_{R,t}\Lambda_R+o_{R,t}(1)\bigr)n,\qquad
         \Lambda_R=\sum_{m\ge1}\frac{d_R(m)}{m(m+1)}=\log R+O(1).
\]
For the lower bound, use the prime intervals \((n/(m+1),n/m]\) for each fixed \(m\), where \(v_\ell(F)=m\) for large \(n\), and fixed-field Chebotarev. Sum finitely many intervals and then let their number grow; the tail of the displayed convergent series has size \(O_R(1/m)\). The estimate for \(\Lambda_R\) follows by summing \(d_R(m)=m\) up to \(R/2\) and using \(d_R(m)\le R/2\) thereafter.

Here \(C_{R,t}=\sum_{\ell}(1_{\ell\in\mathcal D_{R,t}}-\delta_{R,t})\log\ell/(\ell-1)\), where \(\mathcal D_{R,t}\) consists of the primes \(\ell\nmid Rt\) at which the polynomial has no root. The fixed-field prime-counting error (with a fixed exceptional term if present) gives the same convergent tail proof as for \(C_T\). The finitely many omitted primes stay omitted in this constant.

If the splitting group is the full affine group on \(\mathbb Z/R\) with linear part \((\mathbb Z/R)^\times\), then \(1-\delta_{R,t}\) is the average, over \(u\in(\mathbb Z/R)^\times\), of \(1/\gcd(u-1,R)\): among translations \(b_0\), precisely that fraction makes \((u-1)i=-b_0\) soluble. The average factors over the prime powers in \(R\). Full affine action holds, for example, if \(t\) has a prime factor \(\ell\nmid R\) at valuation one: \(\mathbb Q(\zeta_R)\) is unramified at \(\ell\) while an \(R\)-th root has valuation \(1/R\) relative to the normalized valuation downstairs, forcing relative degree \(R\). For \(R=2^j\) the average is \(1/3+(2/3)4^{-j}\), by grouping \(u\) according to \(v_2(u-1)\). For squarefree \(R\) the average is \(\prod_{\ell\mid R}(1-1/\ell)=\varphi(R)/R\), as the only multiplier that is not generically solvable modulo a prime is \(u=1\), with success probability \(1/\ell\) instead of one. Along products of the first few primes this exponent can be arbitrarily small, at the cost of fixing a larger depth \(R\).

At \(R=4\) a negative \(t\) has the following exact fixed-point proportions:
\[
 \begin{array}{c|c}
   t\text{ in }\mathbb Q^\times\text{ modulo fourth powers} & 1-\delta_{4,t}\\ \hline
   t\text{ not the negative of a square} & 3/8\\
   t\text{ the negative of a square, not in the class of }-4 & 1/4\\
   t\text{ in the class of }-4 & 1/2 .
 \end{array}
\]
Indeed over \(\mathbb Q(i)\) the relative degree is 4 in the first case: a relative group of order at most 2 would put \(\alpha^2\) in \(\mathbb Q(i)\), forcing \(t\) to be a negative rational square. Thus the affine group is full. In the second case \(\alpha^2\in\mathbb Q(i)\), but \(\alpha\notin\mathbb Q(i)\): for \((x+iy)^4<0\) rational with \(x,y\in\mathbb Q\), one must have \(x=\pm y\ne0\), giving the class of \(-4\). The relative order is 2, and among its two translations only the identity fixes a root. Both elements in the conjugation coset have odd translation labels (conjugation fixes no root because \(t<0\)), so neither fixes a root. In the last case the group has order 2 and precisely the identity fixes a root. These are stronger owner cutoffs for fixed quartic classes, not just for small quadratic kernels.

## A cyclotomic gap for the lower ray at a perfect-power shift

Fix an even depth \(R\ge2\) and a positive integer \(d_0\), and take \(c=d_0^R\), in particular \(c=1\). Let \(q=(F+c)/p^R\) for an actual prime \(p>n\), and suppose \(q=k^R-r\) with \(r>0\) and \(k\ge1\). Put \(S=(pk)^R-F=c+p^Rr\), with positive \(R\)-power-free part \(t\). There exists \(\eta_R>0\) such that, if \(t\le n^{\eta_R}\), then
\[
                         r\gg_{R,c} p^{\,R(R/\varphi(R)-1)} .       \tag{4}
\]
Thus if \(k^R\) is the first \(R\)-th power strictly above \(q\), a small power-free residual kernel forces
\[
                  p\ll_{R,c}
                  F^{\frac{(R-1)\varphi(R)}{R(R^2-\varphi(R))}} .
\]
The exponent is \(1/6\) at square depth and \(3/28\) at quartic depth. This uses the closest upper power only for the last conclusion. There is no claim that the kernel is small for an arbitrary cofactor.

To see the small-kernel reduction, use the [two-sided ray proof's derangement and conductor argument](factorial-two-sided-power-cofactor-rays.md#finding-a-derangement-prime-within-the-factorial-interval) on \(X^R-t\). If there is a derangement then, for small enough \(\eta_R\), it supplies an unramified prime in \((n/2,n]\) with no root. The general valuation congruence just proved would require \(R\mid v_\ell(F)=1\), impossible. Thus \(S=w^R\) or, only when \(8\mid R\), \(S=(\sqrt2 w)^R\). For a ray above \(k^R\) the residual \(S\) would instead be negative for large \(n\), so neither class is possible. The ordinary square case of forcing a gap from a perfect-square residual is already in the [earlier near-square note](factorial-near-square-residual-kernels.md#consequences-for-actual-square-divisor-cofactors); here the exponent comes from the degree of the one contributing cyclotomic factor, with the Wang class included.

For the lower ray put \(\alpha=w\) or \(\sqrt2 w\) according to the type. We have \(\alpha^R-d_0^R=p^Rr\). Reduce \(\alpha/d_0\) modulo any prime ideal over \(p\) in \(\mathbb Q(\alpha)\); \(p>n\) is unramified and coprime to \(R d_0\) for large \(n\). The residue has some order \(h\mid R\), so the unique vanishing homogeneous cyclotomic factor is \(\Phi_h(\alpha,d_0)\), in which the valuation at that prime ideal is at least \(R\). In the pure case it is a nonzero integer of size \(O_{R,c}(w^{\varphi(h)})\), divisible by \(p^R\). In the Wang case with \(4\mid h\), \(\Phi_h(X,d_0)\) is even in \(X\) (negating a primitive \(h\)-th root preserves its order), so the factor is again such an integer. If \(4\nmid h\), use its product with the conjugate: this nonzero integer has degree \(2\varphi(h)\) in \(w\), still at most \(\varphi(R)\) since \(8\mid R\) and \(h\mid R\). In every case the contributing integer has size \(O_{R,c}(w^{\varphi(R)})\) and is divisible by \(p^R\). It follows that \(S\gg_{R,c}p^{R^2/\varphi(R)}\), hence (4). For the closest power, \(r\ll_R q^{1-1/R}\) by the ordinary gap upper bound, giving the displayed owner exponent.

## A higher-power kernel inventory at fixed depth

Fix \(R\ge2\), the multipliers \(a,b\), and \(c\). This paragraph also permits odd \(R\), and either sign of \(S\ne0\). Write \(t\) for the \(R\)-power-free representative of \(S\), and put
\[
                             A_R=(1-1/R)\tau(R),
\]
where \(\tau(R)\) is the number of positive divisors of \(R\). For any fixed \(0<B<A_R\) and \(\epsilon>0\), the number of possible representatives \(|t|\le n^B\) at one \(n\), over all actual centers in this note, is
\[
                                  O(n^{B/A_R+\epsilon}).
\]
In contrast to the quadratic inventory above, this concerns the full higher-power representative, even when many such representatives share the same quadratic class. It does not require the residual or the center to be small.

Indeed, at every prime \(\ell\nmid a b R\) with \(R\nmid v_\ell(F)\), either \(\ell\mid t\) or \(t\) is a nonzero \(R\)-th power modulo \(\ell\). Otherwise the valuation of \((bpk)^R-tz^R\) would be divisible by \(R\), by the same no-cancellation argument as above, contradicting the valuation of \(a b^{R-1}F\). Thus the allowed residues for \(t\) number
\[
                         \nu_\ell=1+\frac{\ell-1}{\gcd(R,\ell-1)}.
\]
Use test primes \(n^\alpha<\ell\le n^\theta\) with \(0<\alpha<\theta<1\), restricted to \(R\nmid v_\ell(F)\). The [weighted factorial valuation distribution](factorial-valuation-mass-pell-primitivity.md) gives, in each fixed reduced prime progression \(u\bmod R\), log weight \((\log\ell)/\ell\) of this restriction equal to
\[
                      (1-1/R)\frac{\theta-\alpha}{\varphi(R)}
                                    \log n+o(\log n).
\]
For this truncated form of the result one simply retains dyads in the indicated prime range before summing the same uniform per-dyad Fourier estimates; the boundary bands of total exponent length \(O(\delta)\) can again be discarded and then \(\delta\) sent to zero. Since \(1/\nu_\ell=\gcd(R,\ell-1)/\ell+O_R(\ell^{-2})\), the larger-sieve denominator sum is
\[
                         \sum_{\ell\ {\rm test}}\frac{\log\ell}{\nu_\ell}
                           = A_R(\theta-\alpha)\log n+o(\log n).
\]
Here the mean of \(\gcd(R,u-1)\) over reduced \(u\) is \(\tau(R)\): expand \(\gcd(R,u-1)=\sum_{d\mid R,\ u\equiv1\bmod d}\varphi(d)\), and each congruence has frequency \(1/\varphi(d)\).

Now take \(B/A_R<\theta<\min(1,B/A_R+\epsilon)\) and \(\alpha\) small enough for \(A_R(\theta-\alpha)>B\). If the candidate set has size \(J\), its ordered pairs in a common residue at \(\ell\), excluding the diagonal, number at least \(J^2/\nu_\ell-J\) by Cauchy–Schwarz. On the other hand the sum of \(\log\ell\) for agreeing primes for any distinct pair is at most \(\log(2n^B)\), since those primes divide its nonzero difference. Summing gives
\[
          J\left(\sum_{\ell\ {\rm test}}\frac{\log\ell}{\nu_\ell}
                         -\log(2n^B)\right)
                  \le \sum_{\ell\ {\rm test}}\log\ell-\log(2n^B).
\]
The denominator is \(\gg\log n\) and the numerator \(O(n^\theta)\), proving the asserted inventory. At \(R=2^j\), \(A_R=(1-2^{-j})(j+1)\).

The divisibility in (1) uses the actual \(p^R\)-cofactor and controls its specified center only. None of these restrictions rules out a lone arbitrary square divisor of a fixed translated factorial.
