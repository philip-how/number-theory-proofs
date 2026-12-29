# Fixed-degree factorial division index on a density-one-third set of actual rows

29 December 2026. AI-assisted arithmetic note; no priority claim. Applies the previously proved exact rational division polynomial discriminant and global local-place field discriminants to a fixed division prime at actual factorial rows. This gives a deterministic minimum-index criterion for squarefree fixed shifts on an infinite positive-density set, not an assertion that the minimum occurs infinitely often.

**Theorem.** Fix any nonzero signed integer c and any prime ℓ≥5 with ℓ∤c. Restrict n to the set
 S_ℓ={n≥1: 3|v_ℓ(n!)}.
It has counting function X/3+O_ℓ(√X). For all sufficiently large n in S_ℓ write
 n!=a b³, n!+c=Tz²>0, K=Q(√T),
 B=ca², N=ab, A=N³+B=a²(n!+c), E:y²=x³+B,
 P=(N,az√T).
Here a positive cubefree, T positive squarefree. Put Q=ℓ², M=Q−1, E₀=M(2Q−3)/12 and let U be the x-coordinate of any [ℓ]-preimage of P. The rational x-fiber polynomial
 f(X)=φ_ℓ(X)−N ψ_ℓ(X)²
is monic and irreducible, of fixed degree Q, by the [actual prime division theorem](factorial-prime-division-parity-discriminants.md). Let L=Q(U), and e_q=v_q(a), c_q=v_q(c) for each rational prime q (valuations of a nonzero signed integer mean valuations of its absolute value).

For every internal q≤n define d_q as follows, entirely in terms of n!, c, a, and ℓ, without unknown exterior factors. Write
 D_q^*=c_q+2e_q+3(c_q mod 2).
- At q=ℓ, d_q=Q−2 if ℓ≡2 mod3, or d_q=ℓ(ℓ−2) if ℓ≡1 mod3.
- At q≥5, q≠ℓ, set t_q=6/gcd(6,D_q^*) (gcd(6,0)=6). Then d_q=M(1−1/t_q).
- At q=2 put t₂=3/gcd(3,2+D₂^*). Then d₂=M(1−1/t₂).
- At q=3, if c a² is a cube in Q₃, d₃=3M/4. If 3∤(c₃+2e₃), d₃=23M/12. Otherwise d₃=5M/4. The cube test for c a² is exactly 3|v₃(ca²) and its 3-adic unit part congruent ±1 mod9.

Define the explicit internal index integer
 I_int(n,c,ℓ)=∏_(q≤n) q^{
    [M·1_(q=2)+Q·1_(q=ℓ)+E₀ v_q(432)+(QM/3)(c_q+2e_q)−d_q]/2 }.
Let z_ext=∏_(p>n) p^floor(v_p(n!+c)/2). Then the exact global monogenic-order index is
 **[O_L:Z[U]]=I_int(n,c,ℓ) z_ext^(M/2).**                 (1)
In particular for any fixed nonzero squarefree signed c, on this density-one-third set and all sufficiently large n,
  n!+c squarefree  iff  [O_L:Z[U]]=I_int(n,c,ℓ).
The field degree Q is fixed and I_int is determined by the internal factorial data, not by factoring the shifted value.

No assertion is made that Z[U] is maximal (indeed its internal index is generally large), that a smaller index cannot be achieved by another integral generator, or that the minimum normalized index occurs infinitely often.

## 1. Counting the valuation congruence

Write n in base ℓ with digits d_i∈{0,…,ℓ−1}. Legendre's formula is
 v_ℓ(n!)=∑_(i≥0) d_i(ℓ^i−1)/(ℓ−1).
Modulo3 the weight (ℓ^i−1)/(ℓ−1) equals 0 for even i and1 for odd i if ℓ≡2 mod3, and equals i mod3 if ℓ≡1 mod3. In either case at least floor(L/2) of the first L weights are nonzero.

In a block with fixed upper base-ℓ prefix and L free lower digits, each nonzero mod3 weight has normalized nontrivial Fourier coefficient of magnitude exactly 1/ℓ: among digits 0,…,ℓ−1 the counts of the three residues differ by at most1, and because ℓ∤3 the sum of these counts times the cube roots of unity has modulus1. Therefore the count of any fixed valuation residue over such a block is
 ℓ^L/3+O(ℓ^L·ℓ^(-floor(L/2)))=ℓ^L/3+O(ℓ^ceil(L/2)).
This estimate is uniform in the fixed prefix. Decompose the initial interval [0,X] into base-ℓ blocks with fixed prefixes, at most ℓ−1 blocks of each length ℓ^L (and an endpoint, if needed). The geometric sum of the errors is O_ℓ(√X). Removing n=0 does not matter, proving the asserted count.

## 2. Local division at the chosen fixed ℓ

For n∈S_ℓ, e_ℓ=0 and v_ℓ(b)=v_ℓ(n!)/3→∞ as n→∞. Since ℓ∤c, B is an ℓ-adic unit and E has good reduction at ℓ. Also (n!+c)/c is an ℓ-adic square for large n, hence the completion F=K_v is Q_ℓ(√c), unramified or trivial. Put w=a√c∈F, and choose sign so y(P)+w is an ℓ-adic unit (both y and w units, ℓ odd, and their squared difference is N³). Let P₀=(0,w), exact order3. The addition formula
 x(P−P₀)=((y(P)+w)/N)²−N
has valuation −2 v_ℓ(b). Thus P−P₀ lies in the formal group of E(F) at exact depth v_ℓ(b)≥2. By the formal logarithm over the unramified F, multiplication by ℓ maps depth1 bijectively onto depth2; hence P−P₀ is ℓ-divisible already in F. Since ℓ is prime to3, P₀ is also ℓ-divisible there. In particular the whole local ℓ-division fiber is a translate of the ℓ-torsion group, with a rational origin over F.

