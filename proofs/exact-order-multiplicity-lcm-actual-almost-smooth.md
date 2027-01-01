# Exact-order multiplicity pair-lcm saving and actual almost-smooth simple-cofactor obstruction
1 January 2027. Stronger than earlier rank-two lcm catalogue via exact order multiplicities. Combined with actual bilinear modular hyperbola argument, improves bounded simple nonprivate factor mass and forces at most one larger distinct prime. No unrestricted squareowner exclusion.

## 1. Sharp rank-two weighted lcm inventory
Fix independent rational A,T modulo sign. For primes q avoiding supports let D_q be order of their generated cyclic subgroup. Define for prime dyad P and exact order dyad H:
    N_P(d)=#{q∈[P,2P):D_q=d},
    N(P,H)=Σ_{H≤d<2H}N_P(d),
    U(P,H)=max_{H≤d<2H}N_P(d).
All d≤2P when nonempty. The rank-two collision inventory gives
    N(P,H) ≪ min(P,H^(3/2)) .
Further two elementary exact order bounds give
    U(P,H) ≪ min(H,P/H).
Indeed q|numerator(A^d−1) of log height O_A(d), so for q≥P there are O(H/log P+1) possibilities; also q≡1 modd and q~P gives O(P/H+1). Since H≤2P, constants absorb the +1. No GRH or order distribution conjecture.

For mixed P,Q and H,K order dyads, the lcm reciprocal sum equals
    Σ_{d∼H,e∼K} N_P(d) N_Q(e) gcd(d,e)/(de).
For fixed d,
    Σ_{K≤e<2K} gcd(d,e)
     = Σ_{g|d}φ(g) #{e∼K:g|e}
     ≪ K Σ_{g|d}φ(g)/g ≪ K τ(d),
where g>2K contributes nothing and for g≤2K the O(K/g+1) term is O(K/g). Thus the mixed order-band sum is
    ≪ (P Q)^o(1) [N(P,H)/H] U(Q,K).
Symmetrically it is ≪ (PQ)^o [N(Q,K)/K] U(P,H). Take geometric mean. Uniformly for 1≤H≤2P,
    [N(P,H)/H] U(P,H)
       ≪ min(H^(1/2),P/H) · min(H,P/H)
       ≪ P^(3/4).
For H≤P^.5 the product≤H^1.5≤P^.75; for P^.5<H≤P^(2/3) it is≤P H^−.5≤P^.75; for H>P^(2/3) it is≤(P/H)^2≤P^(2/3). Fixed small/endpoint bands harmless. Consequently after O(log P log Q) dyadic order bands,
    Σ_{q∼P,q'∼Q} 1/lcm(D_q,D_q') ≪ (PQ)^(3/8+o(1)).
This includes diagonal pairs, harmless; for P=Q gives O(P^(3/4+o(1))), a substantial improvement over prior P^(6/5) catalogue from weighted divisibility moment in the earlier two-prime order estimate. The earlier result used aggregate count per h|D; the new argument exploits exact-order multiplicity and averaged gcd over the ORDER variables, not the prime variables.

By Cauchy-Schwarz with O(PQ) ordered pairs, also
    Σ_{q∼P,q'∼Q} lcm(D_q,D_q')^(−1/2)
      ≪ (PQ)^(11/16+o(1)).
Both apply to any subset of supporting primes, in particular actual contact primes at any one fixed shift.

## 2. Actual almost-smooth divisor sector after bilinear CRT
Fix integer b≥2 and coprime signed |C|>1, N_n=b^n+C, A=b,T=−C. Fixed finite menu a≥1, β nonzero integers. Actual divisor V|N_n with aV≡β modn but aV≠β, V≤n^(1+δ). For every fixed
    0<δ<8/25, ε>0,
apart from power-saving exceptional integer rows n∈(X,2X], every such V has AT MOST ONE DISTINCT prime factor q>n^((4/5)δ+ε). Its maximum prime factor also ≤n^((3/2)δ+ε) by the preceding bilinear smoothness theorem (δ<1/3). These hold uniformly finite rational coefficient menu, hence also relative-density-one prime rows.

