# Actual prime-rank square owners with arbitrary odd-derivative polynomial low words

AI-assisted proof note, 21 December 2026. The analytically distributed graph below replaces the prescribed independent low-word menu by a menu of rank-dependent polynomials. It does not assert actual owners generally obey any such lowword.

Fix s>=0, C=2^(s+1), fixed even e>=2, and a=v_2(e)>=1. For odd prime r∈[X,2X], an actual nonseed owner p^e | 2^(2^s r)+1 has ord_p(2)=Cr and p=1+Cr t. Put Q=(2^(2^s r)+1)/p^e.

Let P_max>=X^2 denote the height cutoff for p, to avoid confusion with polynomials. Choose H>=1 and a power of 2 L=2^k comparable to P_max H/X. A menu of at most H polynomials P∈Z[R] (varying arbitrarily with X, coefficient height and degree unrestricted) is prescribed independent of r, with P(1) and P'(1) both odd. The screen is
  Q≡P(r) mod L.
Fix 0<c_0<1/3 and choose fixed 0<kappa<1/2, 0<rho<2/3 so c_0<kappa rho. Suppose log_2 L <= c_0(log_2 log X)(log_2 X), and H<=exp(c_* Lambda), where Lambda=(log X)^(1-kappa)/loglog X and c_*>0 is sufficiently small depending only on fixed parameters. Then the number of prime ranks with an actual owner p<=P_max obeying one of the menu tests is O(X/Lambda^2)=o(X/log X), uniformly in all the polynomials. The stronger prime-restricted range of §§6–7 reaches log P_max up to a small constant times (log X)^(3/2)/sqrt(loglog X). The elementary result here allows near-quasipolynomial heights in the same range as the independent lowword result in [the constant-word screen](fermat-prime-rank-lowword-sieve.md). For any fixed P with odd value/derivative at 1, this in particular covers every fixed polynomial height P_max. The polynomials need not even have bounded degree.

The same applies to monomials P(R)=u R^j with odd u and any fixed odd j, including negative j interpreted at odd r. The parity/derivative assumptions and e even are important.

## 1. Exact 2-adic branch structure

At any actual owner the necessary congruence is p^e P(r)≡1 mod L. Indeed 2^(2^s r) is divisible by L in the entire height range. The image of the e-th power map on 2-adic units is 1+2^(a+2) Z_2 (because Z_2^×={±1}×(1+4Z_2), and a>=1). Accordingly r must satisfy P(r)≡1 mod 2^(a+2). On odd integers P'(r) is odd and P(r) is odd. By simple Hensel lifting there is a unique odd rank residue R_0 mod 2^(a+2) satisfying this condition.

Choose an odd integer R_0 in that residue class and let
 p_0=exp(-log(P(R_0))/e)∈1+4Z_2,
which is well-defined since P(R_0)∈1+2^(a+2) Z_2. Then p_0^e=P(R_0)^(-1). For any rank r≡R_0 mod2^(a+2), the ratio P(r)/P(R_0) belongs to 1+2^(a+2)Z_2. For large k all roots p mod L of the necessary congruence are precisely the residues
 p_zeta(r)=zeta p_0 (P(r)/P(R_0))^(-1/e) mod L,
where zeta ranges over representatives of the kernel of the e-th power map mod L, at most 2^(a+1) elements. Here fractional powers are defined by 2-adic logarithm/exponential, or the convergent binomial series on this ball. The kernel representatives are fixed odd integers for the entire branch. Their e-th powers need only be 1 mod L, which suffices; the displayed analytic branch itself is a 2-adic unit.

Put c=s+1, B=a+max(2,c). Split the odd rank residue further into classes modulo 2^B. On every such class p_zeta(r) mod C is constant: if r1-r2 is divisible by 2^B then P(r1)/P(r2)≡1 mod2^B, and taking its -1/e power changes 1 by a multiple of 2^(B-a)≥C. Only retain classes with p_zeta(r)≡1 mod C. There are at most O_{s,e}(1) total root/class branches. On each retained one define the integral 2-adic graph
   t_zeta(r)=(p_zeta(r)-1)/(C r)∈Z_2 .
