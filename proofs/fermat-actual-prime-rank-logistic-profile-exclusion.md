# Density-one low-index profile exclusion on the actual prime-rank plus rows

AI-assisted partial proof, 29 December 2026. Unlike the [amplifier-profile theorem](fermat-native-amplifier-low-profile-exclusion.md), the index here is itself a variable prime Q, not multiplied by a fixed Wieferich prime. The proof uses only actual prime factor logs, elementary p-adic interpolation and Brun–Titchmarsh. It clears near-quadratic heights for a sole low-splitting-index factor, two factors have a near-three-halves profile bound by a direct quadratic normal form, and for more factors we give a uniform bounded-tuple version using the Hankel rank of a logistic generating function. Ordinary companions need not have bounded number or height in the deep-splitting sector. Unrestricted singleton square owners remain open.

## 1. Exact setup and claims

Fix a dyadic integer P≥1, B=2^P, and an auxiliary odd prime p≥5 with p∤B+1. Write δ=ord_p(B), h=v_p(B^(p−1)−1)>0, so log_p B has exact valuation h. We consider variable primes Q≡1 modδ, sufficiently large Q>max(p,B+1), and their actual normalized plus row
  M_Q=(B^Q+1)/(B+1)=∏_i r_i^{e_i}.
All its prime factors have ord_{r_i}(2)=2P Q: the only lower-order factors were in B+1 and have unchanged valuations by LTE, since Q>B+1. Accordingly r_i=1+2P Q t_i with integer t_i≥1, and r_i>p. For fixed 0<θ<1 define m(Q)=ceil(θ log_p Q). Call a factor low if v_p(t_i)<m(Q); deep factors have r_i≡1 modp^{m(Q)} and, since ord_{r_i}(2)=2P Q is prime to p, split completely in Q(ζ_{p^{m(Q)}},2^{1/p^{m(Q)}}). The term “low” does not itself restrict index size.

**Theorem A (one low factor).** Fix 0<A_0<θ<1, and an integer E<p. On a set of relative density one among primes Q≡1 modδ, the entire low bank cannot have at most one distinct factor, total multiplicity at most E, and every low index t≤Q^{A_0}. In particular if an actual singleton repeated owner r^e, 2≤e≤E, is the only low factor (every other factor deep), then for relative-density-one ranks it has t>Q^(1−ε), hence r>2P Q^(2−ε), taking A_0=1−ε, θ>A_0 for 0<ε<1. No assumption on the number, multiplicities or heights of the deep factors is required. The same alternative of an empty low bank occurs only on relative-density-zero ranks.

**Theorem B (bounded low tuple).** Let K≥1,E<p and J≥K, J≤p−2. Put
  a_j=[z^{j−1}] B/(e^z+B),  1≤j≤J,
regarded as rational or p-integral numbers (p>J and p∤B+1). Suppose some (K+1)-by-(K+1) Hankel minor of the entries a_{i+j+1} with subscripts≤J is nonzero modp. If 0<A_0 K<θ/J and θ<1, then on a set of relative density one among primes Q≡1 modδ the entire low bank cannot have simultaneously at most K distinct factors, total multiplicity≤E, and all indices≤Q^{A_0}.

For every fixed P,K there exists such a finite J and all but finitely many p satisfy the hypothesis, after increasing p beyond J+2 and excluding the denominators, because B/(e^z+B) is not rational (as a meromorphic complex function it has infinitely many distinct poles). Infinite Hankel matrix rank is therefore infinite: finite rank of the Hankel columns, invariant under the left shift, would give a constant-coefficient recurrence and a rational generating function. Hence some finite minor of size K+1 is nonzero over Q.

For the explicit old Wieferich primes 1093 and 3511, both h=2 and P=1, exact modular elimination below certifies that the leading (K+1)-by-(K+1) minors are nonzero with J=2K+1 for every 1≤K≤544 at p=1093, and every 1≤K≤699 at p=3511. Thus in these examples one may take A_0 K<θ/(2K+1). The bounds are sharper for K=1 by Theorem A. We do not assume a density theorem for Wieferich primes; the two fixed examples can be verified by modular exponentiation, and the proof also works at ordinary p.

