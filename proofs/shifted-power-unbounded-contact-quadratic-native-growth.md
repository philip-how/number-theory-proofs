# Finite original unbounded-prime set forces nearly quadratic logarithmic native growth

AI-assisted unconditional necessary condition, 28 December 2026. No target-order summability, GRH, ABC or distribution assumption is used in the implication itself. Its contrapositive supplies a conditional universal fixed-shift recurrence theorem under a sparse global Wieferich counting bound; that bound is not established here.

**Theorem.** Let a≥2 be even and b odd, |b|>1, gcd(a,b)=1. Let S be the odd primes p not dividing ab with b∈<a mod p>, and E⊂S those with unbounded individual p-adic contacts in a^n−b. Suppose E is finite. Then for every ε>0,
  N(t)=#{p∈S\E: log p≤t} is NOT O(t²/(log(2+t))^(1+ε)).       (1)
All p∈S\E are base-a Wieferich (s_a>s_b), with exact contact depth s_b, not necessarily uniformly bounded. Thus (1) is a genuine necessary growth condition for finite unbounded-contact support of one fixed shift; in particular for eventual e-power-freeness, any e≥2. The condition implies limsup log N(t)/log t≥2.

**Corollary.** If the global native count W_a(X) for a fixed even a satisfies
                  W_a(X)=O((log X)²/(loglog X)^(1+ε))          (2)
for any fixed ε>0, then every fixed odd coprime b with |b|>1 has INFINITELY MANY DISTINCT odd unbounded contact primes. For a=2 this covers both signs of every fixed positive shift: for b=±1 the unbounded-contact infinitude is elementary (all odd primes for +1 target; pairwise coprime factors of 2^(2^j)+1 provide even-order primes for −1 target); for even shifts remove their fixed power of 2 by exponent shift. This is not the assertion of infinitely many entirely squarefree terms; (2) remains a conjectural/unproved bound, albeit much weaker than customary heuristic counts.

## 1. No anchor or target-rank hypothesis needed

Write s_a(p)=v_p(a^{p-1}-1), s_b(p)=v_p(b^{p-1}-1). For p∈S, put d=ord_p(a). The odd-prime lifting formula gives ord_{p^h}(a)=d p^{max(h-s_a,0)} and likewise for b. If s_b≥s_a, ord_{p^h}(b) divides ord_{p^h}(a) for every h because d_b divides d at the tame contact. Cyclicity of the unit group gives membership b∈<a> mod every p^h, so p∈E. If s_b<s_a, every tame contact a^n≡b mod p has exact depth s_b: raising a^n/b, a principal unit, to the prime-to-p power p−1 preserves valuation, and the difference between the (p−1)-st powers of a^n and b has exact valuation s_b. Thus all p∈S\E are native to a with s_b<s_a. The same comparison works for a^n versus b^r with r≠p, because b^r has native depth s_b+v_p(r)=s_b.

First stabilize the finite exceptional set E once. Choose a fixed positive n0 and sufficiently large odd prime r0>all p∈E so F0=a^n0−b^r0≠0 (automatic by gcd and |b|>1). For each p∈E write h_p=v_p(|F0|). Fix progressions n≡n0 mod H_n, r≡r0 mod H_r, where H_n,H_r respectively contain ord_{p^(h_p+1)}(a), ord_{p^(h_p+1)}(b) for every p∈E. Then their contributions to F=a^n−b^r are constant across both progressions. Prime r0 is coprime H_r since each order divides p^{h_p}(p−1), whose prime factors are <r0. Thus take actual grid
          1≤n≤U=floor(T/3), n≡n0 mod H_n,
          r prime in (T/2,T], r≡r0 mod H_r.
It has ≫_{a,b,E} UT/logT rows by PNT in fixed reduced progression. Empty E uses H_n=H_r=1. Every pair (n,r) is primitive, since 1≤n<r prime. F is odd and coprime ab.

