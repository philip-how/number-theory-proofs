# A primary sieve for actual polynomial-phase squares of $2^n+3$

*AI-assisted proof note.* This is a sieve on the phase of an arbitrary actual row \(2^n+3\), not a sieve on rows with a prescribed polynomial index \(n=g(j)\). It extends the type of phase restrictions studied in the [split-quadratic lifted-order note](shifted-power-split-quadratic-orders.md), to general fixed \(f\) and to orders that miss several prime factors. It does not control unrestricted high singletons.

Let \(f\in\mathbb Z[T]\) be nonzero. For \(p\ge5\) write \(d_p=\operatorname{ord}_p(2)\), and for an actual hit \(p\mid 2^n+3\) define
\[
b(p,n)=\frac{d_p}{\gcd(d_p,f(n))}.
\]
For \(p\in(P,2P]\), call the hit eligible if \(\omega(b(p,n))\le K\). In all statements one can instead bound merely the number of prime divisors of \(b(p,n)\) in the sifting set specified below.

## Prime support of the eligible phases

At an odd auxiliary prime \(\ell\ge5\), take the rank-two field \(K_\ell=\mathbf Q(\zeta_\ell,2^{1/\ell},(-3)^{1/\ell})\). In the fiber \(p\equiv1\bmod\ell\), let \(u,v\in\mathbb F_\ell\) be the Frobenius multipliers on the two roots in fixed \(\zeta_\ell\) coordinates. Then \((u,v)\) is uniform and the condition below is conjugacy-invariant, since conjugation scales both coordinates by the same nonzero unit. Declare \(p\) bad at \(\ell\) if it lies in that fiber, \(u\ne0\), and \(f(v/u)\ne0\bmod\ell\). At an actual hit, recomputing the residue power symbols gives \(v=nu\). Moreover \(u\ne0\) implies \(\ell\mid d_p\), since 2 is not an \(\ell\)-th power modulo \(p\). Hence every bad \(\ell\) divides \(b(p,n)\). The Galois density of the bad event is
\[
g(\ell)=\frac1{\ell-1}\frac{(\ell-1)(\ell-\rho_f(\ell))}{\ell^2}
=\frac1\ell+O_f(\ell^{-2}),
\]
where \(\rho_f(\ell)\) is the number of roots, excluding finitely many primes where \(f\) is identically zero; these can be omitted. This uses tame Frobenius only, without any randomness assumption on the actual lift.

The fields \(K_\ell\) at distinct \(\ell\ge5\) are linearly disjoint. Indeed 2 and \(-3\) are independent modulo \(\ell\)-powers over any cyclotomic base: if \(2^a(-3)^b=\gamma^\ell\) there, the positive \(\delta=\gamma\bar\gamma\) generates a real abelian field, and its conjugates are real roots of \(\delta^\ell=2^{2a}3^{2b}\). There is only one real root, so \(\delta\in\mathbb Q\) and \(\ell\mid a,b\). The commutator in \(K_\ell/\mathbb Q\) is the whole rank-two radical group, since a cyclotomic unit acts by a scalar \(u\) with \(u-1\not\equiv0\bmod\ell\). Adjoin fields in increasing order of \(\ell\). The previous degree is prime to \(\ell\), so every common quotient of the new and previous groups is abelian; the common subfield is then in \(\mathbb Q(\zeta_\ell)\) and unramified at \(\ell\) because the previous fields are unramified there. Thus it is trivial. At squarefree level \(m\) the density for all bad events at its primes is \(g(m)=\prod_{\ell\mid m}g(\ell)\). The compositum has degree \(\le m^3\), maximal abelian subfield \(\mathbb Q(\zeta_m)\), and log discriminant \(O(m^3\log(2m))\). For the latter, each radical discriminant is bounded by that of its monic binomial and the relative root discriminant contributes \(O(\log\ell)\) twice; root-discriminant transitivity and the standard compositum inequality suffice.

Under effective Dedekind ERH, [an effective Chebotarev formulation, Theorem 2.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf) gives intersection count \(g(m)\operatorname{li}(P)+O(P^{1/2}m^3\log(Pm))\) through \(P\) (or the difference for the dyad), sufficient for a small power level. Unconditionally take \(m\le(\log P)^a\) for sufficiently small absolute \(a>0\). Classical effective Lagarias–Odlyzko Chebotarev is then uniform with exponentially small power-of-log error since \(\log P\) dominates \([K_m:\mathbb Q](\log|\Delta|)^2\). A possible exceptional real zero in the Chebotarev term descends by the Heilbronn–Stark theorem to a quadratic subfield; see the [Thorner–Zaman primary paper](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) for this use of Stark. The subfield is contained in \(\mathbb Q(\zeta_m)\), so its conductor is at most \(m\). Siegel's bound for quadratic Dirichlet characters (ineffective is fine) makes this term smaller than \(P(\log P)^{-A}\) for every fixed \(A\), uniformly in this polylogarithmic-level range.

