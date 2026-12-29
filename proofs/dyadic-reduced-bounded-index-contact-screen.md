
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


## 7. Simultaneous actual reduced-contact exclusion for both fixed signs

The reference exponent n0=2 gives squarefree values for BOTH signs: 2²+3=7 and 2²−3=1. The same deterministic H therefore allows one actual survivor set for the two sequences. In this section b_+=−3/4 for 2^n+3, and b_−=3/4 for 2^n−3. Define each τ and h relative to its respective sign, while d=ord_p(2) and k=(p−1)/d are the same definitions for either sign.

With the notation T,H,M,Q_* of §6, for every fixed 0.59<c<1 there exists a slowly growing integer K(N)→∞ and ≫Mρ_T identical actual rows n=2+Hm (m rough and squarefree) on which neither sign has any true prime contact satisfying

    h=1,   k≤K(N),   d≤Q_*.                            (13)

Every first lift past its base-native plateau of either sign also has actual multiplier period s_p>Q_*. One can impose optional fixed finite-bank first-lift exclusions as before for each sign, and optional Y-smoothness of m for Y=N^β if 1−log(1/β)>0.59/c.

A broader simultaneous variant, valid for 0.82<c<1, keeps all these conclusions and additionally excludes every actual **plus-sign** contact with

    h=2^j u, u odd powerful, 3∤u,
    k even, h≤K(N), k≤K(N), τ≤Q_*.

In that variant the optional smoothness constant is 0.82/c. Thus the plus-sign mixed powerful-drop restriction (with even index) coexists on the same actual exponents with the minus-sign reduced bank, rather than merely supplying two unrelated sets of exponents.

### 7.1 The minus-sign reduced arithmetic

For a reduced contact of either sign, d=τ is T-rough. For the minus sign, b_− has square class 3, so 2 and 3 are both quadratic residues. The index k is even, and v_2(k)=2 is impossible by the quadratic character of 2. There are two remaining cases.

* If v_2(k)=1, then p≡3 mod4 and in fact p≡7 mod8. Since 3 is a quadratic residue, the supplementary law for 3 implies p≡11 mod12, so p≡2 mod3. Thus 3∤k.
* If v_2(k)≥3, then p≡1 mod4. The same quadratic law for 3 gives p≡1 mod3, so 3|k.

Let L_k=Q(ζ_k,2^(1/k),b_−^(1/k)). The Kummer kernel calculation of §3 gives the same restriction to the two half-exponent coordinates. Now the three nontrivial square classes are 2,3,6, with discriminants 8,12,24 respectively. When v_2(k)=1 and 3∤k none of these conductors divides k, so κ_k=1. When v_2(k)≥3 and 3|k all three divide k, so κ_k=4. Therefore [L_k:Q]=φ(k)k²/κ_k, and the same exact-valuation Chebotarev set (splitting L_k and nonsplitting in each L_k Q(ζ_{kℓ}), ℓ|k) has kδ_k≤κ_k/k².

The only difference in the rough sieve of §4 is the ramified prime 3 when 3∤k. The fields are ramified only at primes dividing 6k. In that case the Chebotarev conditions already imply p≡2 mod3: the splitting condition makes 3 a quadratic residue and the exact 2-valuation gives p≡3 mod4. Hence 3 does not divide (p−1)/k. We omit 3 from the sieve moduli because of the field discriminant, and lose no necessary restriction. Its omission contributes a factor of two in the numerical Mertens constant relative to the usual product over all primes ℓ>2 not dividing k. When 3|k, no extra omission is needed.

The Chebotarev and rough sieve argument is otherwise identical for each fixed k, including its small-height two-form bound and its large-height fixed-field positive level of distribution. With the notation

    P=∏_{ℓ≥5}(1+1/((ℓ−2)(ℓ+1))),

the total numerical multiplier of 2 exp(−γ_E) C_2/c for the minus-sign reduced bank is at most

    (25/48)P.

Indeed for v_2(k)=1 and 3∤k, the factor at 2 is 1/4, with the extra factor two from the omitted prime 3. This contributes (1/2)P. For v_2(k)≥3 and 3|k, the factor at 2 is 4 Σ_{e≥3}2^(−2e)=1/12, and the factor at 3 is 2 Σ_{v≥1}3^(−2v)=1/4. This contributes (1/48)P. Adding gives the stated bound. These computations are unaffected by the excluded primes p≤3 (neither sign has such a contact at our rows).

### 7.2 Combine the two actual banks before counting rows

For the plus-sign reduced bank at the common reference seed n0=2, take j=0 in §6. Its numerical multiplier of 2 exp(−γ_E) C_2/c is at most (7/48)P: only even k occur, with 6|k, and the factor at 2 is 7/12, while the factor at 3 is 1/4.

For the union of both complete reduced candidate banks through any FIXED finite index cutoff, the sum of the reciprocal-base-order limsup bounds is thus at most

    [2 exp(−γ_E) C_2/c] (2/3)P
       < [2·0.57·0.665·(2/3)·1.151]/c
       < 0.59/c.

