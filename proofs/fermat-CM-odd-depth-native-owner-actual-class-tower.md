# Odd-depth actual native Fermat owners yield a full CM S-class tower

1 January 2027. This is the missing odd-valuation counterpart of the earlier even-depth CM point, ray and class-tower results. It handles actual p^{2b+1} contacts, including p³,p⁵,…, at an actual good-or-twisted CM field. These are true isolated/repeated owners when b≥1; no assumption on other factors is imposed. The fixed-shift existence or exclusion question remains open.

## Theorem

Let n=4k+j≥4, U=2^k, A=2^j, and 2^n+1=AU⁴+1=Tz² with T squarefree. Retain the actual point

    E:y²=x³−4AT²x,
    Q=(-4AU²/z²,4AU(1−AU⁴)/z³).

Let p≥5 be an odd actual prime with p^{2b+1}||2^n+1, so b≥0, p|T, p^b||z. Let K=Q(i); λ=π at either selected split prime p=π barπ, and λ=p at inert p. Put R=O_K and N_0=N(λ)=p or p². Assume p²>Cn for the absolute fixed-curve height constant, which holds for all sufficiently late native owners ord_p(2)=2n. For e≥1 put

    L_e=K(E[λ^e]), M_e=L_e(λ^{-e}Q),
    m=max(0,e−b), t=min(e,b)=e−m.

Then the exact conclusions are:

1. Gal(L_e/K)=(R/λ^e)^×, with a unique connected prime P_e over (λ), totally ramified of degree (N_0−1)N_0^{e−1}. This holds even though E has bad additive reduction at p before untwisting.
2. Gal(M_e/L_e)=E[λ^e] by actual translations. At P_e its decomposition and inertia groups coincide, exactly E[λ^m] embedded in E[λ^e]. It is unramified everywhere else.
3. Every place over actual rank-bank rational q≠p dividing 2(2^{2n}−1), and the opposite split p-place if applicable, splits in M_e/L_e.
4. The maximal everywhere-unramified subextension INSIDE M_e/L_e is the fixed field of E[λ^m]. It also splits P_e. Thus the actual full rank-bank S-class group of L_e, with P_e included, surjects equivariantly onto

       E[λ^e]/E[λ^m]≅R/λ^t.

   At split p this is cyclic of exact order p^t; at inert p it is (Z/p^t Z)^2. For e≤b the full division extension is everywhere unramified and split on that whole bank; for e≥b it retains exact order N_0^b. In particular every sufficiently high-rank actual p³ or higher odd-depth owner gives a nonzero actual-bank ordinary χ-class quotient already at e=1. The connected ramification comparison uses e−b rather than the e−b+1 of the even-depth theorem.

For the shallow odd contact b=0, e=1, the same actual local Kummer extension has a single positive upper and lower break (N_0+1)/2, hence exact conductor exponent (N_0+3)/2 at P_1. This supplemental local formula does not use a global height bound for the local extension.

## 1. Ramified twist and full torsion inertia

At the connected completion K_0=K_(λ), the fixed curve E_A:y²=x³−4Ax has good CM reduction. Here K_0 is unramified over Q_p of degree one (split) or two (inert). The good formal [λ] group is Lubin–Tate of residue size N_0; in particular its torsion inertia action onto (R/λ^e)^× is full, by the earlier Newton-polygon/Eisenstein primitive torsion parameters of valuation 1/((N_0−1)N_0^{e−1}).

The actual E is its quadratic T-twist, untwisted over H=K_0(√T), a ramified quadratic extension since v_p(T)=1. Its λ-adic Galois character is the good CM character multiplied by the quadratic twist character χ_T. On local inertia χ_T is the unique nontrivial tame quadratic character, because p is odd. Thus on the full good residue scalar group F_{N_0}^× it is precisely the character a↦a^{(N_0−1)/2}; the principal unit part contributes trivially. The twist transforms the scalar action on inertia by

    a ↦ a χ_T(a).

On the tame cyclic group this is exponent 1+(N_0−1)/2, coprime to N_0−1 because N_0≡1 mod4 (p≡1 mod4 if split, and p²≡1 mod4 if inert). On the principal p-group the map is unchanged. It is therefore an automorphism on every finite scalar unit group. The actual E[λ^e] inertia image remains full, of degree (N_0−1)N_0^{e−1}, giving a totally ramified local torsion field F_e=(L_e)_(P_e). Since global CM torsion action embeds in the same finite unit group, this fills the global group and proves uniqueness of P_e.

Also H F_e/F_e is an unramified extension of degree at most two: on inertia, the kernel of the actual twisted scalar action equals the kernel of the good scalar action, which already kills χ_T as above. After adjoining H the good and twisted division points are identified, so H F_e=H F_e^0 where F_e^0=K_0(E_A[λ^e]) is the good local torsion field. This exact unramified comparison is useful for descending the local Kummer calculation.

