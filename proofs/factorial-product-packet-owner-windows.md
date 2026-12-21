# Actual divisor gaps around products of smaller factorials

*AI-assisted proof note.* This excludes actual isolated prime owners at every chosen arithmetic center in a new parameter band, without distribution hypotheses. It does not prove any fixed translate squarefree infinitely often.

Let \(c\ne0\) be fixed. Take integers \(t\ge2\), \(1\le e\le t\), \(W=\prod_i(m_i!)^{\nu_i}\) with \(\nu_i\ge1\), \(K=\sum_i\nu_i m_i\) and \(tK\le n\). Then \(W^t\mid n!\) by the multinomial coefficient (take \(t\nu_i\) blocks of size \(m_i\) and one remaining block). Let \(V=n!/W^t\). Since each \(m_i\le n/t\le n/2\), every prime in \((n/2,n]\) remains in \(V\), so \(V>|c|\) for sufficiently large \(n\).

## Direct remainder lemma

For an integer \(a\) with \(|a|\le W/4\), let \(P=W+a\). If
\[
 V t^{e-1}\max(1,|a|)^{t-e+1}\le W/8,
\]
then \(P^e\nmid n!+c\). This needs no primality. Indeed \(P\ge 3W/4\), and expanding \(n!+c=V(P-a)^t+c\) leaves the integer residue
\[
 R=c+V\sum_{i=0}^{e-1}\binom ti P^i(-a)^{t-i}\pmod{P^e}.
\]
It is nonzero modulo \(V\), hence nonzero as an integer, because \(0<|c|<V\). Since \(|a|/P\le1/3\), its absolute size is at most
\[
 |c|+\tfrac32 V t^{e-1}\max(1,|a|)^{t-e+1} P^{e-1}
 \le |c|+(3/16)W P^{e-1}<P^e
\]
for large \(W\). (At \(a=0\) with \(e\le t\) all binomial terms in the truncated sum vanish, so the same upper bound is valid.) A nonzero integer strictly within this modulus cannot be divisible by it.

The criterion allows negative offsets, \(t\) and \(e\) growing, products with arbitrarily many unrelated factorial components, and overlap of their ordinary prime factors. The working requirement is multiplicative packing \(tK\le n\) plus the real margin \(W/V\) large compared with the offset degree.

## Explicit populated band with a growing repetition parameter

Fix \(B\ge2\). For large \(n\), assume
\[
 m_i\ge \frac{n}{(\log n)^B},\qquad
 2\le t\le\frac{\log n}{8B\log\log n},\qquad
 \Bigl(1-\frac1{4t}\Bigr)\frac nt \le K\le\frac nt .
\]
Then
\[
 \log(W/V)=(t+1)\log W-\log(n!)\ge \frac{n\log n}{4t}.
\]
Indeed \(\log W\ge K(\log n-B\log\log n-1)\) by the integral lower bound for factorial logs. Also \((t+1)K\ge n(1+5/(8t))\), and \((t+1)K\le(1+1/t)n\le3n/2\). The loss in expansion is at most \((3/2)n(B\log\log n+1)\), of which \(B\log\log n\le\log n/(8t)\); comparing with \(\log(n!)\le n\log n\) gives the asserted margin.

Consequently for any \(1\le e\le t\) all offsets
\[
 |a|\le \exp\!\left(\frac{n\log n}{8t(t-e+1)}\right)
\]
are excluded for \(P^e\mid n!+c\). In fact \(t\log t=o(n\log n/t)\) uniformly here, so the real margin absorbs the factor \(t^{e-1}\) as well as the offset power, with room to spare; also the displayed offsets are \(<W/4\). These conditions are populated for every \(t\) in the range: use one \(m=\lceil n/(\log n)^B\rceil\) and \(\nu=\lfloor n/(tm)\rfloor\), so \(K=\nu m\) misses \(n/t\) by less than \(m\le n/(4t^2)\). At \(t\asymp \log n/\log\log n\) this gives actual prime-owner exclusions around \(W=\exp(\Theta(n\log\log n))\), with additive windows of width \(\exp(\Theta(n(\log\log n)^2/\log n))\) for fixed \(e=1,2\). These sizes are well below the checked effective abc general square-owner ceiling.

## Comparison and scope

