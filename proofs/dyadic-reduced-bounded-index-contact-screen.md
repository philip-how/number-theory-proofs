
# A reduced-order, bounded-index genuine contact screen for 2^n+3

This is an unconditional restriction on actual fixed-shift prime contacts, not only a native-square sieve. It uses no bound on the population of simultaneous Wieferich primes. It removes a growing index sector of the reduced order-drop branch, at arbitrary multiplicity, on many genuine rows. It is separate from the adaptive rough-drop theorem in [dyadic-rough-drop-squarefree-recurrence-criterion.md](dyadic-rough-drop-squarefree-recurrence-criterion.md); its survivors need not satisfy that theorem's other native exclusions.

## 1. The statement

Let L=log N, fix 0.17<c<1, and set

    T=floor(L^c),  H=lcm(1,2,...,T),
    M=floor((N−1)/H),  P_T=∏_{ℓ≤T}ℓ,
    ρ_T=∏_{ℓ≤T}(1−1/ℓ),  E_T=2^{π(T)},
    Q_*=floor(M ρ_T/(E_T log T)).

All products indexed by ℓ here are over primes unless specified. By the prime number theorem, log H∼T, log E_T=o(T), ρ_T∼exp(−γ_E)/logT, and

    Q_* = N exp(−(1+o(1))T).

Here γ_E denotes Euler's constant.

There is an integer-valued K(N)→∞, not asserted to have an explicit growth rate, such that the following holds on ≫ Mρ_T genuine distinct rows

    n=1+Hm,    1≤m≤M,    gcd(m,P_T)=1,

with m squarefree. For each actual prime contact p|2^n+3 (necessarily p>3), write

    d=ord_p(2),  τ=ord_p(−3/2),  h=d/τ,  k=(p−1)/d.

At an actual contact τ divides d. On every selected row, **no contact p, at any positive valuation**, has simultaneously

    h=1,  k≤K(N),  d≤Q_*.                           (1)

In addition, if w_p=v_p(2^(p−1)−1) is the base-native plateau depth and p^(w_p+1)|2^n+3, its actual multiplier period satisfies

    s_p=pd/gcd(pd,H) > Q_*.                          (2)

Thus (2) excludes every sufficiently short first lift past the plateau, including ordinary square contacts. Any given family of such first-lift owners with at most O(N^(1−ε)) distinct primes for a fixed ε>0 may also be excluded, even if their periods are larger.

Optionally the very same conclusions hold while requiring m to be Y-smooth for Y=N^β, provided β<1 is fixed and

    1−log(1/β) > 0.17/c.                             (3)

Such a β always exists. For example c=0.6 and β=0.499 satisfy (3). Without smoothness the bound is ≫ Mρ_T for every 0.17<c<1.

In particular these are N exp(−O((log N)^c))/loglog N actual rows. The conclusion in (1) is stronger than a square-owner restriction, but it says nothing about nonreduced contacts, about reduced contacts of larger index or larger base order, or about the native squares in those remaining classes. No squarefree-infinitude conclusion is asserted.

## 2. A reduced contact enforces a special Kummer prime class

Use the squarefree reference row 2^1+3=5 and b=−3/2. An actual contact at n=1+t gives 2^t=b modulo p, hence

    gcd(d,t)=h=d/τ.

On a row t=Hm, if h=1 then d is coprime to H, so d is T-rough (all prime factors strictly larger than T). Also d>1 because 2 is not congruent to 1 at any prime. Thus d>T. Put k=(p−1)/d. Because d is odd and both 2 and b belong to its cyclic subgroup, they are quadratic residues; so are 2 and −3. Quadratic reciprocity gives p≡1 mod3 and p≡±1 mod8. As 2 and 3 do not divide d, this implies

    6|k,   v_2(k)≠2.                                (4)

Furthermore both 2 and b are k-th powers modulo p, since the subgroup of order d=(p−1)/k in the cyclic group F_p^× consists precisely of the k-th powers.

Fix one integer k satisfying (4), independent of N, and let

    C_k=Q(ζ_k),  L_k=C_k(2^(1/k), b^(1/k)).
 
These are finite Galois extensions of Q after adjoining the indicated roots. The splitting condition for p in L_k is equivalent (away from primes dividing 6k) to p≡1 mod k and both 2 and b being k-th powers mod p. For the reduced contacts we also have v_ℓ(p−1)=v_ℓ(k) at every prime ℓ|k once T≥k. Hence those candidates belong to the fixed Chebotarev set whose primes split in L_k but do not split in any of the fields

    L_k Q(ζ_{kℓ}),   ℓ|k.

