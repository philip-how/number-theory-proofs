# Native Fermat-ray amplifier profiles: finite and density-one exclusion

AI-assisted partial result, 28 December 2026. This is a genuine finite-profile arithmetic exclusion in actual primitive child limbs, with no near-root parent assumption and no need to limit to one ordinary companion. It is not an exclusion of arbitrary isolated squares or proof of fixed-shift squarefree infinitude.

## 1. Native primitive layer and analytic parameter

Let r≥5 be prime with exact base-two Wieferich depth 2 (r²|2^(r−1)−1, r³∤ it). Put
   δ=ord_r(2), f=(2^(r−1)−1)/r² modr ∈ F_r^×.
Choose any dyadic P≥1 such that B=2^P has B+1 nonzero modr (e.g. P=1 for r≥5). Define F=B+1. All prime amplifiers a considered satisfy
   a≡1 modδ,   a≠0,1 modr.
The actual primitive cyclotomic child layer is
   L(a)=Φ_(2Par)(2)=M_a/M_1,
   M_a=(B^(ar)+1)/(B^a+1),   M_1=(B^r+1)/(B+1),
for distinct odd primes a,r. The identity follows by Möbius factorization with a,r prime, P dyadic. Choose arbitrarily large a>δ. Every q|L(a) is genuinely native of full order ord_q(2)=2Par, hence q=1+2Par t for positive integer t; q∤Par, and if its depth repeats, it is a true base-two Wieferich prime. Indeed a nonnative prime divisor q of a cyclotomic value has index ord_q(2) q^j, j≥1 (elementary LTE+Möbius inversion). Here possible q are a,r (2 never divides). For q=a, exact order 2Pr would require a≡1 modr, excluded. For q=r, exact order 2Pa impossible since a>δ. Thus no inherited layer or exponent-induced owner contaminates this native set.

The local analytic extension to formal parameter a∈Z_r is rigorous as follows. Let ω be Teichmüller lift of B modr, b=B/ω∈1+r² Z_r (exact depth2 for base2 and P a power of2), and C=2^(r−1)=1+r² f_full with f_full∈Z_r^×. Use
   B_a=ω exp(a log b),
   M_a=1+[B_a/(B_a+1)](exp(Pa log C)−1).
For all actual integers a≡1 modδ this equals the displayed integer M_a, since ω^a=ω. Both exponentials lie in the Tate algebra of convergent power series over Z_r on a∈Z_r: coefficient valuations grow at least 2j−v_r(j!). B_a+1 constant unit modr, so its inverse constructed by geometric series remains integral analytic. M_a−1 has all coefficients divisible r², and log M_a/r² integral analytic (log series has k-th contribution valuation≥2k−v_r(k)−2→∞). Thus
   (log M_a−log M_1)/(2P r²) ≡ c(a−1) modr
as analytic functions, where c=f B/[2(B+1)] ∈ F_r^×. This can also be read from the exact binomial identity; no division by a needed in this form.

## 2. Finite low-index tuple and its analytic equation

Fix integers E≥1,T≥1,m≥1. Consider any actual L(a) with at most E total valuation mass among factors q_i=1+2Par t_i for which t_i is NOT divisible by r^(m+1), and assume all these indices satisfy 1≤t_i≤T. All other factor depths and heights are unrestricted. Encode this low tuple by repetitions of t to account for multiplicity, of total length ≤E. There are at most (E+1)T^E tuples (an overcount by ordered tuples is harmless).

If such a tuple occurs, L(a)≡1 modr²; the first logarithmic digit implies S1=Σ e_i t_i ≡0 modr as a,r are coprime and high-splitting t terms vanish. Let K=S1/r integer, S2=Σ e_i t_i². Define its analytic function
   G(a)=[log M_a−log M_1−Σ_i e_i log(1+2Par t_i)]/(2P r²).
It is integral analytic because the k=1 term in the last sum is divisible r² collectively by S1≡0, and all higher log coefficients have valuation at least k−2−v_r(k)≥0 for k≥2 (r≥5), tending to infinity. It has reduction modr
   G(a) ≡ P S2 a²+(c−K)a−c.                              (1)
In particular this polynomial is nonzero (constant −c), degree≤2, and all its possible roots are units. Equality of actual factorization and additivity of r-adic log force G(a)≡0 modr^m: every omitted t index divisible r^(m+1) gives q≡1 modr^(m+2), so its log divided by r² has valuation≥m regardless of multiplicity.

Tuples with S1 not divisible by r can never occur and are discarded.

## 3. Uniform root count, including a double root

