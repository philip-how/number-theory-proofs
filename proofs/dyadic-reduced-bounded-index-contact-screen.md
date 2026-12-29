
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


## 6. A growing nonreduced powerful-drop bank (choose reference row 7)

The reduced result admits a broader actual-contact extension by changing the squarefree reference to 2²+3=7, so b=−3/4 has square class −3. This matters for the odd-index local constraints. The following two families of genuine order drops can be excluded in full through slowly growing cutoffs:

* **Power-of-two drops:** h=2^j with j≥0, for every 0.64<c<1.
* **Powerful odd-part drops:** h=2^j u, with 3∤u, u odd, and every prime factor of u having exponent at least two (including u=1), for every 0.75<c<1.

In either case there exists an integer cutoff K(N)→∞ such that on ≫Mρ_T actual rough squarefree multiplier rows n=2+Hm, with H,T as in §1 but M=floor((N−2)/H), **no actual prime contact at any positive depth** has simultaneously

    h in the indicated family, h≤K(N), k≤K(N), τ≤Q_*,

where τ=ord_p(−3/4), d=ord_p(2), h=d/τ, k=(p−1)/d are defined relative to the new seed. Here Q_* is recomputed from M as in §1. All short first-lift and optional finite first-lift bank exclusions of §1 remain available. The optional smoothness condition (3) is replaced by 1−log(1/β)>C/c, with C=0.64 or 0.75 respectively. These are separate actual survivor families, not simultaneous claims about the survivors for the earlier reference seed.

### 6.1 Fixed mixed drop and index: arithmetic and compatibility

Fix integers h,k in advance, h in one of the two indicated families. At an actual contact we have gcd(d,Hm)=h from the tame phase as before. For T sufficiently large compared to this fixed h, H contains all prime-power factors of h and, at each ℓ|h, contains one higher power than that in h. At every other prime ℓ≤T it contains at least ℓ. The equality of gcd's on rough m therefore forces

    d=hτ,    τ T-rough,    gcd(d,H)=h.

In particular τ is coprime to h. The case τ=1 entails p|(−3)−4=−7 and only the reference prime 7; it cannot be in this family of drops on our rows. Indeed ord_7(2)=3, so τ=1 entails h=3, excluded by hypothesis. Thus τ>T. The actual compressed tame period on m is τ and every such prime contributes at most one residue class modulo τ.

Put q=kh, so p=qτ+1. Both 2 and b are respectively k-th and q-th powers modulo p. Since τ is odd, b is a quadratic residue, and because b=−3/4 this means −3 is a quadratic residue. Hence p≡1 mod3; as τ is T-rough we have 3|q. Since 3∤h, this forces 3|k.

Since p−1 is even and τ odd, q must be even. Write e=v_2(k), j=v_2(h).

* If e≥1, 2 is a quadratic residue. Thus p≡±1 mod8, so e+j≠2 (the case e+j=2 forces p≡5 mod8). We have 6|q.
* If e=0, then q even forces j≥1, and 2 has order d=hτ whose 2-primary part is the full 2-primary part of p−1. Therefore 2 is a quadratic NONresidue. If j≥3 then p≡1 mod8, contradicting this. Hence j∈{1,2}. Again 6|q.

For any fixed such pair put C_q=Q(ζ_q) and

    L_{k,h}=C_q(2^(1/k), b^(1/q)).

This is Galois over Q and admits the Kummer description using the two q-th roots of 2^h and b over C_q. The kernel now lies on (Z/kZ)×(Z/qZ). If 2^(h u) b^v is a q-th power in C_q, its positive absolute-value q-th root lies in the abelian field Q(ζ_{2q}), so its degree over Q is at most two by the same argument as §3. Rational norm valuations at 2 and 3 give

    q | D(h u−2v),   q | D v,    D≤2.

It follows that k|2u and q|2v. The only candidate nontrivial kernel classes are therefore the available half-exponents in each factor, and their membership again tests the corresponding square roots in C_q. The relevant square classes are 2, −3 and −6.

When k is even and v_2(q)=1, only the class −3 is present (3|q but 8∤q), so the kernel has size two. When k is even and v_2(q)≥3 all three classes are present, giving size four. In the odd k case only the second factor's half-exponent is available, and its square class −3 is present, giving size two. Thus

    κ_{k,h}= 2 if k even and e+j=1,
             4 if k even and e+j≥3,
             2 if k odd and j∈{1,2},

and

    [L_{k,h}:Q] = φ(q) kq / κ_{k,h}.

The prime p belongs to the fixed Chebotarev set of primes splitting in L_{k,h} and not splitting in any L_{k,h}Q(ζ_{qℓ}) for ℓ|q. The same prime-degree cyclotomic extension argument of §2 applies verbatim to q in place of k. Its density is bounded by δ_{k,h}≤φ(q)/(q[L_{k,h}:Q]), and therefore

    q δ_{k,h} ≤ κ_{k,h}/(k² h).                      (11)

All these fields are ramified only at primes dividing 6q, and 6|q in every admissible case. The additional sieve moduli consisting of primes not dividing q are therefore coprime to the field discriminant.

