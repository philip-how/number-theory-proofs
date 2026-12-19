# Polynomial cofactor exclusions for shifted-factorial prime squares

*AI-assisted proof note. The argument concerns an actual prime-square divisor at a single row, but requires its complementary cofactor to lie on or near a low-height polynomial image. Arbitrary isolated prime squares remain unresolved.*

## Statements

Fix nonzero integer c, fixed degree d≥2, and fixed coefficient bounds A,K>0. For all sufficiently large n, if n<p≤n^A is prime and p² divides n!+c, then q=(n!+c)/p² is not a value F(y) with y integral and F of degree d, with rational coefficients having a common positive denominator and integer numerators all ≤n^K in absolute value. F can vary with n,p,y; the bound is uniform. More generally, for any fixed ε>0 there is no |q−F(y)|≤q^(1−1/d−ε) (if the exponent is negative the assertion also follows from the same proof or any smaller positive ε). This extends to log p=o(log n!) at fixed d,K,ε.

Direct checked effective Ridout gives explicit nonzero exponential ranges: write C_{d,t}=max_{2≤r≤d} Arithmetic.Roth.ridoutExplicit(r,t), and μ an upper bound for log p/log n!. In the exact case d=2 one can take any μ<1/4, and for d≥3 any μ<1/(d² C_{d,1}+2). General criterion for the approximate case below. A separate deduction from the independently checked rational abc inequality improves the exact threshold to any μ<1/(d+2) and the approximate threshold to μ<min(1/(d+2), ε/(1+2ε)).

This complements the repository’s [factoradic divisor](factorial-sparse-factoradic-divisors.md) and [multiplicative cofactor](factorial-odd-cofactor-prime-square-gates.md) tests. It uses a Tschirnhaus reduction to the checked effective Ridout and abc inequalities; compare the [smooth-backbone argument](effective-ridout-smooth-backbone-powerfree-kernels.md).

## Tschirnhaus reduction

Put W=n!. Clear the common denominator J of F and let P=JF have leading coefficient a and next coefficient b. Since q is factorial-sized for all stated ranges, |y| must grow beyond any fixed power of n that depends only on degree and height, otherwise |F(y)| is polynomially bounded. Replacing y by −y and P(T) by P(−T) if necessary allows y>0, and F(y)>0 and |y| large then force a>0. With C=J d^d a^(d−1), u=da·y+b and R(T)=d^d a^(d−1)P(T)−(da·T+b)^d, the leading two coefficients cancel identically; deg R≤d−2 and all coefficients of C,R are polynomially bounded. For E=q−F(y), the exact (integer) identity is
    N+s=p²u^d,
    N=C W,
    s=C c−p²(R(y)+C E).
Here C E is integral because C is a multiple of J. Also s≠0 for n large: otherwise p²u^d=Cn!, but the primes ℓ∈(n/2,n] have total log mass ≫n, so one such ℓ does not divide C (whose log height is O(log n)); ℓ≠p and has valuation 1 in N versus a multiple of d in p²u^d. With |E|=o(q), |y|=q^(1/d+o(1)) and |u|=q^(1/d+o(1)). For all p≤W^μ with μ<1/2 there is the uniform upper bound |s|≤N^(σ+o(1)), where
    σ_exact(μ)=1−2/d+4μ/d,
    σ_approx(μ)=max{1−2/d+4μ/d, 1−(1−2μ)(1/d+ε)}.
For exact d=2 and subpower p, the harmless constant term is included by the o(1). These follow from p²|R(y)| ≪ n^O(1)p² q^(1−2/d), and p²|C E|≪ n^O(1)p² q^(1−1/d−ε); if the latter exponent is negative, it may be bounded by a smaller ε instead. The radical of N has log O(n).

## Checked Ridout input and direct quantitative range

Sutherland's independent verification, row 15: https://math.mit.edu/~drew/alpoge-anon-claude/ (verification result: pass). Exact statement https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/EffectiveRidout.lean lines 27–43; the challenge statement file displays a sorry placeholder, while the checked proof wrapper https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/projects/03-effective-mordell-skolem-ridout/src/Statements/EffectiveRidoutProved.lean proves exact definition/type agreement and returns Arithmetic.Roth.effectiveRidout. For degree r≥2 primitive irreducible-over-Q integer polynomial f and real root α, rational x/y with x≠0, y>0 and gcd(x,y)=1, and finite prime set S, the bound says: if C_{r,t}(1+log ||f||_1+Σ_{ℓ∈S}log ℓ)≤log y, then y^(−2−η)<|α−x/y|∏_{ℓ∈S}|x|_ℓ|y|_ℓ, where η=1/(t+1) and C_{r,t} is ridoutExplicit(r,t).

