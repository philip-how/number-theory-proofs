# Row-adaptive low-residue windows at actual factorial square owners

*AI-assisted proof note, 21 December 2026. Independently AI-audited. This is unconditional and excludes an explicitly defined family of isolated square owners, not all owners.*

Fix a nonzero integer \(c\), an integer \(h\ge2\) and a finite set of rational centers. For large \(n\) write \(M=n!/|c|\), \(s=\operatorname{sgn}(c)\), and at an actual owner \(p>n,\ p^2\mid n!+c\) put \(Q=(M+s)/p^2\). These are integers. The modulus \(L_n=(n-h)!/|c|\) is allowed to vary with the row, and let \(r\) denote the least residue of \(Q\) modulo \(L_n\).

For some fixed \(\delta_h>0\), almost every row \(X\le n\le2X\) has **no** actual owner in the band \(X^{h/2-\delta_h}\le p\le C X^{h/2}\) (for any fixed \(C>0\)) whose normalized residue lies in any of the one-sided windows
\[
 0\le b r/L_n-a\le \frac{1}{p(\log X)^2},\qquad a/b\text{ a prescribed rational center},\quad b>0.
\]
At the narrower band where \(p\asymp X^{h/2}\), the right side may be replaced by \(\omega(X)/p\) for **any** \(\omega(X)\to0\). This is much wider than the common-modulus intervals in the [low cofactor residue screens](factorial-low-cofactor-residue-profiles.md). It treats individual actual owners and does not require abc or a fixed-polynomial squarefree tail theorem. The proof reduces to a real square-root phase, and derives a strict sign for the omitted Laurent tail of the square root of an even consecutive product, eliminating rational resonances even in a growing quotient menu.

## 1. Row-adaptive factorial modulus and polynomial square-root windows

Fix integer h≥2. For n large put
 L_n=(n−h)!/|c|,
 A=P_h(n)=∏_{j=0}^{h−1}(n−j), so M=L_n A.
At any actual owner p>n, write A=p² z+k_p with 1≤k_p<p² (p∤A). Since Q=(L_n A+s)/p², its least residue r modulo L_n satisfies the exact numerical identity
 r/L_n = k_p/p²+s/(L_n p²).
Indeed Q−L_n z is integral, lies in [0,L_n), and equals (L_n k_p+s)/p².

Fix a rational center a/b, b positive integer, a integer. Suppose actual owner p lies in a window
 0≤ b r/L_n−a ≤ omega(X)/p
where omega(X)>0 tends to zero; later use omega log X→0 for growing k. Multiplying by p² gives integer
 d=b k_p−a p², 0≤d≤p omega(X)+O_b(1/L_n).
For large rows d≥0 because |b/L_n|<1, and d=0 impossible since p∤b k_p. Thus
 b P_h(n)−d = K p²,
 1≤d≤p omega(X)+1.
For n∈[X,2X] and p in [X^(h/2−delta), C X^(h/2)] with p>n, integer K is positive (bP_h≫d) and K≪_{b,h}X^(2delta). Also
 0< sqrt(bP_h(n)/K)−p = d/[K(sqrt(bP_h(n)/K)+p)] ≪ omega(X)/K + 1/(Kp).

### 1a. Strict sign of the omitted square-root tail, all even h

For h=2m, let T_h(n) be polynomial part of Laurent expansion at +∞ of sqrt(P_h(n)); it is monic rational degree m. Then for all sufficiently large n,
 T_h(n)>sqrt(P_h(n))>0, and T_h(n)−sqrt(P_h(n))=O_h(1/n).
Proof: set t=2n−(2m−1), and F(t)=sqrt(B(t)) where
 B(t)=∏_{j=1}^m(t²−(2j−1)²)=2^(2m)P_h(n).