Proof: V≫X, j=(aV−β)/n∈[1,J] with J=O(X^δ). Use the [preceding bilinear smoothness theorem](bilinear-hyperbola-actual-divisor-polynomial-smoothness.md) to assume every prime factor ≤Z=X^(1.5δ+ε0), with ε0>0 tiny. Put Y=X^(.8δ+ε1), ε1>0 tiny smaller than requested ε, and choose ε0<.1δ+2ε1 so Y²>Z. Suppose two distinct actual q1,q2>Y divide V. Their tame joint orders D_i equal ord_{qi}(A) because actual A^n=T; on d=q1 q2 the joint order D=lcm(D1,D2) equals ord_d(A).
First assume neither q_i divides D_other, hence gcd(d,D)=1 (own D_i|q_i−1). Work in dyadic prime bands P,Q between Y/2 and Z. For each pair, n actual phase modD, and divisibility d|V gives jn+β≡0 modd. Count via old CRT for D<4X/(PQ), and asymmetric modular hyperbola for larger D.

For small D, count such ordered pairs ≤ (4X/(PQ)) Σ_pairs 1/D ≪ X (PQ)^(-5/8+o), using §1. CRT per j has ≤1+|β|X/(dD) integer rows (gcd(d,j)|β if solvable). Aggregate small-D additive and main are each
    ≪ X J (PQ)^(-5/8+o)
    ≤ X^(1−(5/4)ε1+o),
since P,Q≥Y/2 and (5/8)*2*.8=1.

For larger D use §1 hyperbola from preceding note: per pair # (n,j)≪ X^o (1+J sqrt(X/(dD))), since D≥4X/(PQ) guarantees phase interval length ≤d. Here d≤Z²<X for δ<8/25 and tiny ε0, so D≤d<X as required. Summing pairs, §1 Cauchy bound gives
    ≪ X^o [P Q + J sqrt(X)(P Q)^(3/16)]
    ≪ X^(3δ+2ε0+o) + X^(1/2+δ+(3/16)(3δ+2ε0)+o).
The second exponent is 1/2+(25/16)δ+O(ε0), strictly <1 when δ<8/25 and ε0 sufficiently small; first exponent also <1. Sum dyadic bands, all power-saving.

Cross-divisibility: if q1|D2 then q1<q2 and q2∤D1 automatically. Since q2≤Z<Y², each q2 has at most one prime q1>Y dividing D2. Its actual phase n modD2 fixes n modq1, which must be nonzero since jn+β≡0 modq1 and q1>|β|. Thus j fixed modq1, at most O(1+J/Y) choices. For each j, q2|V implies jn+β≡0 modq2 and phase modD2, yielding at most 1+X/(q2D2) integer rows (j unit modq2 because β fixed). Rank-two prime-tail bounds then give total
    O((1+J/Y)[Z+X Y^(−2/3)]).
First term exponent ≤max(1.5δ,1.7δ)+small errors <1; second exponent ≤1−(2/3)(.8δ+ε1)+max(0,.2δ−ε1)<1. The reverse cross case is symmetric. This proves no two DISTINCT factors above Y, power-saving. Arbitrary repeated depths allowed in V; the conclusion concerns distinct factors only.

## 3. Stronger actual simple nonprivate mass with few factors
If V is squarefree and ω(V)≤k fixed, its largest q≤Z and all others≤Y after excluding power-saving rows. Hence
    V ≤ Z Y^(k−1) ≤ X^[((3/2)+(4/5)(k−1))δ+small errors]
           = X^[((7/10)+(4/5)k)δ+small errors].
As V≫X, impossible when δ<1/((7/10)+(4/5)k) and δ<8/25. Thus density-one all integer rows and relative-density-one prime rows have
    V>n^[1+min(8/25, 1/((7/10)+(4/5)k))−ε]
for such V and every fixed ε>0. For k=3 this gives n^(33/25−ε), for k=4 gives n^(1+10/39−ε), versus previous 11/9 and 1+1/6 bounds. For k=2 use the separately stronger previous 4/3 exponent. For non-squarefree V with Ω(V)≤k and each prime exponent ≤h0, the same argument gives denominator (4/5)k+(7/10)min(h0,k), since the sole larger distinct factor may occur at most that power; if no depth bound then use previous smoothness-only formula. No claim at arbitrary multiplicity.

At +3 prime row r on mismatch AP, take V=M_r actual full nonprivate part (a=1, β=5). If repeated owner is a true private singleton, M_r consists entirely of SIMPLE factors and is squarefree. Then above polynomial bounds apply to its actual simple nonprivate mass with bounded factor count. Even without bounded count, if M_r≤r^(1+δ) with δ<8/25, at most one distinct factor exceeds r^(.8δ+ε), all factors≤r^(1.5δ+ε), forcing at least roughly (1−1.5δ)/(.8δ) additional distinct smaller factors. This is genuinely more concentrated than prior forced smoothness. A true nonprivate singleton may itself contribute a repeated factor to M_r, so do not infer simple mass in that sector.

