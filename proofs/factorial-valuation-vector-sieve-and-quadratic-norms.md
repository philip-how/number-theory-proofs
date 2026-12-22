# A shift sieve for factorial valuation vectors and small quadratic norm fields

AI-assisted proof note, 22 December 2026. The following bounds are unconditional; no GRH or abc assumption is made. They concern actual factorials and actual exterior-owner projections. They do not exclude arbitrary isolated square owners or settle fixed-shift squarefreeness in Erdős #1102.

**Theorems.** Fix an integer \(r\ge2\). Let \(2\le Y\le X\), and take any set \(\mathcal P\) of \(M\) distinct primes in \([Y,2Y]\). For each prime prescribe a residue subset \(B_q\subset\mathbb Z/r\mathbb Z\) with a nonzero disjoint translate: for some \(j_q\ne0\), \(B_q\cap(B_q+j_q)=\varnothing\). In particular the \(B_q\) may be arbitrary singletons. Put \(M_* = M\min(1,X/Y^2)\). Then
\[
 \#\{X\le n\le2X:\ v_q(n!)\bmod r\in B_q\ \text{for every }q\in\mathcal P\}
                 \ll_r X(1+M_*)^{-1/6}.                 \tag{1}
\]
For all proper \(B_q\), without the disjoint-translate condition, the same relative density tends to zero as \(M_*\to\infty\).

