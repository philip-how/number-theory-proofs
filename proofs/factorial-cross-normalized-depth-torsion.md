# Simultaneous cross-normalized p-log torsion of an actual factorial square owner

AI-assisted research, 27 December 2026. This unconditional result detects the depth-two case through several *different actual normalized factorial fields*, unlike the anti-regulator of the original canonical field which has index one at both depths one and two. It is not a prohibition of a square owner.

## 1. Three cross-normalizations

Fix a positive integer c and s∈{+1,−1}. Let n be sufficiently large, F=n!/c, S=F+s, and suppose an exterior prime p>n has exact depth h=v_p(S)≥1. This equals the raw depth in n!+s c since p∤c. All fixed rational denominators below are p-units, and the positive numbers
```
       F_t=F/t,       t∈T={2,4,4/3},
```
are even integral for all sufficiently large n. Define the real quadratic fields and integral norm-one units
```
       K_t=Q(√(F_t(F_t+s))),
       ε_t=(√F_t+√(F_t+s))²
           =2F_t+s+2√(F_t(F_t+s)).
```
The radicands are positive. The fields are nontrivial for large n: write F_t=d_t A_t² and F_t+s=e_t B_t² with positive squarefree d_t,e_t. Their coprimality follows from the difference s. Every prime in (n/2,n], except the finitely many dividing the numerator or denominator of c t, occurs once in F_t. Thus d_t>1 and D_t=d_t e_t>1. By the prime number theorem,
```
       log D_t ≥ log d_t ≥ (1/2+o(1))n.
```
This argument does not assume that F_t+s is nonsquare. The displayed ε_t is a quadratic algebraic integer of norm one, as its two conjugate values are 2F_t+s±2√(F_t(F_t+s)) with product one.

Since p|F+s, modulo p we have F≡−s and hence F_t≡−s/t, F_t+s≡s(1−1/t). For each listed t≠1 both residues are nonzero for large p. Thus p is unramified in K_t.

## 2. Exact depth h in every other field

The trace of the displayed unit satisfies the exact identity
```
        ε_t+ε_t^(-1) = 4F/t+2s
                     = (4/t) S + b_t,
        b_t=s(2−4/t).
```
For t=2,4,4/3 respectively the numbers b_t are 0,s,−s. Put P_t(X)=X²−b_t X+1. The polynomial P_t is the cyclotomic polynomial Φ_{r_t}, where r_t=4 if b_t=0, r_t=6 if b_t=1 and r_t=3 if b_t=−1. We have the exact identity
```
        Φ_{r_t}(ε_t)=(4/t) S ε_t.                         (1)
```
At every prime of K_t over p, use the p-adic valuation normalized by v_p(p)=1. The coefficient 4/t and the unit ε_t have valuation zero, so (1) has valuation exactly h. Since r_t∈{3,4,6} and p≥5, the polynomial X^{r_t}−1 is separable mod p. All its cyclotomic factors have pairwise disjoint root sets in residue-field extensions, and a root of Φ_{r_t} has exact order r_t. Thus ε_t has exact residue order r_t and all complementary factors of X^{r_t}−1 are p-units at ε_t. Consequently
```
        v_p(ε_t^{r_t}−1)=h
        v_p(log_p ε_t)=h.                                (2)
```
For the latter equality use log_p ε_t=r_t^(−1)log_p(ε_t^{r_t}); r_t is a p-unit and the first term of the logarithm series dominates because h≥1>1/(p−1). The equality holds at every p-adic component, split or inert.

