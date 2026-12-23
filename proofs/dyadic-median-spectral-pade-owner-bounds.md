# Median-spectral Padé bounds at actual shifted-power square owners

*AI-assisted partial result, 23 December 2026. These are bounds for actual prime-power divisors having a prescribed polynomial-block representation. They do not exclude unrestricted singleton Wieferich owners and do not settle fixed-shift squarefree infinitude.*

## 1. Statement and a real improvement

Let \(F\in\mathbf Z[T]\) be primitive irreducible of degree \(d\ge1\), with positive leading coefficient \(A\) and \(F(0)\ne0\). Write its roots \(\alpha_i\), and put \(\beta_i=A\alpha_i\), the conjugates of the algebraic integer \(\beta=A\alpha\). For a real list \(u_1\ge\cdots\ge u_d\), define the **upper-half mean**
\[
 B(u)=\frac2d\left(\sum_{i=1}^{\lfloor d/2\rfloor}u_i+
                   \frac{d\bmod2}{2}u_{\lceil d/2\rceil}\right).
\]
Set
\[
 \mathcal J(F)=\log A+B\big((\log|\beta_i|)_i\big)
              =2\log A+B\big((\log|\alpha_i|)_i\big).
\tag{1}
\]
The last equality uses translation equivariance of the upper-half mean. Assume \(\mathcal J(F)>0\). This holds unless \(A=1\) and \(F\) is cyclotomic: \(\sum_i\log|\beta_i|=\log|\operatorname{Norm}\beta|\ge0\), and the upper-half mean of these numbers is nonnegative, vanishing only when the list consists entirely of zeros. Kronecker's theorem then handles the monic case.

Let \(X=2^k,\ H=k\log2,\ k\to\infty\), and suppose \(F(X)\ne0\) and \(p\) is an odd prime with
\[
 p^E\mid 2^N+1,\qquad p^v\mid F(X),\qquad E\ge2,\ v\ge1.
\]
Here \(v\) can be any positive lower bound on the actual valuation. Assume \(p\to\infty\), and put \(K=\lceil E/v\rceil\). Exclude the finitely many primes dividing \(A\operatorname{Norm}(\beta)\) or the discriminant of the monic minimal polynomial of \(\beta\). Then uniformly, when \(K\ge2\),
\[
 \boxed{\displaystyle
  2E\log p\le d\left(KH+\frac Nk\,\mathcal J(F)+o(KH)\right).}
\tag{2}
\]
For \(K=1\) the same assertion holds if no positive power of \(\alpha\) is a negative integral or fractional power of 2. In particular it holds in this case for \(F\) whose roots do not all have the same modulus.

For the common special case \(p=F(2^k)>0\) prime, take \(v=1,\ K=E\). Then
\[
 \frac Nk\,\mathcal J(F)\ge(1-o(1))E k\log2,\qquad
 \log p\le (d+o(1))\sqrt{\frac{N\mathcal J(F)\log2}{E}}.
\tag{3}
\]
The previous [worst-root uniform Padé bound](dyadic-squareowner-polynomial-shape-norm-pade.md) uses \(\log A+\log\max_i\max(1,|\beta_i|)\) instead of \(\mathcal J(F)\). The median-spectral constant never exceeds that bound and can be substantially smaller. For example, \(F(T)=T^3-T-1\) has one real root \(R>1\) and two nonreal roots of modulus \(R^{-1/2}\), so \(\mathcal J(F)=\frac12\log R\), improving the square-owner height coefficient by a factor \(\sqrt2\). At depth two it also improves the previous Mahler-measure constant for this cubic.

The theorem is not confined to prime polynomial values. Put \(\eta=\log p/(dH)\). For \(v=1,\ K=E\), (2) has content for any prime factor \(p\) occupying more than half the logarithmic size of the polynomial word: \((2\eta-1)EH\le (N/k)\mathcal J(F)+o(EH)\). At deeper polynomial contacts \(v>1\), the smaller approximation order \(K=\lceil E/v\rceil\) is a further gain.

## 2. Local ideal and exact Padé identities

For \(\beta=A\alpha\) its minimal polynomial is the monic integral polynomial \(A^{d-1}F(T/A)\). Write \(\pi=AX-\beta\) and \(z=-\pi/\beta=1-X/\alpha\) in \(\mathbf Q(\alpha)\). After the stated finite exclusion on \(p\), reduction \(T\mapsto AX\bmod p\) gives a simple root of the minimal polynomial of \(\beta\). Dedekind factorization applies (the index is prime to \(p\)), so there is exactly one prime ideal \(\mathfrak p\) of the ring of integers over \(p\) where \(\pi\) is nonunit, with norm \(p\), residue degree one and ramification index one. Since \(\operatorname{Norm}\pi=A^{d-1}F(X)\), its valuation there is \(v_p(F(X))\ge v\). Also \(\beta\) is a \(\mathfrak p\)-unit. Thus \(z^K\) belongs to \(\mathfrak p^E\).

