# Effective full slope with logarithmic parameter loss, fixed depth

*AI-assisted proof note. Unconditional quantitative extension of the [full 2e+2 moving-subheight theorem](shifted-power-moving-subheight-full-depth-slope.md).* For every fixed integer e≥2 there exists an effectively computable constant C_e such that, for arbitrary integers b≥2,a≥1,s≥1,r≠0, sign ε=±1, and positive integers D,k,m,n satisfying
 sD=k b^m+r,    D^e | b^n+εa>0,
one has
                 b^n ≥ b^((2e+2)m)/(2a|r|s)^(C_e).
Equivalently n≥(2e+2)m−C_e log_b(2a|r|s). Thus for height a|r|s≤X^η, X=b^m, slope at least 2e+2−C_e η−O_e(1/log X); the constant is effective, not optimized. In particular fixed parameters give an effective additive-constant bound, with no Subspace theorem or Roth needed. No claim for unrestricted residues or moving e.

## 1. Quantitative bookkeeping and elementary admission

Put X=b^m, H=2a|r|s≥2, κ=k/r, T=κX, Q=(b^n+εa)/D^e, and Q0=ε r^e Q/(a s^e). Then (1+T)^e Q0=1+ε b^n/a. Write H^O(1) for H raised to a positive effectively computable exponent depending only on e. Each occurrence may enlarge the exponent, but there are only finitely many fixed-degree polynomial operations and inequalities, all independent of the parameter K below. Fixed rational constants depending on e are absorbed since H≥2. A “bounded lattice” here means (1/C)Z with positive integer C≤H^O(1); its nonzero elements have magnitude≥H^−O(1). The same notation applies to carries with modulus k, X^j, or b^h instead of 1.

Suppose for contradiction b^n<X^(2e+2) H^(−K), where K is a sufficiently large effectively chosen constant depending only on e. Then X>H^(K/(2e+2)) because b^n≥1. Thus any fixed H^O(1) loss is dominated by a sufficiently small fixed positive power of X by increasing K. We always choose K after the finite list of exponents. In particular |r|≪X, D≫kX/s, and positivity and D^e≤b^n+εa imply n≥m, b^n≫a, and N=b^n+εa comparable to b^n. This handles small m/large parameters automatically: if X≤H^(K/(2e+2)), the desired inequality is trivial.

All inverse carry arguments of the [elementary 2e+1 theorem](shifted-power-higher-depth-pade-double-slope.md) have overhead H^O(1). To see this with arbitrary base, define bad primes ℓ|b by vℓ(X)≤C'_e(vℓ(a|r|s)+vℓ(C'_e!)), with fixed C'_e large enough for the finite degrees/clearing constants. Then X_bad=∏bad ℓ^vℓ(X)≤H^O(1). At good primes, vℓ(T)>0, T=kX/r; all cleared inverse exception polynomial constant-term valuations are exact. If an inverse carry vanishes, r^(j+e−1)b^n=ε a(kX)^j S_j(kX) with fixed-degree integer polynomial S_j, coefficients H^O(1), nonzero constant and leading. Primes outside b in S_j have valuations bounded by fixed exponent of r, primes good in b by S_j(0), and bad prime valuations by r powers plus vℓ(b^n)≤(2e+2)vℓ(X). Thus |S_j(kX)|≤H^O(1), impossible since its positive degree and nonzero integer leading coefficient give growth ≫X^degree once X>H^large. For carries modulo X^j, ignore bad factors by extra denominator X_bad^j≤H^O(1). Good-prime exact congruences and rational parameter clearing give the bounded lattice.

Choose fixed J>e+3 and λ=H^−A_e sufficiently small as in inverse partition. Then j maximal with j=1 or k^(j−1)≤λX. The nonzero inverse carry and |R_j(T)|≤X^j/(4C) yield
  |Q0|≥X^j/H^O(1),   N≥k^e X^(e+j)/H^O(1),
  k≥X^(1/j)/H^O(1) when j<J,
  |B|≪H^O(1)|Q0|/X^j.
Induction admission n≥jm holds since the resulting next slope is e+j−O(log_X H)>j+1 for e≥2. Thus baseline n/m≥e+j+e/j−O_e(log_X H), endpoint j=J stronger.

