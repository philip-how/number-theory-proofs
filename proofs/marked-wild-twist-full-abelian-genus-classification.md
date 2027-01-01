# Full square-sensitive abelian genus field of a marked wild cyclotomic twist

1 January 2027. This extends the earlier exact maximal unramified marked cyclotomic extension to an exact description of ALL abelian-over-Q fields contained in the ordinary Hilbert class field of the marked twist. Unlike rational untwisted radical fields, the root-of-unity twist allows an extra wild conductor exactly determined by actual marked depth. No bound on the nonabelian-over-Q portion or actual owner absence follows.

## Theorem

Let p odd, k≥1, 1≤ell≤k, rational p-unit U with finite h=v_p(U−1)≥1, and some rational q!=p with p∤v_q(U). Write
    K=Q(zeta_(p^k)),
    L=K((U zeta_(p^k))^(1/p^ell)),
    d=min(ell,h−1),
    C_d=Q(zeta_(p^(k+d))) (C_0=K).
For each rational q!=p let
    e_q=p^ell/gcd(p^ell,v_q(U)),    c_q=gcd(q−1,e_q),
and let E_q be the unique degree-c_q subfield of Q(zeta_q) (trivial if c_q=1). Let E be the product of these finitely many nontrivial E_q. Then the ordinary Hilbert class field H_L satisfies EXACT
    H_L ∩ Q^ab = C_d E.
Equivalently, for any finite abelian A/Q, AL/L is everywhere unramified iff A⊂C_d E. Also L∩Q^ab=K, so the abelian-over-Q genus quotient realized over L has exact group
    Gal(L C_d E/L) ≅ C_(p^d) × product_(q!=p) C_(c_q).

For actual exterior factorial p>n large, U=−n!/c with fixed nonzero c, every rational support prime q<p, hence c_q=1. Same for fixed-base dyadic F=2^n and fixed c with p>n large. Consequently for these actual marked sources the ENTIRE abelian-over-Q genus field is simply Q(zeta_(p^(k+d))), with degree p^min(ell,h−1) over K. Ordinary h=1 yields no new abelian-over-Q field, and square or higher h yields exactly this wild layer. Any additional ordinary class quotient not contained in this one requires a field not abelian over Q. This is exact genus classification, not a classification of the full class group.

## 1. Intersection and local inertia

The primitive rational valuation ensures [L:K]=p^ell and cyclic. Its unique degree-p intermediate L1=K((U zeta_(p^k))^(1/p)) is not normal over Q. If it were, its Kummer line in K×/(K×)^p would be stable under complex conjugation. At the primitive-valuation q-place, since rational U and both twists have the same nonzero valuation modp, the scalar relating conjugate lines must be 1. Then zeta_(p^k)^2 would be a pth power in K, impossible (p odd, any pth root has order p^(k+1), not present). Every nontrivial intermediate of cyclic p-power L/K contains L1; any subfield of Q^ab is Galois over Q. Thus L∩Q^ab=K.

At q!=p, K/Q is unramified. Completion L/K is tame and has inertia e_q: after maximal unramified base change all local units have p^ell-th roots, leaving uniformizer exponent v_q(U). Hence the absolute inertia at rational q is e_q. At p the earlier higher wild twist theorem gives L_p/Q_p total ramification degree phi(p^k)p^ell; with C_ell=Q(zeta_(p^(k+ell))), compositum L_p C_(ell,p) totally ramified and relative inertia order p^max(0,ell−h+1). Equivalently
    L_p ∩ C_(ell,p) = C_(d,p).
This follows by degree: C_ell/K local degree p^ell, compositum/L local degree p^(ell−d), and unique intermediate field of the cyclotomic cyclic p-extension. The same holds for h≥ell+1 with L_p=C_(ell,p).

## 2. Existence of all displayed factors

C_d L/L everywhere unramified and split at p by higher marked twist theorem (at p C_(d,p) is already contained in L_p). At q!=p, E_q has tame cyclic total inertia c_q dividing e_q. Locally L_w/Q_q may not be Galois (L/Q not normal), but L_w/K_v is Galois, and K_v/Q_q unramified. Over K_v the cyclotomic E_q K_v/K_v is still tame total degree c_q (E_q local total over Q_q, disjoint unramified K_v), while L_w/K_v tame inertia e_q. Thus their local Galois compositum has cyclic inertia equal lcm by restriction injectivity/surjectivity, giving no extra inertia over L_w. At all other places E_q/Q unramified. Hence each L E_q/L unramified. Their compositum with L C_d unramified and abelian over L; all are inside H_L. Distinct E_q and C_d have coprime conductors and are independent; combined intersection with L equals K by L∩Qab, giving the displayed exact group.

## 3. Necessity outside p and at p

Let A/Q finite abelian with AL/L unramified. At any rational q!=p, local inertia e(A/Q_q) divides e(L/Q_q)=e_q (compositum unram over L, multiplicativity). Thus A tame at q with conductor exponent at most1 and cyclic inertia also dividing q−1. By global Kronecker–Weber/CRT its q-conductor coordinate must factor through the unique cyclic degree c_q field E_q. In particular no extra q outside rational U support.

At p, e(A/Q_p) divides e(L_p/Q_p)=phi(p^k)p^ell, so its local p-conductor exponent at most k+ell (prime-to-p tame component already present in degree p−1). More explicitly apply global Kronecker–Weber and base change to U_ur=Q_p^ur, union of unramified local extensions. The prime-to-p conductor factor is removed after this base change, and A_p U_ur is a subfield of some U_ur(zeta_(p^a)), totally ramified of degree e(A/Q_p). Cyclicity of cyclotomic p-power group and inertia bound put it inside U_ur C_(ell,p).

Since AL/L is unramified, A_p U_ur⊂L_p U_ur, by maximal unramified extension compatibility. Also K_p already inside L_p. Therefore A_p U_ur K_p⊂L_p U_ur∩U_ur C_(ell,p). The total ramified compositum D_p=L_p C_(ell,p) over Q_p is linearly disjoint from U_ur. Within D_p U_ur, intersection of the two subfields L_p U_ur and C_(ell,p) U_ur equals (L_p∩C_(ell,p)) U_ur by this disjointness and standard Galois correspondence (D_p/Q_p need not be Galois; it is Galois over K_p, which is also totally ramified and contained in both local subfields; equivalently apply disjointness over K_p, with unram base extension K_pU_ur). Hence the intersection equals C_(d,p) U_ur by §1. Thus A's local p-conductor exponent is at most k+d. One may equivalently derive this by noting if a further cyclotomic level C_a is contained in L_p U_ur, then C_a⊂L_p because D_p/L_p is totally ramified, whereas L_p U_ur/L_p is unramified.

Global cyclotomic conductor-coordinate assembly now yields A⊂C_d E. Conversely existence in §2 gives unramified for every such A. Intersecting H_L proves equality (AB over L is abelian whenever A/Q abelian). This completes exact scope.

Standard inputs: global/local Kronecker–Weber, tame unit radical and inertia lcm, higher-depth wild marked local theorem [higher-depth quotient theorem](actual-owner-higher-depth-wild-cyclotomic-quotient.md). No analytic theorem used. The result is a marked wild genus distinction, not a generic actual owner exclusion.
