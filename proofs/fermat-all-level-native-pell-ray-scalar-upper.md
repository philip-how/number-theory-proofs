# All-level pure cyclotomic-character ray upper bound at a high actual Fermat owner

1 January 2027. This strengthens the [exponent-p eigenspace upper theorem](fermat-native-pell-ray-exact-eigenspace-upper.md) to EVERY cyclotomic level and exponent under the concrete high-owner condition p>2√T (or more generally p∤h_K). The entire selected scalar-action quotients are exhausted by the explicit Pell S-unit radical pair; this is an upper bound, not a further CM class count. The original square-owner question remains open.

Retain K=Q(√T), 2^{2m}+1=Tz², ε=x+z√T fundamental norm−1, v=(x−1−z√T)/2, d=m−1 prime to p, the exact dyadic S-unit generators (2,ε,v,−1). Let h=v_p(2^{2m}+1), A=v_p(log_p2)−1, B=floor((h−1)/2), with p≥7. Assume p∤h_K (in particular p>2√T for sufficiently large m from the prior proven height bound). For e≥1 set F_e=K(ζ_{p^e}), G_e=Gal(F_e/Q), ω_e its cyclotomic character modulo p^e and χ the quadratic character of K.

Consider the maximal abelian extension of F_e of exponent dividing p^e, unramified away primes over2, whose ENTIRE G_e conjugation action on its relative group is multiplication by one of the specified scalar characters ω_e or ω_eχ. The maximal extension of each type exists as the compositum of all such subextensions of the ray class field: submodules/products preserve the designated scalar action. This is a scalar-action quotient, NOT an assertion that wild G_e is semisimple or that an arbitrary full ray class eigenspace splits. Likewise use ordinary unramified in place of ray at2. All these extensions automatically split at places above p.

**Theorem.** The respective exact relative module groups are

    ray scalar ω_e:            Z/p^min(e,A)
    ordinary scalar ω_e:       0

    ray scalar ω_eχ:           Z/p^e ⊕ Z/p^min(e,B)
    ordinary scalar ω_eχ:      Z/p^min(e,B).

The explicit radical field F_e(2^{1/p^e},ε^{1/p^e},v^{1/p^e}) generates these maximal scalar-action ray and ordinary quotients, after selecting p-split radicals and the indicated quadratic sign. At a true native depth-two owner A=1,B=0, the rational scalar ray has order p at EVERY level, the anti-quadratic scalar ray has order p^e, and both ordinary scalar quotients are zero. The complete high-owner upper bound in these two characters therefore persists at every level; no other scalar-action ray extension of either type can arise from a different source. Other characters or non-scalar wild actions are not bounded by the theorem.

## 1. Descent despite the wild cyclotomic degree

The Kummer pairing between exponent-p^e abelian groups and their radical subgroups in F_e^×/F_e^{×p^e} takes values in μ_{p^e} of character ω_e. Hence scalar action ω_e on the relative Galois group is equivalent to trivial action on the radical subgroup, and scalar action ω_eχ is equivalent to quadratic sign action χ there. The pairing is perfect; this assertion holds over Z/p^e without semisimplicity.

For either E=Q or K, put H=Gal(F_e/E). This group is abelian, and it contains a central tame element c whose scalar on μ_{p^e} is not1 modulo p: the cyclotomic tame order p−1 can be cut by at most2 by intersection with K. The standard central-element cohomology lemma (Sah, in all positive degrees) gives

    H^j(H, μ_{p^e})=0  for all j>0,

since the action of this central element on its group cohomology is the identity, while its coefficient action is multiplication by c, so c−1 kills the cohomology and is invertible. Hence the inflation-restriction exact sequence through H² shows that

    E^×/E^{×p^e} → (F_e^×/F_e^{×p^e})^H

