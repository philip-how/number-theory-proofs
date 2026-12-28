# Nonlifting prime-power sign ideals and proper CM subfield correction bounds

28 December 2026; AI-assisted research note, extending the earlier restricted sign-Smith and primitive row-ideal theorem. No prior claim for the classical relative class-number product, Demjanenko sign sums, or binary digits. These are exact structural consequences for any true native owner, not its generic exclusion.

## 1. Setup and exact localized row ideals at every nonlifting level

Let p be an odd prime with ord_p(2)=d=2N even, A=2^N+1, h=v_p(A)≥1, t=(p−1)/d. For 1≤k≤h put M=p^k, G_k=(Z/M)^×, H_k=<2> (order d since reduction modulo p has order d and 2^N=−1 mod M), and t_k=|G_k|/d=t p^(k−1). For x∈G_k let r_M(x) be its least positive residue, s_M(x)=1 if r_M(x)<M/2, −1 otherwise. Set
S_x^(k)(X)=Σ_{j=0}^{N−1}s_M(2^j x) X^(N−1−j) in R=Z[X]/(X^N+1).
The integer row span I_k is an ideal: X S_x^(k)=S_{2x}^(k), using s_M(2^N x)=s_M(−x)=−s_M(x). The unsigned binary prefix with bits (1−s_M(2^j x))/2 equals floor(2^N r_M(x)/M)=(A/M)r_M(x)−1. Consequently
S_x^(k)(2)=(A/M)(M−2r_M(x)).
At x=(M−1)/2, a unit, this equals A/M. Hence exactly
R/(I_k,X−2)≅Z/(A/p^k).                               (1)

Let S be primes dividing 2d, A_S the largest divisor of A coprime to S, R'=R[1/(2d)], I_k'=I_k R', J'=(2−X)R', K_k'=I_k'∩J'. Put E_k=[J':K_k']. We prove
[I_k':K_k']=p^k,
[R':I_k']=(A_S/p^k) E_k,
0→J'/K_k'→R'/I_k'→Z/(A_S/p^k)→0,                  (2)
and
E_k^(t_k) divides h^-_{Q(ζ_{p^k})}.                 (3)
A stronger bound independent of k is given in §3.

## 2. Exact prime-power partial characters and denominator control

Fix a rational q∉S. Work in a finite unramified extension of Q_q containing μ_d, normalized v_q(q)=1. Integer Smith exponents do not change on flat unramified extension. On each coset C=xH_k, and odd character λ of H_k (write λ also for its value at 2, λ^N=−1), put
T_{C,λ}=Σ_{j=0}^{d−1}r_M(2^j x) λ^j,
F_{C,λ}=Σ_{j=0}^{d−1}s_M(2^j x) λ^j.
The choice of representative only changes sums by a root of unity. Exact doubling permutation within C gives r_M(2r)=2r−M b(r), where b is upper-half indicator. Summing the weighted recurrence and using Σλ^j=0 gives
F_{C,λ}=−2(2−λ^(−1)) T_{C,λ}/M.
Fourier-transform rows independently within each coset (d is q-unit), then perform the unit Vandermonde evaluation in reversed polynomial coordinates. In the component X=z=λ^(−1), the exact exponent of I_k is
v_q(2−z)+δ_{k,z},  δ_{k,z}=min_C v_q(T_{C,λ}/M).     (4)
For q≠p all partial T/M are q-integral, so I_{k,q}⊂J_q. At q=p note 2≡ω(2) modp^k, since 2 has order d prime to p in G_k and the Teichmüller lift is unique. In the special component z=ω(2), T_{C,λ}≡d x modp is a unit in every coset, hence δ=−k. In every other component, r_M(2^jx)≡ω(2)^j x modp^k and the nontrivial geometric sum vanishes, giving δ≥0. Thus the only component in which I exceeds J is special at p, by exactly k depths.

