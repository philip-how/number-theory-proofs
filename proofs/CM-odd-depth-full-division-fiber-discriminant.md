# Odd-depth exact full CM division FIBER discriminant

This complements the odd-depth actual CM tower and relative Galois ramification spectrum with the maximal-order FIELD-FACTOR discriminant of the full p^e-division fiber itself. Applies to the original factorial or Fermat actual odd-depth point, under the audited odd-depth local setup. It does not give an owner exclusion.

At actual p^{2b+1}, p≥5, put m=max(0,e−b). The dimension of the full p^e-division algebra is p^{2e}. Its exact rational p-discriminant exponent is

    split p:  e p^{2e} − 2p^e(p^e−p^m)/(p−1) + (p^{e+m}−1)/2,
    inert p:  e p^{2e} − 2(p^{2e}−p^{2m})/(p²−1) + (p^{2m}−1)/2.

Here the inert calculation works over the unramified quadratic CM completion and descends unchanged to rational Q_p. Under the audited global full Kummer condition p²≫n (Fermat) or p²≫n log n (factorial exterior), this algebra is a single globally irreducible field. The local formulas do not require global irreducibility.

## 1. Connected twisted branch partitions

Let K0 be the unramified connected CM completion, residue size N=N0=p or p². Write H=K0(√T) for the ramified quadratic untwist (T is the squarefree residual twist, denoted D in factorial). Under the good untwist formal parameter t_A, the actual Q has depth b+1/2. In the original integral twisted model, the parameter is t_E=t_A/√T. Write Q=[λ^b]Q0 by the actual local division theorem, with good untwist Q0 depth 1/2.

For e>b, choose a λ^m-preimage R0 of this residual Q0. Its good parameter has valuation 1/(2N^m) by the Eisenstein formal preparation over H. For e≤b choose the rational formal preimage, of good depth b−e+1/2, and m=0. Every root of the connected λ^e fiber is R0+S for λ^e torsion S. A primitive order-λ^j torsion good parameter has valuation 1/φ_j, where φ_j=(N−1)N^{j−1}, by the audited torsion Newton polygon.

Hence for m>0 the core of N^m roots (translations of order dividing λ^m) has good parameter valuation 1/(2N^m); every exterior branch j>m of φ_j roots has good valuation 1/φ_j. These are pairwise distinct and give Galois-stable branches even in the twisted parameter t_E, since one subtracts the same constant valuation 1/2. In the core the twisted parameter valuation is (1−N^m)/(2N^m), of exact denominator N^m. In exterior branch j it is (1−φ_j/2)/φ_j, of exact denominator φ_j: φ_j divisible 4 as N≡1 mod4, and gcd(1−φ_j/2,φ_j)=1. Each denominator equals its entire branch size, so every branch is irreducible and totally ramified over K0. The parameter at the good formal identity distinguishes each point; after scaling it is still injective within these fibers. For m=0 the core is a rational singleton. Thus the field-factor discriminants can be computed independently in these branches.

## 2. Connected core and exterior maximal-order differents

For core m>0 put d0=N^m. The element ω=p t_E²=(p/T)t_A² is a uniformizer of its totally ramified degree-d0 branch field (its valuation is 1/d0, and p/T is a unit). Any uniformizer in a finite totally ramified local field generates its maximal valuation ring over the base. For distinct core roots, their difference as points is torsion of exact λ^s order, 1≤s≤m. The good formal parameter difference has valuation 1/φ_s, while their parameter sum has valuation 1/(2d0): their common depth is smaller than the difference depth, and 2 is a unit. Thus their uniformizer difference has valuation 1/φ_s+1/(2d0). For each s there are exactly φ_s other core roots of that difference order. The derivative product of this uniformizer's minimal polynomial, normalized by degree d0, yields core discriminant exponent

    d0 Σ_{s≤m} φ_s(1/φ_s+1/(2d0))
      = m d0+(d0−1)/2.

For exterior j put d_j=φ_j, a=d_j/2+1, and take uniformizer ω=p^(d_j/4) t_E^a. Its valuation is 1/d_j because a(1−d_j/2)=1−d_j²/4. The rational prime p is a unit in the exponent a (a≡(N+1)/2 mod p if j=1, a≡1 if j≥2), and gcd(a,N−1)=1 (a≡(N+1)/2 mod N−1).

