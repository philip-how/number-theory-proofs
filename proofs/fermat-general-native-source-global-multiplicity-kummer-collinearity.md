# General dyadic native-owner source diversity via exact collinearity and full Kummer genus

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Generalizes the D16 source multiplicity argument to arbitrary fixed dyadic conductor without a constant-fiber or small coefficient assumption. The key new step is a dimension-free cap on ANY exact affine line through conjugate owner-generator points, using the actual full-power ideal and a fixed Kummer cover over K itself, without requiring a Galois stabilizer or proper-subfield reconstruction. Unconditional apart from classical Faltings (ineffective finite exceptional p).

## 1. Setup and main result

Fix D=2^t≥8, d=D/2, K=Q(ζ_D), ζ=ζ_D, G=(Z/DZ)^× of size d. Fix h≥2, precision 1≤j≤h, fixed arch balance constants, and any fixed finite menu of integral banks I of K. Let p split completely in K, and actual integer a have p^h|a^d+1 at the unique split owner mathfrak p with a≡ζ mod mathfrak p^h. Let W be a balanced integral generator with (W)=mathfrak p^h I, I from menu prime to p, all conjugates ≍p^(h/d). The intended application is native base-2 prime ranks, but the local theorem uses only the genuine owner ideal and contact.

Transport the d−1 actual nonowner sources to mathfrak p:
[
 S_g=(\zeta-\zeta^g)/(\sigma_g W)\pmod{\mathfrak p^j},
 \qquad g\in G\setminus\{1\}.
]
They are units identified with rational residues modp^j, since actual a transports as ζ. Given any residue c among them, let S be the set of its nonowner indices together with owner index 1, and let m=|S|. Put
[
 k_h=\left\lfloor\frac{2h}{h-1}\right\rfloor
   =\begin{cases}4&h=2,\\3&h=3,\\2&h\ge4,\end{cases}
 \qquad t_j=\lfloor h/j\rfloor+1.
]
For all sufficiently large actual p (depending only on fixed data), every such common-residue set satisfies BOTH
[
 d\binom m{t_j}\le k_h\binom d{t_j},                                  (1)
]
and
[
 m(m-1)(m-k_h)\le (t_j-1)(d-1)(d-2).                                    (2)
]
The usual convention binomial=0 when size smaller applies. Each residue multiplicity is m−1. In particular at FULL precision j=h, t_j=2 and
[
 m(m-1)\le k_h(d-1),
]
so at least Ω(√d) distinct source residues occur among the d−1 nonowner places, with explicit bound from the displayed quadratic inequality, and k_h≤4 uniformly in h. At any fixed precision ratio j/h, (2) gives multiplicity O((h/j)^(1/3)d^(2/3)+k_h), hence Ω((j/h)^(1/3)d^(1/3)) distinct residues in the range where the bound is nontrivial. The constants here concern d,h,j in the displayed exact formulas; the finite exceptional threshold in p depends on them because Faltings is applied in the fixed field.

This is a general rank/fiber source-diversity assertion: no common-source interpolation hypothesis is imposed except choosing one actually repeated residue value, no bounds on its representative coefficients, and arbitrary fixed bank norms/unit choices. It does not assert a uniform p threshold as D grows or a density bound relative to arbitrary Wieferich owners.

## 2. Exact affine line cap from actual full-power owner factorization

Associate to every g∈G the complex/algebraic point
[
 P_g=(\zeta^g,\sigma_g W)\in K².
]
Their first coordinates are distinct. We show, pointwise for sufficiently large actual p, that no affine line contains more than k_h of these d points.

Suppose a line contains a set R of r≥3 distinct indices. It is nonvertical and has equation W_g=A+B_0 ζ^g with A,B_0∈K. The slope B_0 cannot be zero: otherwise two distinct conjugates of W would agree, impossible because their principal ideals have different unique positive p-owner places (p totally split and bank p-coprime). Thus write λ=A/B_0.

Factor the actual owner generator
[
 W=\delta V^h,\qquad (V)=\mathfrak p J,\qquad
 (\delta)=I J^{-h},
]
where J ranges over fixed inverse ideal-class representatives. Choose one generator δ_0 of every principal fractional bank ideal I J^-h that can occur, and absorb the hth-power part of the unit W/(δ_0 V_0^h) into V_0; the quotient unit modulo hth powers has finitely many representatives. Thus δ ranges through a FIXED finite set, since I is a fixed finite menu. No further balance requirement is needed for this line argument.

At a fixed g_0∈R, the linear relation and ratios of the hth-power factors give for every other g∈R
[
 (\sigma_g V/\sigma_{g_0}V)^h
   =\frac{\sigma_{g_0}\delta}{\sigma_g\delta}
      \frac{\lambda+\zeta^g}{\lambda+\zeta^{g_0}}.
]
All constants in these simultaneous ratio equations are fixed from the finite δ menu and finitely many subsets R⊂G. Hence λ is the X-coordinate of a K-rational point on the fixed simultaneous Kummer curve obtained by adjoining hth roots of the r−1 indicated fixed rational functions of X.

