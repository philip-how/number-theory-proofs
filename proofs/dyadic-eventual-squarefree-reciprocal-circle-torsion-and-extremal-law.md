# Reciprocal inverse-Fermat-quotient circle identity and extremal bank laws

This is an alternate arithmetic/combinatorial refinement of the inverse-Fermat-quotient circle obstruction. It uses the same hypothetical actual eventual-squarefree premise and the elementary rank-two estimates, not spectral bounds. The new ingredient is the nonzero rational limit of the reciprocal row's circle identity. It forces torsion from the shift itself (not just from its prime bank), strengthens the quantitative real-circle spread, and at the minimal logarithmic prime-bank scale determines a limiting distribution of actual reciprocal cofactors and Fermat-quotient signatures.

Let c>1 be odd and suppose \(N_n=2^n+c\) is squarefree for all sufficiently large n. Therefore every original row and every reciprocal row \(R_n=c2^n+1\) is squarefree (periodic square hits and inversion modulo the corresponding prime-square order). Their actual prime sets coincide; let \(B\) denote that bank. Each \(p\in B\) is odd, coprime to \(2c\), base-2 Wieferich and ordinary to c. Put \(d_p=\operatorname{ord}_p2\) and \(q_p(c)=(c^{p-1}-1)/p\), with its nonzero residue modulo p understood. Let \(w_p\in\{1,\ldots,p-1\}\) be the inverse of \(-c q_p(c)\) modulo p, and \(x_p=w_p/p\in\mathbb R/\mathbb Z\). This is precisely the coordinate of the earlier inverse-Fermat-quotient circle note.

## 1. Exact reciprocal circle identity

The earlier original-row identity is
\[
\sum_{p\mid N_n}x_p=\frac1{N_n}\quad\text{in }\mathbb R/\mathbb Z.
\]
There is also the exact reciprocal identity
\[
\boxed{\displaystyle
\sum_{p\mid R_n}x_p=\frac{2^n}{R_n}
\quad\text{in }\mathbb R/\mathbb Z.} \tag{R}
\]
Indeed for an actual reciprocal prime \(p\mid R_n\), the congruence \(c2^n=R_n-1\) gives
\[
c^{p-1}\equiv (R_n-1)^{p-1}\equiv1+R_n\pmod{p^2},
\]
using the native W2 condition to remove the \(2^{n(p-1)}\) factor. Thus \(q_p(c)\equiv R_n/p\pmod p\), a p-unit by actual squarefreeness. Consequently \(w_p R_n/p\equiv -c^{-1}\equiv2^n\pmod p\). In the sum \(\sum_{p\mid R_n}w_p R_n/p\), every other term vanishes mod p. CRT over the distinct primes of \(R_n\) gives numerator congruent to \(2^n\) modulo \(R_n\), proving (R). In contrast to the original limiting value zero, the reciprocal circle target tends to \(1/c\) in \(\mathbb R/\mathbb Z\).

## 2. Shift torsion in the accumulation group under logarithmic sparse-bank count

Assume additionally \(|B\cap[1,X]|\le M_0\log_2 X\) for all sufficiently large X, with fixed \(M_0\). Then the reciprocal-rank sum converges:
\[
\sum_{p\in B}1/d_p<\infty .
\]
Indeed the elementary rank-two relation bound gives \(d_p\gg_c(\log p)^2\) for \(p\in B\): choose a nonzero signed relation between 2 and −c of length \(O(\sqrt{d_p})\) by collision of monomials, so p divides a nonzero integer of logarithmic size \(O_c(\sqrt{d_p})\). The logarithmic bank count and dyadic summation in \(\log p\) imply convergence.

Fix any actual reciprocal anchor \(A=R_r\), with \(L=\operatorname{lcm}_{p\mid A}d_p\). Along reciprocal exponents \(n=r+Lt,\ t\ge0\), every anchor prime occurs exactly once. Each outside p either never contacts or has one residue class in t modulo effective rank \(d'_p=d_p/\gcd(d_p,L)\), and \(\sum1/d'_p<\infty\). On profinite Haar t, first Borel–Cantelli gives a finite almost-sure contact sum \(S_\infty(t)\) of the x_p over all occurring primes, including anchors. Its reduced denominator is exactly the product of those primes, as each nonzero w_p survives under CRT. In particular every such denominator is coprime to c and divisible by A. Let \(K\) be the compact accumulation set of the points \(x_p\) as \(p\to\infty\) in B, and \(G=\langle K\rangle\) their abstract generated subgroup of the circle (not necessarily closed).