For any p in S\E the local comparison just proved gives s_a>s_b, hence at a grid hit with r≠p its valuation in F is exactly s_b (as b^r has principal depth s_b+v_p(r)=s_b, a^n has depth≥s_a). Freeze additionally all p∈S\E with d_p≤Z, a fixed finite set, without changing H_n,H_r. Their contribution is a product over a subset of these primes at their fixed exact depths (r larger than all frozen p). Together with E's stabilized contribution, the product ranges over a finite positive set Cvals, not dependent on T.

Let V be the entire S-supported part of |F|. Every prime factor outside S has b^r in <a> but b not, so the coset of b in F_p^×/<a> has order r and p≡1 modr. Thus V≡±(a^n−b) modr. If there is no unfrozen S\E factor then V belongs to Cvals, giving a^n modulo r in a fixed finite set {b±C:C∈Cvals}. For all but o(T/logT) prime r the order of a exceeds sqrt(T)/(log T)^2 by numerator-product bound. For each such r, only O_{Cvals}(sqrt T log² T)=o(U) exponents n≤U hit these fixed residues. Thus almost every grid row contains at least one unfrozen true native p∈S\E, with d>Z. This conclusion is unaffected by the fixed progression restrictions.

For p∈S\E with phase b≡a^{t_p} modp, its grid hits obey n≡t_p r mod d_p. Use the unanchored lattice Λ_p={(n,r)∈Z²:n≡t_p r mod d_p}. No target-order denominator loss or compatibility screen is needed. The lattice upper counts below will ignore the fixed progression restrictions, which can only enlarge them. The actual grid lower bound has a fixed positive factor depending on H_n,H_r, so choose Z after those are fixed.

Assume contrary to (1) that N(t)=O(t²/log^{A}(2+t)) for fixed A=1+ε>1 (we can absorb small t into constants). For any p∈S, the subgroup generated by a,b in F_p^× has order d_p. Among (ceil(sqrt(d_p))+1)^2 monomials a^i b^j there is a collision modulo p; the nonzero rational relation a^u b^v−1 (independence of a,|b| follows from coprimality and |b|>1) has numerator divisible by p and logheight O_{a,b}(sqrt(d_p)). Thus d_p≫(log p)^2, and
                   Σ_{p∈S\E} 1/d_p <∞                      (R)
by dyadic summation over logheight t (band bound O(j^(−A))). Select Z large so low-rank p with Z<d_p≤U hit a small fraction of the actual grid: per prime at most O(UT/(d_p logT)) (count all prime r and n interval, progression ignored), and choose tail of (R) sufficiently small for the fixed grid constant. It remains to show that primes d_p>U cover only o(T²/logT) rows.

## 2. Elementary interval sieve lemma

For an interval of J consecutive integers, and any subset of primes ℓ≤y with one forbidden residue class at each, the number avoiding them all is
             ≪ J ∏_{ℓ in subset}(1−1/ℓ),                   (3)
provided J sufficiently large and y=J^κ for a sufficiently small fixed absolute κ>0. No restriction on which classes or subset. Here is a direct Selberg proof to fix uniformity. Let z=J^(1/8), use squarefree divisors d≤z of the product of selected primes. For each such d the composite congruence is one class by CRT. For any real weights λ_d with λ_1=1, the survivor count is at most
              J Σ_{d,e} λ_d λ_e/[d,e] + O((Σ|λ_d|)^2).
Indeed every survivor has only the d=1 term at its point, and counting pair conditions costs O(1) each. Put G=Σ_{d≤z,d support subset}1/φ(d), where squarefree understood. The quadratic form is Σ_r φ(r) (Σ_{r|d} λ_d/d)^2 by gcd identity. Choose y_r=μ(r)/(φ(r)G) for squarefree supported r≤z (zero otherwise), and define λ_d=d Σ_{d|r} μ(r/d)y_r by inversion over supported squarefree divisors. Then λ_1=1 and the quadratic form equals 1/G. Also |λ_d|≤d/φ(d)≤d by cancellation of signs and comparison of the remaining k-sum to G. Thus error O(z⁴)=O(J^1/2).