For completeness, factor N=A Z^d and N+s=D Y^d with A,D positive d-free integers. Here D=p^ρ, ρ=2 mod d reduced to [0,d−1] (ρ=0 for d=2, ρ=2 for d≥3). Let g=gcd(Y,Z), x=Y/g, y0=Z/g, α=(A/D)^(1/d), S=primes dividing N. Since g^d divides the nonzero s, log y0≥(log N−log A−log|s|)/d. Since log A≤(d−1)log rad N, this is at least ((1−σ)/d+o(1))log N for fixed d. The real error is at most |s| D^(−1/d) A^(−(d−1)/d) Z^(−d) by difference of powers. The S-adic product is at most 1/y0, since all denominator primes are in S. Dividing the combined product by y0^(−2−η) yields at most |s| N^{−(d−1−η)/d}: remaining A,D,g factors have exponents nonpositive. If α is rational then A=D by d-freeness, and distinct integer powers force |s|≥N^(1−1/d), so this case also cannot occur. Otherwise its primitive minimal polynomial has degree r≤d and ℓ¹ coefficient norm ≤2^d max(A,D): its leading coefficient divides D, and its complex conjugates are among the roots of D T^d−A, all with modulus α. Thus log ||f||_1≤ρ μ log N+o(log N); logSum S=o(log N).

Whenever
    1−σ(μ)>max{(1+η)/d, d C_{d,t} ρ μ}
for some integer t≥0 and with a strict margin, the Ridout threshold on y0 is met and the displayed local product contradicts it. This gives all subpower p at fixed degree, including approximate F (take η sufficiently small). For exact d=2, ρ=0 and one may take t large to reach every μ<1/4. For exact d≥3, t=1 gives the threshold μ<1/(d² C_{d,1}+2); this latter bound is also below the analytic error margin 1/8. This numerical exponent is explicit but extremely small.

Uniform growing d, optional: for integer F, p≤n^A, and height ≤n^K with fixed A,K, the exact construction remains valid if C_{d,1} d³=o(log n) (allow d=d(n)≥2). Now log C and log||R||_1=O(d log n), so log rad N=O(n), s≠0 by the same avoiding-prime argument, and |s|≤N^(1−7/(4d)) for sufficiently large n, since p is polynomial and d²=o(log n). Thus log y0≥log N/d² eventually, while log||f||_1+logSum S=O(d n), and the effective threshold O(C_{d,1} d n) is o(log N/d²). With η=1/2, the local product remains below y0^(−2−η) by factor N^(−1/(4d)). No unproven uniformity is invoked, but the allowed growth is very slow.

## Stronger threshold with checked abc

Exact rational abc statement: https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/projects/11-abc-roth-subspace-class-groups/src/Statements/AbcInequalityRationals.lean lines 14–38; checked proof wrapper https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/projects/11-abc-roth-subspace-class-groups/src/Statements/AbcInequalityRationalsProved.lean; Sutherland's same report row 2. The theorem gives c0≤K_η rad(a0 b0 c0)^(1+η) for positive coprime a0,b0 and a0+b0=c0, at η=1/(k+1) and explicit K_η. Apply to the signed equation N+s=p²u^d by placing the smaller terms on the left after dividing by g0=gcd(N,s). The largest normalized term is at least N/g0. Its radical product is bounded above by rad(N)·p|u|·|s|/g0, because each normalized term divides its unnormalized version and the normalized shift has radical ≤|s|/g0. Hence the common g0 cancels, even with the correct sign: log N+η log g0 ≤ log K_η+(1+η)(log rad N+log p+log|u|+log|s|). Thus a strict upper bound <1 for the unnormalized logarithmic ratio of the right-hand product to N suffices. Since log rad N=o(log N), log|u|/log N≤(1−2μ_actual)/d+o(1), and μ_actual≤μ, that ratio is bounded by σ(μ)+μ+(1−2μ)/d+o(1). In the exact case this is 1−1/d+(1+2/d)μ+o(1), less than 1 when μ<1/(d+2). In the approximate case the additional competing expression is 1−ε+(1+2ε)μ+o(1), giving the second cutoff.