is an isomorphism, even if p divides [F_e:E]. This is the crucial wild-level strengthening of the simple prime-to-p norm at e=1. It uses the trivial Galois action on radical CLASSES, not on their root generators; the coefficient module for Kummer cohomology is μ_{p^e} as required. Thus scalar ω_e radicals descend exactly to Q, and scalar ω_eχ radicals descend exactly to the quadratic anti-part of K^×/K^{×p^e}. The quadratic projector works because p odd. The same descent at each p-completion holds by the identical abelian tame-element argument; local intersection with K_p cuts tame order at most2.

## 2. Ramification and splitting

At every prime outside2,p, Kummer extensions of exponent p^e over F_e are unramified exactly when radical valuations are divisible by p^e (unit radicals unramified). In F_e/E at those primes the ramification indices divide2, since the p-cyclotomic part ramifies only at p. Thus this condition descends to the radical representatives in E. At2 ramification may be allowed, and is automatically tame of conductor exponent≤1 for the abelian relative group. For ordinary extensions also require valuations divisible p^e there.

At p, any extension in the two stipulated scalar-action types that is unramified must actually split locally. Lift an inertia element of F_e/Q whose scalar ω_e (or ω_eχ) differs from1 modulo p, which exists for p≥7 by the cyclotomic tame order; quadratic sign cannot kill the full tame character. In an unramified relative decomposition group its conjugation is trivial, since finite residue-field automorphisms commute and relative inertia is trivial. But its prescribed scalar minus one is invertible on a p^e-module. Thus that relative decomposition group is zero. Equivalently the local Kummer class must vanish, and by the local descent in §1 its representative in E is a p^e power at all p-completions. This also enforces valuation divisible p^e at p.

## 3. Entire virtual S-unit module, with exact local kernel

For S the prime(s) over2 (empty in the ordinary case), the standard ideal-divisor sequence holds at exponent p^e:

    0 → O_{E,S}^×/O_{E,S}^{×p^e}
      → {u∈E^× : v_q(u)=0 mod p^e outside S}/E^{×p^e}
      → Cl_S(E)[p^e] →0.

For Q the class term is zero. For K under p∤h_K it is also zero, as localization cannot add a p-part. Thus EVERY candidate radical is an actual S-unit class; no missing virtual ideal-class representatives. This gives the global upper bound on all radical groups independent of the canonical constructions.

For Q the ray S-unit module has just generator 2 (sign is a p^e power). At p its log is of depth A+1, baseline1. Hence its locally trivial class subgroup has order p^min(e,A), and is cyclic. The ordinary module is zero.

For K the ordinary anti unit module has basis ε modulo p^e powers. Its anti log depth exceeds its local baseline by B, so the locally trivial subgroup is cyclic of order p^min(e,B). The ray anti S-unit module is free rank2 over Z/p^e, with bases ε and the class of

    v_anti=v²/Nv = −v² 2^{−d}.

This is an anti-unit because conjugating gives the inverse; it is a valid basis in the anti part as 2 is invertible modulo p^e and the three original S-unit generators have independent powers. The exact earlier logarithmic ratio gives log v_anti=ρ log ε, with ρ∈Z_p^×. Therefore the p-local vanishing condition on an anti radical ε^j v_anti^k is exactly

    j+ρ k ≡0 mod p^max(0,e−B).

The completed scalar can be reduced modulo the indicated powers; log-exp on the local anti-unit lattice justifies the equivalence including in the ramified quadratic odd-depth case. This linear map has unit coefficient 1, so its kernel as a Z/p^e-module is precisely Z/p^e⊕Z/p^min(e,B). All these classes have representatives in the explicit three-generator radical field and give the corresponding scalar-action extensions, because Kummer action is dual with μ_{p^e} coefficient character. This proves both exactness and exhaustion.

**Scope.** High-owner p∤h_K was proved by the elementary class formula bound h_K≤2√T under the exact real Pell regulator. The theorem gives the complete pure scalar-action part of the modulus-2 and ordinary class extensions at every cyclotomic level, with p-splitting automatic. It does not identify or bound the remaining ray class modules, whose wild actions may be non-scalar and whose characters include actual CM half-line characters. No contradiction with the isolated native W square owner has been obtained.
