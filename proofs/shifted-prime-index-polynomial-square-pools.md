# Many exact square factors at shifted prime indices

*AI-assisted proof note. Uses the independently checked Dedekind ERH through the ordinary-prime supply and the final prime count. No priority claim.*

Fix coprime integers \(A>0,\ B\ne0\), a reduced class \(a_0\bmod q_0\), a depth bound \(J\ge2\), and \(0<\sigma<1/2\). Write \(U_n=A2^n+B\). For all sufficiently large \(R\), in **every** block of \(\lceil K(1+\log\log\log R)\rceil\) nonnegative offsets below \(R\), there is one offset \(b\) for which
\[
 U_{r-b}\quad (R\le r\le 2R,\ r\ \mathrm{prime},\ r\equiv a_0\bmod q_0)
\]
realizes any prescribed list of \(k=\lfloor\kappa\log R/\log\log R\rfloor\) exact depths from 1 through \(J\), at distinct ordinary primes \(p\le(\log R)^L\), for \(\gg R^{1-\sigma}/\log R\) of those prime indices \(r\). Constants are fixed in terms of the stated parameters. The offset and selected primes can be chosen before specifying the list of depths.

The same conclusion, for a **fixed-length** block of offsets, holds when \(-B/A\) has a nonzero valuation at an odd prime: use the finite offset average in the [earlier shifted-prime proof](shifted-prime-index-square-rich-translates.md), then the stronger compatibility lemma below. In this fixed-block version some fixed offset in each block therefore works for arbitrarily large \(R\). The earlier bound in that setting was of order \(\log\log R\); the general fixed-integer-exponent result of order \(\log R/\log\log R\) was already proved in [this note](shifted-powers-many-prescribed-valuation-primes.md).

## 1. Uniform offset selection

Put \(t=-B/A\). By the [fixed-shift ordinary-prime supply](dyadic-every-fixed-shift-recurring-squares.md), for every large \(X\) there are \(\gg X/\log X\) ordinary primes \(p\) in \([aX,X]\) with \(t\bmod p\in\langle2\bmod p\rangle\) for a fixed \(a>0\); omit the primes dividing \(2ABq_0\). This follows from lower relative density and the prime number theorem by choosing \(a\) small enough. Write \(d_p=\operatorname{ord}_p(2)\) and choose an integer \(u_p\) with \(2^{u_p}\equiv t\bmod p\). A tame prime-index residue for offset \(b\) is \(r\equiv u_p+b\bmod d_p\).

Fix a large constant \(Y\), larger than the prime factors of \(q_0\). In a block of \(M\) consecutive offsets, for \(M\) sufficiently large, at least \(\gg M/(q_0\log Y)\) offsets satisfy
\[
 u_p+b\equiv a_0\bmod q_0,\qquad
 \ell\nmid u_p+b\quad\text{for every prime }\ell\le Y\text{ dividing }d_p.
\]
Indeed these conditions are periodic with a common constant period \(\operatorname{lcm}(q_0,\prod_{\ell\le Y}\ell)\); CRT gives the claimed fraction in each full period by Mertens' theorem. This is uniform in the block origin.