For the broader variant, use instead the even-k portion of the plus-sign powerful odd-part drop family in §6. Its local factor at 2 was 17/12, hence its numerical multiplier is (17/48)P', with P' as in §6.2. The minus-sign reduced multiplier stays (25/48)P. Combining gives the upper bound

    [2 exp(−γ_E) C_2/c] [(17/48)P' + (25/48)P]
       < [2·0.57·0.665/c] [(17/48)·1.352 + (25/48)·1.151]
       < 0.82/c.

Choose one growing cutoff K(N) for the union by the same fixed finite bank diagonalization: for each fixed K, both candidate banks have the proved strict weighted limsup gap, with their exact valuation and compatibility hypotheses eventually valid. A common threshold for the finite union suffices. No field-uniform distribution at growing K is asserted. For the broader variant also guarantee T≥ℓ^(v_ℓ(h)+1) for every factor ℓ of the fixed finite h-box before increasing the threshold index.

Both actual banks act on the SAME rough multiplier interval m≤M. Each of their compatible tame phases is a unique residue class modulo its T-rough target order τ (equal to d in the reduced case), because its small order-drop part h is absorbed by H. At τ≤Q_* the relative inclusion-exclusion rounding is o(1), as in §§5–6. Therefore the sum of their actual coverages is at most (0.59/c+o(1))R, or (0.82/c+o(1))R in the broader variant, where R=Mρ_T. This uses only a union upper bound, not independence of the two signs.

For first lifts, the deterministic small-prime freezing argument applies simultaneously because BOTH reference values 7 and 1 are squarefree. The two fixed signed rational targets b_± each give a convergent first-lift main summed by 1/(pφ(τ)), so the combined first-lift short-period and optional finite-bank coverage is o(R). Finally retain squarefree m, losing o(R), and if desired its Y-smooth fraction at least 1−log(1/β)−o(1). Subtracting the bounded union coverage yields the asserted positive fraction in either variant under its stated parameter conditions.

This is a simultaneous genuine prime-contact restriction for the two fixed signs, even at arbitrary positive contact valuation. It still leaves high-index or long target-order contacts, and native squares outside the counted classes. It does not assert that either resulting integer is squarefree, much less both at once.


## 8. Quantitative nearly logarithmic index cutoff, without field-diagonalization

The existential cutoff K(N) in §§1–7 can be replaced by an explicit local cutoff, of nearly logarithmic size in the prime height. This is a uniform tail argument, using a general effective Chebotarev theorem for mixed Kummer fields and two different sieve bounds. It does not impose a uniform sharp asymptotic on the whole growing bank.

There is a fixed positive constant `eta_0` (depending at most on the finitely many signed rational targets in the theorem) such that each reduced-contact conclusion of §§1–5 and §7 holds with the local index condition

    k ≤ eta_0 log p / loglog p                          (14)

in place of k≤K(N), and every mixed powerful-drop conclusion of §§6–7 holds with

    q=kh ≤ eta_0 log p / loglog p,
    ℓ^(v_ℓ(h)+1) ≤ T for every prime ℓ|h.               (15)

The additional condition in (15) is exactly a convenient deterministic anchor compatibility condition; it is automatic if h²≤T, or if h is a power of two with 2h≤T. All the same parameter ranges c and numerical union constants (0.17, 0.64, 0.75, 0.59, 0.82, respectively), optional smoothness, actual period threshold Q_*, and actual first-lift conclusions remain valid. The theorem applies for sufficiently large N. For instance the index cutoffs (14) include an unconditional fixed positive power of loglog N, uniformly for every relevant prime height, since the candidate target orders τ are T-rough and greater than T. For much higher primes they increase accordingly. None of this controls arbitrarily high indices or periods longer than Q_*.

### 8.1 Uniform splitting estimates for mixed fields

For fixed signed rational b from the preceding sections, positive integers k,h, q=kh, and an integer r coprime to 6q, consider the mixed field

    E_r=Q(ζ_m,2^(1/k),b^(1/q)),   m=qr,   K=Q(ζ_m).

It is a finite Galois extension of Q, and E_r/K is abelian of exponent dividing q: every automorphism is determined by its root-of-unity multipliers on the two indicated radicals, with roots of unity already lying in K. Write n_K=[K:Q]=φ(m), and let Q_E be the maximum norm N_{K/Q} f_χ of the finite conductor ideal of a Hecke character χ of Gal(E_r/K). We claim that

    log(D_K Q_E n_K^(n_K)) ≪ m log(6m),               (16)

with constant depending at most on b. Here D_K is the absolute discriminant.

Indeed D_K has root discriminant at most m. The extension E_r/K is ramified only at primes of K over primes of Q dividing 6m: the radicals have defining polynomial discriminants supported on 6q after clearing their fixed denominators, and the cyclotomic field has ramification supported on m. At a local completion K_v above a rational prime ℓ let e_v be its absolute ramification index and f_v its residue degree. Every local character arising from χ has exponent dividing q, so it is trivial on q-th powers. The p-adic logarithm and exponential give inverse isomorphisms between sufficiently deep principal units and their additive ideals, at any valuation strictly above e_v/(ℓ−1). In particular every element of the principal unit group U_v^s is a q-th power when

    s > e_v(v_ℓ(q)+1/(ℓ−1)),

since one may divide its logarithm by q and exponentiate on that deep domain. Hence each local conductor exponent is bounded by
`floor(e_v(v_ℓ(q)+1/(ℓ−1)))+1`. This bounds the log norm of each global finite conductor by

    Σ_{ℓ|6m} Σ_{v|ℓ} f_v logℓ ·
             [e_v(v_ℓ(q)+1/(ℓ−1))+1]
       ≪ n_K log(6m),

using Σ_{v|ℓ}e_v f_v=n_K and q|m. This proves (16).

We apply [Thorner and Zaman, A unified and improved Chebotarev density theorem, Theorem 1.4](https://arxiv.org/abs/1803.02823) with base Q, Galois field E_r, abelian subgroup Gal(E_r/K), and identity conjugacy class. For all sufficiently large x with log x exceeding a suitable absolute constant times the left side of (16), their theorem gives the completely splitting prime count

    π_split(x;E_r)
      = [E_r:Q]^(-1) [Li(x)−θ Li(x^β)]
            · (1+O(exp(−c log x/B_E)+exp(−sqrt(c logx/n_K)))),

where B_E=log(D_K Q_E n_K^(n_K)), and θ=0 if there is no exceptional zero; otherwise the exceptional zero β belongs to a real Hecke character of Gal(E_r/K). For the identity conjugacy class θ=1 in the exceptional case. We only need the general bound |θ|≤1 for the upper estimate. Thus (16) immediately gives

    π_split(x;E_r) ≪ Li(x)/[E_r:Q]                     (17)

uniformly if m log(6m)≤c_0 log x for a sufficiently small fixed c_0>0. The constants in (16)–(17) are uniform in the integers h,k,r.

For the smaller range m≤(log x)^A with any fixed A<1, we also have a uniform asymptotic with error smaller than every inverse log power. We explain the exceptional term here, rather than assuming a field-uniform Siegel–Walfisz theorem. If there is an exceptional β from a nontrivial real Hecke character, that character corresponds to a quadratic extension M/K inside E_r; its L-function times ζ_K is ζ_M. Thus ζ_M(β)=0. For a trivial character take M=K. The conductor-discriminant relation for a quadratic extension and (16) give log |D_M|≪m log(6m), and M is obtained over Q by a tower of normal extensions Q⊂K⊂M.

Stark's exceptional-zero descent for such towers (Lemma 10 cited explicitly in Remark 8 of [Sgobba, Divisibility conditions on the order of the reductions of algebraic numbers, arXiv:2110.08911](https://arxiv.org/abs/2110.08911), with the quadratic zero bound recalled in the proof of Proposition 7 there) implies that a real zero above 1−1/(16 log |D_M|) arises in a rational quadratic subfield M_0⊂M. The discriminant of M_0 is supported on primes dividing 6m, and a quadratic discriminant has all odd prime exponents at most one and 2-adic exponent at most three. Hence |D_{M_0}|≪m. The effective quadratic zero bound used in that same Proposition 7 gives (1−β)^(-1)≪sqrt(|D_{M_0}|) in this case. If the zero is outside the descent window we have instead (1−β)^(-1)≪log |D_M|. In either case

    (1−β)^(-1) ≪ m log(6m).

The degenerate rational field has no exceptional zero and can simply be handled separately. Consequently for m≤(log x)^A, every possible exceptional term is exponentially small in a positive power of log x relative to Li(x). The displayed Thorner–Zaman error is also exponentially small in a positive power of log x, by (16) and n_K≤m. We obtain for some δ=δ(A)>0 the uniform splitting estimate

    π_split(x;E_r)
       = Li(x)/[E_r:Q]
           + O_A((x/log x) exp(−c_A (log x)^δ)).      (18)

This proof requires only mixed radicals over a cyclotomic field and handles their actual discriminants and Hecke conductors. It is unconditional and does not treat an exceptional term as absent without bounding it.

### 8.2 Two different prime-bank bounds on a dyadic height interval

Keep T=floor((log N)^c) as before. Fix a dyadic p-interval [x,2x), and consider candidates

    p=qτ+1 prime,   1<τ≤N,   τ T-rough,
    2 a k-th power and b a q-th power mod p,
    q=kh≤eta_0 log p/loglog p.

We deliberately omit exact-order, valuation, and actual-contact restrictions beyond those listed, for upper bounds on the growing tail. On such a dyadic interval, q≤2 eta_0 log x/loglog x for sufficiently large x; and x≥T/2 because τ>T. Let W=k²h, and let U_{h,k}(x,T) be the sum of reciprocal τ over these candidates. For every fixed small ε>0 we have the two bounds described below.

**Elementary roughness bound.** Ignoring the power-residue restrictions, the prime-plus-roughness counting problem on τ has interval length X≍x/q, with q≤O(log x) so log X≍log x. Sieve the two linear forms τ and qτ+1 at primes ℓ not dividing 6q. At every such prime up to z0=X^(1/100), exclude the unique root of qτ+1; at those up to min(T,z0), exclude the additional distinct root τ≡0. The local removal density is at most 2/ℓ throughout. The dimension-two upper fundamental lemma (for example with level X^(1/4), giving a fixed sufficiently large log-level ratio) bounds the count by a constant times X times the local product, with negligible rounding: the number of forbidden residues modulo squarefree r is ≤2^ω(r), and Σ_{r≤X^(1/4)}2^ω(r)≪X^(1/4)log X. The sieve dimension condition is uniform because all local removal densities are bounded by 2/ℓ at ℓ≥5.

By the Mertens product for the single root and the extra factor (1−1/(ℓ−1)) for the second root, that local product is

    ≪_ε q^ε / [log z0 · log min(T,z0)]
    ≪_ε q^ε / [log x · log T].

The factors at omitted primes dividing 6q increase the upper bound by at most O_ε(q^ε), after adjusting ε; the last inequality uses x≥T/2 and log X≍log x. The error from the sieve is negligible relative to this bound, since the full product with all possible removed primes is ≫1/(log X)^2. As 1/τ=q/(p−1)≪q/x in this interval, the resulting weighted estimate is

    U_{h,k}(x,T) ≪_ε q^ε / (log x log T).             (19)

**Small-sieve Kummer bound.** Now assume additionally q≤2(log x)^(1/2). Use the sequence of primes p∈[x,2x) splitting in E_1, with sieve primes ℓ≤z=(log x)^(1/160) not dividing 6q, and exclude the congruence p≡1 modℓ. Here z≤T throughout the ranges of the theorem and p-height under consideration, for sufficiently large N; indeed p≤qN+1 and its cutoff q≪log p imply p≪N log N, while c>0.17 in every stated theorem. For squarefree sieve modulus r≤(log x)^(1/8) coprime to 6q, this congruence at each ℓ|r corresponds to splitting in E_r. The degree of E_r is exactly [E_1:Q]φ(r). To check this, E_1 ramifies only at primes dividing 6q, whereas Q(ζ_r) ramifies only at primes dividing r. Their intersection is unramified at every finite rational prime, so it is Q. In particular no uniform independence at ramified primes is being assumed.

With m=qr≤2(log x)^(5/8), (18) applies uniformly, giving interval main term proportional to 1/φ(r) and super-log-power small remainders. The dimension-one upper fundamental lemma with the level above (log-level ratio 20) gives

    #candidate primes on [x,2x)
          ≪ [Li(2x)/[E_1:Q]] q^ε / log z.

Indeed the local product is ≪_ε q^ε/log z by Mertens and the omitted primes, and the sum of all progression errors is negligible even relative to this main term, since the number of moduli is at most (log x)^(1/8) and [E_1:Q]≤q³. The Kummer half-exponent norm argument of §6.1 gives in every case [E_1:Q]≥φ(q) kq/4. This argument also covers the other fixed signed seeds in the reduced case h=1 (the valuations at 2 and 3 still give the same divisibility kernel bound). Thus q/[E_1:Q]≪_ε q^ε/W, and weighting by 1/τ≪q/x yields, after splitting ε between the two elementary q^ε factors,

    U_{h,k}(x,T) ≪_ε q^ε / (W log x loglog x)          (20)

when q≤2(log x)^(1/2).

**Larger-index Kummer upper bound.** For the remaining local range q>(log p)^(1/2) with q satisfying (14) or (15), the unrestricted splitting condition in E_1 suffices. Choose eta_0 in (14)–(15) small enough that m=q≤2 eta_0 log x/loglog x forces the hypothesis of (17) for x and 2x. Then (17) and the same degree bound give

    U_{h,k}(x,T) ≪_ε q^ε / (W log x),                 (21)

without using any roughness sieve or exceptional-zero asymptotic in that larger range. In particular this step does not require a lower bound for (1−β) uniform at the endpoint of the local index range.

### 8.3 Integrate the minimum and sum the tail

For all the drop families being considered, including h=1, there is absolute convergence

    Σ_{allowed h} Σ_{k≥1} (kh)^u(1+log(k²h))/(k²h)
       < ∞                 for every fixed 0<u<1/2. (22)

In the mixed case this follows because h is a power of two times an odd powerful integer; the geometric sum at 2 converges, and the local exponent sums at odd primes have smallest possible positive exponent two. Thus Σ_h h^(−1+u) converges by an Euler product; logarithms can be included by increasing u slightly while keeping u<1/2. The analogous k-series plainly converges.

All candidates under the local cutoff and τ≤N have p≪N log N. In the region q≤(log p)^(1/2), apply the MINIMUM of (19) and (20) on each dyadic p-interval that contains relevant candidates. For fixed h,k this gives a total reciprocal-target-order mass, summing those intervals, bounded by

    O_{c,ε}(q^ε (1+log W)/W).                         (23)

Here is the integration explicitly. Write x=2^j, A=log T∼c loglog N, y=log j. Up to fixed multiplicative constants, the two dyadic bounds divided by q^ε give
`(1/j) min(1/A,1/(W log j))`. The eligible j satisfy j≥constant log T and j≪log N. Summing over all j in this range only enlarges the numerical bound, and monotone integral comparison gives at most a constant times

    ∫_0^{C_c A} min(1/A,1/(W y)) dy
        = O_c((1+log W)/W).

The integrand is interpreted as 1/A at y=0. Its break point is y=A/W; the initial interval contributes at most 1/W, and the remaining integral contributes at most W^(-1)log(C_c W). The discrete endpoint also contributes O(1/W) by the second bound. Fixed constants in (19) and (20) are absorbed by rescaling. This proves (23) without needing any uniform sharp sieve main when q grows.

By (22), the total contribution in this region from pairs outside a fixed box h,k≤K tends to zero as K→∞, uniformly in all sufficiently large N.

For the remaining region q>(log p)^(1/2), take ε=1/8 in (21). Summing its right side over pairs with q>(log x)^(1/2), use (22) with u=3/8 to get

    Σ_{q>(log x)^(1/2)} q^(1/8)/W ≪ (log x)^(−1/8).

Hence the full reciprocal mass in this larger-index region is

    ≪ Σ_{dyadic x≥T/2} (log x)^(−1−1/8)
      ≪ (log T)^(−1/8)=o(1),                          (24)

where we may extend the sum beyond all relevant prime heights. This upper estimate is uniform even when q approaches the local cutoff proportional to log p/loglog p.

### 8.4 Restore the sharp fixed-box constants and actual rows

For each fixed pair (h,k) or each fixed reduced k, the original sharp limsup computation in §§2–4, 6.1–6.2 and 7.1 continues to hold: it uses the exact necessary Kummer and valuation restrictions for that fixed pair and the full T-rough condition. For the whole enlarged candidate pool, first separate this finite box, and bound its mass by the corresponding sharp constant. Outside the fixed box the necessary conditions of the enlarged pool are a subset of those used for (23)–(24). Thus their total upper contribution can be made arbitrarily small by letting the fixed box grow AFTER taking a limsup in N. By (22)–(24), there is no growing-field exchange-of-limits assumption in this argument. All stated strict numerical constants in the old finitely diagonalized results therefore still upper bound the enlarged local-index bank for sufficiently large N.

An actual contact in the reduced bank has d=τ T-rough on the deterministic anchor, as before. In a mixed bank satisfying the extra explicit condition (15), for every ℓ|h the valuation of H contains at least v_ℓ(h)+1, and every other prime ℓ≤T divides H. The actual identity gcd(d,Hm)=h therefore implies d=hτ with τ T-rough and gcd(d,H)=h, exactly as in §6.1. The compressed period is τ. Consequently the finite rough interval counting for the actual contact bank at τ≤Q_* gives R/τ+O(E_T), uniformly with relative error o(1). Choosing a growing local index cutoff changes neither this phase calculation nor its rounding bound. The summed reciprocal mass is already bounded by the strict constant, as just proved. First-lift banks and optional finite first-lift exclusions are unchanged; so are the squarefree and optional smooth rough multiplier counts.

Subtracting the enlarged actual bank coverages gives each row theorem with (14) or (15), including the simultaneous signed variants after summing their tails and sharp constants on the same rough multiplier interval. This proves the quantitative replacement. It remains a restricted order/index/contact exclusion; no proof controls the native plateau owners of arbitrary higher index or the true long-period singleton contacts.


## 9. A direct density-one near-long period and singleton sector, with unrestricted drop

The preceding anchor results suppress short actual multiplier periods on subpower-density rows. A different consequence of the mixed Kummer splitting bound gives genuine **long base-period** exclusions on density-one prefixes, with no roughness restriction on the target order and no restriction on the factorization of the drop h. In this section we use the full tame base period d itself on an ordinary exponent interval, not the compressed period on the anchor.

The result in fact works for any two fixed nonzero multiplicatively independent rational numbers a,b (independence of their absolute values in the rational multiplicative group suffices). For this section call a prime p an actual contact at an integer t if p does not divide the fixed numerators or denominators of a,b and

    a^t = b mod p.

At any such contact define d=ord_p(a), τ=ord_p(b), h=d/τ, k=(p−1)/d and q=kh=(p−1)/τ. All of h,k,q are positive integers. For the original shifts a^n+c take b=−c/a^n0 and t=n−n0 for any fixed reference exponent n0. This gives the result for all fixed coprime independent integer pairs a,|c|, including either sign of the dyadic shift 3 used above. The reference need not be squarefree for the present tame statement.

There is a positive constant η depending only on a,b such that the following hold for the prime sector

    q ≤ η log p / loglog p,                           (25)

with small p below any fixed convenient threshold omitted.

**Near-long exclusion (all drops and all indices in (25)).** Fix 0<δ<1 and any ε_N≥0 tending to zero. On a density-one fraction of actual t∈[1,N], no prime contact in (25) has

    N^(1−ε_N) ≤ d ≤ N(log N)^(1−δ).                 (26)

In particular this excludes actual strict singletons with N<d≤N(log N)^(1−δ), where at most one exponent in the prefix can carry that prime, and applies without any square or Wieferich assumption. One may take the lower endpoint in (26) to be N exp(−A(log N)^c) for any fixed A>0, 0<c<1.

**Larger long-period cutoff in a growing-index sector.** Fix B>1 and A<B, with real A (for example A=B−1). For any function g(N)→∞, on a density-one fraction of actual t∈[1,N], no prime contact has all of

    p≥g(N),
    (loglog p)^B ≤ q ≤ η log p/loglog p,
    d ≤ N log N (loglog N)^A.                       (27)

There is no lower bound on d in this assertion. This also excludes the strict singleton sector N<d≤N log N (loglog N)^A without the extra p≥g(N) condition, since such d implies p>N.

The bounds apply separately or simultaneously to a fixed finite menu of independent pairs by taking the minimum η and a finite union of the exceptional rows. They are genuinely counted actual-row restrictions. They do not assert a squarefree row, control q beyond (25), or control d arbitrarily larger than the displayed endpoints.

### 9.1 Mixed degree and uniform splitting upper bound for arbitrary drops

An actual contact implies b lies in the cyclic subgroup generated by a of order d; hence τ|d. In the cyclic group of order p−1, a is a k-th power and b a q-th power. Thus p splits completely in the mixed Kummer field

    E_{h,k} = Q(ζ_q,a^(1/k),b^(1/q)),   q=kh.

It is unramified at every candidate p not in the fixed excluded set, since q|p−1. This field definition and necessary splitting condition impose no restrictions on the prime factors of h.

Choose two rational primes ℓ_1,ℓ_2 at which the valuation vectors of a,b have a nonzero 2×2 determinant Δ: such a pair exists by their assumed multiplicative independence modulo signs. Over Q(ζ_q), the Kummer group is generated by the classes of a^h and b modulo q-th powers. The kernel on (Z/kZ)×(Z/qZ) consists of pairs (u,v) for which a^(hu)b^v is a q-th power in Q(ζ_q). As in §3, its positive absolute-value q-th root lies in Q(ζ_{2q}), has degree D≤2 (all its conjugates are real), and rational norm valuations at ℓ_1,ℓ_2 yield

    q | D(h u v_{ℓ_i}(a) + v v_{ℓ_i}(b)),   i=1,2.

Taking the two integer linear combinations given by the valuation determinant gives k|2Δu and q|2Δv. The kernel has size at most (2|Δ|)^2, uniformly in h,k. Therefore, with a constant depending only on a,b,

    [E_{h,k}:Q] ≫_{a,b} φ(q) kq.                     (28)

This generalizes the elementary square-class bound used for the specified signed dyadic pairs.

We have the uniform upper bound

    π_split(x;E_{h,k}) ≪_{a,b} Li(x)/[E_{h,k}:Q]       (29)

whenever q≤η log x/loglog x for all large x, with η chosen sufficiently small. To check the uniformity, use the abelian subgroup over K=Q(ζ_q); its exponent divides q. The local principal-unit argument of §8.1 applies unchanged to any fixed rational pair a,b. The fixed ramification support 6 in that argument is merely replaced by the finite set of primes dividing the numerators or denominators of a,b. The log maximum Hecke conductor norm, log cyclotomic discriminant, and n_K log n_K have sum O_{a,b}(q log(2q)). Thorner–Zaman Theorem 1.4 applied to the identity class then yields (29) for small enough η, as in (17). No exceptional-zero asymptotic is needed here; we need only the upper bound, for which the possible additional term is at most Li(x). Thus (29) holds for arbitrary mixed fields in this local range and not merely for powerful order drops.

We use (28)–(29) to bound candidate primes; imposing the actual contact and exact order conditions only decreases their number.

### 9.2 Counting unrestricted pairs by base period

Write `div(q)` for the number of positive divisors of q. For every fixed small ε>0,

    Σ_{q≥Q} div(q)/(φ(q)q) ≪_ε Q^(−1+ε),            (30)

where Q≥1. This follows from the elementary bounds div(q)≪_ε q^(ε/2) and q/φ(q)≪_ε q^(ε/2), followed by summation of q^(−2+ε).

Let D tend to infinity and consider primes in (25) with an actual contact phase and d≤D, with the additional condition q≥Q≥1 if desired. For any fixed pair k,h with q=kh that occurs, p=kd+1≤kD+1. The local bound (25) at an actual p implies q≤η log(kD+1)/loglog(kD+1), since x↦log x/loglog x is increasing beyond the fixed omitted initial range. We can thus apply (29) at x=kD+1 for that pair. It gives at most

    ≪_{a,b} kD / [log D · φ(q) kq]
     = O_{a,b}(D/[log D · φ(q)q])

candidate primes for this pair, using (28). There are at most div(q) pairs h,k with product q. Summing this bound over pairs that occur and then over all q≥Q using (30) gives the uniform count

    #{p in (25) with a contact phase, d≤D, q≥Q}
        ≪_{a,b,ε} (D/log D) Q^(−1+ε).               (31)

A fixed finite collection of omitted primes can always be kept separate. The proof uses only an overcount by the mixed splitting banks; there is no claim of field-independent density for exact multiplicative orders.

### 9.3 Dyadic reciprocal-period bound and actual near-long rows

For a dyadic height interval x≤p<2x, every admitted pair in (25) has q≤η log(2x)/loglog(2x). Applying (29) at 2x and weighting by 1/d=k/(p−1)≪k/x, its total reciprocal-base-period mass is at most

    O_{a,b}(k / [log x · φ(q) kq])
       = O_{a,b}(1/[log x · φ(q)q]).

Sum over the allowed divisor pairs as in (30). We obtain

    Σ_{x≤p<2x, (25), q≥Q, phase exists} 1/d
        ≪_{a,b,ε} Q^(−1+ε)/log x.                   (32)

This is a base-period weight, not a target-period weight. Its summability over q uses arbitrary h, because cancellation of the extra factor k removes the previous 1/h reciprocal obstruction.

Also every p in (25) with d≤D satisfies p≪D log D, since p≤kD+1≤qD+1 and q≤η log p (the elementary monotonicity of p/log p gives the displayed implication for large D). If d≥Z>e^e, then p>Z. Summing the dyadic estimates (32) between these endpoints gives

    Σ_{(25), q≥Q, Z≤d≤D, phase exists} 1/d
      ≪ Q^(−1+ε) [ log(log(C D log D)/log Z) + 1/log Z ],   (33)

where the absolute endpoint constant C may depend on a,b, and the interval is empty if its lower endpoint exceeds its upper endpoint. The logarithmic expression is merely the integral upper bound for the dyadic sum of 1/log x.

For each prime with a contact phase, the actual exponents t are one residue class modulo d. Thus among t=1,...,N there are at most N/d+1 hits, including when d>N and only a singleton is possible. Summing this actual counting inequality using (31) and (33), the number of rows with any particular contact in the stated window is bounded by

    ≪ Q^(−1+ε) ·
      { N[log(log(C D log D)/log Z)+1/log Z]+D/log D }. (34)

No independence or relative period rounding has been used; this is an additive actual row count.

Take Q=1, Z=N^(1−ε_N), D=N(log N)^(1−δ). Then the bracketed logarithmic term in (34) tends to zero, as log(C D log D)/log Z=(1+O(loglog N/log N))/(1−ε_N). The count term D/(N log D)=O((log N)^(−δ)) also tends to zero. This proves (26). More quantitatively its exceptional fraction is O(ε_N+loglog N/log N+(log N)^(−δ)), with constants for fixed a,b,δ.

For reference (34) also yields a moving-threshold version: if Q=Q(N)→∞, Z=N^α for fixed α>0, D=N log N F(N)≤N^C for a fixed C, and F(N)=o(Q^(1−ε)), then the entire window Z≤d≤D with q≥Q and (25) is excluded on density-one actual rows. In particular long singleton windows can be extended past N log N for growing lower index cutoffs.

### 9.4 Convergent large-index bank and the larger cutoff (27)

For the variable lower condition q≥(loglog p)^B, apply (32) on each dyadic height interval with Q=(loglog x)^B. For ε sufficiently small that s=B(1−ε)>1, the total global reciprocal-base-period mass of this bank converges, because its dyadic upper bounds are

    ≪ 1/[log x · (loglog x)^s],

whose sum over dyadic x converges. Hence the tail mass over p≥g(N) tends to zero for every g(N)→∞. This holds without any order-drop restriction or bound on the periods in the reciprocal sum.

We still need an actual counting error bound for the finite period window. Among primes in this bank with d≤D, discard first the at most O(sqrt D) distinct primes p≤sqrt D. Every remaining prime has q≥(loglog p)^B≥c_B(loglog D)^B for all sufficiently large D. By (31) the number of remaining primes is

    ≪_{a,b,B,ε} D/[log D · (loglog D)^s].             (35)

Now take D=N log N (loglog N)^A and choose ε>0 so small that (s=B(1−ε)>max(1,A)). Then sqrt D=o(N), and the right-hand side of (35) is O(N(loglog N)^(A−s))=o(N). Summing the actual class count N/d+1 over the bank additionally restricted to p≥g(N) and d≤D gives o(N), since the reciprocal tail gives o(N) for the main and (35) gives o(N) for the rounding. This proves (27), including its strict singleton consequence.

All conclusions in this section concern actual contacts on ordinary, unanchored exponent rows. A density-zero exceptional set here need not be negligible relative to the subpower-density anchor survivor sets in §§1–8, so this section does not silently combine those two different survivor constructions. The unrestricted fixed-shift squarefree problem remains open.


## 10. Close the near-long compressed-period gap on the anchored survivor rows

Sections 1–8 used a uniform relative rough-sieve rounding cutoff Q_* that falls below the multiplier interval M. The unrestricted counting estimate of §9, applied now to the actual compressed period and with an appropriate target-period weight, fills much of this gap on the SAME anchored rows. In particular the enlarged range includes genuine strict singleton phases in the multiplier interval.

Keep T=floor((log N)^c), 0<c<1, H=lcm(1,...,T), M and R=Mρ_T and Q_* as in §1 or §6, with the indicated fixed reference and signed target b. Write L=log N. For any fixed δ>0 define

    V=M L/(log L)^(2+δ).                              (36)

Then among the actual rough multipliers 1≤m≤M, gcd(m,P_T)=1, the number of rows having any prime contact of arbitrary order drop h satisfying

    q=kh ≤ eta_0 log p/loglog p,
    Q_* < s ≤ V,   s=d/gcd(d,H),                     (37)

is o(R). The contact is interpreted at t=Hm relative to the reference seed. The constant eta_0 may be shrunk as in §9 and is independent of N. There is no assumption here that h is powerful, small, or supported on primes at most T. Primes below a fixed threshold can be omitted; their periods are eventually below Q_*.

For the narrower h-family consisting of powers of two times an odd powerful integer (in particular for either mixed family of §6), the larger endpoint

    V'=M L/(log L)^(1+δ)

is available in (37) with the same o(R) exception estimate. This follows from the absolute reciprocal pair sum for this family.

Consequently the positive-fraction rough survivor sets of §§1–8 can be required to satisfy these extra exclusions without compromising their stated row-count conclusions. In particular all contacts of the previously eliminated reduced or mixed families with admissible local q and compressed period up to the corresponding enlarged endpoint are now excluded (the earlier conditions handle s≤Q_* in those families and this section handles the rest). In the long range (37) even unrestricted h is excluded. The additional range V>M contains actual one-hit multiplier singleton periods s>M. It is not a claim about full-prefix singleton periods d>N unless they also satisfy the stated compressed-period condition. The same argument applies for both signs on the same survivor rows by finite union.

### 10.1 An unrestricted target-period weight sum

For actual contacts relative to the fixed reference, retain d,τ,h,k,q as before. We use the general mixed degree and completely splitting upper bound (28)–(29). For a dyadic p-height interval [x,2x) in the local range q≤eta_0 log p/loglog p, weighting by reciprocal TARGET order 1/τ=q/(p−1) gives, for one pair h,k with q=kh, the upper bound

    Σ_candidate primes on [x,2x) 1/τ
       ≪ q / [log x · φ(q) kq]
        = O(1/[log x · φ(q) k]).                     (38)

No roughness or exact-order sieve is used here. The necessary mixed splitting condition alone suffices.

Let σ_{−1}(q)=Σ_{k|q}1/k. We shall use the elementary sum estimate

    Σ_{q≤Z} σ_{−1}(q)/φ(q) ≪ log(2Z).                (39)

For completeness define the multiplicative function F(q)=qσ_{−1}(q)/φ(q), F(1)=1. Write F=1*g with g=F*μ. Its prime-power values are

    g(ℓ)=2/(ℓ−1),
    g(ℓ^e)=ℓ^(−e)/(1−1/ℓ),  e≥2.

These follow by subtracting successive F(ℓ^e), since F(ℓ^e)=(1−1/ℓ)^(-1)Σ_{j=0}^eℓ^(−j) for e≥1. All g values are nonnegative and Σ_d g(d)/d converges absolutely by its Euler product (each nontrivial local sum is O(1/ℓ²)). Hence

    Σ_{q≤Z} F(q)/q
       = Σ_{d≤Z} g(d)/d · Σ_{m≤Z/d}1/m
       ≪ log(2Z),

proving (39).

If h is a power of two times an odd powerful integer, there is the stronger numerical bound

    Σ_{allowed h, k≥1} 1/[φ(kh) k] < ∞.              (40)

Indeed 1/[φ(kh)k] ≪_ε (kh)^ε/(k²h), and absolute convergence follows as in (22) for any 0<ε<1/2. Thus summing (38) over all q≤Z and all divisor pairs gives O(log(2Z)/log x) uniformly, or O(1/log x) in the powerful odd-part family.

### 10.2 The compatible compressed period local identity

Fix an actual prime contact on a rough multiplier row, so the true relation is gcd(d,Hm)=h. At any prime ℓ≤T, m is a unit, and hence

    v_ℓ(h)=min(v_ℓ(d),v_ℓ(H)).

At primes ℓ>T the anchor H is a unit. Therefore

    gcd(d,H)=h_{≤T},    s=d/gcd(d,H)=τ h_{>T}.        (41)

This is necessary at every compatible contact, not an assumption about the order drop. In particular τ≤s and s≤d. The tame phase in t has period d and gives at most one residue class of m modulo s; incompatible primes have no hits. Thus over the whole ordinary multiplier interval 1≤m≤M the hit count is at most M/s+1, and using this whole interval instead of the rough subset is a valid upper bound.

Now impose the local q cutoff and s≤V from (37). Since τ≤s≤V and p=qτ+1, we have p≪V log V and q≪log V≪L, by the same monotonicity argument as in §9. If s>Q_* then p≥d+1>s>Q_*. Thus all contributing prime heights lie within

    Q_* < p ≤ C L V.

For sufficiently large N this p-height window has log x≍L throughout its dyadic intervals: log M=L−O(T), while

    log(M/Q_*)=O(T/log T + loglog T),

by the definitions of E_T,ρ_T,Q_*. The upper factor C L V relative to M is polynomial in L. Consequently the number of dyadic p-height intervals needed is O(T/log T+log L). This narrow range statement uses both the ACTUAL compressed lower period and the upper local index cutoff; it does not assume τ=s.

### 10.3 Main and additive rounding on the actual rough interval

Using 1/s≤1/τ from (41), the unrestricted bound (38)–(39), and q≪L, we obtain

    Σ_{compatible bank (37)} 1/s
        ≪ (log L / L) (T/log T + log L)
        ≪_c T/L + (log L)²/L.                      (42)

The total of the M/s parts of the actual class counts is o(R), since M/R=1/ρ_T=O(log T) and T=L^c with c<1.

For the additive one-per-prime part, every candidate in (37) has τ≤V. For a fixed pair h,k, p≤qV+1, and the local q cutoff at the candidate p ensures the uniform splitting upper bound (29) can be used at the endpoint qV+1 (the monotone local cutoff is valid there). In conjunction with (28) this gives a count at most

    O(V/[log V · φ(q) k])

for that pair. Sum over q≪L and divisor pairs using (39). The whole distinct-prime count is therefore at most

    O(V log L / L) = O(M/(log L)^(1+δ))=o(R),

by (36) and R≍M/log T. This overcounts all candidate primes through τ≤V, so in particular bounds the compatible actual bank. Combining this rounding with (42) proves the claimed o(R) row coverage without a count of unknown native primes.

For the narrower powerful odd-part drop family use (40) in both estimates instead of (39). The log-height window with V' has the same O(T/log T+log L) width. The weighted sum in (42) is then bounded by O((T/log T+log L)/L), and its M-times contribution is still o(R). The prime count is O(V'/L)=O(M/(log L)^(1+δ))=o(R). This yields the larger endpoint V'. The conclusions persist under the earlier optional smoothness and first-lift restrictions because we are only deleting o(R) of the same actual rough rows.

The unrestricted-drop estimate in this section is specific to the near-long COMPRESSED period window. It does not control unrestricted h in the shorter period bank, nor arbitrary q or periods beyond V. It also does not identify the earlier subpower-density rough survivor set with the unanchored density-one family of §9. It directly performs the actual row count on that same rough anchor, and is a partial bridge across the multiplier singleton boundary, not a squarefree-infinitude proof.


## 11. An elementary higher-index bridge using the index of the actual period

The Brun–Titchmarsh theorem alone allows a substantially larger local index than (25) or (37) when the possible indices form a sufficiently sparse set. More importantly, we may use the index of the period being counted, instead of the target-order index q=kh. Thus the result places **no restriction at all on q** apart from what follows from the stated actual-period index condition. This is useful when h is large.

For ordinary exponent rows the relevant index is k=(p−1)/d. For the deterministic multiplier anchor t=Hm the relevant period is s=d/gcd(d,H), so define its compressed index

    j=(p−1)/s = k gcd(d,H).

Both indices are integers. At an actual compatible contact on a rough multiplier row, (41) shows j=k h_(≤T), so j divides q and does not involve the rough part of the actual order drop. Therefore a bound on j can handle contacts with arbitrarily large h_(>T), even when q is much larger than the permitted local compressed index.

Here are two unconditional variants, each applying to any fixed a,b for which the prime-field contact condition a^t=b is defined away from their fixed numerator and denominator primes. Multiplicative independence is not required.

### 11.1 Fixed-prime-support indices at subexponential local height

Fix a nonempty finite set S of primes of size r, and a real γ>0. A positive integer is called S-supported if all of its prime factors lie in S (including the integer 1).

For the anchored result, keep T=floor(L^c), L=log N, H=lcm(1,..,T), M,R,Q_* as above, with 0<c<1. Assume

    γ r+c<1.

For any fixed δ>0 put

    V_S=M L^(1−γr)/(log L)^(1+δ).

Then among the actual rough multiplier rows, the number having any prime contact satisfying all three conditions

    j is S-supported,
    j ≤ exp((log p)^γ),
    Q_* < s ≤ V_S                                      (43)

is o(R). This counts all actual contacts at any positive depth, with arbitrary h, k and q subject only to these compressed-index and period conditions. Thus the preceding anchored positive-fraction survivor sets can also avoid this whole long compressed phase bank. The endpoint V_S exceeds M, so (43) includes strict singleton periods in the multiplier prefix.

There is a corresponding unanchored, true full-prefix singleton statement. Under the same condition γr+c<1, for any 0<δ<1−γr put

    Z=N exp(−L^c),      D=N L^(1−γr−δ).

On a density-one fraction of actual integer exponents t∈[1,N], there is no prime contact satisfying

    k is S-supported,
    k ≤ exp((log p)^γ),
    Z ≤ d ≤ D.                                        (44)

Here h and q are again unrestricted, and D>N so actual full-prefix singletons N<d≤D occur in the excluded class. The permitted local index in this sparse-support sector is subexponential in log p and therefore can be vastly greater than the near-logarithmic cutoff, without an assumption on the population of Wieferich primes.

Since j divides q on compatible rough multiplier rows and k divides q always, the corresponding fixed-prime-support bounds with q in place of j or k are immediate weaker subcases of (43)–(44).

### 11.2 Dense polylogarithmic compressed or base indices

Alternatively, for any fixed 0<α<1−c there is no prime-support restriction on the index in the following variants.

On the same anchored rows, one may exclude all actual contacts with

    j ≤ (log p)^α,
    Q_* < s ≤ V_α := M L^(1−α)/(log L)^(1+δ)

at the cost of o(R) rows, for every fixed δ>0.

On ordinary exponent rows, for any fixed 0<δ<1−α one may exclude all actual contacts with

    k ≤ (log p)^α,
    N exp(−L^c) ≤ d ≤ D_α := N L^(1−α−δ)

on a density-one fraction of actual rows t∈[1,N]. Again h and q are unrestricted. These are elementary long-period statements and can cover large target indices even in the case of a very small base index.

### 11.3 Proof by dyadic actual-period intervals

For a fixed prime p and a compatible anchored phase, the actual solution m lies in a single residue class modulo s=d/gcd(d,H) (this follows by solving the original linear congruence in t=Hm modulo d). Thus the number of rough multiplier hits is at most M/s+1, using the whole multiplier interval for an upper bound. On unanchored rows the corresponding bound is N/d+1. Write u for the relevant period (s or d) and i for the relevant index (j or k). In either case

    p=i u+1.

We need no other arithmetic condition on these candidates.

For the S-supported variant, first note that the permissible i in either period window satisfies

    i ≤ exp(O(L^γ)).                                  (45)

Indeed u is at most M or N times a fixed power of L, hence log(u+1)≤L+O(log L). The identity p=i u+1 and the local condition log i≤(log p)^γ imply v=log p satisfies

    v ≤ L+O(log L)+v^γ.

Since the assumed γr+c<1 forces γ<1, for large L this yields v≤2L+O(1): if v is large, v^γ≤v/4, and for v≥2L the displayed upper bound would be strictly smaller than v. The log i bound then gives (45). There are at most O_S((1+L^γ)^r)=O_S(L^(γr)) such S-supported i, because the exponent of each fixed prime is at most a constant times L^γ. Also i/φ(i) is bounded uniformly on S-supported integers. Summing over the admitted index possibilities,

    Σ_i i/φ(i) ≪_S L^(γr).                            (46)

For the dense polylogarithmic variant, the same reasoning gives i≪L^α. In this case we use the elementary bound Σ_{i≤X} i/φ(i)≪X, which follows by the identity

    i/φ(i) = Σ_{v|i} μ²(v)/φ(v)

and the convergent product Σ_v μ²(v)/(vφ(v)) = ∏_ℓ(1+1/(ℓ(ℓ−1))). Thus in this variant

    Σ_i i/φ(i) ≪ L^α.                                 (47)

In both cases denote by ν the exponent γr or α in (46) or (47). We have ν+c<1, and a uniform bound O(L^ν) on the admitted weighted index inventory. This bound is purely numerical, not an assertion about how often such indices occur.

Now dyadically partition the ACTUAL PERIOD u, rather than the prime height. On any dyadic period interval Y≤u<2Y and for one fixed i, candidate primes satisfy p≡1 mod i and p≤2iY+1. The classical Brun–Titchmarsh theorem gives at most

    O(iY/[φ(i) log Y])

such primes, since its modulus is i and its endpoint divided by i is comparable to Y. For i=1 the same bound follows from the elementary upper prime bound. This theorem is valid for endpoint greater than modulus; no assertion requiring modulus below a fractional power of the endpoint is needed. Weighting by 1/u≤1/Y, the reciprocal period mass for this fixed i is O(i/[φ(i)log Y]). Summing over the finite weighted inventory (46) or (47) bounds the whole dyadic period mass by

    O(L^ν / log Y).                                   (48)

The advantage of dyadically partitioning periods rather than prime heights is that the number of period intervals does not depend on the possibly enormous index i.

For the anchored window (43) or its dense variant, the actual period range is Q_*<u≤V, with V=M L^(1−ν)/(log L)^(1+δ). Throughout it log u∼L, because log M=L−O(T) and
log(M/Q_*)=O(T/log T+loglog T). The number of dyadic period intervals is O(T/log T+log L). Thus the total bank reciprocal period mass is at most

    O(L^(ν−1)(T/log T+log L)).

On multiplying by M/R=O(log T), this tends to zero because ν+c<1. For the additive one-per-prime rounding, use the endpoint p≤i V+1 and the same Brun–Titchmarsh bound, without period dyadic partition. Summing the counts for admitted i gives

    O(V L^(ν−1)) = O(M/(log L)^(1+δ)) = o(R).

These are counts of all candidate primes (distinct primes are at most their sum over indices), so they bound the actual compatible bank. The hit count M/s+1 now shows o(R) affected rough rows. This proves the anchored conclusions.

On unanchored rows, the period window Z≤u≤D has Z=N exp(−L^c), D=N L^(1−ν−δ) and hence log u∼L and O(L^c+log L) dyadic intervals. The reciprocal mass upper from (48) is O(L^(ν+c−1)+L^(ν−1)log L)=o(1). The additive prime count at endpoint D is O(D L^(ν−1))=O(N L^(−δ))=o(N). Using the actual congruence hit count N/d+1 proves the density-one conclusions. No order-drop restriction, Kummer splitting assumption, or estimate for Wieferich primes was used.

This is a qualitative enlargement at higher index, and its index is the one attached to the ACTUAL period rather than to a chosen target order. It still does not control unrestricted large indices with dense prime support, shorter compressed periods outside the earlier banks, or arbitrary much longer actual periods.


### 11.4 General weighted index inventories, including arbitrary-support full indices

The proof of §11.3 uses only the numerical bound on the weighted index inventory. In particular, let I be any set of positive integers for which, for some constants θ≥0 and C_I,

    Σ_{i≤X, i∈I} i/φ(i) ≤ C_I X^θ       (X≥2).

Fix any A>0 with Aθ+c<1, and admit only actual-period indices i∈I with local condition i≤(log p)^A. Then the conclusion of the dense polylogarithmic variant of §11.2 holds with ν=Aθ in place of α: the anchored upper period is M L^(1−ν)/(log L)^(1+δ), and the unanchored upper period is N L^(1−ν−δ), with 0<δ<1−ν in the latter. Indeed the argument p=i u+1 with u at most N times a fixed power of L again implies i≪_A L^A, and the hypothesized inventory therefore has weight O(L^ν). The same dyadic and endpoint counting in §11.3 applies without modification. This also proves a fixed-support type version whenever the weighted inventory Σ_{i≤X,i∈I} i/φ(i) is O((log X)^r) and the local index condition is i≤exp((log p)^γ) with γr+c<1.

For an explicit arbitrary-prime-support example let m≥2 be fixed, and say an integer is m-full if every prime in its factorization has exponent at least m (1 is included). The count of m-full integers ≤X is O_m(X^(1/m)). To see this, write each prime exponent e≥m either as a multiple of m, or as e=m u+(m+r) with u≥0 and 1≤r≤m−1. This gives a representation

    i=b_0^m ∏_{r=1}^{m−1} b_r^(m+r),

with the latter b_r squarefree (and they can be chosen with pairwise disjoint prime supports). Dropping these restrictions and summing the possible b_0 gives an upper count

    X^(1/m) ∏_{r=1}^{m−1} Σ_{b≥1} b^{−(m+r)/m}
       = O_m(X^(1/m)).

Since i/φ(i)≪_ε i^ε for every fixed ε>0, the weighted inventory for this class is O_{m,ε}(X^(1/m+ε)). Consequently the same actual-period-index exclusions hold for any fixed exponent

    A < m(1−c),     i m-full,    i≤(log p)^A,

choosing ε>0 small enough to make ν=A(1/m+ε)<1−c. There is no restriction on the primes appearing in i. For suitably large m this is a genuinely higher polylogarithmic index cutoff than the nearly logarithmic Kummer cutoff, and as in §11.3 it is an exclusion on the full stated actual rows, including their long singleton sectors, without any Wieferich estimate. The unrestricted index class or unrestricted longer periods are not covered by this sparse-inventory argument.


## 12. The rough BASE-order bank without a growing rough anchor

There is an important distinction between the order-drop condition h=1 and the sufficient consequence d being T-rough. The earlier anchored reduced screen used h=1 to force d to be T-rough. But the candidate Kummer count itself does not need h=1 once the BASE order d is already T-rough: an actual tame contact places b in the cyclic group generated by a, so both a and b are k-th powers modulo p, where k=(p−1)/d, regardless of h. This also permits the previous sharp bounds on a much denser low-order-profile survivor set.

In this section we use a different anchor from the growing primorial anchor of §§1–8 and 10–11. All periods are BASE periods d, not target orders τ or long compressed periods. We keep L=log N and T=floor(L^c).

### 12.1 The unconditional rough-base-order bank

For a fixed signed target +3 with reference exponent n0=1 or 2, or the common reference exponent n0=2 for both signed shifts ±3, consider all actual contact primes satisfying

    d strictly T-rough,   k≤eta_0 log p/loglog p,
    d≤N (log N)^(1−δ),       0<δ<1.                  (49)

Here “strictly T-rough” means every prime divisor of d is >T. There is NO condition on h or q=kh. The reciprocal BASE-order mass of this bank is at most

    (C/c)+o(1),                                      (50)

where C=0.17 for the single plus-sign bank and C=0.59 for the union of the two signed banks (counting incidences twice if necessary). Its cardinality is

    O(N(log N)^(−δ)).                                (51)

The constants eta_0 may be taken as the smaller of the previous signed choices.

**Proof.** If d is T-rough, set p=kd+1 as usual; d is odd and a=2 and b=−3/2^(n0) or +3/2^(n0) are both k-th powers modulo p. Nothing in the Kummer splitting argument for the candidate reduced bank required exact order d of b. We only used p=kd+1 with d T-rough, these two power conditions, and the exact valuations v_ℓ(p−1)=v_ℓ(k) for ℓ|k once T exceeds the fixed k. For the single plus sign the Kummer field
`Q(ζ_k,2^(1/k),(−3/2^(n0))^(1/k))`
is unchanged by multiplying the second rational generator by an integer power of 2. The same applies to the minus sign with +3. The quadratic conditions and κ kernel factors computed in §§2–3 and §7 for the reduced candidate banks therefore remain exactly as stated. In particular the field splitting degree is ≫φ(k)k² uniformly.

The fixed-k rough prime sieve of §4 and the uniform tail calculation of §8 can consequently be applied with the variable called d throughout, regardless of the actual τ. The quantity k plays the role of q in the sieve calculation with the auxiliary parameter h set equal to one. This is just an auxiliary candidate-count indexing; it does NOT assume the actual drop d/ord_p(b) equals one. The local cutoff on this auxiliary index is precisely (49). The new upper endpoint d≤N(log N)^(1−δ) changes loglog of the endpoint by o(1), so all the fixed-field constants in §§4 and 7 remain unchanged. It also keeps p≪N(log N)^2 in the local index range, so the integrated minimum bound and high-index tail of §8 apply unchanged. This proves (50), including its strict numerical margin from the earlier proofs.

For cardinality, each admitted k gives p≤kD+1 with D=N(log N)^(1−δ). The uniform completely splitting upper bound (17) with the reduced candidate field at this endpoint gives

    O(kD/[log D · φ(k)k²])
      = O(D/[log D · φ(k)k])

possible primes. The local cutoff at a candidate p is inherited at the larger endpoint as in §9. Summing over k (using convergence of Σ1/(φ(k)k)) proves (51).

There is a small-prime technicality: d=1 cannot occur for a=2 at p>2, and when d T-rough it follows d>T, so no fixed reference prime enters this bank for large N.

### 12.2 Dense simultaneous low-profile, post-plateau and rough-base exclusions

Use the audited [joint low-order profile recurrence](shifted-power-superlog-joint-low-order-profile-recurrence.md), especially §§4–5, and its [ordinary period inventory and first-lift extension](dyadic-ordinary-period-inventory-singleton-pressure.md), §§4, 5(a), 8. We specify exactly the shared features of that sieve that we use.

Fix 0<δ<1, and choose a sufficiently small positive constant c_0 in those profile parameters. Let

    Z=N(log N)^(1−δ),
    R0≤U=U(N)≤c_0(loglog N)^(4/3)(logloglog N)^(2/3),
    U→∞.

(Here U denotes the low-order profile cutoff; it is called R in the linked notes. It is not the rough-row main-term count.) We use the version of that profile theorem for fixed reference exponent n0=2, whose actual reference values 7 and 1 are squarefree for both signs. For the plus sign alone one may equally use reference exponent 1 or 2.

The profile proof constructs a pinned AP n=n0+H0 t, finite interval length Y in t, followed by small forbidden sets of residue classes at some good sieve primes. Both the pinned AP modulus H0 and those good sieve primes are supported on primes at most U apart from a fixed finite support (the good sieve primes arise as prime factors of the base orders ≤U). Its exact inclusion-exclusion comparison uses a main quantity Y P and error E satisfying

    Y P ≥ N exp(−O(U^(3/4)/(log U)^(3/2)))
              = N(log N)^(-o(1)),
    E ≤ exp(O(U^(3/4)/sqrt(log U))),
    E ≤ (log N)^(δ/4)                               (52)

after reducing c_0 if necessary. The full good-sieve row count is at least (9/10)Y P−O(E). For any actual phase class of t with a period v coprime to all good sieve primes, the hit count after their restrictions is at most

    (11/10)(Y/v) P + O(E).                           (53)

These are the exact Bonferroni upper and lower counts in the cited profile proof (§5), not asymptotic independence assumptions.

That proof, together with §5(a) and §8 of the period inventory note, also allows deletion of an actual first post-plateau lift bank at every prime satisfying at least one of

    p≤Z,  d≤Z^(2/3),  pd≤Z^(5/3),  τ≤Z^(1/2),       (54)

where τ is relative to the fixed squarefree reference. The bank count is O(N(log N)^(-δ)); its weighted ordinary/first-lift main is o(1) relative to Y P as U→∞, and its total rounding is o(Y P) by (52). The exact low-order profile agrees with the squarefree reference at every prime d≤U. These facts hold for a fixed finite list of independent base/target pairs; hence for either of our sign menus, with the same reference exponent.

Now take any fixed c satisfying

    (11/9) C < c < 1,

with C=0.17 for the plus sign or C=0.59 for the simultaneous signs. In particular c=0.25 or c=0.8, respectively, are valid concrete choices. Put T=floor((log N)^c) as in §12.1. Throughout the indicated U range, every prime factor of H0 and every prime of the good-prime sieve is eventually ≤T.

For each actual contact in the rough-base-order bank (49), d is coprime to H0 and to all good sieve primes. Its unique tame phase on n projects to a unique phase on t of the SAME period d, since H0 is invertible modulo d. This uses only the actual phase, not the value of its order drop h. Apply (53) with v=d. Summing the main terms over the bank is at most (11/10)(C/c+o(1))Y P by (50). Summing additive errors is O(N(log N)^(-δ) E)=o(Y P) by (51)–(52). We may remove this whole bank and the first-lift bank (54) by union subtraction. Their sum is strictly smaller than (9/10)Y P for sufficiently large N because U→∞ and 11 C/(10 c)<9/10.

We have therefore proved the following actual simultaneous result on at least N(log N)^(-o(1)) distinct rows n≤N:

* Every prime with d≤U has precisely its squarefree reference valuation.
* Every actual first lift at depth w_p+1 (including ordinary square owners, and post-plateau lifts at base-native primes) satisfies p>Z, d>Z^(2/3), pd>Z^(5/3), and τ>Z^(1/2). In particular every post-plateau square owner is a strict singleton through the original exponent prefix, not merely on a multiplier prefix.
* There is NO actual contact at any positive depth satisfying (49), with **arbitrary h and q**.

For the simultaneous sign variant all three conditions hold on the same actual rows for BOTH signs. The cardinality is the denser profile sieve cardinality from (52), not the subpower-density count of the deterministic growing primorial anchor. Here the arithmetic bank itself asks for T-rough BASE order, instead of obtaining T-rough target order from the h=1 condition on a large anchor. The distinction is essential: no assertion has been made for arbitrary base orders having small-prime factors.

### 12.3 Combine the genuinely long sparse-index and unrestricted-drop sectors

The density-zero unanchored exceptional sets from §§9 and 11 may now also be combined with §12.2 when their quantitative fraction is a negative power of L. This is legitimate because the new survivor set is N L^(-o(1)), rather than N exp(−L^c).

For instance fix 0<β<1 and use the near-long window

    Z_0=N exp(−L^β),     D=N L^(1−δ)

of §9, with Q=1 in that section's bound (34). Its quantitative exception count is O(N(L^(β−1)+log L/L+L^(−δ)))=N L^(−κ) for some κ>0. Hence one can additionally exclude every actual contact of **arbitrary order drop, with or without T-rough base order**, whose target-order index q=kh≤eta log p/loglog p and whose base period is in this window. In particular the true full-prefix singleton portion d>N of that window is simultaneously excluded at these indices.

Likewise any fixed unanchored elementary period-index variant of §11 with ν+β<1 (using β in place of its lower-endpoint c) and fixed δ'>0 has exception count O(N(L^(ν+β−1)+L^(−δ')))=N L^(−κ') for some κ'>0. It can be deleted from the same denser survivor rows. For example this allows S-supported base indices k≤exp((log p)^γ), γ·|S|+β<1, or arbitrary-support m-full base indices in the higher polylogarithmic ranges of §11.4, on their stated near-long period windows. There is no claim of an intersection between a density-one exceptional complement and a much thinner anchor survivor set without such a quantitative margin; the margin here is explicitly available.

These are additional restrictions on actual high-order and singleton owners. Even on these much denser rows, native plateau squares at unrestricted nonrough base orders, higher indices or longer periods remain possible. This does not prove the fixed-shift squarefree-infinitude assertion.


### 12.4 Replace the full order drop by an absorbed small part

The mixed Kummer argument admits a further strengthening on an actual pinned exponent progression. One need not constrain the full actual order drop h to a powerful family. It is enough to constrain an absorbed small part of the BASE order.

More precisely, consider the deterministic anchor H of §§1–8 or the denser low-profile pin H0 of §12.2; denote that chosen modulus by F. Let an actual base order decompose as

    d=u v,   u=d_(≤T),   v T-rough,

where u means the full part supported on primes ≤T, and suppose

    u | F.                                           (55)

All prime factors of F and, in the denser profile case, all good sieve primes are eventually ≤T. Since the actual shifted exponent difference equals F times its parameter, the identity gcd(d,t)=h shows that u divides h. In particular the true target order τ=d/h divides v, although h/u may have arbitrary rough prime factors. The actual compressed tame period on the multiplier is v=d/gcd(d,F), because gcd(d,F)=u by (55).

With j=ku=(p−1)/v, we have the necessary conditions

    p=jv+1,   a is a k-th power mod p,
    b is a j-th power mod p.

The second condition follows because b has order τ dividing v. Thus the mixed Kummer candidate count of §6 applies with its numerical variables (h,τ,q) replaced by (u,v,j). This is just a change of the candidate bank; the actual order drop remains h, which need NOT equal u. The arithmetic proof of the local constraints in §6.1 used only that b has odd order, that a has order d=u v, v is T-rough, and the asserted mixed power conditions. All hold here. For the field
`Q(ζ_j,2^(1/k),b^(1/j))`,
the norm kernel bound and degree formula are therefore unchanged with u in place of the old h. Fixed pair k,u has identical exact valuation constraints at small primes because v is T-rough.

Likewise the uniform tail of §8 applies verbatim to the candidate variables u,v,j, with reciprocal candidate period v replacing the old τ. If u is in a specified powerful-drop family, the summability proof there concerns precisely the numerical pair k,u; it does not depend on the factorization of the actual larger h. Consequently all those candidate reciprocal-period upper constants remain valid for the following bank:

* u a power of two, for the plus sign at seed7: constant C=0.64;
* u odd part powerful and avoiding 3, also allowing arbitrary powers of two, for the plus sign at seed7: C=0.75;
* at the common ±3 seed, plus-sign u in the latter family and k even, and minus-sign u=1: combined constant C=0.82.

The candidate bounds impose j≤eta_0 log p/loglog p locally but not a restriction on the actual q=kh. The actual drop h/u can have arbitrary rough prime support and size. We can use the same earlier strict constants C/c because the complete weighted candidate bank is identical after this relabeling.

On the deterministic anchor H=lcm(1,..,T), one may therefore replace the corresponding short mixed-powerful exclusions of §§6–8 by the enlarged actual bank

    d_(≤T)=u in the chosen family, u|H,
    j=ku≤eta_0 log p/loglog p,  v=d/u≤Q_*.

There is no need for the earlier stronger condition ℓ^(vℓ(h)+1)≤T on the full actual h; (55) is the actual relevant compatibility here. The single compressed tame phase has period v, coprime to all rough sieve primes. Its rough count is R/v+O(E_T). Thus the same relative rounding and positive-fraction survivor counts apply, with all earlier first-lift and optional smooth restrictions. Section 10's long compressed bridge used the cutoff on actual q; for the enlarged pseudo-drop bank one should not automatically replace q by j in that section's unrestricted Kummer argument. Instead the elementary actual-period-index long bridge of §11 applies whenever its own local numerical index condition on j is met. No unsupported mixed-period claim is made here.

On the denser profile anchor F=H0 of §12.2, for the plus sign the stronger short-bank conclusion also holds, with u a power of two if c>(11/9)0.64, or u with powerful odd part avoiding 3 if c>(11/9)0.75, and c<1. In place of the last rough-base-order exclusion of §12.2 require

    d_(≤T)=u in the chosen family, u|H0,
    j=ku≤eta_0 log p/loglog p,
    v=d/u≤Z=N(log N)^(1−δ).                          (56)

For each such actual prime the projected period v is coprime to the good sieve primes, so the actual AP upper count (53) holds with this v. The reciprocal-period mass of the enlarged candidate bank is bounded by (C/c)+o(1), exactly as above; the endpoint Z instead of N has no effect on the leading constants. Its cardinality is O(Z/log Z): for each pair k,u and j=ku, p≤j Z+1 and the uniform splitting upper count using the mixed field of degree ≫φ(j)kj gives O(Z/[log Z φ(j)k]). The infinite numerical sum of 1/[φ(ku)k] over the allowed families converges by the same argument as (40). Thus total additive rounding is O(N(log N)^(-δ) E)=o(Y P). The strict numerical gap with (53) and the first-lift o(1) main yields the same N(log N)^(-o(1)) actual survivor rows with the preserved low-order profile and first-lift restrictions. The quantified actual long-window density-zero intersections of §12.3 are still available.

We have stated this denser mixed enlargement for the single plus sign, so the displayed Bonferroni gap with the chosen constants is strict. The simultaneous deterministic variant above has its own valid constants but no additional denser simultaneous mixed claim is made here. In all these replacements the full actual order drop may have arbitrary rough prime factors. This removes a real nonreduced sector rather than just changing a notation for the earlier drop bound. Native owners whose base small part does not satisfy (55), whose pseudo-drop is outside the bank, or whose index and period are uncontrolled remain possible.


### 12.5 Long base-period consequences with no cutoff on the target index

The unanchored density-one conclusions of §9 admit a stronger index assumption: it is enough to impose the local cutoff on the BASE residual index

    k=(p−1)/d ≤ eta log p/loglog p,

rather than on q=kh. The two conclusions (26)–(27), their quantitative counting versions, and all their parameter ranges remain valid with k in place of q in the prime-sector conditions (25) and (27). There is no longer a restriction on q; h and q can be arbitrarily large.

Indeed at any genuine contact between a,b, both a and b belong to the cyclic subgroup of order d and therefore both are k-th powers modulo p. Hence p splits completely in the candidate field

    L_k=Q(ζ_k,a^(1/k),b^(1/k)),

of degree ≫φ(k)k² for fixed independent rational a,b. This is the special case h=1 of the degree argument (28), used as a candidate-field estimate only; it imposes no order equality for b. The uniform splitting upper bound (29) applies to this field for the local k cutoff. For each index k, primes with d≤D have p≤kD+1, so their count by the same endpoint argument of §9.2 is O(D/[log D · φ(k)k]). Also their weighted reciprocal BASE-period mass on x≤p<2x is O(1/[log x · φ(k)k]), since 1/d=k/(p−1). Summing over k≥K uses Σ_{k≥K}1/(φ(k)k)≪_ε K^(−1+ε), with no multiplicity of h necessary. These are exactly the upper bounds of §9 with the unrestricted target-index divisor sum replaced by this smaller numerical sum over k. The proof of (31)–(35), including the growing local lower cutoff k≥(loglog p)^B in the longer version, applies unchanged. In particular all actual tame contacts in the asserted near-long or singleton windows are excluded on those ordinary density-one rows, regardless of their target order drop.

There is also a useful consequence on the SAME denser profile rows of §12.2 or §12.4. There the pin modulus F=H0 satisfies F≤L^(o(1)), since log H0≪U^(3/4)/(log U)^(3/2)=o(log L) in the stated U range (this is the pinned-modulus bound of §4 of the linked low-order profile theorem). At an actual compatible contact let

    g=gcd(d,F),    s=d/g,    j=k g=(p−1)/s.

Fix 0<β,δ<1. Any actual contact with growing local compressed index j≤eta log p/loglog p and compressed period

    N exp(−L^β) ≤ s ≤ N L^(1−δ)

also satisfies k≤eta log p/loglog p and

    N exp(−L^β) ≤ d ≤ N L^(1−δ/2)

for sufficiently large N, because d=g s and 1≤g≤F≤L^(δ/2). The strengthened base-index density-one bound just proved therefore excludes such contacts off an exceptional set of O(N L^(−κ)) ordinary rows, for a fixed κ>0 (the quantitative estimate in §9.3 with the indicated endpoints). The denser profile survivor set is N L^(−o(1)), so deletion of these ordinary exceptional rows preserves its cardinality conclusion. This adds an unrestricted-drop near-long **compressed-period** exclusion on the same denser progression, with no dependence on how many prime factors lie in d's small part or in the actual h. The higher-index and much longer singleton sectors still remain.

### 12.6 Arbitrary absorbed part and semismooth compressed period, on the dense profile

The powerful restriction in §12.4 can be removed on the dense profile at the price of a stronger roughness threshold on the compressed period. Moreover the compressed period can itself have a nontrivial small part. We give an explicit flexible threshold, not an unspecified diagonalization.

Keep (L=log N), (lambda=log L), (Z=N L^{1-delta}), (U) and the dense pinned profile (F=H_0) of §12.2, with fixed (0<delta<1), (U→∞) in that section's range, and the common squarefree reference exponent (n_0=2) for both signs. Let (W=W(N)ge1) be any real number with
(log W=o(lambda)), and define

    A = lambda · U^(40 loglog U) · W^100,
    T = exp(A).                                      (57)

Thus (A=L^{o(1)}), (A=o(L)), and (T=exp(L^{o(1)})=N^{o(1)}). We will use (T) only as an arithmetic roughness threshold; we do NOT pin a primorial up to (T). The same conclusions also follow for any (W) in the slightly wider range (1≤W≤ L^{(1-epsilon)/100}), for fixed (0<epsilon<1), so that (A≤ L^{1-epsilon+o(1)}=o(L)) and (T=N^{o(1)}). In particular we can take (W=exp((log U)^2)), or (W=1).

For each actual compatible contact on the pinned progression write

    u = gcd(d,F),       s = d/u,      j = k u = (p−1)/s,
    s = w v,           w=s_(≤T),    v T-rough.        (58)

Here (w) is the full part of the compressed period supported on primes ≤T; the integer (v) is its remaining part. The following bank can be deleted on the SAME dense profile rows, for both signed shifts simultaneously:

    w ≤ W,  v>1,  s≤Z,  j≤eta_0 log p/loglog p.         (59)

There is no restriction on the absorbed part (u|F), on the actual order drop (h), or on the actual target index (q=kh). In particular (w=1) allows arbitrary absorbed small parts (u=d_(≤T)) without any powerful restriction, and (59) also covers some nonabsorbed small factors through (w>1). The new bank costs o(Y P) additional rows, not another fixed-fraction subtraction. It can be combined with the simultaneous rough-base and first-post-plateau exclusions of §12.2 and quantified long-window exclusions of §§12.3 and 12.5. Alternatively it can be combined with an admissible single-sign mixed bank of §12.4; no new joint fixed-fraction claim about different earlier choices is needed.

**Mixed cyclotomic enlargement.** An actual contact gives (τ|s) since (b) belongs to (⟨a^F⟩). Thus (a) is a (k)-th power and (b) is a (j)-th power modulo (p). Also (p=jwv+1). The auxiliary field is now

    E=Q(zeta_j, a^(1/k), b^(1/j)),   K=Q(zeta_j),
    E^*=E Q(zeta_(jw)).

The prior degree bound gives [E:Q]≫φ(j)kj. We claim

    [E^*:Q] ≫ phi(jw) k j.                            (60)

Indeed (H=mathrm{Gal}(E/K)) is an abelian subgroup of the product of the two cyclic radical-multiplier groups. It has at most two cyclic generators. Conjugation by complex conjugation in (mathrm{Gal}(E/Q)) acts on those multipliers by inversion. To check this for a nonreal chosen radical, its conjugate differs from the original radical by a root of unity in (K) (since the rational radicand is real), which is fixed by (H); the action on the multiplier is still inversion. Therefore every square of an element of (H) lies in the commutator subgroup of (mathrm{Gal}(E/Q)), and the index in (H) of these squares is at most four. The intersection (E∩ Q(zeta_{jw})) is abelian over (Q) and contains (K); its degree over (K) is accordingly at most four. The degree formula for the compositum proves (60), with the uniform implicit constant from the prior Kummer bound.

Every eligible prime splits completely in (E^*). For squarefree (r) coprime to (6jw), the added condition (p≡1 mod r) corresponds to splitting in (E^* Q(zeta_r)), whose degree is exactly ([E^*:Q]phi(r)). The ramification-support argument of §8.2 applies since (E^*) ramifies only at primes dividing (6jw). All uniform Chebotarev estimates of §8.1 apply with cyclotomic level (m=jwr) and the original radical exponents (k,j), since both divide (m). In particular the conductor bound (16) depends only on (mlog(6m)), by the same deep-local-unit argument (the character exponents divide (j), hence divide (m)); nothing requires the highest radical exponent to equal the cyclotomic level. For (m≤(log x)^{3/4}), the uniform asymptotic (18) and its exceptional-zero argument remain valid. This gives the requisite sieve intersections without assuming any independence at primes dividing (6jw).

**Two weighted dyadic bounds.** Write (t=log x), (y=log t) for a prime-height dyad (x≤p<2x) containing eligible candidates. Since (v>1) is (T)-rough, (p>T), so (t≥A/2) for large (N); and since (s≤Z) and (j≪log p), we have (p≪N L^2), hence (t≤2L). Fix numerical (u|F,k,w) and (j=ku). All bounds below are upper bounds on a candidate prime bank, omitting exact order and phase restrictions where appropriate.

Retain the exact omitted-prime factors in §8.2 instead of its weaker (j^ε) bound. Write (G(m)=m/phi(m)). The elementary sieve on (v) and (jwv+1) gives the reciprocal COMPRESSED-period mass

    sum 1/s ≪ G(jw)^2 / (w t A).                       (61)

Indeed the (v)-interval length is (X≍x/(jw)), with (log X≍t), since (jw≪tW), (W≤A^{1/100}), (t≥A/2). Sieve the prime linear form through (X^{1/100}) and the distinct zero root of (v) through (min(T,X^{1/100})), excluding primes dividing (6jw). The same upper fundamental lemma and negligible additive remainder as in (19) apply. The omitted local factors are bounded by (O(G(jw)^2)): at primes (ℓ≥5), the ratio of ((1-2/ℓ)^{-1}) to ((1-1/ℓ)^{-2}) has convergent product even over all primes, and the omitted 2 and 3 are a constant. Thus the sieve count is (O(X G(jw)^2/(t A))), since (log min(T,X^{1/100})≫ A) on these dyads. Weighting by (1/s=j/(p-1)≪ j/x) yields (61), with the additional (1/w) as asserted.

For (j≤2√t), use the small logarithmic sieve from (20), now on the primes splitting in (E^*) from (60). Here (w≤W≤A^{1/100}≪t^{1/100}). For sieve modulus (r≤t^{1/8}) coprime to (6jw), the full level is (m=jwr≪t^{1/2+1/100+1/8}<t^{3/4}). Hence the required uniform (18) applies; its errors remain negligible after summing these moduli relative to the candidate main term (the field degrees are at most a fixed power of (t)). Sieve primes (ℓ≤t^{1/160}) satisfy (ℓ≤T) and if coprime to (6jw) then (p≡1 mod ℓ) is forbidden by the roughness of (v). The exact omitted factor of the Mertens product is (O(G(jw))), using convergence of the ratio between ((1-1/(ℓ-1))^{-1}) and ((1-1/ℓ)^{-1}) for (ℓ≥5). The prime count is therefore (O(x G(jw)/([E^*:Q]t y))). By (60), and multiplying by (j/(p-1)), this gives

    sum 1/s ≪ G(jw)^2 / (k² u w t y).                 (62)

The constants in (61)–(62) are uniform. We may take their minimum.

For the remaining primes with (j>√(log p)) (overlap at dyad boundaries is harmless), use the original field (E) only, with the local nearlog cutoff in (59) so that (17) applies. For each fixed (u,k,j), **without summing over (w)**, the entire eligible weighted bank on the dyad satisfies

    sum 1/s ≪ G(j)/(k²u t).                           (63)

We dropped the condition on (w) for this candidate count. Formula (63) follows from degree ([E:Q ]≫φ(j)kj) and weighting (j/(p-1)), and does not need (jw) in the local effective Chebotarev range.

**Summation over all absorbed parts.** Put (sigma=1/log U), eventually (0<sigma<1/4). The support of (F) lies in primes (≤U), apart from a fixed support already contained there for large (N). We have

    sum_(u|F) u^(−1+sigma) ≪ log U,
    sum_(u|F) G(u)^2 u^(−1+sigma) ≪ (log U)^3.         (64)

Indeed extend the first sum to the Euler product over all prime powers with primes (ℓ≤U). Its ratio to (prod_{ℓ≤U}(1-1/ℓ)^{-1}) is bounded: the logarithm of the ratio is
(O(sum_{ℓ≤U}(ℓ^sigma-1)/ℓ)=O(sigma sum_{ℓ≤U}(logℓ)/ℓ)=O(1))
by (ℓ^sigma≤e) and Chebyshev partial summation. Mertens then proves the first bound, and (G(u)≪log U) proves the second. Also (sum_{k≥1}G(k)^2 k^{-2+2sigma}≪1) uniformly and (sum_{k≥1}G(k)k^{-2+sigma}≪1), by the elementary bound (G(k)≪loglog(3k)) (or a fixed tiny power bound).

For (w≤W) the elementary weighted harmonic sum satisfies

    sum_(w≤W) G(w)^2/w ≪ 1+log W.                    (65)

To see this, expand (G(w)^2=sum_{e|w} f(e)), with (f) multiplicative, supported on squarefree integers, and (f(ℓ)=(1-1/ℓ)^{-2}-1=O(1/ℓ)). Then (sum_{e≥1}f(e)/e<infty) by the Euler product. Interchanging the finite sums gives (65).

Use (G(jw)≤ G(k)G(u)G(w)) and
(min(A^{-1},(k^2u y)^{-1})≤A^{-sigma}(k^2u y)^{-1+sigma}).
Summing the minimum of (61) and (62) over all (u|F,k≥1,w≤W), and over admissible dyads, bounds the small-index reciprocal mass by

    ≪ (log U)^3 (1+log W) A^(−sigma)
        · sum_(A/2 ≤ t=log x ≤ 2L, x dyadic)
                  1/[t (log t)^(1−sigma)]
    ≪ (log U)^4 (1+log W) (lambda/A)^sigma.           (66)

For the last step use the integral in (t), whose primitive is ((log t)^sigma/sigma), and bound the upper endpoint by (O(lambda^sigma/sigma)); the dyadic discretization has fixed spacing in (t) and the endpoint term is smaller. Since (lambda→∞) and (sigma≤1/4), replacing (log(2L)) by (lambda) changes the bound by a constant.

For the larger-index region (63), its condition implies (j=ku>√t). Using the inequality (1_{ku>√t}≤t^{-sigma/2}(ku)^sigma), (64) and the convergent (k)-sum give the upper bound

    ≪ (log U)^3 sum_(t≥A/2, x dyadic) t^(−1−sigma/2)
    ≪ (log U)^4 A^(−sigma/2).                        (67)

This upper proof does not sum over the possible (w)'s, because for any given actual (u,k,p) there is at most one compressed (s) and its corresponding (w).

**Actual phase correction, counting and rounding.** The good-prime sieve of the dense profile has the more general bound from §5 of the linked low-profile proof, namely at an arbitrary actual compatible phase of period (s),

    hit count ≤ 1.1 (Y/s) P C(s)+O(E),

where (C(s)) is the product over good sieve primes dividing (s) of the inverse survival fractions. In that proof

    C(s)≤s^eta,    eta=O(1/(log U)^2),

and more precisely (C(s)) depends only on the distinct good sieve primes dividing (s), all at most (U). Since (v) is (T)-rough and (T>U), we have (C(s)=C(w)≤ W^eta). This works even at (s>Y), using the additive error rather than pretending a relative AP asymptotic there.

Multiply both (66) and (67) by (W^eta). By (57), (sigma=1/log U), and (eta=O(1/(log U)^2)), for large (U) we have (eta≤sigma). Consequently the corrected bound in (66) is at most a constant times

    (log U)^(−36) (1+log W)
          exp(−99 log W / log U)
      ≪ (log U)^(−35)=o(1),

uniformly in (W≥1), since (sup_{z≥0}(1+z)e^{-99z/log U}=O(log U)). Similarly (67) is at most (O((log U)^{-16})), since (W^{eta-50sigma}≤1) and (lambda^{-sigma/2}≤1). The weighted **actual phase** main mass of the whole new bank is thus (o(1)) on this same dense profile.

To control the additive error, count all primes with (s≤Z), (u|F), (j=ku) in the local range of (59), ignoring (w) and roughness. For each (u,k) we have (p≤jZ+1); the effective splitting bound (17) for (E) at this endpoint gives at most (O(Z/(log Z · phi(j) k))) primes. The local cutoff at an eligible prime guarantees its applicability at the larger endpoint; we retain only pairs with such an eligible prime, and may enlarge the resulting sum over all (u,k). Since (phi(ku)k=(k^2u)/G(ku)), summing using (64) and the convergent (k)-sum gives a total cardinality

    O((Z/log Z)(log U)^3)=N L^(−delta+o(1)).

Thus the additive phase-rounding sum is (O(N L^{-delta+o(1)} E)=o(Y P)) by (52). The same upper bounds hold for each sign; the finite union still costs (o(Y P)). Deleting this new actual bank, while retaining the strict gap of §12.2 (or the admissible alternative of §12.4) and the quantified long-window intersections, proves (59) simultaneously on at least (N L^{-o(1)}) rows.

The new restriction (v>1) is essential to the proof's starting height (p>T). It leaves the purely (T)-smooth compressed periods uncontrolled unless a previous independent screen applies; nor does it control arbitrary large (j), long periods beyond (Z), or unconstrained small part (w). The weighted actual-contact sieve is a new semismooth/native sector exclusion, not a proof of fixed-shift squarefree infinitude.

### 12.7 Adaptive longer genuine singleton window for a high base-index bank

The reciprocal base-period cancellation in §12.5 also gives a useful **growing-index** screen with no lower bound whatsoever on the actual period. At higher base index, the admissible period ceiling can be larger than \(N L^{1-\delta}\), and the ceiling can be varied with the index. This includes actual singleton periods approaching \(N(\log N)^2\) or more in sparse-index families.

Fix independent nonzero rational bases \(a,b\) as in §9.1, omit the finitely many primes there, and use its local effective Kummer cutoff with the BASE index only:

    k=(p−1)/d ≤ eta log p/loglog p.

As always \(d=\operatorname{ord}_p(a)\) at an actual contact \(a^t=b\bmod p\). There is no condition on \(\tau,h,q\), on the prime-factor shape of \(d\), or on whether the prime is ordinary or native. Put \(L=\log N,\lambda=\log L\), let \(0<\delta<1\), and take \(D=N L^{1-\delta}\).

Let \(\mathcal I\) be any fixed class of positive integer indices with weighted inventory

    sum_(k≤X, k∈I) G(k) ≪ X^theta (1+log X)^r,
    G(k)=k/phi(k),                                    (68)

for fixed \(0\le\theta\le1\), \(r\ge0\). The constants may depend on the class. For an arbitrary numerical threshold \(K=K(N)\ge2\), the number of actual exponent rows \(1\le t\le N\) possessing **any** contact satisfying

    k∈I, k≥K, k≤eta log p/loglog p,
    d ≤ D k^(2−theta)                                (69)

is bounded by

    O(N lambda K^(theta−2) (1+log K)^r
          + N L^(−delta) (1+lambda)^(r+1)).            (70)

The corresponding simultaneous result for finitely many signed independent pairs follows by summing the exceptions. In particular, for unrestricted \(\mathcal I=\mathbb N\), one may take \(\theta=1,r=0\), since \(\sum_{k\le X}G(k)\ll X\). This proves the all-period bound

    O(N lambda/K + N L^(−delta) (1+lambda))

for \(d\le D k\). If \(K\) is any fixed positive power \(L^\beta\), \(0<\beta<1\), the exception is \(N L^{-\kappa}\) for some \(\kappa>0\). This covers true strict singleton periods \(d>N\) all the way to \(D k\) at index \(k\), which can be \(N L^{2-\delta}/O(\lambda)\) near the local upper endpoint. For a fixed \(m\)-full class, §11.4 gives (68) with \(\theta=1/m+\varepsilon<1\) (for \(m\ge2\)), \(r=0\); for indices supported on a fixed finite prime set, (68) holds with \(\theta=0\) and \(r\) equal to its cardinality. In those sparse families the permitted adaptive upper period is still larger, \(D k^{2-\theta}\), approaching \(N L^{3-\delta}\) up to the indicated log factors.

**Proof.** A real contact puts \(b\) in the cyclic group generated by \(a\), so both are \(k\)-th powers, independently of \(\tau\). The field \(L_k\) from §12.5 has degree \(\gg\phi(k)k^2\), and (29) applies uniformly in the stated local cutoff. For a fixed numerical \(k\) with a candidate in (69),

    p = k d + 1 ≤ D k^(3−theta)+1.

The local condition at that candidate ensures the applicability at the larger endpoint \(x=D k^{3-\theta}+1\). Also the local bound \(k\ll\log p\) and this endpoint imply \(p\ll D(\log D)^3\) for all actual candidates, since \(p/(\log p)^3\) is eventually increasing and \(3-\theta\le3\). Thus every numerical \(k\) that actually occurs is \(\ll L\), uniformly. The endpoint splitting upper count is at most

    O(D k^(3−theta)/[log D · phi(k) k²])
        = O((D/log D) G(k) k^(−theta)).

Summing over \(k\in\mathcal I,k\ll L\), (68) and dyadic partial summation give total candidate prime count
\(O((D/\log D)(1+\lambda)^{r+1})\).
There is no need to sum over the target index or over the true drop. The argument deliberately uses only an upper candidate count and allows overcounting.

On a prime-height dyad \(x\le p<2x\), the splitting estimate and the weight \(1/d=k/(p-1)\) give an upper reciprocal-base-period mass of \(O(G(k)/(k^2\log x))\) for each numerical \(k\). By (68), using dyadic summation over \(k\ge K\), their sum in \(\mathcal I\) is

    O(K^(theta−2)(1+log K)^r / log x),

uniformly in the prime dyad. Sum this from any fixed sufficiently large lower prime height up to \(O(D L^3)\), using the elementary sum of inverse \(\log x\) over dyads, to get \(O(\lambda K^{\theta-2}(1+\log K)^r)\). We need no lower bound on \(d\) (unlike the all-index near-long theorem). A fixed prime below the lower height cannot meet the growing \(k\) threshold once \(K\to\infty\); if \(K\) is bounded, enlarge constants to absorb that finite row count in (70).

Each prime with an actual phase hits at most \(N/d+1\) integer rows, including a strict singleton when \(d>N\). Multiplying the summed reciprocal mass by \(N\) and adding the candidate prime count proves (70). This counts actual rows, not independent probabilities in a symbolic cover.

**Same dense profile and compressed-period consequence.** The survivor count in §12.2 is at least a fixed positive constant times the displayed main quantity \(M=Y P\), with \(M\ge N L^{-o(1)}\). On those same rows, additional exceptions \(o(M)\) can be deleted. For the unrestricted numerical index class, choose explicitly

    K_N = ceil((N/M) (1+lambda)^2).

This is \(L^{o(1)}\), so (70) costs \(o(M)\). More generally a growing \(K_N\) with \(\lambda N K_N^{\theta-2}(1+\log K_N)^r=o(M)\) is sufficient for (68). One may take \(K_N=L^\beta\) in all these families whenever \(\beta>0\).

Writing \(s=d/u\), \(u=\gcd(d,F)\) as above, the same exclusions hold for actual compressed periods

    s ≤ N L^(1−delta) k^(2−theta),     k≥K_N, k∈I.     (71)

Indeed \(F=L^{o(1)}\), so \(d=u s\le N L^{1-\delta/2} k^{2-\theta}\) eventually. Apply the already-proved ordinary-row bound (70) with \(\delta/2\) and the same \(K_N\), merely translating between \(n\) and the fixed shifted coordinate \(t=n-n_0\). Its exceptional count is still \(o(M)\). There is no need to bound the lifted compressed index \(j=ku\) by its own local nearlog cutoff; only the actual BASE index \(k\) is constrained.

In the unrestricted case \(\theta=1,r=0\), this also permits replacing the local cutoff on \(j\) in §12.6 by the local cutoff on \(k\), if we modestly increase its roughness threshold to ensure

    A' = max(A, (1+F) K_N (1+lambda)^2),
    T' = exp(A').