Choose analytic branch F positive for large real t, asymptotic t^m at complex infinity. Pair adjacent sorted roots into cuts [−2m+1,−2m+3], ..., [2m−3,2m−1], yielding disjoint cuts of length 2 and spacing 4, with central [−1,1] if m odd. The upper boundary imaginary part alternates signs on successive positive cuts, with outermost positive. This follows by continuation from +∞ through one root on each boundary; crossing two more roots changes the sign. Symmetry gives F(−x+i0)=(−1)^m conjugate(F(x+i0)). For the coefficient C_s of t^(−s), s≥1, parity s≡m mod2, Cauchy coefficient formula and contour deformation yield
 C_s= (1/(2πi))∮F(t)t^(s−1)dt = −(1/π)∫cut x^(s−1) Im F(x+i0) dx.
The endpoint contributions vanish because F is bounded there; the integrand has no pole at zero. The integrand is even on paired cuts by parity. On the positive cuts, moving outward by 4 increases its absolute value strictly: for interior x≥0 of a cut with next outward cut,
 |F(x+4)|²/|F(x)|² = [(x+2m+3)(x+2m+1)]/|(x−2m+3)(x−2m+1)| >1,
 and x^(s−1) is nondecreasing. Pair the outermost positive cut with the next inward negative cut, then the next two, etc. Each positive integral dominates its negative partner; if the innermost half-cut [0,1] is paired with a full cut, its translated part [4,5] is strictly dominated by that full cut. Leftover unpaired innermost positive cut adds nonnegative mass. Hence integral positive and C_s<0. This proves all nonzero negative-power Laurent coefficients of matching parity are strictly negative, in particular the leading omitted one. Scaling and translating t back to n preserves polynomial part and leading tail sign because negative powers of t have only negative powers at n=∞. Thus T_h exceeds sqrt(P_h) eventually as claimed. This sign calculation and is instrumental for rational resonances when K grows.

### 1b. Rational resonance at even h is impossible for positive residual

Suppose alpha=sqrt(b/K) rational, write alpha=u/v in lowest positive integers; v²|K, so v≤sqrt K. Let B_h clear denominators in T_h. Then alpha T_h(n) lies in (B_h v)^(-1)Z. The actual p integer satisfies
 |p−alpha T_h(n)| ≪ omega/K + 1/(Kp) + 1/(X sqrt K).
Multiplying by B_h v gives o(1) uniformly over K≥1. Thus exact equality p=alpha T_h(n). But then d=b(P_h(n)−T_h(n)²)<0, a contradiction. No prime-value sieve needed. The positivity of d is essential for growing-K result; symmetric windows may retain rational resonances.

### 1c. Uniform discrepancy for irrational even-h phase, and all odd-h phases

There is sigma_h>0 depending only h (e.g. conservatively sigma_h=2^(-h−10)), for every sufficiently small delta>0, such that for all K≪X^(2delta):
- even h and irrational alpha=sqrt(b/K): fractional parts of alpha T_h(n), n∈[X,2X], have discrepancy O_{h,b}(X^(−sigma_h)).
- odd h: fractional parts sqrt(b P_h(n)/K) have the same bound.