For a fixed exterior root and another of smaller difference order λ^s, s<j, the relative parameter change has valuation 1/φ_s−1/d_j>0, and the power a preserves that first change (a is a p-unit). Hence their uniformizer difference has valuation 1/d_j + 1/φ_s−1/d_j=1/φ_s. All φ_s such translates remain in the branch. For differences of order λ^j, the leading ratio of their good parameters is a nonidentity scalar in the residue group F_N^×: the formal parameters' leading terms are those of the primitive torsion S,S', with R0 of strictly higher depth, and primitive rank-one CM torsion has S'=[u]S for a unit u with residue ≠1 precisely in this difference case. Since gcd(a,N−1)=1, their ω-ratio likewise does not reduce to 1, and the uniformizer difference has valuation 1/d_j. Among full primitive differences of order λ^j, exactly N^{j−1} lead to interior order ≤j−1; hence d_j−N^{j−1} remain in the branch. This gives discriminant exponent

    Σ_{s<j} φ_s d_j/φ_s + (d_j−N^{j−1})
      = j d_j−N^{j−1}.

The same argument works for m=0, rational core and all exterior j≥1. Thus the connected twisted fiber discriminant is

    D_T=e N^e−2(N^e−N^m)/(N−1)+(N^m−1)/2,

by summing the core and telescoping the branch formula, precisely as in the good even-depth branch proof with the added core term. This already proves the inert formula, since the entire p^e-fiber is connected in that case. Passing from Q_p to its unramified quadratic CM completion does not change the discriminant exponent of the maximal-order algebra.

## 3. Split full fiber: actual étale quadratic pairs

For split p, N=p, the good curve has both connected π and étale barπ lines. After a sufficiently large unramified extension K'/K0, all good étale barπ^e torsion is rational, and the ramified quadratic H'=H K' coincides with the unique quadratic tame subfield of the good connected torsion field: the two ramified quadratic characters agree on inertia, so they differ by at most an unramified quadratic. Maximal-order algebra discriminant exponents are unchanged by such unramified base changes.

The original twisted Q has a unique canonical formal barπ^e-preimage Q' over K' already, by untwisting, unit derivative and quadratic sign descent. Its good depth is unchanged. A connected π^e-preimage R_conn of Q' is a full p^e-preimage of Q; every full preimage uniquely has form R_conn+S with connected choice as above and S in the étale barπ^e torsion. This line on the twisted E is acted on by the ramified quadratic sign (the untwisted étale line is rational after K'). Thus the S=0 component has discriminant D_T, while each nonzero pair {S,−S} is a Galois-induced connected fiber algebra from H'/K'. There are (p^e−1)/2 such pairs.

Compute the connected GOOD fiber discriminant D_H relative to H'. The core, if m>0, is Eisenstein over H' of degree p^m and good parameter a uniformizer; its discriminant is 2m p^m, by invariant differential derivative λ^m of H'-normalized valuation 2m, or by the parameter-difference count. For exterior j, its d_j primitive roots split into TWO Galois-stable halves, according to the square class of their leading torsion scalar: over H' the torsion action has square residue subgroup, and any Galois change of R0 is torsion of order≤λ^m, which cannot alter leading terms at j>m. Each half has d_j/2 roots of parameter valuation 1/(d_j/2) in H'-normalized units, forcing its irreducible totally ramified degree d_j/2 and uniformizer t_A. For difference order s<j all φ_s translates remain in a half; normalized derivative contribution from each is (d_j/2)(2/φ_s)=d_j/φ_s. For s=j there are d_j/2−N^{j−1} others of the same square class but different top scalar, each contributing one. Thus either half has discriminant (j−1)d_j+d_j/2−N^{j−1}. Both halves combined contribute (2j−1)d_j−2N^{j−1}. Summing with the good core yields identically

    D_H = 2D_T − p^e + 1,

because the exterior count sum is p^e−p^m and the twisted core differs from half the good core by (p^m−1)/2.

The ramified quadratic H'/K' has discriminant exponent one (p odd, tame), so the discriminant of each induced pair algebra over K' equals D_H+p^e by the local discriminant tower formula on every H'-field factor, namely 2D_T+1. The total is therefore

    D_T + ((p^e−1)/2)(2D_T+1)
      = p^e D_T + (p^e−1)/2
      = e p^{2e} −2p^e(p^e−p^m)/(p−1)+(p^{e+m}−1)/2.

This proves the split formula. No class-group upper bound or exclusion of these actual discriminants is inferred; both formulas are exact local fingerprints of the odd-depth owners.