## 2. Common p-adic factorization constraint

Write L=log_p B, L_0=L/p^h∈Z_p×. On the fixed tame exponent class Q≡1 modδ we have the honest analytic interpolation
  Y(Q)=B exp((Q−1)L),  M(Q)=(Y(Q)+1)/(B+1).
Here Y agrees with B^Q at the actual integer Q in that tame class; this follows by separating the Teichmüller part of B, whose order divides δ. For every Q∈Z_p the analytic M(Q) lies in 1+p^h Z_p, and its logarithm is analytic. On each unit residue branch Q=q_0+p z, 1≤q_0≤p−1, z∈Z_p, all factors 1+2P Q t_i of a feasible tuple are p-units (exclude any t_i with 1+2P q_0 t_i≡0 modp). Their principal logarithms are likewise analytic there, with the constant Teichmüller part killed.

At smaller cutoff m≤m(Q), if the bank at the specified cutoff m(Q) satisfies the bounded profile, so does the sub-bank of all factors with v_p t_i<m. Every omitted factor has log_p(1+2P Q t_i)∈p^mZ_p, regardless of its multiplicity. Thus for its actual low tuple
  G(Q)=log_p M(Q)−Σ e_i log_p(1+2P Q t_i)≡0 modp^m.            (1)
Only the low tuple appears on the right; there is no claim about untracked companion indices. This exact identity is the input to both sieves.

## 3. One-factor inversion

For a nonempty tuple with one index t and exponent 1≤e≤E<p, fix the Q branch modulo p and the Teichmüller part ω of 1+2P Q t. There are at most p−1 choices. Since log is an isometry on 1+pZ_p and e is a unit, equation (1) implies
  t≡t_*(Q):=(ω exp(log M(Q)/e)−1)/(2P Q) modp^m.          (2)
The interpolant is integral analytic on every unit branch. If ω≠1, reduction gives t_*≡(ω−1)/(2P Q) modp as a function on that branch, with derivative −(ω−1)/(2P Q²) a unit. This derivative statement is literal for integral analytic power series in increments of Q: the exponential correction has all nonconstant coefficients divisible p^h. Therefore for Q,Q' in the same branch, the difference quotient of t_* is a unit modulo p, so (2) gives at most one Q residue modulo p^m per target t.

If ω=1, then t_*∈p^h Z_p, with integral analytic normalized function v_*=t_*/p^h. Its leading reduction is
  v_*(Q) ≡ B L_0/[2P e(B+1)] · (1−1/Q) modp.
Indeed M(Q)=1+B/(B+1)(exp((Q−1)L)−1), look at the linear term after division by p^h. This identity holds for power series coefficients on a unit branch and its derivative is a unit. Hence v_* is isometric on the branch. For m>h, (2) requires p^h|t and allows at most one class modulo p^{m−h} for Q, i.e. at most p^h classes modulo p^m. All constants depend only on fixed parameters, not t,m. For the empty tuple, log M(Q) has exact valuation h+v_p(Q−1) (including infinity at Q=1), by the exponential and logarithm isometries and p∤B+1. Thus (1) requires Q≡1 modp^{m−h} for m>h, again O(p^h) classes modp^m.

Consequently permitting any 1≤t≤T, multiplicities≤E and all unit branches yields O_{p,P,E}(T+1) bad residue classes modp^m. For dyad X<Q≤2X take T=ceil((2X)^{A_0}) and m=floor(θ log_p X). The bad residues are combined with Q≡1 modδ by CRT (δ|p−1). Brun–Titchmarsh on [X,2X] gives O_{p,P,E,θ}(X/(p^m log X)) primes per reduced class, because δp^m≪X^θ (nonreduced residues have only primes dividing the fixed δp). Thus all primes with the bad profile number
  O_{p,P,E,θ}(X^{1+A_0−θ}/log X)=o(X/log X).