If R in the exact normalization has degree ≤d−h for fixed h≥2 (more than two leading terms match a translated power), replace the exact exponent by 1−h(1−2μ)/d, and the abc threshold improves to μ<(h−1)/(d+2(h−1)). If R≡0 and E=0, the shift is Cc of polynomial size and the same abc argument rules out every fixed μ<1/2. These are restrictions on genuinely structured cofactors, not evidence that an arbitrary actual prime-square owner cannot exist.
Uniform checked-abc improvement (exact F). For any fixed K, the same exclusion holds uniformly for moving degrees 2≤d≤(1/25) log₂ log₂ n and p≤(n!)^{1/[4(d+2)]}. Tschirnhaus coefficient norm log is O_K(d log n)=o(n), both C and R; |y| is within a polynomial-height leading scale of q^(1/d). Thus the radical bound is at most (1−1/d+(1+2/d)μ)log(n!)+O_K(n+d log n), ≤ (1−3/(4d))log(n!)+O_K(n+d log n). Choose t=2d−1 in checked abc, so η=1/(2d). This leaves a margin ≥log(n!)/(4d) against normalization, dominating O_K(n+d log n). Moreover log K_η=(log 2)·2^{2^{24d+78}}=O(√n) under the stated degree bound for n sufficiently large, so the explicit constant also fits the margin. The zero-shift avoidance prime works uniformly since log C=o(n). This gives an explicit growing-degree theorem with checked abc, substantially stronger than the optional Ridout growth condition. The two leading coefficient cancellations were also checked in 880 exact polynomial examples across degrees 2 through 12.

## A shrinking approximation margin

The explicit abc constant also makes the near-image exclusion uniform with a shrinking exponent. Put \(L=\log_2\log_2 n\). At fixed coefficient-height exponent \(K\), for all sufficiently large \(n\) one can simultaneously allow
\[
 2\le d\le L/32,\qquad n<p\le(n!)^{1/L},\qquad
 |q-F(y)|\le q^{1-1/d-32/L}.
\]
There are no such polynomial profiles. Indeed, write \(V=\log(n!)\) and \(\mu=\log p/V\le1/L\). The logarithmic radical bound divided by \(V\), before the abc exponent is applied, is at most
\[
 \max\left\{1-\frac1d+(1+2/d)\mu,\ 
             1-\frac{32}{L}+(1+64/L)\mu\right\}
       + O_K\!\left(\frac{n+d\log n}{V}\right).
\]
The coefficient and evaluation bounds in the reduction are uniform here: \(\log C,\log(2+\lVert R\rVert_1)=O_K(d\log n)\), and \(\log |u|=(\log q)/d+O_K(\log n+\log d)\), since \(y\) eventually exceeds every fixed power of \(n\). The maximum is at most \(1-30/L\) for sufficiently large \(L\). Use the checked statement at \(t=\lfloor L/24\rfloor\), so its exponent increase is at most \(24/L\) and \(\log K_{1/(t+1)}=(\log2)2^{2^{12t+90}}\le\sqrt n\) eventually. There remains a margin of at least \(V/(2L)\), larger than the coefficient, radical and constant terms. As before, \(s=0\) is ruled out by any prime in \((n/2,n]\) not dividing \(C\). This is still a restriction on specified approximate polynomial profiles, not a bound for arbitrary cofactors.

## No upper bound on the prime in the uniform small-height theorem

For an actual square divisor, the checked abc inequality bounds \(p\) independently of the polynomial profile. In fact, for every fixed \(\sigma>12\) and all sufficiently large \(n\),
\[
 \frac{\log p}{\log(n!)}\le \frac{\sigma+o(1)}{\log_2\log_2 n}.
 \tag{5}
\]
Apply abc to \(n!+c\), after dividing out the bounded gcd with \(c\) and putting the positive terms in additive order. The radical of the shifted term is at most \(|n!+c|/p\), the radical of \(n!\) has log \(O(n)\), and the fixed shift has bounded radical. Use \(t=\lfloor L/\sigma\rfloor\), \(L=\log_2\log_2 n\). Then \(\eta=1/(t+1)\le\sigma/L\) and \(\log K_\eta\le \sqrt n\) eventually, which gives (5).