Here are explicit upper-sieve details, including growing \(K\). Choose the sifting cutoff \(z=P^{a/(K+4B+2)}\) with ERH or \(z=(\log P)^{a/(K+4B+2)}\) unconditionally, with absolute \(a\) sufficiently small and absolute \(B>0\) sufficiently large. For a prime with at most \(K\) bad events at auxiliary primes \(\le z\), sum over the exact product \(m\) of its bad primes, \(\omega(m)\le K\). Requiring all events in \(m\) and applying an upper Selberg sieve at the others, with weights supported on \(d\le z^B\) prime to \(m\), gives main term at most \(g(m)(\operatorname{li}(2P)-\operatorname{li}(P))/G_m\), where
\[
G_m=\sum_{\substack{d\le z^B,\ d\ {\rm squarefree}\\(d,m)=1,\ \ell\mid d\Rightarrow \ell\le z\ {\rm auxiliary}}}h(d),\qquad
h(\ell)=g(\ell)/(1-g(\ell)).
\]
This Selberg denominator is at least half the complete product \(\prod_{\ell\le z,\ell\nmid m}(1+h(\ell))\): under the normalized weighted product measure the expected \(\log d\) is \(\sum g(\ell)\log\ell=O(\log z)\), so Markov applies. For completeness the quadratic minimizer has
\(\lambda_d g(d)=\mu(d)h(d)G_{dm}(z^B/d)/G_m\)
using the same truncated product notation, hence \(|\lambda_d|\le\prod_{\ell\mid d}(1-g(\ell))^{-1}\le d\). Intersections use only \(m[d,e]\le z^{K+2B}\), and all errors are absorbed by the above level choices (at most \(z^{K+4B}\) after even crude weight counting). Thus the total main term is bounded by
\[
\ll_f\frac{P}{\log P\log z}
\sum_{j\le K}\frac{(\log\log z+O_f(1))^j}{j!}.
\]
Here Mertens and \(g(\ell)=1/\ell+O_f(1/\ell^2)\) control the complete product and the weighted sum. For fixed \(K\), candidate prime support is therefore
\[
\ll_{f,K}
\begin{cases}
P(\log\log P)^K/(\log P)^2,&\text{Dedekind ERH};\\
P(\log\log\log P)^K/(\log P\log\log P),&\text{unconditional}.
\end{cases}
\]
For \(K\le c\log\log P\) with ERH, or \(K\le c\log\log\log P\) unconditionally, fixed \(0<c<1\), the respective bounds become \(P/(\log P)^{1+\theta-o(1)}\) and \(P/(\log P(\log\log P)^{\theta-o(1)})\), where \(\theta=1-c+c\log c>0\). This follows by Stirling applied to the incomplete exponential sum and \(\log\log z=(1+o(1))\log\log P\) or \((1+o(1))\log\log\log P\). All bounds also hold for \(K=0\); one then takes \(\theta=1\).

## Actual square-owner cutoffs

For ordinary \(p\), any square hit lies in one class modulo \(p d_p\). For \(p\ge L(X)\to\infty\) and \(p\le X^{1/4}\), use Brun–Titchmarsh on primes \(n\in[X,2X]\); nonreduced classes do not occur since the moduli are small. The summed contribution is \(o(X/\log X)\), because \(\sum_p1/\varphi(p d_p)\) converges: \(d_p\gg\log p\), and \(\varphi(d_p)\gg\sqrt{d_p}\). For larger \(p\), integer counting contributes the candidate prime count plus \(X\sum_{p>X^{1/4},\,p\ {\rm compatible}}1/(p d_p)=O(X^{5/6}/\log X)\). The latter is the familiar rank-two marker bound: cumulative log weight for compatible primes of rank at most \(D\) is \(O(D^{3/2})\) via collisions in a square monomial box; split \(d\) at \(P^{2/3}\) on a prime dyad \(P\) to get tail \(O(P^{-2/3}/\log P)\). For integer rows, simply apply the integer counting bound throughout with the convergent period tail.

Thus for every \(\epsilon>0\) with \(\epsilon<\theta\), the eligible actual ordinary square owners are absent on density-one prime rows throughout
\[
L(X)\le p\le X(\log\log X)^{\theta-\epsilon}\quad\text{unconditionally},\qquad
L(X)\le p\le X(\log X)^{\theta-\epsilon}\quad\text{under Dedekind ERH}.
\]
On integer rows one may multiply either upper cutoff by \(\log X\). The fixed-\(K\) sharper little-oh cutoffs follow directly from the two fixed-\(K\) support bounds, multiplying the prime-row cutoff by one further \(\log X\) for integer rows.