PNT in the fixed δ-class and summing dyads yield Theorem A.

## 4. Derivative moment separation for bounded tuples

We prove uniform root counts for (1) on each Q branch. Fix a tuple of at most K distinct t_i and multiplicities with positive sum≤E<p. Put d=min_i v_p(t_i), with d=∞ for an empty tuple, and ρ=min(d,h). Fix q_0 on a unit branch, and write
  y_i=2P t_i/(1+2P q_0 t_i).
For j≥1, the j-th Q derivative of the factor log at q_0, divided by (-1)^{j−1}(j−1)!, equals y_i^j. The analogous M derivative is L^j κ_j(Y(q_0)) divided by that same signed factorial, where κ_j(Y)=(Y d/dY)^{j−1}(Y/(1+Y)). Its denominator is a power of 1+Y, a p-unit; it has integer-polynomial numerator. For 1≤j≤J<p its valuation is at least hj, and after division by p^{hj} its reduction is L_0^j a_j. (Replace z by −z in the Taylor series for the derivative of log(1+B e^z): that derivative becomes B/(e^z+B), giving exactly the signed normalized coefficients a_j.)

If d<h, group all t_i of depth d by the nonzero residue of y_i/p^d. The group weights are positive integers with total≤E<p, so none vanishes modp. There are at most K distinct nonzero residues u_l; their first K upper-bounded moments Σ weight_l u_l^j cannot all vanish modulo p because the square submatrix with j=1,…,number of groups is a Vandermonde times a diagonal of units. At some j≤K a normalized factor moment therefore has exact depth dj, and the M moment has strictly higher depth hj. This gives v_p G^(j)(q_0)=ρj since the factorial is a unit.

If d>h or the tuple is empty, the first M derivative has exact depth h, with unit leading coefficient L_0 B/(B+1), while the factor derivatives have higher depth. Thus the same conclusion holds with j=1.

If d=h, reduction of the normalized moment after dividing by p^{hj} gives on the factor side
  Σ e_i (y_i/p^h)^j modp.
If all derivatives for 1≤j≤J had valuation>hj, these moments would equal L_0^j a_j for every such j. Any Hankel minor of size K+1 of the factor moments vanishes, being a sum of at most K rank-one matrices; multiplication of the M Hankel minor's entries by L_0^{i+j+1} preserves its rank (diagonal unit row and column scalings). This contradicts the hypothesis. Hence some j≤J again has exact depth ρj. This argument is uniform in the actual magnitude and inter-prime differences of the bounded indices; only their distinct count and positive multiplicity mass matter.

## 5. Uniform analytic degree and root count

In the local variable z=(Q−q_0)/p, write G(q_0+pz)=Σ c_j z^j. The just-proved derivative separation gives some j≤J with v_p(c_j)=(ρ+1)j ≤(ρ+1)J, because j! is a p-unit. The factor-log coefficients of degree j≥1 have valuation at least (d+1)j−v_p(j) (ignore them if the tuple is empty), from the series log(1+p y_i z). The M-log coefficients have valuation at least
  (h+1)j−v_p(j!)−max_{1≤k≤j}v_p(k).
Indeed M(q_0+pz)/M(q_0)=1+U(exp(pLz)−1) with U a p-unit; in the composed logarithm, each term of total degree j has denominator a product of factorials of total arguments summing to j, and a logarithmic denominator k≤j. Their combined valuation is at most v_p(j!)+max_{k≤j}v_p(k). For j<p both are zero, and for j≥p each is at most (j−1)/(p−1).

For J<j<p, both coefficient bounds are > (ρ+1)J. For j≥p and ρ≥1 they are at least (ρ+1)j−2(j−1)/(p−1), an increasing lower bound in j with value (ρ+1)p−2 at j=p, strictly greater than (ρ+1)J since J≤p−2. If ρ=0, the factor coefficients are instead at least j−(j−1)/(p−1) ≥p−1>J and the M coefficients at least 2j−2(j−1)/(p−1)≥2p−2>J. Hence all tail coefficients past J have valuation strictly greater than (ρ+1)J. The series coefficients tend to zero p-adically. Let c=min_j v_p(c_j)≤(h+1)J and let D≤J be the largest index attaining c. If D=0, there are no roots modulo p^m for m>c.