For any nonzero integral analytic G with reduction (1), number of root classes G(a)≡0 modr^m is at most 2 r^floor(m/2). A simple root modulo r gives at most one lift: difference quotient for a,b in its residue branch is integral unit modr (evaluate convergent series or use derivative reduction), hence v_r(G(a)−G(b))=v_r(a−b). Both vanishing modr^m forces a≡b modr^m.

The only other case is a unique double root modulo r. Its quadratic coefficient is a unit. Suppose three roots lie in three distinct classes modulo r^ceil(m/2). Lift them to actual Z_r values a1,a2,a3 in the double-root branch. Each pair difference has valuation≤ceil(m/2)−1. By Lagrange interpolation, the second divided difference is
   G[a1,a2,a3]=Σ_j G(a_j)/prod_(k≠j)(a_j−a_k).
Each numerator has valuation≥m, and each denominator valuation≤2ceil(m/2)−2<m, so the sum lies in r Z_r. On the other hand expanding integral analytic G around the common residue a0 gives divided difference modr equal to its quadratic coefficient: the second divided difference of (a−a0)^j for j≥3 is a homogeneous polynomial of degree j−2 in the three r-divisible differences, hence vanishes modr; lower degrees contribute zero, quadratic contributes 1. That coefficient is the unit quadratic coefficient of (1), contradiction. Thus at most two classes modr^ceil(m/2), each containing r^floor(m/2) classes modr^m. If the reduction has no root or is nonzero constant, there is no root. This proves the bound. All reductions and integrality justified by the preceding Tate algebra coefficient estimates.

## 4. Actual profile exclusion via prime amplification

If
   2(E+1) T^E r^floor(m/2) + 2r^(m−1) < r^m,             (2)
then some a residue modulo r^m is neither 0 nor1 modulo r and avoids all tuple roots. Indeed the union across tuples has size at most the first term by §3; the two forbidden modr classes cost the second. CRT combines any remaining residue with a≡1 modδ (δ|r−1, so coprime to r^m), giving a reduced class modulo δ r^m. Dirichlet provides arbitrarily large prime amplifiers in that class, and every such actual pure native layer L(a) necessarily violates the assumed bounded low profile.

More explicitly for every fixed A>0 and E≥1, take T=ceil(r^A), and choose fixed m with ceil(m/2)> A E+1; for every sufficiently large exact-depth-two rank r condition (2) holds. Thus for arbitrarily large prime amplifiers a of an adapted congruence class, in the actual L(a) EITHER the total multiplicity of factors with residual index not divisible by r^(m+1) exceeds E, OR at least one such factor has t_i>T≥r^A. This applies to an actual singleton p² and all its ordinary companions, without assumptions on parent cofactor or the number of nested other highly splitting factors; it excludes a genuinely specified profile with bounded number/height of non-deep-splitting factors. More generally E,T may depend on r and m may be chosen directly by (2), with no hidden e_i restrictions. For fixed r this also gives, as a prime-amplifier density among a≡1 modδ and a modr not 0,1, a lower bound on excluded-profile residue proportion; the bad-profile fraction is at most 2(E+1)T^E r^floor(m/2)/[(r−2)r^(m−1)], by Dirichlet equidistribution of primes in the finitely many reduced classes (if invoked, use the standard prime number theorem for arithmetic progressions).

The cofactor could have many non-deep-splitting factors or a genuinely high-index square owner outside the finite profiles, and all prime amplifiers have unbounded magnitude in the existence argument. In particular a may vastly exceed r, T may be tiny relative an arbitrary t_i, and this theorem does not assert actual squarefree infinitude. It is a no-near-root adaptive profile obstruction complementary to signed rank truncation, not an unconditional fixed-shift solution.



## Part II. Density-one growing low-index exclusion

This strengthens Part I. This is a substantially stronger quantitative profile obstruction with actual index bounds growing relative to the amplifier; it does not settle arbitrary native isolated squares.

Fix actual W2 prime r≥5 of exact depth2, fixed dyadic P with B=2^P≠−1 modr, F=B+1, δ=ord_r2. Let a→∞ through primes. The pure layer L(a)=Φ_(2Par)(2)=M_a/M_1 (M_a=(B^{ar}+1)/(B^a+1)) has every factor q native ord_q2=2Par for all sufficiently large a. Indeed nonnative q can only be r or a; q=r excluded since ord_r2 fixed and a grows (also B^a+1 unit, as a coprime δ and B≠−1); q=a would have fixed order2Pr and hence divide fixed 2^{Pr}+1, impossible for large a. Thus q>2Par, write q=1+2Par t, square depths are genuine W.