For a prime \(\ell>Y\) dividing \(d_p\), there are at most \(M/\ell+1\) offsets in the block with \(\ell\mid u_p+b\). Sum over all ambient \(p\le X\), using \(d_p\mid p-1\). For \(\ell\le\sqrt X\), [Brun–Titchmarsh](https://doi.org/10.1112/S0025579300004708) gives \(\pi(X;\ell,1)\ll X/((\ell-1)\log X)\). The weighted sum with \(1/\ell\) over \(\ell>Y\) is \(O(\pi(X)/Y)\); the unweighted sum is \(O(\pi(X)(1+\log\log X))\) by the prime reciprocal sum. There is at most one prime factor \(\ell>\sqrt X\) of \(p-1\), contributing at most \(M/\sqrt X+1\) per \(p\). Thus the total number of failed pairs is at most
\[
 O\big(\pi(X)\big(M/Y+1+\log\log X+M/\sqrt X\big)\big).
\]
Finally require that the rational target \(t2^b\) be ordinary at \(p\). For the Fermat quotient \(Q_p(z)=(z^{p-1}-1)/p\bmod p\), this fails at one residue \(b\bmod p\) since \(Q_p(t2^b)=Q_p(t)+bQ_p(2)\), and \(Q_p(2)\ne0\). It costs at most \(M/p+1\) offsets per \(p\). First choose \(Y\) large compared to the reciprocal density and \(q_0\), then \(M\ge K_1(1+\log\log X)\) with \(K_1\) sufficiently large. The positive incidence count survives all deletions. Averaging over the block yields **one** offset with \(\gg X/\log X\) eligible primes in \([aX,X]\). Each has \(u_p+b\) a unit mod \(d_p\), compatible with \(a_0\bmod q_0\), and \(Q_p(t2^b)\ne0\). This argument is uniform in the position of the block and works for signed pure powers of two as well as multiplicatively independent targets.

For the fixed-block version with an odd prime in the support of \(t\), the earlier proof gives precisely this positive eligible mass by its finite offset average: the large-prime unit losses are bounded using the Kummer degree \(\ell(\ell-1)\) and the large-index tail, rather than our \(M\) that grows slowly. The same degree proof works for a rational target: use a nonzero valuation at an odd prime and \(\ell\) above its absolute size. Summed eligible counts are a positive proportion of \(\pi(X)\); subtract the primes below \(aX\) for each of the finitely many offsets before pigeonholing.

## 2. Polynomial-sized compatible collections, by Brun–Titchmarsh alone

The following phase selection works for **any** pool of at least \(\delta X/\log X\) primes in \([aX,X]\) at one scale, with any assigned reduced residues \(w_p\bmod d_p\), \(d_p\mid p-1\), compatible with \(a_0\bmod q_0\). It supplies at least \(X^\beta\) jointly compatible phases for some fixed \(\beta>0\) and ensures the selected primes do not divide the selected orders. It is an elementary analytic substitute for the smooth-part argument in the preceding general integer-index result.

Let \(Z=X^\alpha\), \(\alpha>0\) fixed and small, and write \(s_p\) for the part of \(d_p\) supported on primes \(\ell\le Z\), with \(t_p=d_p/s_p\). We first bound the average of \(\log s_p\) over ambient primes by
\[
 \sum_{p\le X}\log s_p
 \le \sum_{\ell\le Z}\log\ell\sum_{j\ge1}\pi(X;\ell^j,1)
 \le (4\alpha+o(1))X .
\]
In this display one can take the smooth part of \(p-1\) for every ambient \(p\). For \(\ell^j\le\sqrt X\), apply Brun–Titchmarsh and
\(\sum_{\ell\le Z}\log\ell\sum_{j\ge1}1/\varphi(\ell^j)=\log Z+O(1)\), from the prime number theorem and a convergent prime-power tail. For \(\ell^j>\sqrt X\), count all integers \(1\bmod\ell^j\) except 1, giving a total \(O(X^{1/2}\sum_{\ell\le Z}\log\ell)=o(X)\). Choose \(\alpha\) small compared with \(\delta\). Markov retains \(\gg X/\log X\) pool primes with \(s_p\le X^{1/4}\). Bin \(\log_X(s_p)\) into intervals of fixed width \(\epsilon=\alpha/10\). Some bin \([\gamma,\gamma+\epsilon]\) contains \(\gg X/\log X\) of these primes.

Sample a reduced residue \(r_0\) modulo \(\operatorname{lcm}(q_0,(s_p)_p)\), conditional on \(r_0\equiv a_0\bmod q_0\). A vertex \(p\) is active if \(r_0\equiv w_p\bmod s_p\). Its activation probability is at least \(1/s_p\). The joint probability for distinct \(p,q\), including possibly incompatible residues, is bounded by
\[
 \frac{\varphi(q_0)}{\varphi(\operatorname{lcm}(s_p,s_q))}
 \ll_{q_0}(\log\log(3X))\,X^{-2\gamma}
                       \sum_{e\mid s_p,\ e\mid s_q}\varphi(e).
\]
Uniformity of the reduced residue follows from CRT and surjectivity of reduction on unit groups. The bound uses the standard \(m/\varphi(m)\ll\log\log(3m)\) consequence of Mertens' theorem, and the expansion of the gcd.

Put edges between active vertices if their rough parts \(t_p,t_q\) share a prime \(\ell>Z\). An edge and a gcd summand \(e\) force both primes to be \(1\bmod e\ell\) because \(\ell\nmid e\). Counting integers in this class except 1 bounds the number of pairs by \((X/(e\ell))^2\). Using \(\sum_{e\le X}\varphi(e)/e^2\ll\log X\) and \(\sum_{\ell>Z}\ell^{-2}\ll X^{-\alpha}\), the expected edge count is
\[
 \mathbb E E\ll X^{2-2\gamma-\alpha}\log X\log\log(3X),
 \qquad
 \mathbb E V\gg X^{1-\gamma-\epsilon}/\log X.
\]
For a graph with \(V\) vertices and \(E\) edges its independent-set size is at least \(V^2/(V+2E)\), by random ordering and Cauchy–Schwarz. Averaging this bound gives at least \((\mathbb E V)^2/(\mathbb E V+2\mathbb E E)\) for some outcome, with the zero case defined as 0. Here this is at least \(X^{\alpha-2\epsilon-o(1)}\). Also remove all cross-divisibilities \(p\mid d_q\) inside this independent set: the associated graph has bounded degree since \(p,q\in[aX,X]\) and every such pair has \(q=jp+1\), \(j\le 1/a\). A greedy independent set loses only a constant factor. Keep \(\lfloor X^\beta\rfloor\) primes for any fixed \(0<\beta<\alpha-2\epsilon\), for \(X\) large enough.

All small parts agree with \(r_0\); all rough parts are pairwise coprime, coprime to every small part, and coprime to \(q_0\) once \(Z>q_0\). They therefore give a single reduced residue modulo the least common multiple of all \(d_p\) and \(q_0\). Without the reduced-residue requirement one simply samples uniform residues, so the same argument reproves the earlier all-integer result with no Ford shifted-prime distribution input.

## 3. Lifting to primes in a terminal interval

Apply the lemma to the chosen offset with \(w_p=u_p+b\bmod d_p\). Each selected \(p\) is ordinary, and the tame modulus is coprime to every selected \(p\). Exact depth \(e_p\ge2\) for \(2^r-t2^b\) fixes a residue mod \(p^{e_p}\) whose reduction mod \(p\) is nonzero: the congruence modulo \(p^2\) implies \(rQ_p(2)=Q_p(t2^b)\bmod p\). Depth 1 is also possible, simply by avoiding zero and the one forbidden square-lift residue mod \(p\); \(p\) is odd. The full lift is therefore a reduced class mod
\[
             D\ \le\ q_0 X^{\sum_p(e_p+1)}.
\]
Valuations of \(U_{r-b}\) agree with those of \(2^r-t2^b\) since \(p\nmid2A\).

Choose \(X=(\log R)^L\) with fixed \(L\beta>1\), and keep \(k=\lfloor\kappa\log R/\log\log R\rfloor\) of the compatible primes. Taking \(\kappa\) small in terms of \(L,J,\sigma\) gives \(D\le R^\sigma\), independent of the choices of exact depths. The offset block length needed in §1 is \(O(1+\log\log\log R)\) because \(\log\log X=\log L+\log\log\log R\). The checked Dedekind ERH implies Dirichlet GRH through the abelian factorization of the cyclotomic Dedekind zeta function. The standard prime number theorem in a reduced progression on \([R,2R]\) then has error \(O(\sqrt R\log^2(RD))\); the main term is at least a constant times \(R^{1-\sigma}/\log R\), which dominates the error. Since \(b<R\), all exponents \(r-b\) are positive.

### Shorter prime intervals

For every fixed \(\epsilon>0\), one can use \([R,R+H]\) with \(R^{1/2+\sigma+\epsilon}\le H\le R\) in place of \([R,2R]\), obtaining \(\gg H/(R^\sigma\log R)\) primes. The same reduced progression has modulus at most \(R^\sigma\); the Dirichlet-ERH error remains \(O(\sqrt R\log^2 R)\). For a block of offsets ending below \(R\), the exponents are again positive.

### Uniformity in height

With the uniform one-scale stock of ordinary witnesses from the [fixed-shift theorem](dyadic-every-fixed-shift-recurring-squares.md#uniform-small-witnesses-by-a-fixed-smooth-scale), the growing-block theorem is uniform for \(A,B\) of height \(\max(A,|B|)\le\exp((\log R)^C)\) for any fixed \(C>0\). Choose \(L>2C\) in addition to \(L\beta>1\). To see this at the working scale, place the fixed multiplicative support interval from that theorem inside \([aX,X]\) by choosing its scale to be a fixed multiple of \(X\). Its discriminant error is \(O(\sqrt X(\log(2\max(A,|B|))+\log X))=o(X)\), and the large-index tail for base 2 is independent of the coefficients. This gives absolute positive stock on \([aX,X]\). No Kummer estimate for the moving targets \(t2^b\) is used in the growing-block argument.

This is a statement about many factors at a shifted prime index, not about an unshifted prime exponent or the infinitude of squarefree terms.