Details: take Erdős–Turán cutoff J=floor X^(1/8). In even h=2m≥4, for each 1≤t≤J, leading coefficient theta=t alpha has Dirichlet approximation a'/q with q≤Q0=X^(m−1/2), gcd(a',q)=1, |theta−a'/q|≤1/(q Q0). As K theta²=t² b, irrationality gives numerator |t² b q²−K a'²|≥1. Since a'/q is close to theta>0 and Q0≫X^delta, a'/q≤2 theta for large X. Hence |theta−a'/q|≫_b 1/(t sqrt K q²) and therefore q≫Q0/(t sqrt K)≥const X^(m−1/2−1/8−delta), q≤Q0. For delta≤1/16, q^-1≤O(X^-1), q/X^m≤X^-1/2. Classical polynomial Weyl inequality yields uniform sum bound X^(1−1/2^m+epsilon); apply Erdős–Turán and absorb log J. For h=2 (m=1), geometric sum uses ||t alpha||≫1/(t sqrt K), giving ≪t sqrt K and even stronger discrepancy. The lower bound follows from same difference-of-squares argument at q=1 with nearest integer (if nearest zero, direct alpha bound suffices).
For odd h=2m+1≥3, write r=m+1≥2 and f_t(x)=t sqrt(b P_h(x)/K). On [X,2X], f_t^(r)(x) is asymptotic to a positive constant (depending h,b) times t K^(-1/2) x^(-1/2), by differentiating the convergent expansion at infinity. Thus derivative between comparable λ,Λ with λ∼t K^(-1/2) X^(-1/2), λ≥const X^(-1/2−delta), λ≤const X^(-3/8). Classical second derivative estimate (r=2), or explicit [Arias de Reyna's explicit derivative theorem, Eq. (1)](https://arxiv.org/abs/2407.02094), r≥3, bounds normalized sum by O_r(max((Λ/(λ X))^(2/2^r), (Λ²/λ)^(1/(2^r−2)), (λ X^r)^(-2/2^r))). All terms are X^-power uniformly; apply Erdős–Turán. This verifies the conservative sigma_h for both cases with delta≤1/16.

### 1d. Count all admissible K, no prime counting needed

For irrational even h, p near alpha T_h(n) within O(omega/K+1/(Kp)+1/(X sqrt K)); for odd h near sqrt(bP_h/K) without the last approximation. Discrepancy shows at each K exceptional row count
 O(X omega/K + X/(K p_min) + 1/sqrt K + X^(1−sigma_h)),
 where p_min=X^(h/2−delta)>X^(1−delta) but actual p>n. Sum 1≤K≤C X^(2delta), obtaining
 O(X omega logX + X/p_min logX + X^delta + X^(1−sigma_h+2delta)).
Rational even h contributes zero. Choose delta<sigma_h/4 and omega=o(1/logX), e.g. omega=(logX)^−2. This count is o(X). For fixed K menu or delta=0, any omega=o(1) suffices. A finite rational-center menu gives same conclusion by union.

Therefore on density-one rows, for every actual isolated square owner in the genuine near-half-degree polynomial band X^(h/2−delta)≤p≤C X^(h/2), the row-adaptive factorial low residue avoids every fixed one-sided rational window
 0≤b*r/L_n−a≤1/[p(log X)^2].
For h=2 use p>n, so actual interval is simply n<p≤CX (bounded K; any omega→0 works, stronger). For h≥3 interval is substantial and includes arbitrarily high fixed polynomial height by taking h large (delta weakens with degree). No abc, polynomial squarefree tails, shared owners or prime-value assumptions. The theorem does not show arbitrary low residues lie near these centers; their union for fixed rational menu has vanishing Lebesgue measure. It excludes genuinely isolated square divisors subject to a cofactor screen, not full squarefree status.


## 2. Extension of the Laurent sign and near-degree screen to every fixed depth e≥2

This still concerns ordinary factorial n!+c. Fix e≥2, h≥e. Assume actual owner p>n with p^e|(n!+c). Normalize M=n!/|c|, s=sgn c, Q=(M+s)/p^e, L_n=(n−h)!/|c|, A=P_h(n). Write A=p^e z+k_p with 1≤k_p<p^e, p∤k_p. Then least residue r of Q modulo L_n obeys r/L_n=k_p/p^e+s/(L_n p^e). The same positive one-sided rational window 0≤b r/L_n−a≤omega(X)/p forces
 bP_h(n)−d=K p^e, 1≤d≤omega(X)p^(e−1)+1.
For X^(h/e−delta)≤p≤C X^(h/e), K positive and ≪X^(e delta). By mean-value factorization,
 0<(bP_h(n)/K)^(1/e)−p ≤ d/(K p^(e−1)) ≪omega/K+1/(K p^(e−1)).

### General Laurent negativity
If h=e m, let centered roots of P_h be equally spaced step 1 at r_j=j−(h−1)/2, j=0,…,h−1. Let F(t)=∏(t−r_j)^(1/e) branch asymptotic t^m at infinity. More rigorously use product of principal e-th roots in the upper half-plane; upper and lower boundary values agree on real intervals with number of roots to the right divisible by e, so branch extends analytically off disjoint cuts made by grouping consecutive blocks of e roots (outermost block first). No extra cut to infinity, because h/e=m integer. At a real nonroot x with k roots to its right,
 Im F(x+i0)=|P_h(center+x)|^(1/e) sin(πk/e).
Positive-side cut subintervals with k∈{1,…,e−1} have positive imaginary part, next inward block k∈{e+1,…,2e−1} negative, alternating thereafter. Moving outward from any negative subinterval by +e (e root spacings) flips sine sign and leaves magnitude of sine unchanged. Moreover the ratio |P_h(center+x+e)/P_h(center+x)| is >1 for x≥0 where both corresponding intervals exist: in the product of equally spaced roots this shift removes e largest roots (each ≤(h−1)/2 in magnitude) and adds e roots strictly farther on the negative side; each new numerator |x−r_new| exceeds any removed denominator |x−r_old|. If e=h, no such pairing needed: all positive-side imaginary parts nonnegative. Pair every negative subinterval with its corresponding positive subinterval one block outward; disjoint partners, and a possible central partial subinterval is dominated by the corresponding outer full interval. Reflection F(−t)=(-1)^m F(t) off cuts follows from P_h symmetry and branch t^m at infinity. For Laurent coefficient t^(−s), s≥1 of parity s≡m mod2, contour integral equals −(1/π)∫cuts x^(s−1) Im F(x+i0) dx, with the integrand even by reflection. Weight x^(s−1) nondecreasing on positive x. Pair dominance makes this integral strictly positive, hence every negative-power coefficient of matching parity strictly negative. Thus monic rational polynomial part T_{h,e}(n) of P_h(n)^(1/e) satisfies T_{h,e}(n)>P_h(n)^(1/e)>0 eventually and difference O(1/n) (translate center back to n).

### Rational and irrational resonances
When h/e=m integer and alpha=(b/K)^(1/e) rational u/v reduced, v^e|K and denominator of alpha T_{h,e}(n) at most B_h v for fixed denominator B_h. Distance to integer p ≤O(omega/K+1/(K p^(e−1))+1/(X K^(1/e))). Multiplying the distance bound by B_h v gives o(1) uniformly in K (omega→0). Hence exact p=alpha T_{h,e}(n), contradiction d=b(P_h−T_{h,e}^e)<0.

When m integer and alpha irrational, leading polynomial Fourier coefficient theta=t alpha obeys K theta^e=t^e b. Choose Erdős–Turán cutoff J=X^(1/(16e)), Dirichlet denominator q≤Q0=X^(m−1/2). Difference of powers gives |theta−a/q|≫_{b,e}1/(t^(e−1) K^(1/e) q^e) (a/q>0 and comparable theta for late X). Thus q≫[Q0/(t^(e−1)K^(1/e))]^(1/(e−1))≥X^ε₀, for some fixed ε₀>0 for sufficiently small delta. Also q/X^m≤X^-1/2. Weyl inequality gives uniform X^-sigma_{h,e} normalized exponential sum saving (m=1 uses geometric sum and same q=1 lower bound). Erdős–Turán after absorbing log cutoff yields discrepancy O(X^-sigma_{h,e}) for some fixed sigma_{h,e}>0. When h/e=beta noninteger, choose derivative order r=ceil beta≥2. The r-th derivative of t(bP_h(x)/K)^(1/e) is comparable to t K^(-1/e) X^(beta−r), between constant X^(−1−delta) and X^(−15/(16e)); nonzero positive leading derivative, because beta>r−1. Standard second/higher derivative estimates as in §1c give uniform discrepancy O(X^-sigma_{h,e}). No rational resonance here.

Summing K≪X^(e delta) costs expected near-integer widths omega/K+1/(K p_min^(e−1))+1/(X K^(1/e)) when relevant, plus discrepancy: exceptional rows
 O(X omega logX + X/p_min^(e−1) logX + X^((e−1)delta) + X^(1−sigma_{h,e}+e delta)).
Choose delta>0 sufficiently small, e delta<sigma_{h,e}/2, and omega=o(1/logX). Then o(X), giving the identical near-degree low-residue screen at every fixed depth e, h≥e, with no new arithmetic assumptions. For h=e, actual p>n gives bounded K, and omega=o(1) suffices. For fixed rational-center menu sum finitely many.

## 3. Every fixed polynomial owner-height exponent via a smooth co-divisor (actual cofactor itself)

The preceding near-degree bands can be extended to every real fixed exponent A0≥1 without taking powers of the cofactor.  Fix e≥2 and A0, set h=floor(e A0)≥e and θ=e A0−h∈[0,1). If θ=0 use §2. If θ>0, choose a sufficiently large fixed positive integer t, put ρ=θ/t>0 as small as required below, B(n)=floor(n^ρ), and use the co-divisor
 A_n=P_h(n) B(n)^t,  L_n=M/A_n,  M=n!/|c|.
For all large n, L_n is an integer: after removing P_h(n), the remaining M/P_h=(n−h)!/|c| has v_q at least floor((n−h)/q)−v_q(c)≫n^(1−ρ) for every prime q≤B. This exceeds all v_q(B^t)=O_t(log n). In particular p>n is coprime to A_n. Also A_n∼n^(e A0), and L_n huge.

For actual p^e owner in X^(A0−δ)≤p≤C X^A0, positive rational low-residue window 0≤b r/L_n−a≤omega(X)/p again gives
 b A_n−d=K p^e, 1≤d≤omega(X)p^(e−1)+1, K positive ≪X^(eδ).
Here r is least residue Q modulo L_n of Q=(M+s)/p^e; the exact identity in §2 uses A_n instead of P_h. Hence p is within O(omega/K+1/(Kp^(e−1))) below the root.

Partition integer rows in [X,2X] into blocks B(n)=j. Every interior full block has length Y∼_rho X^(1−ρ), by the mean value theorem for inverse function x^(1/ρ); there are O_rho(X^ρ) blocks. Discard the at most two partial endpoint blocks at cost O(X^(1−ρ))=o(X). On each full block B is fixed and phase is alpha P_h(n)^(1/e) with alpha=(b B^t/K)^(1/e)∼X^(θ/e) K^(−1/e). We prove uniform discrepancy O(X^-σ) over the block for all K≪X^(eδ), except rational resonances excluded separately. Constants may depend on e,A0,b,t,C.

Case h=e m. Apply the polynomial part T_{h,e} of §2. Its root approximation error is O(alpha/X)≪X^(θ/e−1) K^(−1/e), and T strictly exceeds true root. If alpha=u/v rational in lowest terms, v^e|K (since K u^e=b B^t v^e, gcd(u,v)=1). Thus alpha T values lie in (B_h v)^−1 Z. The distance of actual integer p from alpha T multiplied by B_h v is O(omega+1/p^(e−1)+X^(θ/e−1))=o(1). Thus p=alpha T(n), forcing d=bB^t(P_h−T^e)<0. Contradiction.

For irrational alpha use ET cutoff J=X^γ with γ>0 tiny fixed depending e,A0. For Fourier frequency j≤J, leading coefficient tau=j alpha obeys K tau^e=j^e b B^t. Dirichlet approximation by coprime a'/q with q≤Q0=Y^(m−1/2) and error≤1/(qQ0). Difference of e-th powers (a'/q comparable tau for late X, by choosing δ sufficiently small relative θ/e) gives
 |tau−a'/q|≫1/(j^(e−1) K^(1/e) X^(θ(e−1)/e) q^e)
 and q≫[Q0/(j^(e−1) K^(1/e) X^(θ(e−1)/e))]^(1/(e−1)).