For lower G, total reciprocal mass over all divisors of selected prime product is ∏(1−1/ℓ)^−1. Normalize to a probability distribution; each prime included independently with probability 1/ℓ, so expected log d is ≤Σ_{ℓ≤y}logℓ/ℓ≤C log y by elementary Chebyshev and partial summation. Choose κ small enough that C log y≤(1/4)log z. Markov shows ≥3/4 of mass has d≤z, hence G≥(3/4)∏(1−1/ℓ)^−1. The product ∏(1−1/ℓ)≥1/floor(y) by telescoping over all integers 2..floor(y), so error J^1/2 absorbed in main J/y. This proves (3).

Two consequences. First, in an interval of length J≤O(T), values of an AP m i+β (one integer parameter i), with gcd(m,β)=1, lying in (T/2,T] and prime are at most
                       O(J f(m)/log J),                    (4)
provided J tends to infinity, J≤O(T), and the prime variables lie above J^κ; f(m)=m/φ(m). To see it, sieve i for primes ℓ≤J^κ not dividing m (unique forbidden residue), since actual prime values ≥T/2 exceed J^κ. Euler product lower ∏_{ℓ≤y}(1−1/ℓ)^−1≥Σ_{n≤y}1/n≫log y implies (4). The interval can harmlessly be enlarged to length ≍J before sieving; only actual primes >T/2 need avoid these divisors.

Second, for m≤T and J≥(log T)^C0 with fixed sufficiently large C0 (say C0κ>2),
                 #{|j|≤J:gcd(j,m)=1} ≪ J/f(m).              (5)
Apply (3) to forbidden class 0 for ℓ|m, ℓ≤(2J+1)^κ. The missing factors >y change f(m) by a bounded factor: log of their reciprocal product ≤2 Σ_{ℓ|m,ℓ>y}1/ℓ≤2 log m/(y log y)=o(1) because y≥(log T)^2. Thus (5). All constants in (3)–(5) are absolute or depend only on the fixed power in (4).


## 3. Lattice decomposition: height bound and determinant

Use scaled sup norm ||(x,y)||=max(|x|/U,|y|/T). For p with d=d_p>U let v=(v1,v2) be nonzero shortest vector of Λ_p, λ=||v||. It is lattice primitive and extends to basis v,w, det=±d. Since projection of Λ_p onto r-coordinate equals Z, gcd(v2,w2)=1. Distinct lattice points are λ-separated, so a grid box has O((1+1/λ)^2) points.

For every such p, a^{v1} b^(−v2)≡1 modp, by the lattice relation. The rational numerator is nonzero (independence) with logheight O_{a,b}(λ T). Thus log p≪λ T. Also every grid owner has log p≪T by row size. Consequently for λ in a dyadic band (L/2,L] with L≤2 and LT≥1, the number of p in the band is
                      ≪ (LT)^2/log^A(2+LT).                (7)
Blichfeldt's elementary area argument gives the lower determinant bound d≥λ² UT: in scaled coordinates if covolume d/(UT)<λ², a square of side slightly less than λ and area greater than covolume has two points whose difference is a nonzero lattice point of norm <λ, contradiction. Specifically integrate the indicator of the square over a fundamental parallelogram after summing over translates; average >1 implies overlap. Therefore for such a band with log(LT) comparable to logT,
                     Σ_{p in band}1/d_p ≪ 1/log^A T.         (8)

For the line-index bound, write point i v+j w; |j|≤J=2λ UT/d; each line has O(1+1/λ) consecutive i values. For λ<1 and d>U, v2≠0 (horizontal lattice vectors have norm at least d/U). Set m=|v2|≤λT, λ≥1/T. Prime r on line j occupies residue j w2 modulo m; reduced iff gcd(j,m)=1, otherwise at most one r prime.

## 4. Short-line sieve bound throughout medium and short λ

For λ≪1 tending to zero, a reduced line has O(f(m)/(λ log(1/λ))) prime hits by the elementary interval sieve of §2, with J_i≈1/λ. This bound remains valid even if 1/λ grows only polylogarithmically: that sieve uses z=J_i^(1/8), y=J_i^κ and the fact actual r>T/2>y; λ≥1/T ensures y≪T^κ, so no fixed power lower bound on J_i is required. Prime-line count is by sieving i for one residue at each ℓ≤y, ℓ∤m; Euler harmonic product supplies log y. If J≥(logT)^C0 for the prior fixed absolute C0 large enough, the line-index coprimality sieve gives O(J/f(m)) reduced indices because the missing factors of m above J^κ contribute bounded factor. Hence combining with at most O(J) nonreduced hits,
       #hits by this p ≪ UT/[d log(1/λ)]                 (6)
