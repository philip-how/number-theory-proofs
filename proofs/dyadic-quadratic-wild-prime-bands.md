# Quadratic wild-phase exclusions on prime exponent bands

*AI-assisted proof note for Erdős #1102. This is an unconditional bound on a specified class of actual ordinary square owners. No restriction of general wild phases to this class has been proved.*

Fix a nonzero integer shift \(c\) and an irreducible quadratic \(F(T)=AT^2+BT+C\) with integer coefficients. For an odd prime \(p\nmid c\) let
\[
 q_p(a)=(a^{p-1}-1)/p\bmod p,\qquad \alpha_p=q_p(c)/q_p(2)
\]
when \(p\) is ordinary, meaning \(q_p(2)\ne0\). On all but \(o(X/\log X)\) prime exponents \(n\in(X,2X]\), there is **no** actual ordinary square owner \(p\) in any one specified interval
\[
 [L(X),U(X)]\subset [2X,C_FX^2],\qquad \log(U/L)=o(\log X)
\]
with both \(p^2\mid2^n+c\) and \(F(\alpha_p)=0\bmod p\). The interval may move, and the theorem holds for both signs of the nonsquare discriminant of \(F\). For example the interval can be all of \([2X,X\exp((\log X)^\beta)]\) for any fixed \(\beta<1\). It is not a bound for the union of *all* prime heights at once.

The elementary reduction is important: if \(p^2\mid 2^n+c\), raise \(2^n=-c\bmod p^2\) to the power \(p-1\), giving \(n=\alpha_p\bmod p\). So these actual pairs are among prime pairs with \(p\mid F(n)\); all estimates below bound that necessary condition.

## A joint small-divisor estimate near the diagonal

Suppose \(P=X^{1+o(1)}\), \(P\ge2X\), and consider \(m\asymp P\), \(n\asymp X\) with \(m\mid F(n)\), without requiring primality yet. By negating \(F\) if needed assume \(A>0\). Use fixed nonnegative smooth weights \(\psi_1,\psi_2\) of compact support away from zero that bound the dyadic intervals from above. For squarefree coprime \(d,r=X^{o(1)}\) using good primes (not dividing \(2AC\operatorname{disc}(F)\)), define
\[
 T_M(d,r)=\sum_{d\mid m}\psi_1(m/P)
          \sum_{\substack{r\mid n\\m\mid F(n)}}\psi_2(n/M).
\]
For \(M=X\) one has, uniformly in these levels,
\[
 T_X(d,r)=\frac Xr\!\left(\int\psi_2\right)
      \sum_{\substack{d\mid m\\(m,r)=1}}\psi_1(m/P)\frac{\rho_F(m)}m
         +O_F(X^{0.7}),
 \tag{1}
\]
where \(\rho_F(m)\) counts roots of \(F\) modulo \(m\). Here and below constants may depend on the fixed weights. We give the level argument for both signs, since an unquantified equidistribution result for each of the changing polynomials \(F(rT)\) would not suffice.