No proof bounded/simple factor profile holds generally, no arbitrary order/height exclusion of isolated p². Fixed-shift squarefree infinitude remains unresolved.


## 4. General k-prime LCM inventory and iterative almost-smooth sectors
Let k≥2 fixed, dyadic prime ranges P_1,...,P_k, Z=∏P_i, and joint-rank-two prime orders D_q. Then
    Σ_{q_i∼P_i} 1/lcm(D_{q_1},...,D_{q_k})
      ≪ Z^(1/2−1/(4k)+o(1)),
    Σ_{q_i∼P_i} 1/sqrt(lcm(D_{q_1},...,D_{q_k}))
      ≪ Z^(3/4−1/(8k)+o(1)).
For the application all P_i are bounded between fixed positive powers of X, so o(1) can be read uniformly relative X, fixed k.

Proof: fix order dyads H_i. With N_i=N(P_i,H_i), U_i=U(P_i,H_i), start summing first over any chosen i leaving its weighted sum ≤N_i/H_i. Upon adding order d_j∼H_j to previous lcm L, identity 1/lcm(L,d_j)=gcd(L,d_j)/(L d_j), and Σ_{d_j∼H_j}gcd(L,d_j)≪H_j τ(L) by the same divisor-count argument. Hence each addition costs U_j X^o, since L≤(2 max P_i)^k and τ(L)=X^o. Thus each choice of starting index gives upper bound
    X^o (N_i/H_i) ∏_{j≠i} U_j.
Take geometric mean over all k starts. Individual brackets satisfy
    (N_i/H_i) U_i^(k−1) ≪ P_i^(k/2−1/4)
using the rank-two N_i≤min(P_i,H_i^1.5) and exact U_i≤min(H_i,P_i/H_i). For H_i≤P_i^.5 use H_i^(k−.5); for P_i^.5≤H_i≤P_i^(2/3) use P_i^(k−1) H_i^(1.5−k), decreasing for k≥2; for larger H_i use (P_i/H_i)^k≤P_i^(k/3)≤P_i^(k/2−1/4). Geometric mean yields first bound, after summing order dyads. Cauchy-Schwarz gives second.

### Actual k-factor induction, including all cross-divisibility graphs
Write θ_k=4/(2k+1) for k≥2. Define S_2=3 and for k≥3
    S_k=3/2+Σ_{i=2}^{k−2} θ_i+2 θ_{k−1}.
(Empty sum at k=3.) Put c_k=1/4−1/(8k), and C_k=min_{2≤i≤k} min(1/S_i, 1/(2+2 S_i c_i), 1/3). Then for fixed δ<C_k and any ε>0, apart from a power-saving set of integer rows n∼X, every actual V of the fixed nontrivial rational residue profile with V≤n^(1+δ) has at most k−1 DISTINCT prime factors larger than n^(θ_k δ+ε). The prime smoothness cutoff q≤n^(1.5δ+ε) still holds. This is valid without squarefree assumption or private/ordinary status. k=2 gives δ<8/25 as above; k=3 gives δ<24/79 and threshold θ_3=4/7.

Induction: fix k, assume all previous thresholds proved for δ satisfying their strict caps; choose their positive ε errors sufficiently small relative the new margins. If k distinct q_i>Y=X^(θ_k δ+ε) divide V, their ordered size caps from prior cases and prime smoothness give full product Z_full≪X^(S_k δ+o_margin(1)), with o_margin(1) arbitrarily small: largest ≤X^(1.5δ+ε0), second ≤X^(θ_2 δ+ε2), ..., (k−1)-th and kth ≤X^(θ_{k−1}δ+ε_{k−1}). For k=2 both ≤X^(1.5δ+ε0). Fix dyadic bands of all primes. Set j=(aV−β)/n, J=O(X^δ).

To handle cross divisibilities without discarding them, orient a directed edge from q_i to q_j if q_i|D_{q_j}. Every edge goes from a smaller to a larger prime, because D_q|q−1. Call upper primes those with no outgoing edge (i.e. do not divide ANY D_{q_j}); let m upper primes, h=k−m lower primes, m≥1. Fix set labels and dyadic bands (finite choices besides O(log^kX)). Given the upper prime tuple, all lower primes are reachable by following edges backwards: every lower prime can follow a chain of larger primes to an upper prime. Thus each lower prime is a divisor of D of an already determined larger prime at some stage. There are at most X^o choices of all lower primes given upper tuple, by enumerating at most k steps, each with τ(D)≤X^o choices. This works even with many cross edges, no independence assumption needed.