At ℓ≡2 mod3 the good formal group is height2, all ℓ-torsion is formal, and the nonzero torsion parameter has Eisenstein polynomial of degree Q−1 with tame different exponent Q−2. Thus over a suitable unramified enlargement the local fiber has one rational point and one totally ramified degree-(Q−1) orbit, giving discriminant exponent Q−2. At ℓ≡1 mod3 the CM idempotents split the good ℓ-torsion into its connected height-one cyclic part of rankℓ and its étale part of rankℓ. The latter splits unramified; the former has one zero point and degree-(ℓ−1) tame Eisenstein nonzero orbit with different exponent ℓ−2. There are ℓ copies of this connected algebra, giving total ℓ(ℓ−2). These are the d_ℓ displayed above. All base changes used are unramified, including F/Q_ℓ, so these exponents equal the rational x-field discriminant exponents at ℓ. An automorphism fixing the x-coordinate of a division point over F cannot negate it since its ℓ-multiple is P, non-torsion.

The necessary Eisenstein and CM connected/étale facts are also proved in the [full-depth local spectrum theorem](factorial-full-depth-division-spectrum.md), whose formal-target proof here applies directly after the available local division.

## 3. Exact field discriminant exponents away from ℓ

For an internal q≤n, for all large n we have v_q(n!+c)=c_q: if q∤c then n! divisible by q, while the finitely many q|c eventually satisfy v_q(n!)>c_q. Moreover (n!+c)/c is a q-adic square for each internal q: it belongs to 1+qZ_q at odd q and eventually to 1+8Z₂ at q=2. Thus T has the same local squareclass as c. The rational quadratic twist taking P to a rational point has coefficient
 D=B T³=c a² T³.
At an internal q its valuation is exactly D_q^*=c_q+2e_q+3(c_q mod2), and if q=2 this D is a square in Q₂, since its squareclass is cT and T/c locally square. At q=3 its cubeclass equals c a² modulo cubes because T³ is a cube.

Apply the [global rational prime-division discriminant computation](elliptic-global-rational-prime-division-discriminants.md), §§3–5. The proof away from the division prime depends only on the rational twist, not on whether ℓ is an actual contact. Here all hypotheses hold (ℓ∤6B, actual P primitive). It gives at q≥5, q≠ℓ tame inertia 6/gcd(6,v_q(D)) and discriminant exponent M(1−1/t_q). At q=2 the quadratic part is trivial, so only the tame cubic 3/gcd(3,v₂(4D)) contributes, giving d₂. At q=3 the cube criterion and cubic different calculation of that theorem give exactly the three d₃ cases. These are the asserted internal formulas.

At every exterior p>n (thus p>ℓ and p∤6cB when n large) v_p(D)=3(v_p(n!+c) mod2). Consequently the field exponent is M/2 for odd v_p(n!+c), zero for even, including zero. This parity erasure is independent of the chosen fixed division prime ℓ. 

## 4. Exact polynomial discriminant and index

The [multiplication x-fiber monogenic-formula theorem](elliptic-global-monogenic-division-discriminant.md), §1, gives
 |disc f| = 2^M ℓ^Q |−432 B²|^E₀ A^(M/2).
For any internal q≤n, v_q(B)=c_q+2e_q and v_q(A)=c_q+2e_q. Taking valuations and collecting coefficients,
 v_q(disc f) = M·1_(q=2)+Q·1_(q=ℓ)+E₀ v_q(432)
                 +(2E₀+M/2)(c_q+2e_q)
              = M·1_(q=2)+Q·1_(q=ℓ)+E₀ v_q(432)
                 +(QM/3)(c_q+2e_q).
Subtracting d_q and dividing by2 yields exactly the exponent defining I_int. These are nonnegative integers because they are actual order indices in the irreducible monic polynomial field.

For an exterior p>n the polynomial discriminant exponent is (M/2) v_p(n!+c), and the field exponent is (M/2)(v_p(n!+c) mod2). Thus the index exponent is (M/2)floor(v_p(n!+c)/2), yielding the exterior factor z_ext^(M/2) and proving (1).

For squarefree c, all internal valuations c_q are 0 or1, so squarefreeness of the actual row is equivalent to z_ext=1. On S_ℓ this is exactly the normalized index minimum in (1). The density computation is unconditional but gives no information on the frequency of that normalized minimum.

## 5. Example: c=1, ℓ=5

Here Q=25, M=24, E₀=94. On the density-one-third set 3|v₅(n!), e₅=0. The fixed local index at5 is exactly5. At2 the field exponent d₂ is16 if e₂≠2, zero if e₂=2; the polynomial exponent is400+400e₂. At3 the field exponent d₃ is46 if e₃>0, and if e₃=0 it is18 when a≡±1 mod9 or30 otherwise. The polynomial exponent is282+400e₃. For q≥7 internal the index exponent is 200e_q−8·1_(e_q>0). Thus
 I_int(n,1,5)=
  2^(200+200e₂−d₂/2) · 3^(141+200e₃−d₃/2) · 5
  · ∏_(7≤q≤n) q^(200e_q−8·1_(e_q>0)).
And the exact degree-25 monogenic-order index is I_int(n,1,5)·z^12 for n!+1=Tz². The explicit sparse subsequence n=5^{2j} is included because v₅((5^{2j})!)=(5^{2j}−1)/4 divisible3; the digit calculation proves much more than that subsequence. An isolated exterior depth-two prime owner p contributes exactly p^12 to this normalized index, but no arithmetic argument here bounds that normalized index independently of p.
