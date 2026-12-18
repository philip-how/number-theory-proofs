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