For each fixed pair (h,k), apply the precise argument of §4 with q=kh in place of k, the new fixed Chebotarev field, and τ in place of d. The low range two-form sieve uses τ and qτ+1. At the large-prime range (8) the local removal remains 1/(ℓ−1) at ℓ∤q, and the same Mertens constant holds. We obtain

    limsup_{N→∞} Σ_{1<τ≤N, τ T-rough,
           p=qτ+1 of the stated Chebotarev class} 1/τ
      ≤ [2 exp(−γ_E) C_2 / c] · (κ_{k,h}/(k²h))
                       ∏_{ℓ|q,ℓ>2}(ℓ−1)/(ℓ−2).    (12)

This upper bound deliberately does not assume the prime has a contact at any row. We also do not impose its exact multiplicative orders beyond the necessary Kummer and rough conditions used here. The actual contact bank is a subset.

### 6.2 Uniform numerical majorant over the mixed families

First sum the right side of (12) over any finite selection of admissible h,k. The infinite numerical Euler sum below bounds every such finite sum.

For h a power of two, the local combined factor at 2 is

    Σ_{e≥1,j≥0,e+j≠2} κ_{k,h} 2^(−2e−j)
       + Σ_{j=1,2} 2 · 2^(−j)
      = 17/12 + 3/2 = 35/12.

In the first sum, e+j=1 contributes 1/2, while e+j≥3 contributes 4(2/3−1/4−1/8−1/16)=11/12. The second sum corresponds to odd k. At 3, 3|k and 3∤h, and the factor is 2 Σ_{v≥1}3^(−2v)=1/4. At every prime ℓ≥5, h has exponent zero and the factor is

    1 + 1/((ℓ−2)(ℓ+1)).

Thus the infinite majorant excluding the common factor 2 exp(−γ_E) C_2/c is

    (35/48) P,
    P=∏_{ℓ≥5}(1+1/((ℓ−2)(ℓ+1))).

For a rigorous convenient numerical bound, C_2 is at most its product over primes 3≤ℓ≤31, which is less than 0.665; exp(−γ_E)<0.57. The log of P is bounded by the sum of 1/((ℓ−2)(ℓ+1)) over primes 5≤ℓ≤31, plus the sum over all integers m≥32 of the same summand. The latter is (1/3)(1/30+1/31+1/32); the total is less than 0.14. Hence P<1.151. It follows that the right-hand constant summed through any finite pair box is strictly below

    2·0.57·0.665·(35/48)·1.151 / c < 0.64/c.

Now allow an odd powerful part u in h, still with 3∤h. The factors at 2 and 3 remain unchanged. At each prime ℓ≥5, its exponent in h is in {0,2,3,...}, whereas the exponent in k is any nonnegative integer. For a nontrivial combined exponent, there is the additional factor (ℓ−1)/(ℓ−2) from the rough sieve. The local sum is therefore

    1 + [(ℓ−1)/(ℓ−2)] [(1+1/(ℓ(ℓ−1)))/(1−ℓ^(−2))−1]
      = 1 + (2ℓ−1)/((ℓ−2)(ℓ²−1)).

Write P' for the product of these factors over primes ℓ≥5. For a numerical upper bound, the sum of the positive added terms at primes 5≤ℓ≤31 is less than 0.235. The tail is at most the sum over all integers m≥32 of 2/((m−2)(m−1)), which telescopes to 2/30. This follows from (2ℓ−1)/(ℓ+1)<2. Thus log P'<0.235+2/30 and P'<1.352. Consequently the corresponding summed constant is at most

    2·0.57·0.665·(35/48)·1.352 / c < 0.75/c.

Both products converge absolutely. The finite numerical inequalities here involve only the primes 3,5,7,11,13,17,19,23,29,31 and simple integer telescoping tails. These are bounds on numerical Euler sums, not arithmetic assumptions about growing fields.

### 6.3 Diagonalization and actual multiplier rounding

For every fixed finite cutoff K, sum (12) over all h,k≤K with h in the chosen family. The preceding strict bound is uniform in this fixed finite cutoff. By diagonal selection exactly as in §4, choose an integer K(N)→∞ sufficiently slowly so that the entire candidate bank through τ≤N and h,k≤K(N) has reciprocal target-order mass ≤C/c, with C=0.64 or 0.75. The threshold for a given K also guarantees T≥kh and T≥ℓ^(v_ℓ(h)+1) for every prime factor ℓ of every h≤K. This preserves the compatibility and valuation arguments for every pair in the chosen finite box; we assert no uniform prime field theorem in the growing box.

For an actual contact in this chosen bank, its compressed tame period is τ and τ is T-rough, so the number of rough hits is at most R/τ+O(E_T). On the part with τ≤Q_*, the error is uniformly o(R/τ). Thus total coverage by the actual bank is at most (C/c+o(1))R, with no count assumption, and the result excludes every contact in that bank at every positive depth.

The first-lift argument of §5 is unchanged with n0=2 and b=−3/4: the squarefree reference is 7, small p≤T are frozen through their first lift by pd|H, and the compatible first-lift main is still bounded by 1/(pφ(τ)). Its convergence proof only needs b a fixed rational not ±1, which holds here. The squarefree and optional smooth rough multiplier counts are identical. After subtraction the surviving positive fractions are 1−C/c−o(1), or 1−log(1/β)−C/c−o(1) under the displayed smoothness condition, proving all claims.

In particular the power-of-two and powerful odd-part drop families now include nonreduced native plateau owners as well as ordinary prime factors, at arbitrary depth. The unrestricted order-drop case and high-index or very long-period reduced owners remain uncontrolled; even this broader mixed screen is not a fixed-shift squarefree-infinitude proof.
