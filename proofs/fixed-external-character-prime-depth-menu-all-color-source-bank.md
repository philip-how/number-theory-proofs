# Fixed external characters force finite prime-depth avoidance menus in actual dyadic +1 sources, all colors

1 January 2027. AI-assisted proof note. This is an unconditional own-depth supply theorem independent of whether the central row is squarefree or has an owner. It is complementary to the preceding owner-relative character sieve; it imposes no height/coindex condition on an actual central owner, but the character is relative to a fixed external auxiliary prime, not to that owner.

For every finite nonempty set L of rational primes ℓ, there are a fixed odd integer D≥1, fixed distinct auxiliary primes Q_ℓ, characters χ_ℓ on F_{Q_ℓ}^* of exact order ℓ, and for each binary color s a residue a_s modulo 2D coprime to 2D, such that for EVERY positive odd a≡a_s mod 2D,
    χ_ℓ((2^(2^s a)+1)/(2^(2^s)+1)) ≠1       for all ℓ∈L.            (1)
The quotient is integral and a Q_ℓ-unit. The residue a_s depends on s only through a finite periodic cycle.

In particular if a is a sufficiently large prime in that progression, not itself of pure-dyadic order to base 2, then for EACH ℓ there is an actual rational prime q of exact order 2^(s+1)a dividing 2^(2^s a)+1, with own first native depth w_q=v_q(2^{ord_q(2)}−1) satisfying ℓ∤w_q and χ_ℓ(q)≠1. The selected q may differ by ℓ. Uniformly in all s the set of exceptional prime a of pure-dyadic order has relative density zero.

More strongly, for any central n=2^s m with m odd and tending to infinity, in full-scale offsets H=m/4 and neighbors j=2^s(m+t), H<t≤2H, there are ≫_L m^θ distinct actual fresh q for EACH ℓ, with ord_q(2)=2^(s+3)d' and odd d'≥m^θ, whose own first native depth w_q is prime to ℓ and χ_ℓ(q)≠1. These are fresh from both central N_n=2^n+1 and M_n=2^n−1. The implied constants and positive θ depend only on the prescribed finite menu, not the color or any central owner. For ℓ=2 this gives genuine odd native depths. If all repeated own depths in the selected rows are even, the extracted q are ordinary; otherwise odd higher depths remain possible. No squarefree-infinitude or isolated-owner exclusion is established.

## 1. Construction of fixed independent auxiliary detectors

We need auxiliary Q_ℓ with odd d_ℓ=ord_{Q_ℓ}(2)>1, pairwise coprime across the menu, such that ℓ|Q_ℓ−1 and an order-ℓ character has χ_ℓ(3)≠χ_ℓ(5). If ℓ=2 occurs, choose it first: Q_2=31, d_2=5; the Legendre symbol gives χ_2(3)=−1, χ_2(5)=1 (direct square list mod31), and ord_31(2)=5.

Suppose now ℓ is odd, and let S be the finite set of odd prime factors of all earlier d_r. Choose a residue class Q with
    Q≡7 mod8, Q≡1+ℓ modℓ²,
    Q≡2 mod r for every r∈S with r≠ℓ.
All moduli are pairwise coprime and the residues are units. Let F be the cyclotomic field of conductor the product of those moduli, and σ its specified cyclotomic Frobenius. In particular F contains ζ_ℓ, σ fixes ζ_ℓ. Set K=F(2^{1/ℓ},(3/5)^{1/ℓ}), a Galois extension of Q.

The two Kummer classes 2 and 3/5 are independent in F^*/(F^*)^ℓ. Indeed suppose 2^a(3/5)^b has an ℓth root in F for 0≤a,b<ℓ. The positive real root is also in F because ζ_ℓ⊂F. Its generated field is a subfield of the abelian extension F/Q, hence Galois over Q and contained in R. But the polynomial X^ℓ−2^a(3/5)^b for odd ℓ has exactly one real root, so all conjugates of that real root coincide; it is rational. Its rational valuations at 2 and 3 imply ℓ|a and ℓ|b, whence both residue exponents zero. Thus [K:F]=ℓ² and Gal(K/F) rotates the two radicals independently by any ℓth roots of unity.