If m≥2, choose ρ,γ,δ sufficiently small so numerator exponent (m−1/2)(1−ρ)−(e−1)γ−δ−θ(e−1)/e>0 (at zero it is ≥1.5−1). Also q/Y^m≤Y^-1/2. Weyl inequality on block length Y gives normalized exponential sums O(X^-power) uniformly. If m=1, geometric sum gives absolute bound ≪j^(e−1) K^(1/e) X^(θ(e−1)/e), using same difference-powers lower bound at nearest integer. Choose ρ,γ,δ so exponent (e−1)γ+δ+θ(e−1)/e<1−ρ (possible because θ(e−1)/e<1). Then normalized bound gives a fixed saving. ET proves discrepancy X^-σ. This fixes σ>0 independently of δ as long δ below a sufficiently small fixed δ0.

Case h/e noninteger. Let R=ceil(h/e)=ceil A0≥2 (since θ<1 and h mod e∈[1,e−1]). The Rth derivative of j alpha P_h(x)^(1/e) on block lies between comparable positive λ,Λ with λ∼j K^(−1/e) X^(A0−R). Because A0<R fixed, choose γ<(R−A0)/4 so Λ≪X^negative. Choose ρ small enough that A0−Rρ>0, and δ small so λ Y^R≳X^(A0−Rρ−δ) is powerlarge. The second/higher derivative estimates of §1c give a fixed saving in normalized sum (also Y grows by a power), hence ET uniform discrepancy X^-σ independent of δ below suitable δ0. No rational resonance required for noninteger h/e.