For nonnegative integers \(m,\nu\) with \(m+\nu=K-1\), and integer \(j>m\), use the integral polynomials
\[
 Q_\nu(z)=\sum_{\ell=0}^\nu
 \binom{m+\nu-\ell}{m}\binom{j-m+\ell-1}{\ell}z^\ell,\qquad
 P_\nu(z)=\sum_{\ell=0}^m(-1)^\ell
 \binom{m+\nu-\ell}{\nu}\binom{j+\nu}{\ell}z^\ell.
\]
The [elementary binomial Padé identity](dyadic-depth-odd-predecessor-height.md) gives
\[
 (1-z)^j Q_\nu(z)\equiv P_\nu(z)\pmod{z^K}.
\tag{4}
\]
The exact degrees are \(\nu,m\), their constant coefficients are equal and positive, \(P_\nu(1)=(-1)^m\binom{j-1}{m}\ne0,\ Q_\nu(1)>0\). For neighboring \(\nu,\nu+1\), whenever both satisfy \(j>m\), the cross difference is a nonzero constant times \(z^K\): both congruences give divisibility by \(z^K\), and the first product \(P_\nu Q_{\nu+1}\) has exact degree \(K\), versus \(K-2\) for \(P_{\nu+1}Q_\nu\).

Write \(N=qk+t\), \(0\le t<k\), \(s=t/k\). Applying (4) to the actual rational divisibility, and clearing the local-unit denominators, gives an algebraic integer divisible by \(\mathfrak p^E\):
\[
 \begin{array}{ll}
 \text{floor }j=q:&
 I_\nu=\beta^{\max(m,\nu)}
         [A^q Q_\nu(z)+2^t\beta^q P_\nu(z)],\\
 \text{ceiling }j=q+1:&
 I_\nu=\beta^{\max(m,\nu)}
         [2^{k-t}A^{q+1} Q_\nu(z)+\beta^{q+1}P_\nu(z)].
 \end{array}
\tag{5}
\]
Indeed \(2^t X^q+1\) is the original row; multiplication by \(2^{k-t}\) gives \(X^{q+1}+2^{k-t}\) for the ceiling. Use \(AX=\beta(1-z)\) and multiply by \(A^j Q_\nu(z)\). All displayed denominators are cleared by \(\beta^{\max(m,\nu)}\).

## 3. Exact median minimization and floor/ceiling rounding

Let \(a=\log A,\ h_i=\log|\alpha_i|\), \(b=B((h_i)_i)\), and choose the upper median \(\mu=h_{\lceil d/2\rceil}\) in decreasing order. With \(\tau=q/H\), set \(x=\tau a\). A useful elementary fact is
\[
 |\mu|\le\mathcal J(F).
\tag{6}
\]
For the shifted list \(h_i+a=\log|\beta_i|\), the upper-half mean \(b+a\) dominates the absolute value of its median \(\mu+a\): if the median is nonnegative this is immediate; if negative, the lower-half weighted sum is at most half the list length times that median, and the entire sum is nonnegative. Thus \(|\mu|\le|\mu+a|+a\le b+2a=\mathcal J(F)\). This argument works with the weighted middle entry when \(d\) is odd.

Suppose contrary to (2) that on a sequence
\[
 \Delta=2\eta E-K-\tau\mathcal J(F)\ge\delta K,\qquad
 \eta=\frac{\log p}{dH}
\tag{7}
\]
for a fixed \(\delta>0\). Since \(p^v\mid F(X)\) and \(F\) is fixed, \(v\eta\le1+O_F(1/H)\); here \(F(X)>0\) for large \(k\), and it is nonzero. Hence \(\eta E\le K(1+o(1))\), and (7) using \(\mathcal J(F)>0\) gives \(q/K=O_F(H)\). It also gives \(\tau|\mu|\le(1+o(1))K-\Delta\).

Temporarily consider the following **real envelopes**, for any real \(\nu\), before choosing valid Padé degrees:
\[
 \begin{aligned}
 f_0(\nu)&=x+\frac1d\sum_i
             \max\{\nu,K-1-\nu+s+\tau h_i\},\\
 f_1(\nu)&=x+\frac1d\sum_i
             \max\{\nu+1-s,K-1-\nu+\tau h_i\}.
 \end{aligned}
\tag{8}
\]
They are 1-Lipschitz. The term \(q+1\), rather than \(q\), in the ceiling contributes only \(O_F(1/H)\) to its height; we absorb this after optimizing these envelopes. The real minimum of the first is at
 \(\theta=(K-1+s+\tau\mu)/2\), and of the second at \(\theta-1/2\). Indeed, writing
 \(\max(u,C-u+\tau h)=u+(C-2u+\tau h)_+\), the derivative changes sign at a median. Evaluating at the median gives the upper-half sum formula, including the fractional middle index if odd. Thus the minima of (8) are respectively