## High-rank first factors, including common Wieferich, under ERH

If additionally \(d_p\ge p/(\log p)^E\) for fixed \(E<\theta\), the ERH candidate count implies \(\sum_{\rm candidate}1/\varphi(d_p)<\infty\) by dyadic bands and \(\varphi(d)\gg d/\log\log(3d)\). An actual prime hit has period \(d_p\), so integer rows use this convergence and the candidate first-use count directly. For prime rows, Brun–Titchmarsh through \(p\le X^{1/2}\) uses the convergent tail above \(L(X)\). For dyads \(X^{1/2}\le P\le X/(\log X)^A\), with fixed sufficiently large \(A\), the relative progression is reduced if it hits \(n\in[X,2X]\). Brun–Titchmarsh and the high-rank bound give loss
\[
\ll X(\log X)^{E-1-\theta+o(1)}\log\log X
\sum_{P\ {\rm dyadic}}\frac1{\log(X/(2P))}
=o(X/\log X).
\]
For the remaining \(O(\log\log X)\) dyads up to \(X(\log X)^{\theta-\epsilon}\), use integer counts, the candidate size cap and the same period estimate without Brun–Titchmarsh. Thus these cutoffs exclude *all* actual prime factors in the high-rank polynomial-phase stratum, including CW, not only square factors. They are not estimates for unstructured high phases.

## Unconditional stronger high-rank bound for a rootless-prime stratum

Suppose the auxiliary primes at which \(f\) has no root have natural density \(\delta_f>0\) (e.g. \(\delta_f=1/2\) for \(f(T)=T^2+T+1\) or \(f(T)=T^2+1\), up to finitely many primes). This is a Chebotarev union in the fixed splitting field of \(f\), so its reciprocal sum through \(z\) is \(\delta_f\log\log z+O_f(1)\). Every irreducible \(f\) of degree at least two has \(\delta_f>0\) because its transitive Galois action has a derangement (average fixed-point count is 1, and the identity fixes every root).

On a prime dyad \(P<p\le2P\) restrict \(d_p\ge p/(\log p)^E\), so the actual index \(I=(p-1)/d_p\) is at most \(O((\log P)^E)\). Every rootless prime dividing \(d_p\) divides \(b(p,n)\). For fixed \(I\), bound candidates by counting integers \(d\asymp P/I\) with \(Id+1\) prime and at most \(K\) rootless prime factors \(\ell\le z\). This is an elementary integer linear-form sieve, with a polynomial level and no Dedekind ERH. For \(K=0\) there are \(1+\mathbf1_{\ell\ {\rm rootless}}\) forbidden classes at each \(\ell\nmid I\) (prime-form zero and possibly \(d=0\), distinct), and one fewer at each \(\ell\mid I\). Omit 2 and finitely many exceptional primes. For general \(K\), sum over the exact product \(m\) of the at most \(K\) rootless small factors of \(d\), set \(d=mt\), and sieve \(t\) at \(\ell\nmid m\) by the same counts. Since \(m\) has only rootless auxiliary primes, every \(\ell\mid m\) automatically gives \(Id+1\equiv1\bmod\ell\).

Take \(z=P^{a/(K+4B+2)}\), with the same small-\(a\), large-\(B\) convention. Joint CRT counts in each sifted interval have the exact progression main term and error at most the number of deleted classes, \(\ll 2^{\omega(q)}\) at squarefree sieve modulus \(q\). This plus crude counting of \(m,d,e\) makes the total error \(O(P^{1/2})\) on taking \(a\) small. The Selberg denominator lower bound via Markov again works because \(\sum_{\ell\le z}\nu(\ell)\log\ell/\ell=O(\log z)\). The main terms for fixed \(I\) are
\[
\ll_{f}\frac{P}{I}\frac{(\log\log P)^{O(1)}}{(\log z)^{1+\delta_f}}
\sum_{j\le K}\frac{(\delta_f\log\log z+O_f(1))^j}{j!}.
\]
The harmless factor allows \(\prod_{\ell\mid I}(1+O(1/\ell))\); the extra weight when a prime lies in \(m\) is \(1/(\ell-\nu(\ell))\), which has the stated rootless harmonic sum. Summing \(1/I\) up to \(O((\log P)^E)\) adds only a loglog factor.

