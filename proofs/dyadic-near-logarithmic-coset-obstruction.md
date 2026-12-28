# Near-logarithmic roughness of the true fixed-shift coset obstruction

28 December 2026. The result uses the ordinary-prime weighted bound and compact kernel in Ogarko's preprint v2 (arXiv:2612.36233), as stated, not ERH, Artin's conjecture, or an infinite Kummer density theorem. The relevant input is described in [the earlier recurrence note](dyadic-conditional-universal-ordinary-square-recurrence.md), §§8–9 and 11. This is a necessary condition for absence of actual recurring prime-square contacts, not an exclusion of that absence.

Put d_p=ord_p(2), I_p=(p−1)/d_p. An odd prime p is ordinary when v_p(2^(p−1)−1)=1. Let b=2^v a^h be a fixed positive integer, h≥1. For minus sign let j(p) be the order of b in F_p^×/<2>; for plus let it be the order of −b. For joint absence of both signs and arbitrary b, use the order of b in F_p^×/<2,−1>. Omit p|2b. If j=1 at ordinary p, the relevant contact lifts and recurs at every exact depth, by the cyclic group order and LTE.

For a fixed power core h=2^E u (u odd), let A_Artin=∏_ℓ(1−1/[ℓ(ℓ−1)]), C(u)=2A_Artin∏_{ℓ^w||u, ℓ odd}[1+(1−ℓ^(−2w))/(ℓ²−ℓ−1)]. Write f₀=1, f₁=2, f₂=8, f_e=2^(2e−2) for e≥3. Define δ=(1−1/f_(E+1)) C(u) for minus and δ=D_E C(u) for either sign using the even-order subbank, where D₀=1/2, D₁=5/8, D_E=17/24−1/(3·4^E) for E≥2. For arbitrary b and simultaneous absence of contacts of both signs, take δ=3A_Artin/2.

If there are only finitely many ordinary tame contacts in the relevant regime, then for every fixed sufficiently small absolute c>0, the primes with a nontrivial true coset obstruction j(p)>1 having least prime factor >c log p/loglog p have lower weighted density ≥δ−.5254173511 and lower natural density ≥(δ−.5254231)(1728/385)/(48/5)·27/22. The claim is useful when these thresholds are positive. For minus square cores the margins exceed .1290 weighted and .0740 natural; either sign sixth-power cores exceed .02512 and .0144; either sign eighth-power cores exceed .00045 and .00025. Arbitrary joint-sign absence gives >.03551 weighted and >.0203 natural. The same obstruction primes can have all their prime factors <√p exp(−log p/loglog p). These are lower densities of actual obstructions under an absence hypothesis, not proofs the obstruction is impossible.

## 1. Finite primary approximation, without ERH

Let L_m=Q(ζ_m,2^(1/m)). Away from ramification, m|I_p iff p splits completely in L_m. Fix Z₀ containing the primes dividing h. For i|h take the set of p with i|I_p but ℓ∤I_p/i for all primes ℓ≤Z₀. In the even-order regime require also p≡1 mod 2^(e+1) when e=v₂(i)≥1. These are disjoint finite Boolean combinations of splitting conditions. Their natural densities are the finite inclusion-exclusion sums Σ_j μ(j)/[L_ij:Q] (or the compositum with Qζ_(2^(e+1)) in the parity condition), j squarefree supported on primes ≤Z₀. As Z₀ increases, these densities decrease to the absolutely convergent algebraic sum δ, justified below. No interchange of the infinite intersection and the density is needed.

In the arbitrary joint-sign regime retain only i=1 or i=2 with p≡3 mod4 in the latter branch. By the same calculation the density limit is A_Artin+A_Artin/2. For finite Z₀ the union's density is at least δ.

If primes with any ℓ∈(Z₀,Y] dividing I_p are deleted, the remaining i-selected primes have I_p=iJ with all prime factors of J>Y. Since i|h, the order of the target coset divides J; for plus in the parity-conditioned branch, −1∈<2>. In the i=1 or i=2 odd-order branch of the joint-sign case, the index of <2,−1> is J. After deleting the hypothesized finite set of actual contacts, all remaining ordinary primes have j>1 and j is Y-rough. In particular this is about the target's actual quotient order, not merely the index.

The weighted subtraction and compact-kernel packing cited above convert any finite union density ≥δ into ordinary-prime margins ≥δ−.5254173511 weighted and ≥(δ−.5254231)(1728/385)/(48/5)·27/22 natural. Any further deletion of O(1/Z₀) in those density scales disappears on sending Z₀→∞ after the height limit.