## 2. Global full translations survive the ramified twist

The local untwist sends Q to Q_A with x-coordinate -4AU²/(AU⁴+1) and t-parameter at infinity

    t(Q_A)=√T t(Q)=√T U z/(1−AU⁴).

Since AU⁴≡−1 modulo p and p odd, its v_p depth is b+1/2. It lies in the torsion-free logarithm domain of the good formal group over H (every parameter in the maximal ideal there has depth ≥1/2>1/(p−1)). Thus Q is non-torsion. As in the even-depth proof, its canonical height is O(n) on the fixed E_A after extending by the quadratic √T, and every non-torsion point of degree at most two on any of the four fixed E_A has a uniform positive height floor by Northcott. Consequently p²>Cn implies Q is not p-divisible over Q, or over K by quadratic trace and Bézout. This argument does not require p∤T.

For inert p the twisted CM scalar mod-p image remains full F_{p²}^× from §1. It contains a central scalar with a−1 invertible, so Sah gives H¹ of the torsion Galois group with coefficients E[p] zero; Q stays non-p-divisible over the full p-torsion tower. Its nonzero Kummer translation image modulo p is invariant under the full scalar group and hence all E[p]; closed subgroup Nakayama yields the entire Tate module at every level.

For split p, first consider both p-adic CM lines. At the connected prime the GOOD fixed E_A inertia acts diag(a,1), with a ranging through all local units. Twisting multiplies both lines by the quadratic sign χ_T(a); therefore SQUARING these inertia elements gives diag(a²,1). Choose a with modp a²≠1, possible for split p≥5. Conjugating by complex conjugation gives diag(1,a²), and their product is central scalar diag(a²,a²), whose difference from one is invertible on E[p]. This supplies Sah's lemma on the full (abelian over K) torsion Galois group exactly as before. The nonzero mod-p Kummer image is stable under diag(a²,1) with distinct eigenvalues, so a one-dimensional proper invariant subspace would be one of the CM lines. Complex conjugation swaps the lines, excluding that proper case. Thus full E[p] translations again and all p-power levels by Nakayama. Project by multiplication by [barπ^e] from the full p^e fiber to the π^e fiber to obtain precisely the whole E[π^e] translations over the smaller L_e, just as in the even-depth proof. This proves (2)'s global assertion without a good-reduction hypothesis on the twisted E at p.

## 3. Exact local division/decomposition at odd contact depth

In the good formal group over H, log is an isomorphism on its maximal ideal subgroup: e(H/K_0)=2, p≥5, so all these parameters satisfy v_p(t)≥1/2>1/(p−1), the standard domain on which the leading term of the integral formal logarithm and its inverse dominates. CM [λ] acts as multiplication by λ on log, with v_p(λ)=1. Since t(Q_A) has depth b+1/2, it admits a unique b-fold formal λ-division there giving Q_{0,A} of exact depth 1/2. Under the H/K_0 involution, the untwisted actual Q_A transforms to −Q_A; by uniqueness and CM commutation the formal preimages transform by the same sign. Undoing the twist gives actual points and

    Q=[λ^b]Q_0,      Q_0∈E(K_0)

whose untwist has depth 1/2. In particular for e≤b an actual λ^e-preimage already lies in K_0; the local relative extension of F_e is trivial.

For e>b, write m=e−b and let [λ^m]R_{0,A}=Q_{0,A}. Undoing the twist gives R_0 with [λ^m]R_0=Q_0, so a true λ^e-preimage of Q. Over H, Q_{0,A} is not λ-divisible: any local connected λ-preimage of a formal point must itself be formal (the geometric connected special-fiber kernel is the identity), but the log domain there begins at depth 1/2 and multiplying by λ adds one, impossible for depth-one-half target.

The good CM torsion extension H(E_A[λ^∞])/H is abelian and has residue-scalar image of index at most two in F_{N_0}^×, since H/K_0 is quadratic. Choose a scalar in this image different from one. Sah's lemma yields injectivity of the λ-Kummer restriction for Q_{0,A} and hence a nonzero residue translation image. At split p this is one-dimensional over F_p; at inert p it is irreducible over F_p even for an index-two subgroup of F_{p²}^×, since that subgroup has order (p²−1)/2>p−1 and cannot preserve a one-dimensional F_p-line. Thus the full Kummer image over the infinite good torsion extension and at every finite level follows by closed Nakayama. In particular the extension

    H F_e(R_{0,A}) / H F_e

has degree N_0^m with full E_A[λ^m] translations; here H F_e=H F_e^0 contains the smaller torsion level m.