\[
 \frac{K-1+s+\tau\mathcal J(F)}2,\qquad
 \frac{K-s+\tau\mathcal J(F)}2.
\tag{9}
\]
In particular they lie below the norm threshold \(\eta E\) by respective real margins \((1-s+\Delta)/2,\ (s+\Delta)/2\).

If \(K\) is bounded, choose the integer nearest \(\theta\) for the floor and the integer nearest \(\theta-1/2\) for the ceiling. Their distances \(d_0,d_1\) to the integers sum to exactly \(1/2\). The sum of the two margins left after rounding is therefore \(\Delta\), so at least one choice has its envelope \(\le\eta E-\Delta/2\). It is a valid degree \(0\le\nu\le K-1\): (6)-(7) give
\[
 \frac{-1+s+\Delta}{2}-o(K)\le\theta
   \le K-\frac{1-s+\Delta}{2}+o(K).
\]
For bounded \(K\), the lower bound is strictly above \(-1/2\) eventually, and the analogous upper bound for \(\theta-1/2\) is strictly below \(K-1/2\). If the floor nearest integer is \(K\), its distance is at least \((1-s+\Delta)/2-o(K)\), so it cannot have positive margin \(\Delta/2\). If the ceiling nearest integer is \(-1\), the same argument with \((s+\Delta)/2\) applies. More distant invalid integers are impossible by the displayed ranges.

If \(K\to\infty\), (6)-(7) instead give \(\delta K/3<\theta<(1-\delta/3)K\) eventually. For the floor take an integer nearest \(\theta\) and its successor. Both are valid, and each has \(f_0(\nu)\le\eta E-\Delta/2+O(1)\).

Crucially, the selected degrees always have \(m=K-1-\nu<j\), even if \(q<K\). In the floor envelope, the mean of the second terms is \(m+s+\tau d^{-1}\sum_i\log|\beta_i|\ge m+s\); the ceiling envelope likewise is at least \(m\). The actual congruence yields \(E\log p\le\log(2^N+1)\), so \(q+s=N/k\ge d\eta E-o(1)\). If \(m\ge q\) in the floor choice or \(m\ge q+1\) in the ceiling choice, the respective envelope would be at least \(q+s\ge\eta E-o(1)\), contradicting its strict margin. Thus the Padé hypotheses hold.

## 4. Norms and the exact contradiction

The \(i\)-th embedding satisfies \(\log|z_i|=H+O_F(1)\). The coefficient 1-norms of both Padé polynomials have logarithm \(O(K\log(2+j/K))=o(KH)\), using \(q/K=O_F(H)\), elementary binomial bounds and \(j\ge m+1\). At each embedding, the log absolute size of (5), when nonzero, is bounded by \(H\) times the corresponding summand of (8) (including \(x\)) plus \(o(KH)\). This includes clearing \(\beta\)'s denominator (cost \(O_F(K)\)), the \(q+1\) correction for the ceiling and the triangle inequality. Consequently for each selected degree, if \(I_\nu\ne0\),
\[
 \log|\operatorname{Norm} I_\nu|
   \le dHf_i(\nu)+o(KH)<dH\eta E=E\log p.
\]
This contradicts the ideal divisibility, since a nonzero algebraic integer in \(\mathfrak p^E\) has absolute norm at least \(p^E\). Therefore \(I_\nu=0\) exactly.

For growing \(K\) use the two adjacent floor approximants, with identical \(j=q\). Their exact equalities force \(P_\nu(z)Q_{\nu+1}(z)-P_{\nu+1}(z)Q_\nu(z)=0\), contradicting the nonzero cross-difference monomial (\(z\ne0\)).

