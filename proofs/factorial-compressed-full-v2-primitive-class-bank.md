# Compressed full-2-depth actual primitive unit and field banks (self-contained source)

31 Dec 11:00 pass. Unconditional structural theorem at each actual factorial prime-power contact, not exclusion of the contact. Fix c≠0, s=sgn c, F=n!/|c|, p>n, x=p^h|F+s, h≥2 fixed even. Fix \(0<\alpha≤1/2\) and \(p≤\exp(n^\alpha)\). Put \(L=\log p≥\log n\). Then a family of \(K\asymp_{h,\alpha} n/L\) actual smooth-source transforms \(F_i\) exists, with all \(F_i+s=x y_i\), y_i positive integral n-rough, \(\log F_i=(2+o(1))n\), and \(v_2(F_i)=(1+o(1))n\). For the projection units
\[
 L_{i,\sigma}=y_i+\sigma x,\quad \tau=\sigma s,\quad
 \Delta_{i,\sigma}=L_{i,\sigma}²-4\tau,\quad
 \lambda_{i,\sigma}=(L_{i,\sigma}+\sqrt{\Delta_{i,\sigma}})/2
 =\varepsilon_{i,\sigma}^{k_{i,\sigma}},
\]
all 2K quadratic discriminant classes are independent; their joint rank with K cofactor classes [y_i] is ≥3K−1 (full if s=-1), and the rank at primes>n is ≥3K−1−O_h(L/\log(2L))=(3-o(1))K. Every projection field has logarithmic discriminant O(n). Moreover all but \(O_h(L/\log(2L))=o(K)\) projection units are their full maximal-field fundamental units, pointwise. The latter statement needs no uniform prime distribution in growing multiplier primes.

For \(\alpha<1/2\) there is also an original-defect implication: if an odd prime r∤h divides one multiplier of the original m=0 projection (source F), the compressed bank may be selected so that each primitive unit yields an unramified cyclic r-extension over its cyclotomic compositum, split above every q≤n; the composite bank has r-class rank≥2K−o(K) and distinct cyclic degree r−1 imaginary companions with r dividing their class numbers. This implication follows from the same class-field construction as the previously audited sign-preserving source bank; exact local prerequisites verified in §5 below.

## 1. Source selection with retained entire power of 2

Choose fixed \(\beta\in(\alpha,1)\). Let \(\mathcal P\) be primes in \([n^\beta/2,n^\beta]\), omitting q=2,3 (and the defect prime r if the last part of theorem invoked; one omission harmless). By PNT, N=|\mathcal P|\gg_\beta n^\beta/\log n. Choose a large constant B=B(h,\alpha,\beta) and integer \(j=\lceil B L/\log n\rceil\). Then j=O_B(n^\alpha/\log n)=o(N), and the number of distinct squarefree products u of j primes in \(\mathcal P\) is
\[
 \binom Nj\ge (N/j)^j\ge \exp((\beta-\alpha+o(1))j\log n)>\exp((h+4)L)
\]
for all large n by choosing B sufficiently large. Uniformly \(u≤n^{\beta j}\) gives \(\log u=O_B(L)\); the products are p-units since p>n and \(\mathcal P≤n^\beta\). By pigeonhole modulo x=p^h, some nonzero residue class contains at least exp(4L) candidates. Split that class into dyadic multiplicative bins (u in [U,2U)); there are O_B(L) bins, so one contains many more than K distinct candidates with K=floor(\(\kappa n/L\)), \(\kappa>0\) a sufficiently small fixed constant below. Choose K from that bin.