For each K, actual integer p forces fractional distance ≤O(omega/K+1/(Kp_min^(e−1))) in noninteger case; in integer case add O(X^(θ/e−1)/K^(1/e)) from T approximation. Sum discrepancy and expected widths over full blocks (total length≤X+1) and all K≪X^(eδ). Including partial endpoints once (not per K), bad row count
 O(X^(1−ρ)+X omega logX + X/p_min^(e−1) logX + X^(θ/e+(e−1)δ) + X^(1−σ+eδ)).
Choose δ sufficiently small that eδ<σ/2 and θ/e+(e−1)δ<1, and omega=o(1/log X). Then o(X). For fixed band p∼X^A0, K bounded, omega=o(1) enough. If A0=1 the earlier h=e, p>n bounded case applies. Thus for every fixed polynomial exponent A0≥1 and fixed depth e, some explicit deterministic smooth co-divisor A_n of degree-scale e A0 gives a row-adaptive low-residue rational one-sided window of relative width omega/p that actual isolated p^e owners avoid on density-one rows throughout [X^(A0−δ),C X^A0]. Finite rational center menu allowed. Modulus is factorial itself divided by a small explicit smooth co-divisor; this uses Q, no cofactor powers or other shifted-power problem. It does not force arbitrary cofactor residues to fall in these windows.