Consequently, for any fixed \(A_0>24\), the shrinking-margin exclusion above actually holds with **no upper bound on \(p>n\)** in the range
\[
 2\le d\le L/A_0,\qquad |q-F(y)|\le q^{1-1/d-A_0/L}.
\]
Choose \(12<\sigma<A_0/2\) and use (5). In each of the two terms in the previous logarithmic radical maximum the saving from 1 is at least \((A_0-\sigma-o(1))/L\), since \((1-2\mu)/d-\mu\ge(A_0-\sigma-o(1))/L\) and \(A_0/L-(1+2A_0/L)\mu\) satisfies the same bound. The abc exponent costs at most \(\sigma/L\). The remaining margin dominates all coefficient and explicit-constant terms as before.

## Sharp exponential height at fixed degree

The first unavoidable polynomial representations occur on a different scale. Fix \(d\ge2\), nonzero integer \(c\), and \(\epsilon>0\). Allow a positive divisor \(M\mid n!+c\) with \(\log M=o(n)\), and set \(q=(n!+c)/M\). In particular one may take \(M=p^2\) for any actual square divisor with \(p\) polynomial in \(n\). The height of a rational polynomial is the maximum of the common positive denominator and the absolute numerators, using the least common denominator.

Define
\[
 w_r=\sum_{\substack{k\ge 1\\ k\equiv r\bmod d}}\frac1{k(k+1)}
 \quad(1\le r<d),\qquad
 \lambda_d=\min_{0\le x_r\le1}
  \max\left\{\sum_{r=1}^{d-1}rw_rx_r,\ \sum_{r=1}^{d-1}(d-r)w_r(1-x_r)\right\}.
\]
If \(F\) has degree \(d\), height \(\exp(O(n))\), and \(y\) is an integer satisfying \(|q-F(y)|\le q^{1-1/d-\epsilon}\), its height is at least \(\exp((\lambda_d+o(1))n)\). For an integer polynomial the lower bound is \(\exp((\log d+o(1))n)\). Both thresholds are attained up to \(\exp(o(n))\) for exact equality \(q=F(y)\), for every such actual \(M\). For example \(\lambda_2=(\log2)/2\), while the integer quadratic threshold has constant \(\log2\). These are statements about height, not existence of prime-square divisors.

To prove this, use the same transformation with \(M\) in place of \(p^2\). At fixed degree coefficient heights \(\exp(O(n))\) still give \(\log C=O(n)\), \(\log\operatorname{rad}(Cn!)=O(n)\), and the power-free part of \(M u^d\) has log \(o(n)\). The assumed approximation and the degree-\((d-2)\) remainder give \(|s|\le (Cn!)^{1-1/d-\delta}\) for some fixed \(\delta>0\). For \(s\ne0\) the Ridout argument still applies: its denominator has log \(\gg n\log n\), its algebraic and finite-prime inputs have log \(O(n)\), and a fixed \(t\) suffices. Thus now \(s=0\), which gives, with \(a_F,b_F\) the first two coefficients,
\[
 \frac{n!}{M}=a_F\left(y+\frac{b_F}{d a_F}\right)^d.
 \tag{6}
\]
The sign change \(y\mapsto-y\) from the earlier proof does not affect height. For exact \(q=F(y)\), more is true:
\[
 F(T)=a_F\left(T+\frac{b_F}{d a_F}\right)^d+\frac cM.
\]
After subtracting the right side, the difference has height \(\exp(O(n))\) and vanishes at \(y=\exp(\Theta(n\log n))\) in absolute value. A nonzero polynomial of such height cannot have so large a root, by the elementary coefficient root bound after clearing denominators. For an approximate fit, the same subtraction has degree at most \(\lfloor d-1-d\epsilon\rfloor\), or is identically zero, since a nonzero degree-\(j\) polynomial of such height has absolute value \(q^{j/d+o(1)}\) at \(y\).