Map each pair to the integral symmetric matrix
\[
 S=\begin{pmatrix}F(n)/m&2An+B\\2An+B&4Am\end{pmatrix},\qquad
 \det S=4AC-B^2 .
\]
Conversely the lower-right entry \(C'=4Am\) and off-diagonal entry \(B'=2An+B\), with these congruences, give exactly the pair by the determinant identity. The tests \(d\mid m\), \(r\mid n\) are invariant under \(S\mapsto\gamma S\gamma^t\) for the principal subgroup \(\Gamma(Q)\), \(Q=\operatorname{lcm}(4Ad,2Ar)\). There are finitely many proper integral form classes of this fixed determinant and signature, including imprimitive classes (their content is bounded by the determinant). For indefinite signature use the usual nonsquare-discriminant reduction and Pell stabilizer, as in the quadratic-form correspondence in [Ngo, §3.2](https://arxiv.org/pdf/2107.13301). For every class, take representatives for \(\Gamma(Q)\backslash\mathrm{SL}_2(\mathbb Z)\) satisfying the two tests on that representative's form. There are \(O(Q^3)\) of them. The weighted count is a sum of automorphic kernels with first point the identity and second points \(\tau g_j\), where \(g_j\) is fixed per form class and \(\tau\) runs over the chosen cosets.

**Negative discriminant.** Write \(H=4AC-B^2>0\). The forms are positive definite and are represented as \(\sqrt H\,gg^t\), with a fixed right base point \(g_j\) for each class. Divide by the finite integral stabilizer size. On the upper half-plane the right-rotation-invariant weight has variables \(x=B'/C'\asymp M/P\), \(y=\sqrt H/C'\asymp1/P\). Use [Grimmelt–Merikoski, Theorem 8.1](https://arxiv.org/pdf/2505.00489v2), for the actual principal congruence group, with Hecke index one, the two auxiliary size parameters equal to one, and the spectral parameter of size \(M\).

**Positive discriminant.** Write \(\Delta=B^2-4AC>0\) nonsquare and put \(J=\begin{pmatrix}0&1\\1&0\end{pmatrix}\). Represent each indefinite form as \(\sqrt\Delta\,g_jJg_j^t\). Its integral stabilizer acts on \(g=\gamma g_j\) on the right by \(\pm\operatorname{diag}(e^{k\ell_j},e^{-k\ell_j})\) for \(k\in\mathbb Z\) and a fixed period \(\ell_j>0\). Here the whole coset sum reconstructs all \(\gamma\in\mathrm{SL}_2(\mathbb Z)\) satisfying the form tests; the stabilizer need not lie in \(\Gamma(Q)\). Write \(g=\begin{pmatrix}a&b\\u&v\end{pmatrix}\). Then
\[
 C'=2\sqrt\Delta\,uv,\qquad B'=\sqrt\Delta(2av-1).
\]
Insert a nonnegative smooth cutoff \(\phi_j(|v|/\sqrt P)/2\) in the weight, supported in a fixed compact subinterval of the positive half-line, with \(\sum_k\phi_j(z e^{-k\ell_j})=1\). This exists by normalizing a smooth bump over log translates. Summing it over the right stabilizer gives exactly one per form, including the two signs. Now the test function is \(f(a,u,v)\) with scales \(a\asymp M/\sqrt P\), \(|u|\asymp\sqrt P\), \(|v|\asymp\sqrt P\). Its derivatives satisfy the smooth dyadic bounds after a bounded partition, and the product of the first and third scales is \(\asymp M\). Use [Grimmelt–Merikoski, Theorem 1.1](https://arxiv.org/pdf/2505.00489v2) with both auxiliary size parameters one and the spectral parameter \(\asymp M\). The skew factors are \(\asymp M/P\) and \(\asymp1\). This argument keeps the discriminant fixed and includes the growing numerator tests in the group level.

In both cases the spectral discrepancy is
\[
 \ll X^{o(1)} M^{1/2+7/64}
        \big((1+M/P)(1+P/M)\big)^{1/2}.
\]
Indeed the first positive kernel norm is at the identity and supported on integral matrices of skew size \(O(1)\): their diagonal entries are bounded and their off-diagonal ranges have lengths \(O(1+M/P)\), \(O(1+P/M)\). For the second norm use positivity to enlarge the lattice to full \(\mathrm{SL}_2(\mathbb Z)\), which absorbs the coset representatives \(\tau\). The fixed base points then give bounded kernels at the fixed second skew scale, with at most \(O(Q^6)\) terms. Trivial characters and nonnegative weights justify domination of the discrepancy norms by the positive kernel. The congruence levels are subpower, and the quoted spectral exponent uses the unconditional \(7/64\) bound.

Apply this for \(M=X\) and \(M_2=X^{1.02}\), obtaining errors \(O(X^{0.7})\) in both cases. All geometric terms cancel in \(T_X-(X/M_2)T_{M_2}\). In the definite case Haar measure in \((B',C')\) after angular integration is a fixed multiple of \(dB'dC'/C'\). In the indefinite case the invariant coordinate density \(da\,du\,dv/|u|\) becomes a fixed multiple of \(dB'dC'/C'\,dv/|v|\); the log cutoff in \(v\) is independent of \(M\). Thus the Haar integrals are exactly proportional to \(M\), with no need to evaluate the mass from the chosen cosets.

At the longer scale the coprime conditions are elementary: if \((m,r)>1\) there are no solutions because the relevant prime does not divide \(C\); otherwise there are \(\rho_F(m)\) classes modulo \(mr\). Smooth Poisson summation gives its zero term at length \(M_2\), with negligible total nonzero terms since \(mr=X^{1+o(1)}\). This proves (1).

## Double sieve near \(P=X^{1+o(1)}\)

To test a squarefree level \(N\mid mn\) at good primes, split it uniquely as \(N=dr\) with \(d\mid m\), \(r\mid n\): a common good prime would divide \(C\). The root-counting Dirichlet series away from finitely many primes is \(\zeta(s)L(s,\chi_\Delta)/\zeta(2s)\), where \(\chi_\Delta\) is the fixed quadratic character of the discriminant. By the elementary hyperbola argument its summatory function has a linear main term plus \(O_F(\sqrt x\log^{O_F(1)}x)\). Imposing \(d\mid m\), \((m,r)=1\) changes the local factors by \(g_m(\ell)\), \(1-g_m(\ell)\) in its residue, where \(g_m(\ell)=2/(\ell+1)\) at split primes and zero at inert primes. For example the split-prime series factor is \((1+\ell^{-s})/(1-\ell^{-s})\), so the restrictions multiply it by \(2\ell^{-s}/(1+\ell^{-s})\) or \((1-\ell^{-s})/(1+\ell^{-s})\). The correction convolutions cost only subpower for subpower levels in the square-root error; the finitely many bad local factors have bounded root counts at prime powers because the discriminant is fixed and nonzero. Partial summation in (1) then gives the product \(mn\) a local density
\[
 G(\ell)=g_m(\ell)+(1-g_m(\ell))/\ell.
\]
This has sieve dimension two: \(3/\ell+O(\ell^{-2})\) at split primes and \(1/\ell\) at inert primes.

Selberg upper weights supported on \(R=X^{o(1)}\) give \(O_F(X/(\log R)^2)+O_F(X^{0.71})\) prime pairs in a dyad. The denominator is \(\gg(\log R)^2\) by the truncated Euler product: choose good primes up to a small fixed power of \(R\), for which the normalized divisor product has mean log size smaller than \(\log R/2\), and retain the part under \(R\). There are only subpower-many combined support levels and assignments \(dr=N\), so their errors remain power-saving. For \(Y=X^{1+o(1)}\), put \(B_X=\max(1,\log(Y/X))\) and choose \(\log R=\log X(B_X/\log X)^{1/4}\). Summing the dyads from \(2X\) to \(Y\) now costs \(o(X/\log X)\).

## Higher prime bands: switch to the complementary divisor

For a dyad \(P\ge X^{1+\delta}\) with fixed \(\delta>0\), write \(F(n)=kp\), \(k\asymp_F K=X^2/P\). At each of the \(\rho_F(k)\) residue classes \(a\bmod k\), write \(n=a+kz\); sieve simultaneous primality of \(a+kz\) and \(F(a+kz)/k\). At a good prime not dividing \(k\), their excluded residues are disjoint since \(F(0)=C\ne0\), and number \(1+\rho_F(\ell)\). The length of the progression is comparable to \(X/k\gg X^\delta\), so a sufficiently small fixed power of \(X^\delta\) gives an upper bound
\[
 \ll_{F,\delta}\frac{X}{k(\log X)^2}
    \prod_{\ell\mid k,\ \ell\ \mathrm{good}}
             \left(1-(1+\rho_F(\ell))/\ell\right)^{-1}
       +X^{\delta/4}
\]
per class. The product loss is \(1+O(1/\ell)\) per good prime. Multiplying \(\rho_F(k)\) by it preserves a linear upper bound for the summatory function: the correction Euler-series ratios have absolutely summable coefficients weighted by \(1/k\), since their nonconstant coefficients at a split prime are \(O(1/\ell)\). Thus the weighted sum with \(1/k\) on \(k\asymp K\) is \(O_F(1)\), and the total is \(O_{F,\delta}(X/\log^2 X)\) per dyad. This also covers bounded cofactors.

For a moving interval of logarithmic width \(o(\log X)\), take any subsequence and pass to a further one on which \(\log L/\log X\) converges. If it converges to one, \(U=X^{1+o(1)}\) and the near-diagonal result applies. Otherwise the higher dyadic bound applies at some fixed \(\delta>0\), multiplied by \(o(\log X)\) dyads. This proves the stated uniform band result on prime rows, for either discriminant sign. It leaves unrestricted actual square owners open.


## A positive proportion of integer rows clear this quadratic condition at every height

For **every fixed nonzero integer shift \(c\)**, a positive lower proportion of integer exponents avoid **every** ordinary square owner satisfying \(F(\alpha_p)=0\bmod p\), with no restriction on \(p\). No known squarefree anchor is needed. This is about one fixed quadratic \(F\); we do not assert joint clearance for an arbitrary finite family.

First fix **any** progression \(n\equiv b\bmod M\), with \(N=X/M+O(1)\) rows in \((X,2X]\). There is a constant \(\eta_F>0\) independent of \(M,b\) such that at least \((\eta_F+o_{F,M}(1))N\) of these rows have no prime factor \(p>2X\) in \(F(n)\). Here is the uniformity argument, which matters because the progression is chosen later.

For \(2X\le P\le X^{1+\delta_0}\) with a sufficiently small fixed \(\delta_0>0\), the modulus-only sieve gives at most
\[
              C_F\frac{N}{\log P}+O_{F,M}(P^{1-\varepsilon_0})
 \tag{2}
\]
pairs with \(n\) in that progression and \(P<p\le2P\) dividing \(F(n)\), where the error is \(o(X/\log X)\) throughout this range. One proof uses the uniform-level Weyl-sum estimates of [Duke–Friedlander–Iwaniec and Ngo, formulas (1.2) and (1.4)](https://arxiv.org/pdf/2107.13301), for the fixed polynomial \(F(b+MT)\), applied to its root arc of length \(O(X/(MP))\). As the modulus and arc ranges are dyadic, smooth or Selberg majorants suffice. At \(m\) coprime to \(M\) this polynomial has exactly \(\rho_F(m)\) roots, so its zero mode has the same local factors as above, except that the root-counting residue is multiplied by \(\prod_{\ell\mid M}(1-g_m(\ell))\) at good primes. The Selberg denominator loses precisely the same factors when those primes are deleted from its product. Thus the **leading** \(C_F\) is uniform in the fixed progression. Constants in the power-saving error may depend on it. For example one can take Fourier degree \(P^{0.04}\) and sieve support \(P^{0.001}\), giving an error \(O_{F,M}(P^{0.98})\), and take \(\delta_0\) small. The estimates are for roots of a fixed irreducible polynomial, so this argument does not require uniformity in a growing \(M\). The joint spectral proof earlier in this note also yields (2) for small \(\delta_0\), by keeping \(r=M\) fixed.

The total log weight of the pairs \(p>2X,\ p\mid F(n)\) on this progression is at most \(N\log X+O_{F,M}(N)\). Indeed summing \(\log|F(n)|\) gives \(2N\log X+O_F(N)\), and even subtracting only the first powers of good \(p\le2X\), \(p\nmid M\), subtracts \(N\log X+O_{F,M}(N)\). For that subtraction, CRT gives \(N\rho_F(p)/p+O(\rho_F(p))\) rows, and \(\sum_{p\le2X}\rho_F(p)\log p/p=\log X+O_F(1)\) by fixed quadratic prime counts. The rounding errors have sum \(O_F(X)=O_{F,M}(N)\). Higher powers are immaterial for the upper bound. By (2), choose a fixed small \(0<\delta<\delta_0\) so that pairs with \(2X<p\le X^{1+\delta}\) number at most \(N/2+o(N)\), uniformly in any fixed progression as \(X\) tends to infinity. Every large-prime pair costs at least \(\log X\), and pairs above \(X^{1+\delta}\) cost an extra \(\delta\log X\). It follows that the total number of pairs above \(2X\) is at most
\[
 \left(\frac{1+\delta/2}{1+\delta}+o_{F,M}(1)\right)N.
\]
In particular at least a fixed \(\eta_F\) proportion of the progression has no such prime. Quadratic friability itself has earlier precedents, including [Dartyge, Martin and Tenenbaum](https://personal.math.ubc.ca/~gerg/papers/downloads/PVFLPF.pdf) and the stronger special \(n^2+1\) result of [Harman](https://doi.org/10.1007/s00605-007-0509-3). The feature used here is the positive fraction uniform in the subsequently chosen fixed progression, for the square-screen application.

For the low prime squares no anchor is needed. A supporting ordinary prime \(p\) occupies just one exponent class modulo \(p d_p\), \(d_p=\operatorname{ord}_p(2)\). We have the uniform mass bound
\[
                  \sum_{p\ge3}\frac{1}{p d_p}<0.89.
\]
Indeed \(d_p\ge\lceil\log_2(p+1)\rceil\), with \(\log_2\) in this formula denoting base two. Using this bound the ten odd primes through 31 contribute less than \(0.36725\). From \(\vartheta(x)=\sum_{p\le x}\log p\le2x\), partial summation bounds the remainder by \(\log 2\,[2/\log31+2/(\log31)^2]<0.52126\). The elementary Chebyshev bound used here follows by induction from the central binomial coefficients: the primes between \(\lceil N/2\rceil\) and \(N\) larger than the former divide \(\binom{N}{\lfloor N/2\rfloor}\).

Now choose a large fixed cutoff \(B\) and take the common period of the ordinary square tests through \(B\). At least \(0.11\) of its classes survive, by the union bound. By the uniform progression result above, at least \((0.11\eta_F+o(1))X\) rows both survive these tests and have no \(p>2X\) factor of \(F(n)\). All remaining ordinary square owners \(B<p\le2X\), without conditioning on \(F\), cost at most
\[
           X\sum_{p>B}\frac1{p d_p}+O(\pi(2X))
\]
rows. Choose \(B\) so the convergent tail costs less than half the preceding main term. The positive proportion remaining avoids every ordinary square owner whose wild phase satisfies this fixed irreducible quadratic. The prime-row band result and the integer-row all-height result both leave unrestricted ordinary phases and common-Wieferich squares open.


## Simultaneous clearance for a growing menu of shifts

If \(F\) is primitive, one can clear this same quadratic phase for any prescribed menu of at most \(c_F\sqrt{\log X}\) integer shifts simultaneously, on \(\gg_F X/\log\log X\) integer rows in \((X,2X]\). The shifts may depend on \(X\); their values are unrestricted. The constant \(c_F>0\) is sufficiently small. Different quadratic conditions are not combined here.

Take the odd primorial \(M=\prod_{3\le p\le B}p\), with \(B=a\log X/3\) and a sufficiently small fixed \(a>0\), so \(M\le X^a\). The preceding smooth-value argument is uniform over all residues modulo this \(M\), with a small change to the log budget. For clarity, repeat the near-diagonal proof with the test \(n\equiv b\bmod M\), the coprimality \((m,M)=1\), and only the modulus-primality sieve. Use a sufficiently small fixed power of \(X\) for weight support. The form-group level \(Q\) is \(O_F(Md)\) at a combined divisor level \(d\). The extra norm cost \(Q^3\) and the divisor-weight sum are absorbed by the power saving when \(a\) and the support exponent are small. Comparison with length \(X^{1.02}\) still has negligible Poisson errors, since \(mM\le X^{1+\delta_0+a}\) in the middle bands under use. In the root series the omitted factors at the primes of \(M\) cost \(X^{o(1)}\) in the square-root error (their absolute convolution cost is bounded by \(\prod_{p\le B}(1+O_F(p^{-1/2}))\)); their main factors cancel the omitted factors in the Selberg denominator. All these primes are below any fixed positive power of the support level. This gives per dyad \(C_F N/\log X\) plus a power-saving error uniform in \(b\), where \(N=X/M+O(1)\), as in (2). Summing the middle bands up to \(X^{1+\delta}\) costs at most \(N/4+o(N)\) on choosing a sufficiently small fixed \(\delta>0\).

For the weighted estimate, subtract just the first powers of primes up to \(Z=X/M\), omitting the primes of \(M\) and the finitely many bad primes from the subtraction. Rounding now costs \(O_F(Z)=O_F(N)\). This subtracts \(N(\log X-\log M-O_F(\log B))+O_F(N)\), leaving at most \((1+a+o(1))N\log X\) weight on primes above \(2X\). As before, every pair above \(X^{1+\delta}\) pays a surcharge \(\delta\log X\), and at most \(N/4+o(N)\) pairs are in the middle range without a surcharge. Take \(a\le\delta/4\). The total number of pairs above \(2X\) is at most \((1-\delta/(2(1+\delta))+o(1))N\). Thus a fixed positive proportion of **every** residue class modulo \(M\) consists of the required \(F\)-smooth rows.

Select only the residues with \((F(n),M)=1\). Since \(F\) is primitive and has degree two, it never uses all residue classes at an odd prime. These residues have fraction
\[
                   \prod_{3\le p\le B}(1-\rho_F(p)/p)\asymp_F1/\log B
\]
by the prime-root Mertens sum. The selected smooth rows therefore number \(\gg_F X/\log B\), and any phase-conditioned owner at \(p\le B\) is impossible for all shifts at once. For the remaining low owners \(B<p\le2X\), one can bound the unconditional ordinary period tail by
\[
                  \sum_{p>B}\frac1{p d_p}\ll\frac1{\sqrt B\log B}.
\]
Indeed in a dyad \(P<p\le2P\) the logarithmic weight of primes with \(d_p\le R\) is \(O(\min(R^2,P))\), by the product of \(2^j-1\) for \(j\le R\) and the Chebyshev bound. Integrating against \(dR/R^2\) gives \(\sum_{p\asymp P}(\log p)/d_p\ll\sqrt P\). Divide by \(P\log P\) and sum bands. Thus for a menu of \(m\) shifts the low owners cost at most \(O(mX/(\sqrt B\log B)+mX/\log X)\) rows, irrespective of the shifts' values. With \(m\le c_F\sqrt{\log X}\) the first term is less than half the selected main lower bound for small \(c_F\), and the second is lower order. The high owners are already absent on these same rows because \(F(n)\) has no prime factor above \(2X\). This proves simultaneous all-height clearance for the fixed phase condition, not for arbitrary square owners.


For a menu consisting of **all bounded shifts**, the same rows can handle the larger magnitude window
\[
          |c|\le c'_F\frac{(\log X)^{2/3}}{(\log\log X)^{1/3}}
\]
for sufficiently small \(c'_F>0\). Indeed if \(2\) and \(-c\) are multiplicatively independent modulo rational torsion, every supporting prime has \(|\langle2,-c\rangle|=d_p\). Put \(L_c=\log(2|c|)\). For \(d_p\le T\), two elements of a rectangular exponent box of side lengths comparable to \(\sqrt{TL_c}\) and \(\sqrt{T/L_c}\), with more than \(T\) points, collide modulo \(p\). For \(T\ge L_c\) the product over all nonzero possible differences of the cleared numerators of \(2^u(-c)^v-1\) has log size \(O(T^{3/2}\sqrt{L_c})\). There are \(O(T)\) difference pairs, each numerator has log size \(O(\sqrt{TL_c})\), and none is zero by independence. For \(T<L_c\) the simpler one-base \(O(T^2)\) budget is at most the same bound. In a prime dyad \(P\), truncate the budget by \(O(P)\) and integrate against \(dT/T^2\). This gives \(\sum(\log p)/d_p\ll P^{1/3}L_c^{1/3}\) over the supporting primes, and their reciprocal-period tail beyond \(B\) is \(O(L_c^{1/3}/(B^{2/3}\log B))\). Summing this over the stated magnitude window is sufficiently small relative to \(1/\log B\) by taking \(c'_F\) small. The dependent shifts \(c=\pm2^j\) have only \(O(\log\log X)\) occurrences in the window and may use the previous square-root bound; \(c=0\) has no odd owner. All additive \(\pi(2X)\) costs are lower order. Thus this enlarges the simultaneous magnitude window but still assumes the same fixed irreducible quadratic phase for all shifts.