This extension is totally ramified RELATIVE TO H F_e. Indeed H F_e/H has inertia subgroup of index at most two in the good torsion unit group: F_e^0/K_0 is totally ramified of full degree, and adjoining the quadratic H can reduce the ramification degree by at most that factor over H. Its residue scalar image has size at least (N_0−1)/2. Choose an inertia lift of a scalar a with a−1 invertible. The full good local extension H F_e(R_{0,A})/H is Galois, its inertia normal and projecting onto the inertia of H F_e/H. The commutators of that lift with every translation S give translations by (a−1)S, which exhaust E_A[λ^m] and belong to inertia. Thus all relative translations are inertia. This works even if H F_e/H has an unramified quadratic part; no unjustified assertion about composita of totally ramified fields is used.

Undoing the twist identifies H F_e(R_0) with this field. Since H F_e/F_e is unramified of degree ≤2, prime to p, and F_e(R_0)/F_e is a p-extension (subgroup of the global translation group), the degree and ramification persist on descent: base change preserves relative degree, and a nontrivial unramified part would remain unramified after an extension of coprime degree. Thus F_e(R_0)/F_e is totally ramified of degree N_0^m. Its exact subgroup inside global E[λ^e] is E[λ^m] because R_0 is a λ^m-preimage of Q_0 defined over K_0. This proves the connected decomposition and inertia statement at every e, including the trivial m=0 case.

## 4. Actual rank bank and exact S-class quotient

At every place away from p, E has potentially good reduction and its finite CM inertia is faithfully detected by mod-λ torsion as in the earlier proof. Hence it has good reduction over L_1 and L_e, where prime-to-residue-characteristic λ^e division is étale. In fact, its full rank-bank places away from p split completely for every e, by the earlier exact same local arguments: at q|T untwist to E_A over an unramified local extension after L_1, with Q_A negative x-valuation and unique formal inverse; at q|z but q∤T formal directly; at q|AU⁴−1 subtract the local-rational 2-torsion reduction, invert formally, then lift the 2-torsion translate; at2 use Q+(0,0) in the integral formal group with unit derivative. All formal inverses are unique and extend from λ to λ^e; all torsion is present in L_e.

At the OPPOSITE split p-place, E again untwists over a ramified quadratic H' to good E_A, and Q_A has depth b+1/2 there as well. The λ^e derivative is now a unit, so it admits a unique formal inverse over H'. It descends under the quadratic sign by uniqueness to an actual twisted preimage over K_(barπ). Hence the opposite split places split at every level despite bad reduction on E before untwisting. No ramification remains outside the selected connected P_e (there are no real places).

The exact maximal unramified subextension of M_e/L_e is the fixed field of its only relative inertia E[λ^m]. Its decomposition at P_e is already trivial because decomposition equaled inertia there. All actual rank-bank S places likewise split. Class field theory therefore gives the exact equivariant Artin quotient of the ordinary S-class group after including P_e. Commuting multiplication by λ^m identifies the translation quotient with E[λ^{e−m}]=R/λ^t as in the even-depth theorem. This proves (3)–(4), including odd-depth repeated contacts b≥1.

## 5. Shallow odd first-layer conductor (local supplemental calculation)

Take b=0 and e=m=1. Over the good ramified quadratic H the target Q_{0,A}=Q_A has depth 1/2. The prepared formal polynomial [λ](t)-t(Q_A) is Eisenstein over H of degree N_0, since its constant has H-valuation one, its lower nonconstant coefficients are λ-divisible (H-valuation ≥2), and the N_0-th coefficient is a unit. Its preimages R have v_p(t(R))=1/(2N_0). Nonzero λ-torsion S has v_p(t(S))=1/(N_0−1). Work over H F_1, unramified over the actual F_1 (where e(F_1/K_0)=N_0−1). The relative degree N_0 and total ramification were established above using local Kummer, independently of the global height bound.

In this full local compositum the element w=t(S)/t(R)^2 has valuation

    1/(N_0−1) − 1/N_0 = 1/[N_0(N_0−1)],

so is a uniformizer. For a nontrivial translation R→R+S' the formal difference law gives v_p(t(R+S')−t(R))=1/(N_0−1). The relative change of t(R) therefore has depth 1/(N_0−1)−1/(2N_0)=(N_0+1)/[2N_0(N_0−1)]. Its leading coefficient in the inverse-square variation is −2, a p-adic unit. Thus the normalized valuation of σ(w)−w is exactly 1+(N_0+1)/2=(N_0+3)/2 for every nontrivial translation. This is a totally ramified extension with one break (N_0+1)/2, the same in upper/lower numbering. The conductor exponent of every nontrivial character is one larger, (N_0+3)/2. Unramified base change does not change these filtration breaks, so this is the conductor over the actual local F_1 as claimed.

## Scope

The proof yields actual S-class restrictions at odd repeated valuations as well as the previously known even ones. It does not bound their class groups from above, rule out the exact required quotients, or prove that a native p³ cannot occur. In particular no assertion that all high-rank repeated owners are even-depth is used. The local odd ordinary conductor is just an arithmetic invariant at first positive contact, not a new repeated owner.
