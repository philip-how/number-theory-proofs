# Full 2e+2 slope for moving subheight rational residues at fixed depth

28 December 2026. Independently checked AI-assisted research. Exact asymptotic extension of prior fixed-depth full-slope results. For fixed integers e≥2,a≥1,b≥2, allow signed r≠0 and s≥1 varying with m, with log(|r|s)=o(m). For positive actual D,k,m,n satisfying sD=k b^m+r and D^e | b^n+εa>0 (fixed sign ε or either sign by subsequence), prove liminf n/m≥2e+2. No claim of moving depth, arbitrary residues, unrestricted square owners or fixed-shift infinitude.

Use X=b^m, T=κX, κ=k/r, Q0=ε r^e Q/(a s^e), Q=(b^n+εa)/D^e, with exact identity (1+T)^e Q0=1+ε b^n/a. We use X^o notation for any positive factor X^{o(1)}, uniformly along the considered moving sequence. Every fixed power of |r|s is X^o. A fixed rational lattice from the fixed-parameter proofs becomes a lattice (1/C_m)Z with explicit positive integer C_m≤X^o (fixed-degree clearing), and any nonzero member has absolute value≥X^{-o(1)}. The same convention applies to inequalities with denominator/modulus k or b^h. There is no claim of an absolute fixed lattice in this moving scope.

## 1. Earlier partition and approximate Padé admission

The [earlier inverse-carry and Padé moving-subheight theorem](shifted-power-higher-depth-pade-double-slope.md) gives n≥(2e+1−o(1))m, partition j in fixed finite set, B=(Q0−R_j(T))/X^j in subheight lattice, |Q0|≥X^{j−o}, N=b^n+εa≥k^e X^{e+j−o}, and if j<J, k≥X^{1/j−o} (j=1 gives k≥X^{1−o} as maximal partition). More explicitly the partition λ may be X^{-o(1)}: carry denominator bounded by a s^e |r|^{J+e}, coefficient factors fixed degree; all initial nonzero exception polynomials S_j have leading nonzero integer coefficient, subheight lower coefficients and evaluation gcd/support bounds X^o, so proofs hold unchanged asymptotically.

One can admit a final diagonal or off-diagonal Padé step whose required n≥(j+u+v+1)m has a deficit o(m). Indeed, exact carry
 (VB−κ^j U)(1+T)^e=V ε b^n/(a X^j)+κ^j[−VP_j−U(1+T)^e]
has bracket divisible by T^{u+v+1}. Divide by X^{u+v+1}. The first term contributes only extra denominator b^max(0,(j+u+v+1)m−n)≤X^o. The other denominators are fixed powers of r,s times previous lattice denominators, so all X^o. At ℓ|b, 1+T is a unit for large m, since v_ℓ(r)=o(m). Hence the resulting quotient lies in a subheight rational lattice. Its nonzero proof is unchanged: cleared integer U_*,V_* fixed degree, coefficients/resultant and V_*(0)≤X^o. If VB=κ^jU, V_*(kX) divides a subheight integer times k^j U_*(kX); gcd with U_* bounded by resultant and gcd with k by V_*(0), hence |V_*(kX)|≤X^o, contradiction to its nonzero integer leading coefficient and subheight lower coefficients at kX≥X. Thus the nonzero carry alternatives retain all fixed exponents with o(1) losses.

Suppose n≤(2e+2−δ)m infinitely often for fixed δ>0. The following proofs give contradictions in each branch.

## 2. j=1 and j≥3

For j=1, k≥X^{1−o}, Q0=1+B X, with B=−eκ+A X, A in subheight lattice second inverse carry (n≥2m holds). Set α=A/e. Then κ=αX−B/e and exact
 (1−B X/e+αX²)^e(1+BX)=1+W X^(2e+1), W=ε b^(n−(2e+1)m)/a.
Here B=O(X^(1−δ+o)) from N upper and partition. B nonzero by inverse carry; α≥X^{−o} in magnitude from κ≥X^{1−o} and B=o(κ). With same signed size comparison of actual product, |α|^e|B|≤X^(1−δ+o), since 1−BX/e+αX²∼αX², 1+BX∼BX, and right side ~W X^(2e+1). Therefore |αB|≤X^(1−δ+o), using |α|,|B|≥X^{-o}. Exact low coefficients C2=eα−(e+1)B²/(2e), C3=B(α+(e²−1)B²/(3e²)). As in fixed proof, L=C2/X in subheight lattice and L+((2e+1)/3)αB in (X/X^o)Z: potential h=n−(2e+1)m negative by o(m) merely enlarges denominators subheight (higher power X^(2e+1) still supplies the divisibility). Magnitude ≤X^(1−δ+o) plus smaller terms, hence equality zero. But |L|/|αB|≪1/(X |B|)+|B|/(X |α|)=o1. Contradiction.

For 3≤j≤e, use earlier off-diagonal pair u=e−j+1,v=e−j+2, required j+u+v+1=2e−j+4≤2e+1, admitted with approximate rule above. The two size exponents are 2e+1+(e+j−1)/(e+1)>2e+2 and 2e+3−2/j>2e+2, with fixed positive margins. For j=e+1 use u=0,v=1, also admission≤2e+1, both exponents >2e+2. j≥e+2 and endpoint j=J already strictly exceed 2e+2 by partition. Hence only j=2 remains.

## 3. j=2 maximal diagonal: restoring positive h and the needed q lower bound