For a full odd character χ of G_k extending λ, in any larger q-adic field containing its values,
B_χ=(1/M)Σ_{a∈G_k}r_M(a)χ(a)=Σ_C χ(x) T_{C,λ}/M.
Hence v_q(B_χ)≥δ_{k,z}. This inequality is valid even if the larger field is ramified, with normalization v_q(q)=1; no full-group Fourier inverse is required. If χ has conductor p^s (1≤s≤k), the sum B_χ equals B_{1,χ*} of the primitive character: split a=a_0+p^s j and sum, noting Σχ*(a_0)=0. The classical relative CM class-number formula is
h^-_L=Q_L w_L ∏_{χ odd of L} (−B_{1,χ*}/2).
See R. Kučera, *Formulae for the relative class number of an imaginary abelian field in the form of a determinant*, Nagoya Math. J. 163 (2001), 167–191, p.177, DOI https://doi.org/10.1017/S0027763000007959 (also Washington, Introduction to Cyclotomic Fields, Thm 4.17). For a cyclotomic field L=Qζ_{p^k}, w_L=2p^k and Q_L∈{1,2}. Thus Σ full odd v_q(B_χ)=v_q(h^-_L)−k 1_{q=p} for odd q. The nonzero product also shows every partial component has some nonzero T.

For q≠p there are exactly t_k odd full characters extending each λ, so t_k Σ_z δ≤Σχ v_q(B_χ)=v_q(h^-_L).

At q=p a denominator issue requires care; it is not valid to assume only one full character contributes a negative valuation at higher conductor. Decompose χ into its tame Teichmüller part χ_0 and wild p-power character ψ. The elementary permutation by a∈G_s gives
(aχ(a)−1) B_χ = χ(a) Σ_{x∈G_s} floor(a r_{p^s}(x)/p^s) χ(x),
where choose any positive integer representative a of the unit. If χ_0≠ω^(−1), select a with aχ_0(a) not 1 modulo p. The RHS is integral and the denominator aχ(a)−1 is a unit, so B_χ is integral. If χ_0=ω^(−1), then at conductor p (s=1) the primitive tame character has v_p(B_χ)=−1 since its numerator is −1 modp. For s≥2, ψ has exact order p^(s−1) by primitivity. Choose a with ψ(a) of that order. Since a/ω(a)∈1+p Z_p while v_p(ψ(a)−1)=1/φ(p^(s−1))<1, the denominator has precisely this fractional valuation; therefore
v_p(B_χ)≥−1/φ(p^(s−1)).
There are exactly φ(p^(s−1)) exceptional tame-inverse characters of conductor p^s (including s1 with φ(1)=1). All exceptional characters restrict to λ=ω(2)^(−1) on H_k because 2 is Teichmüller and ψ(2)=1. Consequently the sum of valuations over the special mode is at least −k, while those in all other modes are nonnegative. Subtracting the special total from the full class-number valuation sum gives
t_k Σ_{z≠ω(2)} δ_{k,z} ≤ v_p(h^-_L).
Combining all q proves (3) and the index [I_k':K_k']=p^k. Since [R':J']=A_S, multiplying the two intersection indices proves (2), whose exact quotient map is evaluation (1), as in the preceding row-ideal theorem. All native companions q≡1 mod d are outside S, even when q|t_k.

## 3. Proper CM subfield correction, independent of k

Let u|t be positive and gcd(u,d)=1 (thus u odd). In G_k take the subgroup of order u p^(k−1), which intersects H_k trivially. Its fixed field L_u is the CM subfield of Qζ_p of degree (p−1)/u (the full wild subgroup fixes Qζ_p). Each odd H_k-character has exactly t/u extensions trivial on this subgroup; they are all characters of L_u. The same min inequality in §2, using only those extensions, gives
E_k^(t/u) divides h^-_{L_u}.                          (5)