## 4. A quantitative nearest-power corollary

The strict Laurent coefficient calculation also gives a purely Diophantine consequence for consecutive products, independent of the factorial quotient. Fix \(h=em\) with \(e\ge2\). Let \(T=T_{h,e}\) be the monic rational polynomial part of \(P_h(x)^{1/e}\). Set \(s=1\) if \(m\) is odd, and \(s=2\) if \(m\) is even. The first matching negative Laurent coefficient in the centered variable is strictly negative; translating back to \(x\) therefore gives
\[
                       P_h(x)^{1/e}=T(x)-a x^{-s}+O(x^{-s-1})
                       \quad (a>0).
\]
In particular the polynomial \(T(x)^e-P_h(x)\) has degree exactly \(h-m-s\), with positive leading coefficient \(ea\). (This degree is nonnegative for the allowed \(e,m\).)

Fix a common coefficient denominator \(B\) of \(T\). At sufficiently large integer \(n\), the fractional part of \(T(n)\) depends only on \(n\bmod B\). If \(T(n)\) is an integer, its \(e\)-th power is the nearest positive integer \(e\)-th power to \(P_h(n)\), with gap \(ea\,n^{h-m-s}(1+o(1))\). Indeed the neighboring integer powers have gaps of order \(n^{h-m}\), while the displayed gap is smaller. Otherwise let \(\tau\in(0,1)\) be the fractional part of \(T(n)\); it is bounded away from 0 and 1 for this fixed polynomial. The two adjacent integer powers around the true root have smallest gap
\[
                e\min(\tau,1-\tau)n^{h-m}(1+o(1)).
\]
For \(\tau<1/2\) the lower power is closer, and for \(\tau>1/2\) the upper is closer eventually. When \(\tau=1/2\), the true root is strictly less than the midpoint and the function \(y^e\) is strictly convex for positive \(y\); the lower power is therefore strictly closer. This gives an asymptotic nearest-power formula on every residue class modulo \(B\), and in particular
\[
             \min_{z\in\mathbb Z_{>0}} |P_h(n)-z^e|
                            \gg_{h,e} n^{h-m-s}.
\]
It is not a claim about an arbitrary prime-power divisor of \(P_h(n)\).

