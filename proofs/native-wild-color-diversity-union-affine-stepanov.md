# Finite-log union-of-lines bound and actual native wild-color diversity

1 January 2027. This is a square-sensitive actual-source theorem, strengthening the previous full-order zero-branch cubic height floor to a lower bound on the whole wild palette, with an explicit actual companion-prime consequence. It does not exclude unrestricted exponentially high Wieferich owners.

## 1. Uniform finite-log graph union theorem

For a prime p≥5 let \(f(X)=\sum_{j=1}^{p-1} X^j/j\in\mathbb F_p[X]\). Let \(\mathcal L\) be any collection of M≥1 affine polynomials \(a_iX+b_i\), with arbitrary moving coefficients. Then with an absolute constant
\[
 \#\{x\in\mathbb F_p:f(x)=a_i x+b_i\text{ for some }i\}
 \ll \min(p,p^{2/3}M^{2/3}).
 \tag{1}
\]
This improves the separate-line Stepanov union bound \(O(p^{2/3}M)\).

### Proof

Use the local residue/nondegeneracy argument in the already checked repository note [uniform Stepanov sparse-error finite-log root theorem](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/finite-log-sparse-error-uniform-stepanov-root-bound.md), §§1–3. In its notation take \(E_1=1,E_0=-1\), all other coefficients zero, \(\lambda=u=0\), so \(Q=X(X-1), P=1, d=2\), and
\[
 Q f'=X^p-X.
\]
The original statement assumes \(\lambda\ne0\), but its nondegeneracy proof for nonzero E does not use that condition: the decisive residue of the local differential at 1 is \(x_0-1\ne0\), independent of \(\lambda\). More explicitly, choose \(x_0\notin\{0,1\}\); the local differential approximating \(f'\) is \((x_0-X)dX/Q(X)\) and has that nonzero simple-pole residue. Any invariant algebraic curve of Y-degree <p contradicts this residue after passing to its separable function field; the resultant and local valuation bound therefore give exactly the same (4)–(7) as the cited note. In particular, every nonzero \(\Phi(X,Y,Z)\) with bidegrees in X,Y at most a,b satisfying
\[
 2ab+2b+a+b<p-1
\]
has nonzero specialization \(\Psi(X)=\Phi(X,f(X),X^p)\).

Take \(\Phi\) of degrees less than A,B,C in X,Y,Z respectively. Set \(\mathcal D=Q(X)\partial_X+(Z-X)\partial_Y\), with \(\partial_Z=0\). Then
\[
 (\mathcal D^j\Phi)(X,f(X),X^p)=(Q\,d/dX)^j\Psi(X).
\]
Impose for all i and \(0\le j<D\) the polynomial identities
\[
 (\mathcal D^j\Phi)(X,a_i X+b_i,X)=0.
\]
The X,Z total degree rises by at most \(2j\); Y-degree does not rise. After substitution the X-degree is at most \(A+B+C-3+2j\). The total number of homogeneous linear constraints is therefore bounded by
\[
 M[D(A+B+C)+D(D-1)].
\]
There are ABC unknown coefficients. Provided the constraint bound is less, and the bidegree nondegeneracy condition holds, the resulting nonzero \(\Psi\) has degree \(\le A+p(B+C)\). Each x in the union except 0,1 then has multiplicity at least D: because Q(x) is a unit, vanishing of all D iterated derivatives as above forces the first D ordinary derivatives to vanish, and \(D\le p\) permits the usual factorial criterion.

For explicit choices, if \(M\ge\sqrt p/4096\), (1) follows trivially with constant 256. Also treat all p<65536 trivially, with constant at most 41. Otherwise \(1\le M<\sqrt p/4096\); put \(U=(pM)^{1/3}\), \(B=C=\lfloor U\rfloor\), \(A=\lfloor p/(16B)\rfloor\), \(D=\lfloor B^2/(64M)\rfloor\). (The nontrivial range itself requires p>4096².) Thus \(B\ge U/2,\ A\ge p/(32B),\ D\ge B^2/(128M),\ D\le p,\ M/B\le1/128,\ B\le\sqrt p/16\). The latter inequalities follow respectively from \(B^2/M\ge p^{2/3}M^{-1/3}/4\), \(M/B\le2(M^2/p)^{1/3}\), and \(B\le(pM)^{1/3}\). Nondegeneracy follows from \(2AB+2B+A+B\le p/8+3B+p/(16B)<p-1\). The number of constraints is at most
\[
 \frac{pB}{1024}+\frac{B^3}{32}+\frac{B^4}{4096M}
 \le \frac{pB}{1024}+\frac{pB}{4096}+\frac{pB}{4096}
 < AB^2,
\]
using \(B^3\le pM\le pB/128\). The root count is at most
\[
 2+\frac{A+2pB}{D}\le2+\frac{8Mp}{B^3}+\frac{256Mp}{B}
 \le66+512p^{2/3}M^{2/3}.
\]
This proves (1), with for example constant 1000. Repeated lines only reduce constraints. No disjointness or statistical assumption on affine targets is made.

## 2. Actual wild palette of a native Wieferich prime

Let p be an actual base-two Wieferich prime, \(N=\operatorname{ord}_p2\), so \(p^2\mid 2^N-1\); e.g. any actual native square owner of \(2^n\pm1\) with p not dividing n. Put \(H=\langle2\rangle\subset\mathbb F_p^\times\), \(|H|=N\), and for \(a\in H\) let \(a_t\) be the Teichmuller lift modulo p². The actual powers of 2 give exactly these lifts. Use \(L(u)=\log_p(u)/p\bmod p\) for p-adic units, and define
\[
 W(a)=L(1-a_t)\quad(a\in H\setminus\{1\}),\qquad
 C=W(H\setminus\{1\}),\quad K=|C|.
\]
For distinct \(a,b\in H\setminus\{1\}\), let \(u=(1-a_t)/(1-b_t)\), reduction \(t=(1-a)/(1-b)\ne0,1\); \(u_t\) denotes t's Teichmuller lift. Then
\[
 L(u)=W(a)-W(b),\qquad L(1-u)=W(a/b)-W(b)
\]
since \(b_t-a_t=b_t(1-a_t/b_t)\) and \(L(b_t)=0\). Moreover
\(u\equiv u_t(1+p L(u))\bmod p^2\), so
\[
 L(1-u)=L(1-u_t)-\frac{t L(u)}{1-t}.
\]
The exact binomial finite-log identity \((1-u_t)^p\equiv1-u_t-p f(t)\bmod p^2\) gives \(L(1-u_t)=f(t)/(1-t)\) (normalized logarithm is the negative of the Fermat quotient). Hence
\[
 \boxed{f(t)=(1-t)W(a/b)+tW(a)-W(b).}
 \tag{2}
\]
There are at most \(K^3\) affine targets on the right. More precisely let \(M\) be the number of distinct affine functions \((1-X)c_1+Xc_2-c_3\) formed from the actually occurring triples \((W(a/b),W(a),W(b))\); \(M\le K^3\). By (1) the shifted subgroup quotient set \(R=((H-1)\setminus\{0\})/((H-1)\setminus\{0\})\) satisfies
\[
 |R|-1\ll p^{2/3}M^{2/3}\le p^{2/3}K^2.             \tag{3}
\]
The excluded t=1 adds at most one.

For the lower bound on R, use the published Macourt–Shkredov–Shparlinski, *Multiplicative Energy of Shifted Subgroups and Bounds on Exponential Sums with Trinomials in Finite Fields*, Canadian J. Math. 70 (2018), 1319–1338, Corollary 4.1 ([primary PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/568C97775299D2887007E5AC99B44726/S0008414X00055681a.pdf/multiplicative-energy-of-shifted-subgroups-and-bounds-on-exponential-sums-with-trinomials-in-finite-fields.pdf#page=15)). Its three regimes bound the difference of \(E^\times(H-1)\) from \(N^4/p\) by \(p^{1/2}N^{3/2}\) for \(N\ge p^{2/3}\), \(N^3p^{-1/2}\) for \(p^{2/3}>N\ge p^{1/2}\log p\), and \(N^2\log N\) otherwise. The first two errors are \(\le N^4/p\) in their respective ranges. Removing zero only decreases multiplicative energy. Thus
\[
 E^\times((H-1)\setminus0)\ll N^4/p+N^2\log(2N),
 \qquad |R|\gg \min(p,N^2/\log(2N))
\]
by Cauchy–Schwarz on the \((N-1)^2\) ordered quotients (small N can be absorbed in constants). Combining with (3) proves
\[
 \boxed{K\gg \min\left(p^{1/6},\frac{N}{p^{1/3}\sqrt{\log(2N)}}\right).}
 \tag{4}
\]
This is quantitative wild diversity for the entire arbitrary palette, not only its zero branch. In particular every native square owner with \(N^2\le p\le N^{3-\delta}\) (fixed \(0<\delta\le1\)) has \(K\gg N^{\delta/3}/\sqrt{\log(2N)}\). For all \(N<p\le N^{3-\delta}\) with fixed \(0<\delta<2\), the exponent may be taken \(\min(1/6,\delta/3)\). The bound remains valid but may be trivial for high exponential owner heights. If \(K=1\), it recovers the previous zero-branch cubic floor \(p\gg N^3/\log^{3/2}N\) for N growing.

## 3. Actual distinct lower source primes, not merely distinct color values

Let S be the set of rational primes q dividing at least one \(2^z-1\), \(1\le z<N\), for which \(L(q)\ne0\bmod p\), and let \(s=|S|\). These are actual lower source primes with nonzero Fermat quotient relative to p, not necessarily non-Wieferich with respect to their own prime. None equals 2 or p. For q∈S put \(d_q=\operatorname{ord}_q 2\), \(h_q=v_q(2^{d_q}-1)\). Since \(q\nmid d_q\), LTE gives
\[
 W(2^z\bmod p)=\sum_{q\in S} 1_{d_q\mid z}\,(h_q+v_q(z))L(q).
 \tag{5}
\]
The sign \(1-2^z\) is harmless. Consequently the number K of colors is at most \(2^s\) times the number of exponent vectors \((v_q(z))_{q\in S}\) with \(\prod q^{v_q(z)}\le N\).

For \(s=O(\log N)\), the latter count is \(N^{o(1)}\) uniformly in S: split off q≤\(\sqrt{\log N}\), at most \(\sqrt{\log N}\) indices, each having at most \(O(\log N)\) exponent choices, so their total has logarithm o(log N). On remaining q each positive exponent costs at least \(\tfrac12\log\log N\), so total exponent sum is \(O(\log N/\log\log N)\). Stars-and-bars bounds the count by \(\binom{s+T}{T}\), \(T=\lfloor 2\log N/\log\log N\rfloor\), whose logarithm is \(O(T\log(e(s+T)/T))=o(\log N)\). If s exceeds any fixed suitable multiple of \(\log N\), the desired conclusion holds directly because K≤N−1. Thus in all cases
\[
 s\ge \frac{\log K}{\log 2}-o(\log N).
\]
In particular for fixed δ>0 in the high-coindex corridor \(N^2\le p\le N^{3-\delta}\), an actual W owner forces at least
\[
 \left(\frac{\delta}{3\log 2}-o(1)\right)\log N
\]
distinct actual lower source primes q with \(q_p(q)\ne0\). In the wider \(N<p\le N^{3-\delta}\), replace δ/3 by \(\min(1/6,\delta/3)\).

These primes can be forced outside a growing small-rank bank. Indeed the number of rational primes q with \(d_q\le D\) is \(O(D^2/\log(2D))\), because primes q≤\(\sqrt D\) give at most \(\sqrt D\) possibilities, while each remaining q contributes at least \(\frac12\log D\) to the logarithm of \(\prod_{d\le D}(2^d-1)\), bounded by \(O(D^2)\). Taking \(D=c_\delta\sqrt{\log N\log\log N}\) with small enough constant, the discarded count is below half the preceding positive logarithmic lower bound. Hence still \(\gg_\delta\log N\) actual distinct q with \(d_q>D\) and \(L(q)\ne0\).

## 4. Scope and overlap

The earlier full-order spectrum note forced weighted nondivisor-frequency support or a rigid zero branch with cubic p-height floor, but did not bound the number of actual wild color values for arbitrary nonzero profiles. The present proof uses the exact two-ratio marked arithmetic (2), a stronger general finite-log graph union theorem, and the published all-size shifted subgroup energy estimate. The actual companions arise from the lower integer factors by LTE and a uniform counting argument. This is a substantive necessary constraint in polynomial high-coindex sectors; no ordinary-source conclusion about q itself, no density-zero bound on such p, and no fixed-shift squarefree-infinitude are claimed. The regime p beyond cubic remains uncontrolled by this estimate. This work is independent of the tame class-product and exact depth-rescaling barriers.


## Joint-log extension: near-quartic height growth alternative

1 January 2027. This applies the [joint finite-log forest degree gap](joint-finite-log-forest-degree-gap-stepanov.md) to actual base-two Wieferich owners. It does not assume a subgroup cross-ratio lower bound beyond what is proved in the literature. Instead it proves an exact coset-expansion alternative reaching any fixed height exponent below four.

## 1. Setup

Let p be an actual base-2 Wieferich prime with order \(N=\operatorname{ord}_p2>2\). Let \(H=\langle2\rangle\) in Fp, let \(W(a)=\log_p(1-a_t)/p\bmod p\) for the actual Teichmuller powers \(a_t\) of 2 and \(a\in H\setminus1\), and let \(K=|W(H\setminus1)|\). Let
\[
 R=\frac{(H-1)\setminus0}{(H-1)\setminus0},\quad
 V=HR=\frac{(H-H)\setminus0}{(H-H)\setminus0}.
\]
The equality of V sets follows from \(H-H=H(1-H)\). The preceding color theorem gives
\[
 |R|\gg \min(p,N^2/\log(2N)),
\]
using published shifted subgroup energy, and for every \(t\in R\setminus\{1\}\) one has \(L_p(t)=\ell_j(t)\) for some affine target in a common menu of at most \(K^3\) lines. These are exact actual two-ratio identities in that note; no independent lifting assumptions.

Fix any integer k≥2. Let \(\theta_k=(k+1)/(2k+1)\), and let \(B_k(p,M)\) denote the joint root bound from the contemporaneous forest degree-gap theorem:
\[
 B_k(p,M)=
 \begin{cases}
 (pM)^{\theta_k},& M\le p^{1/(2k)},\\
 p^{1/2}M,&p^{1/(2k)}<M<p^{1/2},\\
 p,&M\ge p^{1/2}.
 \end{cases}
\]
Up to constants depending on k, the actual palette must satisfy the expansion bound
\[
 \boxed{|V|\gg_k
 \min\left(N|R|,\left(\frac{|R|^k}{B_k(p,K^{3k})+k}\right)^{1/(k-1)}\right).}       \tag{1}
\]
This estimate is valid uniformly in the owner height, although it becomes strongest at polynomial heights.

## 2. Exact joint intersections and coset counting

For distinct \(s_1,\ldots,s_k\in H\), consider \(\bigcap_i s_i^{-1}R\). Except possibly the k points where some \(s_i t=1\), each t simultaneously satisfies \(L_p(s_i t)=\ell_{j_i}(s_i t)\). These k finite logs are the affine transforms of the new joint theorem with pole edges \((0,s_i^{-1})\), forming a star with distinct leaves. The menu of target tuples has size at most \(M=K^{3k}\); each entry stays affine in t. Therefore
\[
 \# \bigcap_i s_i^{-1}R\ll_k B_k(p,K^{3k})+k.
\]
For N<k the final bound is absorbed in constants (the intended asymptotics have fixed k and N→∞). No independence between targets is assumed.

Let the H-cosets meeting R have occupancies \(n_1,\ldots,n_J\). Then \(|V|=NJ\) and \(\sum n_i=|R|\). Counting over all ordered distinct shifts exactly yields
\[
 \sum_{(s_1,\ldots,s_k)\in H^k\ {\rm distinct}}
       \#\bigcap_i s_i^{-1}R
 = N\sum_{j=1}^J(n_j)_k,
\]
where \((v)_k=v(v-1)\cdots(v-k+1)\), interpreted as zero for nonnegative integer v<k. To see this, any t in a coset j has exactly \(n_j\) shifts in H sending it into R, so the number of distinct tuples is \((n_j)_k\); t ranges over N elements of that coset. Consequently
\[
 \sum_j(n_j)_k\ll_k N^{k-1}(B_k(p,K^{3k})+k).
\]
If cosets with \(n_j<2k\) carry at least half the R mass, then \(J\ge |R|/(4k)\), proving the first alternative in (1). Otherwise cosets with \(n_j\ge2k\) carry at least half that mass; on these \((n_j)_k\ge(n_j/2)^k\). Hölder gives \(\sum_j(n_j)_k\ge c_k|R|^k/J^{k-1}\). Multiply the last two inequalities and use \(|V|=NJ\) to obtain the second term of (1). This proves the displayed minimum with no diagonal approximation or missing small-multiplicity cases.

## 3. A genuine beyond-cubic structural alternative

Assume for any fixed k that \(N^2\le p\le N^\beta\), with
\[
 2\le\beta<4-\frac{2}{k+1}=\frac2{\theta_k}.
\]
Then for palettes of subpolynomial size \(K=N^{o(1)}\), the joint tuple menu satisfies \(K^{3k}\le p^{1/(2k)}\) for large N. Hence \(B_k\ll N^{\beta\theta_k+o(1)}\) and \(|R|\ge N^{2-o(1)}\). Formula (1) forces
\[
 |(H-H)^*/(H-H)^*|=|V|
 \ \ge\
 N^{\,2+(2-\beta\theta_k)/(k-1)-o(1)}.                         \tag{2}
\]
Here \(A^*=A\setminus0\). The second alternative dominates the stated lower exponent because it is ≤3; the first gives up to N³. This is superquadratic expansion of an actual subgroup difference quotient, forced by a small actual wild palette. As k→∞, the allowed β approaches 4 from below.

More explicitly, for fixed \(0<\delta<2\), choose k≥2 with \((4-\delta)\theta_k<2\). Put \(\eta=2-(4-\delta)\theta_k>0\) and choose fixed \(0<\epsilon<\min(1,\eta/(2(k-1)))\). In the high native corridor \(N^2\le p\le N^{4-\delta}\), at least one must hold:
- \(|(H-H)^*/(H-H)^*|>N^{2+\epsilon}\); or
- \(K\gg_{\delta,k} N^{c_\delta}/(\log(2N))^{O_k(1)}\) for some explicit positive exponent, for example
\[
 c_\delta=\min\left(\frac{1}{3k^2},\frac{\eta}{6k\theta_k}\right).
\]
Indeed if \(K^{3k}>p^{1/(2k)}\), then \(K>p^{1/(6k^2)}\ge N^{1/(3k^2)}\). Otherwise the smaller menu regime applies. If V is ≤\(N^{2+\epsilon}\), the small-occupancy first alternative in the proof of (1) is impossible for large N because \(|R|\gg N^2/\log N\). The other alternative gives
\[
 K^{3k\theta_k}\gg_k
 \frac{|R|^k}{|V|^{k-1}p^{\theta_k}}
 \gg_k \frac{N^{\eta-\epsilon(k-1)}}{(\log(2N))^k}.
\]
The exponent is at least \(\eta/2\), proving the claim. In the second branch the exact LTE/counting proof from the preceding color theorem also yields \(\gg_\delta\log N\) distinct actual lower source primes q with nonzero Fermat quotient relative to p, even after excluding \(d_q\le c'_\delta\sqrt{\log N\log\log N}\).

## 4. Scope

This is a pointwise beyond-cubic **growth-or-wild-diversity** restriction at a true native square owner. It cannot be turned into an unconditional polynomial palette lower bound by assuming the first alternative absent: a genuinely large difference quotient set is possible and is not excluded by known general subgroup estimates. Nor is there a new bound on the count of owners. The theorem is stronger in a narrow sense than the earlier cubic-color result: through any fixed height exponent below four, a small actual palette must produce a larger geometric quotient set with explicit exponent. A future argument would need to exploit that expansion in the same marked arithmetic rather than identify it with a proof of #1102.


## Short sparse dyadic blocks cover all fixed p-adic digits at polynomial owner height

Let B>1, \(\epsilon>0\), and h≥1 be fixed. Suppose p is an odd prime with \(N=\operatorname{ord}_p2\to\infty\) and \(p\le N^B\). There is a constant \(k=k(B,\epsilon,h)\) such that for all sufficiently large N, every residue modulo \(p^h\) is represented by a sum of exactly k positive dyadic powers with exponent in \([0,k\lceil N^{\epsilon'}\rceil]\), where \(\epsilon'=\min(\epsilon,1)/2\). In particular all these exponents are \(O(N^\epsilon)\) and are \(o(N)\). This does not assume Wieferich depth.

Proof: the primary Bourgain–Chang, *Exponential sum estimates over subgroups and almost subgroups of \(\mathbb Z_q^*\), where q is composite with few prime factors*, Proposition 1.4 ([author PDF](https://math.ucr.edu/~mcc/paper/122%20NewExp.pdf), p. 16), states: if \(A\subset(\mathbb Z_q)^\times\) has projection cardinality \(>l^\delta\) at every rational prime \(l\mid q\), then \(kA^k=\mathbb Z_q\) for all sufficiently large k depending only on δ and the number of prime factors of q counted with multiplicity. Here \(kA^k\) denotes a sum of k products each of k elements of A. Take \(q=p^h\) and
\[
 A=\{2^z\bmod p^h:0\le z<\lceil N^{\epsilon'}\rceil\}.
\]
Its projection modulo p is injective since the length is less than N. For large N its size exceeds \(p^{\delta}\) with fixed \(\delta=\epsilon'/(2B)>0\). Every product of k powers is a single power whose exponent is less than \(k\lceil N^{\epsilon'}\rceil\). The asserted representation follows directly. A shifted input exponent block \([a,a+L)\) with the same length works equally well, producing exponents in \([ka,ka+kL)\).

Consequences:
- Every prescribed exact p-depth e (fixed) has a nonzero positive sparse dyadic sum \(S\) of the indicated size by using h=e+1 and the residue \(p^e\bmod p^{e+1}\); then \(v_p(S)=e\) exactly. This does not require a square owner of the original shifted row.
- For every fixed h≥2, the normalized logarithms of sparse dyadic sums prime to p run through all \(\mathbb Z/p^{h-1}\mathbb Z\): choose any residue \(1+p u\bmod p^h\) with desired principal-unit logarithm (log and exp inverse for odd p), and represent it by a sparse sum. This works in exponents much shorter than N. At a true Wieferich owner, the original powers are Teichmuller modulo p², so their bounded sparse positive sums nevertheless span every first wild digit. It is a precise obstruction to propagating the marked Teich property from differences to arbitrary bounded sparse sums.
- A particularly transparent special case is \(q=p^h\) with \(h\le v_p(2^N-1)\): taking A to be the whole actual subgroup generated by 2 gives \(A^k=A\), and therefore every residue is a sum of k powers with exponents <N. The short-block proof above does not use that equality and is stronger for the exponent bound.

No conclusion about the palette of just the original lower factors \(2^z-1\) follows: the sparse sums can have several nonzero terms and need not divide any of those factors. The theorem is meant as an explicit barrier to extending low-degree or sparse marked congruence obstructions to arbitrary sparse relations, and as a genuine higher-digit companion statement in the whole bounded sparse-sum family. It is not an isolated square-owner rarity claim. The previous joint-log coset-expansion alternative retains the narrower original-lower-factor scope.