Each of these is either L_k itself, in which case the candidate Chebotarev set is empty, or cyclic of prime degree ℓ over L_k. This follows from the degree-ℓ cyclotomic extension Q(ζ_{kℓ})/Q(ζ_k). When all degrees are nontrivial, the extensions over L_k are jointly linearly disjoint because they are Galois of pairwise distinct prime degrees. Their compositum F_k is Galois over Q, and the indicated condition is a union of conjugacy classes: it asks for identity restriction to L_k and nonidentity restriction at each of these cyclic factors. Thus its Chebotarev density δ_k among primes satisfies

    δ_k ≤ [L_k:Q]^(-1) ∏_{ℓ|k}(1−1/ℓ)
        = φ(k)/(k[L_k:Q]),                            (5)

with equality in the case that every relative cyclic degree is nontrivial.

The whole extension F_k is unramified outside primes dividing 6k. Indeed the splitting fields of the two radical polynomials (clearing the denominator of b by multiplying its root by 2) are ramified only at primes dividing their discriminants, supported on 6k; the cyclotomic parts add only primes dividing k.

## 3. The rank-two degree bound with exact quadratic kernel

By elementary Kummer theory over C_k, the relative degree [L_k:C_k] is the size of the subgroup generated by 2 and b in C_k^×/(C_k^×)^k. We determine its kernel on (Z/kZ)^2.

Suppose 2^u b^v belongs to (C_k^×)^k. Then the positive real k-th root of |2^u b^v| belongs to Q(ζ_{2k}): multiply an original root by a suitable 2k-th root of unity. The real subfield of this abelian extension is totally real, whereas a k-th root of a fixed positive real number has at most two real values. The positive radical therefore has degree D≤2 over Q. Its field norm is rational, and taking its k-th power and comparing 2-adic and 3-adic valuations in that rational identity gives

    k | D(u−v),     k | Dv.

Consequently k divides 2u and 2v. As k is even, any kernel element has u,v∈{0,k/2} after reducing them modulo k.

For u=i k/2, v=j k/2 with i,j∈{0,1}, membership in the kernel is equivalent to sqrt(2^i b^j)∈C_k (all roots differ only by k-th roots of unity already in C_k). The three nontrivial square classes are 2, −6 and −3, with quadratic discriminants 8, −24 and −3 respectively. A quadratic field of fundamental discriminant Δ is contained in Q(ζ_k) exactly when |Δ| divides k. Since 6|k, the class −3 is always present. When v_2(k)=1, the other two are not; when v_2(k)≥3, all three are present.

Thus the kernel size is

    κ_k = 2 if v_2(k)=1, and 4 if v_2(k)≥3,

and

    [L_k:Q] = φ(k) k²/κ_k.                            (6)

For the use below a lower bound in (6) would suffice. Combining (5) and (6),

    k δ_k ≤ κ_k/k².                                  (7)

No statement about the Wieferich condition is used here; these are tame prime-field constraints that hold at every actual reduced contact.

## 4. A sharp weighted upper bound for the entire rough reduced bank

For this section k remains fixed. For every prime p in the above Chebotarev set, P^−((p−1)/k)>T is equivalent to excluding p≡1 modℓ at each ℓ≤T not dividing k, since the exact valuation condition at each prime factor of k is already imposed in the Chebotarev definition. Write

    V_k(T)=∏_{ℓ≤T, ℓ∤k}(1−1/(ℓ−1)).