Work in each of the finitely many reduced residue classes a≡s modδ. Analytic extension B_a=ω^s exp(a log b), with ω Teich(B), b=B/ω, C=2^{r−1}, and M_a=1+[B_a/(B_a+1)](exp(Pa log C)−1), as before. B^s+1≠0 modr: raising to a residue coprime to δ preserves the order of B, and B≠−1. Put c_s=f B^s/[2(B^s+1)] in F_r, c_1 similarly; c_1≠0. Log L(a)=log M_a−log M_1 is r² times integral analytic, mod r³ gives 2P r²(c_s a−c_1). Congruences on actual factor logs are valid at every a.

Choose positive integers K,E with K≤E<r, and real A,θ satisfying
   0<A, 0<θ<1,  A K<θ,  A(K−1)<θ/2.                     (1)
Then a set of relative density one among prime amplifiers a has the following actual primitive-layer property. Let j(a)=ceil(θ log_r a). Consider every actual prime factor q=1+2Par t of L(a) with v_r(t)<j(a). It is IMPOSSIBLE that this entire non-deep-splitting bank has all of:
   at most K DISTINCT primes,
   total valuation mass Σ e_q≤E,
   all indices t≤a^A.
Thus at least one bound fails for almost all prime amplifiers. In particular if only the singleton square owner p^e (e≤E) is outside the indicated deep splitting and every other companion index divisible r^{j(a)}, that owner must have t>a^A for every fixed A<θ<1; for e=2 its actual height p>2Pr a^{1+A}, near a². For at most two distinct low factors, A can approach1/2, irrespective multiplicities bounded by E; prior crude tuple count would give only A<1/(2E).

### 1. Improved modular count by eliminating one index

Fix m≥1 and T≥1. On a fixed δ-class, count unit a residues modr^m for which there can be an actual low tuple with k distinct indices 1≤t_i≤T, positive depths e_i, Σe_i≤E<r, and all other indices divisible r^{m+1}. By the factor log identity (Part I), necessary
   G(a, t_1,...,t_k)=[log L(a)−Σ_i e_i log(1+2Par t_i)]/(2P r²)=0 modr^m,
and Σ e_i t_i≡0 modr. For k=0, log L/(2P r²) modr=c_s a−c_1, so at most1 residue class modr^m by a simple root.

For k≥1 fix all depths and all but one index, say t_1 is free. The first moment fixes t_0 modr in {0,...,r−1} by
   e_1 t_0 ≡ −Σ_(i≥2)e_i t_i modr,
because e_1 is unit (E<r). Write t_1=t_0+r z with z in a contiguous integer interval of length ≤T/r+1. Put
   W(a)=log L(a)−Σ_(i≥2)e_i log(1+2Par t_i),
   t_*(a)=[exp(W(a)/e_1)−1]/(2Par),  z_*(a)=(t_*(a)−t_0)/r.
For each unit a residue branch these are integral analytic: W all coefficients divisible r, exp converges, dividing by r leaves integral coefficients and 1/a analytic on a unit branch. Modr t_*≡−Σ_(i≥2)e_i t_i/e_1=t_0 as formal coefficient reduction (the initial W/r term is −2Pa Σ e_i t_i), so dividing difference by r still integral analytic. Equivalently the exp expansion writes t_* as this constant plus r times integral analytic on every unit branch.

The exact equation G(a,t_*(a),...) is zero by log-exp and the definition. Any actual tuple satisfying G=0 modr^m necessarily has z≡z_*(a) modr^m: the difference of the two log values, divided by r², has the same r-depth as z−z_*(a), because their unit ratio is 1+(2Pa r²(z−z_*))/(1+2Par t_*), logarithm preserves valuation on r² principal units, and e_1,a,P units. Thus counting solutions of the single congruence z_*(a)≡z suffices.

Define S2=e_1 t_0²+Σ_(i≥2)e_i t_i² modr and K0=(e_1 t_0+Σ_(i≥2)e_i t_i)/r integer. Reduction of the analytic equation for z_*(a) gives
   z_*(a) ≡ e_1^(-1)[ P S2 a + c_s−K0 − c_1/a ] modr.
This holds as formal analytic reduction on each unit branch; division by a is valid there. Consequently
   z_*'(a) ≡ e_1^(-1)[P S2+c_1/a²], 
   z_*''(a) ≡ −2c_1/(e_1 a³) ≠0 modr.
The second derivative is a unit EVERYWHERE, independent of fixed other indices.

### 2. Root mass bound over a short interval of target integers

On any unit residue branch a≡a0 modr either z_*'(a0) unit or it is 0 modr. In the first case z_* is isometric there: difference quotient is integral and unit modr by convergent integral power series. Every fixed target z modr^m has at most one class a.

In a critical branch Hensel on z_*' (its derivative z_*'' unit) gives unique α∈a0+r Z_r with z_*'(α)=0. Taylor expansion around α with integral coefficients gives
   z_*(a)=z_*(α)+(a−α)^2 U(a),