The actual integer t=(p-1)/(Cr) satisfies t≡t_zeta(r) mod M where M=L/C, because p≡p_zeta(r) mod L and r is odd. Thus actual owners are included among prime pairs
   r prime in [X,2X], p=1+C r t prime, 1<=t<=T,
   r fixed class mod2^B, t≡t_zeta(r) mod M,
with T a fixed-constant upper bound comparable to P_max/X. In particular T/M≈1/H, uniformly in all branches.

For odd negative j, P(R)=u R^j is interpreted on 2-adic odd units. It has integral Taylor coefficients at every odd R and odd derivative, so all branch/Taylor arguments below apply; existence/uniqueness of the rank class can also be seen by clearing r to a unit positive exponent.

## 2. Uniform exact Taylor valuations of the graph

Write r=R+delta around any odd integer R in the retained branch. Expand
 P(R+delta)/P(R)=1+H_R(delta),  H_R(delta)=A_1 delta+A_2 delta²+...,
with A_i∈Z_2 and A_1 odd, because P(R) is odd and P'(R) odd. This assertion is uniform for any degree/height of the integer polynomial; for negative odd monomials it follows by the usual integral binomial expansion around a unit.

The coefficient b_i of delta^i in (1+H_R(delta))^(-1/e) has exactly
 v_2(b_i)=-a i-v_2(i!)   (i>=1).
To prove this, expand the binomial series. The term with binomial index i includes A_1^i, a unit, and the numerator of each of the i factors in the descending product (-1/e)(-1/e-1)... is odd over denominator e. Its valuation is precisely -a i-v_2(i!). For every binomial index h<i, the coefficient of H_R(delta)^h is integral and the binomial multiplier has valuation -a h-v_2(h!), strictly greater since a>=1. Thus the i-th term uniquely has the smallest valuation and cannot cancel. The constant is 1. The series converges whenever v_2(delta)>=a+2, uniformly since its terms have valuations tending to infinity.

The relation between two branch centers is
 p_zeta(R+delta)=p_zeta(R)(P(R+delta)/P(R))^(-1/e),
by the multiplicative 2-adic power law on ratios near 1. Consequently t_zeta(R+delta)=(p_zeta(R+delta)-1)/(C(R+delta)). Its constant t_zeta(R) is integral. For every i>=1 its Taylor coefficient of delta^i has valuation exactly
  -a i-v_2(i!)-c.
Indeed (R+delta)^(-1) has integral coefficients with unit constant; p_zeta(R) is a unit; the highest coefficient from p_zeta(R+delta) strictly dominates all contributions from lower-degree coefficients and from the subtracted 1, just as above. Now put delta=d·2^ell w with odd d. The coefficient of w^i has valuation exactly
  v_i=i(ell-a)-v_2(i!)-c.
For sufficiently large ell the resulting integral series converges on integer w.

## 3. Small M: one simple root for fixed t

Fix epsilon_0=1/8. If M<=X^(1-epsilon_0), hold t fixed. The necessary congruence (1+Cr t)^e P(r)−1≡0 mod L has an odd root, and its derivative is odd on odd residues modulo2 since C even and P' odd. Thus there is precisely one odd residue r mod L whenever solvable; Hensel uniqueness is uniform in t, coefficient sizes and degree. For negative monomials one clears the unit denominator and obtains the same simple derivative. In this rank progression the usual dimension-two upper sieve gives O(X/(L log² X)·t/phi(t)) prime pairs for each t, because X/L>=constant·X^epsilon_0 and the two linear forms have distinct roots mod every odd q not dividing t and one mod q|t. Summing t<=T by the bounded average of t/phi(t) gives O(X/(H log² X)) per polynomial. This does not require tracking the graph branch.