for all such many-line λ→0, using λ log(1/λ)≤constant. If J<polylog T instead, raw hit bound O((logT)^C0/λ) applies.

### Long vectors λ≥(logT)^(-B)

Choose fixed B>C0+3. For λ≥1, raw packing O(1) per prime and total count O(T²/log^A T) suffice. For (logT)^(-B)≤λ<1, split dyadic λ-bands; there are O_B(loglogT). By (7), each band has O((LT)^2/log^A T) primes because LT≥T/polylog and log(LT)~logT. Packing O(1/L²) gives O(T²/log^A T) hits per band. Total O(T² loglogT/log^A T)=o(T²/logT) because A>1.

### All few-line cases λ<(logT)^(-B)

Here (7) implies the weaker count O((LT)^2) per dyadic band (LT≥1). Raw hits O(polylog^C0/λ) give O(L T² (logT)^C0) per band. Sum geometric L≤(logT)^(-B) to get o(T²/logT) by B>C0+3.

### Medium many-line cases T^(-1/4)≤λ<(logT)^(-B)

For each dyadic band L=2^(−j), (8) applies because LT≥T^(3/4)/2 and log(LT)~logT. Therefore (6) summed over primes in the band is O(UT/(j log^A T)). Sum over relevant 1≤j≤O(logT) to obtain O(UT loglogT/log^A T)=o(UT/logT), again A>1.

### Short many-line cases λ<T^(-1/4)

Use (6) with log(1/λ)>(1/4)logT and sum over d>U. By (R) the tail tends to zero, giving o(UT/logT).

These exhaust every lattice with d>U. Hence they cover o(T²/logT) rows. The low-order unfrozen bank covered only a small fraction after Z choice. Yet section 1 shows almost every grid row needs an unfrozen true contact. Contradiction. This proves the nearly quadratic count necessary condition (1), which is stronger than the earlier weighted/unweighted target-summability grid criteria in that no rank summability hypothesis is imposed: the assumed global/log-height count itself forces (R) directly.

## 5. Scope and comparison

The two-dimensional grid forces failure of every O(t²/(log t)^(1+ε)) bound under the directed hypothesis of finitely many individual unbounded-contact primes, and does not assume reciprocal target-order summability. In particular any expected sparse Wieferich distribution would contradict finite U for each given fixed shift. But the actual global Wieferich count is nowhere near bounded by (2) unconditionally; Known density results do not supply this hypothesis. Thus no unconditional resolution of arbitrary fixed shift is claimed, and recurrent bad rows differ from fixed-shift squarefree infinitude. 



## 6. Iterated-log endpoint sharpening
For any fixed integer j≥1 and ε>0, the same theorem rules out N(t)=O(t²/L_j(t)), where
 L_j(t)=log t·log_2 t···log_{j−1}t·(log_j t)^(1+ε)
(with the preceding product empty for j=1; restrict to sufficiently large t so all logs positive). Indeed the pointwise d≫t_p² and partial summation give Σ1/d<∞ because ∫^∞ dt/(t L_j(t)) converges (successive log substitutions). For T^(-1/4)≤λ≤1, L_j(λ T) is comparable to L_j(T), uniformly as T grows: the first log is at least (3/4)log T and subsequent log ratios tend to 1. Thus the long and medium band estimates simply become O(T² loglogT/L_j(T)), which is o(T²/logT) because L_j(T)/(log T·loglog T)→∞ for each j≥1. Few-line estimates use only the weaker count O(t²), and short many lines use Σ1/d; neither changes. Therefore the corollary's global W_a bound may be replaced by O((log X)²/L_j(log X)) for any fixed j, still yielding infinitely many distinct unbounded contact primes of every fixed dyadic shift. This is a minor endpoint refinement of the same proof, not an additional unproved distribution input.
