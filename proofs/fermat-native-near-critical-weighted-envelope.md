# A variable-level split sieve at the critical native residual-index scale

*AI-assisted conditional partial result, 24 December 2026. Assumes Dedekind GRH for the specified splitting fields. All exclusions concern actual primitive prime factors, including genuine native depth-two Wieferich owners, not candidate primes alone. This does not settle the unrestricted high-index problem or squarefree infinitude.*

Fix \(s\ge0\) and \(C=2^{s+1}\), and let \(R<r\le2R\) be an odd prime rank. An actual primitive factor \(p\) of \(2^{2^s r}+1\) has \(\operatorname{ord}_p(2)=Cr\) and \(p=1+Crk\), where \(k=(p-1)/(Cr)\) is its true residual index. Write \(t=\log R\), \(U=\log t\), and \(f(k)=(k/\varphi(k))^2\).

The earlier [arbitrary-index split sieve](fermat-normalized-split-sparse-polynomial-index.md) requires a fixed power-saving square-root budget \(\sum\sqrt{k}\le R^{1/2-\delta}\). The result here permits the actual critical \(R^{1/3}\) range, with appropriate weighted thinness and logarithmic margins; most of the useful examples near that boundary have no fixed power saving in that budget.

## 1. Weighted envelope

For each sufficiently large dyadic \(R\) let \(I_R\) be any subset of positive integers \(k\le K_R\le R^{1/3}\). Define
\[
 H_R=\sum_{k\in I_R}\frac{f(k)}k,\qquad
 A_R=\sup_{t/6-2\le v\le t/3+2}
       \sum_{\substack{k\in I_R\\ e^v<k\le e^{v+1}}}\frac{f(k)}k .
\]
Let \(N_R\) count prime ranks \(R<r\le2R\) having even one actual primitive factor with \(k\in I_R\). Under the stated Dedekind GRH,
\[
 \boxed{\frac{N_R}{R}\ll_s
       \frac{H_R}{t^2}+\frac{A_R U}{t}
       +A_R\left(\frac{K_R}{R^{1/3}}\right)^{3/2}+t^{-9}.}       \tag{1}
\]
Consequently summability of the right-hand side over dyadic \(R\) implies summability of the reciprocal exceptional prime ranks.

**Split-prime inputs.** For squarefree \(e\) prime to \(Ck\) use
\[
 F_{k,e}=\mathbb Q(\zeta_{Cke},2^{1/k}),\qquad n_k=[F_{k,1}:\mathbb Q].
\]
The degree bounds, cyclotomic disjointness and logarithmic root-discriminant bound of §§1–2 of the cited arbitrary-index note give \(n_k\ge k\varphi(Ck)/2\), \([F_{k,e}:\mathbb Q]=n_k\varphi(e)\), and \(\log\operatorname{rd}(F_{k,e})\ll_s\log(2ke)\). Briefly the pure radical degree over the cyclotomic base is at least \(k/2\), since a positive real rational radical of degree exceeding two cannot lie in an abelian extension of \(\mathbb Q\). The extra squarefree cyclotomic field of conductor \(e\) has disjoint finite ramification, hence trivial intersection. The polynomial discriminant/tower estimate gives the root-discriminant bound. Actual primitive \(p\) splits in \(F_{k,1}\), since \(p\equiv1\bmod Ck\) and 2 is a \(k\)-th power modulo \(p\). For coprime \(e\), the extra splitting condition in \(F_{k,e}\) is precisely \(e\mid(p-1)/(Ck)\).