Over an algebraic closure, the hth-power classes of those r−1 ratios are independent: each has its own unique numerator root −ζ^g with simple zero, and no other function vanishes or has pole there. At each such root all previously adjoined function roots are unramified because their functions are units with nonzero residue over the algebraically closed constants; the new root of a parameter times a local unit has total ramification h. This proves successive degree h and geometric irreducibility even for composite h, so the full cover degree is h^(r−1). The branch points are exactly the r roots X=−ζ^g for g∈R, each with inertia h: at a nonreference root its one ratio vanishes simply, and at the reference root all ratios pole simply but their mutual ratios are units, so adjoining one root gives the full ramification. All units have roots locally over algebraically closed constants in characteristic zero; infinity unramified because the functions tend to nonzero constants. Riemann–Hurwitz gives the smooth projective genus
[
 1+\frac{h^{r-1}}2\bigl[-2+r(1-1/h)\bigr].
]
If r>k_h this is greater than one. Faltings over the fixed number field K gives only finitely many K-rational points on the curve, hence finitely many λ, across the finite bank/unit/R menus. No claim of effective rational-point enumeration is needed.

Crucially these finitely many λ cannot occur for arbitrarily large actual p. At the unique owner prime σ_g(mathfrak p) of σ_g W, any σ_{g'} W with g'∈R distinct from g is a unit. The exact relation
[
 \sigma_g W-\sigma_{g'}W=B_0(\zeta^g-\zeta^{g'})
]
makes B_0 a unit at that prime (root differences are p-units since p∤D). Thus λ+ζ^g is integral there and vanishes to actual depth h. It is a nonzero fixed algebraic number when λ comes from the finite list, since W_g≠0. Only finitely many rational primes can lie below its nonzero prime-ideal support. This excludes every such line for sufficiently large p. The argument does not need the line to be stabilized by a subgroup, λ to lie in a proper subfield, or the line to contain the original owner index 1.

## 3. Common-residue triple determinants and translated intersections

Let S be owner plus a fiber of equal unit source residue c modulo mathfrak p^j as in section 1. For all g∈S,
[
 c\,\sigma_g W\equiv\zeta-\zeta^g\pmod{\mathfrak p^j}
]
(the owner case is automatic). For each triple T of distinct indices g,g',g'' define the integral collinearity determinant
[
 D_T=(\zeta^{g'}-\zeta^{g''})\sigma_gW
     +(\zeta^{g''}-\zeta^g)\sigma_{g'}W
     +(\zeta^g-\zeta^{g'})\sigma_{g''}W.
]
It is zero exactly when the three points P_g,P_g',P_g'' collinear. If T⊂S, multiplying by the unit c shows D_T≡0 mod mathfrak p^j. Every arch conjugate of D_T is O(p^(h/d)) since it is a fixed three-term combination of balanced W conjugates and bank norms are bounded. Thus a nonzero D_T has absolute norm O(p^h).

If uT⊂S for t distinct u∈G, then D_{uT}=σ_u D_T (up to harmless reordering sign) is divisible by mathfrak p^j for each u. The original D_T is divisible by t distinct split prime ideals σ_u^-1 mathfrak p to depth j, so its norm, if nonzero, is ≥p^(tj). With t=t_j=⌊h/j⌋+1 we have tj>h, impossible for large p. Hence any triple with at least t_j translates lying inside S has EXACT collinearity.

Consider any t_j distinct group elements u_1,…,u_tj. Every triple in their intersection R'=∩u_i S has t_j distinct translates inside S, so exactly collinear. If that intersection has size≥3 the entire intersection is on one line (fix any pair and all other triples), and by section 2 has at most k_h points. Intersections of size≤2 also satisfy the bound k_h≥2. Summing |∩u_i S| over all t_j-element subsets of G yields d binom(m,t_j), because each index belongs to exactly m translates of S. The line cap bounds the sum by k_h binom(d,t_j), proving (1).

## 4. Triple-orbit count improves the low-precision estimate

The translation action of G on unordered triples is free: a stabilizer subgroup acts freely on the triple indices (as G regular on itself), so its order divides 3 and the 2-power d, hence is one. Thus exactly binom(d,3)/d=(d−1)(d−2)/6 triple orbits. For any orbit of NONcollinear triples (collinearity invariant under automorphism), at most t_j−1 of its triples can lie in S by the determinant norm argument above. Hence the number of noncollinear triples of S is at most (t_j−1)binom(d,3)/d.

A collinear triple lies on one unique affine line. Each exact line contains at most k_h of all d points, and different lines share at most one point since distinct first coordinates prevent vertical degeneracy. For a line meeting S in b≥2 points, its number of triples is binom(b,3)=(b−2)/3 binom(b,2)≤(k_h−2)/3 binom(b,2). Each unordered pair in S belongs to exactly one line, so summing over these lines bounds the total number of collinear triples in S by (k_h−2)/3 binom(m,2). Add the two counts:
[
 \binom m3\le (t_j-1)\binom d3/d
                       +(k_h-2)\binom m2/3.
]
Multiplying by six and rearranging gives (2). For instance if m≥2k_h+2, m−k_h≥m/2, m−1≥m/2, so m³/4≤(t_j−1)(d−1)(d−2). Otherwise m bounded by 2k_h+2. This yields the stated d^(2/3) multiplicity exponent at lower precision, independently of t_j except its cube-root factor.

## Scope

The actual full ideal power with fixed bank is used to obtain fixed Kummer curves and the dimension-free exact line cap; the actual unique owner supplies a unit slope at each participating owner place and forces a finite λ to hit only finitely many primes. Pure abstract points on a line without this owner condition would not suffice. The source diversity proof is combinatorial/determinantal after that and permits arbitrary equal residue values, not just bounded representatives, subgroup fibers or symmetric pairs. No restriction on ordinary residual cofactors and no unrestricted singleton or fixed-shift squarefree-infinitude result is claimed.