For D≥1 put L_m=ceil((m−c)/D) (we only need m>(h+1)J). If D+1 roots in z had distinct residues modulo p^{L_m}, their divided difference of order D would be a sum of G-values divided by products of D pair differences. Each summand has valuation ≥m−D(L_m−1)>c. But the divided difference of the power series equals c_D plus terms from coefficients of degree>D, all of valuation>c: the divided difference of a monomial of degree j≥D is a polynomial with integer coefficients in the D+1 input variables, equal to 1 when j=D. This identity follows from interpolation or the complete homogeneous symmetric polynomial formula, and extends to the convergent analytic series by its coefficient valuations. The divided difference consequently has exact valuation c, contradiction. Therefore roots occupy at most D residues modulo p^{L_m}; modulo p^m in z their total number is O_{p,h,J}(p^{m(1−1/J)}), since c≤(h+1)J and D≤J. They correspond to at most this many Q classes modulo p^{m+1} on the fixed branch. This proves the uniform count without assuming simple roots.

On dyad X<Q≤2X choose T=ceil((2X)^{A_0}), m=floor(θ log_p X), as before. There are O_{K,E}((T+1)^K) distinct possible low-index tuples, with finitely many multiplicity lists and p−1 branches. The above count and CRT therefore give O_{p,P,K,E}(T^K p^{m(1−1/J)}) forbidden Q classes modulo δp^{m+1}. Brun–Titchmarsh counts O_{p,P,θ}(X/(p^m log X)) primes per class. Hence total bad-profile primes number
  O_{p,P,K,E,θ}(X^{1+A_0K−θ/J}/log X).
This is o(X/log X) under Theorem B's strict inequality, proving the density-one conclusion by PNT in the fixed class and summing dyads.

## 6. Finite exact modular certificate

For P=1, B=2, the sequence a_1,a_2,… is the series of 2/(e^z+2). With m_coeff=2K, compute coefficients c_j=a_{j+1}, j=0,…,m_coeff via
  E_j=1/j! modp,
  c_j=[2·1_{j=0}−Σ_{i=1}^j E_i c_{j−i}]/3 modp.
For every k≤K the leading Hankel matrix is (c_{i+j})_{0≤i,j≤k}. An exact elimination without pivot changes suffices to certify ALL leading minors simultaneously: successive nonzero pivots imply that the leading k+1 determinant is the product of the first k+1 pivots. The following standard-library algorithm reproduces the exact check (all arithmetic modulo p):
```python
def certificate(p, K):
    N=K+1
    inv=[0,1]+[0]*(p-2)
    for i in range(2,p):
        inv[i]=(- (p//i)*inv[p%i])%p
    E=[1]
    for j in range(1,2*N):
        E.append(E[-1]*inv[j]%p)
    c=[]
    for j in range(2*N):
        c.append((2*(j==0)-sum(E[i]*c[j-i] for i in range(1,j+1)))*inv[3]%p)
    H=[[c[i+j] for j in range(N)] for i in range(N)]
    det=1; dets=[]
    for i in range(N):
        pivot=H[i][i]
        assert pivot != 0, (p,i)
        det=det*pivot%p
        dets.append(det)
        for j in range(i+1,N):
            f=H[j][i]*inv[pivot]%p
            for k in range(i,N):
                H[j][k]=(H[j][k]-f*H[i][k])%p
    return dets
```
Exact modular elimination gave:
* p=1093, K=544: all 545 leading minors nonzero; first five determinants 365,931,546,220,940; last five at K=540,…,544 are 165,717,111,581,1058; sum of all leading determinants ≡273 mod1093.
* p=3511, K=699: all 700 nonzero; first five 1171,260,3035,1938,831; last five are 1540,3088,1666,1152,3175; sum ≡1130 mod3511.
The sequences computed through 2K+1 remain below p, so every factorial denominator is invertible. For each p and all K in the respective range, J=2K+1≤p−2 meets the hypotheses. These are illustrative exact auxiliary finite-field certificates, not computations of the full prime-rank squarefreeness.