By (6), at every prime \(\ell\) the exponent of the leading coefficient is congruent to \(v_\ell(n!)-v_\ell(M)\bmod d\). The primes dividing \(M\) have total logarithmic mass \(o(n)\), so they do not affect the following leading constants. By the prime number theorem,
\[
 \sum_{\substack{\ell\le n\text{ prime}\\v_\ell(n!)\equiv r\bmod d}}\log \ell
 =n w_r+o(n).
\]
Indeed, for fixed \(K\), primes \(\ell>n/K\) have \(v_\ell(n!)=\lfloor n/\ell\rfloor\) for large \(n\); sum the masses in intervals \(n/(k+1)<\ell\le n/k\), and then let \(K\to\infty\) to discard \(O(n/K)\) logarithmic mass. The least positive and least absolute negative exponents in residue \(r\ne0\) are \(r\) and \(r-d\). The leading coefficient alone therefore imposes the displayed rational optimization, with \(x_r\) the log-mass fraction assigned a positive exponent. For integer coefficients only the nonnegative choice is available, giving
\[
 \sum_{r=1}^{d-1}rw_r
 =\sum_{k\ge1}\frac{k\bmod d}{k(k+1)}
 =\log d.
\]
The last equality follows by partial summation: the sum through \(N\) equals \(H_N-H_{\lfloor N/d\rfloor}-(N\bmod d)/(N+1)\), where \(H_N\) is the \(N\)-th harmonic number.

For rational attainment, assign exponents \(r\) or \(r-d\) in the optimal proportions, up to an \(O(\log n)\) cutoff error per residue class. Let \(a\) be their product over primes \(\ell\le n\), with exponent zero for residue zero. Then \(B=(n!/a)^{1/d}\) is an integer and \(F(T)=(aT^d+c)/M\) satisfies \(F(B)=q\). Its common height has log \(\lambda_d n+o(n)\), the factor \(M\) costing at most \(o(n)\). For integer attainment, let \(a_0=\prod_{\ell\le n}\ell^{v_\ell(n!)\bmod d}\) and \(B=(n!/a_0)^{1/d}\), and put \(b_0=B\bmod M,\ y=(B-b_0)/M\). The polynomial
\[
 F(T)=a_0M^{d-1}(T+b_0/M)^d+c/M
\]
has integral nonconstant coefficients by expansion and integral constant \((a_0b_0^d+c)/M\) by actual divisibility. It satisfies \(F(y)=q\) and has height \(\exp((\log d+o(1))n)\).

In the rational optimization the two linear sums balance at the minimum. The first is minimized on this balance plane by assigning positive exponents to the lowest residues first, with at most one fractional residue: the negative log-mass weight must be \((\log d)/d\). This also gives
\[
 \lambda_d=\log d-\log\log d+\gamma-1-\frac{\zeta(2)}{2(\log d)^2}+O((\log d)^{-3})\qquad(d\to\infty).
\]
For \(t=(k+1)/d\) the exact tail after residue \(k\) is
\[
 \sum_{r>k}w_r=\frac1d\sum_{j\ge0}\left(\frac1{j+t}-\frac1{j+1}\right)
              =\frac1d\left(t^{-1}-\zeta(2)t+O(t^2)\right).
\]
At the transition this differs from \((\log d)/d\) by at most one residue weight, \(O(k^{-2})\). Solving gives \(t=(\log d)^{-1}\big(1-\zeta(2)(\log d)^{-2}+O((\log d)^{-3})\big)\); the rounding error is smaller than the stated remainder. In the positive mass, the contribution from \(k\) or fewer residues in the first period is \(H_{k+1}-1\). The later periods contribute \(\zeta(2)k^2/(2d^2)+O(k^3/d^3+k/d^2)\), by expanding each denominator around its multiple of \(d\). The boundary fraction contributes \(O(1/k)\). Adding these terms proves the expansion. This asymptotic concerns the fixed-degree constants as \(d\to\infty\); it is not a uniform height theorem in moving degree.

### Finite-height formula when the divisor is \(p^2\)

For fixed \(d\) and any actual prime-square divisor \(p^2\mid n!+c\) with \(p>n\) and \(\log p=o(\log(n!))\), let \(a_0\) be the \(d\)-free part of \(n!\), \(B=(n!/a_0)^{1/d}\), and let \(r_*\in[-1/2,1/2]\) be the centered residue of \(B/p^2\) modulo one. For exact integer-polynomial fitting, the minimum coefficient height for sufficiently large \(n\) is
\[
 a_0p^{2d-2}\max_{1\le j\le d}\binom dj |r_*|^{d-j}.
 \tag{7}
\]
For approximate integer fitting at tolerance \(q^\tau\), \(\tau=1-1/d-\epsilon\), the minimum height is within a factor depending only on \(d\) of \(a_0p^{d-2}\) if \(\tau\ge1/d\), and of \(a_0p^{2d-2}\) otherwise. The first range is empty for \(d=2\). The hypothesis \(\log p=o(\log(n!))\) on an actual square divisor follows from (5).