We use the unconditional Murty–Murty positive-level Bombieri–Vinogradov theorem for a fixed Galois extension and conjugacy class (and hence a fixed finite union of classes), restricted to moduli coprime to the field discriminant. An explicit statement is Lemma 1 in [Thorner, Bounded gaps between primes in Chebotarev sets, 2014](https://doi.org/10.1186/2197-9847-1-4). For our fixed field F_k and Chebotarev set, it gives some θ_k>0 such that the sum of the progression remainders through moduli q≤x^θ_k coprime to its discriminant is O_{A,k}(x/(log x)^A) for any fixed A. All our squarefree sieve moduli are composed of primes not dividing k, hence not dividing 6k by (4). They are therefore coprime to the discriminant. The progression in question is p≡1 mod q, with main proportion 1/φ(q) of the Chebotarev set.

Apply the usual dimension-one fundamental lemma of sieve to this fixed Chebotarev set and to the primes ℓ≤T not dividing k. The local removal probabilities are 1/(ℓ−1). Taking a level x^θ for any fixed 0<θ<θ_k makes the level-to-sieve log ratio tend uniformly to infinity whenever x≥T^B with B=√logT. The sieve weights can be taken bounded by 1, and the summed remainders above are o(x/(logx logT)) on this range. The standard prime-count main term then gives the uniform prefix upper bound

    #{p≤x: p in the indicated Chebotarev set,
              (p−1)/k T-rough}
       ≤ (1+o(1)) δ_k Li(x) V_k(T),     x≥T^B,       (8)

when δ_k>0. The case δ_k=0 is empty; no relative comparison to zero is needed. This use of the prime progression theorem is only for fixed k. We do not assert uniformity across a growing sequence of Kummer fields.

For completeness the lower height range d=(p−1)/k≤T^B has negligible weighted contribution without using (8). For T<d≤T^B partition into dyadic intervals d∈[X,2X]. Sieve the two linear forms d and kd+1 at primes ℓ≤min(T,X^(1/10)) not dividing k. There are two distinct forbidden roots at every such prime. Since d is T-rough and kd+1 is prime larger than these sieve primes, the elementary two-form Selberg upper sieve gives O_k(X/(log T)^2) admissible d in each interval (the sieve prime cutoff has log at least a fixed positive multiple of log T). There are O(B log T) intervals, and weighting each by 1/d≤1/X gives O_k(B/log T)=o(1). We only count d>1, and d T-rough then implies d>T.

For the remaining height range, apply partial summation to (8) through p≤kN+1. Replacing k/(p−1) by k/p costs o(1) because p→∞ and k is fixed. The integral of Li(x)/x² is bounded by loglog(kN)+O(1) (discarding the lower endpoint only increases the upper bound). Hence, writing the sum over all such tame candidates, not just actual row contacts,

    limsup_{N→∞} Σ_{1<d≤N, d T-rough,
          p=kd+1 prime of the indicated Chebotarev set} 1/d
       ≤ k δ_k · limsup V_k(T) loglog(kN).            (9)

By Mertens and the absolutely convergent twin-prime Euler factor,

    V_k(T) ∼ [2 exp(−γ_E) C_2/log T]
                  ∏_{ℓ|k, ℓ>2} (ℓ−1)/(ℓ−2),
    C_2=∏_{ℓ>2} (1−1/(ℓ−1)²) ≤3/4.

With T=floor((log N)^c), we have loglog(kN)/logT→1/c. Summing (9) over any FIXED finite k≤K satisfying (4) and using (7), the total weighted limsup is at most

    [2 exp(−γ_E) C_2/c] ·
       Σ_{6|k, v_2(k)≠2} (κ_k/k²)
                          ∏_{ℓ|k,ℓ>2}(ℓ−1)/(ℓ−2).  (10)

The infinite sum in (10) is only a convergent numerical upper bound on every finite sum. We have not interchanged a growing-field limit and a prime-distribution assertion. Its exact Euler decomposition is

    (7/12)(1/4) ∏_{ℓ≥5}(1+1/((ℓ−2)(ℓ+1))).

Here the factor at 2 is 2/2² + 4 Σ_{e≥3}2^(−2e)=7/12, the factor at 3 is 2 Σ_{e≥1}3^(−2e)=1/4, and the other factors are the usual geometric sums. For a simple rigorous upper bound, the product over primes ℓ≥5 is at most

    exp(Σ_{j=5}^∞ 1/((j−2)(j+1))) = exp(47/180).

Together with C_2≤3/4 and exp(−γ_E)<0.57, this bounds (10) strictly below 0.17/c.

There is therefore a slowly growing integer K(N)→∞ for which the entire finite bank of these tame reduced candidates through d≤N and k≤K(N) has total reciprocal base-order mass ≤0.17/c for all sufficiently large N. To see this without any claimed effective field-uniform result, for each fixed K use the strict limsup gap just proved to choose a threshold N_K beyond which the asserted upper bound holds. Increase the thresholds so they strictly increase to infinity, and take K(N) to be the largest reached threshold index. This diagonal construction only proves existence of a growing cutoff.

## 5. Count genuine rows, not just symbolic densities