Lift σ to any automorphism of K. Since both radicals have rational ℓth powers, the lift acts on each by multiplication by an ℓth root of unity. Compose with a suitable element of Gal(K/F) to obtain a lift τ that fixes 2^{1/ℓ} and rotates (3/5)^{1/ℓ} by ζ_ℓ. This prescription is possible because the two Kummer actions are independent. Under any conjugation of τ in Gal(K/Q), the cyclotomic restriction remains σ (F abelian); the first radical remains fixed because τ fixes ζ_ℓ and 2^{1/ℓ}, and the second is still multiplied by a nontrivial ℓth root (the exponent multiplied by a unit). By Chebotarev choose a rational prime Q_ℓ in this conjugacy class, avoiding all earlier auxiliary primes and 2,3,5,ℓ and all ramified primes. No effective small size is required; this is a finite fixed menu.

At the chosen Q_ℓ the Frobenius reductions give 2^{(Q_ℓ−1)/ℓ}=1 and (3/5)^{(Q_ℓ−1)/ℓ}≠1. Explicitly a fixed radical has α^Q=α, hence α^{Q−1}=(α^ℓ)^((Q−1)/ℓ)=1, whereas the rotated radical has ratio a nontrivial ζ_ℓ modQ since Q≠ℓ. The character x↦x^{(Q−1)/ℓ} into μ_ℓ has exact order ℓ (identify roots with complex ones), and χ_ℓ(3/5)≠1. Also Q≡7 mod8, so 2 is a quadratic residue and v2(Q−1)=1, implying d_ℓ odd. Since v_ℓ(Q−1)=1 and 2 is an ℓth power, ℓ∤d_ℓ. Each other earlier rank prime r is excluded from Q−1 by the prescribed residue 2 mod r. Therefore d_ℓ is coprime to every preceding order. Its value is >1 because Q odd and 2≠1 modQ. This completes induction.

## 2. Explicit all-color progressions and actual prime-multiplier extraction

Let D=∏_(ℓ∈L)d_ℓ, a fixed odd integer. For each s≥0 put x_{s,ℓ}=2^s mod d_ℓ, a unit because d_ℓ odd. The seed F_s=1+2^(2^s) is a Q_ℓ-unit, as the subgroup generated by 2 has odd order and cannot contain −1. Among χ_ℓ(3),χ_ℓ(5) at least one differs from χ_ℓ(F_s). Accordingly choose u_{s,ℓ}=1 or 2 so that χ_ℓ(1+2^{u_{s,ℓ}})≠χ_ℓ(F_s). Set
    a ≡ u_{s,ℓ} x_{s,ℓ}^{−1} mod d_ℓ.
Each residue is a unit because d_ℓ odd. The pairwise coprime d_ℓ allow CRT; add a≡1 mod2. This defines a residue a_s coprime to 2D. Since x_{s,ℓ} cycles modulo d_ℓ, the choices can be deterministic and periodic in s, e.g. choose u=1 if possible, otherwise2. For each allowed positive a, numerator 1+2^{2^s a} reduces modulo Q_ℓ to 1+2^{u_{s,ℓ}}, so (1) follows, and the quotient is integral since a odd. All its source primes differ from Q_ℓ because Q_ℓ divides neither numerator nor seed.

When a is odd prime, its numerator's order possibilities are 2^{s+1} (pure seed rank) and 2^{s+1}a (true native rank). LTE shows the seed prime valuations have the same baseline depths as F_s unless that prime equals a. Thus for prime a not of pure-dyadic order, the seed quotient consists entirely of genuine native primes of rank 2^{s+1}a, actual depth w_q because q>2^{s+1}a>a. For each ℓ the nontrivial character of quotient (1) forces at least one such q with χ_ℓ(q)^{w_q}≠1; exact prime-order χ implies ℓ∤w_q and χ_ℓ(q)≠1. The previously proved pure-dyadic prime inventory # {q≤X: ord_q2 is a power of2}≪√(X/log X) is o(π(X)), so uniformly across all colors the exceptional a are negligible. Each fixed-progressions prime set has positive prime relative density 1/φ(2D) by PNT for fixed arithmetic progressions, unaffected by this negligible pure-order set. This is an existence/positive-density theorem for each color's selected multiplier classes, not a statement that every prime a belongs to all those classes simultaneously.

## 3. Genuine fresh high-rank banks in arbitrary colors