Indeed for q≠p each δ≥0 and the class-number product over the restricted chars gives sum v_q(B_χ)=v_q(h^-_{L_u}). At q=p, if u=1, the only negative-valued conductor-p character is tame ω^(−1), in the special mode; subtract its exact −1 from the sum v_p(h^-)-1. If u>1, the proper subfield has w=2: the roots of unity of Qζ_p have order 2p, and containing any primitive p-th root would be the full field. Tame ω^(−1) is not trivial on the subgroup of order u>1, so all restricted B_χ are p-integral and their total valuation is v_p(h^-_{L_u}); ignoring the special component's nonnegative contributions gives the same bound. This yields (5) at all non-inverted primes.

The unit index is harmless modulo odd q even without identifying it, since Q_L∈{1,2}. In fact every CM subfield L of Qζ_{p^k} has Q_L=1: for any global unit v, v/bar v is a root of unity by Kronecker (all absolute values 1). If Q_L=2, some ratio is nonsquare in μ(L) of order 2 times an odd integer; multiplying v by a root of unity arranges v/bar v=−1. Then v² is a unit of L^+, L=L^+(v) is quadratic, and adjoining the square root of that unit can ramify only over 2 at finite places (local discriminant divides 4 times a unit). This contradicts p totally ramified in Qζ_{p^k}, hence also L, with the quadratic CM extension L/L^+ necessarily ramified over p. This elementary argument justifies Q=1 for the exact numerical CM products below.

Taking u the largest divisor of t coprime to d makes L_u the smallest CM subfield with all H-character extensions, and (5) yields in particular E_k|h^-_{L_t} when gcd(t,d)=1, L_t degree d. This is a substantially smaller class-number correction bound than the full conductor-p or conductor-p^k field, and remains uniform at arbitrary nonlifting depth. It is not an exclusion of a singleton because E_k can equal 1.

**Optional projection for overlapping subgroup.** More generally let U be any odd divisor of |G_k|, c=gcd(U,d), and take subgroup K of order U. Every H character trivial on H∩K (order c) has m=|G_k|/lcm(U,d) full extensions trivial on K; other H modes have none. The corresponding component projection of R' is Z[X,1/(2d)]/(X^(N/c)+1), because z odd with z^(d/c)=1 satisfies z^(N/c)=−1. For c>1 the special primitive-d component is absent. Write E_{k,c} for the correction on that projection (plain index of I into J if c>1); then E_{k,c}^m divides h^- of the CM fixed field of K. To see the p valuation, write U=p^a U' with U'|p−1. If U'>1 then the field contains no μ_p, w=2, and every tame-inverse character is excluded by K's nontrivial prime-to-p part. If U'=1 the fixed field is Qζ_{p^(k−a)} and the same exceptional-summand lower bound is −(k−a), in its special mode (which is present because c=1). This proves the projection bound by the same sum argument. In any primitive divisor component d'|d with d/d' odd, the allowed selection condition is c|d/d'; now the special mode only appears if d'=d. No new classical class-number formula is claimed.

## 4. Nested row ideals and exact nonlifting depth loss

For k≥2, take any unit x modp^(k−1). Its p lifts x+a p^(k−1), 0≤a<p, are units modulo p^k. For any bit position j, multiplication by 2^j permutes the lifts of r_{p^(k−1)}(2^j x). They have normalized values (ell+z)/p, ell=0,...,p−1, z=r_{p^(k−1)}(2^j x)/p^(k−1)∈(0,1). Since p is odd, comparing ell+z with p/2 shows the sum of their signs is exactly 1 if z<1/2 and −1 otherwise: (p−1)/2 are unconditionally in each half, with just the middle lift chosen by z. Hence coordinatewise
S_x^(k−1)=Σ_{a=0}^{p−1} S_{x+a p^(k−1)}^(k).
It follows globally I_{k−1}⊂I_k, and all component exponents are nonincreasing. In the one special component p, exponent falls by precisely 1 as k grows. Every other component's extra nonnegative exponent cannot increase. Thus
E_k divides E_(k−1),   [I_k':I_(k−1)']=p E_(k−1)/E_k. (6)
If E_1=1, all E_k=1 and the exact localized indices and quotient simplify to
[R':I_k']=A_S/p^k,  R'/I_k'≅Z/(A_S/p^k).
This applies to the actual known singleton p=1093, h=2, as checked below. At the final nonlifting level k=h it removes the full p-depth of A; if p was the only repeated prime in the row, the localized quotient is then squarefree. This is an exact lattice-depth phenomenon, not an assertion of squarefree infinitude.