Use the same \(W\), redefine the full small part \(w=s_{(\le T')}\), and keep \(v=s/w>1\). In the proof of §12.6 all estimates remain valid with \(A'\ge A\) and \(T'\) in place of \(A,T\), since they only improve the upper reciprocal bounds and keep the small-sieve levels valid. Also \(A'=o(L)\), because the new factor \(F K_N(1+\lambda)^2=L^{o(1)}\) and the old \(A=o(L)\). If the actual candidate \(k\) is in the local nearlog range but \(j=ku\) exceeds the previous local nearlog bound for \(j\), then
\(k>\eta_0\log p/(F\log\log p)\).
As \(p>T'=\exp(A')\), monotonicity and \(\log p\le O(L)\) in this local \(k\) range with \(s\le Z\), \(d\le FZ\), imply \(k>K_N\) for all sufficiently large \(N\): indeed \(\log p\ge A'\ge (1+F)K_N(1+\lambda)^2\), \(\log\log p\le2\lambda\). Such contacts are already excluded by (71), independently of their smoothness. For the rest of the contacts \(j\) lies in the local cutoff used in §12.6, and its old proof applies. This combines with the earlier low-order and post-plateau exclusions on the very same surviving rows.

No assertion controls base indices exceeding the local effective Kummer range, or arbitrary singleton periods beyond the adaptive ceiling (69). This is a genuine enlargement of the long-period singleton and moderate-to-high base-index exclusions, not a proof of squarefree infinitude.

## 13. High residual indices via a small Kummer divisor and a large cyclotomic level

The effective nearlog cutoff on the **full** base residual index is not necessary when that index contains an appropriate divisor. In fact a possibly much larger cyclotomic level can be adjoined to the small Kummer field while keeping the **smaller cyclotomic base in the Hecke conductor bound**. This is an actual new prime bank upper bound beyond the previously effective range; it does not assume effective Chebotarev for the full large-index radical field.

### 13.1 Mixed conductor bound with separate radical and cyclotomic indices

Keep fixed independent nonzero rational bases \(a,b\) as in §9.1. At an actual tame contact \(a^t=b\bmod p\), put \(d=\operatorname{ord}_p(a)\), \(k=(p-1)/d\). Omit the fixed finite primes dividing the numerators or denominators. For any positive integer \(q\mid k\) we have both bases \(q\)-th powers modulo \(p\), and the prime splits completely in

    E_q = Q(zeta_q, a^(1/q), b^(1/q)),
    L_(q,k) = E_q Q(zeta_k).

The previous Kummer degree bound and the commutator argument of §12.6 give

    [L_(q,k):Q] ≫_(a,b) phi(k) q².                    (72)

Indeed \(H=\operatorname{Gal}(E_q/Q(\zeta_q))\) is an abelian subgroup of the product of two cyclic groups; complex conjugation inverts its multipliers, hence \(H^2\) lies in the full commutator subgroup. Since \(Q(\zeta_k)\) is abelian over \(Q\) and contains \(Q(\zeta_q)\), its intersection with \(E_q\) has relative degree at most four over \(Q(\zeta_q)\). Also \([E_q:Q]\gg\phi(q)q^2\) by (28) with both radical exponents \(q\). This proves (72).

Crucially, to apply the abelian-subgroup version of Thorner–Zaman's effective Chebotarev upper estimate in §8.1, we now take

    K0=Q(zeta_q),   n0=[K0:Q]=phi(q),

not the larger cyclotomic field \(Q(\zeta_k)\). The group \(\operatorname{Gal}(L_{q,k}/K0)\) is a subgroup of the product of the two abelian groups \(\operatorname{Gal}(E_q/K0)\) and \(\operatorname{Gal}(Q(\zeta_k)/K0)\), by the restriction maps to the two compositum fields. It is therefore abelian. Each character of that subgroup extends to a character of the finite abelian product (the usual character extension property of finite abelian groups). The extended character is a product of one Kummer character and one cyclotomic character.

The Kummer character has maximum finite conductor log norm \(O_{a,b}(\phi(q)\log(2q))\) over \(K0\), exactly by the local deep-unit estimate of §8.1. A character of \(\operatorname{Gal}(Q(\zeta_k)/K0)\) also extends to a character of \(\operatorname{Gal}(Q(\zeta_k)/Q)\), that is a rational Dirichlet character with conductor dividing \(k\). By the norm compatibility of Artin reciprocity, the Hecke character obtained from its restriction to the subgroup over \(K0\) is the rational character pulled back by \(N_{K0/Q}\). Its finite conductor divides \(k\mathcal O_{K0}\): locally at a prime above \(\ell\mid k\), a unit in \(1+\ell^{v_\ell(k)}\mathcal O_{K0,\ell}\) has local norm in \(1+\ell^{v_\ell(k)}\mathbb Z_\ell\), by the determinant definition of the local norm on the integral lattice, and is thus in the kernel of the norm-pulled-back character. At other finite primes there is no new ramification. This bounds the log norm of the cyclotomic character's conductor by \(\phi(q)\log k\). The character on the compositum over \(K0\) is the product of these two pulled-back characters by Artin reciprocity, and its conductor divides the product of their conductors. Consequently, if \(Q_*\) denotes the maximum norm of the finite Hecke conductors for the abelian subgroup over \(K0\),

    log(D_(K0) Q_* n0^n0) ≪_(a,b) q log(2qk).

(The case \(q=1\) is simply the cyclotomic field over \(Q\), with the same bound.) All constants here depend only on the fixed bases, not on \(k,q\).

Using the same effective Chebotarev theorem as (17) and (29) with the identity conjugacy class, and keeping this smaller \(K0\), now gives the uniform upper bound

    pi_split(x; L_(q,k)) ≪_(a,b) Li(x)/[L_(q,k):Q]
    provided q log(2qk) ≤ eta_1 log x,                (73)

for a sufficiently small fixed \(\eta_1>0\). The possible exceptional term is bounded in absolute value by \(\operatorname{Li}(x)\), as before; no asymptotic or zero-free statement for the large cyclotomic level has been used. In particular the sufficient effective range depends on \(q\log(2qk)\), not on \(k\log(2k)\). This distinction is essential.

For any given \(k\) and an admissible prime height endpoint \(x\), we may choose **one** divisor \(q\mid k\) maximizing \(q\) subject to (73). If an actual candidate below that endpoint exhibited a divisor satisfying (73) at its own smaller height, the maximizing divisor is at least as large. Every candidate at that numerical \(k\) splits in the corresponding \(L_{q,k}\), because all its \(k\)-th-power bases are powers for every divisor \(q\mid k\). Thus there is no multiplicity cost for summing over the possible certificates \(q\).

### 13.2 Adaptive actual singleton windows with a relative divisor certificate

Let \(L=\log N,\lambda=\log L\), \(D=N L^{1-\delta}\) for fixed \(0<\delta<1\), and let \(\mathcal I\) satisfy (68) with \(0\le\theta\le1\), \(r\ge0\). Choose fixed \(A>0\), \(0<z\le1\) with \(2z>\theta\). On actual exponent rows consider every prime contact with

    k∈I,  k≥K,  k≤(log p)^A,
    some q|k has q≥k^z and q log(2qk)≤eta_1 log p,
    d≤D k^(2z−theta),                                 (74)

where \(K=K(N)\ge2\) is numerical. There is **no condition** on the actual target order, drop \(h\), target index, or prime-factor shape of \(d\). The number of actual affected rows \(1\le t\le N\) is

    O(N lambda K^(theta−2z) (1+log K)^r
          + N L^(−delta) (1+lambda)^(r+1)).            (75)

**Proof.** An actual candidate in (74) has \(p=kd+1\le D k^{1+2z-\theta}+1\). Its local upper bound on \(k\) implies \(p\ll D(\log D)^{3A}\), since \(1+2z-\theta\le3\), and hence \(k\ll_A L^A\). For each numerical \(k\) that occurs choose the maximal divisor certificate at this larger endpoint as in §13.1. It has \(q\ge k^z\). By (72)–(73) the candidate count at the endpoint is at most

    O(D k^(1+2z−theta)/[log D phi(k) q²])
      ≪ (D/log D) G(k) k^(−theta).

Summing these counts over \(k\in\mathcal I,k\ll L^A\) using (68) gives the second term of (75). For the reciprocal BASE-period mass on a prime dyad \(x\le p<2x\), make the same maximizing choice at \(2x\) for each eligible \(k\), so again \(q\ge k^z\). The upper count weighted by \(1/d=k/(p-1)\) is \(O(G(k)/(q^2\log x))\ll G(k)k^{-2z}/\log x\). Summing (68) over \(k\ge K\) by dyads, convergence follows from \(2z>\theta\), with upper bound \(O(K^{\theta-2z}(1+\log K)^r/\log x)\). Then sum prime-height dyads up to \(O(D L^{3A})\), whose inverse-log sum is \(O(\lambda)\) from any fixed lower endpoint, and use the genuine \(N/d+1\) row count. Small finite primes may be absorbed as in §12.7. This proves (75).

In particular, for the full numerical index class take \(\theta=1,r=0\). For any \(1<A<2\), choose \(1/2<z<1/A\) and \(0<\epsilon<1/A-z\). Condition (74)'s divisor certificate is automatic for sufficiently large locally admitted indices with

    P^+(k)≤k^epsilon.

Indeed multiply prime factors of \(k\), counted with multiplicity, until their product first reaches \(k^z\). That divisor \(q\) lies between \(k^z\) and \(k^{z+\epsilon}\), with the latter exponent less than \(1/A\). Thus \(q\le(\log p)^{A(z+\epsilon)}\) and \(q\log(2qk)=o(\log p)\) uniformly; it satisfies (73) for all sufficiently large \(p\). This argument handles **arbitrary prime support** in the resulting smooth-index family. Choosing \(K=L^\beta\), \(\beta>0\), gives an actual exceptional set of size \(N L^{-\kappa}\) for a fixed positive \(\kappa\), including all genuine strict singletons \(N<d\le D k^{2z-1}\) in this new high-index class. Its base index may be as large as \(L^{A}\), beyond the former nearlog cutoff. For a sparse index class in (68) with \(0<\theta<1\), the same argument permits \(A<2/\theta\) by taking \(z\) just above \(\theta/2\) and sufficiently small \(\epsilon\). There is no assertion of coverage for indices without such a divisor certificate.

The density-one estimates (75) with \(K=L^\beta\) for any fixed positive \(\beta\) also delete these contacts from the SAME dense pin-and-profile rows of §12.2, since their exception is a negative power of \(L\) relative to \(N\). The compressed-period version replaces \(d\) in the cutoff (74) by its actual \(s=d/\gcd(d,F)\), using \(F=L^{o(1)}\) and applying (75) with \(\delta/2\) on the ordinary rows, exactly as in (71). Thus no relative phase-independence assertion for these high-index fields is being made.

### 13.3 Absolute divisor certificate, including some subexponential sparse indices

There is a complementary window when the available Kummer divisor is large in the logarithm of the prime rather than a power of the full residual index. Suppose either of the following two local numerical inventory conditions is imposed:

* \(k\in\mathcal I\) with (68) and \(k\le(\log p)^A\), for fixed \(A>0\). Set \(b_0=A\theta\), \(r_0=r\).
* \(k\) is supported on a fixed finite prime set of size \(r\ge1\), and \(k\le\exp((\log p)^\mu)\) for fixed \(0<\mu<1\). Set \(b_0=\mu r\), \(r_0=0\).

In the second case the weighted numerical inventory of \(k\le\exp(t^\mu)\) is \(O(t^{\mu r})\), as in §11. In either case suppose further that at an actual contact there exists a divisor \(q\mid k\) with

    q≥(log p)^alpha,   q log(2qk)≤eta_1 log p,         (76)

where \(\alpha>0\) and \(B=2\alpha-b_0>0\) are fixed. Then for any fixed \(0<\delta<B+1\), there is a density-one exclusion on actual rows of every such contact with

    p≥g(N),  d≤N L^(1+B−delta),                       (77)

where \(g(N)\to\infty\) is arbitrary. More quantitatively the fraction of affected rows is

    O((log g(N))^(−B) (1+loglog g(N))^r0
       + L^(−delta)(1+lambda)^r0 + N^(−1/2+o(1)))     (78)

for sufficiently large \(g(N)\); if \(g(N)\) exceeds the maximum candidate height the set is empty. In particular \(g(N)=\exp(L^\beta)\), \(0<\beta<1\), gives a negative-log-power exception, and all strict singletons \(d>N\) automatically meet that extra height condition. Whenever the bound (78) is \(o(M/N)\) for the dense-profile main count \(M=YP\), the same dense profile and compressed-period conclusion holds as in §13.2, with \(\delta/2\) used for the transferred base period. This includes the indicated \(g(N)=\exp(L^\beta)\) choice and all strict singleton \(d>N\) contacts, not an arbitrary slowly diverging \(g(N)\).

For proof, write \(D_1=N L^{1+B-\delta}\). The local index cap and \(p\le k D_1+1\) imply \(\log p\le2L\) for large \(N\), also for the subexponential cap: \(\log p\le \log(2D_1)+(\log p)^\mu\). On a dyad \(x\le p<2x\) choose a maximizing divisor certificate at \(2x\) for each eligible \(k\), so \(q\ge(\log x)^\alpha\). By (72)–(73) the total reciprocal period mass there is bounded by

    O((log x)^(−1−2alpha) ·
                   sum_(k admitted at height 2x) G(k))
     ≪ (log x)^(−1−B) (1+loglog x)^r0.

This kernel is summable over dyads; its tail from \(p\ge g(N)\) gives the first term in (78) by integration in \(\log x\). For actual prime cardinality, first count all \(p\le\sqrt{D_1}\) trivially, at cost \(N^{1/2+o(1)}\). Every remaining eligible candidate has \(q\gg L^\alpha\). For each such numerical \(k\) choose the maximizing certificate at \(k D_1+1\) again, which is at least as large and still satisfies (73). The prime count from (72)–(73) at this endpoint is \(O(D_1 G(k)/(L^{1+2\alpha}))\). All numerical indices satisfy the local inventory cap with \(\log p\le2L\). Their summed weight is \(O(L^{b_0}(1+\lambda)^{r_0})\), giving \(O(N L^{-\delta}(1+\lambda)^{r_0})\) primes. The ordinary actual-row count \(N/d+1\) now proves (78), including the finite-height rounding term, without pretending that the small primes' row multiplicities are bounded by their cardinality; their main mass was included in the reciprocal tail.

For example, in the second, fixed-support case with \(\mu<2/(r+2)\), choose \(\mu r/2<\alpha<1-\mu\). For indices satisfying the additional lower bound \(k\ge(\log p)^\alpha\), multiply prime factors within the fixed support until the product first crosses \((\log p)^\alpha\). The resulting \(q\mid k\) is at most a fixed-support prime constant times \((\log p)^\alpha\), so \(q\log(2qk)=O((\log p)^{\alpha+\mu})=o(\log p)\). Thus (76) is automatic for all sufficiently large \(p\) in this class, despite the much larger subexponential base index. The window (77) has upper period \(N L^{1+B-\delta}\) with \(B>0\), and when \(\delta<B\) reaches true singletons longer than \(N\log N\). Lower polynomial indices in the same support can also be treated by §13.2 or the preceding nearlog results in their respective ranges.

These are unconditional actual high-index/order restrictions obtained by enlarging the cyclotomic level without enlarging the effective Hecke-conductor base. They leave indices with no suitable Kummer divisor and arbitrary still-longer or higher-height singleton contacts uncontrolled. In particular neither of the fixed-shift squarefree-infinitude problems is resolved.

### 13.4 Common-overfield exceptional-zero sieve and much larger small parts

The separation of radical and cyclotomic levels in §13.1 permits a further improvement of §12.6. When the compressed period has small part \(w\), its cyclotomic level \(jw\) can be much larger than a power of \(\log p\), provided the original radical index \(j\) is smaller. For the **sieve** we require a common main term across all the small additional cyclotomic fields; it would not suffice to use (73) separately as an upper bound for every intersection. We give the exceptional-zero coordination explicitly.

Fix \(0<\gamma<1\), take a sufficiently small positive fixed \(c\) (for example \(c=\gamma/32\)), and put

    L=log N, lambda=log L,
    A=L^gamma, T=exp(A),
    W=exp(exp(c lambda/log lambda)).                  (79)

Shrink the fixed profile parameter \(c_0\) in §12.2 if necessary, still allowing \(U\) in that section's range with its smaller constant. On the SAME dense profile with both signed targets, the full bank (58)–(59), now using (79) for its roughness and small-part cutoffs, is deletable at \(o(Y P)\) additional cost. The local condition on the compressed index \(j\) may even be replaced by the local effective condition on the BASE index \(k\). Here \(W\) exceeds every fixed power of \(L\), is itself \(\exp(L^{o(1)})=N^{o(1)}\), and the full \(T\)-rough component \(v\) must still be nontrivial.

**Uniform intersection estimates on a common overfield.** Fix an eligible numerical \(u\mid F,k,w\), \(j=ku\), in the small-index dyadic range \(x\le p<2x\), \(t=\log x\ge A/2\), \(j\le2\sqrt t\) of §12.6. We have \(t\le2L\) as there, and

    log w ≤ exp(c lambda/log lambda) = L^(o(1))
            ≤ t^(1/10)

for all sufficiently large \(N\). Let \(E=Q(\zeta_j,a^{1/k},b^{1/j})\), \(E_0=E Q(\zeta_{jw})\) and \(K_0=Q(\zeta_j)\). Its degree lower bound is (60). Let \(z=t^{1/160}\) and take \(R\) to be the product of all primes \(\ell\le z\) not dividing \(6jw\). Set

    E_* = E_0 Q(zeta_R).

The subgroup \(\operatorname{Gal}(E_*/K_0)\) is abelian, since the Kummer extension over \(K_0\) is abelian and the extra fields are cyclotomic. The character-extension and norm-pullback conductor argument of §13.1 works for the original mixed exponents \(k,j\), both dividing \(j\); the rational cyclotomic conductor now divides \(jwR\). Write \(B_*\) for the logarithm of \(D_{K_0} Q_* n_{K_0}^{n_{K_0}}\) for the common overfield subgroup, with \(Q_*\) the maximum Hecke conductor norm. Since \(\log R=O(z)\) by Chebyshev,

    B_* ≪ j log(2jwR) ≪ t^(3/5),
    n_(K0) ≤ j ≪ sqrt t.                              (80)

For each squarefree \(r\mid R\), the sieve intersection field is \(E_r=E_0 Q(\zeta_r)\), whose relative abelian subgroup over this SAME \(K_0\) is a quotient of the common subgroup. Its characters inflate to characters of the common subgroup, so its maximum-conductor logarithmic parameter \(B_r\) is at most \(B_*\). By disjoint ramification supports,

    [E_r:Q]=[E_0:Q]phi(r),
    Gal(E_*/K0)=Gal(E_0/K0) × product_(ell|R) Gal(Q(zeta_ell)/Q).

For the latter equality, \(E_0\) ramifies only over primes dividing \(6jw\), and \(Q(\zeta_R)\) only over primes dividing \(R\), so the intersection is rational; the latter cyclotomic group is the product by CRT. The equality then follows by restricting the independent factors while fixing \(K_0\subset E_0\).

We use the exceptional-character uniqueness stated immediately before Theorem 1.4 in [Thorner–Zaman](https://arxiv.org/abs/1803.02823), with the same base \(K_0\). There is at most one real Hecke character of the common subgroup with a real exceptional zero \(\beta\) satisfying \(0<1-\beta<1/(8 B_*)\). If an exceptional zero in any \(E_r/K_0\) is outside this common window, its contribution to the identity-class Chebotarev formula on the dyad is negligible, since \(t/B_*\gg t^{2/5}\) by (80). Any that is inside it belongs to the unique common character after inflation; this uses exactly the same Hecke character over \(K_0\), not a change of base.

If that unique character exists and is nontrivial on one of the cyclotomic prime factors \(\ell_0\mid R\) in the displayed product group, REMOVE \(\ell_0\) from the sieve prime list (only one prime need be removed). It can no longer factor through any of the remaining intersection fields and hence cannot contribute a common-window exceptional term there. If the unique character is trivial on all these factors, it factors through \(E_0/K_0\) and is the very same Hecke character in every \(E_r/K_0\). Its zero is also exceptional in the threshold for each such field since \(B_r\le B_*\). Thus in this case keep the same negative exceptional term in the main term for every intersection. If no common-window exceptional zero exists, every exceptional term is negligible as in the first case. These conclusions use only the uniqueness of the real Hecke exceptional character over the fixed base and conductor monotonicity; we do not need an effective lower bound on the distance of a very large quadratic conductor's zero from one.

Now apply Theorem 1.4 at \(x\) and \(2x\) to every remaining \(E_r\), identity conjugacy class. By (80), uniformly in the usual sieve modulus range \(r\le t^{1/8}\) (squarefree, composed of the retained sieve primes), the intersection count is

    #p in [x,2x) splitting in E_r
       = H_x / ([E_0:Q] phi(r))
         + O( x exp(−c_1 t^epsilon_1)
                    /([E_0:Q] phi(r) t) ),           (81)

with fixed absolute positive \(c_1,\epsilon_1\) (constants may also depend on the fixed bases). Here \(H_x\) is COMMON to all the intersection moduli. It equals \(\operatorname{Li}(2x)-\operatorname{Li}(x)\), or this quantity less \(\operatorname{Li}((2x)^\beta)-\operatorname{Li}(x^\beta)\) in the persistent exceptional case. In both cases \(0\le H_x\le\operatorname{Li}(2x)-\operatorname{Li}(x)\): the derivative of \(\operatorname{Li}(x^\beta)\) is \(x^{\beta-1}/\log x\). The possible discarded terms outside the common window obey the required absolute error by \(t/B_*\gg t^{2/5}\). The relative error from the theorem is bounded by that same type of exponential saving, also using \(n_{K_0}\ll\sqrt t\) for its second term. It is harmless to bound these errors against the full unexceptional scale even if \(H_x\) is very small. Thus (81) is a genuine common-main-term intersection formula, not an implicit use of an upper-only sieve.

Apply the dimension-one upper fundamental lemma exactly as in (62), now with the common nonnegative main quantity \(H_x/[E_0:Q]\) and density \(1/\phi(r)\). The sum of modulus errors in (81) is negligible relative to \(x/([E_0:Q]t\log t)\); this follows from \(r\le t^{1/8}\), without any polynomial upper bound on the full degree (its degree reciprocal is retained in (81)). Omitting at most one additional sieve prime changes the Mertens product by only an absolute factor, since the retained \(\ell\) are at least five. Since \(H_x\ll x/t\) and every such \(\ell\le z\le T\) is excluded from the rough component \(v\), the upper weighted bound (62) follows unchanged.

**Rest of the sieve and larger W.** The elementary upper sieve (61) still holds: \(\log(jw)=O(\log t)+O(t^{1/10})=o(t)\), so the interval in \(v\) has logarithmic length asymptotic to \(t\), and \(\log\min(T,X^{1/100})\gg A\). The large-index dyadic bound (63), in the original local effective \(j\)-range, remains exactly as stated and does not require any enlarged cyclotomic field. Equations (64)–(67) therefore also hold for the new \(A,W\), since their arithmetic summations did not need \(W\le A^{1/100}\) once (61) and (62) are valid.

This time we bound the actual-phase correction by \(C(s)\le P^{-1}\), instead of the much cruder \(W^\eta\). The full good-prime survival product in the dense profile satisfies \(\log P^{-1}\ll U^{3/4}/(\log U)^{3/2}\) from the proof of §4 of the linked profile theorem. Since \(U\le c_0\lambda^{4/3}(\log\lambda)^{2/3}\), after choosing the fixed \(c_0\) sufficiently small we may require

    log P^(-1) ≤ (gamma/32) lambda/log lambda

uniformly for all sufficiently large \(N\) (the right-endpoint monotone bound is \(O(c_0^{3/4}\lambda/\log\lambda)\)). Also \(\sigma=1/\log U\ge1/(2\log\lambda)\) eventually. The corrected weighted small-index mass from (66) is consequently

    O((log U)^4 (1+log W) P^(-1) (lambda/A)^sigma)
      ≤ exp((−gamma/2 + gamma/32 + c + o(1))
                 lambda/log lambda)=o(1),

using (79). The corrected mass in (67) is at most

    exp((−gamma/4 + gamma/32 + o(1))
                   lambda/log lambda)=o(1).

The additive prime count of §12.6 uses the original \(E\) only and ignores \(w\), so it too is unchanged; it remains \(N L^{-\delta+o(1)}\) and its rounding \(o(Y P)\). As before the two signed banks are a finite union and cost \(o(Y P)\), which can be subtracted from the same earlier admissible survivors.

Finally the local BASE-index replacement from §12.7 still works for (79). The profile-dependent \(K_N=(N/(YP))(1+\lambda)^2+O(1)\) and \(F\) are both \(L^{o(1)}\), so \(A=L^\gamma\) is eventually greater than \((1+F)K_N(1+\lambda)^2\). Thus if an actual base-nearlog contact fails the local \(j\)-cutoff, it has \(k>K_N\) as proved there and is already excluded by the actual high-index bank (71). All other contacts fall under the proof just given. This proves the asserted BASE-index variant of the expanded semismooth-period theorem.

Despite the very large allowed small part \(w\), we have still required a nontrivial \(T\)-rough part \(v\) and an explicit upper bound \(W\) on \(w\); purely \(T\)-smooth periods and arbitrary middle small parts beyond \(W\), as well as unrestricted still-longer singleton owners, remain unproved. No fixed-shift squarefree-infinitude conclusion follows.

## 14. Singleton-only amplification and a Kummer certificate from the actual absorbed BASE order

The preceding estimates use a Kummer divisor of the residual index. There is a different source of power-residue information: the actual part of the BASE order absorbed by a pinned exponent progression. It can give a substantial certificate even when the base residual index itself is a large prime, with no useful small divisor. We first record the larger range available for genuine singletons because one does not need a reciprocal-period estimate there, and then give the new absorbed-order theorem.

### 14.1 Larger singleton-only range for the small-divisor certificate

Retain the field \(L_{q,k}\), degree (72), conductor condition (73), arbitrary independent fixed rational bases \(a,b\), and the numerical index inventory (68). Fix \(A>0,\delta>0\), \(L=\log N\). On the ordinary exponent prefix \(1\le t\le N\), consider actual contacts whose BASE order satisfies the strict singleton condition \(d>N\), and

    k∈I,  k≤(log p)^A,
    there exists q|k with q log(2qk)≤eta_1 log p,
    N<d ≤ N L^(1−delta) q² / k^theta.                (82)

The number of affected actual rows is \(N L^{-\delta+o(1)}\). In particular it is negligible on the same dense profile rows of §12.2. No lower bound on \(q\) or \(k\) is needed besides the adaptive singleton ceiling; it is essential that the statement concerns strict singletons \(d>N\), as opposed to unrestricted short periods. There is no restriction on the actual drop or the target index.

Indeed, each numerical \(k,q\) admitting a candidate has the period upper endpoint \(D_{k,q}=N L^{1-\delta}q^2/k^\theta>N\), and prime endpoint \(p\le kD_{k,q}+1\le N L^{1-\delta} k^3+1\). The local cap \(k\le(\log p)^A\) implies \(\log p\le2L\) and \(k\ll L^A\) for all sufficiently large \(N\). Formula (73) at the larger endpoint is applicable for any pair that occurs. By (72), its count is

    O(k D_(k,q) / [L phi(k) q²])
       = O(N L^(−delta) G(k) k^(−theta)).

Each \(k\ll L^A\) has \(L^{o(1)}\) divisors uniformly, by the elementary divisor bound \(\tau(k)=k^{o(1)}\). Summing the upper count over such \(q\mid k\) and then over \(k\in\mathcal I\) using (68), the total is \(N L^{-\delta+o(1)}\); indeed \(\sum_{k\in\mathcal I,k\ll L^A}G(k)k^{-\theta}=O((1+\log L)^{r+1})\). Every candidate prime hits at most one of the \(N\) actual exponent rows because \(d>N\). This is the decisive distinction from the summable-reciprocal requirement of §13.2 and §13.3. There is no extrapolation from a density-one prime set to a thin set of rows.

For example, for unrestricted indices (\(\theta=1,r=0\)), fix \(1<A<3\), and choose \(z>0,\epsilon>0\) so that \(A(z+\epsilon)<1\) and \(1+A(2z-1)>0\). Such choices exist for every \(A<3\), since \(z\) may be taken sufficiently close to \(1/A\) from below. If \(k\le(\log p)^A\) and \(P^+(k)\le k^\epsilon\), a divisor \(q\) between \(k^z\) and \(k^{z+\epsilon}\) is obtained by multiplying prime factors until reaching \(k^z\). It meets the effective conductor inequality in (82) for large \(p\). Thus for these indices the true singleton sector up to \(N L^{1-\delta} k^{2z-1}\) is excluded outside \(N L^{-\delta+o(1)}\) rows; when \(2z-1<0\), it is still a genuinely longer-than-\(N\) window all the way up to \(k\asymp L^A\) by the stated inequality and sufficiently small fixed \(\delta\). This permits base indices almost cubic in \(\log p\) for the singleton problem, compared with the former nearly quadratic range for the unrestricted-period estimate. It does not assert such indices exhaust all possibilities.

One can also use §13.3's subexponential fixed-support indices in a singleton-only version. Under its certificate (76) put \(B=2\alpha-b_0\), without requiring \(B>0\). If \(0<\beta<1+B\), then actual strict singleton contacts with \(N<d\le N L^\beta\) have cardinality \(O(N L^{\beta-1-B}(1+\log L)^{r_0})\). In the proof of (78) the small-prime part is absent since \(p\ge d>N\); hence \(q\gg L^\alpha\), and the endpoint count with the local numerical inventory is exactly this bound. No reciprocal summation or lower height \(g(N)\) is needed. In particular this conclusion holds also for \(-1<B\le0\), outside the convergent-reciprocal range of §13.3, and the quantitative exception can be removed from the same denser profile.

### 14.2 Independent adjacent-reference pin with polynomial-log cost

For the genuinely new certificate consider the two fixed signed dyadic shifts \(2^n\pm3\). Both reference exponents \(n_0=2\) (values \(7,1\)) and \(n_1=3\) (values \(11,5\)) are squarefree. We will describe actual reduced contacts relative to the ORIGINAL \(n_0=2\), but pin near the OTHER \(n_1=3\). Write \(a=2\), \(b=-c/a^{n_0}\), \(b'=-c/a^{n_1}=b/a\), for \(c=3\) or \(-3\). Both rational target pairs remain independent.

Fix \(0<C<1\). Let \(H=H(N)\) be any positive integer with

    H≤L^C,    all prime divisors of H at most sqrt U,

where \(U\to\infty\) is in the dense low-profile range of §12.2 with a sufficiently small fixed parameter. For instance one may take \(H=2^{\lfloor C\log L/\log 2\rfloor}\). Keep the **actual** additional pin \(n\equiv n_1\bmod H\). Apply the low-order profile of §12.2 with reference \(n_1\), incorporating \(H\) into its small-coordinate pin.

Here are the exact count features needed despite the fact that \(H\) grows. The original profile proof constructs the small pin \(F_0\) containing all required prime powers up to its cutoff, all supported on primes \(\le\sqrt U\) apart from a fixed finite support already contained there for large \(U\). We replace it by \(F=\operatorname{lcm}(F_0,H)\). This changes its size by at most a factor \(H\), not the small reference residues: every pin is still \(n\equiv n_1\), and all reference-depth moduli remain included. The unique good parent primes are \(r>\sqrt U\), hence are prime to \(F\). The joint inventory and per-parent bounds of §4 of the linked profile proof remain true with the extra pin: a compatible order \(r e\) still has the full small part \(e\mid F\), so the ratio \(b'\) has order dividing \(r\), the same fixed-target numerator height bound applies, and the number of forbidden residues at each parent can only decrease upon further pinning. CRT substitution on the parameter \(m\) of \(n=n_1+Fm\) remains a bijection at every good parent. Thus its Bonferroni proof is unchanged with the shorter full interval length \(Y\asymp N/F\). With its survival product \(P\) and error \(E\) it gives

    M=Y P ≥ N L^(−C−o(1)),      E≤L^xi,

and at least \(0.9M-O(E)\) actual survivors with exact reference valuations at every \(d\le U\). Here \(\xi>0\) can be made arbitrarily small and fixed by reducing the upper constant in the growth range for \(U\), exactly as in (52); \(F_0\) and \(P^{-1}\) are \(L^{o(1)}\).

One may simultaneously delete the first-post-plateau bank of §12.2(54) and §8 of the linked ordinary-period inventory, using reference \(n_1\) and any fixed

    C < delta_0 < 1,        Z=N L^(1−delta_0).

For clarity the argument is unchanged after the new pin: every prime \(p\le U\) has its exact squarefree reference valuation; for any larger eligible first-lift prime \(p>\sqrt U\), \(p\nmid F\), so its true compressed phase has period \(v=p\,d/\gcd(d,F)\), with \(p\,\tau'\mid v\), where \(\tau'=\operatorname{ord}_p(b')\). The conditional correction from the good-prime sieve is still \(C(v)\le v^\eta\le p^{2\eta}\), \(\eta=O(1/\log^2 U)\), and the convergent weighted ordinary sum in that proof is \(o(1)\) independent of this extra pin. The actual eligible bank satisfying one of the thresholds \(p\le Z,d\le Z^{2/3},pd\le Z^{5/3},\tau'\le Z^{1/2}\) has cardinality \(O(N L^{-\delta_0})\) by the same purely arithmetic inventories. Choose \(\xi<(\delta_0-C)/2\); its total rounding \(O(N L^{-\delta_0} E)\) is \(o(M)\). Hence a fixed positive fraction of \(M\) actual rows preserves that post-plateau exclusion in addition to the exact low-order profile. We will remove further primes below at an \(o(M)\) cost, not claim a density-one result on this thinner pinned set.

### 14.3 Rank-one or mixed Kummer certificates from the absorbed order

For any actual tame contact \(a^{n-n_1}=b'\bmod p\) on the pin of §14.2, set \(d=\operatorname{ord}_p(a)\), \(k=(p-1)/d\), and

    u=gcd(d,H).                                      (83)

Here \(u\) is the absorbed part from the ADDITIONAL pin \(H\) alone; it need not be the full absorbed part from \(F\). Since \(H\mid n-n_1\), the target \(b'\) lies in a subgroup of \(\langle a\rangle\) of order dividing \(d/u\). In particular \(b'\) is a \((ku)\)-th power modulo \(p\), and \(ku\mid p-1\). This is actual order arithmetic, not a predicted target phase.

For a positive divisor \(q_0\mid k\), both \(a\) is a \(q_0\)-th power and \(b'\) is a \((u q_0)\)-th power modulo \(p\). Thus \(p\) splits completely in the mixed field

    E=Q(zeta_(u q0), a^(1/q0), b'^(1/(u q0))),
    L_(u,q0,k)= E Q(zeta_(ku)).

We have

    [L_(u,q0,k):Q] ≫ phi(ku) u q0²,                 (84)

uniformly in \(u,q_0,k\). This is (28) with radical indices \(q_0,u q_0\), followed by the complex-conjugation commutator intersection bound of §13.1: \([E:Q]\gg\phi(uq_0)u q_0^2\) and \([E\cap Q(\zeta_{ku}):Q(\zeta_{u q_0})]\le4\). The effective upper estimate (73) applies in this mixed setting with the SMALL cyclotomic base \(Q(\zeta_{u q_0})\). Indeed its Kummer character exponent divides \(u q_0\), and the norm-pullback conductor for the larger cyclotomic level divides \(ku\) times the integer ring, by exactly the argument of §13.1. Its conductor parameter logarithm is \(O(u q_0\log(2ku))\), since \(u q_0\mid ku\). Consequently

    pi_split(x; L_(u,q0,k)) ≪ Li(x)/[L_(u,q0,k):Q]
    if u q0 log(2ku) ≤ eta_2 log x                     (85)

for a sufficiently small fixed \(\eta_2>0\) depending only on the two signed bases. In particular \(q_0=1\) is permitted even if \(k\) is prime and has no nontrivial small Kummer divisor: then the new information is the large order part \(u\) absorbed by the pin. No Kummer conductor involving the full index \(k\) has been imposed.

Let the index class \(\mathcal I\) have weighted inventory (68), fix \(A>0,\delta>0\), and consider the actual strict singleton mode on this pin:

    k∈I,  k≤(log p)^A,
    some q0|k satisfies u q0 log(2ku)≤eta_2 log p,
    N<d ≤ N L^(1−C−delta) u² q0² / k^theta.          (86)

There are at most \(N L^{-C-\delta+o(1)}\) affected actual rows **on this pin**. In particular the bank (86) for both signs can be deleted on the SAME dense-but-polynomial-log-thinned profile rows of §14.2, leaving \(\gg M\ge N L^{-C-o(1)}\) rows.

**Proof.** For each numerical \(u\mid H,k\in\mathcal I,q_0\mid k\) occurring in (86), the period endpoint is \(D_{u,k,q_0}=N L^{1-C-\delta}u^2 q_0^2/k^\theta>N\). Thus \(p\le k D_{u,k,q_0}+1\le N L^{1+C} k^3+1\). The local cap on \(k\) implies \(\log p\le2L\) and \(k\ll L^A\) for sufficiently large \(N\). Condition (85) at the actual candidate implies the effective upper bound at its larger prime endpoint. By (84), counting all splitting primes there gives

    O(k D_(u,k,q0)/[L phi(ku) u q0²])
       = O(N L^(−C−delta) G(ku) k^(−theta)).

Use \(G(ku)\le G(k)G(u)\). Uniformly for all \(H\le L^C\), \(\sum_{u\mid H}G(u)=L^{o(1)}\) by the elementary divisor and totient bounds; uniformly for all \(k\ll L^A\) the number of \(q_0\mid k\) is \(L^{o(1)}\). Finally the sum of \(G(k)k^{-\theta}\) over the numerical class up to \(O(L^A)\) is \(O((1+\log L)^{r+1})\) by (68). Summing the candidate counts thus gives \(N L^{-C-\delta+o(1)}\) primes (with harmless overcounting of numerical choices). Every real contact here has \(d>N\) and hence hits at most one row even before the auxiliary pin. No multiplication by a reciprocal period or independence hypothesis is needed. This proves the stated count; dividing by \(M\ge N L^{-C-o(1)}\) verifies a genuine negligible deletion on the thinner pinned actual profile.

In particular, for all numerical indices \(\theta=1,r=0\), taking \(H=2^{\lfloor C\log L/\log2\rfloor}\), \(H\mid d\), and \(q_0=1\) gives

    N < d ≤ N L^(1+C−delta) / (O(1) k).

More explicitly the exact upper endpoint is \(N L^{1-C-\delta}H^2/k\ge \tfrac14 N L^{1+C-\delta}/k\). Since \(C<1\), the effective condition \(H\log(2kH)=o(L)\) is automatic for any local logarithmic-power \(k\) in (86), and \(p>N\). Thus if \(A<1+C-\delta\), this excludes true singletons beyond \(N\) even for base indices as large as \(L^A\), including large prime indices without any nontrivial small-divisor certificate. This uses a large absorbed divisor of the BASE ORDER instead. The same endpoint can be larger still when \(q_0\) is a suitable nontrivial divisor of \(k\), up to the explicitly displayed effective condition in (86).

There is a simple fixed-window form of the result: if \(u\gg L^\gamma\), \(q_0\gg L^\alpha\) for fixed \(\gamma,\alpha\ge0\), and \(k\le(\log p)^A\), every true singleton with

    N < d ≤ N L^B,  B>0,  B + A theta + C < 1+2gamma+2alpha

is included in (86) for some fixed positive \(\delta\) (absorbing the implicit constants into the strict parameter gap), provided the same conductor certificate holds. This formulation makes the high-index/long-period tradeoff explicit.

Finally this is relevant in particular to the genuine **reduced** contacts relative to the original squarefree reference \(n_0=2\). Such a contact satisfies \(a^{n-n_0}=b\bmod p\), and \(h=\gcd(d,n-n_0)=1\); for a native square owner the same holds at its native lift. On this adjacent pin \(n-n_0\equiv1\bmod H\), so the large part \(u\mid d,H\) need not divide that original drop (it is automatically coprime to \(n-n_0\)). But with the adjacent squarefree reference \(n_1\), the new shift exponent \(n-n_1\) is divisible by \(H\), producing exactly the target certificate (83). There is no change to the ACTUAL row or its possible owner. Hence the theorem removes a concrete high-order sector of the original reduced native singleton problem, not merely the nonreduced phases of the original reference.

This does not assert that such a large absorbed part is forced at arbitrary native owners, nor control orders beyond the adaptive upper ceiling. Arbitrary reduced \(T\)-rough or prime-index/high-period singletons remain possible. The fixed-shift squarefree-infinitude assertion remains unresolved.

## 15. Genuine high-index singletons with few small-order directions (no Kummer cutoff)

There is a separate purely elementary count of high BASE-index contacts in the strict singleton sector when the actual period has relatively few distinct small prime factors. It uses neither the effective radical cutoff nor a suitable Kummer divisor of the base index. The small part of the period may itself be arbitrarily large (and may have arbitrarily high prime-power exponents); it is the number of distinct small directions that is relevant. The numerical base-index set can contain indices far beyond every power of \(\log p\).

Keep fixed independent rational bases \(a,b\) as in §9.1 (independence is not actually used in this elementary upper count), and let \(F\) be the dense profile pin of §12.2, so \(F=L^{o(1)}\) with \(L=\log N,\lambda=\log L\). For an actual compatible tame contact set

    d=ord_p(a), k=(p−1)/d, u=gcd(d,F), s=d/u.

It is enough here that the prime has an actual phase on the original exponent prefix; every native or ordinary square owner is among such contacts. The result is valid also unanchored with \(F=1\).

Fix \(0<\gamma<1\), \(T=\exp(L^\gamma)\). As before \(T\) is only an arithmetic roughness threshold, uncharged by the small pin. Let \(D=N L^B\) with any fixed \(B\ge0\). Let \(\mathcal I_N\) be any numerical index class with finite weighted inventory

    sum_(k∈I_N) G(k)^2 ≤ L^(nu+o(1)), 
    G(k)=k/phi(k),                                    (87)

for a fixed \(\nu\ge0\). No bound on any individual \(k\) is required apart from membership in this numerical class. We give examples below that include some much larger indices. The class may depend on \(N\).

For an integer \(s\ge1\), denote by \(\omega_T(s)\) the number of distinct primes \(\ell\le T\) dividing \(s\), with no restriction on their exponents in \(s\). If \(R_N=o(\lambda)\), the number of actual rows \(n\le N\) on the pin having any candidate in the genuine strict singleton sector

    d>N,   s≤D,   k∈I_N,   omega_T(s)≤R_N             (88)

is at most

    N L^(B+nu−1−gamma+o(1)).                         (89)

In particular if \(B+\nu<1+\gamma\) we can remove this bank on the **same dense profile rows** of §12.2 at negligible cost, keeping all earlier admissible exclusions (including its first-post-plateau bank and the order-window exclusions with a quantitatively negligible exceptional set). For a fixed finite signed menu use a finite union of these counts.

There is also a genuine near-long version: replace the lower bound on \(d\) in (88) by \(d\ge N L^{-\sigma}\) for any fixed \(\sigma\ge0\). The affected row bound is then \(N L^{B+\nu+\sigma-1-\gamma+o(1)}\), because one actual base phase hits at most \(N/d+1\ll L^\sigma+1\) ordinary rows. Thus the dense-profile conclusion still holds when \(B+\nu+\sigma<1+\gamma\).

One can even permit \(\omega_T(s)\le\epsilon\lambda\) for fixed \(0<\epsilon<\gamma\), with an additional exponent loss

    J_gamma(epsilon) = epsilon · (1+log(gamma/epsilon)).

That is, replace the exponent in (89) (or its near-long version) by that exponent plus \(J_\gamma(\epsilon)\). In this case a positive proportion of a logarithmically growing number of small prime directions is permitted, again with no squarefreeness or size restriction on the product of their powers.

**Proof.** For every numerical \(u\mid F\), \(k\in\mathcal I_N\), and set \(S\) of at most \(R_N\) distinct primes \(\ell\le T\), put

    z_S=product_(ell∈S) ell,  s=z_S v.

The chosen set is the EXACT set of primes \(\ell\le T\) dividing an actual compressed period \(s\). The residual integer \(v\) may still be divisible by primes of \(S\), to arbitrary further depth, but has no prime factor \(\le T\) outside \(S\). In particular this decomposition does not assume a nontrivial \(T\)-rough component. We have

    p=k u z_S v+1,    v≤X=D/z_S,
    log z_S≤R_N L^gamma=o(L).

The last bound holds both for \(R_N=o(\lambda)\) and \(R_N\le\epsilon\lambda\), since \(\gamma<1\). Thus \(\log X=(1+o(1))L\), uniformly in all chosen \(S\). An actual prime in the stated stratum is much larger than \(\exp(L/2)\) for large \(N\), since its exact base period satisfies \(d=u s\ge N L^{-\sigma}\), possibly with \(\sigma=0\). The prime linear form \(k u z_S v+1\) can therefore be sieved at all the small test primes below \(X^{1/100}\) without eliminating a candidate that is itself such a small prime. This observation also handles \(k\) arbitrarily large; there is no uniformity restriction on the height of the linear coefficient in the following elementary residue calculation.

Use the standard dimension-two upper fundamental lemma on the integers \(1\le v\le X\) (rounding \(X\) harmless). At primes \(\ell\nmid 2ku z_S\) up to \(X^{1/100}\), exclude the unique root of \(ku z_S v+1\equiv0\bmod\ell\); at those up to \(T\) also exclude the distinct zero root of \(v\). Because \(S\) divides \(z_S\), the second exclusion is legitimate. Since \(T<X^{1/100}\) for large \(N\), the local product has one logarithmic factor \((\log X)^{-1}\) from the linear prime form and a second \((\log T)^{-1}=L^{-\gamma}\) from the roughness requirement away from \(S\). The omitted local factors cost \(O(G(ku z_S)^2)\) by the same ratio of prime products as in (61); the omitted prime 2 costs an absolute constant.

To justify uniformity, for squarefree modulus \(r\) made from the permitted sieve primes, the number of forbidden residue combinations is at most \(2^{\omega(r)}\) and their actual interval count is \(X\) times the residue proportion plus an error of at most that number. This is independent of the numerical linear coefficient \(ku z_S\), whose residue is a unit at all sieve primes. At level \(X^{1/4}\) the error sum is \(O(X^{1/4}\log X)\), negligible relative to \(X/[(\log X)(\log T)]\); the dimension-two upper lemma with a fixed sufficiently large log-level ratio therefore bounds the count by

    O(D G(ku z_S)^2/[z_S L^(1+gamma)]).               (90)

The same calculation applies to the near-long stratum, ignoring any extra candidate restrictions. It uses only the actual order relation and the elementary prime linear form.

Now \(G(ku z_S)\le G(k)G(u)G(z_S)\), and \(\sum_{u\mid F}G(u)^2=L^{o(1)}\) by the elementary divisor/totient bounds and \(F=L^{o(1)}\). The numerical index sum is precisely (87). The remaining support sum has a particularly useful cost: Mertens and the convergence of \(\sum_\ell1/\ell^2\) give

    H_T = sum_(ell≤T) G(ell)^2/ell = loglog T+O(1)
        = gamma lambda + O(1).

Hence by expanding elementary symmetric sums,

    sum_(S⊂{ell≤T}, |S|≤R_N) G(z_S)^2/z_S
       ≤ sum_(r≤R_N) H_T^r/r!.                       (91)

When \(R_N=o(\lambda)\), this is \(L^{o(1)}\): for \(1\le R_N\le H_T\), the terms increase to the endpoint and the sum is bounded by
\((R_N+1)(e H_T/R_N)^{R_N}\);
its logarithm is \(o(\lambda)\) since \(x\log(1/x)\to0\) as \(x\to0\). The case \(R_N=0\) is immediate. When \(R_N\le\epsilon\lambda<\gamma\lambda\), the same bound is \(L^{J_\gamma(\epsilon)+o(1)}\). If \(R_N\) is smaller, monotonicity of the finite sum permits using its upper endpoint \(\lfloor\epsilon\lambda\rfloor\).

Summing (90) with (87) and (91) now gives the asserted candidate prime count (89), with the entropy loss if appropriate. For each prime in a true strict singleton mode \(d>N\), its unique actual exponent phase modulo \(d\) hits at most once through \(N\); the near-long version multiplies this candidate count by at most \(N/d+1\ll L^\sigma+1\). The dense profile has at least \(N L^{-o(1)}\) rows, so a fixed negative power of \(L\) in the exceptional count is negligible there. This proves all the actual row statements.

**Illustrative numerical index classes and size comparisons.**

* For all numerical indices \(k\le L^A\), one may use \(\nu=A\). Indeed \(\sum_{k\le X}G(k)^2\ll X\) by expansion into squarefree divisors, exactly as in (65). The same holds with \(\nu=A\theta\) for an index family with (68), absorbing a uniform \(L^{o(1)}\) factor from \(G(k)\ll\log\log(3k)\), and a local cap \(k\le(\log p)^A\). For the latter, \(p=kd+1\le k F D+1\) gives \(\log p\le2L\), so the numerical class is truncated at \(O(L^A)\). With \(\gamma\) near one this excludes true singletons in high-index classes up to nearly \(L^2\), without any small Kummer divisor. Unlike §13.2–13.3 this is an elementary roughness upper count; even very large PRIME base indices are included within the stated numerical inventory, regardless of their divisor certificate.
* More strongly, for \(k\) supported on a fixed finite prime set of size \(r\), and \(k\le\exp(L^\mu)\) for fixed \(\mu>0\), the weighted inventory is \(O(L^{\mu r})\), since \(G(k)\) is uniformly bounded on this support and the exponent tuples satisfy \(O(L^\mu)\) individual bounds. Thus \(\nu=\mu r\). For \(r=1\) and \(\gamma\) close to one, \(\mu\) can approach \(2-B\) from below. This permits actual base indices and prime heights vastly larger than any polynomial of \(N\) when \(\mu>1\). Similarly a cap \(p\le\exp(L^\mu)\) in this same support class implies the required index bound, since \(k<p\).
* In the fixed-support case one may instead use a local bound \(k\le p^\rho\) for any fixed \(0<\rho<1\). Since \(p\le k F D+1\), this implies \(p\ll N^{1/(1-\rho)+o(1)}\) and therefore \(k\le\exp(O_\rho(L))\). The numerical inventory is then \(O(L^r)\), so \(\nu=r\). In particular for a single fixed prime-support index (\(r=1\)), one can take \(B<\gamma\) and delete true singletons with base index as large as \(p^\rho\), subject only to the stated \(\omega_T(s)=o(\log\log N)\) condition. There is no restriction on the large powers of that support prime in the index.

The support hypothesis on \(s\) is strictly different from the size bound in §13.4: its full \(T\)-small part may be enormous, even exceed \(N^{c}\) for a fixed \(c>0\), as long as the number of its distinct prime directions satisfies (88). Purely \(T\)-smooth periods with few distinct prime factors are allowed. In fact one does not even need to undo the actual coalescence of small factors into the pin \(u\); all its divisors are handled by the weighted inventory in the sum. On the other hand periods having many distinct small prime factors, numerical index sets with too large a weighted inventory, and unrestricted higher-order singleton periods are not excluded. This is an actual high-order prime-sector exclusion, not a complete native-square obstruction or fixed-shift squarefree-infinitude theorem.

### 15.1 Arbitrary support cardinality, with small or very large small-prime radical

The few-directions bound is not the only way to obtain the elementary saving. Here we allow *any* number of distinct primes \(\ell\le T\) in the actual compressed period \(s\), including its normal logarithmically growing support size. Instead we screen either a very small or a very large value of their weighted product. This uses the SAME dense profile and numerical index inventory (87). It quantifies the support mass rather than charging each prime direction by a cardinality bound.

Write

    z_T(s)= product_(ell≤T, ell|s) ell,

the radical of the \(T\)-small part (all exponents ignored), and keep \(T=\exp(L^\gamma)\), \(0<\gamma<1\), \(s\le D=N L^B\), \(d>N\), \(u=\gcd(d,F)\), \(F=L^{o(1)}\), and \(k\in\mathcal I_N\) with (87). Fix \(c>0\). In the LARGE radical sector

    log z_T(s) ≥ (c lambda/log lambda) log T,         (92)

the number of affected true singleton rows through \(N\) is

    N L^(B+nu−1−c+o(1)).                             (93)

There is no upper bound on \(z_T(s)\) other than its actual divisibility into \(s\). In the SMALL radical sector, for any fixed \(0<c<\gamma\),

    log z_T(s) ≤ L^(gamma−c),                         (94)

the bound (93) also holds. The constant \(c\) is independent of \(N\), and the two sectors are disjoint for all sufficiently large \(N\). No claim is made to count the middle range with this extra saving. If \(B+\nu<1+c\), either sector is removed on the same dense profile with a negative-log-power exception. For the actual near-long range \(d\ge N L^{-\sigma}\), the same bounds hold with the extra factor \(L^\sigma\) as in §15.

**Squarefree radical weight, large-deviation upper bound.** Put

    W(z)=G(z)^2/z,

for squarefree \(T\)-smooth integers \(z\). Its full weight summed over every prime support on \(\ell\le T\) is
\(\prod_{\ell\le T}(1+G(\ell)^2/\ell)=L^{\gamma+o(1)}\)
by Mertens and the convergent quadratic corrections. This is why the unrestricted support sum alone generally consumes the full roughness factor of §15. For the large radical tail, however, choose

    xi=log lambda−2 loglog lambda,     rho=xi/log T,

positive for large \(N\). The tilted product is

    sum_(z squarefree, T-smooth) W(z) z^rho
      = product_(ell≤T) (1+G(ell)^2 ell^(−1+rho))
      ≤ L^(gamma+o(1)).

To check the last bound: its log ratio to the untilted product is bounded by
\(\sum_{\ell\le T}G(\ell)^2(\ell^\rho-1)/\ell\), using \(\log(1+x)\le x\) on the ratio. Since \(\ell^\rho-1=e^{\xi\log\ell/\log T}-1\le \xi e^\xi\log\ell/\log T\), and \(G(\ell)^2\ll1\) uniformly for prime \(\ell\), Chebyshev partial summation gives a bound \(O(\xi e^\xi)=o(\lambda)\). Consequently

    sum_(z squarefree, T-smooth, log z ≥ U_* log T) W(z)
         ≤ L^(gamma+o(1)) exp(−xi U_*).               (95)

Taking \(U_*=c\lambda/\log\lambda\) makes this \(L^{\gamma-c+o(1)}\). Taking \(U_*\) any positive fixed power of \(L\) makes it smaller than every fixed negative power of \(L\). No assumption about the distribution of prime factors of an actual order has been used; (95) sums over a numerical superset of supports.

**Large sector, two height ranges.** Fix \(\gamma<\zeta<1\). First consider (92) with actual \(z=z_T(s)\le\exp(L^\zeta)\). Write \(s=zv\); no prime \(\ell\le T\) outside the support of \(z\) can divide \(v\). Since \(\log z=o(L)\), the same elementary two-form sieve (90) with \(X=D/z\) remains uniform, without any restriction on the cardinality of the support. Thus each \(u,k,z\) contributes at most \(O(DG(k u z)^2/(z L^{1+\gamma}))\) prime candidates. The sum over \(z\) now uses the weighted tail (95), namely \(L^{\gamma-c+o(1)}\), rather than the few-directions entropy bound. The other two weighted sums are those of §15, \(L^{o(1)}\) for \(u\mid F\) and \(L^{\nu+o(1)}\) for \(k\in\mathcal I_N\). This gives (93) for the first range.

If \(z_T(s)>\exp(L^\zeta)\), multiply distinct prime factors of this radical until first reaching \(\exp(L^\zeta/2)\). This supplies a squarefree \(T\)-smooth divisor \(z\mid s\) with

    L^zeta/2 ≤ log z ≤ L^zeta/2+L^gamma ≤ L^zeta.

The resulting \(v=s/z\) may still contain other primes \(\le T\); drop EVERY roughness restriction for this second upper count. Sieve only the prime linear form \(k u z v+1\) on \(v\le D/z\). Since the interval has logarithmic length \((1+o(1))L\), the elementary one-dimensional upper sieve (or the same proof of (90) without the second forbidden root) gives \(O(D G(kuz)^2/(z L))\) candidates, uniformly in \(k\) including very large coefficients. Actual candidates have \(p\ge d>N\) (or \(p\ge N L^{-\sigma}\)), so small-prime sieve issues are excluded exactly as in §15. The sum over possible extracted \(z\)'s is bounded by (95) with \(U_*=\tfrac12 L^{\zeta-\gamma}\), and is smaller than every fixed negative power of \(L\), compensating the lost roughness factor \(L^{-\gamma}\). Thus this second range is negligible relative to (93), however large the full \(z_T(s)\) is; no dependence on the selected divisor is assumed, simply an overcount.

**Small sector.** If (94) holds, every prime factor of \(z_T(s)\) is at most \(\exp(L^{\gamma-c})\). Taking the exact \(z=z_T(s)\) (so \(\log z=o(L)\)), the two-form sieve (90) still applies with its original threshold \(T\): there are no other primes \(\le T\) in \(v=s/z\). Its support sum is now at most the full Euler-product weight over primes up to \(\exp(L^{\gamma-c})\), hence \(L^{\gamma-c+o(1)}\) by Mertens. This is exactly the weight used in the first part of the large-sector count. We again obtain (93).

Every prime in this arithmetic upper count hits at most one ordinary row for \(d>N\); in the near-long version multiply by at most \(N/d+1\ll L^\sigma+1\) as usual. The quantitative negative-log-power exceptions can therefore be deleted on the SAME dense profile; no arithmetic phase-independence claim is implicit.

In particular (92) or (94) can apply when the support cardinality is itself near \(\gamma\lambda\) (or larger), so this is not another bound on the number of small directions. The size of all their exponents in the period remains unrestricted. Nevertheless, if \(z_T(s)\) lies in the middle between these two tails and the small-prime support is unrestricted, the full numerical Euler-product cost is generally of order \(\log T\). The present sieve supplies no corresponding unconditional extra saving in that middle regime. No result about an arbitrary reduced/native singleton or fixed-shift squarefree infinitude is inferred.

## 16. Unpinned absorbed-order certificates with uniform moving auxiliary target

There is a stronger genuinely unanchored form of the absorbed-order singleton argument of §14.3. The auxiliary exponent need not be pinned to one adjacent seed. There are two distinct versions: with every possible phase label allowed, a direct expansion of the cyclotomic level suffices and keeps an even smaller Hecke-conductor base; with a restricted moving reference menu one gains additional radical information and uses the fact that the mixed Kummer degree and conductor bounds are **uniform under multiplying one fixed rational base by an arbitrary integer power of the other**. Both yield high residual-index singleton exclusions for periods possessing a large divisor from a sparse numerical family, without a predetermined pin. Even prime residual indices with no useful small divisor can be covered.

### 16.1 Uniformity under moving reference

Keep fixed independent rational bases \(a,b\) as in §9.1. For any integer \(r\) write \(b_r=b a^{-r}\). For every \(u,q_0\ge1\), \(q_0\mid k\), use the field

    E_r = Q(zeta_(u q0), a^(1/q0), b_r^(1/(u q0))),
    L_r = E_r Q(zeta_(ku)).

The bounds (84)–(85) hold **uniformly in the moving integer \(r\)**, with a sufficiently small positive constant \(\eta_3\) depending only on \(a,b\):

    [L_r:Q] ≫ phi(ku) u q0²,
    pi_split(x;L_r) ≪ Li(x)/[L_r:Q]
       if u q0 log(2ku)≤eta_3 log x.                 (96)

Indeed choose the two rational-prime valuation coordinates of \(a,b\) with nonzero determinant \(\Delta\) as in (28). Replacing the second valuation vector by the vector of \(b_r=b a^{-r}\) subtracts \(r\) times the first vector, so the determinant remains exactly \(\Delta\). The positive-root degree/norm kernel proof of (28) consequently gives its same uniform lower degree bound, with constant depending only on \(\Delta\), not on \(r\). The complex-conjugation commutator intersection estimate used for (84) also depends only on the number of radical generators (two). The finite rational ramification support of the radical fields consists of primes dividing the original fixed numerator/denominator support of \(a,b\), together with the cyclotomic level: multiplying \(b\) by a power of \(a\) introduces no new primes into that support. The local deep-unit argument bounding the Kummer relative conductor in §8.1 depends only on the radical character exponent \(u q_0\) and the finite support, not on the valuations or height of the radicands. For the larger cyclotomic level \(ku\), the smaller cyclotomic base \(Q(\zeta_{u q_0})\), character extension, and norm-pullback conductor bound from §13.1 apply without a change. In particular \(B\ll u q_0\log(2ku)\), with uniform constant, and Thorner–Zaman's effective upper estimate proves (96). This argument does NOT require a growing-height discriminant estimate with constants depending on the auxiliary integer \(r\).

At a genuine contact \(a^t=b\bmod p\), let \(d=\operatorname{ord}_p(a)\), \(k=(p-1)/d\). Whenever \(u\mid d\) and \(u\mid(t-r)\), the target

    b_r = a^(t−r) mod p

belongs to the subgroup of order \(d/u\), hence it is a \((ku)\)-th power, and \(ku\mid p-1\). Also \(a\) is a \(q_0\)-th power for any \(q_0\mid k\). Thus this actual prime splits in the corresponding \(L_r\) from (96). In the restricted-menu version below this genuine extra radical constraint is useful. If all phase residues are allowed, however, summing over \(u\) labels would lose the extra factor \(u\) in the degree. In that case we instead use the direct cyclotomic argument of §16.2, which has the additional benefit of a smaller Kummer base and weaker effective condition. No moving-target novelty is claimed for that all-phase count.

### 16.2 Every phase label allowed, sparse divisors of actual periods

Fix \(L=\log N\) and a numerical index class \(\mathcal I\) as in (68), with exponent \(\theta,r_0\). Fix constants \(A>0,J>0,\chi\ge0,\delta>0\), and let \(\mathcal U_N\) be any finite class of positive integer divisors with

    u≤L^J for all u∈U_N,
    sum_(u∈U_N) G(u) ≤ L^(chi+o(1)), 
    G(u)=u/phi(u).                                   (97)

It may be a numerical class depending on \(N\); no association with an exponent anchor is required. Consider ordinary exponent rows \(1\le t\le N\) possessing a genuine tame contact with

    k∈I,   k≤(log p)^A,   d>N,
    some divisor u|d belongs to U_N,
    some q0|k satisfies q0 log(2ku)≤eta_3 log p,
    d ≤ N L^(1−chi−delta) u q0² / k^theta.            (98)

Then the number of these actual affected rows is \(N L^{-\delta+o(1)}\). All genuine square owners, ordinary or native, are included in this upper count. In particular the bank is deletable on the same dense profile rows from the earlier sections, with no additional pin factor or density loss. We impose no other restriction on the actual exponent's residue modulo \(u\), the actual target order, or the true order drop \(h\).

**Proof.** For fixed \(u,k,q_0\) that occur, set \(D_{u,k,q_0}=N L^{1-\chi-\delta}u q_0^2/k^\theta>N\). Every actual candidate prime obeys \(p\le k D_{u,k,q_0}+1\le N L^{1+J} k^3+1\), so the local logarithmic-power cap implies \(k\ll_A L^A\) and \(\log p\le2L\) for sufficiently large \(N\).

At every actual hit both \(a,b\) are \(q_0\)-th powers because \(q_0\mid k\), and \(ku\mid p-1\) because \(u\mid d\). There is therefore no need for a moving target or to sum its phase labels: \(p\) splits completely in the field \(L_{q_0,ku}=Q(\zeta_{q_0},a^{1/q_0},b^{1/q_0})Q(\zeta_{ku})\) of §13.1. Formula (72) gives degree \(\gg\phi(ku)q_0^2\), and (73) gives the effective upper splitting count with the SMALL cyclotomic base \(Q(\zeta_{q_0})\), since the condition in (98) at an actual candidate is inherited at the larger prime endpoint. Thus the total candidates for fixed \(u,k,q_0\), with ALL actual phase labels possible, are at most

    O(k D_(u,k,q0) / [L phi(ku) q0²])
        = O(N L^(−chi−delta) G(ku) k^(−theta)).

This is exactly the count one would obtain by using (96) for each moving label \(r\) and summing all \(u\) residues, but the direct field avoids that sum and relaxes the effective condition from \(u q_0\log(2ku)\) to \(q_0\log(2ku)\). Now use \(G(ku)\le G(k)G(u)\), \(\sum_{u\in\mathcal U_N}G(u)\le L^{\chi+o(1)}\), the uniform divisor bound \(L^{o(1)}\) for the possible \(q_0\mid k\) with \(k\ll L^A\), and the sum \(\sum_{k\in\mathcal I,k\ll L^A}G(k)k^{-\theta}\ll(1+\log L)^{r_0+1}\). The total prime count is \(N L^{-\delta+o(1)}\). This is an arithmetic upper overcount; no unique representation by \(u,q_0\) is assumed.

Every prime with an actual phase and \(d>N\) hits at most one row through \(N\). The candidate count therefore bounds the actual exceptional rows. This proves (98). As with earlier genuine singleton theorems, the lower cutoff may instead be \(d\ge N L^{-\sigma}\) for fixed \(\sigma\ge0\), with an extra factor \(L^\sigma\) in the exception (so choose \(\delta>\sigma\) for a negative log-power saving); endpoint constants remain comparable because \(D_{u,k,q_0}\ge N L^{-\sigma}\) for any candidate occurrence. No assertion for unrestricted short phases follows.

**Examples.**

* Let \(\mathcal U_N=\{2^{\lfloor\gamma\log L/\log2\rfloor}\}\) for fixed \(0<\gamma<1\). Then \(\chi=0\), \(u\asymp L^\gamma\). With unrestricted numerical index class \(\theta=1\) and \(q_0=1\), the bank excludes all genuine strict singleton contacts whose actual base order is divisible by this high power of two and
  \(d\le N L^{1-\delta} u/k\).
  In particular when \(1<A<1+\gamma-\delta\), actual base indices up to \((\log p)^A\), including prime indices, are screened up to a period window \(N L^B\) for any \(0<B<1+\gamma-\delta-A\). The direct cyclotomic effective condition \(\log(2ku)=o(\log p)\) is automatic at the genuine singleton heights \(p>N\). Unlike §14, this needs no adjacent-seed pin at all. Fixed-support numerical families of divisors in a comparable polylog-sized range also have \(\chi=0\) and work the same way.
* For an integer \(m\ge2\), let \(\mathcal U_N\) consist of \(m\)-full divisors \(u\) in \([L^\gamma/2,L^\gamma]\) for \(0<\gamma<1\), with arbitrary prime support; the \(m\)-full count of §11.4 and elementary totient bound give (97) with \(\chi=\gamma/m+\epsilon\) for any fixed \(\epsilon>0\) (indeed the logarithmic-scale bound with \(o(1)\) also follows from the count itself). In the unrestricted index class with \(q_0=1\), one obtains actual true singleton exclusions for large prime or arbitrary residual indices up to \(L^A\) for every \(A<1+\gamma(1-1/m)\), with a fixed positive long-window margin and sufficiently small \(\delta,\epsilon\). The gain comes from a substantial high-power part of the actual base order, not from any divisor of the residual index. For instance a squarefull divisor of order \(L^\gamma\) already gives a gain arbitrarily close to \(\gamma/2\) in the log-index exponent. The analogous mixed certificate with \(q_0>1\) gives the larger adaptive endpoint in (98) subject to its conductor range.
* At a genuinely reduced contact relative to the fixed reference (\(h=\gcd(d,t)=1\)), the original exponent is a unit modulo \(u\), but the direct count did not need to distinguish ANY residue labels. The proof applies to exactly that actual reduced-native branch; it does not rely on forcing a nontrivial original drop or moving the physical row.

### 16.3 Limited reference menus: stronger exponents when the full phase label sum is unnecessary

There is a second version when the auxiliary residue can be taken from a small prespecified numerical menu \(\mathcal R_N\subset\mathbb Z\) of size at most \(L^{\kappa+o(1)}\), \(\kappa\ge0\). The magnitudes of its integers need not be bounded; the uniformity in §16.1 is what matters. Keep (97), the same \(k\) conditions, and require that at an actual contact some \(u\in\mathcal U_N\) divides both \(d\) and \(t-r\) for some \(r\in\mathcal R_N\), with the mixed certificate \(u q_0\log(2ku)\le\eta_3\log p\) of (96) (stronger than the direct effective condition in (98)). Replace the adaptive endpoint of (98) by

    d ≤ N L^(1−chi−kappa−delta) u² q0²/k^theta.      (99)

Then all these strict singleton contacts again affect at most \(N L^{-\delta+o(1)}\) actual ordinary rows, with the same \(L^\sigma\) price in a near-long variant. No growing pin is required.

Indeed the same uniform field with that label \(r\) applies at any such hit. The prime endpoint is at most \(N L^{1+2J} k^3+1\), so actual \(k\ll L^A\). Its count per \(u,k,q_0,r\) is now
\(O(N L^{-\chi-\kappa-\delta}G(ku)k^{-\theta})\).
The sum over the menu uses its numerical cardinality \(L^{\kappa+o(1)}\), and the other sums are precisely as in §16.2, giving the claimed negative-log-power exception. An actual row with \(d>N\) again contributes at most one per candidate prime. This proves (99).

For example, one can keep a single adjacent reference label \(r=1\), while allowing **every** numerical \(u\le L^C\) (thus \(\chi=C,\kappa=0\)). The theorem now excludes on ordinary density-one rows the corresponding high-order singleton sector with any such \(u\) dividing both \(d\) and \(t-1\), at the adaptive endpoint \(N L^{1-C-\delta}u^2q_0^2/k^\theta\). The pointwise extra pin of §14.3 is no longer needed to obtain this arithmetic exclusion; it becomes a way to deliberately ensure \(u\mid t-1\), if desired. In particular a whole interval of targeted primes near \(L^C\) can be treated simultaneously rather than one pin at a time. The actual low-profile and first-lift exclusions already established on the ordinary dense profile may be retained, since (99)'s exception is quantitatively negligible there.

Neither version asserts that every actual high index or reduced native owner has a divisor in a useful numerical family (or a useful label in a restricted menu), nor that its base period is below the adaptive ceiling. They provide additional direct singleton sectors using the true base-order factorization and actual exponent residues; the unrestricted fixed-shift squarefree problem remains unresolved.