For each prime q≤n let v_q=v_qF. These all positive for large n (c fixed). Choose g_q same parity as v_q, with 1≤g_q≤v_q, as follows:
- Usually g_q=1 if v_q odd, g_q=2 if v_q even.
- For q∈\mathcal P choose g_q=3 or4 matching parity. Available v_q≥floor(n/n^β)−O_c(1)≫1.
- For q=2 retain ALL, g_2=v_2.
- For q=3, choose g_3 of correct parity exceeding \(10+4h L/\log3\) (or a slightly larger integer). Available v3≫n≫L, costs O_h(L) logarithmic height. This ensures the local square test in §3. If the original-defect class bank is also desired, add a reserve at r as in §5 (merge with q3 if same).
Define \(T=\prod_{q≤n}q^{(v_q-g_q)/2}\), integer p-unit, \(G=F/T²\). Every chosen u_i has u_i²|G and G/u_i² still divisible by each q≤n, because \mathcal P retained≥3 and squarefree u_i. Choose d the least positive congruence representative \(Tu_i\bmod x\) (same for all i), 1≤d<x, p-unit. Then
\[
             F_i=d²G/u_i²,\qquad F_i\equiv T²G=F\pmod x,
\]
using inverses of p-unit u_i mod x, so y_i integral. All q≤n divide F_i; y_i≡s/x is q-unit. Positivity follows from height estimate below.

### Height calculation

With minimal residual exponents g_q∈{1,2} everywhere, log G equals θ(n)+weighted log mass of primes with even v_qF. For q>√n and q∤c, v_qF=floor(n/q). For any fixed integer J≥2, the even-floor intervals \(n/(j+1)<q≤n/j\), even j≤J, contribute \((1+o(1))n\sum_{j≤J,\,j\ {\rm even}}(1/j-1/(j+1))\) by PNT for θ, and all remaining primes q≤n/(J+1) cost O(n/J) by Chebyshev; fixed c primes cause O(1) perturbation to residual mass. Let J→∞ after n; the even series is 1−log2, since odd intervals sum log2 and total telescopes to1. Thus minimal residual log G=(2−log2+o(1))n. Extra candidate primes cost at most \(2\sum_{q≤n^\beta}\log q=O(n^\beta)=o(n)\). Retaining full 2-adic exponent adds \((v_2F-O(1))\log2=(\log2+o(1))n\) since \(v_2F=n-O(\log n)\); q3 and possible r reserves cost O_h(L)=o(n). Hence \(\log G=(2+o(1))n\), \(v₂G=(1+o(1))n\). Also log d≤hL and logu_i=O_B(L)=o(n), so log F_i=(2+o(1))n and v₂F_i=(1+o(1))n uniformly. Thus y_i≫x, positive, Δ nonsquares positive (large integral trace square ±4); λ_i integral units with logλ_i=(2+o(1))n.

## 2. Uniform primitive bank without varying-modulus prime distribution

The exact norm identity \(N(\lambda_{i,\sigma}-\sigma x)=-\sigma F_i\) implies at some normalized 2-adic embedding \(v₂(\lambda_i-\sigma x)≥v₂F_i/2\gg n\), hence \(v₂(\varepsilon_i^{2k_i}-p^{2h})\gg n\). Use Bugeaud–Laurent Corollaire 1 (1996) exactly as prior audited projection proof with units ε_i,p, independent by norms, degree ≤2:
\[
 n\ll_h h(\varepsilon_i)\log p\,[\log(2+k_i/\log p)]².
\]
Since \(k_i h(\varepsilon_i)=h(\lambda_i)\ll n\), inversion gives \(k_i/\log p\ll_h \log²(2+k_i/\log p)\), i.e. \(k_i\ll_h L\). No log n factor.

Suppose any odd prime r divides both k_i,k_j for distinct i,j and same σ. Put \(\mu_i=\varepsilon_i^{k_i/r}>1\) with norm τ, integer trace T_i. Distinct since u_i distinct yields F_i,L_i and λ_i distinct, same norm trace determines μ_i. Therefore \(0<|T_i-T_j|≤\exp((2/3+o(1))n)\).