Use the deterministic anchor and R=Mρ_T from §1. The number of rough m≤M is R+O(E_T) by exact inclusion-exclusion. For any compatible reduced contact, the actual tame congruence for t has period d, its phase is unique modulo d, and gcd(d,H)=1. Therefore it produces at most one residue class of m modulo d, and d is T-rough. Exact CRT and inclusion-exclusion give at most

    R/d + O(E_T)

rough hits for that prime, uniformly even if some classes are empty. For d≤Q_*, the ratio of the rounding error to R/d is O(1/logT)=o(1). Summing over the actually relevant reduced bank, using the upper bank in §4 and d≤Q_*≤N, gives coverage at most

    (0.17/c+o(1))R.

No count bound on the number of primes is required here; the relative rounding is uniform. The actual native square owners in this bank are excluded automatically because even their ordinary contacts are being removed.

For the separate first-lift bank, each p≤T has d≤T and pd|H because p and d are coprime. The multiplicative order of 2 modulo p^(w_p+1) is exactly pd, by the elementary lifting-the-exponent formula. Therefore 2^t≡1 modulo p^(w_p+1), and the reference row 5 is squarefree, so such p cannot be a first-lift owner on our rows.

Now let p>T with a compatible first-lift phase. Its actual period on m is s=pd/gcd(pd,H). The tame relation gcd(d,Hm)=h and roughness imply, prime by prime, that every small-prime exponent of h equals min(v_ℓ(d),v_ℓ(H)), with v_ℓ(s)=v_ℓ(τ) at these primes. Every large-prime exponent of h survives. Also p∤H and p∤d. Thus

    s=pτ h_{>T}.

Exact CRT and the rough sieve give the upper hit count

    (R/s) ∏_{ℓ|s,ℓ≤T}(1−1/ℓ)^(-1) + O(E_T).

The relative main is at most 1/(pφ(τ)). The sum of this last weight over all possible primes p>3, with τ=ord_p(b), converges. Indeed for fixed τ>1 every such p divides the nonzero integer (−3)^τ−2^τ and has p=1+jτ for a distinct positive integer j. There are O(τ) such primes by logarithmic height, so the sum of 1/p over them is O(log(τ+1)/τ) by bounding with the first O(τ) such j. Multiplying by 1/φ(τ) yields a summable bound over τ (for instance the elementary φ(τ)≥√(τ/2) suffices). The τ=1 primes comprise a fixed finite set. Consequently the relative main lumped over all p>T is o(1).

Restricting the first-lift bank to actual compatible s≤Q_* gives the same relative rounding o(1) for each member, because its rough main is at least R/s. The entire actual short-period first-lift coverage is therefore o(R). For an additional selected first-lift bank of O(N^(1−ε)) distinct primes, the same relative main upper bound applies, and the total additive rounding is O(E_T N^(1−ε))=o(R). Take the union without counting a prime twice. This proves (2) and the optional additional bank assertion.

Finally rough m divisible by some prime square r² (r>T) are at most RΣ_{r>T}1/r²+O(√M E_T)=o(R). This follows by factoring r² and exactly counting the remaining rough m. Thus the squarefree-m requirement loses o(R). The rough smooth-row proportion if desired is at least 1−log(1/β)−o(1); a direct proof is included in §5.4 of [the rough-drop recurrence note](dyadic-rough-drop-squarefree-recurrence-criterion.md). Its hypotheses here are T=o(logM), E_T=exp(O(T/logT)), logH=o(log N), and fixed β<1. Briefly split the possible oversize prime factors r>Y at M/exp(2T); below that endpoint CRT gives R/r+O(E_T) and total error o(R), with prime harmonic sum ≤log(1/β)+o(1). Above that endpoint the rough cofactor is ≤exp(2T); Chebyshev and its rough Euler reciprocal bound give o(R) such rows. The smoothness count can be combined with the squarefree-m restriction by simple subtraction.

The surviving rough squarefree rows have size at least

    (1−0.17/c−o(1))R

without the smoothness requirement, or at least

    (1−log(1/β)−0.17/c−o(1))R

with (3). These factors are positive. All these are actual finite row counts with their rounding controlled, so the rows satisfy (1)–(2) genuinely. In particular, the proof goes beyond a Haar avoidance statement. However long or high-index reduced owners and nonreduced native plateaus still remain, and the result is not a solution of the fixed-shift squarefree problem.