## 2. Algebraic limiting density computation

For m odd, Qζ_m is unramified at 2, so 2 is not a q-th power there for any prime q|m. Kummer cyclicity gives [L_m:Q]=mφ(m). For 2m the corresponding cyclotomic base equals Qζ_m and the same valuation argument gives degree 2mφ(m). For 4m the cyclotomic base Qζ_m(i) has 2-adic ramification index 2, and does not contain √2: otherwise its quadratic extension of Qζ_m by i would also be obtained by √2, giving √2 or √−2 in unramified Qζ_m, impossible. Similarly L_m is odd-degree over unramified Qζ_m and cannot contain either √2 or √−2, nor i; L_(2m)=L_m(√2) cannot contain i. Kummer degree for 4m is 4m over Qζ_(4m), giving f₂=8.

### Higher dyadic levels

For m odd and e≥0, put n=2^e m and
  f_e=[L_n:Q]/(mφ(m)).
The exact values are f_0=1, f_1=2, f_2=8, and f_e=2^(2e−2) for e≥3. The cases e≤2 were established above. For e≥3 the cyclotomic base K=Qζ_n contains √2. But it does not contain a fourth root of 2: all such roots differ by a fourth root of unity already in K, so otherwise the real pure quartic field Q(2^(1/4)) would lie inside the abelian Galois extension K/Q. This is impossible since every subfield of an abelian Galois extension is Galois over Q, whereas Q(2^(1/4)) is real of degree4 by Eisenstein and does not contain the nonreal conjugates. Furthermore for any odd q|n, 2 is not a qth power in K: the normalized valuation of 2 at any prime above2 is 2^(e−1), since Qζ_m is unramified at2 and Qζ_(2^e) is totally ramified of that degree. This valuation is coprime to q. Therefore the cyclic Kummer extension K(α), α=2^(1/n), has degree exactly n/2 over K. It is at most n/2 since α^(n/2)=√2; if its degree d were a proper divisor of n/2 then α^d∈K and 2=(α^d)^(n/d), where n/d>2 is even. Such an exponent either has an odd prime factor or is divisible by4, both contradictions to the preceding exclusions. Multiplying n/2 by φ(n)=2^(e−1)φ(m) gives f_e as stated.

For e≥1 define g_e=[L_(2^e m) Qζ_(2^(e+1)):Q]/(mφ(m)). Then
  g_1=2 f_1=4,     g_2=f_2=8,     g_e=2 f_e for e≥3.
For e=1 use the preceding disjointness from Q(i). For e=2, L_(4m) contains both i and √2 (from radical 4m-th root raised to 2m), hence ζ_8=(1+i)/√2 belongs. For e≥3, the cyclotomic step K Qζ_(2^(e+1))/K is quadratic, and the unique quadratic subextension of L_n/K (whose cyclic degree n/2 is even) is K(2^(1/4)): α^(n/4)=2^(1/4), of degree 2 over K since its square is √2∈K but it is not already in K. These two quadratic extensions cannot coincide, because the cyclotomic step is abelian Galois over Q while K(2^(1/4)) contains the non-Galois pure quartic field. Thus the compositum doubles degree. This handles the entire 2-adic entanglement directly without invoking an unproved intersection formula.

### Limiting finite-inclusion-exclusion mass

For every fixed e≥0 and odd t, split squarefree j=k or2k in the convergent inclusion-exclusion sum (k odd). Then
  A_(2^e t)=(1/f_e−1/f_(e+1)) C_t,
where C_t=Σ_{k odd≥1} μ(k)/(tkφ(tk)). The condition d_p even for index 2^e t, e≥1, is exactly p≡1 mod2^(e+1). Its limiting finite-primary inclusion-exclusion mass is
  δ{I_p=2^e t, d_p even}=(1/g_e−1/f_(e+1)) C_t.
For e=0, d_p is automatically even at odd primes, so the coefficient is A_t/C_t=1/2. Substituting all f_e,g_e gives simple coefficients
  e=0 : 1/2,
  e=1 : 1/8,
  e=2 : 1/16,
  e≥3 : 4^(−e).
For e≥3, indeed 1/g_e−1/f_(e+1)=1/2^(2e−1)−1/2^(2e)=4^(−e).