Fix n=2^s m, m odd, H=m/4. Select a odd integer in
    (m+H)/4 < a ≤ (m+2H)/4,   a≡a_(s+2) mod2D,
and put t=4a−m, j=2^s(m+t)=2^{s+2}a. Then H<t≤2H<m, and j is the actual same-shift upper neighbor of binary color s+2. By (1), every selected quotient (2^j+1)/F_{s+2} gives nontrivial χ_ℓ for every menu ℓ. This restriction is independent of any owner p.

Choose fixed small θ>0 and R=H^θ. Sieve a to avoid every odd prime <R (prime factors of D are already absent). This is now a dimension-one problem on an interval of length H/4 and a fixed reduced progression modulo 2D. CRT for squarefree divisors e prime-to-2D gives a count H/(8D e)+O(1), hence uniform residual O(1). The standard Mertens product condition and the Tao–Teräväinen fundamental lemma (same JEMS Lemma 5.1 as previous bank) with level H^{1/2} and sufficiently small θ give
    |Σ| ≍_D H ∏_(3≤z<R,z∤D, z prime)(1−1/z) ≍_D H/log R.
The error O(H^{1/2}) is negligible. This holds uniformly in the residue a_(s+2).

For any nontrivial d'≥R with odd prime factors ≥R, if gcd(d',D)>1 activation d'|a on Σ is impossible. Otherwise write a=d'v in the fixed progression, coefficient invertible modulo 2D. If d'≤√H, apply the same upper fundamental lemma to interval length H/(4d') for v in its prescribed class, sieve level (H/d')^{1/2}, yielding normalized activation O_D(1/d'). If d'>√H use raw count H/(4d')+1 divided by |Σ|≍H/logR to get o(1/R). Thus O_D(1/R) normalized activation for every possible d'≥R.

Remove all variable pure-dyadic seed factors and surplus-bearing nonpure factors, uniformly s, exactly as the [previous moderate-character true-depth bank](native-moderate-height-character-sieve-true-depth-bank.md) (now one neighbor only). Details:
* Pure-dyadic q dividing a with q≥R are the only possible extra valuations; q<R impossible by roughness. Across all pure-dyadic orders, reciprocal tail O(logR/√R) and count through m O(√(m/logm)) imply normalized excluded fraction O_D(logH[logR/√R+√(m/logm)/H])=o(1).
* Nonpure rank D_q=2^{s+3}d', d'>1, has d'|a, hence d'≥R. Extra valuation above native w_q occurs only if q|a. Then q d'|a≤m. Put A=2^{s+3}. Per d', number of such q≤min(O(A d'), O(m/(A d'^2))) by log mass in 2^{A d'}−1 and q≡1 mod A d'. Summing by split d'≈(m/A²)^{1/3} (use just second bound if this <1) yields O(m^{2/3}) uniformly. Also sum of 1/(q d') over all rank-A d' primes d'≥R is O(logR/R), by harmonic distinct progression indices at each d': Σ 1/q≪log(2A d')/(A d'), sum against 1/d'. The raw progression count H/(q d')+1 then gives normalized excluded fraction O_D(logH[logR/R+m^{2/3}/H])=o(1). Thus on remaining Σ native depths exactly equal actual valuations, and seed factors have constant baseline.

It follows that for each ℓ separately, every remaining a gives some genuine native q of order A d', d'≥R, with χ_ℓ(q)^{w_q}≠1. Each q can activate on at most O_D(1/R) normalized a, so ≫_L R distinct such q arise. All orders have v2=s+3, whereas divisors of center plus have v2=s+1 and center minus ≤s. Hence fresh from both centers. Replacing θ by a smaller positive constant if needed absorbs H=m/4 and yields stated m^θ.

## 4. Scope

There is no assertion the same source q is detected for different ℓ. The finite-menu theorem ensures that every selected seed quotient avoids being an exact ℓth power for every ℓ of the menu; it forces genuine native valuations not divisible by each prescribed prime separately. This may be useful if an independent source-depth hypothesis bounds repeated depths or forces their divisibility, but arbitrary square owners may coexist with ordinary sources. The external characters are fixed by a finite Chebotarev construction, with no dependence on p and no claim of a growing-menu uniform bound on their sizes. The simple ℓ=2 detector Q31 is explicit and does not need Chebotarev.