The explicit upper construction with \(M=p^2\) has logarithmic height \(O_d(n+\log p)=o(\log(n!))\). Thus the Ridout zero-shift argument applies to all candidates that could minimize the height, since the height, the radical of the normalized factorial, and the \(d\)-free part of the right side all have subfactorial log height. It gives (6) and its exact or approximate polynomial classification. Put \(t=y+r\), where \(r=b_F/(d a_F)\), and write \(v_p(t)=-k\). Then \(v_p(a_F)=dk-2\). If \(F\) is integral, \(k\ge1\) and \(v_p(r)=-k\) because \(y\) is integral. If the linear coefficient is forced to be \(d a_F r^{d-1}\) (exact fitting or \(\tau<1/d\)), its valuation is \(k-2\), since \(p>d\). Hence \(k\ge2\) and \(a_F\ge a_0p^{2d-2}\); for \(\tau\ge1/d\) the leading bound alone gives \(a_F\ge a_0p^{d-2}\).

For exact fitting, choosing \(a_*=a_0p^{2d-2}\) and \(r=r_*\) gives the integral polynomial \(a_*(T+r_*)^d+c/p^2\). Its constant coefficient is smaller than \(a_*\) in absolute value, and its height is at most \(a_*(3/2)^d+|c|/p^2<2^d a_*\) for large \(n\). Any strictly larger admissible integer leading coefficient is at least \(2^d a_*\), because its ratio to \(a_*\) is a positive integral \(d\)-th power. For leading coefficient \(a_*\), the translation is \(\pm B/p^2\) minus an integer (only the positive choice is needed), so the centered residue minimizes all nonconstant absolute coefficients. This proves (7). For \(\tau\ge1/d\), use \(a=a_0p^{d-2}\), split \(B/p=y+r\) with \(|r|\le1/2\), and keep the degree-\(j\) coefficients of \(a(T+r)^d+c/p^2\) for \(j\ge2\); they are integers. Round the linear and constant coefficients to the nearest integers. Their error at \(y\) is at most \((|y|+1)/2<q^{1/d}\) eventually, so this attains the smaller leading bound at the boundary as well.

There is also a finite minimax formula for rational coefficient height, up to a factor depending on \(d,c\). For each factorial prime \(\ell\le n\) take \(e_\ell=r_\ell\) or \(r_\ell-d\) where \(r_\ell=v_\ell(n!)\bmod d\), with zero for residue zero, and put
\[
 U_0=\prod_{\ell\le n}\ell^{\max(e_\ell,0)},\qquad
 D_0=\prod_{\ell\le n}\ell^{\max(-e_\ell,0)}.
\]
Let \(j_*=\max(1,\lfloor d\tau\rfloor+1)\) for approximate fitting and \(j_*=1\) for exact fitting. For \(k=0,1,2\) define
\[
 J_p=\max(0,\,2-kj_*),\qquad
 \mathcal H=\max\{D_0p^{J_p},\,U_0p^{dk-2+J_p}\}.
\]
The optimal height is comparable to the minimum of \(\mathcal H\) over the choices. Indeed, for \(k\ge1\) the forced nonconstant coefficients of degrees \(j\ge j_*\) have \(p\)-valuation \(kj-2\), and for \(k=0\) the leading coefficient already has denominator divisible by \(p^2\). The lower bound follows by reduced valuations; \(k<0\) only increases the denominator cost over \(k=0\), and \(k>2\) only increases the numerator cost over \(k=2\). Nonminimal exponents at other primes cannot lower either cost. For attainment take \(a=(U_0/D_0)p^{dk-2}\), write the positive rational root \(t=(n!/(ap^2))^{1/d}=B'/p^k\) with \(B'\) integral, and center \(r=t-y\) as before. The forced coefficients of \(a(T+r)^d+c/p^2\) have common denominator dividing \(J=D_0p^{J_p}\). At exact fitting the constant coefficient has denominator dividing \(J\) as well, because \(F(y)=q\) is integral. At positive tolerance, round omitted coefficients to the nearest multiples of \(1/J\); when \(0\le\tau\) the omitted error is at most \((1+o(1))|y|^{j_*-1}/(2J)<q^\tau\), since \(j_*-1\le d\tau\) and \(J^{-1}\le a^\tau\). For \(\tau<0\) use exact fitting. The coefficient height is \(O_{d,c}(\max(J,Ja))=O_{d,c}(\mathcal H)\).
