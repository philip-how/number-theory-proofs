# Simultaneous positive neutral-layer peeling of an actual factorial

*AI-assisted proof note, checked in separate mathematical review passes. The result concerns a positive subproduct of the exact factorial, not an arbitrary smooth replacement. It does not establish a full neutral partition or exclude unrestricted square divisors.*

## Theorem

Fix \(c>0\) and \(0<\theta<1/3\). For every sufficiently large fixed \(B\) (depending also on \(\theta\)), there is a fixed \(\gamma<1\), as close to 1 as needed, with the following property. Put \(P=n^B\). For all but \(o(P/\log P)\) primes \(p\in[P,2P]\), the actual factorial \(N=n!\) admits an exact factorization
\[
 N=R\prod_{i=1}^J b_i,\qquad b_i=1+p t_i,\quad
 0<t_i\le P/n,\qquad \sum_i t_i\le P^{2/3+\theta}<p/(2c).
\]
The product of the \(b_i\) contains all but \(o(n/\log n)\) occurrences (counting valuations) of primes \(d>n^\gamma\) in \(N\). In particular,
\[
 \log R\le(\gamma+o(1))n\log n.
\]
Each block contains exactly one target prime \(d>n^\gamma\), to exponent one; all its other prime factors are at most \(n^{1/10}\).