The [factorial-offset theorem](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-offset-divisor-free-intervals.md) reaches wide polynomial-centered windows using effective Subspace and includes some overlapping examples. Its first lane applies at a single base \(m!\) with \(n/m\ll(\log n/\log\log n)(\log\log\log n/\log_4 n)\) and fixed polynomial degrees; the product lanes take \(z=n/K\) up to order \(\log\log n/\log_3 n\) (and still smaller at subpolynomial bases). The elementary regime here includes \(m\sim n/(\log n)^B\) with \(B\ge2\), \(\nu\) growing, and \(z\sim t\asymp \log n/\log\log n\). Fixed-degree sparse-factoradic results also do not directly cover such \(W=(m!)^\nu\). The [cofactor-resonance note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/cofactor-resonance-shifted-powers-factorials.md) analyzes different roots and prescribed center families, and its power-side Taylor argument is conceptually related to this residue expansion. Here the packing divisibility makes \(V\) an integer with a large prime factor, and nonvanishing follows exactly modulo \(V\).

No assertion about primes that are not near these very special smooth centers. In particular isolated arbitrary intermediate prime-square owners remain open.

## Stronger rational packet theorem: no packing band restriction
Fix c ≠ 0 and B ≥ 2. Let W = ∏(m_i!)^{ν_i}, K = ∑ν_i m_i, and m0 = min m_i ≥ n/(log n)^B. For 8B n log log n/log n ≤ K ≤ n/2, let t be a nearest integer to n/K, so t ≥ 2, t ≪ log n/log log n, and |tK−n| ≤ K/2. For every 1 ≤ e ≤ t and integer a with |a| ≤ W^{1/[8(t−e+1)]}, P = W+a satisfies P^e ∤ n!+c once n is sufficiently large uniformly in the packet. No primality or exact packing assumption.

Proof. Reduce n!/W^t to U/D. For primes ℓ ≤ m0, Legendre yields v_ℓ(U/D) = (n−tK)/(ℓ−1) + O((1+t∑ν_i)(1+log n/log ℓ)). The weighted sum of errors over ℓ ≤ m0 is O_B(n), by the upper estimates θ(m0) ≪ m0 and π(m0) ≪ m0/log m0, log m0 ≍ log n, and t∑ν_i ≤ tK/m0 ≪ n/m0. Mertens and the positive-part Lipschitz bound give the small-prime portion of log U at most (n−tK)_+ log n+O_B(n). For m0 < ℓ ≤ n, the positive valuation is at most v_ℓ(n!) ≤ n/(ℓ−1), so Mertens gives at most n log(n/m0)+O(n) ≤ Bn log log n+O(n). Therefore log U ≤ (n−tK)_+ log n + Bn log log n + O_B(n). Since log D = log U+t log W−log(n!) and log W ≤ K log n, Stirling gives log D ≤ (tK−n)_+ log n + Bn log log n + O_B(n). Both are ≤ (5/8+o(1))K log n; meanwhile log W ≥ K(log n−B log log n−1) via the elementary lower Stirling bound. In particular U,D ≤ W^{3/4}.

If P^e divides n!+c, it therefore divides R = cD + U∑_{i=0}^{e−1} binom(t,i)P^i(−a)^{t−i}. A Bertrand prime q in (n/2,n] divides U but not D, because every m_i ≤ K ≤ n/2. It does not divide the fixed c for sufficiently large n, so R is nonzero. Since |a|/P=o(1), the sum is bounded in absolute value by 2Ut^{e−1}max(1,|a|)^{t−e+1}P^{e−1}. Its normalized coefficient is at most W^{7/8+o(1)}, because t^t=W^{o(1)} uniformly. Also |cD| ≪ W^{3/4}. Thus |R|<P^e, a contradiction. This extends the factorial-product lane through t ≍ log n/log log n, with centers as low as exp(Θ_B(n log log n)) and no alignment restrictions on K. It excludes enormous but structured windows only, not arbitrary singleton owners.

### Polynomial-height rational multiples of each center
Under the stronger rational packet theorem, fix A>0. The same exclusion holds when 1≤u,v≤n^A are integers, P is an integer and |vP−uW| ≤ W^{1/[8(t−e+1)]}. Set a = vP−uW. Multiplying n!+c by Du^t gives U(vP−a)^t+cDu^t. Truncating at P^e produces the same form as before with each term P^i replaced by (vP)^i and constant cDu^t. It is nonzero modulo a prime q in (n/2,n] not dividing u, since q divides U but not cD. Such q exists: u can have at most O_A(1) prime divisors in (n/2,n], while this interval contains ≫n/log n primes. Also P≥(u/2v)W ≫ W/n^A for large n, |a|/(vP)=o(1), and every new height factor v^e or u^t is bounded by n^{At}=W^{o(1)}. Therefore the same strict residue-size inequality applies. The genuine window around uW/v has radius W^{1/[8(t−e+1)]}/v. This covers more structured windows, not unrestricted P.