where U(a) integral analytic, U(α)=z_*''(α)/2 unit and U(a)/U(α)≡1 modr in the branch. The analytic square root V(a)=sqrt(U(a)/U(α)) in 1+r Z_r exists by convergent binomial series (or Hensel), and has integral branch coefficients / is Lipschitz. Then y=(a−α)V(a) is an isometry on the branch: difference of y for a,b is (a−b)V(a)+(b−α)(V(a)−V(b)), second term has strictly higher valuation than first. As it maps the residue branch into r Z_r, the induced map modr^m is a bijection by equal finite cardinalities. Thus exact quadratic normal form
   z_*(a)=z_*(α)+U(α) y².
This is just the ordinary p-adic quadratic Morse change, derived explicitly.

Let I be the contiguous target interval of length Z≤T/r+1. For each d with 1≤d and 2d<m, at most Z/r^{2d}+1 integers z∈I satisfy z≡z_*(α) modr^{2d}. If their difference has exact valuation2d, solving y² modulo r^m has at most2r^d classes y (write y=r^d y0, solve unit equation modr^{m−2d}, at most2 roots and r^d lifts). If target difference has odd valuation, no roots. For target residue equal to center modr^m, at most r^floor(m/2) classes y (regardless of its number of representatives in I). Hence total union size in a critical branch is
   ≤ Σ_{1≤d≤(m−1)/2} 2r^d(Z/r^{2d}+1)+r^floor(m/2)
   ≪_r Z+r^{m/2}.
Simple branches cost at most Z, and r fixed branches. Therefore for each fixed choice of other k−1 indices the number of forbidden a modr^m for which ANY t_1≤T could make the congruence hold is O_r(T+r^{m/2}).

Summing T^{k−1} choices, finite depth lists with total≤E, and k≤K (duplicates overcount harmless), the total forbidden class count on each δ residue is
   O_{r,E,K}(T^K + T^{K−1} r^{m/2}).                    (2)
This improves the prior union bound T^E r^{m/2}. The analytic argument requires e_i units, ensured by E<r, which is harmless for fixed small number of repeated owners and a fixed W rank r.

### 3. Density-one across prime amplifiers

On dyad X<a≤2X choose T=ceil((2X)^A), m=floor(θ log_r X)−1, large and positive. If the actual profile violates the desired conclusion for j(a)=ceil(θ log_r a), then the smaller non-deep bank cutoff m+1≤j(a) also has at most K primes, mass≤E, indices≤T; all outside that smaller bank split to r^{m+1}. Thus the modular count (2) applies.

Each forbidden a residue modr^m and δ-class gives one CRT class mod δ r^m (possibly non-reduced; those contain at most O(log(δr)) primes dividing modulus, negligible). For reduced classes, Brun–Titchmarsh on interval [X,2X] gives O_r(X/(r^m log X)), because θ<1 and fixed δ. Summing (2) over fixed δ classes gives total bad-profile primes
   O(X^{1+AK−θ}/log X + X^{1+A(K−1)−θ/2}/log X)
with constants depending only on fixed r,P,E,K,A,θ; floor and ceilings affect constants. Under (1) these are o(X/log X). Summing dyads gives relative prime density zero for bad profile (power savings in both exponents), hence claimed density-one property. No GRH, abc, or hypothesis on distribution of W primes is required because r is a fixed actual known W2 rank (e.g.1093). Primes a eventually unrestricted across reduced δ classes, no CRT self-selection needed.

This is a direct arithmetic profile exclusion for actual full native primitive layers, but it does not assert generic owners lie in the non-deep bank or that bank has bounded K,E, nor that all its indices are low. The fixed-shift squarefree-infinitude and generic isolated square questions remain open. No priority claim.

## Part III. Reproducible exact arithmetic certificate

The [standard-library checker](../checks/fermat-native-amplifier-profile-check.py) uses a recursive Lucas primality certificate for the actual prime amplifier a=36893488154833075949 and r=1093, P=1. It verifies the exact base-two Wieferich depth 2, order δ=364, and a≡1 modδ, a≡2 mod r². For a putative profile of total valuation mass at most 3 and every non-deep index t≤1092 (other indices divisible by r³), only 183 ordered-as-nondecreasing tuples survive the first-moment and quadratic reductions; the exact cyclotomic product modulo r⁴ rejects all 183. All actual factors are native (as in Part I). Consequently either at least four multiplicities are outside the r³ splitting sector, or some such factor has t≥1093. This is a finite congruence certificate not requiring factorization of the full cyclotomic integer. The second check verifies the exact quadratic critical-branch image sizes (547 images among 1093 lifts) at P=2, e₁=2, other ordinary index 1, and the simple branch's full 1093 images. Both checks executed successfully; the finite checks illustrate rather than replace the analytic proof.