### Upward height range by direct size

For a deterministic smooth co-divisor \(A_n\asymp n^{eA_0}\) of the preceding type, the same one-sided window also excludes actual owners pointwise at larger heights whenever \(p^e>bA_n\) and \(\omega(X)p^{e-1}+1<bA_n\). Indeed the residual equation would require \(p^e\mid bA_n-d\) with \(0<bA_n-d<p^e\), impossible. For instance for fixed rational-center menu and \(\omega(X)=(\log X)^{-2}\), this supplies the interval from a sufficiently large fixed multiple of \(X^{A_0}\) through \(X^{e A_0/(e-1)-\epsilon}\) (any fixed positive \(\epsilon\) with the interval nonempty). Combined with the near-degree theorem, finitely many such deterministic co-divisors can thus furnish a screen at every prime height in a bounded polynomial range. Which screen applies depends on the height, and the residue still has to lie in its specified rational window. In particular this does not imply that every actual owner meets a screen.

## 5. Growing product length: uniform exclusion of rational resonances

The rational-resonance part has a superpolynomial-height version without invoking a growing-degree exponential-sum estimate. Fix \(e\ge2\) and \(b\ge1\), and allow \(h=em\) to grow subject to
\[
                 e\le h\le \frac{e\log n}{8\log\log n}.
\]
Let \(T_h\) be the polynomial part of \(P_h(x)^{1/e}\). Its coefficients have common denominator dividing \(D_h=e^m m!\): expand \(x^m(1+S(x^{-1}))^{1/e}\), with \(S\) integral and constant term zero, and note that \(\binom{1/e}{j}\) has denominator dividing \(e^j j!\) for \(j\le m\). For a quantitative tail bound, use the exterior analytic branch and Cauchy's coefficient estimate on \(|x|=2h\). Its magnitude is at most \((3h)^m\); hence, for \(n\ge4h\),
\[
 0<T_h(n)-P_h(n)^{1/e}
          \le (3h)^m\frac{2h/n}{1-2h/n}.
\]
The strict positivity follows from the negative centered Laurent coefficients proved above, whose series converges throughout the relevant real exterior domain. The same polynomial part is preserved under the center translation. Uniformly over this growing range,
\[
 D_h\ll n^{1/8+o(1)},\qquad
 D_h\big(T_h(n)-P_h(n)^{1/e}\big)\ll n^{-3/4+o(1)} .
\]