Thus if \(K\le c\log\log P\) with fixed \(0<c<\delta_f\), the unconditional high-rank candidate bound is \(P/(\log P)^{1+\vartheta-o(1)}\), where \(\vartheta=\delta_f-c+c\log(c/\delta_f)>0\). For fixed \(K\) one may take \(\vartheta=\delta_f\) with polynomial loglog loss. As above, for \(E<\vartheta\) this produces convergent candidate \(\varphi(d_p)^{-1}\)-mass and clears **all actual prime factors** in that high-rank phase stratum, including common-Wieferich squares, on density-one rows through \(X(\log X)^{\vartheta-\epsilon}\) prime or \(X(\log X)^{1+\vartheta-\epsilon}\) integer. In particular \(f(n)=n^2+n+1\) gives a nearly half-logarithmic superlinear prime cutoff unconditionally when the actual high order divides that phase polynomial (or has fixed primary deficit). This is a restriction on actual square candidates, not a claim that generic orders satisfy the phase condition.

### No small-index ceiling in the sparse-index ordinary case

The rootless-prime elementary proof counts fixed \(I\) uniformly up to \(I\le P^\gamma\) for any fixed \(\gamma<1\), using the interval length \(P/I\ge P^{1-\gamma}\) and choosing the sieve power \(a\) correspondingly small. Its nuisance factors from \(\ell\mid I\) remain \((\log\log P)^{O(1)}\) uniformly: split the prime-divisor product at \(\ell=\log P\), then bound the reciprocal sum above it by \(\omega(I)/\log P\ll1/\log\log P\). If the eligible index family has harmonic weight \(\sum_{I\le P^\gamma}1/I\le(\log P)^{\rho+o(1)}\) with \(\rho<\vartheta\), sum the fixed-I estimate to retain exponent \(\vartheta-\rho\). For \(I>P^\gamma\), take \(\gamma>1/3\) and use the compatible rank-two marker on \(d_p\le2P^{1-\gamma}\); there are \(O(P^{3(1-\gamma)/2}/\log P)\) choices, negligible compared with any fixed log saving. Hence this candidate count holds without a prior numerical ceiling on \(I\), provided the harmonic-family condition below \(P^\gamma\) holds. In particular \(I\) may be \((\log P)^A\)-smooth, for any fixed \(A>0\), with no bound on its size, because its reciprocal weight is \(O_A(\log\log P)\). The ordinary square cutoffs follow with exponent \(\vartheta-\rho\) on prime rows and \(1+\vartheta-\rho\) on integer rows. This variant does not claim all factors without the extra lower bound on their ranks.

## Large changing palettes of short descriptions and unit-phase order

Suppose the eligible hit may choose *any* primitive nonconstant integer polynomial \(f\) from a dyad-dependent menu \(\mathscr F_P\), with total degree \(R_P=\sum_{f\in\mathscr F_P}\deg f\). Keep the local Kummer bad event with \(v/u\) outside the **union** of the root sets. No separate union bound across the menu is needed. At every auxiliary \(\ell>2R_P\), each primitive polynomial has nonzero reduction and the union has at most \(R_P\) roots. Thus the new density remains \(1/\ell-\rho_{\rm union}(\ell)/\ell^2\), and the total second-term cost beyond \(2R_P\) is \(O(1)\). Discarding auxiliaries up to \(2R_P\) multiplies the Euler product bound by only \(O(\log(2R_P))\), while shortening the small-prime mean to \(\log\log z-\log\log(2R_P)+O(1)\). If one polynomial has a residual with at most \(K\) distinct primes, every bad event for the union still divides that residual.

With fixed \(K\), for \(\log(2R_P)\ll (\log P)^\alpha\) under ERH or \((\log\log P)^\alpha\) unconditionally, fixed \(0<\alpha<1\), the resulting exponent is \(1-\alpha-o(1)\); all corresponding transfer cutoffs apply. With growing \(K\le c\log\log P\) (ERH) or \(c\log\log\log P\) (unconditional), fixed \(0<c<1-\alpha\), the exponent is \(1-\alpha-c+c\log(c/(1-\alpha))-o(1)>0\). For example, include \(T^k-1\) for \(1\le k\le\exp((\log P)^\alpha)\), or its loglog analogue unconditionally, to exclude the specified high ordinary square witnesses on density-one rows whenever their **unit phase has small multiplicative order modulo the actual tame order**. Bounded-number signed polynomial relations in \(n\) with degree and coefficient bound at this scale also fit, after taking primitive polynomials; total degree grows polynomially in the scale and does not change these exponents. This is complementary to the large phase-gcd/nonunit filters.

There is a genuine limit to this strategy: for \(p\) different from an auxiliary \(\ell\), every \(\ell\)-primary character of \((\mathbb Z/p^k\mathbb Z)^\times\) kills the wild \(p\)-group and factors through reduction modulo \(p\). Such a character at fixed auxiliaries cannot directly distinguish an ordinary tame hit from its actual square-lift digit. The estimates above narrow the tame support; the generic single-label wild coincidence remains open.