At q=2 take \(a=\min(v₂F_i,v₂F_j)=(1+o(1))n\). Both λ polynomials congruent mod 2^a to \((Z-\sigma x)(Z-s/x)\); proposed roots are 2-units, nonzero difference \(d_0=\sigma x-s/x\) with \(v₂d_0=O_h(L)=o(n)\). At each proposed root polynomial value valuation≥a and derivative exactly v₂d_0 (actual derivative differs by quantity of valuation≥a). Strong Hensel identifies both genuine roots of each quadratic in Q2 with valuation of difference from corresponding proposed root ≥a−v₂d_0; disjoint root neighborhoods since a>2v₂d_0. Thus same unordered pair of roots mod 2^{a−v₂d_0} for the two λ-polynomials. Each μ root is the unique rth root of its λ root in the finite unit group (odd r is coprime to all powers of 2). Hence traces T_i≡T_j modulo 2^{a−v₂d_0}. Nonzero difference has log absolute ≥(log2+o(1))n, contradiction because log2>2/3. Every odd prime divides at most one k among fixed σ. Number of odd-defective units ≤2π(O_h(L))=O_h(L/\log(2L)).

Even multiplier impossible for negative norm. With s=-1, positive norm σ=-1, an even multiplier gives square root unit trace t_i and norm δ_i=±1, exact \(F_i=(p^{h/2}t_i)^2+(p^h-\delta_i)^2\). Choose q≡3 mod4 in (n/2,n]; its v_q(F)=1 and parity unchanged in F_i=F(d/(T u_i))², contradict sum of squares. For positive sign and positive norm, even k gives \(F_i=(p^{h/2}t_i)^2-(p^h+\delta_i)^2\). Multiply by u_i²/d², put positive rationals \(X_i=p^{h/2}t_i u_i/d,\ Y_i=(p^h+\delta_i)u_i/d\). Then \(X_i²=G+Y_i²\), denominator X_i≤d, log Y_i=O(L)=o(n), so \(0<X_i-\sqrt G≤\exp(-(1+o(1))n)\). Distinct rationals X_i differ at least d^-2=exp(-o(n)), hence all such X equal, and positive Y equal. For fixed δ_i, Y_i strictly proportional to distinct u_i; at most one for each of its two signs. Thus at most two even-defect units. Since \(L²/(n\log(2L))=o(1)\) even for α=1/2, total exceptions o(K), proving primitive result.

## 3. Full projection and joint rank at log height O(n)

Regard G as variable X. Cofactor polynomials \(Y_i(X)=(d²X/u_i²+s)/x\) normalized roots \(-su_i²/d²\). Projection roots
\[
 (-s-\sigma x²\pm2x\sqrt{\tau})u_i²/d² .
\]
Negative norm roots nonreal, distinct across chosen distinct positive u_i (fixed numerator pair, scaling positive). Positive norm roots real of sign −s and magnitudes (x±1)² (u_i/d)². In any subset containing positive projections and no negative projection, select largest u among selected positive projections, its larger root unique maximal among selected projection roots; it also exceeds every selected linear root because all u_i in [U,2U), x≫1, (x+1)²>4. If only linear factors selected roots distinct. Thus every nonempty polynomial subset product nonsquare by simple root.

For even number of linear factors total degree 2k≤5K and rational square leading coefficient: projection leading (d²/(x u_i²))²; product of even number of linear leading coefficients d²/(x u_i²) also square (x=p^h itself square by even h). Normalize by positive rational leading root A0 to monic P(X). All roots Gaussian-integer numerators over common denominator Q=d², |roots|≤H with logH=O_h,B(L), leading rational A0 height exp(O_h,B(KL)). Polynomial part S(X) of formal square root as in audited Laurent argument: coefficients v_j rational of denominators dividing (4Q)^j by dyadic binomial, \(|v_j|≤(3/2)^k(2H)^j\) via Cauchy on |z|=1/(2H); hence denominator dividing (4Q)^k, tail ≤exp(O_h,B(KL))/G. Residual P−S² nonzero and coefficients height exp(O_h,B(KL)), so roots bounded by exp(O_h,B(KL)) via Cauchy root bound. Choose \(\kappa\) sufficiently small depending on constants so every such exponent, including A0 height and denominator, is < n/2 (K≍κ n/L); logG=(2+o)n. At G tail discrepancy is nonzero and, multiplied by A0, is strictly less than reciprocal denominator of A0 S(G). Thus cannot equal integer square root of actual subset product. Every even-linear-count relation excluded, giving rank≥3K−1 and all projections independent.