If one of these primes \(p\) is an actual square divisor witness, \(p^2\mid N+c\), there consequently exist at least
\[
 \tau(n!)\exp(-o(n/\log n))
\]
distinct positive divisors \(R'\) of \(N\), where \(\tau\) is the divisor-counting function, with \(\log R'\le(\gamma+o(1))n\log n\) and \(v_p(R'+c)=1\). This is a descent to a family of actual divisors, not an exclusion of the square witness itself.

## 1. Distribution input

Use [Drappeau, Granville and Shao, Theorem 1.2](https://arxiv.org/abs/1704.04831) for smooth-supported multiplicative functions. Fix a large error exponent \(A=12\), a small positive \(\varepsilon\), and \(\eta=1/10\). Put
\[
 y=n^\eta,\qquad x=P^{5/3+\theta/2},\qquad
 f(a)=\mu^2(a)1_{P^+(a)\le y},\qquad F(z)=\sum_{a\le z} f(a).
\]
Here \(f(1)=1\). The Euler factor \(1+T\) at primes at most \(y\), and \(1\) otherwise, puts \(f\) in the class \(\mathcal C\) of that theorem. For \(B\) sufficiently large all its hypotheses hold both at length \(x\) and at \(z=x/q\) for any prime \(q\le y\): the fixed positive power \(y\) is within the stipulated smoothness range; the denominators \(d\) and \(dq\), for \(d\le n\), are at most \(z^\delta\); and \(2P\le z^{3/5-\varepsilon}\), by choosing \(\varepsilon\) sufficiently small in terms of \(\theta\) before \(B\). The lower smoothness threshold is automatic in this fixed-power regime.

The standard Dickman asymptotic for smooth integers, followed by squarefree inclusion-exclusion, gives
\[
 F(x)\sim \frac{\rho(B(5/3+\theta/2)/\eta)}{\zeta(2)}x.
\]
Indeed truncate the expansion \(\mu^2(a)=\sum_{r^2\mid a}\mu(r)\) at \(r\le(\log n)^2\). Its discarded absolute contribution is \(O(x/(\log n)^2)\); retained \(r\) are \(y\)-smooth, and the Dickman arguments differ from \(B(5/3+\theta/2)/\eta\) by \(o(1)\), uniformly. The same assertion with a positive coefficient bounded away from zero applies for \(x/q\le x\), \(q\le y\), since the corresponding arguments range over a fixed compact interval. Constants may depend on \(B\).

Theorem 1.2 allows a small exceptional set of primitive characters. Its construction in the proof of that theorem includes the conductor-one character: the positive principal sum is of order \(x\), so meets the large-character-sum threshold there. For prime moduli \(p\in[P,2P]\) every other inducing primitive character has conductor \(p\); thus only polylogarithmically many primes have an exceptional correction. At these primes the ordinary progression count and its main term are both \(O(z/P+1)=O(z/P)\) since \(z\gg P\). They can be restored to the error sum at negligible cost. Consequently for \(z=x\) or \(z=x/q\), and the corresponding residue denominator \(h=d\) or \(dq\), uniformly,
\[
 \sum_{P\le p\le2P\atop p\ {\rm prime}}
 \left|\sum_{ha\equiv1\pmod p\atop a\le z}f(a)-\frac{F(z)}{p-1}\right|
 \ll_B z/(\log n)^A. \tag{1}
\]
All supported numbers are automatically coprime to \(p>y\), so the principal main term is exactly as written.

## 2. Choosing blocks without exceeding any factorial valuation

Choose \(\gamma>\max(\eta,1/2)\) later. The targets are the labeled occurrences of primes \(n^\gamma<d\le n\) in \(N\). Write \(w_d=\lfloor n/d\rfloor=v_d(N)\), and \(M=\sum_d w_d\). By the prime number theorem and prime reciprocals,
\[
 M=(\log(1/\gamma)+o(1))n.
\]
A candidate for one occurrence of \(d\) is \(b=da\) where \(a\le x\), \(f(a)=1\), \(da\equiv1\bmod p\). It has the required form and carry because \(d>y\), \(b>1\), and \(b\le nx=nP^{5/3+\theta/2}\le P^2/n\) for sufficiently large \(B\).

By (1) at length \(x\), for each \(d\), outside \(O_B(P/(\log n)^A)\) primes, the candidate set has size at least \(\kappa_B x/P\) for some \(\kappa_B>0\). Weight by \(w_d\) and sum. The average number of unsupported occurrences over the primes in \([P,2P]\) is \(O_B(M/(\log n)^{A-1})\). Apart from a proportion \(o(1)\) of these primes, it is at most \(M/(\log n)^3\). Omit unsupported occurrences.

For a prime \(q\le y\), the number of candidates \(a\) for \(d\) containing \(q\) is at most the number of squarefree \(y\)-smooth \(a'\le x/q\) with \(dq a'\equiv1\bmod p\). This follows by writing \(a=qa'\) and dropping the constraint \(q\nmid a'\). Let \(\Delta_{d,q}(p)\) denote the ordinary discrepancy at this latter residue and length. If we choose one uniform candidate independently per supported occurrence, the probability that a given block uses \(q\) is bounded by
\[
 C_B/q+C_B(P/x)|\Delta_{d,q}(p)|
\]
with a fixed \(C_B\ge1\), since \(F(x/q)\le x/q\) and the candidate count has its stated lower bound.

Let \(U_q\) be the number of sampled partner occurrences of \(q\), with mean \(\mu_q\). Each candidate is squarefree in its partners, hence \(U_q\) is a sum of independent Bernoulli variables. We have
\[
 \mu_q\le C_B M/q+E_q(p),\qquad
 E_q(p)=C_B(P/x)\sum_d w_d|\Delta_{d,q}(p)|.
\]
Summing (1) and using \(\sum_{q\le y}\log q/q=O(\log y)\) gives
\[
 \sum_{p\in[P,2P]\atop p\ {\rm prime}}\sum_{q\le y\atop q\ {\rm prime}} E_q(p)\log q
 \ll_B PM\log y/(\log n)^A.
\]
Therefore, for a relative density-one set of primes in this interval,
\(\sum_q E_q(p)\le M/(\log n)^3\), by Markov's inequality and \(\pi(2P)-\pi(P)\asymp P/\log P\). Intersect this set with the one from the base-candidate estimate.

Now choose \(\gamma\) sufficiently close to 1 that \(C_B\log(1/\gamma)<1/16\) and \(\log(1/\gamma)<1/(4c)\). For large \(n\), \(C_BM/q\le v_q(N)/4\) for all \(q\le y\), since \(v_q(N)\ge\lfloor n/q\rfloor\ge n/(2q)\). Declare \(q\) bad if \(E_q(p)>v_q(N)/4\). For such primes, \(\mu_q\le2E_q(p)\). The expected number of sampled blocks meeting any bad prime is consequently at most \(2M/(\log n)^3\). With probability tending to 1 there are at most \(M/(\log n)^2\) such blocks.

For each good \(q\), \(\mu_q\le v_q(N)/2\). A Chernoff bound gives
\[
 \Pr(U_q> v_q(N))\le \exp(-c_0 v_q(N))
 \le\exp(-c_0 n^{1-\eta}/2)
\]
for an absolute \(c_0>0\). The union bound over \(q\le y\) tends to zero. Hence there is a realization simultaneously meeting the good capacities and having few bad blocks. Delete the latter blocks in that realization. No bad prime is used, and good capacities remain satisfied. The target prime capacities were respected from the outset because the target labels number \(v_d(N)\) and are distinct from the partner primes. The product of the retained blocks thus divides \(N\) as an exact integer, without any fractional exponents.

The count of discarded or unsupported occurrences is \(O_B(n/(\log n)^2)=o(n/\log n)\). More precisely, the total carry is at most \(Mnx/P\ll n^2P^{2/3+\theta/2}\le P^{2/3+\theta}<p/(2c)\) for large \(n\), since \(M=O(n)\) and \(B>4/\theta\). Also
\[
 \sum_{n^\gamma<d\le n\atop d\ {\rm prime}}w_d\log d
 = (1-\gamma+o(1))n\log n,
\]
by partial summation and the bounded total floor error \(O(n)\). The missing target mass is \(o(n)\). Stirling's formula now proves the bound on \(\log R\).

## 3. Consequence for an actual square witness

For any nonempty subset \(I\) of the retained blocks write \(R_I=N/\prod_{i\in I}b_i\) and \(S_I=\sum_{i\in I}t_i\). If \(p^2\mid N+c\), then
\[
 R_I+c\equiv cp S_I\pmod {p^2}.
\]
Since \(0<cS_I\le c P^{2/3+\theta}<p/2\), the valuation is exactly one and its first nonzero quotient digit is confined to that sublinear interval. In particular successively removing the blocks produces a chain of \(\Theta(n)\) actual divisors with distinct increasing first quotient digits \(cS_I\).

We can in fact retain essentially the logarithmic entropy of the full divisor lattice. Put \(z=n/(\log n)^3\), which exceeds \(n^\gamma\) eventually. Always remove every retained block with target \(d\le z\). For each prime target \(d>z\), let \(w'_d\) be its number of retained occurrences, and choose an arbitrary count \(0\le j_d\le w'_d\) to remove, using a fixed ordering of that prime's blocks. The fixed part is nonempty for large \(n\). All these divisors are distinct because the choices are recorded by the resulting exponent of each prime \(d>z\), with no other block containing that target. The number is
\[
 Q=\prod_{z<d\le n\atop d\ {\rm prime}}(w'_d+1).
\]
The number of occurrences with \(d>z\) is at most \(n\sum_{z<d\le n}1/d=O(n\log\log n/\log n)\), by the PNT upper bound on each of \(O(\log\log n)\) dyadic intervals. Hence omitting any of these blocks from the full removal adds only \(O_B(n\log\log n)=o(n\log n)\) to the residual logarithmic height, since each block is at most \(P^2/n\).

Also
\[
 \log\tau(N)=\sum_{q\le n\atop q\ {\rm prime}}\log(v_q(N)+1).
\]
Primes \(q\le z\) contribute \(O(\pi(z)\log n)=O(n/(\log n)^3)=o(n/\log n)\) by \(v_q(N)\le n\). Above \(z\), replacing \(v_d(N)\) by \(w'_d\) lowers the sum by at most \(\log 2\) per discarded occurrence, hence \(o(n/\log n)\). It follows that \(\log Q=\log\tau(N)-o(n/\log n)\). Since the primes in \((n/2,n]\) alone contribute \(\gg n/\log n\) to \(\log\tau(N)\), this is also \((1-o(1))\log\tau(N)\). Every divisor in this family has the stated logarithmic height and exact valuation, with its first quotient digit at most \(cP^{2/3+\theta}\).

This large family should not be mistaken for a positive fraction of all divisors: the factor \(\exp(-o(n/\log n))\) may tend to zero very rapidly. Nor does it imply that an actual witness is among the density-one good set of primes.

## 4. Exhausting prescribed small-prime valuations exactly

The conclusion for the full residual can be strengthened to \(\gcd(R,6)=1\), or indeed to coprimality to any prescribed fixed finite prime set \(\mathcal S\). This needs a modification rather than simply rerunning the squarefree-partner construction. In the latter format each positive block consumes at most two copies of 2, and the number of blocks is at most \(\log(N)/\log(p+1)\le(1/B+o(1))n\). At \(B>2\) it cannot remove all of \(v_2(N)=(1+o(1))n\). Introduce fixed prime-power packets instead.

Replace \(f(a)\) by \(f(a)1_{(a,\prod_{s\in\mathcal S}s)=1}\). This is still in \(\mathcal C\). Its Dickman main coefficient is multiplied by \(\prod_{s\in\mathcal S}s/(s+1)>0\), by the same truncated squarefree expansion and ordinary inclusion-exclusion at the fixed primes. Define the baseline constant \(C_B\) for this support before choosing \(\gamma\), small enough that \(C_B M/q\le v_q(N)/8\) for large \(n\). Now fix an integer \(K\) larger than \(2/(\log(1/\gamma))\). Allow each target occurrence to choose a multiplier
\[
 m_{\mathbf e}=\prod_{s\in\mathcal S}s^{e_s},\qquad 0\le e_s\le K.
\]
For every such label and multiplier seek \(b=d m_{\mathbf e} a\), with \(d m_{\mathbf e}a\equiv1\bmod p\). The multipliers are bounded constants as \(n\to\infty\); all the distribution hypotheses and estimates (1) still apply for \(h=d m_{\mathbf e}\) or \(d m_{\mathbf e}q\), with unchanged positive main-scale constants. The finite number of multipliers just changes constants in the summed discrepancies, not the baseline candidate-ratio constant. By summing the base errors for every multiplier, all but \(O(M/(\log n)^3)\) target occurrences have a large candidate set for **every** multiplier, at a relative density-one set of primes.

For \(q\notin\mathcal S\), take the maximum over these choices in the per-label probability bound. It is at most \(C_B/q\) plus the sum of the nonnegative discrepancy terms over the fixed multiplier menu. Sum over target labels to obtain a bound \(C_B M/q+E_q^*(p)\), with \(\sum_q E_q^*(p)\le M/(\log n)^3\) for almost all the primes, exactly as before. Declare \(q\) bad if \(E_q^*(p)>v_q(N)/8\). Summed over the bad primes, the upper bounds are at most \(2\sum E_q^*(p)\). Consequently the number of labels for which some multiplier has probability greater than \(1/2\) of touching any bad prime is \(O(M/(\log n)^3)\). Drop those labels, then condition *every* candidate set for every surviving label and multiplier to avoid all bad primes. This costs at most a factor two in the probability bounds and leaves nonempty sets.

Only now choose the exponent packets for the surviving labels. There are \(M-o(n/\log n)\) labels and their capacity \(K\) for each prescribed \(s\) exceeds \(v_s(N)\le n\) in aggregate, by the choice of \(K\). For each prescribed prime independently allocate integers in \([0,K]\) with total exactly \(v_s(N)\), which is possible by filling successive label capacities. Every resulting packet is allowed. Sample independently from the corresponding conditioned partner sets. All nonprescribed good primes have total expected usage at most \(2(C_B M/q+E_q^*)\le v_q(N)/2\). There are no bad primes in any partner set. The same Chernoff argument now supplies a realization respecting all capacities **without dropping any block after allocating the packets**. The chosen blocks exhaust the prescribed primes exactly, since no random partner or target uses them. Their height is at most a fixed constant times \(nx\), harmless in the earlier estimates on individual and total carry. All but \(o(n/\log n)\) target occurrences are retained and the full residual has the stated height and is coprime to \(\prod_{s\in\mathcal S}s\). The entropy-family consequence also holds with these blocks (their varying subsets need not exhaust the prescribed primes), since the target-prime decoding is unchanged.

This reaches the residual coprimality requirement of the exact lift certificate for \(c=2,3\), but not its small residual quotient requirement. The residual can remain factorial-scale in height, and the proof does not exclude any such actual square witness.


## Scope

This gives a positive partial construction complementary to the [necessary carry estimates](factorial-neutral-block-lift-budgets.md), rather than merely another obstruction to partitioning. The residual still has factorial-scale logarithmic height; no exact partition down to a polynomial residual is proved. Moreover the exceptional set is measured among primes in a dyadic interval, **not** among the unknown prime-square witnesses. Nothing here proves that any fixed shifted factorial is squarefree infinitely often.