Write h=2^E u, u odd, and define the positive finite divisor mass
  C(u)=Σ_{t|u} C_t
      =2A_Artin ∏_{ℓ^v || u, ℓ odd prime}
         [1+(1−ℓ^(−2v))/(ℓ²−ℓ−1)].
To verify the local factor, for ℓ^j||t with j≥1, splitting k divisible by ℓ or not in C_t yields, relative to its local factor at t=1,
  r_(ℓ,j)=(ℓ²−1)/(ℓ^(2j)(ℓ²−ℓ−1)).
Summing r_(ℓ,j) for j=1,...,v gives (1−ℓ^(−2v))/(ℓ²−ℓ−1), and multiplication gives C(u). All local series are absolutely convergent from the degree bounds. In the unrestricted odd divisor sum their factors telescope against the odd Artin product, so Σ_{t odd} C_t=1; omitting 3 entirely leaves Σ_{t odd,3∤t}C_t=1−1/[3·2]=5/6.

Summing e=0,...,E now gives the exact two limiting finite-primary masses:
  δ_h^-=(1−1/f_(E+1)) C(u),
  δ_h^±=D_E C(u),
where D_0=1/2, D_1=5/8, and for E≥2,
  D_E=17/24−1/(3·4^E).
The first is telescoping; the second sums the above geometric coefficients. For h=2 recover 7A_Artin/4 minus and 5A_Artin/4 both-sign; h=6 gives both-sign 53A_Artin/36; h=8 gives both-sign 2A_Artin*(17/24−1/192)=45A_Artin/32. Letting h grow through fixed divisibility levels with E→∞ and u divisible by all increasing odd prime powers gives limiting minus mass approaching 1 and both-sign mass approaching 17/24, in the sense of the explicit formulas for each fixed h. No density claim about the infinite intersection has been made.


The i=2 odd-order mass is (3/8−1/8)C_1=A_Artin/2; the i=1 mass is A_Artin, proving the joint-sign value above.

## 3. Uniform Chebotarev deletion and the near-logarithmic bound

Use Thorner and Zaman, *A unified and improved Chebotarev density theorem*, Algebra & Number Theory 13 (2019), 1039–1068, Theorem 1.4, primary text https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf (pp. 1042–1043). The theorem allows an abelian subgroup H meeting Frobenius class C; write K=L^H and Q_c=max conductor norms of characters of H. For t≥(D_K Q_c n_K^{n_K})^{c_2}, it gives the expected class proportion times Li(t)−θ Li(t^β), multiplied by
  1+O(exp(−c_3 log t/log(D_K Q_c n_K^{n_K}))+exp(−sqrt(c_3 log t/n_K))).
The term with β only occurs for an exceptional zero and then θ is the value of the associated real Hecke character at the element of C∩H. For complete splitting C={1}, θ=1 whenever that term exists, so it can only decrease the main term. In this upper-bound application no lower bound on 1−β is required.

For odd prime ℓ use L=L_ℓ=Q(ζ_ℓ,2^(1/ℓ)) and H=Gal(L_ℓ/Qζ_ℓ)=C_ℓ. Then K=Qζ_ℓ, n_K=ℓ−1, D_K=ℓ^(ℓ−2). All ℓ−1 nontrivial H characters are faithful, hence have identical local conductor exponents: their restrictions to every nontrivial ramification subgroup are nontrivial (the only subgroups of H have orders 1 and ℓ). They therefore have identical global conductor norm Q_c. The conductor-discriminant formula gives norm of the relative discriminant as Q_c^(ℓ−1); discriminant transitivity gives
  log Q_c = (log D_L−ℓ log D_K)/(ℓ−1) ≤ log D_L/(ℓ−1) ≪ ℓ log(2ℓ),
using the elementary root-discriminant bound rd(L_ℓ)≤2ℓ·[L_ℓ:Q], since the only ramified primes are 2 and ℓ and the local normalized different exponent is ≤1+v_r([L_ℓ:Q]). Consequently log(D_K Q_c n_K^{n_K})≪ℓ log(2ℓ). For all t with log t≥C ℓ log(2ℓ) (sufficient absolute C), Theorem 1.4 yields
  #{p≤t:ℓ|I_p} ≤ [Li(t)/(ℓ(ℓ−1))] (1+O(exp(−c log t/(ℓ log(2ℓ)))+exp(−c sqrt(log t/ℓ)))) + O(1),