At q=3, for each Δ difference from \(d_0²\), \(d_0=\sigma x-s/x\), is divisible by 3^{v3F_i}, and \(v3F_i≥g_3>2v3(2d_0)\) by reserve (u_i excludes3, d integer). Thus Δ square in Q3 by strong Hensel. Each y_i≡s/x mod3; for s=-1 and even h nonsquare 3-adic unit. Every odd-linear-count relation excluded too when s=-1, full joint rank.

## 4. Large-prime support rank

Δ difference from \(d_0²\) has valuation≥v_qF_i>0 at every q≤n. If q is odd and q∤x²−τ, derivative of square-root polynomial at d_0 q-unit, Hensel gives actual local square and no odd q-coordinate. Thus all possible nonzero low prime coordinates of projection bank lie in divisors of 2(x⁴−1), at most \(O_h(L/\log(2L))\) by elementary lower bound on product of first k primes ≥k!. All cofactor classes y_i n-rough. Deleting these coordinates loses at most that many rank. Since rank≥3K−1, remaining rank and union of actual prime supports>n at least 3K−1−O_h(L/log(2L))=(3-o(1))K for α≤1/2. Each field discriminant at most Δ_i of log O(n), as promised.

## 5. Original odd defect class propagation for α<1/2

Assume original F projection multiplier has odd r∤h. Original audited BL bound \(k_0\ll_h L\log n(\log\log n)^2\) holds, r≤that. Since α<1/2, \(r≤n^\alpha\operatorname{polylog}(n)\), \(v_rF≥\lfloor n/r\rfloor-O_c(1)\gg n^{1-\alpha}/\operatorname{polylog}(n)\gg L\). We can choose g_r same parity and exceeding \(10+4hL/\log r\), with g_r≤v_rF, cost O_h(L), merging q3 reserve if r=3. Exclude r from candidate support as stipulated. Thus all compressed v_rF_i≥g_r>4, and all Δ_i square in Q_r by square-root strong Hensel at d_0, because \(g_r>2v_r(2d_0)\). (For α=1/2 this last inequality not established uniformly; no class-bank conclusion there.)

Original odd defect gives p rth power in every Q_q q≤n by the audited wild norm/Hensel argument: r∤h, r odd, original degree≤2 norm descent; at q=r original \(v_rF/2>2\), so wild Hensel valid. For each transformed λ_i, at one embedding over q≤n exact norm identity yields \(v_q(\lambda_i/(\sigma x)-1)≥v_qF_i/2>0\). If q≠r Hensel simple, if q=r reserve gives >2 so strong Hensel, and σx rth power already because p is. Thus λ_i locally rth; opposite conjugate also since τ=±1 is rth power. All completions of K_i over q≤n covered.

Now for primitive λ_i, it is globally non-rth in K_i and remains so in B_i=K_i(ζ_r) by coprime degree norm descent; adjoining rth root cyclic degree r, no ramification outside r since unit (polynomial discriminant unit there), at r completely split as above, and split at all primes over q≤n. Let E₀ be full multiquadratic compositum of independent projection classes. E₀ split at r by reserve, so intersection with Qζ_r trivial (all nontrivial cyclotomic subfields totally ramified at r). Primitive classes in E₀^\times/E₀^{×r} nonzero by norm descent and independent by distinct quadratic character eigenspaces under elementary 2-group. They remain independent in B=E₀(ζ_r), again coprime norm descent. Thus full primitive bank extension over B is elementary abelian of degree r^J, J≥2K−o(K), everywhere unramified, split above all q≤n; r-class rank≥J. Each individual B_i has twisted cyclic degree r−1 imaginary companion as in previous audited class-field proof: affine action of cyclotomic a and quadratic χ_i on cyclic translations by aχ_i, kernel order2 central in a Schur–Zassenhaus complement; quotient descends unramified r extension, and distinct χ_i yield distinct companion kernels. Hence J distinct companions have r dividing class number. This is conditional only on existence of original odd defect, not a contradiction.

All source transforms are actual p^h contacts of modified smooth multiples of factorial; no assertion of fixed-shift original-row recurrence or squarefree infinitude.