For fixed Padé pair [u/v], V(0)=1 and coprime U,V, approximate admission deficit (j+u+v+1)m−n≤A log_b H gives rational denominator b^deficit≤H^A; good-prime unit and bad-prime overhead yield quotient carry lattice (X^(u+v+1)/C)Z, C≤H^O(1). Nonzero as before: integer cleared polynomials have coefficients and nonzero resultant bounded H^O(1), V_*(kX) gcd with k bounded by V_*(0), so zero carry would force |V_*(kX)|≤H^O(1), contradiction to growth. All size alternatives of prior diagonal/offdiagonal Padé proofs therefore have the same numerical slope exponents with losses O_e(log_X H). In diagonal finite bootstrap l=1,…,e−j the strict positive admission margins ensure exact admission once X>H^large. Hence the [elementary 2e+1 lower bound](shifted-power-higher-depth-pade-double-slope.md) becomes
                 b^n ≥ X^(2e+1)/H^O(1).
No additive irrational-approximation step is needed: this admits every final carry whose required exponent ≤2e+1 with deficit O_e(log_b H), as explicitly handled above.

For 3≤j≤e the off-diagonal choice u=e−j+1,v=e−j+2 gives exponents 2e+1+(e+j−1)/(e+1) and 2e+3−2/j, both >2e+2. Both strict margins absorb H^O(1). The j=e+1 pair u=0,v=1 likewise gives both >2e+2. For j≥e+2 baseline exceeds 2e+2 (endpoint j=J automatic). Hence these branches contradict the target for sufficiently large K. Only j=1 and j=2 remain.

## 2. j=1 exact low carry

Here k≥X/H^O(1), Q0=1+BX and B=−eκ+AX with A,B bounded lattices. From N upper and k bound,
 |B|≪H^(−K+O(1)) X.
Set α=A/e, so κ=αX−B/e. Then |α|≥H^−O(1), B nonzero and likewise |B|≥H^−O(1), and the exact normalized equation
 (1−BX/e+αX²)^e(1+BX)=1+W X^(2e+1)
gives |α|^e|B|≪H^(−K+O(1)) X: both factors are comparable in magnitude to αX² and BX respectively, since K large, and |Q0|(1+T)^e comparable to b^n/a. In particular |αB|≪H^(−K+O(1))X because |α|≥H^−O(1).

As in [exact low-carry proof](shifted-power-uniform-full-depth-pade-slope.md), C2=eα−c2 B², c2=(e+1)/(2e), C3=B(α+c3 B²), c3=(e²−1)/(3e²). Set L=C2/X. Then L lies in bounded lattice and
 L+((2e+1)/3)αB ∈ (X/C)Z, C≤H^O(1).
Indeed dividing polynomial identity by X² then comparing modulo X² gives L and L+C3 congruence; substitute C2 to remove B². The possibly negative h=n−(2e+1)m has b^(-h)≤H^O(1) by earlier effective lower bound, so RHS denominator is absorbed. The left magnitude is ≤H^(−K+O(1))X: α≤X^(1/e) H^(−K/e+O(1)) from product bound, and B²/X even smaller (any 1/e loss in K is absorbed by choosing K larger; equivalently state magnitude ≤H^(−K/e+O(1))X). Thus exact zero for K≫e. But |L|/|αB|≪H^O(1)/X+H^(−K+O(1)), arbitrarily small as K grows. Contradiction.

## 3. Maximal j=2 branch and positive h

Take l=e−1, maximal diagonal. Approximate admission just proved yields all M_t=(V_t B−κ²U_t)/X^(2t+1), 0≤t≤l, in bounded lattices, exact identity
 d M_t = W X^(2(l−t))V_t(T)+κ^(2t+3) C_t(T),  d=(1+T)^e,
 h=n−(2e+1)m, W=ε b^h/a.
First maximal alternative gives k≥X^(e/(e+1))/H^O(1); second would give slope ≥2e+5/2−O_e(log_X H), impossible for large K. Partition upper gives
 k≤X H^(−K/e+O(1)), |B|≤H^(−K+O(1)) X^e/k^e.
Thus B/κ²≪H^(−K+O(1))X^(−e/(e+1)) is small and |T| large. For each fixed t, the exact polynomials yield
 M_t=−u_t κ^(t+2)/X^(t+1) (1+O_e(|B|/κ²+1/|T|)),
where u_t leading nonzero. This is a quantitative relative asymptotic, not a variable-dependent uncontrolled constant.

Reducing maximal identity mod k gives M−W∈(k/C)Z (M=M_l), C≤H^O(1). Nonzero even before h positive: if M=W, then W[D_0(T)−V_l(T)]=C_lκ^(2e+1), with D_0−V_l=T^t S(T), S fixed nonconstant, S(0)≠0. Clear denominators, including b^(-h)≤H^O(1). Cleared S_*(kX) divides H^O(1) integer times k^N and gcd with k bounded by S_*(0)≤H^O(1); contradiction to growth under X>H^large. Therefore |M−W|≥k/H^O(1). But |M|≤H^O(1) k^(e+1)/X^e≤k H^(−K+O(1)), smaller than half this lower bound. Consequently |W|≥k/H^O(1), M=o(W) in quantified sense, q=(W−M)/k in bounded lattice with |q| comparable |W|/k and ≥H^−O(1). Also b^h=a|W|≥X^(e/(e+1))/H^O(1)>1, so 0<h<m exactly.