The normalized GRH prime-ideal count in equation (6) of the cited note applies to any squarefree \(e\le R^{1/4}\) prime to \(Ck\), since \(k\le R^{1/3}\) here. The same proof gives the exact divisor count
\[
 \#\{CkR+1<p\le2CkR+1:\ p\ {\rm split\ in}\ F_{k,1},\ e\mid(p-1)/(Ck)\}
  =X_k/\varphi(e)+O_s(\sqrt{kR}\,t^2),
\]
where \(X_k\ll_s R/(\varphi(k)t)\). The error is independent of the unnormalized degree. All extra conductors are polynomial in \(R\); the target primes exceed \(R\) and do not ramify. This uses [Grenié–Molteni, Theorem 1.1](https://arxiv.org/abs/1312.4463) as there. For the unsieved top range we also use the log-free **upper** split bound
\[
 \#\{CkR+1<p\le2CkR+1:\ p\ {\rm split\ in}\ F_{k,1}\}
 \ll_s \frac{R}{\varphi(k)t}+\sqrt{kR}.                 \tag{2}
\]
This is the smoothed [Grenié–Molteni estimate](https://arxiv.org/abs/1312.4465) exactly as in [the earlier selected-divisor proof, equation (75)](shifted-primitive-rough-rank-unsaturation.md): at height \(P\asymp_s kR\), use the smoothed prime-ideal sum at \(3P\) (increase \(3\) to \(4\) for bounded endpoint conventions); each split prime in \(P\le p\le2P+O(1)\) contributes at least \(n_k P\log P\). Its main term is \(O(P^2)\) and GRH error \(O(P^{3/2}(\log|D_{F_{k,1}}|+n_k)+n_kP\log P)\). Divide by the stated contribution and use \(\log\operatorname{rd}\ll_s \log(2k)\ll_s\log P\). This is not an asserted uniform signed error without logarithms.

**Variable sieve.** Let \(K_0=R^{1/3}t^{-32}\). For \(k\le K_0\) set
\[
 Z_k=\left\lfloor R^{1/8}k^{-3/8}t^{-3}\right\rfloor .
\]
For large \(R\) this is at least \(t^9/2>2\), is \(\le R^{1/8}\), and
\(\log Z_k\gg t-3\log k>0\) uniformly: the logarithm before flooring is \((t-3\log k)/8-3U\), and \(t-3\log k\ge96U\).

Apply the dimension-one upper Selberg sieve of §2 of the cited arbitrary-index note at this variable level. Sift \(r=(p-1)/(Ck)\) by odd primes \(\ell\le Z_k^c\), \(\ell\nmid Ck\), fixed sufficiently small \(c>0\). A prime \(r>R\) survives every such test. The local divisor density is \(1/\varphi(e)\) on supported squarefree \(e\), so the optimizing denominator is
\[
 G(Z_k)=\sum_{d\le Z_k,\ {\rm supported}}\prod_{\ell\mid d}(\ell-2)^{-1}.
\]
As in that proof, normalize the full finite product of these weights; inclusion probability of a supporting \(\ell\) is \(1/(\ell-1)\), so the expected \(\log d\) is \(O(\log Z_k^c)\). Markov with small \(c\) puts at least half its weight below \(Z_k\). Mertens and the convergent correction factor imply \(G(Z_k)^{-1}\ll_s k/(\varphi(k)\log Z_k)\). The minimizing weights satisfy \(|\lambda_d|\le d\), so the absolute sum of their double products is \(O(Z_k^4)\); every \([d,e]\le Z_k^2\le R^{1/4}\) is in the signed divisor-count range. Thus the number of possible actual prime-factor pairs for each \(k\le K_0\) is
\[
 \ll_s \frac{R f(k)}{k\,t\,\log Z_k}+\sqrt{kR}\,t^2 Z_k^4
 \ll_s \frac{R f(k)}{k\,t(t-3\log k)}+\frac{R}{k t^{10}}.      \tag{3}
\]
The total last term is \(O(R/t^9)\) because all \(k\le R^{1/3}\). All count estimates may overcount pairs, which is harmless for rank unions.

For \(k\le R^{1/6}\) the first term of (3) sums to \(O_s(RH_R/t^2)\), since \(t-3\log k\ge t/2\). For \(R^{1/6}<k\le K_0\) take unit log-intervals. Each contains harmonic \(f\)-weight \(O(A_R)\). Summing \((t-3v)^{-1}\) over their left endpoints, with \(t-3v\ge96U+O(1)\), gives \(O(U)\) (a harmonic sum of integers up to \(t\)). Thus this middle contribution is \(O_s(R A_R U/t)\).

Retain \(K_0<k\le K_R\) without a rank sieve, applying (2). Their logarithmic width is at most \(32U\), so the main term is at most \(O_s(R A_R U/t)\), since \(k/\varphi(k)\le f(k)\). Also the sum of \(\sqrt{k}\) over this menu is \(O(A_R K_R^{3/2})\): over any unit log-band below \(K_R\), \(\sqrt{k}\le e^{3(v+1)/2}/k\); sum the geometric band weights. All these bands lie in the defining interval of \(A_R\) for large \(R\), since \(K_0>R^{1/6}\). The unsieved errors in (2) therefore give \(O_s(\sqrt R A_R K_R^{3/2})\). Division by \(R\) proves (1), also when the top range is empty.

## 2. Fixed almost-prime index banks at the logarithmic boundary

Fix a positive integer \(J\) and a constant \(D>2J/3\). For every sufficiently large dyadic \(R\) select
\[
 I_R=\{k\le R^{1/3}/U^D:\ \Omega(k)\le J\},
\]
where \(\Omega\) counts prime factors with multiplicity and \(\Omega(1)=0\). All their exceptional prime ranks have summable reciprocals.

Indeed the classical fixed-\(J\) Sathe–Selberg estimate (also valid with the fixed weight \(f\) as verified in §3 below) gives \(\sum_{k\le x,\Omega(k)\le J} f(k)\ll_J x(\log\log(3x))^{J-1}/\log(2x)\), plus a bounded term. Partial summation and the local log-width bound give \(H_R\ll_J U^J,\ A_R\ll_J U^{J-1}/t\). The two main terms in (1) are \(O(U^J/t^2)\), and the top error is \(O(t^{-1}U^{J-1-3D/2})\), summable because \(3D/2>J\). In particular this includes prime residual indices through \(R^{1/3}/(\log\log R)^D\) for every \(D>2/3\), beyond any strict power cutoff.

## 3. Uniform normal-order envelopes

For the fixed \(f\) above and \(z\) in a compact subinterval of \((0,2)\), we use
\[
 \sum_{k\le x} f(k)z^{\Omega(k)}\ll x(\log(2x))^{z-1},\qquad
 \sum_{k\le x}\frac{f(k)z^{\Omega(k)}}k\ll(\log(2x))^{z}.       \tag{4}
\]
Constants are uniform on the compact interval. To verify this, factor the Dirichlet series
\[
 \sum_k f(k)z^{\Omega(k)}k^{-w}
 =\zeta(w)^z\prod_\ell(1-\ell^{-w})^z
   \left(1+(1-1/\ell)^{-2}\frac{z\ell^{-w}}{1-z\ell^{-w}}\right).
\]
For \(|z|\le z_0<2\), choose \(\sigma_0>\max(1/2,\log_2 z_0)\) below 1. The product after \(\zeta^z\) has absolutely summable Dirichlet coefficients at \(\sigma_0\), uniformly: its first-order local coefficient is \(z((1-1/\ell)^{-2}-1)=O_{z_0}(1/\ell)\), and higher-order totals are \(O_{z_0}(\ell^{-2\sigma_0})\) for large \(\ell\); finitely many smaller local denominators \(1-z\ell^{-w}\) stay away from zero in absolute series norm. More explicitly each binomial series has uniformly bounded absolute coefficients weighted by \(\ell^{-\sigma_0 j}\), and the cancelled linear and remaining tail bounds multiply in the Euler product. Thus the weighted absolute sum of these coefficients at \(w=1\) with any fixed log power is bounded. [Selberg, Note on a paper by L. G. Sathe, Theorem 2, pp.84–85](https://people.clas.ufl.edu/alladik/files/selberg-note-on-a-paper-by-sathe-1953.pdf) applies uniformly for \(|z|<z_0\), producing the first (4); the bounded analytic prefactor divided by \(\Gamma(z)\) gives the upper bound on the real compact interval. Partial summation gives the second, since \(z\) is bounded away from zero. For §2, the coefficients at \(z=0\) in Selberg's Theorem 3 give the stated fixed-\(J\) bound: derivatives of the analytic Euler-product/Gamma factor of fixed orders are bounded and its log-power factor is degree at most \(j-1\) in \(\log\log x\) for the \(j\)-th coefficient. The \(j=0\) term is \(k=1\). This verifies the weighted estimates rather than assuming a normal-order theorem for actual owners.

Fix \(0<\theta<1\) for a lower tail, or \(1<\theta<2\) for an upper tail, and put
\[
 I(\theta)=1-\theta+\theta\log\theta>0.
\]
Take \(k\le K_R=R^{1/3}t^{-D}\), where \(D\ge0\) and
\[
 I(\theta)+3D/2>1.                                         \tag{5}
\]
Select respectively \(\Omega(k)\le\theta U\) or \(\Omega(k)\ge\theta U\). In either case its indicator is at most \(\theta^{\Omega(k)-\theta U}\), because \(\theta<1\) or \(>1\) as appropriate. By (4), \(H_R\ll_\theta t^{1-I(\theta)}\). On every log-band \(e^v<k\le e^{v+1}\) in the defining interval for \(A_R\), \(\log(e^{v+1})\asymp t\), so weighted counting via (4) and division by \(e^v\) give \(A_R\ll_\theta t^{-I(\theta)}\). Hence (1) yields
\[
 N_R/R\ll_{s,\theta} t^{-1-I(\theta)}(1+U)+t^{-I(\theta)-3D/2}+t^{-9},
\]
summable over dyadic \(R\) by the strict condition (5). An upper threshold \(\theta\ge2\) can simply use any fixed smaller threshold in \((1,2)\) satisfying (5) for the chosen \(D\), or a fixed tilt \(z<2\) in place of \(\theta\) with the corresponding positive rate \(1-z+\theta\log z\). Thus these are growing low- and high-complexity index classes at the critical scale, not only fixed almost-prime banks.

More quantitatively fix \(D>2/3\) and \(L_0>4\). Select
\[
 k\le R^{1/3}t^{-D},\qquad
 |\Omega(k)-U|\ge\sqrt{L_0 U\log U}.
                                                               \tag{6}
\]
For its two tails use \(z=1\pm\sqrt{L_0\log U/U}\), which for large \(R\) lie in \([1/2,3/2]\). The same calculation now gives the uniform suppression
\(t^{-I(z)}=\exp(-U I(z))=U^{-L_0/2+o(1)}\), since \(I(1+h)=h^2/2+O(h^3)\). In particular \(H_R\ll t\,U^{-L_0/2+o(1)}\), \(A_R\ll U^{-L_0/2+o(1)}\). Then
\[
 N_R/R\ll_s \frac{U^{1-L_0/2+o(1)}}t
              +t^{-3D/2}U^{-L_0/2+o(1)}+t^{-9}.
\]
For \(R=2^j\) one has \(t=j\log2\), \(U=\log j+O(1)\); the series converges because \(L_0/2>2\) and \(3D/2>1\). Already for \(L_0>2\) the same bound gives relative density-one clearance on the prime-rank blocks (divide by \(R/t\)); the stronger \(L_0>4\) guarantees the summed reciprocal bound. This proves an actual two-sided residual-index normal-order restriction up to the critical prime-height scale \(p\ll_s r^{4/3}/(\log r)^D\).

All these theorems pass to finite palettes of colors by a union bound. They can be expressed with \(R\) replaced by the actual \(r\), absorbing a factor \(2^{1/3}\) in \(K_R\) (harmless in (1)), and taking any slightly smaller \(L_0>4\) in the proof of an actual-\(r\) version of (6), since \(\log\log r-\log\log R=O(1/t)\). The fixed-\(\theta\) tails similarly allow an arbitrarily small relaxation of \(\theta\) maintaining (5). Outside a set of prime ranks with summable reciprocals, every actual primitive prime factor in the moderate-deviation height range therefore has its residual index in the normal-order band. This is an exclusion of actual primitive square owners at the native depth as well, not a model for their presence.

## 4. Optional selected prime divisor beyond the critical boundary

A separate endpoint extension allows indices above the full-index range if they have a specified prime divisor. Fix \(0\le\nu<2/3\) and set \(\rho=(1-\nu/2)/2\). Suppose \(k\le R^{1/3}t^\nu\) and some prime divisor \(j\mid k\) lies in a fixed-ratio window
\(c_1 R^{1/3}t^{-\rho}\le j\le c_2 R^{1/3}t^{-\rho}\), \(0<c_1<c_2\) fixed. Such genuine prime-rank exceptions have summable reciprocals, with no constraint on the remaining factor \(k/j\).

Indeed an actual owner \(p\le P=O_s(R^{4/3}t^\nu)\) splits completely in \(\mathbb Q(\zeta_j,2^{1/j})\), degree \(\gg j\varphi(j)\), logarithmic root discriminant \(O(\log j)\). The same smoothed bound as (2) counts split primes \(R<p\le P\) by \(O(P/(j^2 t)+\sqrt P)\): at \(2P\) each such prime contributes at least \(n_jP\log R\), and \(\log P,\log R\) comparable. Let \(J_*=R^{1/3}t^{-\rho}\). The prime menu has \(O(J_*/t)\) elements, hence the normalized pair-count bound is
\[
 O_s(t^{\nu+\rho-2}+t^{\nu/2-\rho-1})
 =O_s(t^{3\nu/4-3/2}).
\]
The exponent is strictly less than \(-1\) since \(\nu<2/3\). Exact order fixes the rank for each \(p\), so the split prime union count bounds the actual rank union without any extra multiplicity. This section uses rank-one fields and is a native counterpart of the different mixed-field boundary screens for independent shifts. It does not require the rank to be prime in its counting step.

## 5. Fixed smooth banks almost at the quadratic prime-height boundary

The raw variable-sieve proof also works for polynomially higher \(K_R\), without taking the uniform envelope maximum \(A_R\) on the top range. Here is a direct example. Fix a finite bank \(S\) of \(m\ge1\) rational primes and \(D>2m\). For every dyadic \(R\) select all
\[
                  k\le R/(\log R)^D,\qquad \text{every prime divisor of }k\text{ lies in }S,
\]
including 1. Then the actual primitive prime-rank exceptions have summable reciprocals; this reaches prime heights of order \(R^2/(\log R)^D\), rather than a fixed power strictly below \(R^2\).

For clarity, retain exactly the signed variable sieve (3) through \(K_0=R^{1/3}t^{-32}\); its proof is entirely unchanged. In this bank \(f(k)\le\prod_{\ell\in S}(1-1/\ell)^{-2}\) and \(\sum_{k\ {\rm supported\ on}\ S}f(k)/k<\infty\) by its finite Euler product, so the small branch \(k\le R^{1/6}\) of (3) contributes \(O_{s,S}(R/t^2)\).

In any unit log-band \(e^v<k\le e^{v+1}\), a fixed-bank integer has an exponent tuple with \(v<\sum_{\ell\in S}a_\ell\log\ell\le v+1\), \(a_\ell\ge0\). Fix any \(m-1\) exponents, each with \(O_S(1+v)\) possibilities for \(v\ge0\); the last lies in an interval of bounded length. Hence the count in the band is \(O_S((1+v)^{m-1})\). Its \(f\)-weighted harmonic mass is \(O_S((1+v)^{m-1}e^{-v})\). Thus the middle branch \(R^{1/6}<k\le K_0\) of (3), with \(t-3\log k\gg U\), is exponentially small in \(t\) after division by \(R\), and the aggregate signed-sieve errors are still \(O(R/t^9)\).

For \(K_0<k\le K_R=R/t^D\) use the log-free upper bound (2) with no prime-rank sieve. It remains uniform through \(k\le R\), since \(\log(2k)\ll\log P\) for \(P\asymp_s kR\) and the degree/root-discriminant estimates are the same. The main term, divided by \(R\), is negligible by the exponential tail of the harmonic band weight above \(\log K_0\). For the error, geometric summation of the raw band counts gives
\(\sum_{k\le K_R,\ {\rm supported\ on}\ S}\sqrt{k}\ll_S\sqrt{K_R}\,t^{m-1}\).
The normalized unsieved error is consequently \(O_{s,S}(t^{m-1-D/2})\). Its sum over dyadic \(R\) converges exactly by the stipulated strict margin \(D>2m\). This excludes the entire fixed bank at the stated near-quadratic cutoff, even if the residual index is not a perfect power. It does not restrict arbitrary indices of that size.

**Scope.** The assertions depend on the named Dedekind GRH and on exact primitive order; no Wieferich distribution hypothesis has been smuggled in. On squarefree seed colors, all eventual prime-rank failures would need owners outside these excluded subfamilies except at a summable set of rank primes. In particular arbitrary large rough true indices and native square owners with typical complexity remain uncontrolled. No fixed dyadic squarefree-infinitude claim follows.