## Addendum: two-factor inverse and the quadratic bound on prime-rank rows

Theorem B's general tuple bound can be substantially improved for K=2, without any Hankel hypothesis. Under the setup of Theorem A, fix E<p, 0<A_0<θ/2. Then on a relative-density-one set of prime ranks Q≡1 modδ, the entire low profile cannot have at most TWO distinct factors, total multiplicity≤E, and both indices≤Q^{A_0}. In particular, when there are exactly two low factors including a singleton repeated owner, at least one of those actual factors must exceed the near-Q^{3/2} height (for A_0 arbitrarily close to 1/2); the statement does not identify which.

Proof. Tuples of zero or one factor are already covered by Theorem A. For two factors set C=2P, fix t₂≤T, multiplicities e₁,e₂ with e₁+e₂≤E, a unit Q-branch and the admissible Teichmüller parts ω₁,ω₂ of the actual factors (finitely many choices). Write c=e₂/e₁∈Z_p, so c and c+1 are units. Equation (1) gives
  t₁≡ t_*(Q)=(f(Q)−1)/(C Q) modp^m,
  f(Q)=ω₁ exp((log M(Q)−e₂ log(1+C Q t₂))/e₁).
Here all functions have integral analytic power series in increments within the branch. In particular (1+C Q t₂)^(-c) can be expanded around a unit argument using binomial coefficients in Z_p; the Teichmüller part is held fixed.

If t₂ is a p-unit, set y=C t₂/(1+C Q t₂). Since the logarithmic M derivatives are p-divisible, reduction of the exact derivatives gives
  f'/f≡−c y,    f''/f≡c(c+1)y² modp.
Hence f'' is a unit. The identity
  t_*''=f''/(C Q)−2 t_*'/Q
shows that on a critical branch where t_*'≡0 modp, t_*'' is a unit, while on any other branch its first derivative is a unit. If t₂ is not a unit and ω₁≠1, then the numerator has nonzero reduction ω₁−1 and f'≡0, so t_*'≡−(ω₁−1)/(C Q²) is a unit.

The remaining case d=v_p(t₂)≥1 and ω₁=1 has ω₂=1 too. Now
  f(Q)=M(Q)^(1/e₁) (1+C Q t₂)^(-c).
Let D₀=min(2d,h)≤h and β=B L_0/(e₁(B+1)), a p-unit. By expanding the two factors to first order in L and second order in t₂, the function
  z_*(Q)=(t_*(Q)+c t₂)/p^{D₀}
is integral analytic. Its reduction modp on a unit branch, as a power series in increments of Q, is
  1_{2d=D₀} [c(c+1)C/2]·(t₂²/p^{D₀}) Q
    +1_{h=D₀} (β/C)·(1−1/Q).
To justify this coefficientwise, M(Q)^(1/e₁)=1+β p^h(Q−1)+terms divisible by p^{2h} on each branch (p≥5), and (1+C Q t₂)^(-c)=1−c C Q t₂+[c(c+1)/2] C² Q² t₂²+terms divisible p^{3d}. Their cross terms have depth≥h+d, all of the displayed remainders exceeding D₀. Division by C Q is division by an integral analytic unit. At least one indicated coefficient is a unit. If only one is present, the first derivative is a unit. If both are present, reduction has form A Q+D(1−1/Q) with A,D units, and on a branch where its first derivative vanishes modp the second derivative −2D/Q³ is a unit. Thus in every case the original function or a normalization by a bounded p-power (D₀≤h) has either first derivative a unit or second derivative a unit at a critical branch.

For precision, the target-counting fact in these branches is as follows. For an integral analytic F on q₀+pZ_p with F' unit modp, it is isometric on the branch, so a consecutive interval of real integer targets of length T has O(T) preimage residue classes at any level M. The interval may be translated by a fixed element of Z_p, with the same bound. If F'≡0 and F'' unit there, Hensel gives a unique α in the branch with F'(α)=0. Taylor expansion in the branch is
  F(Q)=F(α)+(Q−α)² U(Q)