## 4. Uniform mixed W cancellation for e≥3

Use t=l−2 and fixed λ,μ with λ c_t c_l+μ c_(l−1)^2=0 and λ+μ≠0. Define P=λ M_tM_l+μ M_(l−1)^2−(λ+μ)W M_t. The [exact uniform mixed-carry proof](shifted-power-uniform-full-depth-pade-slope.md) shows d²P belongs to k b^h times bounded lattice: pure W² common X⁴ and zero constant; mixed Wκ; pure C factor T from zero constant. Transfer d² to P: for good primes dividing b, d unit, and any prime with v_p(k)>v_p(r) also d unit; otherwise lost k valuations bounded by |r| and lost b^h at bad primes by X_bad. Thus P∈(k b^h/C)Z, C≤H^O(1).

The two quadratic arch terms relative to W M_t are O_e(|κ|^(l+2)/(|W|X^(l+1)))≪H^O(1)(k/X)^(l+1)≪H^(−K(l+1)/e+O(1)), arbitrarily small for K large. Also relative error of each M_t small by §3. Hence P nonzero and |P|≤H^O(1)|W| k^l/X^(l−1), while lattice gives |P|≥k|W|/H^O(1) (a≥1 contributes at worst harmless H factor). Therefore k≥X/H^O(1), contradicting upper k≤X H^(−K/e+O(1)) for sufficiently large K.

## 5. Depth two exact residual

Use [exact full e=2 residual identities](shifted-power-depth-two-full-slope.md):
 dB=WX³+κ²(3+2T), M0=(B−3κ²)/X,
 M=(κ³+5κB)/(4X²)+M0/X²,
 D_*=M0²−64κ M, R=D_*/W, H_carry=rqR+28M,
 E=(−51κB+B²/κ−36M0)/X²,
 H_carry=28M²/W+(1−M/W)E.
Pure-base congruence as before gives R bounded lattice (bad b-prime cost ≤X_bad). Quantified comparabilities B≈W X/κ², M0≈−3κ²/X, M≈κ³/(4X²), E≈−51κB/X² hold with relative errors arbitrarily small by increasing K: first ratio κ³/(|W| X²)≤H^O(1)(k/X)²; B/κ² already tiny; third E ratio same. D_*≈−7κ⁴/X² nonzero, hence |W|≤H^O(1)k⁴/X², |q|≤H^O(1)|W|^(3/4)/X^(1/2).

Ratio |M²/W|/|E|≍|κ|^7/(|W|²X³)≥X^(1/2)/(H^O(1)|W|^(1/4))≫X^(1/4)/H^O(1), arbitrarily large since X>H^(K/6). So H_carry nonzero comparable to M²/W and bounded lattice ⇒ |M²/W|≥H^−O(1), |q|≤H^O(1)|W|^(5/6)/X^(2/3).

Now J=H_carry W−28M², L=JX+51rqW−24rqM have bounded lattices and exact L=rqG/X, where
 G=−51(κ²B−WX−2κ³/X)+B²−66κB/X−24M0/X,
 d(κ²B−WX−2κ³/X)=−WX(1+2T)−κ⁴−2κ³/X.
Thus G=B²+O_e(|W|/|κ|+κ²/X²+|κB|/X+|M0|/X). Errors relative B² are arbitrarily small: B≈WX/κ²≫X/(k H^O(1))≫H^(K/2−O(1)), κ/X tiny, and W/κ relative B² ≍κ³/(W X²) tiny as above. Hence L nonzero and
 |L|≪H^O(1) q^5 X/|W|²≪H^O(1)|W|^(13/6)/X^(7/3)
     ≪ H^(−13K/6+O(1)) X^(−1/6).
This is below H^−O(1), contrary to its bounded lattice.

## Conclusion and effectivity

Every exponent overhead H^O(1) comes from fixed finite polynomial degrees, coefficient/resultant denominators, the finitely many partition values and strict margins, and fixed rational exact congruence identities. Choose one K larger than all required multiples of these computable exponents and coefficients. None depends on parameter heights or selected K itself. This proves the stated effective b^n lower bound. Its fixed-depth constants are not optimized. In particular no classical Subspace theorem is actually required for the effective additive-constant full slope, because approximate final Padé admission with bounded deficit already suffices. For arbitrary residue size H≈X this estimate becomes uninformative; the theorem remains a low-height-residue-shape obstruction, not generic owner elimination.