For each fixed \(K\ge2\) one equality suffices. Write \(\mathcal R=\operatorname{lead}(P_\nu)/\operatorname{lead}(Q_\nu)\), nonzero rational of log height \(O_K(\log(j+2))\), and
\[
 G(Z)=\frac{P_\nu(Z)}{\mathcal R Q_\nu(Z)(Z-1)^{m-\nu}}.
\tag{10}
\]
It tends to one at infinity and is not identically one. For \(m\ne\nu\), the finite nonzero values of \(P_\nu(1),Q_\nu(1)\) contradict the required zero or pole; for \(m=\nu\ge1\), the alternating coefficients of \(P_\nu\) versus positive coefficients of \(Q_\nu\), with equal positive constants, contradict proportionality. The coefficients of numerator and denominator, after clearing rational constants, have size \(\operatorname{poly}_K(j+2)\); since their nonzero difference cannot vanish at an argument of greater than polynomial size (elementary Cauchy root bound), at \(z_i\) with \(|z_i|\asymp_F X\) we have \(G(z_i)\ne1\) and \(G(z_i)=1+O_{F,K}(\operatorname{poly}(j+2)/X)\). The assumed violation yields \(N=O_{F,K}(k^2)\), so the error is exponentially small in \(H\).

The equality of (5) has the form \(C A^j Q_\nu(z)=-D\beta^jP_\nu(z)\) with \(C,D\) positive integral powers of 2; hence
\[
 G(z)=(-1)^{1-(m-\nu)}(C/D)2^{-k(m-\nu)}
       \alpha^{-j+m-\nu}/\mathcal R.
\]
In any fixed complex embedding its principal logarithm near one is nonzero of absolute size at most \(\operatorname{poly}_{F,K}(N)/X\). It is a complex linear form in logarithms of \(\alpha,2,|\mathcal R|,-1\), with integer coefficients \(O_{F,K}(N)\) (adjust the imaginary branch by an integral multiple of \(2\pi i\)). The [Baker–Wüstholz complex logarithmic-form theorem](https://doi.org/10.1515/crll.1993.442.19), with its explicit dependence on heights, degree and coefficient size also stated by [Wüstholz himself, §5](https://assets.cambridge.org/97805218/07999/excerpt/9780521807999_excerpt.pdf), bounds the log of its absolute value below by \(-O_{F,K}((\log(2N))^2)\): the only varying log height is that of \(\mathcal R\), \(O_K(\log(2N))\). Omit any base equal to one or zero coefficient. This contradicts the upper bound \(-H+O_{F,K}(\log(2N))\) and \(N=O_{F,K}(k^2)\).

For \(K=1\), the selected Padé polynomials are both 1. Equality says \(\alpha^j=-C/D\), excluded by the stated hypothesis, and \(j>0\) was checked already. The subsequence alternatives prove (2).

## 5. Uniform moving-polynomial version

All statements remain uniform for degree \(d\) bounded and moving primitive irreducible \(F\), under the same finite local-prime exclusions for each \(F\), with positive \(\mathcal J(F)\). Let \(h=\log(2+\max|\operatorname{coeff}F|)\). For growing \(K\) it suffices that \(h=o(k)\); for bounded \(K\ge2\) assume \(h(\log(2k))^2=o(k)\). For \(K=1\) use \(h=o(k)\) and the same explicit exact-equality exclusion.

Indeed all root log moduli of \(\alpha\) and \(\beta\) are \(O_d(h)\) by the Cauchy upper and reciprocal lower bounds. The positive values of \(\mathcal J(F)\) are bounded uniformly away from zero in bounded degree: if \(A>1\), use \(\mathcal J(F)\ge\log 2\); if \(A=1\) and the upper-half mean tends to zero, the median bound in (6) forces the maximum log modulus to be \(O_d(B)\) (subtract the other upper-half entries, each at least \(-B\)). Consequently all roots would have bounded modulus and the monic integer coefficient lists belong to a finite set, contradiction with a positive mean tending to zero. In either case \(\mathcal J(F)\ll_d h\).

Under violation (7), \(q/K=O_d(H)\). The polynomial-height error in \(v\eta\le1+O_d(h/H)=1+o(1)\) is harmless; all archimedean log errors in §4 are now \(O_d(Kh+K\log(2+j/K))=o(KH)\). For the fixed-\(K\) logarithmic-form argument the algebraic logarithm of \(\alpha\) has modified height \(O_d(h)\), and the theorem's constant depends only on the degree bound and number of logarithms, not on the particular field. The new lower log bound is \(-O_{d,K}(h(\log(2N))^2)\), while the upper log bound is \(-H+O_{d,K}(h+\log(2N))\). Under violation \(N=O_{d,K}(k^2)\), the bounded-\(K\) condition gives the same contradiction. This verifies uniformity. No varying-field or small-prime zero-free-region assertion is needed.

## 6. Density-one actual primitive-owner clearance in polynomial block menus

Fix color \(s\ge0\), integer \(D\ge1\), \(\epsilon>0\), \(b\ge0\) with \(bD<1/2\). For a density-one set of odd prime ranks \(r\in[Y,2Y]\), \(Y\to\infty\), let \(N=2^s r\). There is **no true primitive square owner** \(p\) of \(2^N+1\) with \(\operatorname{ord}_p(2)=2N\) admitting
\[
 p\mid F(2^k),\qquad
 \log p\ge (1/2+\epsilon)d k\log2,
\tag{11}
\]
where \(k\ge1\), and \(F\) is any monic integer polynomial of degree \(1\le d\le D\), with nonzero constant, \(F(2^k)\ne0\), and coefficient magnitudes \(\le Y^b\). There is no initial upper cap on \(p\). For general nonmonic integer polynomials with positive leading coefficient the same holds when \(b(D+1)<1/2\).

Proof: first reduce to irreducible factors, whose degrees remain \(\le D\), and whose coefficient bound increases by only a fixed factor. The elementary Mahler estimates \(M(F)\le\|F\|_2\) (Jensen and Parseval), multiplicativity, \(M(G)\ge1\) for nonzero integral \(G\), and the coefficient bound \(|g_i|\le\binom{\deg G}{i}M(G)\) give \(\max|g_i|\le2^D\sqrt{D+1}Y^b\) for every primitive factor \(G\). A prime of exact order \(2N\) exceeds \(2N\), so does not divide the content of \(F\), which is \(\le Y^b\) with \(b<1/2\). It divides at least one primitive irreducible factor value, which is nonzero because \(F(2^k)\ne0\); condition (11) remains true relative to that factor's degree. Factors of monic polynomials are monic.

Cyclotomic irreducible factors \(G=\Phi_m\) are harmless here. If \(\deg G\le D\), then \(m\) belongs to a fixed finite list. For large \(r\), \(p\nmid m\), so the primitive order of \(2^k\) modulo \(p\) is \(m\). Hence \(m\mid 2N=2^{s+1}r\), forcing a power of two \(m\) for sufficiently large \(r\). Also \(k\ge2N/m\). Because \(\varphi(m)/m\ge1/2\), (11) for degree \(\varphi(m)\) gives \(2\log p\ge(1+2\epsilon)\varphi(m)(2N/m)\log2\ge(1+2\epsilon)N\log2\), incompatible with \(p^2\le2^N+1\). Thus only noncyclotomic irreducible factors need to be counted below.

Separate \(k\le(\log Y)^4\). For each of the \(O_D(Y^{bD})\) monic irreducible choices (nonmonic \(O_D(Y^{b(D+1)})\)) and each such \(k\), the nonzero value has \(O_{D,b}((\log Y)^4)\) distinct prime divisors by its size bound; the contribution is \(O(Y^{bD}(\log Y)^8)\).

For larger \(k\), \(h=O_{D,b}(\log Y)\). By (11) and \(p^2\le2^N+1\) we have \(k=O_s(Y)\), so \(h(\log(2k))^2=o(k)\). Primes in (11) exceed \(\exp(c k)\), and all the exceptional discriminant/constant/leading prime bounds are \(\exp(O_D(h))\) by elementary polynomial discriminant coefficient bounds. Thus the uniform theorem applies at \(E=2,K=2\) with \(v=1\), regardless of the actual valuation of \(F(2^k)\). It gives \(k^2\ll_{s,D,b,\epsilon}Y\log(2Y)\). Each such nonzero product has at most one prime satisfying (11) for larger \(k\), since the product of two would exceed \(|F(2^k)|=\exp(d k\log2+O_D(h))\). Consequently the entire candidate list contains \(O(Y^{bD}\sqrt{Y\log Y})\) primes (or the nonmonic analogue). Each can own at most one prime rank of the chosen color, by its exact primitive order. Under the stated strict inequalities this is \(o(Y/\log Y)\). PNT now gives relative density one of cleared prime ranks. This includes exact prime polynomial values (\(p=F(2^k)\)) whenever their size condition holds, and controls large prime factors of many moving polynomial words, not just the words that happen to be prime.

The unrestricted isolated-owner problem is untouched. In general an actual primitive prime need not be a large factor of any polynomial-block word in these menus.

An [exact finite checker](../checks/median-spectral-pade-check.cjs) verifies 12,100 binomial Padé identities, 10,948 adjacent cross identities and 3,762 admissible rational-grid median/rounding cases, including 612 cases in which the ceiling was selected instead of the floor. These checks support the formulas, not the asymptotic proof.

## 7. Growing degree, Mahler-height uniformity, and an elementary two-approximation alternative

The naive coefficient height used in §5 can be replaced by \(h=\log(2M(F))\), where \(M(F)\) is the ordinary Mahler measure, even when the degree grows. For \(h_i=\log|\alpha_i|\), both the positive and the absolute negative masses are at most \(\log M(F)\): the positive mass is \(\log M(F)-\log A\), and the negative mass subtracts \(\sum_i h_i=\log|F(0)|-\log A\). In particular \(\log A, |h_i|\le h\), and \(|\log|\beta_i||\le2h\), uniformly in the degree. Thus \(\mathcal J(F)=O(h)\).

There is also a degree-explicit positive lower bound
\[
 \mathcal J(F)\gg \frac1{d\,(\log(3d))^3}
\tag{12}
\]
for every admissible polynomial. Indeed for the list \(\log|\beta_i|\) with nonnegative total sum, its upper-half sum is at least half the whole positive mass: if the number of positive entries is at least \(d/2\), this follows by retaining the largest half; otherwise, the least-negative entries in the upper half remove at most half the negative mass, which is itself no greater than the positive mass. This works with weights at a half-integer boundary. Hence \(B((\log|\beta_i|)_i)\ge\log M(\beta)/d\). For \(A>1\) the leading term alone gives \(\mathcal J(F)\ge\log2\); otherwise \(\beta=\alpha\) is a nonzero algebraic integer not a root of unity, and [Voutier, *An effective lower bound for the height of algebraic numbers*, Corollary 2](https://matwbn.icm.edu.pl/ksiazki/aa/aa74/aa7417.pdf) gives \(\log M(\alpha)>2/(\log(3d))^3\) for \(d\ge2\). The degree-one noncyclotomic monic case is immediate.

Retain the same hypotheses as §1, now with arbitrary growing degree \(d\), and explicitly keep the local exclusions on \(p\) for the varying polynomial. Assume
\[
 h+\log(2d)=o(k).
\tag{13}
\]
The sharp (2) is uniform for growing \(K\). Under (7), (12) gives \(q/K\ll Hd(\log(3d))^3\); furthermore
\[
 \log |F(X)|=dH+\log A+O(d e^{h-H}),\qquad
 \log |z_i|=H+O(h)
\]
with absolute constants, by the product over the roots. Thus \(v\eta\le1+o(1)\) and all per-embedding log-size errors in §4 are
\[
 O\!\left(K[h+\log(2+j/K)]\right)=o(KH).
\]
The median calculations and exact adjacent cross contradiction are degree-independent (the norm margin is proportional to \(dKH\)). This proves the growing-\(K\) assertion.

For bounded \(K\ge2\), the same sharp (2) follows if in addition
\[
 d^4\log(2d)\, h\,(\log(2dk))^2=o(k).
\tag{14}
\]
To check this explicit degree cost, under violation \(j=O_K(Hd(\log(3d))^3)\) and \(N=O_K(k^2 d(\log(3d))^3)\), so \(\log(2N)=O_K(\log(2dk))\). In the fixed-\(K\) logarithmic form from (10), the explicit Baker–Wüstholz constant for \(n\le4\) logs is \(18(n+1)!n^{n+1}(32d)^{n+2}\log(2nd)\). In the degree-\(d\) field the modified heights of \(\alpha\) and \(-1\) are \(O(h/d)\) and \(O(1/d)\), respectively: the relative height of \(\alpha\) is \(\log M(F)\), and its chosen principal logarithm has size \(O(h)\). For rational \(2,|\mathcal R|\) use \(O(1)\) and \(O_K(\log(2N))\), respectively. This gives the lower log bound
\[
 -O_K(d^4\log(2d)h(\log(2dk))^2).
\]
The factor \(d^4\) also suffices if the \(-1\) logarithm or a rational logarithm is omitted; if the \(\alpha\) logarithm is omitted, all remaining bases are rational (degree one). All these estimates use the primary explicit modified-height formula in [Wüstholz's §5 exposition](https://assets.cambridge.org/97805218/07999/excerpt/9780521807999_excerpt.pdf). The upper log bound is \(-H+O_K(h+\log(2dk))\), as \(|z_i|=\exp(H+O(h))\) exceeds every fixed power of \(j+2\). Condition (14) contradicts it. This proves the claimed sharp uniformity.

### Two neighboring *exponents*, without a logarithmic-form theorem

There is a complementary elementary bound, requiring only (13) at **every** Padé order, including fixed orders. Write \(s=t/k,\ \tau=q/H,\ \eta=\log p/(dH)\). Choose any median \(\mu\) of the log moduli \((h_i)_i\) (for even \(d\) any value between the two central entries). Then
\[
 \boxed{\displaystyle
 2\eta E-K\le \tau\mathcal J(F)+
 \left|\,2\operatorname{dist}\!\left(
          \frac{K-1+s+\tau\mu}{2},\mathbf Z\right)-(1-s)\,\right|
 +o(K).}
\tag{15}
\]
Here the simultaneous floor/ceiling comparison replaces the complex log argument. The median bound \(|\mu|\le\mathcal J(F)\) remains valid for any median: shift by \(\log A\) and use the upper/lower weighted half argument. Also all these choices give the same minimum formula (9).

To prove (15), suppose its left minus right (excluding \(o(K)\)) exceeds \(\delta K\) for fixed \(\delta>0\). Use \(\theta=(K-1+s+\tau\mu)/2\) and \(\Delta=2\eta E-K-\tau\mathcal J(F)\) as before. The nearest floor and ceiling degrees \(\nu_0,\nu_1\) (round ties upward) have distances \(d_0=\operatorname{dist}(\theta,\mathbf Z)\) and \(d_1=\operatorname{dist}(\theta-1/2,\mathbf Z)=1/2-d_0\). The larger of the two rounding losses expressed in the doubled margins is
\[
 \max\{2d_0-(1-s),2d_1-s\}=|2d_0-(1-s)|.
\]
Both margins after rounding are therefore \(\ge\delta K/2\). All validity checks of §3 apply to both choices: \(\Delta\ge\delta K\), \(\eta E\le K(1+o(1))\) imply that any out-of-range choice lacks positive margin for bounded \(K\), and for growing \(K\) keep both choices interior. The \(m<j\) argument uses the positive margin for each. As in §4 and the estimates above using (13), each of the algebraic integers (5) is exactly zero.

Now \(\nu_1\) equals either \(\nu_0\) or \(\nu_0-1\). Put \(P_f,Q_f\) for the chosen pair with exponent \(q\) and \(P_c,Q_c\) for the one with exponent \(q+1\). The exact equalities (5) give
\[
 P_c(z)Q_f(z)=(2^k/\alpha)P_f(z)Q_c(z)
             =(1-z)P_f(z)Q_c(z)
\]
without any division by their values. Yet the polynomial
\[
 P_c(Z)Q_f(Z)-(1-Z)P_f(Z)Q_c(Z)
\]
is divisible by \(Z^K\) by the two Padé identities (4). If \(\nu_1=\nu_0\), its two products have degrees \(K-1\) and \(K\); if \(\nu_1=\nu_0-1\), their degrees are \(K\) and \(K-1\). In either case the leading coefficient of the degree-\(K\) product is nonzero, so the cross polynomial is a nonzero multiple of \(Z^K\), impossible at \(z\ne0\). This proves (15). No exact-equality hypothesis for \(K=1\) is needed in (15), although the resulting bound may be vacuous there.

The absolute term in (15) is at most 1. Consequently under (13) alone we always have the slightly weaker elementary inequality
\[
 2E\log p\le d\left((K+1)H+(N/k)\mathcal J(F)+o(KH)\right).
\tag{16}
\]
More usefully, for **even** \(K\), when \(\tau=0\) the distance in (15) is \((1-s)/2\); the distance-to-integers function is 1-Lipschitz. Therefore the absolute term is at most \(\tau|\mu|\), and
\[
 \boxed{\displaystyle
 2E\log p\le d\left(KH+\frac Nk(\mathcal J(F)+|\mu|)+o(KH)\right)
 \quad(K\ \text{even}).}
\tag{17}
\]
In particular at \(E=K=2,\ v=1\), this retains the more-than-half-word threshold for large factors. We may choose the median closest to zero. For even-degree monic reciprocal polynomials the log moduli occur in opposite pairs, so the median interval contains zero; \(\mu=0,\ \mathcal J(F)=2\log M(F)/d\). In that case the full sharp bound (2) at every even order is obtained without Baker–Wüstholz. The elementary method also gives (16) for odd orders, and (15) a potentially sharper remainder-dependent bound.

## 8. Density-one primitive square clearance for large sparse-word menus

For fixed color \(s_0\ge0\), \(\epsilon>0\), let the rows be \(N=2^{s_0}r\) for odd primes \(Y<r\le2Y\). Let \(\mathcal F_Y\) be any finite list of nonconstant integer polynomials of degree \(\le D\), \(D=o(\sqrt Y)\), Mahler measure \(\le\mathscr M\), and put \(h_*=\log(2\mathscr M)\). Suppose (as \(Y\to\infty\))
\[
 |\mathcal F_Y|\,[D h_*\log(2Y)+\sqrt{Yh_*}]=o(Y/\log Y).
\tag{18}
\]
Then on a relative density-one set of these prime ranks there is no primitive square owner \(p\) in the family
\[
 p\mid F(2^k)\ne0,\qquad
 \log p\ge (1/2+\epsilon)\deg(F)\,k\log2,\qquad F\in\mathcal F_Y,\ k\ge1 .
\tag{19}
\]
No starting height cap on \(p\) is required.

First let \(L=\lceil D h_* \log(2Y)\rceil\). For each word and \(k\le L\), the elementary root estimate
\[
 \log|F(2^k)|\le \log M(F)+\deg(F)\log(2^k+1)
\]
shows that the number of distinct prime divisors meeting (19) is \(O_\epsilon(1+h_*/k)\), even when \(F\) is reducible or has content. Summing gives \(O_\epsilon(L+h_*\log(2L))=O_\epsilon(L)\): by (18), for a nonempty menu \(L=o(Y/\log Y)\), so \(\log(2L)=O(\log(2Y))\). Zero words were explicitly removed by (19).

For \(k>L\), \(p\) does not divide the content of \(F\), whose absolute value is at most \(M(F)\). It therefore divides some nonzero primitive irreducible factor \(G(2^k)\), where \(d=\deg G\le D\), \(h=\log(2M(G))\le h_*\) by multiplicativity of Mahler measure, and (19) holds relative to \(d\). A monomial factor is immaterial for odd \(p\). For a cyclotomic factor \(G=\Phi_m\), Euler's elementary inequality \(\varphi(m)\ge\sqrt{m/2}\) (multiply the prime-power factors of \(\varphi(m)^2/m\), each \(\ge1\) except possibly the factor \(1/2\) at \(2^1\)) gives \(m\le2D^2=o(Y)\). Here \(p>2N\ge Y\) by primitive order, so \(p\nmid m\), and \(m\mid 2N\) forces \(m\) a power of two when \(Y\) is large. The same elementary argument from §6 with \(k\ge2N/m\) and \(\varphi(m)\ge m/2\) contradicts \(p^2\le2^N+1\).

For any other \(G\), normalize its leading coefficient positive. By the root-log estimates above, the discriminant of the monic minimal polynomial of its \(\beta=A\alpha\) has log absolute value \(O(d^2 h)\): its conjugates have modulus \(\le e^{2h}\) and the discriminant is the product of all squared pairwise differences. The leading coefficient and \(|\operatorname{Norm}\beta|\) have logarithms \(O(d h)\). Therefore \(p\) satisfying (19) for \(d\) and \(k>L\) automatically avoids all the local-prime exclusions (\(\log p\gg d k\gg d^2h\)). Also \(h+\log(2d)=o(k)\) uniformly. Use (17) at \(E=K=2,\ v=1\) with \(\eta=\log p/(d k\log2)\ge1/2+\epsilon\) and \(\mathcal J(G)+|\mu|\ll h_*\). It gives \(k^2\ll_{s_0,\epsilon}Yh_*\) for all such actual square owners. Finally at these large \(k\) at most one prime divisor of each original word can meet (19), by the same elementary root height bound and \(h_*/k=o(1)\). This bounds the number of candidate primes by \(O_{s_0,\epsilon}(|\mathcal F_Y|(L+\sqrt{Yh_*}))=o(Y/\log Y)\). A primitive prime can own only its single exact \(r\) in the chosen color. PNT proves the relative density statement.

For a concrete consequence, fix an integer \(S\ge2\), \(\gamma<1/2,\ b\ge0\), and let the menu consist of monic polynomials of degrees at most \(Y^\gamma\), nonzero constant, at most \(S\) nonzero coefficients, all magnitudes \(\le Y^b\). Its size is \(O_S(Y^{(S-1)(\gamma+b)})\), by choosing the degree, at most \(S-2\) interior exponents, and the nonleading coefficients. Its Mahler measure is \(\le\sqrt S\,Y^b\) by Jensen/Parseval, so \(h_*=O_S(\log(2Y))\). Thus (18) holds whenever
\[
 (S-1)(\gamma+b)<1/2.
\]
For general positive-leading rather than monic sparse polynomials, the corresponding sufficient threshold is \((S-1)\gamma+Sb<1/2\). In particular all monic ternary trinomials \(T^d\pm T^u\pm1\) of arbitrary \(0<u<d\le Y^{1/4-\varepsilon}\) are simultaneously cleared of primitive square owners occurring as **more-than-half-logarithmic-size prime factors** of the corresponding dyadic words, including exact prime words. For a dense bounded alphabet \([-B,B]\), the menu can instead contain all degrees \(\le c\log Y\) for any fixed \(c\log(2B+1)<1/2\); the same (18) applies. This is a large moving-degree menu and uses no presumed upper bound on the unknown Wieferich primes.

The full unrestricted fixed-case theorem still does not follow: a generic owner may not be a dominant prime factor of any allowed sparse polynomial word.

The [extended exact checker](../checks/median-spectral-pade-check.cjs) also verifies 23,324 two-neighbor-exponent cross monomials and 100,000 rational-grid phase identities/bounds. These checks do not replace the proofs.
