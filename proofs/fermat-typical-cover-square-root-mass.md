# Typical square-root mass forced by an actual Fermat prime-rank cover

*AI-assisted partial result, 23 December 2026. A consequence of hypothetical finite squarefree occurrence, not a proof of that hypothesis or its negation.*

For positive integer \(A\), write \(b(A)=\prod_p p^{\lfloor v_p(A)/2\rfloor}\). Fix a finite nonempty palette \(S\) of colors having squarefree Fermat seeds \(F_s=2^{2^s}+1\), and put \(t=|S|\). Suppose for every \(s\in S\), all sufficiently large odd primes \(r\) give nonsquarefree \(2^{2^s r}+1\). Set \(M=2^{1+\max S}\), \(B(m)=b(2^{Mm}-1)\) for odd \(m\). For a one-color palette we may instead set \(B(m)=b(2^{2^s m}+1)\).

**Unconditional consequence of the cover.** For every fixed \(\epsilon>0\),
\[
 B(m)\ge m^t\exp\{(t/2-\epsilon)(\log\log m)^2\}
\tag{1}
\]
on a set of relative natural density one among odd integers. The bound already holds for the product of one actual primitive Wieferich owner per sufficiently large prime divisor of \(m\) per color, each counted once (native depth at least two), without ordinary square factors or extra LTE depth.