For every fixed integer \(j\ge0\), write \(K^{\le j}=\{0\}\cup K\cup\cdots\cup jK\). If \(G\) contains no element of order c, then
\[
\Pr_{\rm Haar}\{1/c-S_\infty(t)\in K^{\le j}\}=0
\quad\text{for every }j .
\]
Indeed if \(S_\infty=a/b\) in lowest terms, with \(\gcd(b,c)=1\), the rational point \(1/c-a/b=(b-ca)/(cb)\) has reduced denominator exactly \(cb\). Its order is therefore divisible by c, which by multiplication would supply an element of order c in G, impossible.

We repeat the private-rank compactness proof of the original circle note with target \(1/c\) rather than 0. To make the implication explicit, suppose for some fixed j the last Haar probability is zero. Given \(\delta>0\), choose a small circle-neighborhood of the compact \(K^{\le j}\) which \(1/c-S_\infty\) meets on Haar probability \(<\delta/4\). Choose finite cutoff Z so the truncated sum agrees with \(S_\infty\) except on probability \(<\delta/4\), every tail \(x_p\) is sufficiently close to K, and \(\sum_{p>Z}1/d'_p<\delta/(4(1+C))\) for any preselected fixed \(C\ge1\). Transfer the finite periodic avoidance event to real t≤T with \(o(T)\) error. Since the actual right side of (R) tends to \(1/c\), for \(>(1-\delta)T\) rows (adjusting the initial constants and discarding O(1) early rows) at least j+1 tail factors are required, or their sum would lie near \(K^{\le j}\). Discard all rows hit by any tail p with \(d'_p\le CT\), costing at most
\(\sum_{p>Z,d'_p\le CT}(T/d'_p+1)\le(1+C)T\sum_{p>Z}1/d'_p<\delta T/4\).
The remaining tail factors have periods greater than T and therefore are private to their rows. For \(T\sim\log_2 X/L\) they supply at least \((j+1-o(1))\log_2 X/L\) distinct actual bank primes at most X. This is impossible for \(j\) sufficiently large under the assumed count bound.

Consequently **the accumulation subgroup G must contain an element of order c**, in addition to the earlier proved torsion-prime requirements for every actual bank prime. More precisely, for every reciprocal anchor A and any integer j with \((j+1)/L>M_0\), some sum of at most j accumulation points is a rational of reduced denominator divisible by cA (because the Haar probability above must be positive). The record remains a necessary condition under logarithmic bank sparsity, not a contradiction to arbitrary accumulation sets.

## 3. Logarithmic spread away from grids not divisible by the shift

Under the same sparse-bank assumption, fix any positive integer m with \(c\nmid m\). For every fixed \(\delta>0\) there is a fixed \(\eta>0\) such that, for every fixed \(C\ge1\) and all sufficiently large X, at least
\[
(1-\delta)\log_2 X
\]
distinct actual bank primes \(p\le X\) satisfy \(\|m x_p\|>\eta\) and \(d_p>C\log_2 X-O_c(1)\). Here \(\|\,\cdot\,\|\) is circle distance to the nearest integer. In particular a linear-logarithmic supply has fixed positive distance from any rational grid whose denominator is not a multiple of c. The coefficient can be arbitrarily close to 1, unlike the earlier arbitrary-anchor coefficient \(1/d_{p_0}\) for the original row's target zero.

**Proof.** Use the whole reciprocal exponent line (L=1, no anchor). By rank summability the Haar contact sum \(S_\infty\) is again finite almost surely, rational with denominator coprime to c. Thus \(m(1/c-S_\infty)\notin\mathbb Z\) almost surely, because the reduced denominator of \(1/c-S_\infty\) is divisible by c and \(c\nmid m\). Choose \(\eta_0>0\) so that \(\|m(1/c-S_\infty)\|>3\eta_0\) on Haar measure \(>1-\delta/8\). Choose Z so finite \(S_Z\) agrees with \(S_\infty\) except on measure \(<\delta/8\), and \(\sum_{p>Z}1/d_p<\delta/(8(1+C'))\), where \(C'>C+1\) is fixed. Transfer the finite periodic event to integers \(n\le T\) with o(T) error. The reciprocal target in (R) differs from \(1/c\) by \(o(1)\), so after the bounded initial rows, the triangle inequality requires \(\sum_{p>Z,\ p\mid R_n}\|m x_p\|>\eta_0\) on these rows. Discard low-rank tail occurrences \(d_p\le C'T\) by the same sum bound, at most \(\delta T/8\). The remaining tail factors are private across the block.

Take \(T=\lfloor\log_2((X-1)/c)\rfloor\), so \(R_T\le X\), \(T=\log_2 X-O_c(1)\). There are at most \(M_0\log_2 X\) private tail primes in all. Hence for a fixed integer \(J>8M_0/\delta+1\), fewer than \(\delta T/8\) rows have more than J tail primes for large X. The remaining \(>(1-\delta)T\) rows each supply a distinct private prime with \(\|m x_p\|>\eta_0/J=:\eta\) and \(d_p>C'T\). Replacing \(\delta\) throughout the intermediate estimates by a slightly smaller value absorbs the bounded \(T-\log_2 X\) error in the asserted coefficient. The threshold \(\eta\) depends only on c,m,δ,M_0, not on C. This proves the claim.

## 4. Extremal logarithmic bank: actual inverse-quotient empirical law

Now specialize to odd c>1 with maximal odd perfect-power exponent 1 and c not a fourth power, so the elementary high-order matching coefficient is \(\lambda(c)=1\). Assume the sharper global extremal bound
\[
|B\cap[1,X]|\le (2+o(1))\log_2 X.
\]
(The same holds if the total W2 count has that upper bound.) This is exactly the minimum raw coefficient forced by the elementary original/reciprocal matching theorem. The conclusion below requires this global upper bound, not merely a finite liminf.

Define on profinite Haar \(t\in\widehat{\mathbb Z}\)
\[
Q(t)=\prod_{p\in B:\ I_p(t)=1}p,\qquad
S(t)=\sum_{p\in B:\ I_p(t)=1}x_p\pmod1,
\]
where \(I_p(t)\) is the original tame contact indicator. The product and sum are finite almost surely, by the rank convergence just proved; \(Q=1,S=0\) when no prime occurs. Let \(\mu\) be the probability law of \(-S(t)\) on the circle, and let \(T_{1/c}\mu\) be its translate by \(1/c\).

**Claim.** The actual inverse-Fermat-quotient empirical measures satisfy
\[
\frac{1}{|B\cap[1,X]|}\sum_{p\in B,\ p\le X}\delta_{x_p}
\ \Longrightarrow\ \tfrac12\mu+\tfrac12 T_{1/c}\mu
\]
weakly as \(X\to\infty\). Moreover the original and reciprocal first-contact sides individually have the corresponding laws \(\mu\) and \(T_{1/c}\mu\) on asymptotically \(\log_2 X\) primes each, in the precise high-rank matching sense below.

**Proof of the high-rank identification.** Put \(N=\lfloor\log_2((X-1)/(c+1))\rfloor\), so both original and reciprocal rows n≤N have values ≤X and \(N=\log_2 X-O_c(1)\). Fix \(0<\epsilon<1/3\), let \(D=N^{4/3-\epsilon}\), and declare primes high when \(d_p>D\). By the elementary aggregate rank matching theorem applied to the single unsplit slot for every row, all but o(N) rows on each side have at least one high prime. A high prime can occur in at most one of all original and reciprocal rows through N, since \(d_p>2N\) for large N and a cross-side shared prime would divide a rank \(n+j\le2N\). Thus there are at least \(2N-o(N)\) distinct actual high primes ≤X. The total bank count is ≤\(2N+o(N)\), so all but o(N) rows on both sides carry exactly one high prime, and all but o(N) bank primes ≤X are these uniquely matched primes. In particular the bank count is \(2\log_2 X+o(\log X)\).

For fixed Z, on all but \(o(N)\) rows there is no medium-rank prime \(N<d_p\le D\), since only o(N) primes ≤X are not matched high primes and each medium-rank prime can occur at most once per side through N. For primes \(p>Z\) with \(d_p\le N\), the number of rows hit on either side is at most \(N/d_p+1\le2N/d_p\), so their union costs at most \(2N\sum_{p>Z}1/d_p\) on each side. Therefore, except for a fraction bounded by \(o(1)+2\sum_{p>Z}1/d_p\), the unique high prime's cofactor on each side consists exactly of the occurring primes ≤Z, each once. This is a **finite-product approximation of its actual cofactor**, not a model for it.

On the original good rows, \(x_p=1/N_n-S_Z(n)\pmod1\), where \(S_Z(n)=\sum_{p\le Z}x_p I_p(n)\). On the reciprocal good rows, (R) gives \(x_p=2^n/R_n-S_Z(-n)\), since reciprocal contact at n is original contact at −n in every tame period. Both \(S_Z(n)\) and \(S_Z(-n)\) have the same profinite Haar law in long finite integer intervals by periodicity and inversion invariance. Also the original and reciprocal targets tend to 0 and \(1/c\) respectively. Test against any continuous function on the circle, which is uniformly continuous and bounded on that compact set. For fixed Z, limits of the two empirical sums differ from the averages against the laws of \(-S_Z\) and \(1/c-S_Z\) by at most a constant times \(\sum_{p>Z}1/d_p\), from the exceptional rows. Let Z→∞; rank summability gives \(S_Z=S\) with probability tending to 1. Since the matched primes comprise all but o(N) of the actual bank, and each side has N−o(N) of them, the claimed weak limit follows.

## 5. Extremal law for exact fixed nonzero Fermat-quotient residues

Under the assumptions of §4, \(Q(t)\) takes values in a countable set of positive squarefree integers coprime to c and hence has an atom: some fixed integer Q has Haar probability \(\mu_Q=\Pr(Q(t)=Q)>0\). The same finite-product approximation proves that a proportion tending to \(\mu_Q\) of rows on each side have a unique high prime with **actual cofactor exactly Q**. More precisely for any fixed Q, choose Z containing all its prime factors; the finite periodic event \(Q_Z(t)=Q\) differs from \(Q(t)=Q\) on Haar probability at most \(\sum_{p>Z}1/d_p\). The real-row finite cofactor equality differs from that finite event on at most the previously bounded exceptional row fraction. Let Z→∞. Thus on the original side at least \((\mu_Q-o(1))\log_2 X\) distinct actual W2 primes p≤X have
\[
p=(2^n+c)/Q,\qquad q_p(c)\equiv-Q/c\pmod p,
\]
and on the reciprocal side as many distinct actual W2 primes p≤X have
\[
p=(c2^n+1)/Q,\qquad q_p(c)\equiv Q\pmod p.
\]
The q_p(c) congruences are the exact local computations preceding (R). These are two genuinely fixed nonzero rational targets for the base-c Fermat quotient, and the prime supplies have linear-logarithmic lower counts. No existing unconditional theorem excluding such supplies is claimed.

In particular under the extremal bank hypothesis, almost all matched actual prime factors exhaust their row's logarithmic height (\(\log p\sim n\log2\) in density), with cofactor distribution governed by the finite almost-sure profinite product Q(t). This follows either from the finite cofactor approximation or from low-order mass rejection. The proof does not assume any probabilistic distribution of actual Fermat quotients; the limiting law is forced by the exact reciprocal CRT identity and extremal count itself.

All conclusions are conditional on a hypothetical eventually-good shift (and the specified count hypothesis where used), not a resolution of that hypothesis or of fixed-shift squarefree infinitude. The reciprocal circle identity itself requires only eventual goodness, no count condition.