Consequently, for all sufficiently large \(n\), there are no positive integers \(K,p,d\) with \(p>n\),
\[
 (b/K)^{1/e}\in\mathbb Q,\quad
             bP_h(n)-Kp^e=d,\qquad 0<d\le n^{-1/2}p^{e-1}+1.
\]
Indeed write \((b/K)^{1/e}=u/v\) reduced, so \(u^e\mid b,\ v^e\mid K\). The discrepancy between the actual integer \(p\) and \((u/v)T_h(n)\), multiplied by \(D_h v\), is at most
\[
 O\left(D_h(n^{-1/2}+1/p^{e-1})+
              D_h u\,|T_h(n)-P_h(n)^{1/e}|\right)=o(1).
\]
Both quantities become integral after multiplication by \(D_h v\); hence they are equal. But then \(d=b(P_h(n)-T_h(n)^e)<0\), a contradiction.

Via the exact low-residue identity in Section 2 this rules out the specified one-sided windows at actual owners with a rational \(e\)-th-root quotient even for growing \(h\). For example the matched prime scale \(p\asymp n^{h/e}\) can reach \(\exp(\Theta((\log n)^2/\log\log n))\). No analogous growing-degree uniform discrepancy is claimed for irrational quotient labels.

## 6. Joint common-modulus and row-adaptive windows

There is a complementary elementary improvement for simultaneous menus. In the smooth co-divisor construction of Section 3 (or \(A_n=P_h(n)\) with no blocks), fix an actual prime \(p\) in the indicated band \(X^{A_0-\delta}\le p\le C X^{A_0}\). Suppose the normalized row-adaptive residue \(r/L_n\) belongs to an interval of width \(X^{-1-\epsilon}\), whose center is fixed throughout each block for this particular prime. Centers may vary freely with the prime and the block. There are at most \(O(X^{e\delta+\rho})\) possible rows for this \(p\), where \(\rho=0\) in the fixed-product construction.

Indeed \(r/L_n=\{A_n/p^e\}+s/(L_n p^e)\). On a block the increasing polynomial \(A_n\) has consecutive increments \(\asymp X^{eA_0-1}\). For each quotient \(K=\lfloor A_n/p^e\rfloor=O(X^{e\delta})\) the specified residue interval restricts \(A_n\) to an interval of width \(O(p^e X^{-1-\epsilon}+1)\), smaller than one such increment. At most one row occurs per quotient per block, and there are \(O(X^\rho)\) blocks (one in the fixed-product case). This argument needs neither Weyl discrepancy nor a restriction to rational centers.

Combine it with an independent common-modulus residue interval menu from [the low cofactor screens](factorial-low-cofactor-residue-profiles.md), Section 7: in a prime band \(P\asymp X^A\), \(S\le X^\eta\) common-modulus intervals of width \(P^{-\nu}\) with \(e+1\le\nu\le2e\) and \(L\ge P^e\) give at most \(O_\epsilon(SP^{e-\nu/2+\epsilon})\) candidate primes. Imposing also the row-adaptive interval yields at most
\[
                 O_\epsilon(X^{\eta+e\delta+\rho}P^{e-\nu/2+\epsilon})
\]
actual rows. At depth two the sharper square-denominator cluster theorem there gives \(P^{(2/5)(4-\nu)+\epsilon}\) instead. In particular the joint condition is excluded on density-one rows when \(\eta+e\delta+\rho+A(e-\nu/2)<1\) (replace the final exponent by \((2A/5)(4-\nu)\) at depth two). The row-adaptive interval \(X^{-1-\epsilon}\) can be substantially wider than the single-window threshold \(1/(p\log^2X)\) when the owner is superlinear. Neither of the two digit conditions alone is asserted to hold for a generic owner.