A consequence is a uniform norm obstruction: for fixed \(0<A<4\sqrt{\mathrm e}\) and fixed rational \(t\ne0\), density-one integers \(n\) satisfy
\[
       t n!\notin {\rm N}_{\mathbb Q(\sqrt D)/\mathbb Q}
                 \big(\mathbb Q(\sqrt D)^\times\big)
       \quad\text{for every signed squarefree }D\ne0,1
                      \text{ with } |D|\le n^A.           \tag{2}
\]
(The constant \(\mathrm e\) denotes Euler's number.) There is no bound on the height of the proposed norm element. This expands the scope of a [prescribed inert-family norm obstruction](factorial-prescribed-inert-prime-norm-savings.md) by combining exact factorial valuation shifts with a uniform small-discriminant inventory and classical Burgess/Dickman estimates.

## 1. Exact valuation shifts

Omit the finitely many primes dividing \(2r\); it is enough to handle large \(M_*\). Choose
\[
 \varepsilon=M_*^{-1/3},\qquad R=M_*^{1/3},\qquad
 H=\lfloor\min(Y^2,X)/R\rfloor .
\]
A positive integer shift \(h\le H\) is covered by \(q\) when
\[
             h\equiv j_q q+E\pmod{rq},\qquad |E|\le\varepsilon q
\]
for an integer \(E\). Its indicator \(I_q(h)\) has mean \(\lambda_q\asymp_r\varepsilon\), since \(\varepsilon Y\to\infty\). Expand each indicator by its Fourier series modulo \(rq\). Parseval gives a squared coefficient sum \(\lambda_q\). Apart from frequencies whose reduced denominator divides \(r\), nonzero frequencies for different primes are distinct, with circular spacing \(\gg_r Y^{-2}\). At a common nonzero frequency \(a/r\) the coefficient of an individual indicator is \(O_r(1/q)\), by the finite geometric sum over the interval of \(E\)'s. Hence the classical additive large sieve gives
\[
 \sum_{h\le H}\big|\sum_q I_q(h)-\sum_q\lambda_q\big|^2
       \ll_r (H+Y^2)\varepsilon M+H(M/Y)^2 .
\]
Uncovered shifts have relative proportion at most
\[
               O_r\left(\frac{R}{\varepsilon M_*}
                         +\frac1{\varepsilon^2Y^2}\right).            \tag{3}
\]

Let \(A_0\) be the set of rows satisfying all prescribed valuation conditions. For any covered shift select one covering prime \(q\). Write \(h=kq+E\), with \(k\equiv j_q\bmod r\). The number of multiples of \(q\) in \((n,n+h]\) equals \(k\), except for at most \(|E|\) starting classes modulo \(q\), costing \(O(\varepsilon X+\varepsilon q)=O(\varepsilon X)\) rows. Exclude also the intervals containing a multiple of \(q^2\), at most \(O(H+HX/Y^2)=O(X/R)\) rows. At every remaining row the factorial valuation increment is exactly \(k\), since every multiple of \(q\) has valuation one. Thus \(n\) and \(n+h\) cannot both belong to \(A_0\), as their valuations at \(q\) differ by the disjoint translate \(j_q\).

It follows that the shift autocorrelation is \(O_r(X(\varepsilon+1/R))\) on covered shifts and at most \(O(X)\) otherwise. Apply Cauchy–Schwarz to the shifted sum \(\sum_{h=1}^H1_{A_0}(v+h)\), whose support has length \(O(X+H)\). Summing its square by shift differences, and using (3), proves
\[
 (|A_0|/X)^2\ll_r H^{-1}+\varepsilon+R^{-1}
            +\frac{R}{\varepsilon M_*}+\frac1{\varepsilon^2Y^2}
                 \ll_r M_*^{-1/3}.
\]
This gives (1).

For an arbitrary proper permitted set take \(j_q=1\). For every covered \(h\), outside \(O_r(\varepsilon X+X/R)\) starting rows, the \(r\) positions \(n,n+h,\ldots,n+(r-1)h\) have all \(r\) valuation residues at \(q\). This follows by the same argument applied to \(ih\), \(1\le i<r\), excluding the union of the boundary and \(q^2\)-multiple exceptions. They cannot all be permitted. Thus the total number of length-\(r\) arithmetic progressions in \(A_0\) with step at most \(H\) is \(o(XH)\). If \(A_0\) had density bounded below, partition into blocks of length \(H\); by the finite Szemerédi theorem and Varnavides averaging, a positive fraction of those blocks each contain \(\gg_{r,\rho}H^2\) progressions, a contradiction. This proves the nonquantitative version.

## 2. An inert-prime band from Burgess and smooth numbers

We give all details because ordinary least-nonresidue existence alone is insufficient here. Fix \(A<4\sqrt{\mathrm e}\). Take fixed \(\theta<1\), \(1<u<\sqrt{\mathrm e}\) with \(\theta u>A/4\). Put
\[
 z=X^\theta,\qquad x=\lfloor z^u\rfloor,\qquad
 y=\exp\!\left(\frac{\log X}{(\log\log X)^2}\right),\qquad T=y^{1/2}.
\]
Let \(\chi\) be any primitive quadratic character associated to a signed squarefree nontrivial \(D\), \(|D|\le X^A\). Its conductor is at most \(4|D|\).

We claim some dyadic band \([Y,2Y]\) in \((y,z]\) contains \(M\) inert primes (character value \(-1\)) with \(M_*>T\). Suppose otherwise. For \(Y\le\sqrt X\), the reciprocal mass of inert primes in the band is \(O(T/Y)\); for \(Y>\sqrt X\), it is \(O(TY/X)\). Summing geometrically gives \(O(T/y+Tz/X)\), smaller than every fixed inverse power of \(\log X\). The ramified primes above \(y\) similarly have reciprocal mass \(O(\log X/y)\).

Remove all small-prime character signs: define \(g\) completely multiplicatively by \(g(q)=1\) for \(q\le y\) and \(g(q)=\chi(q)\) otherwise. Then \(g=\chi*h\) (Dirichlet convolution), where \(h\) is supported on \(y\)-smooth integers, with local coefficients \(h(q^j)=1-\chi(q)\) for \(q\le y,\ j\ge1\). In particular \(|h(q^j)|\le2\). For \(\alpha=1/\log y\),
\[
       \sum_d |h(d)|d^{-1+\alpha}\ll(\log y)^C
\]
for an absolute \(C\), by the Euler product and \(q^\alpha\le\mathrm e\) for \(q\le y\). Choose fixed \(\eta>0\) sufficiently small that \(\theta u(1-\eta)>A/4\). The standard Burgess bound gives uniform power cancellation at lengths \(x/d\) for \(d\le x^\eta\), since their exponents are strictly above the conductor's quarter-power threshold. The odd primitive part of a quadratic conductor is squarefree; an even conductor factor of at most eight can be handled by summing separately in residue classes modulo eight (translated interval sums for the odd character). Bounded conductors or lengths beyond the conductor may be treated by periodicity.

Expanding the convolution and using Burgess for \(d\le x^\eta\), and a Rankin bound for the remainder, gives
\[
 \begin{split}
 \sum_{m\le x}g(m)
 &=\sum_{d\le x}h(d)\sum_{\ell\le x/d}\chi(\ell)\\
 &\ll x^{1-\delta(1-\eta)}(\log y)^C+
          x\exp(-\eta\log x/\log y)(\log y)^C=o(x)
 \end{split}
\]
for some fixed \(\delta>0\). On the other hand, every \(z\)-smooth integer up to \(x\), except those divisible by an inert or ramified prime from \((y,z]\), has \(g(m)=1\). The exception count is \(o(x)\) by the reciprocal mass assumption. By the classical fixed-parameter Dickman asymptotic there are \((\rho(u)+o(1))x\) \(z\)-smooth positive integers up to \(x\), where \(\rho(u)=1-\log u>1/2\). Since \(g(m)\ge-1\) for all \(m\), this gives \(\sum_{m\le x}g(m)\ge(2\rho(u)-1-o(1))x\), a contradiction. The claimed band exists.

Analytic inputs are only the classical Burgess character sum estimate (for a modern statement and references see [Hasanalizade et al.](https://arxiv.org/abs/2511.17778)) and the fixed-parameter Dickman asymptotic (see [Hildebrand–Tenenbaum's survey](https://www.math.univ-toulouse.fr/~tenenbau/PPP/Survey_friables.pdf)).

## 3. Uniform norm exclusion

If \(t n!\) is a norm from a quadratic field, the valuation of this rational norm at any inert prime is even: the local residue degree is two. Except for the fixed support of \(t\), it follows that \(v_q(n!)\) is even at every inert prime.

Partition \([X,2X]\) into \([X,1.5X]\) and \([1.5X,2X]\). Respectively use the common prime test intervals \([0.8X,0.95X]\) and \([1.05X,1.45X]\). Every prime there lies between \(n/2\) and \(n\), where \(v_q(n!)=1\), and avoids the fixed support of \(t\) for large \(X\). A candidate quadratic character must therefore be \(+1\) at every test prime except the ramified primes dividing its conductor. There are \(O_A(1)\) such ramified test primes if \(|D|\le(2X)^A\).

Choose a fixed integer \(j>2A\). Use the integer coefficients that indicate products of \(j\) different test primes. There are \(M_j\asymp_j X^j/(\log X)^j\) distinct products, all at most a constant times \(X^j\). Each candidate primitive character has a sum of these coefficients weighted by that character of size \((1-o(1))M_j\); only products involving a ramified prime contribute zero. The ordinary multiplicative large sieve for conductors \(O(X^A)\) shows that the total number of candidate characters is at most
\[
                 O_A(X^j/M_j)=O_A((\log X)^j).
\]
Signed squarefree nontrivial \(D\) determine distinct primitive quadratic characters.

Apply §2 to each candidate, increasing \(A\) slightly while keeping it below \(4\sqrt{\mathrm e}\) to absorb the constant in \((2X)^A\). The inert band it supplies has \(M_*>T\), and deleting the fixed primes dividing \(t\) changes this by at most a constant. Equation (1) with \(r=2\), all valuations prescribed even, leaves at most \(O(XT^{-1/6})\) possible rows per candidate. This beats the polylogarithmic candidate inventory. Their union has \(o(X)\) rows; summing dyadically proves (2).

## 4. An actual square-owner consequence

Fix a signed squarefree nonzero \(c\), put \(s=\operatorname{sgn}(c)\) and \(F=n!/|c|\), and suppose \(p^e\mid F+s\) for an exterior prime \(p>n\) and \(e\ge2\). Set \(x=p^e\), \(Q=(F+s)/x\), and \(L=x+Q\). The exact identity
\[
                   L^2-4s=(x-Q)^2+4F
\]
shows that if \(L^2-4s=D w^2\) with squarefree \(D>1\), then \((x-Q)+w\sqrt D\) has norm \(-4n!/|c|\). For large \(n\), \(L\) is large and \(L^2-4s\) is positive nonsquare (strictly between consecutive integer squares). Consequently (2) proves, on density-one rows, simultaneously for **every** actual exterior owner and with no prime-height cap,
\[
              \operatorname{sf}( (p^e+Q)^2-4s)>n^{\,4\sqrt{\mathrm e}-\epsilon}
\]
for every fixed \(0<\epsilon<4\sqrt{\mathrm e}\). Here \(\operatorname{sf}\) denotes the squarefree kernel, obtained by removing every square factor.

This is a restriction on the actual quadratic norm field of an owner, rather than on a chosen polynomial projection tube. It excludes all small norm fields uniformly even if the representing element has arbitrarily large height. The projection discriminant of a generic actual owner can nevertheless be much larger; no full-cover contradiction has been found.


## 5. Smooth quadratic fields of quasipolynomial discriminant

The same valuation sieve reaches farther in the smooth-conductor case. There exist absolute \(\kappa,\delta>0\) such that, for every fixed nonzero rational \(t\), on density-one rows \(n\) one has
\[
 t n!\notin {\rm N}_{\mathbb Q(\sqrt D)/\mathbb Q}
             \big(\mathbb Q(\sqrt D)^\times\big)
\]
simultaneously for every signed squarefree parameter \(D\ne0,1\) satisfying
\[
          |D|\le\exp(\kappa\log n\log\log n),
                 \qquad P^+(|D|)\le n^\delta.             \tag{8}
\]
Here \(P^+\) denotes the largest prime factor, with \(P^+(1)=1\). In particular the smoothness hypothesis allows heights exceeding every fixed power of \(n\). This extension uses Chang's unconditional short-character-sum result instead of the ordinary Burgess threshold. It is not an exclusion of arbitrary large, nonsmooth norm fields.

Specifically, [Chang, *Short character sums for composite moduli*, arXiv:1201.0299v2, Theorem 5 and condition (0.5)](https://arxiv.org/pdf/1201.0299) gives cancellation \(O(N\exp(-\sqrt{\log N}))\) for a primitive character of conductor \(f\) on intervals of length \(N\), provided
\[
 f>N>P^+(f)^{1000},\qquad
 \log N>C\left(\log P^+(f)+\frac{\log f}{\log\log f}\right)
\]
with a sufficiently large absolute \(C\). The result permits composite conductors, including the factor of at most eight in a fundamental quadratic discriminant.

For \(X\le n\le2X\), shrink the constants in (8) once so all such conductors satisfy \(f\le4\exp(2\kappa\log X\log\log X)\), \(P^+(f)\le X^{2\delta}\) for large \(X\). Conductors \(f\le X\) are already handled by (2). In the rest of the range choose \(x=\lfloor X^{1/3}\rfloor\) and \(y=\exp(\log X/(\log\log X)^2)\). For every \(d\le x^{1/4}\), the length \(N=\lfloor x/d\rfloor\) is at least \(X^{1/4}/2\). It is smaller than \(f\). Taking \(\delta,\kappa\) sufficiently small satisfies both strict conditions of Chang's theorem uniformly.

Suppose there were at most \(T=y^{1/2}\) inert primes in each dyadic band of \((y,x]\). Their total reciprocal mass is \(O(T/y)\), and the ramified primes above \(y\) also have negligible reciprocal mass since there are at most \(O(\log X\log\log X)\) of them. Define \(g\) and \(h\) as in §2, erasing the character signs below \(y\). Almost every positive integer \(m\le x\) then has \(g(m)=1\), because all its prime divisors lie at most \(x\). Thus \(\sum_{m\le x}g(m)=x-o(x)\). But
\[
 \sum_{m\le x}g(m)=
       \sum_{d\le x}h(d)\sum_{\ell\le x/d}\chi(\ell)=o(x)
\]
by Chang for \(d\le x^{1/4}\) and exactly the Euler-product/Rankin tail estimate in §2 for \(d>x^{1/4}\). The small-\(d\) contribution is \(O(x\exp(-c_1\sqrt{\log X})(\log y)^C)\) for an absolute \(c_1>0\); the tail is \(O(x\exp(-c_2(\log\log X)^2+O(\log\log X)))\). Contradiction. Some band with \(Y\le x<\sqrt X\) must contain more than \(T\) inert primes, and (1) bounds its allowable rows by \(O(XT^{-1/6})\) even after deleting the fixed support of \(t\).

It remains to control the number of candidate fields; the polynomial-size inventory from §3 must be enlarged. Use the same common top prime test intervals, but let \(j=\lceil 6\kappa\log\log X\rceil+10\). At most \(O(\log\log X)\) test primes ramify in each candidate field, since they all exceed a fixed positive multiple of \(X\). With \(M\gg X/\log X\) test primes, \(j=o(M)\), and a fraction at most \(O(j\log\log X/M)=o(1)\) of the \(\binom Mj\) products contains a ramified prime. Every other product has character value 1 due to the odd valuation of \(n!\) at each test prime. The product coefficients are supported on integers of size at most \((2X)^j\), larger than the square of the maximal conductor. The multiplicative large sieve therefore bounds the number of candidate primitive characters by
\[
        O\left(\frac{(2X)^j}{\binom Mj}\right)
                =\exp(O((\log\log X)^2)).
\]
This estimate is overwhelmed by the per-field exceptional density \(O(T^{-1/6})=\exp(-\Omega(\log X/(\log\log X)^2))\). Summing over fields and dyadic row ranges proves (8).

For the actual quadratic projection in §4, this adds the following concrete alternative: on density-one rows, the parameter \(\operatorname{sf}((p^e+Q)^2-4s)\) of every actual exterior owner must either exceed the quasipolynomial height in (8), or have a prime factor larger than \(n^\delta\). If the parameter is wholly \(n\)-smooth, then in fact every one of its prime factors divides \(p^{2e}-s\): reduce \((p^e-Q)^2+4F\) modulo such a prime, using \(F\equiv0\) there for sufficiently large \(n\). Thus in that special case the parameter divides \(\operatorname{rad}(p^{2e}-s)\). These are additional restrictions on the owner's associated field, not a proof that no owner exists.


## 6. Pointwise comparison using the externally verified ERH

For comparison, the [independently kernel-checked Dedekind ERH](https://math.mit.edu/~drew/erh/) yields a pointwise norm obstruction on a much larger height range. There is an absolute \(c_0>0\) such that for every fixed rational \(t\ne0\), sufficiently large \(n\), and any signed squarefree \(D\ne0,1\) with \(\log|D|\le c_0\sqrt n\), the rational number \(tn!\) is not a norm from \(\mathbb Q(\sqrt D)\). This is an application of the standard smoothed explicit formula, as also used in the [pointwise cofactor GRH argument](factorial-pointwise-cofactor-grh.md), not a new proof of ERH.

Fix a nonnegative smooth function \(w\) compactly supported in \((1/2,1)\) with positive integral. Under the stated zero hypothesis the primitive quadratic character satisfies
\[
       \sum_{m\ge1}\Lambda(m)\chi_D(m)w(m/n)
                         \ll_w \sqrt n\log(2|D|n).
\]
The logarithmic conductor (rather than its square) suffices here by the rapid decay of the Mellin transform of the fixed smooth weight and the standard unit-height zero count. Prime powers cost \(O_w(\sqrt n\log^2 n)\). If \(tn!\) is a norm, every unramified prime in the support splits, since its factorial valuation is one and the support of \(t\) is fixed. Ramified primes cost \(O_w(\log(2|D|))\). Therefore the very same sum is \(n\int w+o(n)-O_w(\log(2|D|))\), by the prime number theorem. Choosing \(c_0\) sufficiently small gives a contradiction.

Consequently the actual discriminant parameter from §4 obeys \(D>\exp(c_0\sqrt n)\) pointwise under this named external input, with no size restriction on either actual factor. This comparison does not replace the preceding unconditional bounds, and none of the bounds by itself excludes a square owner.
