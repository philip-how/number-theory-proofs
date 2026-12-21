# Fundamental Pell unit for actual shifted factorial rows
Fix a positive squarefree integer c (in particular c=1,2,3), N=n!/c, S=N+1, n large. Write N=dU² and S=DR² with d,D squarefree, gcd(d,D)=1. Δ=dD>1 (d large). The integer solution (X,Y)=(2N+1,2UR) satisfies X²−ΔY²=1, and epsilon=X+Y√Δ=2N+1+2√(N(N+1)). We prove that if S is nonsquare, epsilon is the fundamental positive integer Pell unit for all sufficiently large n. Independent AI audits passed. This does not imply S squarefree or exclude its individual p² divisors, and Erdős #1102 remains open.

## Parity-weighted prime mass in factorial (known input)
Claim:
 Σ_{p|d} v_p(N) log p = (1/2+o(1)) log N.
Here d=sfk(n!/c), fixed c harmless (p>c in ranges). This is the modulus-2 case of Ma Yicen's [Theorem 1.1, arXiv:2609.37460 (27 September 2026)](https://arxiv.org/abs/2609.37460), which proves the qualitative Berend–Harmse Conjecture 5.1 for all fixed residue classes and fixed power bands. We retain the independently derived alternative proof below, without claiming novelty for this asymptotic. The broader signed Pell classification and field-separation application are in the [companion note](factorial-valuation-mass-pell-primitivity.md); the additional contribution here is the exact local regulator and order class-number diagnostic.