with U(α)=F''(α)/2 a unit and U(Q)/U(α)≡1 modp. Its integral analytic square root W(Q) exists by binomial expansion, and y=(Q−α)W(Q) is isometric on the branch (the term from the change of W has strictly higher valuation than the direct change of Q). It is bijective on the residue classes of this branch at every level by equal cardinalities. Thus solving F(Q)≡ target mod p^M reduces to the quadratic congruence U(α)y²≡target−F(α). For targets with exact difference depth 2d<M, d≥1, there are at most 2p^d roots per target, and the translated interval has at most T/p^{2d}+1 such possible targets. Summing over d yields O(T+p^{M/2}); odd valuations give no roots. Targets congruent to the center mod p^M form a single target residue, with at most p^floor(M/2) roots. This proves the claimed interval preimage bound in the critical branch as well.

In the normalized z_* case, for m>h the target condition requires t₁+c t₂∈p^{D₀}Z_p and becomes
  z_*(Q)≡(t₁+c t₂)/p^{D₀} mod p^{m−D₀}.
The eligible integer t₁ form an arithmetic progression of step p^{D₀}, so the targets constitute just such a translated integer interval of length ≤T/p^{D₀}+1. Lifting the Q classes back to modulus p^m costs at most p^{D₀}≤p^h, a fixed constant. In all cases, therefore, each fixed t₂ contributes O_{p,h,E}(T+p^{m/2}) forbidden Q residue classes mod p^m when t₁ ranges through 1,…,T. The finitely many branches/parts and multiplicity choices do not change the bound.

Summing the ≤T choices of t₂, and adding the zero- and one-factor profiles, gives O_{p,P,E}(T²+T p^{m/2}) residue classes. The same dyadic CRT and Brun–Titchmarsh as before bounds bad-profile primes by
  O(X^{1+2A_0−θ}/log X + X^{1+A_0−θ/2}/log X),
which is o(X/log X) for A_0<θ/2. This proves the two-factor improvement. It still leaves unrestricted low companion banks and high owners possible.

### Generalized quadratic sectors with more low factors

The same inverse argument gives a stronger bounded-tuple theorem on specified low-index residue sectors. Suppose K≥2, E<p, and the entire low tuple admits a choice of one free index t₁ such that either

(i) the remaining p-unit indices all lie in one nonzero residue class modp (at least one exists); or

(ii) none of the remaining indices is a p-unit, and all of their depths are ≥ceil(h/2).

Then for
  A₀K<θ,   A₀(K−1)<θ/2
the conjunction of this sector condition, ≤K distinct low factors, total multiplicity≤E, and every index≤Q^{A₀} is excluded on a set of relative density one among the same actual prime ranks. If the inverse is isometric rather than quadratic in the following cases, the stronger single condition A₀K<θ suffices: no p-unit partners and a p-unit free index, or no p-unit partners and every partner depth strictly exceeds h/2. In particular at an exact-depth-two auxiliary p, every low tuple with at most two p-unit indices is in the quadratic sectors (choose a unit index free if present; otherwise (ii)). A tuple with all unit indices in the same nonzero residue class is also covered at depth two. This improves the generic Hankel bound in these specified sectors, not in all configurations.

Proof. Freeze the K−1 or fewer other indices and multiplicities, and use
   f=ω₁ exp((log M−Σ_{j≥2}e_j log(1+C Q t_j))/e₁),   t_*=(f−1)/(CQ).
If (i) holds, set c_*=Σ_{j≥2,p∤t_j} e_j/e₁. This and c_*+1 are p-units because total positive multiplicity is <p. The mod-p logarithmic derivatives of all the unit partners are the same y=Ct_j/(1+CQt_j) because their residues agree; other partners and M contribute zero to the first two normalized derivatives modulo p. Thus f'/f≡−c_* y and f''/f≡c_*(c_*+1)y² is a unit, giving the same derivative-unit or critical second-derivative-unit alternatives as above.