All statements also have a primitive-only projection to R_d'=Z[ζ_d,1/(2d)] (the cyclotomic factors of X^N+1 are pairwise comaximal outside 2d). The special p-component is primitive of order d, so drops k exactly, correction E_{k,d} divides E_k and satisfies the same bounds and nesting. The cofactor target is Φ_d(2)_S/p^k by (1) projected to the primitive component. Thus no inherited/seed factors affect the true native companion result.

## 5. Exact genuine singleton certificates and proper CM checks

Companion checker [`fermat-cm-nonlift-sign-ideal-tower.py`](../checks/fermat-cm-nonlift-sign-ideal-tower.py) uses exact integer polynomial resultants, not modular character minima. For p=1093,N=182,d=364,t=3,h=2 the three coset representatives are 1,5,7. For Q=X^N+1 or Q=Φ_d(X), each sign polynomial generates a principal ideal in Z[X]/Q with index |Res(Q,S_x)| when nonzero. The sign row ideal contains all these principal ideals, so its finite index divides the gcd D of the three nonzero resultant norms (and the same after stripping S=primes|2d). Conversely (1) forces index at least the rational target, hence equality whenever stripped gcd equals the target. For k=2 choose x=(p²−1)/2, exact S_x^(2)(2)=A/p²; I_2 contains I_1 and this word, so index divides gcd(D,|Res(Q,S_x^(2))|). Again evaluate to obtain the lower bound; both coincide exactly.

The standard Python plus SymPy checker ran PASS:
- Full degree182: index k1=5608400881485412107441343191766913755237837592620685; index k2=5131199342621603026021356991552528595826017925545. E1=E2=1.
- Primitive degree144: index k1=25502497506687907145782688909586452834497; index k2=23332568624600098029078397904470679629. E_{1,d}=E_{2,d}=1.

The same checker evaluates relative class numbers of L_u using an independent integer resultant of odd coset residue sums. Let g generate F_p^×, f=(p−1)/u=2m, K order u. Set V_j=Σ_{a∈g^j K}(2r(a)−p), 0≤j<m; V_{j+m}=−V_j. For each odd character χ of G/K with χ(g)=ξ, ξ^m=−1, Σ_{j<m}V_j ξ^j= T_χ (half the full odd sum). Hence |Res(X^m+1,Σ V_j X^j)|=∏|T_χ|, yielding h^-_{L_u}=|Res|/(2^(m−1) p^(m−1_{u=1})) by Q=1 and exact w. This is the classical odd coset determinant mechanism; we use it only as numerical verification. Exact samples: p7,u3,h^-=1; p17,u1,h^-=1; p43,u3,h^-=1; p109,u3,h^-=17153; p157,u3,h^-=15743005; p331,u11,h^-=10805967. Actual p1093,u3 subfield degree364:
h^-=1686549253656436048141435767286369818257255046359724458948239319016533320291337441138402345355569349388261028526599985357684478990280.

Known actual singleton p1093 on 2^182+1 shows even the exact global correction E can vanish, and all nonlifting stages then have no correction. This explicitly rules out any proposed universal contradiction from a necessary nontrivial extra class-number correction. Neither fixed-shift case of #1102 is resolved. The new structural content is the entire nonlifting depth tower and proper CM correction divisibility, not the standard class formula.