with absolute constants. The harmless O(1) accommodates ramified primes; indeed equivalence to splitting holds for all odd p other than ℓ, and p=ℓ cannot satisfy ℓ|p−1. No ERH or absence-of-exceptional-zeros assumption. If log t/(ℓ log(2ℓ))→∞, the multiplicative error tends to zero uniformly.

Let f(X)→∞ be a slowly growing positive function, e.g. f=logloglog X eventually, and set Y(X)=log X/[loglog X f(X)]. Take t∈[exp(log X/sqrt(f(X))),X]. For ℓ≤Y, ℓ log(2ℓ)≪log X/f(X), so log t/(ℓ log(2ℓ))≫sqrt(f(X))→∞. The required range holds uniformly. The total deletion of primes with some Z_0<ℓ≤Y dividing I_p is bounded by
  (1+o(1)) Li(t) Σ_{ℓ>Z_0}1/[ℓ(ℓ−1)] + O(Y).
The O(Y) is negligible uniformly in this t-range for slow f. Partial summation and PNT bound the small-prime weighted mass below this t-range by O(log X/sqrt(f(X)))=o(log X). Thus §1 gives identical weighted and packed natural rough-obstruction margins with global threshold Y(X)=log X/(loglog X logloglog X), or slower divergent f factor. The actual obstruction order j at these ordinary primes is nontrivial and P^−(j)>Y, not just P⁺(I_p)>Y, by the prior fixed-primary finite Chebotarev slice and exact quotient-order argument.

For packed natural lower density alone, any fixed sufficiently small c>0 allows global Y(X)=c log X/loglog X: on all fixed multiplicative bands of X used in a finite compact-kernel pack, log t≥Cℓ log(2ℓ) still holds, and the multiplicative error factor above is merely bounded by an absolute constant. The deletion costs O(1/Z_0) of π(X), so exact limiting packed natural margins are unchanged after letting Z_0→∞.

One can attain the sharper threshold for BOTH weighted and natural density notions by imposing per-prime cutoff Y(p)=c log p/loglog p rather than one global height cutoff. Indeed for p∈[T,2T] large, Y(p)≤2c log T/loglog T. Apply the same splitting upper bound at t=2T for every ℓ≤that maximum, with c chosen sufficiently small. Count of primes in the band with some Z_0<ℓ≤Y(p) dividing I_p is O(T/[Z_0 log T]). Each contributes weight O(log T/T); summing dyadic bands up to X gives total weighted deletion O(log X/Z_0). For ordinary counts the sum of O(T/[Z_0 log T]) is O(X/[Z_0 log X]). Fixed finite initial bands negligible. Thus lower weighted and packed natural margins of §1 hold with the genuine obstruction order's LEAST prime factor >c log p/loglog p, relative to each prime's own size, if specified ordinary recurrence fails. This is an explicit quantitative requirement on the true quotient obstruction, not merely fixed-cutoff escape. It remains compatible with known upper bounds on intermediate index tail. No contradiction to generic fixed-target recurrence failure claimed.

## Remaining explicit intermediate interval

For completeness the standard large-index-prime endpoint deletion is elementary. Fix any function ω(X) with ω(X)→∞ and ω(X)=o(log X), for example ω=log X/loglog X. If ℓ|I_p for p≤X and ℓ>sqrt X (log X)^2, then d_p≤sqrt X/(log X)^2. For p≥X/R a fixed band, their product divides ∏_{j≤sqrt X/log² X}(2^j−1), of logarithmic size O(X/log⁴ X), so at most O_R(X/log⁵ X) such primes occur. For sqrt X e^(−ω(X))≤ℓ≤sqrt X log² X, Brun–Titchmarsh gives upper count O(X/log X) times the reciprocal-prime sum on this interval, which is O((ω(X)+loglog X)/log X)=o(1) by prime harmonic asymptotics (an o(1) error suffices). Thus such primes are also o(X/log X). Summing over dyadic bands gives density-zero deletion for the relative per-prime condition P⁺(I_p)≥sqrt p exp(−log p/loglog p), with constants absorbed by slightly enlarging ω (e.g. twice this expression in the band cutoff). Weighted density zero follows by partial summation of the resulting ordinary count, or directly by the same band estimate. Therefore the positive-margin actual rough obstruction bank above can also be required to have all of its prime factors in the strict intermediate interval (c log p/loglog p, sqrt p exp(−log p/loglog p)), since its obstruction order divides I_p or the combined-sign index I_p/2. This describes the remaining classical intermediate-prime tail and does not bound it away from the needed positive lower density.