If no partner is a unit and ω₁≠1, the derivative of t_* is a unit as before, without any further depth hypothesis. If (ii) holds and ω₁=1, put c_j=e_j/e₁, S₁=Σ_{j≥2}c_j t_j, S₂=Σ_{j≥2}c_j t_j², and d=min_{j≥2} v_p(t_j). Then the quadratic expansion of ∏(1+C Q t_j)^(-c_j) is
  1−C Q S₁ + (C²Q²/2)(S₁²+S₂) + O_p(p^{3d}),
coefficientwise in local increments. This follows by multiplying the binomial expansions (or formal logarithm and exponential at the quadratic term). Since 2d≥h, after multiplying by M^(1/e₁), subtracting the constant −S₁ in t_*, and normalizing by p^h, the reduction is
  [C(S₁²+S₂)/(2p^h)] Q + (β/C)(1−1/Q),
with β=B L₀/[e₁(B+1)] a unit. The first coefficient may vanish modulo p, but the second is a unit. Hence the derivative is either a unit or the second derivative is a unit at a critical branch; when 2d>h only the second term remains, giving the isometric case. The target arithmetic progression after normalization is translated by S₁, again yielding the same interval count. All normalization costs are bounded by p^h.

Thus each fixed list of the other indices contributes O(T+p^{m/2}) forbidden Q classes, or O(T) in the isometric cases. Summing O(T^{K−1}) choices gives O(T^K+T^{K−1}p^{m/2}), or O(T^K), respectively. The sector hypotheses persist on passing to the sub-bank at a smaller cutoff, after choosing a new free index if needed: removal cannot introduce a second nonzero unit residue among the partners or decrease their depths; if a unit free index was present it survives all positive cutoffs. The same dyadic CRT and Brun–Titchmarsh finish the assertions.

## Corollary: simultaneous old-owner contact symbols and next prime-rank restrictions

Take any fixed actual native owner p of 2^n+1 with n≥2 and repeated depth h≥2. Use the [exact old-factor symbol allocation and amplified-row theorem](fermat-rational-depth-detector-cross-row-companions.md) to choose k≥h−1 and any finite admissible rank-depth menu; it gives a positive-density family of actual new companion primes q. That construction makes q≡1 mod2n: for each odd factor ℓ^b||n it forces q−1 divisible by ℓ^b, and its dyadic congruence has v₂(q−1)≥v₂(2n). Hence all those q satisfy the tame class q≡1 mod ord_p(2). For the present theorem choose P=1, B=2 (p>2n≥4 so p∤3). The relative-density-one profile restrictions apply to the independent prime-rank rows M_q=(2^q+1)/3 for all but a relative-density-zero subset of this family, leaving its original positive density unchanged. These q still have every prescribed old-support symbol, and their separate amplified exponent m_q inherits the original p-contact at exact depth h+k.

Consequently under hypothetical eventual nonsquarefreeness of the plus rows, the independent row at almost every prime-rank q in this cross-row companion family must carry another repeated prime. If that repeated factor is the sole low one with depth ≤E<p, its actual height exceeds q^{2−ε} for every fixed ε>0 as above; otherwise it or some other actual companion leaves the specified low-profile sector. The general and quadratic-sector bounds can be imposed simultaneously for any fixed eligible parameters, since discarding finitely many relative-density-zero sets preserves the family density. This ties genuine old-contact residue choices to restrictions on genuinely new prime-rank rows rather than merely on formal candidate factors. It does not rule out a large new square owner or a profile with many ordinary low factors.

## Scope

The actual low bank may have unrestricted distinct count, unrestricted multiplicity mass, or a genuinely high-index factor. In particular a singleton square owner can coexist with many nonsplitting ordinary companions. This theorem neither forces the unique repeated owner itself to be low nor bounds the low bank of ordinary primes, so it does not prove any fixed-shift squarefree-infinitude case.
