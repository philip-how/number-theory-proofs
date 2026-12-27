# Quantitative native rigidity for slowly moving CM cores

AI-assisted research, 27 December 2026. This quantifies the [fixed CM-core native signed-profile theorem](native-fixed-CM-core-cyclotomic-rigidity.md), allowing the nonabelian part of the field to vary with the primitive rank. The whole cyclotomic conductor remains unrestricted. The result is about necessary field complexity for actual principalizations, not rational squarefreeness.

## 1. Statement

For each N≥3 let F=F_N be a finite **Galois CM field** over Q, A=F∩Q^ab its maximal abelian subfield, D=[F:Q], a=[A:Q], r=[F:A], Δ=|disc(F)|≥1. The non-Galois case may use the normal closure (with these parameters for the closure). Let K=Q(ζ_N) and use all the native prime, weight, and fixed-limb notation of the fixed-core theorem.

For each fixed ε>0, the fixed-core norm lemma and native signed-profile theorem continue to hold uniformly, for N sufficiently large, for any varying data satisfying
```
  1 ≤ k,
  2 k log 9 + (4r+1/r) log Δ + 20 r log(2r)
      ≤ (1−ε) log log N.                                    (1)
```
The scalar in the norm lemma is a unit at all primes outside rational prime divisors of an integer depending on F, bounded by r^(2D) Δ^D. In particular this integer is < N for sufficiently large N under (1), so every native p of exact order N for 2 avoids its support. No conductor bound on the cyclotomic extension E⊂F Q^ab containing K is needed.

Two convenient consequences:

* If r log(2r Δ)=o(log log N), the threshold in k is still (1−ε) log log N/(2 log 9), with any fixed ε>0 after harmlessly shortening the margin in (1). Thus F need not be fixed and its degree can grow. For instance log Δ=o(sqrt(log log N)) suffices, since D≪log(2Δ) by the classical Minkowski discriminant bound.
* For bounded r≤r_0, individual actual native square owners cannot principalize in any abelian enlargement of these CM cores having Δ≤(log N)^λ with fixed λ<1/(4r_0+1/r_0), uniformly as N grows. More generally (1) gives a tradeoff between that discriminant size and the permitted normalized profile width. For a core of degree bounded by D_0 this applies with r_0=D_0. If F is abelian, the original fully absolute theorem of course needs no Δ bound.

## 2. Small integral vectors and a relative trace denominator

Use the archimedean house norm on F, and its integral lattice O_F in the real embedding space R^{r_1}×C^{r_2} (here r_1=0, r_2=D/2, but the calculation works for any number field). The unit body for this norm is the product of r_1 intervals [−1,1] and r_2 complex unit disks, of volume 2^{r_1} π^{r_2}. The covolume of the integer lattice is 2^{−r_2}√Δ. Every nonzero algebraic integer has house at least 1 by its nonzero integer norm. Thus all successive minima are at least 1, and Minkowski's second theorem gives
```
  λ_D ≤ ∏_(j=1)^D λ_j
       ≤ 2^D (2^(−r_2) √Δ)/(2^r_1 π^r_2)
       = (2/π)^r_2 √Δ ≤ √Δ.
```
In particular there are D Q-linearly independent algebraic integers of house ≤H=√Δ. No integral basis estimate is needed: these elements span F over Q, so a subset of r of them, denoted e_1,...,e_r, is a basis over A.

The matrix T=(Tr_(F/A)(e_i e_j)) is nonsingular by separability; its entries are in O_A and have house ≤r H². Put d=det T∈O_A\{0}, C=r! r^r. Then house(d)≤C H^(2r). If e_j^* are the trace-dual basis, the adjugate formula gives
```
 house(d e_j^*) ≤ r (r−1)! (r H²)^(r−1) H
                 ≤ C H^(2r−1);
 d e_j^* ∈ O_F.
```
Use d itself as the denominator, rather than the much larger positive rational norm as denominator in the Loxton representation. Its rational bad-prime support is contained in
```
  B_F = |Norm_(A/Q) d| ≤ C^a H^(2ra)
       ≤ r^(2D) Δ^D.                                        (2)
```
All coefficients e_i/d are integral at primes away from B_F. When r=1 we can take e_1=1, but the general bound is enough.

Choose a finite cyclotomic M_0 containing A with E⊂F M_0. The intersection F∩M_0=A and linear disjointness over A imply
```
 q = Σ_(j=1)^r (e_j/d) a_j,
 a_j=Tr_(F M_0/M_0)(d e_j^* q)∈O_(M_0).
```
Since F M_0 is CM, any E containing K is CM (conjugation is central in the normal compositum). The norm identity q bar q=β bar β therefore implies house(q)=house(β)≤3^k. By the preceding estimate, every a_j has house ≤r C H^(2r−1) 3^k ≤r C Δ^r 3^k.