Take l=e−1, [l/l] Padé as earlier, with approximate admission j+2l+1=2e+1. Nonzero carry alternatives force k≥X^{e/(e+1)−o}, because the other branch exponent 2e+5/2−o exceeds our N upper. Partition gives k≤X^{1−δ/e+o}; also B≤X^{e−δ+o}/k^e, so B/κ²=o1. All diagonal M_t exact identities now hold with subheight lattice:
 d M_t=W X^{2(l−t)}V_t(T)+κ^(2t+3) C_t(T), d=(1+T)^e, h=n−(2e+1)m, W=ε b^h/a.
M_l=M∼−u_l κ^(e+1)/X^e, and each M_t∼−u_t κ^(2+t)/X^(t+1), since κ≥X^{e/(e+1)−o} and B/κ²=o. Here C_l is fixed nonzero constant.

Reducing maximal identity modulo k (clear current lattice denominators) gives M−W∈(k/X^o)Z. This is nonzero even before establishing h positive. If M=W, then W[D_0(T)−V_l(T)]=C_l κ^(2e+1). As earlier D_0−V_l=T^t S(T) with 1≤t≤e−1 and fixed nonconstant S with S(0)≠0. Clear denominator r powers; W may have denominator a b^max(0,−h)≤X^o, since h≥−o(m). Rearranged equality forces cleared integer S_*(kX) to divide an integer bounded by X^o times k^N (N fixed). Its gcd with k divides subheight nonzero S_*(0), giving |S_*(kX)|≤X^o, contradiction to fixed positive degree and subheight coefficients. Hence |M−W|≥k/X^o. But |M|≪X^o k^(e+1)/X^e=o(k/X^o) because k≤X^(1−δ/e+o). Therefore |W|≥k/X^o; in particular h≥(e/(e+1)−o)m>0. Thus all final diagonal admissions are now exact n≥(2e+1)m if desired. Also q=(W−M)/k lies in subheight lattice, |q|≍|W|/k (uniform asymptotic since M=o(W)), |q|≥X^{-o}. This restores precisely the branch C conditions needed below with subheight losses instead of fixed constants.

## 4. Full slope for every e≥3 by uniform mixed W congruence

Set t=l−2=e−3, use the [uniform fixed-depth proof](shifted-power-uniform-full-depth-pade-slope.md). Choose fixed rational λ,μ so λ c_t c_l+μ c_(l−1)^2=0 with λ+μ≠0 (the residual ratios established there are strictly unequal for all fixed e≥3). Put P=λM_t M_l+μ M_(l−1)^2−(λ+μ)W M_t. In d²P the W² terms share X⁴ and constant sum zero (factor T), mixed terms contain Wκ, pure C terms contain κ^(4l+2) and polynomial constant zero (factor T). Since X divisible b^h, exact d²P∈(k b^h/C_m)Z with C_m≤X^o. Transfer d²: at primes dividing b, d unit for large m, and at primes not dividing b with v_p(k)>v_p(r), d unit; elsewhere loss in k valuations bounded in total by |r| and the subheight denominator of P. Thus P∈(k b^h/C'_m)Z, C'_m≤X^o, product modulus even when k,b overlap.

Arch ratio quadratic terms to W M_t is O(|κ|^(l+2)/(|W| X^(l+1)))≤X^o(k/X)^(l+1)=o1, since W≥k/X^o and k/X power-small. So P∼−(λ+μ) W M_t nonzero, |P|≪X^o |W| k^l/X^(l−1); lattice gives |P|≥k|W|/X^o. Thus k≥X^(1−o), contradiction.

## 5. Full slope e=2 by residual method

The [exact full depth-two identities](shifted-power-depth-two-full-slope.md) are unchanged:
 dB=WX³+κ²(3+2T), M0=(B−3κ²)/X,
 M=(κ³+5κB)/(4X²)+M0/X²,
 D_*=M0²−64κ M, R=D_*/W, H=rqR+28M,
 E=(−51κB+B²/κ−36M0)/X²,
 H=28M²/W+(1−M/W)E.
The W-only congruence for R uses pure C cancellation, d unit at primes dividing b, and subheight lattice => R in (1/X^o)Z. B∼WX/κ², M0∼−3κ²/X, M∼κ³/(4X²), E∼−51κB/X²; first asymptotic follows κ³/(|W|X²)≤X^o(k/X)^2=o1, others from B/κ²=o. D_*∼−7κ⁴/X² nonzero so |W|≤X^o k⁴/X² and |q|≤X^o |W|^(3/4)/X^(1/2). Ratio |M²/W|/|E|≍|κ|^7/(|W|²X³)≥X^{-o}X^(1/2)/|W|^(1/4)→∞. Thus H∼28M²/W≠0. H itself lies in subheight lattice, yielding |M²/W|≥X^{-o} and |q|≤X^o |W|^(5/6)/X^(2/3).

Set J=HW−28M²=(W−M)E and L=JX+51rqW−24rqM. These lie in subheight lattices. Exact L=rq G/X with
 G=−51(κ²B−WX−2κ³/X)+B²−66κB/X−24M0/X,
 d(κ²B−WX−2κ³/X)=−WX(1+2T)−κ⁴−2κ³/X.
Thus G=B²+O(|W|/|κ|+κ²/X²+|κB|/X+|M0|/X)∼B²≠0, since B∼WX/κ², |W|≥k/X^o, κ/X power-small. Hence L nonzero. But |L|≍|r q| B²/X≪X^o |q|⁵ X/|W|²≪X^o |W|^(13/6)/X^(7/3)≤X^(−1/6+o), violating its subheight lattice lower bound. Contradiction.

This proves full limiting slope 2e+2 for moving subheight rational residues at every fixed e≥2. All denominator losses are fixed powers of |r|s times possible b^o(m); strict exponent margins in the contradiction absorb them. The fixed-parameter additive Subspace theorem is not needed for this moving asymptotic admission. No uniform moving-depth theorem or additive gap is asserted.