## 4. Large M: analytic graph discrepancy

Assume M>X^(1-epsilon_0), and fix a retained branch and odd modulus d<=X^delta_0, for sufficiently small fixed delta_0>0. Consider pairs of integers r,t satisfying the graph, with independently prescribed residues r_0,t_0 mod d, and r in the fixed rank class mod2^B. Their r progression has step 2^B d and length N_R=X/(2^B d)+O(1). Write t=t_0+d z with z interval of length N_T=T/d+O(1); the graph gives
 z≡d^(-1)(t_zeta(r)-t_0) mod M.
Count complete periods in z exactly and use Erdős–Turán for the remainder interval. Take J=floor(X^(1/8)). Each frequency h≤J reduces to effective modulus 2^k'=M/2^v_2(h) with an odd multiplier and a harmless constant phase. Thus k' is between a fixed positive multiple of log_2 X and log_2 L, uniformly.

Let m=floor(kappa log_2 log X), eventually >=2. Set
 ell=a+floor(k'/(m+1/2))+c+2 .
Then ell>=B for large X. Split the original rank progression parameter y modulo 2^(ell−B); each part has r=R+d2^ell w, w in an interval of length N comparable to X/(d2^ell), all parts having comparable nonzero lengths. Because c_0<kappa rho, ell<=rho log_2 X for large X, and ell≫log X/m.

The expansion of §2 truncated at degree m is exact modulo 2^k'. To check all higher terms, use v_2(i!)<=i−1:
 v_i>=i(ell−a−1)+1−c>=k'  for every i>=m+1.
The last inequality follows from ell−a−1=floor(k'/(m+1/2))+c+1 >= k'/(m+1/2)+c. This lower bound suffices even though individual coefficient valuations can jump. The leading coefficient of the phase polynomial is precisely odd divided by q_1=2^b1, where
 b1=k'−v_m = k'/(2(m+1/2))+O_c(m)>0.
Its denominator after m−1 signed differences is q_2=q_1/gcd(q_1,m!), with exponent >=c_1 log X/m for large X, while the upper exponent is <=(rho/2)log_2 X+O_{s,e}(loglog X). Choose delta_0 so 1-rho-delta_0>rho/2. Then N≫X^(1-rho-delta_0), m q_2/N→0, as required in the explicit full differencing lemma of §2 of the [constant-word screen](fermat-prime-rank-lowword-sieve.md). The lemma gives relative saving exp(-c_2 log X/(m2^m))<=exp(-c_3 Lambda) uniformly on each block. The Fourier multiplier is odd after reducing the effective modulus, so does not change the exact valuations. Sum over the residue blocks and apply Erdős–Turán: discrepancy O((X/d)exp(-c_4 Lambda)), absorbing the harmonic log J factor. All constants independent of P.

Hence the modular graph count in fixed r,t residue classes mod d is
  XT/(2^B d² M)+O((X/d)exp(-c_4 Lambda)+(X+T)/(dM)+1/M).
Since T/M≈1/H and X/M≤X^epsilon_0, the endpoint terms are absorbed into the first error for d<=X^delta_0 and large X.

## 5. Sieve for r and p and union of menus

At any odd prime q, the primes to sieve are r and p=1+Crt. Forbidden residue pairs mod q are q pairs r=0 plus q−1 disjoint pairs r t=−1/C, hence ν(q)=2q−1. CRT gives ν(d)=∏(2q−1)<=d². The graph sequence for one retained branch therefore has size main Z=XT/(2^B M)≈X/H, local density ν(d)/d², and remainder O(d X exp(-c_4 Lambda)). Use dimension-two Selberg level z=exp(c_5 Lambda), with small fixed c_5. The weight bound |λ_d|<=d and normalizer ≫log²z follow as in §4 of the [constant-word screen](fermat-prime-rank-lowword-sieve.md) (product over odd q≤z^(1/8), Markov on divisor logs, Mertens). The weighted remainder is O(z^6 X exp(-c_4 Lambda)), negligible if c_5,c_* are small. All lcm moduli≤z² are below X^delta_0. Thus count O(X/(H Lambda²)) per branch, hence per prescribed polynomial as O_{s,e}(1) branches only. Sum H polynomials, including the small M case. This is o(X/log X) because kappa<1/2.

The result is uniform over arbitrary polynomial menus satisfying the value/derivative parity hypotheses. It is not a statement that a bounded-complexity polynomial automatically describes an actual cofactor; the counterpart of that missing concentration estimate remains open.

## 6. Prime-restricted graph sums for arbitrary odd-derivative polynomial profiles at even depth

The graph from the preceding argument allows the same near-log^(3/2) height range as the constant-word theorem. Assume e even, a=v_2(e)>=1, c=s+1, and prescribe H polynomials P(R)∈Z[R] with P(1),P'(1) odd (no coefficient-height bound). For each actual prime rank r and repeated owner at depth e require Q≡P(r) mod L for at least one of these polynomials. Uniformly for P_height>=X² with log P_height<=c_* (log X)^(3/2)/sqrt(loglog X), put Lambda=log³X/log²P_height, H<=exp(c' Lambda), L comparable to P_height H/X as before. Then the exceptional prime ranks number O(X/(log X Lambda))=o(X/log X). Here c_* and c' sufficiently small fixed constants may depend on the fixed color and depth. Every fixed polynomial P_height>=X² is also covered. This notation distinguishes the height P_height from the profile polynomial P.

### A coefficient-based short graph sum estimate

Work within one odd residue branch modulo the fixed 2-power 2^B used to define the analytic graph ψ(r)=(p(r)-1)/(Cr). At any centre R in this branch, the Taylor coefficients B_i(R)=ψ^(i)(R)/i! satisfy
  v_2(B_i(R)) = -a i-v_2(i!)-c,     i>=1.
Indeed the coefficient of δ^i in (P(R+δ)/P(R))^(-1/e) has exactly this valuation before subtracting c: the term using i copies of the linear coefficient P'(R)/P(R), a unit, has valuation -a i-v_2(i!), while every term using fewer binomial factors has strictly greater valuation. Multiplication by (R+δ)^-1 and subtraction of its inverse term preserve the uniquely lowest valuation. The constant term is integral because we kept only branches p(r)=1 mod C. The expansions are convergent for v_2(δ)>=B, taking B>=a+max(2,c).

Consider an interval in parameter y of length N>=X^(1/9), argument R+D y with D=2^B d times an odd unit, and phase e_{2^k}(b ψ(R+D y)), b odd, q=2^k with X^(3/4)<=q<=L. More generally allow a phase whose nonconstant Taylor coefficients have the same valuations as B_i, and whose constant term is arbitrary (it only changes a unit complex factor). We show a normalized sum saving O(exp(-c_1 Lambda)) uniformly. For q<=X^4, use the fixed-degree differencing proof with the Taylor coefficient valuation now adjusted by ai+v_2(i!)+c; the adjusted split step as in the preceding graph proof gives a fixed power saving for length N>=X^(1/9) by taking a sufficiently large fixed degree.

For q>X^4 use the coefficient-based argument in Korolev, arXiv:1604.02300, proof of Theorem 1, with the following details making clear that no inverse-function-specific property is used. Put ell=floor(log_2 N/7), h=floor(N^(1/4)), m=ceil(2k/ell), and apply the elementary shift averaging in y with shifts 2^ell xz for 1<=x,z<=h. The normalized cost for shifted interval endpoints is O(2^ell h²/N)=O(N^(-5/14)). At each center, the averaged inner sum has form W=Σ_{x,z<=h} e(Σ_{i=1}^m α_i (xz)^i). Terms above degree m vanish exactly modulo 2^k: their coefficient valuation is i(ell+B-a)-v_2(i!)-c >=i(ell+B-a-1)-c >=k. For i with k/(3ell)<i<=2k/(3ell), the denominator of α_i has exact exponent k-i(ell+B-a)+v_2(i!)+c, between k/4 and 3k/4 for sufficiently large X. The bound is uniform in coefficients, since B,a,c fixed and ell≫1. There are ≫k/ell such degrees. Also h^(2i)>=2^(7k/6-o(k)), since ell=floor(log_2 N/7) and h=N^(1/4)+O(1). 

For completeness the double-Hölder estimate of Korolev's proof (pp. 3–4) for any real α_i with reduced denominators q_i gives, writing K=mτ+1 and D_i=K h^i,
  (|W|/h²)^(4K²) <= (2K)^(2m) D(m,τ)^2 h^[m(m+1)(1-1/m)^τ] ∏_{i=1}^m min(1, C log(2q) (1/q_i+1/D_i)(1+q_i/D_i)).
This follows by two applications of Hölder and expansion over the difference moments, bounding each inhomogeneous moment by J_{K,m}(h), and applying the geometric-series bound to each rectangular difference-frequency sum. The explicit Vinogradov mean value bound used there (Lemma 4) is J_{K,m}(h)<=D(m,τ)h^{2K-m(m+1)(1-(1-1/m)^τ)/2}, with log D(m,τ)=O(m² τ log(2mτ)); it is independent of the coefficients. In the selected middle degrees each geometric factor is exp(-c_2 k), because q_i≥2^{k/4} and q_i/D_i²≤2^{-(1/6-o(1))k}. Their product is exp(-c_3 k²/log N). Choose τ=K_0 m for a sufficiently large fixed K_0 (integer), so the positive exponent m(m+1)(1-1/m)^τ log h is smaller than half the preceding saving. The constant log prefactors are O(m³ log m)=o(m² log N), since m=O(log L/log X)=O(sqrt(log X/loglog X)); they are absorbed as well. Taking the 4K²-th root yields normalized saving exp(-c_4 (log N)^3/k²), at least exp(-c_5 Lambda). The shift error is smaller. This proves the claimed inverse-like estimate for graph phases; it also proves it for any phase with the stipulated Taylor valuations, which will be needed in Type II.

### Prime graph sums: the coefficient difference identity

For fixed k0 odd (not the modulus exponent k above), and positive i, define F_i(m0)=m0^i B_i(k0 m0), for m0 in a fixed odd residue class modulo 2^B so the argument stays in the same graph branch. For an increment δ divisible by 2^B expand
  F_i(m0+δ)=(m0+δ)^i Σ_{j>=0} binom(i+j,j) B_{i+j}(k0 m0) k0^j δ^j.
The coefficient of δ^j has valuation exactly
  -a(i+j)-v_2(i!)-v_2(j!)-c.
Indeed the term with index j has this valuation by the Taylor factorial identity, and every term with smaller index has larger valuation (multiplication by ordinary integer binomial coefficients cannot reduce it); a>=1 gives strictness. It follows that for δ!=0 with v_2δ>=B>=a+2,
  v_2(F_i(m0+δ)-F_i(m0)) = -ai-v_2(i!)-c+v_2δ-a.
The first nonconstant term in δ has strictly lowest valuation because j(v_2δ-a)-v_2(j!)>(v_2δ-a) for every j>=2. This identity holds for every positive i, uniformly in the profile's coefficients. Thus the phase ψ(k m1)-ψ(k m2), on a fixed branch of odd k and with m1,m2 in the same odd branch residue mod 2^B, has all its nonconstant Taylor valuations shifted upwards by the same integer ν=v_2(m1-m2)-a. Subtracting its value at any fixed centre and dividing by 2^ν gives a phase with the original coefficient valuations. It is an integer-valued function on that progression: the Taylor series for increments of valuation B converges with nonnegative term valuations. Constant phases have modulus one. Hence when ν<k, its oscillation modulo 2^k is controlled by the coefficient-based estimate with effective modulus 2^(k−ν).

Apply Vaughan as in §8 of the [constant-word screen](fermat-prime-rank-lowword-sieve.md), now to the prime sum of e_q(b ψ(r)) restricted to the branch and a unit residue class modulo odd d. In Type I, for fixed outer variable k0, the inner phase ψ(k0 m)=ψ(r) retains the nonconstant coefficient valuations (k0 is odd), and its residue restriction is an odd progression of fixed 2-power step times d. In Type II partition both variables into their residues modulo 2^B, a bounded loss. After Cauchy expansion, all m pairs then lie in a common residue class. Diagonal and pairs with v_2(m1-m2)>(log_2 X)/32 are bounded trivially as before. For other pairs use the coefficient difference identity, which reduces any q>=X^(4/5) to q'>=X^(3/4). All interval and weight bounds from §8 of that note apply unchanged. This yields uniform prime graph discrepancy O((X/log X)exp(-c_6 Lambda)) via ET with frequencies up to exp(c_7 Lambda). The endpoint log P_height<=c_* log^(3/2)X/sqrt(loglog X) again lets us absorb every fixed logarithmic loss by choosing c_* small.

Finally for each retained analytic graph branch t=ψ(r) mod L/C and each odd d in the sieve, p=Cr t+1 divisible by d fixes one t-residue mod d per unit prime rank r. The prime graph discrepancy and complete-period count give main π_branch(X,2X) T/(d(L/C)), after summing the r classes as in §8 of the [constant-word screen](fermat-prime-rank-lowword-sieve.md); π_branch is at most π(X,2X), and there is no need for a prime asymptotic in this branch. The remainder per d is O(d (X/log X)exp(-c_6 Lambda)+π(X,2X)/(L/C)). With one-dimensional upper-sieve weights, level exp(c_8 Lambda), obtain O(X/(H log X Lambda)) for this branch. There are only boundedly many 2-adic branches and roots, depending on s,e; summing over H profiles proves the screen. All constants are independent of the profile coefficients, even of the polynomial degree. This result concerns stipulated odd-derivative rank profiles; it does not imply any such profile for a generic actual owner.

## 7. Natural normalized cofactor quotient profiles at higher colors

There is a second graph family at even depth, which does not require the odd-derivative condition and includes the natural integer U=(Q-F_s)/r. Here F_s=2^(2^s)+1 and U is integral by Fermat's little theorem at prime rank r, since p=1 mod r and (2^(2^s))^r=2^(2^s) mod r. Assume c=s+1>=3 and 2^s>=a+c, where a=v_2(e)>=1. In particular this includes every color s>=2 at square depth e=2.

Under the same prime-restricted theorem's height and menu conditions, prescribed low words U mod L lie outside any menu of H words on density-one prime ranks, as long as only actual nonseed depth-e owners with p<=P_height are counted. More generally a menu of H fixed-degree polynomial profiles U≡V(r) mod L is allowed, where every coefficient of V is divisible by 2^(a+c); the degree bound is fixed, but there is no coefficient-height constraint. In the constant-word case the divisibility requirement is automatic for any viable word. Indeed p=1 mod C gives p^e≡1 mod 2^(a+c), hence Q≡1 mod 2^(a+c), and F_s≡1 mod 2^(a+c) by hypothesis. Since r is odd, U is a multiple of 2^(a+c).

To prove this, set p_*=F_s^(-1/e) in 1+4Z_2. This exists since v_2(F_s−1)=2^s>=a+c, and v_2(p_*−1)=2^s−a from the 2-adic logarithm. For a lowword polynomial V, write the analytic branch globally over the odd units:
  p(r)=ζ p_* (1+r V(r)/F_s)^(-1/e),
where ζ represents an e-th root of 1 mod L. The negative-sign kernel branches cannot give p≡1 mod C, since c>=3 and the fractional power is 1 modulo 2^c. For the positive branches ζ≡1 mod 2^(log_2 L−a), so for L sufficiently large
  w=v_2(ζ p_*−1)=2^s−a>=c.
All admissible branches therefore give an integral graph
  ψ(r)= (p(r)−1)/(Cr)= A/r + ∑_{j>=0} b_j r^j,
where A=(ζ p_*−1)/C has fixed valuation w−c, and the power series is convergent on the 2-adic integers. To see the coefficient bounds, expand the fractional power with binomial index h>=1 and divide by Cr: the resulting polynomial is a constant times r^(h−1) V(r)^h. Its coefficients have valuation at least
  (a+c)h−a h−v_2(h!)−c >= (c−1)h+1−c >=0.
If deg V<=D, its degree is at most h(D+1)−1. Thus
  v_2(b_j) >= (c−1) ceil((j+1)/(D+1))+1−c,
uniformly in all coefficients, approaching infinity with j. This includes V constant (D=0) and V identically zero, whose series part vanishes. Translation of the series to any odd center preserves the lower bound on the i-th Taylor coefficient, since all contributing monomials have j>=i and ordinary binomial coefficients are integral. Consequently its high-degree coefficients cannot cancel the inverse term: for every sufficiently large fixed i>=i_0(s,e,D), the Taylor coefficient B_i of ψ at every odd center has exact valuation w−c. All coefficients are integral.

For the Type II difference ψ(k m1)−ψ(k m2), with odd m1,m2, put ν=v_2(m1−m2) for unequal m. The inverse term is A(m1^-1−m2^-1)/k with coefficient valuation w−c+ν at every Taylor degree about odd k. The series term is Σ b_j k^j(m1^j−m2^j), with each difference divisible by m1−m2. The high-degree coefficients still have valuations strictly greater than w−c+ν, and all coefficients are divisible by 2^ν. After removing ν we have precisely the same high-degree Taylor valuations w−c. For Type I multiplication by an odd fixed integer preserves them as well.

The coefficient-based short-sum argument of the preceding section uses only the middle degrees, for which the coefficient after the 2^ell shift now has valuation i(ell+B)+w−c, instead of i(ell+B−a)−v_2(i!)−c. Choose the threshold between the fixed-degree and long-modulus cases to be q=X^A0, with a sufficiently large fixed A0 depending on i_0. For q>X^A0 the middle degrees k/(3ell)<i<=2k/(3ell) all exceed i_0, and have the same denominator bounds and geometric savings as before. Higher degrees in the truncated series vanish modulo q by the valuation lower bounds. For q<=X^A0, choose the fixed differencing degree m sufficiently large in terms of A0 and i_0; the leading denominator after splitting has exponent k/(2(m+1/2))+O(1), with the factorial loss only O(m), and the higher terms vanish. Thus the fixed-degree proof still gives power savings. The prime Vaughan and one-dimensional graph sieve are unchanged, including the effective modulus after discarding high v_2(m1−m2), so the row count is O(X/(log X Lambda)) after summing H profiles. No lowword restriction for U is asserted automatically beyond the fixed divisibility condition.

## 8. The two lowest dyadic colors at square depth

At e=2 the natural quotient word result of §7 extends to the remaining colors s=0 and 1, so it holds for every fixed s>=0. Only constant word menus U mod L are asserted in these two colors; degree-varying words are not needed.

Indeed Q≡1 mod8, while F_0=3, F_1=5. Thus any viable word u for U satisfies v_2(u)=1 for s=0, and v_2(u)=2 for s=1 (r is odd). Split into fixed odd rank classes where F_s+ur is a square unit and use the local analytic branches p(r)=(F_s+ur)^(-1/2), including the finite congruence kernel, retaining p(r)≡1 mod C. Existence is equivalent to the unit being 1 mod8, a condition on a fixed residue class; splitting r modulo 8 suffices for local analytic expansions and branch congruences. In both colors, write ψ(r)=(p(r)-1)/(Cr), with Taylor coefficients B_i at odd centers. The coefficient of δ^i in p(R+δ) has valuation (v_2(u)-1)i−v_2(i!) for every i>=1: this follows directly from the binomial expansion of (1+uδ/(F_s+uR))^(-1/2). The constant term p(R)-1 has valuation at least c=s+1.

For s=0, the coefficients of ψ satisfy v_2(B_i)>=−v_2(i!)−c. For every even i>=2 the highest p coefficient uniquely has minimal valuation in the multiplication by the integral series (R+δ)^(-1), hence equality holds. At odd i>=3 the terms from p coefficients i and i−1 are tied for minimal valuation; their unit parts cancel modulo 2, and the remaining terms have strictly higher valuation. Consequently v_2(B_i)>=1−v_2(i!)−c for odd i>=3. For the Type II coefficient F_i(m)=m^i B_i(km), the derivative
  F_i'(m)= i m^(i-1) B_i(km) + k m^i (i+1) B_{i+1}(km)
has exact valuation −v_2(i!)−c for odd i>=3: the second term uniquely dominates. The coefficient of δ^j for j>=2 in the expansion of F_i(m+δ) is at least −v_2(i!)−v_2(j!)−c, by the binomial Taylor identity used in §6. For v_2δ>=2 the first increment term strictly dominates every higher term. Thus normalized Type II differences have exact valuation −v_2(i!)−c in all odd i>=3, and the stated lower bound in every degree. Type I has the exact valuation in even degrees.

For s=1 the p Taylor coefficient valuation for i>=1 is i−v_2(i!), the number of ones in the binary expansion of i. It is 1 precisely at powers of two. In C B_i, the constant p(R)-1 contributes a multiple of 4, and each degree from 1 through i corresponding to a power of two contributes 2 times an odd unit. Thus B_i has valuation exactly −1 when the number of powers of two ≤i is odd, and at least 0 otherwise. All B_i have valuation at least −1. Call the alternating blocks of degrees with equality good. For Type II and odd i in a good block, the term i m^(i-1) B_i(km) in F_i'(m) has valuation −1, and the second term has valuation >=0. All higher coefficients in δ have valuation >=−1. For v_2δ>=2, the linear increment again dominates and the normalized Type II difference has valuation −1 in every odd good degree, and at least −1 in every degree. The normalization is legitimate after subtraction of the constant phase and restriction to the fixed rank branch. On both colors the nonconstant Taylor lower bounds ensure integrality of the normalized phase on its progression.

These exact coefficient subsequences suffice for the two incomplete-sum arguments in §6. In the fixed-degree range take the leading degree m sufficiently large and of the indicated parity or in a good block as appropriate; the previous split-step choice again gives a positive power-sized reduced denominator and vanishing higher terms. In the long-modulus range broaden the middle degrees to k/(4ell)<i<=3k/(4ell), where ell=floor(log_2 N/7). A fixed positive proportion of its degrees are of either fixed parity. Also a fixed positive proportion belong to the good alternating dyadic blocks in the s=1 case: the interval has multiplicative ratio 3, whereas any single bad block has ratio at most 2; the included good degrees occupy a fixed positive fraction, and half of these are odd up to bounded endpoint errors. For these exact coefficients the reduced denominators satisfy 2^(k/5)<=q_i<=2^(3k/4+o(k)), while h^(2i)>=2^(7k/8-o(k)). This produces the same geometric-factor product saving exp(−c k²/log N) as in §6. Lower bounds in all remaining coefficients guarantee convergence and the exact polynomial truncation; they need not provide saving. Taking the Vinogradov mean value estimate and Type I/II decomposition as before completes the prime-restricted graph sieve. Thus for all fixed dyadic colors at square depth, the natural integer quotient U avoids prescribed low-word menus on density-one prime ranks through the stated superpolynomial owner-height range. As before, no theorem forces arbitrary prime-square owners into such a menu.