For fixed η>0, ordinary [Loxton](https://doi.org/10.4064/aa-22-1-69-85) gives representations of the a_j as sums of roots of unity, so
```
 q=Σ_(i=1)^S c_i ξ_i,   c_i∈{e_j/d},
 S ≤ B_η r (r C Δ^r 3^k)^(2(1+η)).
```
Here B_η is independent of all the fields. In particular
```
 log S ≤ (1+η) k log 9 + 2(1+η)r log Δ
          + (4(1+η)r+2(1+η)+1)log(2r) + O_η(1).             (3)
```
For S=0 the norm identity with β nonzero would be impossible. We used C≤r^(2r).

## 3. Bound the coordinate expansions and the Mann torsion

Let J be the conductor of the abelian field A (J=1 if A=Q). The conductor–discriminant formula, taking the lcm of the associated character conductors, gives J≤|disc(A)|. The absolute/relative discriminant identity gives |disc(A)|^r≤Δ. Thus
```
 J ≤ Δ^(1/r).                                               (4)
```
For each c_i bar c_j in the fixed coefficient set and for 1, expand in the A-basis e_1,...,e_r. Each coefficient in A⊂Q(ζ_J) can be expressed as a rational linear combination of at most φ(J)≤J powers ζ_J^b (for J=1 use the single rational coefficient). Neither denominators nor arbitrarily large rational coefficients affect Mann's relation bound. The total length of the rational-coordinate vanishing lists in the fixed-core proof is at most
```
 L ≤ r J (S² + ∏_(σ)(2k_σ+1)) ≤ r J(S²+3^k).
```
The new core may vary, but this is an explicit bound, not an implicit F-dependent constant. With (3), enlarging an absolute constant and taking 0<η≤1/8, we obtain
```
 log L ≤ 2(1+η) k log 9 + (4(1+η)r+1/r) log Δ
          + 20(1+η) r log(2r) + O_η(1).                      (5)
```
For clarity, the coefficient of log(2r) from twice (3) plus the outside r is at most 8(1+η)r + 4(1+η)+3, which is ≤20(1+η)r for r≥1. The upper estimate from S in (3), squared, dominates 3^k for k≥1. A factor 2 in the sum is absorbed in O_η(1).

Now use exactly the coordinate Mann lift of the fixed-core proof: generators for all ξ_i, active σ(ζ_N), and w for ζ_J; impose R(v−v_0) for every minimal rational zero sum and R J w=0, where R is the product of primes ≤L. The unscaled rows have norms ≤C_0(J+k+1) for an absolute C_0, since all w-exponents lie between 0 and J−1 and the active binomial exponents have total absolute coefficient ≤2k. Smith normal form/Hadamard and Chebyshev yield
```
 log exp(T_tors) ≤ O(L) + (S+k+1) log(C_0(J+k+1)).             (6)
```
Both constants here are absolute. By (1), choose fixed η>0 small enough that (1+η)(1−ε)<1−ε/2, for instance η<ε/4 in addition to η≤1/8. Then the right side of (5) is ≤(1−ε/2) log log N+O_η(1). Hence L=o(log N). The explicit upper bound for S in (3), squared, also satisfies the same logarithmic inequality up to the additive constant, so S≪(log N)^(1/2−ε/4); and log J≤log Δ=O(log log N), k=O(log log N). The second term in (6) is o(log N) as well. In particular exp(T_tors)<N for all sufficiently large N, uniformly in the data fulfilling (1). Every active anchor σ(ζ_N) has exact order N under actual evaluation, so it has nonzero free-lattice image.

## 4. Specialization and native primes

The remaining torsion specialization and Laurent UFD argument of the fixed-core proof is uniform: coefficient field F times a cyclotomic field is CM; the binomial factors are either full anchors or the two universal limbs, because a real pure radical of 2 of exponent denominator >2 cannot lie in a CM field. The Laurent polynomial lifting identity has dQ integral (d now an A-element in the coefficient field). The target is primitive at every prime, so the scalar u in Q has v_P(u)+v_P(bar u)=0 and v_P(u)≥−v_P(d). At primes away from B_F the two terms are nonnegative, hence zero. This uses the rational norm (2) only to guarantee the scalar is locally a unit, not to enlarge the earlier coefficient representation.

To show B_F<N uniformly, recall the classical Minkowski lower bound on the absolute discriminant
```
 √Δ ≥ (π/4)^r_2 D^D / D!.
```
By Stirling this gives D=O(log(2Δ)), with an absolute implied constant (the finitely many low degrees can be absorbed). From (1), log Δ=O(log log N) and r≤D. Formula (2) therefore gives log B_F≤2D log(2r)+D log Δ=O((log log N)^2)=o(log N). Thus every actual native p≡1 mod N satisfies p>N>B_F and the scalar is a unit there. The original fixed-core valuation comparison and descent from the two universal limbs now prove the integer, constant normalized profile on each fixed K-limb, with exactly the same signed width k.

If P has native depth h≥2 and becomes principal in E, its single positive class profile has k=1 but 1/h is not integral. This contradicts the quantitative profile whenever (1) holds with k=1. Mixed-support ordinary owners are also excluded by comparison to an omitted prime. The packing bounds for actual class images continue to hold with their width budgets replaced by (1), since every prohibited equality is a signed relation of that width.

The field-complexity threshold is necessary, not sufficient. It does not preclude an actual square owner in the integers or principalization in a larger moving nonabelian CM core.

## 5. Sharpened range at every rank via Conway–Jones

The same proof actually works with the stronger hypothesis
```
  k log 9 + (2r+1/(2r)) log Δ + 10 r log(2r)
     ≤ (1−ε) log log N.                                    (7)
```
This doubles the main logarithmic budget in (1), uniformly at arbitrary ranks. In particular the bounded-r discriminant threshold becomes λ<1/(2r_0+1/(2r_0)), and the fixed-core sparse range becomes k≤(1−ε) log log N/log 9, after shortening the margin to absorb fixed constants.

Use the [Conway–Jones torsion upgrade](native-CJ-torsion-budget.md) in §3 instead of the global primorial multiplier. In detail, take R to be the least common multiple of the reduced exponents of the actual minimal rational zero-sum sublists. By Conway–Jones, *Trigonometric diophantine equations*, Acta Arith. 30 (1976), Theorems 1 and 5, R is squarefree and Σ_(p|R)(p−2)≤L; grouping identical roots first handles repeated terms. Splitting the primes at sqrt(L log(2+L)), using Chebyshev below that point and log p/(p−2) decreasing above it, gives log R≪sqrt(L log(2+L)). The unscaled relation matrix and its row norms are unchanged, including the row Jw. Thus (6) improves to
```
 log exp(T_tors) ≪ sqrt(L log(2+L))
                   +(S+k+1) log(C_0(J+k+1)).               (8)
```
By (5), under (7) we have log L≤2(1+η)(1−ε) log log N+O_η(1). Choose η with (1+η)(1−ε)<1−ε/2. Then the first term in (8) is o(log N). The explicit bound (3) gives S≪(log N)^{1−ε/2}; since log J=O(log log N), the second term is o(log N) too. Section 4 is unchanged: in particular log B_F=O((log log N)^2). All anchors consequently have nonzero free image, and the same profile and scalar-unit conclusions follow.

A second improvement uses the powerful part U=N/rad(N). If U tends to infinity, the profile holds uniformly under
```
  k log 9 + 2r log Δ + 10r log(2r)
    ≤ (1−ε) log log U.                                     (9)
```
Indeed the scaled matrix has torsion exponent R times its largest unscaled nonzero Smith invariant d_max (or torsion exponent 1 in rank zero). If an anchor were torsion, N would divide R d_max, hence U divides d_max by the squarefreeness of R. Hadamard gives log d_max≤(S+k+1)log(C_0(J+k+1)). Formula (3) together with (9) gives S≪(log U)^{1−ε/2}, and log J,k=O(log log U). The upper bound is therefore o(log U), contradiction. The required bad-prime estimate again follows since U≤N. This version dispenses with the length budget for coefficient-coordinate expansions. At bounded relative rank the discriminant allowance is λ<1/(2r_0) relative to log U, with nonzero margin for k. Both improvements are still structural necessary conditions on principalization, not exclusions of actual rational square divisors.

### Direct algebraic-coefficient improvement (no conductor-coordinate loss)

The Dvornicich–Zannier form of the torsion budget in the companion note allows the still stronger sufficient condition
```
  k log 9 + 2r log Δ + 10r log(2r)
     ≤ (1−ε) log log N.                                    (10)
```
This is (9) with N rather than its powerful part, for arbitrary ranks. In particular the bounded-r threshold is now λ<1/(2r_0) relative to log N.

Write a=[A:Q]. Partition the original norm-identity list directly into minimal zero sums with coefficients in F, before rational-coordinate expansion. Dvornicich–Zannier's rank bound and reduced-exponent bound give a common multiplier R with R/rad(R)|2a and log R≪a+sqrt(a L' log(2+a L')), where L'≤S²+3^k. This is proved explicitly in the [companion torsion note](native-CJ-torsion-budget.md), §5. There is no extra coefficient root generator w, so the unscaled matrix has at most S+k generators and row norms ≤4+2k. Consequently
```
 log exp(T_tors) ≪ a+sqrt(a (S²+3^k) log(2+a(S²+3^k)))
                    +(S+k)log(4+2k).
```
As before a≤D=O(log(2Δ))=O(log log N), while (3) and (10) imply S≪(log N)^{1−ε/2}; the latter upper bound also dominates 3^{k/2}. The displayed right side is o(log N) uniformly. Torsion specialization over F composed with the finite cyclotomic specialization field annihilates precisely those minimal sublists because their actual coefficients in F are preserved. No other step uses the coefficient-coordinate expansion. The same scalar-unit and native valuation analysis applies. This removes the 1/(2r) discriminant cost of (7) without any restriction on the abelian conductor.