Fix 0<δ<1/4. On each dyadic interval [P,2P] (and any subinterval I) contained in n^δ≤P≤2P≤2n^{1−δ}, take J=ceil(2/δ), so Legendre v_p(n!)=Σ_{j=1}^J floor(n/p^j). Omit any term with n/P^j<1/2 so floor=0 throughout; others have normalized scale ≥1/2. First always retained. Let σ(x)=(−1)^floor x, period2 antiperiodic σ(x+1)=−σ(x). Smooth by period2 convolution with compact smooth mollifier width β>0 fixed. Smoothed phase stays modulus≤1, agrees off β of integer crossings, and anti-periodicity persists, hence Fourier modes k in e(kx/2) are exclusively odd (including no k=0). Truncate at T=T(β,δ) fixed with uniform tail arbitrarily small, preserving no even modes. Boundary set for retained n/t^j on t∈[P,2P] within β of integers has measure O_δ(βP) by monotone change of variable: derivative ≍_δ n/P^{j+1}, crossing count O(n/P^j+1), normalized n/P^j≥1/2. Smooth periodic boundary majorants and single-phase [MRSTT estimate (arXiv:2106.03335 Prop1.12/printed Prop1.13)](https://arxiv.org/abs/2106.03335) apply coefficients bounded by O(T n)≤P^{O_δ(1)}; give boundary primes O_δ(βP/logP)+o(P/logP) uniformly. Omitted phases have floor0 exactly, not an artificial boundary at zero.

Every product Fourier mode is e(g(p)), g(t)=Σ retained k_j n/(2t^j), |k_j|≤T odd and in particular first k_1 odd nonzero. On scale t∼P, normalized first coefficient F=|k1|n/(2P) is ≥c n^δ and ≤P^{O_δ(1)}. Higher-phase contribution to any fixed-order normalized derivative is O_{δ,T}(1/P) of first (higher j coefficients ratio n/P^j vs n/P). Thus on all subintervals, normalized derivatives comparable to F with constants depending δ,T and derivative order, no cancellation. Required orders bounded O_δ(1). Use MRSTT Lemma4.1 and fifth-derivative bound (their Prop4.2 proof) to get power saving for integer sums: if inner scale M≥P^{1/3}/O(1), normalized F'≥n^{δ/2}/C and ≤M^{O_δ(1)}, derivative conditions (4.2) fixed α and (4.3) O(1/logM), high F'≥M^4 gives M^{1−c_δ}; lower F' gives α^{O(1)}(F'/M^5+1/F')^c M log M≤M n^{-c_δ}.

For prime sums, use Vaughan decomposition MRSTT §4 pp.21–23, U=V=P^{1/3}, O(log^{O(1)}P) Type I and II pieces with coefficients O(logP). Type I inner scale M≥P^{1/3}/O(1), normalized F'≍F, first derivative component dominates as above. Type II Cauchy in one variable; for paired other l,l'∼L, difference coefficients k_j n( l^{-j}−l'^{-j})/2. First normalized magnitude ≍F |l−l'|/L, higher j relative O_{δ,T}(1/P^{j−1}) by mean value derivative of l^{-j}. Discard diagonal and near |l−l'|≤L n^{-δ/2} (weighted pair fraction O(n^{-δ/2}+1/L) with log factors); far F'≥c n^{δ/2}, first dominates all required derivatives. Apply same integer estimates to intersections of m intervals. Cauchy root and log factors preserve power saving. Thus uniformly |Σ_{p∈I} e(g(p))|≪P n^{-c_δ,T}. This is direct specialization of MRSTT proof, no new reciprocal phase theorem needed. Alternatively their bounded-number phase extension with fixed J applies.

Consequently Σ_{p∈I} (−1)^(v_p(n!))=O_δ(βP/logP)+uniform Fourier tail +o_δ,β(P/logP). Let tail→0 and β→0 after n→∞, giving uniform o_δ(P/logP). Partial summation with log p/p gives weighted parity o_δ(1) per dyadic; O(log n) intervals give o_δ(log n). PNT/Mertens total Σ_{n^δ≤p≤n^{1−δ}}logp/p=(1−2δ)log n+O(1). Replacing v_p by n/p costs Σ_p O((n/p²+log n/log p)log p)=O_δ(n^{1−δ}polylog n)=o(nlogn) in this range. Therefore odd exponent mass on polynomial middle equals (1/2)(1−2δ)nlog n+o_δ(nlogn). Total middle mass (1−2δ)nlogn+o; all outside contribute at most 2δ nlogn+o since logN∼nlogn. Let δ→0 after n→∞ to prove claimed half asymptotic. c fixed affects no middle primes.

## Pell fundamental theorem
Let epsilon=eta^h, eta fundamental integer positive norm1 Pell unit, h≥1. Suppose odd prime q divides h; write epsilon=z^q where z=eta^(h/q)=x0+y0√Δ>1. Chebyshev T_q gives X=T_q(x0). Since q odd, T_q modulo2 has parity x0 (odd polynomial with T_q(1)=1), hence x0 odd. Set N0=(x0−1)/2 positive integer. The identity
 T_q(x)−1=(x−1)A_q(x)^2,
 A_q(x)=1+2Σ_{j=1}^{(q−1)/2}T_j(x)
follows from (z^{q/2}−z^{-q/2})/(z^{1/2}−z^{-1/2})=Σ_{j=−(q−1)/2}^{(q−1)/2}z^j, squaring. A_q is integer polynomial, A_q(1)=q. Thus N=N0 A_q(x0)^2. Every prime ℓ|d divides N0 (odd exponent in N, square factor cannot supply odd), hence x0≡1 modℓ (incl ℓ=2 if relevant). Consequently A_q(x0)≡q modℓ, so no ℓ|d divides A except possibly q. Therefore
 log A² ≤ log N − Σ_{ℓ|d,ℓ≠q} v_ℓ(N)logℓ
 = (1/2+o)logN + O(n),
because v_q(N) logq≤n logq/(q−1)≤O(n) uniformly q (normalizing c only subtracts). But z=epsilon^(1/q), epsilon<4(N+1), and x0=(z+z^-1)/2≤z. Hence log N0≤(1/q)log(4(N+1)) and log A²=logN−log N0≥(1−1/q)logN−O(1)≥(2/3)logN−O1. Contradiction for all sufficiently large n uniformly q. Thus h is power of2. If h even, X=T_2(x')=2 x'^2−1=2N+1, where x' from eta^(h/2); hence S=N+1=x'^2. So for nonsquare S, h=1 proved.

Extra edge: if h≥8 is divisible8, set t=h/2≥4, N=T_t(x0)^2−1=(x0²−1) U_{t−1}(x0)^2, with x0 fundamental unit x-coordinate and Chebyshev U. For ℓ|d divide x0²−1 so x0≡±1 modℓ, U_{t−1}(±1)=(±1)^{t−1}t, t power2. All odd ℓ|d therefore excluded from square multiplier, same upper half mass, while log(x0²−1)≤(2/h)log(4S)+O1≤(1/4)logN+O1, multiplier ≥3/4 mass, contradiction. Thus even-index cases h∈{2,4} remain (both S square anyway). No claim to exclude Brocard-type S square.

## Extension to the full ring of integers

The same conclusion holds in the maximal real quadratic order, not just the integer-coordinate Pell subgroup. Let its least positive norm-one unit be \(\eta\) and write \(\epsilon=\eta^h\). In the odd-prime-index argument above, the base unit \(z=x_0+y_0\sqrt\Delta\) now may have half-integral rather than integral coordinates. If its trace \(a=2x_0\) is even, its coordinates are integral and the previous argument applies. Otherwise its Lucas traces \(z^k+z^{-k}\) modulo 2 have period \((0,1,1)\) (initial traces 2 and the odd integer \(a\), recurrence with multiplier \(a\) and subtraction of the preceding trace). An odd prime power step \(z^q=\epsilon\) of even trace is then possible only for \(q=3\), and
\[
 2X=a^3-3a,\qquad N=(a-2)\big((a+1)/2\big)^2.
\]
Here \(a\ge3\) is odd, and \(\gcd(a-2,(a+1)/2)\mid3\). The same parity-mass upper bound for the square multiplier applies, but \(a-2\le z=\epsilon^{1/3}\) gives the lower bound \((2/3)\log N-O(1)\), a contradiction. Thus there is no odd prime index factor even in the maximal order. If \(h\) is even, \(\epsilon=z^2\) for a norm-one unit; its trace equals \(a^2-2\), so the trace \(2X\) being even forces \(a\) even, and the integer Pell argument gives \(S\) square. For nonsquare \(S\), therefore, \(h=1\) in the maximal order as well.

In this nonsquare case a positive norm-minus-one unit cannot exist in the maximal order: its least such unit would square to the least norm-one unit \(\epsilon\). Writing its trace as \(a\), the trace of its square is \(a^2+2\), so \(a=2x_0\) would be even and \(X=2x_0^2+1\), forcing \(N\) itself to be a square. But \(d>1\) for large \(n\) by Bertrand's postulate (a prime in \((n/2,n]\) has exact valuation one in \(n!\) and does not divide the fixed \(c\)). Consequently \(\epsilon\) is the least positive unit greater than 1 even allowing either norm in the full real quadratic integer ring.

## Regulator stabilization equivalence for ordinary owner (new exact consequence)
Assume S nonsquare so epsilon fundamental. Let p>n ordinary prime divisor of S, e=v_p(S)≥1. Then p odd and >3, p∤dU, v_p(D)=e mod2, v_p(R)=floor(e/2). Thus x=2N+1≡−1 modp, v_p(x+1)=e, and v_p(y√Δ)= floor(e/2)+(e mod2)/2=e/2 in a p-adic quadratic extension (if Δ local square choose either root; valuations identical). Since epsilon=x+y√Δ, v_p(−epsilon−1)=e/2≥1/2>1/(p−1), the logarithm and LTE in finite p-adic extension apply: v((−epsilon)^{2k}−1)=e/2+v_p(k) for each k≥1 (p odd so v_p(2k)=v_p(k)). Then y_k coefficient of √Δ in epsilon^k satisfies
 v_p(y_k)=v_p((epsilon^k−epsilon^{−k})/(2√Δ))=floor(e/2)+v_p(k).
Use ε^k−ε^−k=ε^−k(ε^{2k}−1), unit factor. Standard p-adic LTE proof from binomial: v(u−1)>1/(p−1) gives v(u^p−1)=1+v(u−1), coprime k preserves valuation, then induction. No global shifted-power analysis involved.

Set R_a=Z+p^a Z√Δ, suborder of R_0=Z[√Δ]. Positive norm-one integer units of R_0 generated by epsilon. A positive norm-one ε^k lies in R_a iff p^a divides y_k; inverse stays there by conjugation, hence unit. Therefore exact subgroup index
 [R_0^{×,+,N=1}:R_a^{×,+,N=1}]=p^{max(0,a−floor(e/2))}.
At a=1, square owner e≥2 iff the fundamental integer Pell unit already belongs to index-p suborder (regulator index1), whereas ordinary-only e=1 yields index p. This is a new equivalent form of square-depth condition, not a contradiction. For real order conductors involving U, epsilon's coefficient 2UR ensures belonging to Z+U√Δ Z, so fundamental integer regulator remains unchanged under that conductor, and under p if p|R; no argument currently forces stabilization to fail.



## An exact order class-number diagnostic

The full-maximal-order result and the local regulator formula give an equivalent condition for square ownership in terms of ordinary Picard class numbers. Let \(K=\mathbb Q(\sqrt\Delta)\), \(f=2U\), and \(\mathcal O_f=\mathbb Z+f\mathcal O_K\). The full unit generator \(\epsilon\) belongs to \(\mathcal O_f\) since its \(\sqrt\Delta\)-coefficient is \(2UR\), so its unit index in \(\mathcal O_K\) is one. For \(p^e\Vert S\), \(p>n\) and \(p\nmid f\); for \(a\ge1\),
\[
 [\mathcal O_f^\times:\mathcal O_{fp^a}^\times]
   =p^{\max(0,a-\lfloor e/2\rfloor)} .
\]
Indeed, all positive norm-one units of the full order belong to \(\mathcal O_f\), and the sole additional membership condition in \(\mathcal O_{fp^a}\) is divisibility of the integer \(\sqrt\Delta\)-coefficient by \(p^a\). The index is then the one computed above; the possible sign of a unit does not change it.

The classical quadratic order class-number formula (for example, the [real-order formula in *Cyclic subgroups of ideal class groups in real quadratic orders*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/DF4BDA3D58001B10F811ED8E4ECCA069/S0017089599970799a.pdf/div-class-title-cyclic-subgroups-of-ideal-class-groups-in-real-quadratic-orders-div.pdf)) consequently gives
\[
 \frac{h(\mathcal O_{fp^a})}{h(\mathcal O_f)}
 =p^{\min(a,\lfloor e/2\rfloor)}\left(1-\frac{\chi_K(p)}p\right),
\]
where \(\chi_K\) is the fundamental quadratic character. If \(e\) is odd then \(p\mid\Delta\) and \(\chi_K(p)=0\). If \(e=1\) the ratio is one for every \(a\); if \(e\ge2\) it already exceeds one at \(a=1\) and stabilizes at \(a=\lfloor e/2\rfloor\).

Taking all primes dividing \(S=DR^2\) at once, the unit indices multiply (the conductor-power membership conditions are simultaneous independent divisibilities on the exponent of the same generator). This yields
\[
 \frac{h(\mathcal O_{fS})}{h(\mathcal O_f)}
   =R\prod_{p\mid S}\left(1-\frac{\chi_K(p)}{p}\right).
\]
Thus, in the nonsquare case under the fundamental-unit theorem, the class-number ratio is exactly one if and only if \(S\) is squarefree: odd-exponent primes have Euler factor one, and every repeated prime makes a local ratio greater than one. This is an exact alternative formulation of squarefree status, not a proof that the class numbers stabilize.