It is important that (2) also describes the local logarithm of a *fundamental* unit up to multiplication by a p-adic unit. This remains true even in the exceptional case that some F_t+s is a square. Let η_t>1 be the least positive norm-one unit in the maximal quadratic order of K_t. Write ε_t=η_t^{k_t}. The integral-coordinate expression for η_t gives η_t−η_t^(-1)=u_t√D_t with a positive integer u_t. Consequently log η_t≥(1/2)log D_t≫n, while log ε_t=O(n log n). Hence k_t=O(log n), uniformly over our three fixed t. The generator θ_t>1 of the full unit group modulo signs is either η_t or has square η_t. Thus ε_t=θ_t^{k'_t} for some k'_t≤2k_t=O(log n)<p. This exponent is a p-unit. Whether or not a norm-minus-one unit exists, the closed local logarithmic image of the entire global unit group of K_t is therefore exactly Z_p log_p ε_t. For nonsquare F_t+s one can alternatively use the stronger [primitive factorial Pell theorem](factorial-valuation-residue-mass-primitive-pell.md); the index bound just proved avoids any square exception here.

As K_t is unramified at p, the logarithmic anti lattice of the product of its local principal-unit groups at p is p times the trace-zero integral lattice, of rank one over Z_p, with its primitive elements of normalized valuation one in each component. In the split case it is pZ_p(1,−1); in the inert case it is p√D_t Z_p since p is odd and does not divide D_t. The logarithm of ε_t is anti as its conjugate is ε_t^(-1). Hence by (2) the exact anti regulator index is
```
                         p^(h−1).                         (3)
```
In particular an ordinary depth-one owner gives the minimal index, while a depth-two owner gives the nontrivial index p. This is sharper at depth two than the index p^floor((h−1)/2) in the original canonical field Q(√(F(F+s))).

By the classical ray class exact sequence, equivalently the argument in the local appendix of the previous Pell note, the anti part of the maximal abelian pro-p Galois group over K_t unramified outside p fits into
```
  0 → Z/p^(h−1)Z → G(K_t,p)^− → Cl(K_t)(p) → 0.          (4)
```
The global class group term is anti because conjugation acts as inversion; no restriction on its size is imposed. The injected local cyclic group already forces an element of order p when h≥2, irrespective of that class group. The plus part is the rank-one cyclotomic Z_p group.

## 3. Independence of the three fields

The rational squareclass defining K_t is [1+s t/F]. They are independent for all sufficiently large F. Here is a finite elementary argument which also handles the fixed rational multiplier t=4/3.

For any nonempty subset U⊂T put k=|U| and
```
       Q_U(Z)=∏_(t∈U)(1+s t Z).
```
It is a rational polynomial with distinct simple roots and positive constant term one, so is not a square polynomial. Let H_U(Z) be the analytic square root with H_U(0)=1. Its Taylor coefficients are rational (use the binomial series) and infinitely many are nonzero: otherwise H_U would be a polynomial whose square is Q_U. Choose a fixed integer a≥ceil(k/2) such that the coefficient at degree a+1 is nonzero.

Suppose Q_U(1/F) were a rational square for arbitrarily large positive integral F. Its positive rational square root would equal H_U(1/F) for large F. Fix an integer M clearing the denominators of all t. The denominator of Q_U(1/F) divides (M F)^k, so the denominator of its rational square root divides (M F)^ceil(k/2), by primewise valuations. For either r=a or r=a+1, a fixed integer times F^r clears the denominators both of this rational square root and of the Taylor truncation of H_U(1/F) through degree r. Their difference is O_U(F^(−r−1)) by analyticity near zero. After clearing denominators it is an integer of magnitude O_U(F^(−1)), so must be zero for all large such F. The two truncations would both equal the same rational square root, contradicting the nonzero intervening coefficient times F^(−a−1).

There are only finitely many U, so all three squareclasses are independent for sufficiently large F. Thus their compositum
```
                  L = K_2 K_4 K_(4/3)
```
is totally real, abelian and Galois of degree 8 over Q, and the three quadratic characters χ_t of Gal(L/Q) are distinct and independent. The prime p is unramified in L by the preceding unramified assertions.

## 4. Three independent torsion characters in one actual compositum

Let G(L,p)=lim_k Cl_{∏_(𝔭|p)𝔭^k}(L)(p), the maximal abelian pro-p class-field group unramified outside p. Use ordinary ray class groups; real-place ramification cannot contribute to the odd-p part. The exact ray sequence at finite level, taking p-primary inverse limits and using the local logarithm, gives
```
   0 → Λ / (closed log global-unit image) → G(L,p)
                                      → Cl(L)(p) → 0,
   Λ = p (O_L ⊗ Z_p).                                    (5)
```
All local fields are unramified at p, so logarithm is an isomorphism from the product of principal units onto Λ. The finite prime-to-p residue-unit factors disappear in the inverse limit of p-primary components. As usual, the kernel is the closure of the global-unit image by the finite exact sequences and compactness. This is the same exact-sequence construction as in §2, in the compositum.

Every character of Gal(L/Q) takes values ±1. Its idempotent in the Z_p group ring exists because p∤8. Applying the orthogonal idempotent for χ_t to (5) preserves exactness. That projection on Λ is exactly the anti lattice of K_t, under its natural embedding into L⊗Q_p. Indeed averaging over the four-element subgroup H_t=Gal(L/K_t) projects integrally onto its invariant sublattice, which equals p(O_(K_t)⊗Z_p) by fixed-field descent of integral elements. Projecting on the minus character of the residual two-element quotient gives the asserted anti lattice.

The same projection of the closed global-unit logarithmic image is exactly the local logarithmic image of the units of K_t in that anti lattice. For a global unit u of L, averaging over H_t gives (1/4)log Norm_(L/K_t)u, and this norm is a global unit in K_t. The factor 1/4 is a p-unit. Taking the minus projection does not change the resulting unit lattice since the trace of every global-unit logarithm of a quadratic field is zero (the rational norm is ±1). Conversely a unit of K_t is itself a unit of L and is fixed by the averaging projector; its logarithm lies in the minus part. These inclusions also hold after taking closures, since the projections are continuous and all relevant projected subgroups are compact. Thus equality holds, without invoking a general Leopoldt statement for a larger nonabelian field.

By (3), in each of the three χ_t components, the local kernel in (5) has exact order p^(h−1) and is cyclic. In particular
```
     (Z/p^(h−1)Z)^3  ↪  G(L,p)
```
with the three cyclic factors supported in three distinct quadratic-character eigenspaces. They are independent because the idempotents are orthogonal. Each component has exact sequence
```
  0 → Z/p^(h−1)Z → G(L,p)_(χ_t) → Cl(L)(p)_(χ_t) → 0.
```
The finite class group contributions need not split from these local factors.

This gives a simultaneous depth detector: an actual square owner h≥2 forces genuine p-torsion from the logarithmic regulator in three independent real quadratic characters of a compositum built entirely from three other normalized factorial shifts. At ordinary depth one these particular local indices are all one. The three choices arise from the three rational traces 0,+1,−1 of nontrivial root-of-unity reductions away from the ramified traces ±2.

## 5. Scope

No claim is made that these moving quadratic fields are p-rational for all exterior p, nor that their simultaneous p-adic logarithmic congruences are impossible. The torsion detected here is a precise necessary consequence of the actual owner, and does not by itself exclude it. It differs from a statement about the original canonical squareclass, which cannot distinguish removal of a square p². The present fields involve F+t s with t distinct from one, so each is unramified at the selected p and its global unit log detects the full depth h. No squarefree cofactor hypothesis and no abc or effective Ridout input is used.

## 6. Every higher cyclotomic trace: exact local depth and a relative-unit Leopoldt disjunction

For completeness the same depth transfer works for every fixed integer r≥3, in a larger totally real base. The following is an unconditional alternative: either a relative Leopoldt kernel occurs, or an anti class-field torsion element of the stated exact order occurs. We do not assume Leopoldt for the larger moving fields.

Let ζ be a fixed primitive r-th root of unity, b=ζ+ζ^(-1), and let A_r=Q(b) be its maximal real cyclotomic subfield. Put
```
       t = 4s/(2s−b),       F_t = F/t = F(2s−b)/(4s).
```
These quantities are well-defined since no conjugate of b equals ±2 for r≥3. All conjugates of t are positive. Since F is divisible by 4 for large n, F_t is an algebraic integer in A_r. For all sufficiently large n its conjugates and those of F_t+s are positive, uniformly over the fixed finite set of embeddings. Define
```
       E_r = A_r(√(F_t(F_t+s))),
       ε = 2F_t+s+2√(F_t(F_t+s)) ∈ O_(E_r)^×.
```
The unit is totally positive and has relative norm one (the two values have product s²=1). The field E_r/A_r is a totally real quadratic extension for all large n. In fact exclude the finitely many rational primes dividing c, ramifying in A_r, or at which the fixed nonzero element 1/t is not a unit. For every remaining rational prime q∈(n/2,n], and every prime 𝔮 of A_r above q, we have v_𝔮(F_t)=1 and v_𝔮(F_t+s)=0. Thus the radicand has odd valuation and all these 𝔮 ramify in the quadratic extension. Its nontrivial automorphism is denoted τ and sends ε to ε^(-1).

At an actual p>n of depth h=v_p(S), for large n all fixed constants are p-units (include t−1, which is nonzero, and r in the finite exclusions). The radicand is a p-adic unit because F_t≡−s/t and F_t+s≡s(1−1/t); as in the rational case, p is unramified in E_r over Q. The exact trace identity is
```
          ε+ε^(-1) = 4F/t+2s = b+(4/t)S,
          ε²−bε+1 = (4/t) S ε.                             (6)
```
The left polynomial has roots ζ,ζ^(-1) in the full cyclotomic field. Their reductions at p are distinct (p∤r) and retain order r. Extend the local residue fields if necessary. At every prime above p the reduction of ε is one of those two roots, and all complementary factors of X^r−1 are units there by separability. Equation (6) therefore proves v_p(ε^r−1)=h and
```
                         v_p(log_p ε)=h                    (7)
```
with v_p(p)=1 in every component. Again use division by the p-unit r in taking the logarithm.

### Relative primitivity at the actual p

Although we no longer claim that ε generates a rank-one global unit group (the relative rank can exceed one), it is **not divisible by p in the global unit group modulo roots of unity**, for all sufficiently large n with p>n. This follows from a relative discriminant height argument, without Leopoldt.

The relative discriminant ideal of E_r/A_r is divisible by every prime 𝔮 of A_r over the rational primes q∈(n/2,n] just considered. Since those q are unramified in A_r and the excluded fixed set does not grow, the prime number theorem gives
```
  log Norm_(A_r/Q) Δ(E_r/A_r)
                ≥ [A_r:Q] (1/2+o(1)) n.                  (8)
```
Suppose ε=u^p for a global unit u of E_r. The same case covers divisibility modulo roots of unity, since E_r is totally real, its roots of unity are ±1, and p is odd so a sign can be absorbed in u. The unit u cannot belong to A_r, because ε is not in A_r (its radical coefficient is nonzero). Its monogenic relative order O_(A_r)[u] has discriminant generated by the nonzero element (u−τu)², divisible as an ideal by the relative field discriminant. Therefore
```
  log Norm Δ(E_r/A_r)
                ≤ log |Norm_(A_r/Q)((u−τu)²)|.
```
For each real embedding σ of A_r, let u_1,u_2 denote the two images above it. The bound |u_1−u_2|≤2 max(|u_1|,|u_2|) yields
```
  log |Norm((u−τu)²)|
     ≤ 2[A_r:Q] log 2 + 2[E_r:Q] h_abs(u),                (9)
```
where h_abs denotes absolute logarithmic Weil height; all finite contributions vanish since u is an algebraic unit. Every conjugate of ε or its inverse in the displayed radical formula has absolute value at most O_r(F+1), so h_abs(ε)=O_r(log F)=O_r(n log n). The assumed p-th power gives h_abs(u)=h_abs(ε)/p=O_r(log n). This contradicts (8)-(9) for all sufficiently large n. In particular the class of ε modulo p in the global unit group modulo torsion is nonzero. It lies in the relative norm-one subgroup.

### The honest torsion alternative

Let U be the global units of E_r modulo roots of unity, and M=U⊗Z_p. The involution τ yields the integral minus eigensummand M^− (p odd). At all places over p the extension E_r/Q is unramified, so the local principal-unit logarithm lattice is Λ=p(O_(E_r)⊗Z_p). Write Λ^− for its minus eigensummand. The logarithm defines a continuous map
```
                           M^− → Λ^−.
```
The unit ε has norm one, hence defines an element of M^−, primitive modulo p by the preceding argument. Its local log belongs to p^(h−1)Λ^− by (7).

If the relative logarithm map has nonzero kernel, Leopoldt's conjecture for E_r at p fails. Otherwise the map is injective; denote its compact image by C^−. The class of
```
                   (log_p ε)/p^(h−1)   in Λ^−/C^−
```
has exact additive order p^(h−1) for h≥2. Indeed multiplying by p^(h−1) places it in C^−, while if a smaller power placed it there, injectivity would imply that ε is divisible by p in the free Z_p-module M^−, a contradiction. The inverse-limit ray class exact sequence for E_r, as used in §4, injects Λ modulo the closed global logarithmic image into the maximal abelian pro-p group unramified outside p. Applying the integral minus projection gives the same injection on Λ^−/C^−, because the projection of the logarithmic image equals the image of M^− by equivariance. Hence the latter group has a minus torsion element of that exact order.

This proves the alternative without assuming Leopoldt. When A_r=Q (r=3,4,6), the relative rank-one log map is injective and it recovers the three unconditional rational-normalization results above. For larger r, no general Leopoldt assertion for E_r is asserted. For a fixed finite list of distinct odd prime r≥5 these E_r are pairwise distinct (their degrees over Q are r−1), and each has the stated necessary alternative for the same actual factorial square owner and all sufficiently large n. We do not claim independent character torsion in their common nonabelian compositum. The higher-trace calculation does not exclude a singleton p²: simultaneous torsion in these moving fields, or a failure of a relative logarithm map, is not contradicted by any result used here.


### Uniformity for two-power traces

There is a useful uniform refinement of §6 when r=2^k with k≥2. In the **positive** sign, the sufficiently-large-n threshold can be chosen depending only on c, simultaneously for every k≥2. In the **negative** sign the same uniform assertion holds for every such r with r²≤F. Consequently a single actual positive-shift square owner forces the stated torsion-or-relative-Leopoldt-defect alternative in infinitely many distinct field degrees, not just in any fixed finite menu of degrees.

Here are the uniform checks. The real cyclotomic field A_r is unramified at every odd rational prime. The two elements 2−b=(1−ζ)(1−ζ^(-1)) and 2+b=(1+ζ)(1+ζ^(-1)) have rational norm 2 from A_r: the corresponding norm of each 1±ζ from Q(ζ) has absolute value 2, since Φ_(2^k)(1)=2 and −ζ is again primitive of order 2^k. Taking the norm of the displayed products in Q(ζ), and then using its quadratic degree over A_r, gives the claimed norm 2 (the elements are totally positive). Thus t, 1/t and t−1=(2s+b)/(2s−b) are units at all places over odd primes, uniformly in k.

At an embedding taking ζ to ζ^a, with a odd, F_t equals F sin²(π a/r) in the positive sign and F cos²(π a/r) in the negative sign. Both range strictly between zero and F. Their minimum is F sin²(π/r): in the negative case the closest primitive exponents to r/2 are r/2±1, since r/2 is even. As sin(π/r)≥2/r, there is no lower-size condition on F_t needed in the positive case, and r²≤F in the negative case gives F_t≥4>1. Thus every conjugate of F_t+s is positive in the stated ranges. Integrality still uses only 4|F. The trace of ε at every embedding is 4F_t+2s>2 and at most 4F+2, so h_abs(ε)≤log(4F+3) uniformly in k.

For all primes q∈(n/2,n] outside the fixed prime support of c, we have q odd once n is large, A_r unramified at q and 1/t a unit at all its q-primes. Hence F_t(F_t+s) has valuation exactly one there. The same discriminant lower bound (8) is valid uniformly in k, with error controlled by the ordinary prime number theorem and the fixed finite exclusion only:
```
 log Norm Δ(E_r/A_r) ≥ [A_r:Q](1/2+o(1)) n.
```
In particular E_r remains a genuine quadratic extension for every k in the asserted range. If ε=u^p modulo roots of unity, the height argument (9) now gives an upper bound
```
 log Norm Δ(E_r/A_r)
       ≤ [A_r:Q](2 log 2 + 4 log(4F+3)/p)
       = [A_r:Q] O(log n),
```
with a uniform constant because p>n. Comparing after division by [A_r:Q] proves p-primitivity for all these k at once.

Finally p>n is odd, hence prime to r=2^k and unramified in A_r. Both p-adic factors of the radicand are units by the uniform local-unit check above. The cyclotomic trace polynomial has distinct root reductions ζ,ζ^(-1) of exact order r, even when r exceeds p, because reduction of prime-to-p roots of unity is injective. Equation (6) and separability of X^r−1 give exact log depth h, just as before. The relative log-map injection argument is entirely algebraic and applies separately in each finite E_r.

Since [E_r:Q]=2[A_r:Q]=2^(k−1) for all these k, the field degrees are distinct and grow without bound in the positive case for a fixed actual owner p at a sufficiently large n. This conclusion is an alternative for each individual field: relative logarithm defect or an anti torsion element of exact order p^(h−1) when h≥2. It makes no assertion of independence between different fields or of which alternative occurs. In particular it does not prove that an actual square divisor cannot occur.