### Intrinsic limitation of this height proof for small packets
For every packet as above all prime divisors of W are ≤K. Thus for p>K, every factor p^{v_p(n!)} remains in U, regardless of t or rational reduction. Since v_p(n!) ≥ floor(n/p) ≥ n/p−1, Mertens and θ(n)≪n give log U ≥ n∑_{K<p≤n}(log p)/p−θ(n) ≥ n log(n/K)−O(n) (uniform K≥2). But log W≤K log n. If K=o(n log log n/log n), then log(n/K)≥(1−o(1))log log n, so U is larger than every fixed power of W. No refinement of the componentwise numerator height can yield the displayed truncated-residue argument at those low centers. This is not a statement about actual owners.


## A character restriction beyond the size-only window

There is a further, conditional enlargement of some **even-depth** windows using the [checked Dirichlet GRH input](https://math.mit.edu/~drew/erh/index.html). In the original or rational packet setting, write \(n!/W^t=U/D\) in lowest terms. Take the depth \(e\) even with \(2\le e\le t\), \(0<|a|\le W/(8t)\), and a prime \(p=W+a>n\). Define
\[
 R_e=\sum_{i=0}^{e-1}\binom ti p^i(-a)^{t-i},\qquad
 K=\frac{10Ut^{e-1}\max(1,|a|)^{t-e+1}}{W}.
\]
Assume \(|c|D\le U(W/2)^{e-1}/4\), as holds in the rational packet theorem for sufficiently large \(n\). Write \(\operatorname{sf}(D)\) for the positive squarefree kernel of \(D\). There is an absolute \(\kappa>0\) such that if
\[
   \log\!\left(4|c|\operatorname{sf}(D)\max(1,K)\right)\le\kappa\sqrt n ,
   \tag{*}
\]
any actual owner \(p^e\mid n!+c\) necessarily has a nonzero reduced remainder quotient
\[
 k=\frac{cD+U R_e}{p^e},\qquad |k|\le K,\qquad
 kcD\text{ is a positive integer square}.
 \tag{1}
\]
In particular there is **no** owner if \(\operatorname{sign}(c)\ne\operatorname{sign}((-a)^{t-e+1})\), or if \(K<\operatorname{sf}(|cD|)\). Here the squarefree-kernel convention is \(\operatorname{sf}(m)=\prod_{\ell:\,v_\ell(m)\ {\rm odd}}\ell\).

To prove this, the expansion in the preceding argument makes \(k\) integral. The top term of \(R_e\) dominates by a ratio of at least \(4\) over the adjacent lower terms, using \(t|a|/p\le1/4\). Thus \(k\) has the sign of \((-a)^{t-e+1}\); its nonzero magnitude is bounded by \(K\) from the same geometric-series estimate. Every prime \(q\in(n/2,n]\) divides \(U\) and not \(cD\) once \(n\) is large, since \(m_i\le n/2\) and \(c\) is fixed. Reducing \(kp^e=cD+UR_e\) modulo such \(q\) gives the quadratic condition \((kcD/q)=1\), since \(p>n\) and \(e\) is even.

Here is why these simultaneous quadratic conditions suffice at the scale in (*). For a nonprincipal primitive quadratic character \(\chi\) of conductor \(F\), take a fixed nonnegative smooth \(w\) supported in \((1/2,1)\) with positive integral. The smoothed [Dirichlet explicit formula](https://people.math.osu.edu/hiary.1/sqrfree.pdf) under GRH gives
\[
 \left|\sum_{q\ {\rm prime}}\chi(q)\log q\,w(q/n)\right|
       \ll_w \sqrt n\log(2Fn).
\]
Indeed the Mellin transform of \(w\) is rapidly decreasing; summing it over unit-height zero bins by the standard \(O(\log(F(|T|+2)))\) zero bound gives one log-conductor factor, and prime powers cost \(O_w(\sqrt n\log n)\). If \(\chi(q)=1\) throughout this window, the prime number theorem instead gives a main term of size \(n\int w\). Therefore such a character is impossible when \(\log(2F)\le 2\kappa\sqrt n\) for an appropriately small fixed \(\kappa\). If \(kcD\) is not a positive square, its primitive quadratic character is nonprincipal and has conductor at most \(4|kc|\operatorname{sf}(D)\); (*) applies after shrinking \(\kappa\), which proves (1). This argument needs no unweighted prime-sum estimate with a second log-conductor factor.

For example, with exact packing \(D=1\), even \(t\) and \(e\), and \(c>0\), this rules out owners on the **positive** offset side up to the smaller of \(W/(8t)\) and a radius of the form
\[
 \left(\frac{W}{C_c U t^{e-1}}\exp(\kappa'\sqrt n)\right)^{1/(t-e+1)}
\]
with a sufficiently small absolute \(\kappa'>0\). For \(c<0\) and even \(t\) it rules out the negative side; for \(c<0\) and odd \(t\) it rules out both sides for even \(e\). In the rational case a factor \(\operatorname{sf}(D)\) also appears in the denominator of the radius. Hence this improvement need not persist if the denominator has a large parity kernel. On the sign-compatible side, given a uniform bound \(K_0\) on \(K\) throughout a window satisfying (*), (1) still limits the normalized quotients to \(O(\sqrt{K_0/\operatorname{sf}(|cD|)}+1)\) choices. For each nonzero \(k\) the equation \(kp^e=cD+UR_e\) has at most \(t\) integer offsets, being a polynomial equation of degree at most \(t\) that is nonzero at \(a=0\) under the stated margin. This is a restricted arithmetic alternative, not a universal exclusion of all offsets.


## Wider deterministic windows at depth two or more by rounding up

For depths \(e\ge2\) one need not balance numerator and denominator separately below \(W\). Fix \(B\ge2\), a constant \(C>1\), and \(0<\varepsilon<1-1/C\). Keep \(m_i\ge n/(\log n)^B\), but take
\[
   C B\, n\log\log n/\log n\le K\le n/2,\qquad
   t=\max(\lceil n/K\rceil,e),
\]
with \(e\le O(\log n/\log\log n)\). Then uniformly for large \(n\),
\[
   |a|\le W^{(1-1/C-\varepsilon)/(t-e+1)}
   \quad\Longrightarrow\quad (W+a)^e\nmid n!+c .
\]
No primality is needed. In particular, in the earlier \(C=8\) range one can replace the exponent \(1/[8(t-e+1)]\) by any fixed constant less than \(7/8\) divided by \(t-e+1\), using this upward rounding. If \(e\ge\lceil n/K\rceil\), the exponent is simply \(1-1/C-\varepsilon\).

Indeed \(tK\ge n\), so the small-prime contribution to \(\log U\) contains no positive rounding loss. The same Legendre and Mertens argument, still with \(tK=O(n)\) whenever \(t=\lceil n/K\rceil\), gives
\[
 \log U\le Bn\log\log n+O_B(n)\le(1/C+o(1))\log W.
\]
If \(e>\lceil n/K\rceil\), first apply this numerator bound at \(t_0=\lceil n/K\rceil\); increasing \(t_0\) to \(e\) cannot increase the reduced numerator. At the rounded-up \(t\) we have \(\log D\le (tK-n)\log n+Bn\log\log n+O_B(n)\). When \(t=\lceil n/K\rceil\), the overshoot is at most \(K\), so \(D\le W^{1+1/C+o(1)}=o(W^e)\). In the larger case \(t=e\), use \(\log(n!)\ge2\log W\) directly by multinomial packing at depth 2, giving \(D=UW^e/n!\le W^{e-2+1/C+o(1)}=o(W^e)\). The latter avoids multiplying a relative height error by a growing depth. Finally, the nonzero binomial remainder has top size
\[
 O\big(Ut^{e-1}\max(1,|a|)^{t-e+1}P^{e-1}\big)=o(P^e),\qquad P=W+a,
\]
and the constant term is \(o(P^e)\) by the denominator bound. A Bertrand prime still gives nonvanishing exactly as before, since all the packet components are at most \(n/2\). This enlargement is only for the specified product centers.


## Higher quotient powers, with the precise exceptional square class

At a **fixed** depth \(e\ge2\) (odd or even), there is a sharper quotient classification on a slightly smaller conductor scale. Keep the same remainder, size and nonvanishing assumptions used to define \(k=(cD+U R_e)/p^e\) and \(|k|\le K\) above. Let
\[
 D_e=\prod_{q\mid D} q^{\,v_q(D)\bmod e}.
\]
Using checked Dedekind ERH, for a sufficiently small constant \(\kappa_e>0\) the condition
\[
       \log(2|c|D_e\max(1,K))\le \kappa_e\,\frac{\sqrt n}{\log n}
\]
forces
\[
 \frac{k}{cD}\in(\mathbb Q^\times)^e,\quad\text{or, only if } 8\mid e,
 \qquad \frac{k}{cD}\in 2^{e/2}(\mathbb Q^\times)^e.
 \tag{2}
\]
Consequently there are \(O_e(K^{1/e}+1)\), rather than \(O(\sqrt K+1)\), possible nonzero quotient integers in such a window. Each arises at no more than \(t\) offsets, by the same polynomial equation.

For proof, set \(a_0=k/(cD)\). After removing a rational \(e\)-th power, it has an integral representative of log height \(O_e(\log(2|c|D_e|k|))\): reduce all prime exponents modulo \(e\), retaining the sign when necessary. Every prime \(q\in(n/2,n]\) is prime to \(p,k,c,D\), and \(kp^e\equiv cD\bmod q\) shows that \(a_0\) is an \(e\)-th power at all these primes. If \(a_0\) is not an \(e\)-th power in \(\mathbb Q(\zeta_e)\), the splitting field of \(T^e-a_0\) over \(\mathbb Q\) has a nonidentity radical automorphism fixing the roots of unity. It acts on the roots of \(T^e-a_0\) by a nontrivial translation, and has no fixed root. Its conjugacy class gives primes where the polynomial has no root. The degree is bounded in terms of \(e\); the logarithm of its discriminant is \(O_e(\log(2|c|D_e|k|))\), by adjoining the radical of the integral representative and the fixed cyclotomic field. The [effective Chebotarev prime-interval estimate](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf), with the fixed degree and the stated conductor margin, supplies such a prime in \((n/2,n]\). This contradicts the remainder congruence.

Thus \(a_0\) has an \(e\)-th root in the cyclotomic field. For odd \(e\), its real root lies in the totally real subfield and has only one possible real conjugate, hence is rational. For even \(e\), the quadratic argument above first shows \(a_0>0\) (its conductor bound is weaker, and \(\operatorname{sf}(D)\le D_e\)). Its positive \(e\)-th root in the totally real subfield has at most two possible real conjugates, so \(a_0=r^{e/2}\) for a positive rational \(r\). Write \(2^s\Vert e\). If \(\sqrt r\notin\mathbb Q(\zeta_{2^s})\), the same Chebotarev argument in \(\mathbb Q(\zeta_{2^s},\sqrt r)\) supplies a prime \(q\equiv1\bmod2^s\) in the window where \(r\) is nonsquare. Then the discrete logarithm of \(r^{e/2}\) in \(\mathbb F_q^\times\) is divisible by \(2^{s-1}\) but not \(2^s\), contrary to its being an \(e\)-th power. This second field has the same log discriminant bound: \(r\) can be stripped of the rational square coming from the removed \(e\)-th power in \(a_0\). Hence \(\sqrt r\in\mathbb Q(\zeta_{2^s})\). The real subfield has no quadratic subfield for \(s\le2\), and has just \(\mathbb Q(\sqrt2)\) for \(s\ge3\). This proves (2), including the exceptional possibility at multiples of 8.

For each of the two allowed rational classes in (2), the prime valuations of \(k\) modulo \(e\) are determined by \(cD\); \(|k|\) must therefore be its fixed \(e\)-free representative times an integer \(e\)-th power. The sign is also fixed in the even case. This yields the claimed quotient count. It gives no classification when the actual normalized quotient has arbitrarily large height or the prime is outside the packet window.

## High-height reduced rational centers and compulsory quotient factors

The polynomial-height restriction on the rational multipliers can be removed when the actual real height inequality has room. This is a pointwise restriction on genuine isolated owners.

Let \(W\) be any product of factorials with all components of index at most \(n/2\), and \(n!/W^t=U/D\) in lowest terms. Let \(c\ne0\) be fixed, \(2\le t<n/2,\ 1\le e\le t\). Take **arbitrary** coprime positive integers \(u,v\), a prime \(p>n\), and put \(a=vp-uW\) with \(|a|\le uW/4\). Define
\[
 G=\gcd(U,|c|u^t)\gcd(D,v^e).
\]
If \(p^e\mid n!+c\), then the integer remainder quotient
\[
 k=\frac{R}{p^e},\qquad
 R=cD u^t+U\sum_{i=0}^{e-1}\binom ti(vp)^i(-a)^{t-i}
\]
is nonzero and \(G\mid k\). In fact for each prime \(q\in(n/2,n]\), for sufficiently large \(n\),
\[
 v_q(k)=\begin{cases}0,&q\nmid u,\\1,&q\mid u.\end{cases}
\tag{5}
\]
Hence the sufficient condition
\[
 \frac{2Ut^{e-1}\max(1,|a|)^{t-e+1}v^e}{uW}
   +\left(\frac43\right)^e
          \frac{|c|D u^{t-e}v^e}{W^e}<G
\tag{6}
\]
rules out the owner. There is no independent bound on \(u,v\) or sign requirement on the offset.

Indeed \(Du^t(n!+c)=U(vp-a)^t+cDu^t\equiv R\bmod p^e\). For \(q\in(n/2,n]\), one has \(v_q(U)=1,\ q\nmid cD W\). If \(q\nmid u\), the constant term of \(R\) is a unit modulo \(q\). If \(q\mid u\), then \(q\nmid vp\) and \(a\equiv vp\bmod q\). The truncated sum modulo \(q\) is
\[
 (vp)^t\sum_{i<e}\binom ti(-1)^{t-i}
 = (vp)^t(-1)^{t+e-1}\binom{t-1}{e-1},
\]
a unit since \(q>t\). The nonconstant part of \(R\) thus has valuation one, while the constant part has valuation at least \(t\ge2\). This proves (5), including nonvanishing even when \(u\) is divisible by *every* prime of that interval (which is why the former polynomial bound on \(u\) is unnecessary). By the displayed remainder, \(\gcd(U,|c|u^t)\mid R\); by subtracting the terms of degrees \(i\ge e\) from the full binomial expansion, \(\gcd(D,v^e)\mid R\). These factors are coprime, and neither is divisible by \(p\). Thus \(G\mid k\). In particular \(G\) includes the squarefree product of all primes \(q\in(n/2,n]\) dividing \(u\), by (5). The bound \(p\ge3uW/(4v)\) and \(|a|/(vp)\le1/3\) bound the truncated sum by \((3/2)t^{e-1}\max(1,|a|)^{t-e+1}(vp)^{e-1}\), using the geometric sum after uniformly replacing each binomial coefficient by \(t^{e-1}\). Dividing by \(p^e\) gives the left side of (6), contrary to \(|k|\ge G\).

For instance with fixed \(t,e\), suppose \(U\le W^{\theta_U+o(1)}, D\le W^{\theta_D+o(1)}, G\ge W^{\rho-o(1)}\), and \(u=W^{\mu+o(1)},v=W^{\nu+o(1)}\), \(|a|\le W^\eta\) in the stated relative-size bound. It suffices that
\[
 \theta_U+(t-e+1)\eta+e\nu-\mu-1<\rho,\qquad
 \theta_D+(t-e)\mu+e\nu-e<\rho.
\]
For balanced \(u,v\) of comparable magnitude \(\le W^\delta\) these reduce to
\((t-e+1)\eta+(e-1)\delta+\theta_U<1+\rho\) and \(t\delta+\theta_D<e+\rho\).
In particular for \(W=\lfloor n/t\rfloor!\) with fixed \(t=e\), the quotient \(U=n!/W^t\) is \(W^{o(1)}\) and \(D=1\); any balanced rational multipliers with \(\delta<1\) and \(\eta+(e-1)\delta<1\) are allowed, with no polynomial-height assumption.

The compulsory factor \(G\) can enlarge the windows substantially for packets with a smooth large denominator shared by \(v\), not just for numerators sharing \(U\). This is not a covering theorem. Even in the balanced exact-packing example at \(e=t=2\), ordinary Dirichlet approximation with denominators through \(W^\delta\) supplies residuals on the threshold \(W^{1-\delta}\), while (6) requires the strict smaller-height inequality. At \(t=e>2\) the strict threshold is narrower still. Forcing a large common divisor with \(U\) or \(D\) into the rational approximants incurs an additional lattice-spacing cost, so the compulsory quotient factors do not by themselves overcome universal approximation. Isolated owners outside these rational-center slices remain open.