Let d_up be product of upper primes, Z_up=product of their dyadic scales, D_up=lcm their D orders, a_m=1/2+1/(4m) when m≥2. For m=1 use the prime-tail estimates a_1=2/3 INSTEAD of a_1=3/4 (the general product proof above for k≥2 does not include k=1). For m=1 reciprocal sum in prime band is ≤P^(1/3), inverse sqrt ≤P^(2/3), corresponding c_1=1/6. Always gcd(d_up,D_up)=1 because upper primes divide no D at all. For any actual compatible tuple, n actual phase modulo D_all=lcm all D_i fixes n modulo every lower prime (each divides some D), and that residue is nonzero: otherwise q|n plus q|V gives q|β, impossible for these large q. Thus j is fixed modulo each lower prime by jn+β≡0; all these primes distinct, so j lies in one class modulo product Q_low≥Y^h. It has at most O(1+J/Y^h) choices. For each such j, n phase mod D_all and congruence mod d_up give CRT modulus at least d_up D_up, up to bounded |β| factor (use just D_up if desired), so at most O(1+X/(Z_up D_up)) integer n.

Split small upper order D_up<4X/Z_up. The number of such upper tuples ≤(4X/Z_up) sum 1/D_up, so CRT additive and main together, including X^o lower multiplicity, are
    ≪ X^(1+o)(1+J/Y^h) Z_up^(−a_m).
Since Z_up≥Y^m, if δ−hu>0 with u=θ_k δ+ε, require δ< (h+m a_m)u. For m≥2, h+m a_m=k/2+h/2+1/4 ≥k/2+1/4; strict by θ_k. For m=1 and k≥2, h+a_1=k−1+2/3=k−1/3, which exceeds k/2+1/4 for k≥2 (difference k/2−7/12>0). Thus main and additive power-saving; if δ−hu≤0, factor O(1) and saving follows directly. This includes h=0.

For D_up≥4X/Z_up, discard lower j restrictions and use elementary composite hyperbola on upper d_up and phase mod D_up, then sum upper tuple and X^o lower choices. For m≥2 the two lcm moments just proved give
    ≪ X^o [Z_up + J sqrt(X) Z_up^(1/4−1/(8m))].
For m=1 it is ≪ X^o [Z_up + J sqrt(X) Z_up^(1/6)] by rank-two prime inventory inverse square-root moment. Since Z_up≤Z_full≤X^(S_kδ+small) and c_m≤c_k (including c_1=1/6), both terms power-saving by δ<C_k. Sum labels/bands, completing induction with all cross graphs.

### Consequences for bounded simple factors
At k=3, δ<24/79, at most two factors >n^((4/7)δ+ε), and all size caps 1.5δ, .8δ, (4/7)δ for ordered first,second,third and later factors hold by previous results. For squarefree V with Ω(V)≤l fixed and l≥3, product bound V≤n^[δ(1.5+.8+(l−2)*4/7)+small]=n^[δ(81/70+4l/7)+small] gives
    V>n^[1+min(24/79,1/(81/70+4l/7))−ε].
For l=3 use stronger prior δ<8/25; for l=4 this gives δ<70/241≈.290456 versus prior10/39≈.2564. General k induction gives analogous ordered caps and may improve fixed l mass further, with strict δ<C_k. For true private singleton nonprivate M these are actual simple cofactors, not assumptions on generic factor count. As k grows C_k decreases (S_k≈2 log k), so no uniform arbitrary-factor or high-owner closure is inferred.


### Logarithmic rather than reciprocal bounded-factor dependence
For any fixed l≥2 apply the full induction through k=l. Put
    A_l=3/2+Σ_{i=2}^l θ_i.
A squarefree V with Ω(V)≤l has ordered prime sizes at most n^(1.5δ+ε), n^(θ_2δ+ε),...,n^(θ_lδ+ε), so V≤n^(δ A_l+lε). As V≫n this gives the explicit bound
    V>n^[1+min(C_l,1/A_l)−ε']
on density-one rows, with any fixed ε'>0 (and one may always take maximum with bounds using shorter inductions). As l→∞ through fixed l, θ_i∼2/i yields A_l=2 log l+O(1), S_l=2 log l+O(1). Since c_l→1/4, the no-edge additive cap1/S_l is ultimately more restrictive than the second high-hyperbola cap ∼2/S_l; taking minimum over previous i gives C_l=(1+o(1))/(2 log l). Therefore the gain exponent is ≍1/log(l+1), indeed asymptotically (1+o(1))/(2 log l), instead of prior ≍1/l. This is a family of fixed-l actual simple cofactor bounds, no uniformity for l growing with n and no claim generic bounded Ω. For l=1 use prime-power direct marker. True private singleton interpretation as before.