**Stronger consequence under Dedekind GRH.** Assume Dedekind GRH for the splitting fields specified in the companion-chain proof. There exists \(C_S>0\) such that for all sufficiently small fixed \(u>0\),
\[
 \limsup_{X\to\infty}\frac{\#\{m\le X:m\text{ odd},\ B(m)\le m^{t+u}\}}{\#\{m\le X:m\text{ odd}\}}\le C_Su.
\tag{2}
\]
Consequently for every function \(f(m)\to\infty\), \(B(m)>m^{t+1/f(m)}\) on a density-one set. A positive relative upper natural-density set with \(B(m)\le m^{t+o(1)}\) would therefore refute the cofinite prime-rank cover under GRH. In particular it would imply infinitely many squarefree prime-rank rows in at least one color. For \(t=1\), the assertion tests the actual plus shift itself.

The earlier [companion-chain amplification](fermat-prime-companion-chain-amplification.md) gives large square-root parts on specially engineered exponents using extra ordinary-prime witnesses. Here the lower bounds apply to typical integer multipliers and use only the true Wieferich owners forced by the prime-rank cover.

## 1. Actual owner transfer

Choose \(r_0\) exceeding every finite exception to the cover and all prime divisors of the seeds \(F_s\). For every odd prime \(r>r_0\) and color \(s\in S\), some \(p=p_{r,s}\) is a repeated prime of \(2^{2^s r}+1\). Its exact order must be \(C_s r\), where \(C_s=2^{s+1}\): from the plus sign the order has exactly this dyadic part and odd part either 1 or \(r\). In the former case \(p\mid F_s\), and LTE with the squarefree seed and \(r\ne p\) gives valuation one, contradiction. Thus \(p=1+C_srk_{r,s}>r\), \(k_{r,s}\ge1\), and \(p^2\mid 2^{p-1}-1\) by exponentiation from the plus row. These primes are distinct for all different pairs \((r,s)\), because their orders differ. Whenever an odd \(m\) is divisible by \(r\), we have \(p_{r,s}^2\mid 2^{2^s m}+1\mid2^{Mm}-1\), since \(m/r\) is odd. Therefore
\[
 \log B(m)\ge t\sum_{r\mid m,r>r_0}\log r+\sum_{s\in S}\sum_{r\mid m,r>r_0}\log k_{r,s}.
\tag{3}
\]
All sums over \(r\) are over odd primes. This holds for any choice of one owner per pair.

For the rest of the proof draw \(m\) uniformly among odd positive integers at most \(X\). Put
\[
 D(m)=\log m-\sum_{r\mid m,r>r_0}\log r\ge0.
\]
Uniformly in \(X\ge3\), \(\mathbb E D(m)=O_{r_0}(1)\): for any odd \(d\le X\), the probability \(d\mid m\) is at most \(2/d\); sum the finitely many omitted first powers and \(\sum_r\sum_{a\ge2}\log r/r^a<\infty\). In particular \(D(m)=o_{\mathbb P}((\log\log X)^2)\), where \(o_{\mathbb P}\) means convergence in probability at the indicated scale. Also \(m\ge X^{1/2}\) outside a set of probability \(O(X^{-1/2})\), and \(\log m/\log X\to1\) in probability.

## 2. Elementary small-index sieve and typical additive mass

For fixed color \(s\), an odd prime \(r\in(R,2R]\) admitting ANY exact-order owner \(p=1+C_srk\) with \(1\le k\le K(R)=\log R/\log\log R\) belongs to the two-prime linear-forms sieve for \(r,C_skr+1\). The standard dimension-two upper-bound sieve gives
\[
 \#\{R<r\le2R:r,\ C_skr+1\text{ prime}\}
 \ll_s \frac{k}{\varphi(k)}\frac{R}{(\log R)^2}
\]
uniformly for this \(k\) range. The singular-series factor is \(O_s(k/\varphi(k))\): at each odd prime not dividing \(C_sk\) two distinct residue classes are forbidden, otherwise one; at 2 exactly one. For completeness, take quadratic Selberg weights supported on squarefree moduli \(\le Z=R^{1/20}\), with \(|\lambda_d|\le\prod_{\ell\mid d}(1-g(\ell))^{-1}\le d^2\), where \(g(\ell)\) is the forbidden fraction. The main term is the reciprocal optimizing sieve denominator times \(R\), and the total progression remainder is \(O(Z^8)=O(R^{2/5})\), from at most \(Z^2\) coefficient pairs, product of weights at most \(Z^4\), and progression count remainder at most \(2^{\omega([d,e])}\le Z^2\). Restricting to primes \(\le R^c\) for small absolute \(c>0\), the full Euler mass has mean log modulus \(O(c\log R)\), so at least half lies below \(Z\) by Markov. The product of local survival fractions is \(\ll_s(k/\varphi(k))(\log R)^{-2}\) by Mertens and the convergent second-order correction product. Both counted prime forms exceed the sifting primes. This also follows from the standard two-linear-form estimate used in [superquadratic ordinary rank factors](dyadic-superquadratic-ordinary-prime-ranks.md).

Since \(\sum_{k\le K}k/\varphi(k)\ll K\), by expansion into the convergent mean divisor sum \(\sum_d\mu^2(d)/(d\varphi(d))\), the exceptional union over all colors contains \(O_S(R/(\log R\log\log R))\) prime ranks. Using the dyadic blocks \(R=2^j\) defines a set \(E\) of bad prime ranks with this block bound. Every sufficiently large \(r\notin E\) has each actual owner's \(\log k_{r,s}\ge(1-o(1))\log\log r\).

Define \(w(r)=\log\log r\) and \(A(m)=\sum_{r\mid m,r>r_0}w(r)\). The prime number theorem and partial summation give
\[
 \sum_{r\le Y,r>r_0}\frac{w(r)}r=\tfrac12(\log\log Y)^2+o((\log\log Y)^2),\qquad
 \sum_{r\le Y}\frac{w(r)^2}r=O((\log\log Y)^3).
\]
For concentration restrict the sum to \(r\le X^{1/4}\). Divisibility probabilities are \(1/r+O(1/X)\), and joint probabilities for distinct odd primes \(r,q\) are \(1/(rq)+O(1/X)\). The variance of the restricted sum is therefore \(O((\log\log X)^3)+O(X^{-1/2}(\log\log X)^2)\), by the bound of \(X^{1/4}\) terms. Its mean is \(\frac12(\log\log X)^2+o((\log\log X)^2)\). At most four primes exceeding \(X^{1/4}\) can divide \(m\le X\), contributing \(O(\log\log X)\). Thus Chebyshev yields \(A(m)=(\frac12+o_{\mathbb P}(1))(\log\log X)^2\).

The expected exceptional weight is at most \(2\sum_{r\le X,r\in E}w(r)/r=O_S(\log\log X)\), by the dyadic bound (block \(R=2^j\) contributes \(O_S(1/j)\)). Markov makes this \(o_{\mathbb P}((\log\log X)^2)\). For any fixed \(\eta>0\), every sufficiently large good \(r\) has the owner log-indices of all colors at least \((1-\eta)w(r)\). Removing the bounded contribution of the remaining finitely many primes, (3) gives (1) by taking \(\eta\) arbitrarily small and using \(D(m)=o_{\mathbb P}((\log\log X)^2)\). Finally \(\log\log m/\log\log X\to1\) in probability, so the stated event depends on \(m\) alone.

## 3. GRH polynomial-height exclusion and lower tail

The uniform estimate proved in the [companion-chain amplification GRH section](fermat-prime-companion-chain-amplification.md) states, for \(0<\delta\le1/1000\) and one fixed color,
\[
 \#\{R<r\le2R:r\text{ prime, some exact-order }p=1+C_s rk,\ k\le R^\delta\}
 \ll_s \frac{\delta R}{\log R}+\frac{R}{(\log R)^2}.
\tag{4}
\]
It counts completely split primes in \(\mathbb Q(\zeta_{C_sk},2^{1/k},\zeta_d)\) for squarefree \(d\) coprime to \(C_sk\) and applies Selberg sieve to \(r\). Its main-term sum over indices is controlled by \(\sum_{k\le R^\delta}k/\varphi(k)^2\ll1+\delta\log R\); the uniform error is power saving throughout the stated \(\delta\) range. Thus the constant in (4) is independent of \(\delta\). Take the exceptional union over \(S\), defining \(E_\delta\) by the cutoff \(k\le R^\delta\) on each dyadic block. For \(r\notin E_\delta\) and \(r>r_0\), every selected owner has \(\log k_{r,s}>\delta(\log r-\log2)\).

Set \(L_\delta(m)=\sum_{r\mid m,r\in E_\delta,r>r_0}\log r\). Divisibility probabilities bounded by \(2/r\) and (4) give
\[
 \mathbb E L_\delta(m)\ll_S\delta\log X+\log\log X,
\tag{5}
\]
each dyadic block contributing \(O_S(\delta+1/\log R)\). Also \(\mathbb E\,\omega(m)=O(\log\log X)\) by summing reciprocal-prime probabilities. Hence pointwise (3) gives
\[
 \log B(m)\ge(t+t\delta)\log m-t(1+\delta)D(m)-t\delta L_\delta(m)-t\delta(\log2)\omega(m).
\tag{6}
\]
For fixed \(u>0\) sufficiently small put \(\delta=4u/t\le1/1000\). Outside probability \(o(1)\) we have \(\log m\ge\frac12\log X\) and \(t(1+\delta)D(m)+t\delta(\log2)\omega(m)\le u\log m\), by Markov and the expectation bounds. If \(\log B(m)\le(t+u)\log m\), (6) requires \(t\delta L_\delta(m)\ge2u\log m\), i.e. \(L_\delta(m)\ge\frac12\log m\ge\frac14\log X\). By Markov and (5), its probability is \(O_S(\delta)+o(1)=O_S(u)+o(1)\). This proves (2). For every eventually positive \(f\to\infty\), the event \(B(m)\le m^{t+1/f(m)}\) is eventually contained in each fixed-\(u\) event, so its relative upper natural density is zero on letting \(u\downarrow0\).

Neither the cover hypothesis nor the matching upper bounds on \(B(m)\) are established. This result gives quantitatively large square-root mass as a necessary consequence of cofinite nonsquarefreeness at prime ranks, but does not exclude a single unrestricted primitive Wieferich owner or settle the fixed-shift Erdős #1102 problem.
