# Actual high square and higher-power owners: binary-form resultant exclusions in fixed norm coordinates

*AI-assisted proof note. Unconditional extension of the fixed-quadratic angular theorem.* It excludes arbitrary-degree fixed-height algebraic-slope / small binary-form profiles of actual owners at large exponential heights; not arbitrary owner exclusion. No analytic assumption except classical Siegel finiteness for fixed-form common-factor exceptional case.

Let n≥4, actual odd prime p with p^h | 2^n+1, fixed h≥2, p>3 if n odd. Write M=2^n+1 if n even, M=(2^n+1)/3 if odd; κ=1 even,3 odd, so A=κ M. Let d0=1 even and2 odd, w=√(−d0), fixed PID Z[w] (norm Euclidean). Using the fixed imaginary norm identities:
- even n=2k: λ=1+2^k w, Nλ=M;
- odd n=2k+1: λ=(1−w^n)/(1−w), Nλ=M.
Every actual p splits in the respective field; λ and conjugate have no common prime above p>3 (even p odd suffices). Choose π=b+c w norm p whose ideal owns λ, so π^h|λ and δ=λ/π^h integral with Nδ=C=M/p^h (no assumption exact h). Put δ'=δ even, (1−w)δ odd; write e+f w with e²+d0 f²=κ C. Define homogeneous integer polynomials U_h(X,Y),V_h(X,Y) by (X+wY)^h=U_h(X,Y)+wV_h(X,Y). Then exact form
 F(X,Y)=e U_h(X,Y)−d0 f V_h(X,Y)
satisfies F(b,c)=1, and height H(F) (max absolute coefficient)≪_h√C. This proves F primitive; also gcd(e,f)=1. Let U=U_h(b,c), V=V_h(b,c), then U²+d0 V²=p^h and F_lin(U,V)=1 where F_lin(X,Y)=eX−d0 fY primitive.

## 1. General resultant lemma and inequalities
For integral homogeneous forms F,G of degrees h,d≥1 respectively, resultant nonzero, define H_F,H_G≥1. Sylvester map from pairs (S,T) degrees d−1,h−1 to SF+TG of degree h+d−1 has square integral matrix of size h+d, with d columns from F and h columns from G. Adjugate gives
 Res(F,G) X^(h+d−1)=S_1 F+T_1 G,
 Res(F,G) Y^(h+d−1)=S_2 F+T_2 G,
where S_i,T_i homogeneous integral of respective degrees d−1,h−1, heights bounded O_{h,d}(H_F^(d−1) H_G^h), O_{h,d}(H_F^d H_G^(h−1)). Indeed each relevant cofactor removes one F column or one G column, and determinant expansion bounds by factorial times corresponding height products. Signs of resultant immaterial.

Take X=b,Y=c, B=max(|b|,|c|)∼√p with absolute constants (norm p, d0=1 or2); select identity for coordinate absolute B. Since resultant nonzero integer and F(b,c)=1:
 B^(h+d−1) ≪_{h,d} C^((d−1)/2) H_G^h B^(d−1) + C^(d/2) H_G^(h−1) |G(b,c)| B^(h−1).
Either first term dominates, giving p^(h/2)≪ C^((d−1)/2)H_G^h, or second dominates, giving p^(d/2)≪ C^(d/2)H_G^(h−1)|G(b,c)|. Substitute C=M/p^h:
 **p^(hd)≪ M^(d−1) H_G^(2h), or p^(h+1)≪ M (H_G^(h−1)|G(b,c)|)^(2/d).**   (1)
Constants depend only h,d, choice d0≤2. This holds for arbitrary nonzero integer homogeneous G of degree d (including moving coefficients), provided no common projective root with F.

In the power coordinates U,V select any degree d integral homogeneous binary form G0 with resultant nonzero against F_lin=eX−d0fY. Apply same lemma with h0=1, H(F_lin)≪√C, max(|U|,|V|)∼p^(h/2). The inequalities now become either p^(h/2)≪ C^((d−1)/2) H_G0, or p^(hd/2)≪ C^(d/2)|G0(U,V)|. Hence
 **p^(hd)≪ M^(d−1) H_G0², or p^(2h)≪ M |G0(U,V)|^(2/d).**    (2)
Again exact for arbitrary bounded-degree G0 coprime F_lin.

For h=2,d=1, (1) gives near-rational profile p³≪M H_G²|G(b,c)|² unless p≪H_G²; (2) gives near-linear power-coordinate profile p⁴≪M|G0(U,V)|² unless p≪H_G0², consistent with the explicit angular bounds. For bounded d,h, H_G and evaluation |G| subexponential in n, (1) bounds exponent log_M p≤max((d−1)/(hd),1/(h+1))+o(1)<1/h. In power-coordinate case bound ≤max((d−1)/(hd),1/(2h))+o(1)<1/h. So actual near-maximal owner p=M^(1/h−o(1)) cannot have such small-form geometry, except possible common-factor case.

## 2. Fixed-form common-factor exception eventually impossible
If fixed nonzero G (h,d fixed) and F share projective root [u:v], then e U_h(u,v)−d0 f V_h(u,v)=0. But U_h,V_h never simultaneously zero on a nonzero complex projective vector: their linear combinations U_h±w V_h equal (u±w v)^h, simultaneous zero implies u=v=0. Thus root fixes a unique projective coefficient direction [e:f]. Only finitely many roots of fixed homogeneous G; since e,f primitive integral, finite possible pairs ±(e,f), including zero coefficient cases. Consequently κ C=e²+d0f² belongs to a finite set depending G,h. Same for fixed G0 and F_lin via projective root. For h=2 bounded C means bounded parity kernel of A, impossible as n→∞ by [exact +1 Pell-kernel theorem](dyadic-plus-one-fundamental-pell-cofactors.md) (distinct kernels by exact fundamental Pell generators). For h≥3, fixed C means A=c_* p^h with fixed positive integer c_*=κ C. Separating parity n=2k+e0 gives 2^e0 (2^k)^2=c_* p^h−1. The polynomial c_* X^h−1 is separable of degree h≥3, so the curve 2^e0 Y²=c_*X^h−1 has genus≥1 and finitely many integral points by Siegel's theorem. Hence no common-root exception for sufficiently large n, for fixed G,h or G0,h. No effective threshold asserted.

For moving low-height G with common factor, all inequalities explicitly require nonzero resultant; no claim that moving common roots impossible, since G=F is a counterexample with evaluation1. If two forms have no common projective root then at least one coprime to F when h=2 and F irreducible (even/odd discr nonsquare), so fixed-form criterion may be used singly. For higher h F reducible possible, so two moving forms can share distinct factors of F; no such shortcut asserted.

## Scope
These are actual high square/higher-power owner profile exclusions independent class groups or residue-index bound. Neither arbitrary p representation geometry nor every owner satisfies a small-value fixed binary form. Thus no generic fixed-shift closure. The explicit angular inequalities remain sharper in explicit constants for linear directions and h=2. 

## General fixed imaginary quadratic norm contact and class compensator ([fixed quadratic angular contact theorem](shifted-power-fixed-quadratic-angular-contact.md))

Let fixed d0≥1 squarefree, w=√(−d0), K=Q(w). Take α=(z+t w)/2 ∈O_K, N=Norm α. Actual odd p∤d0 splits and exactly one ideal q over p divides α. Suppose h0≥1, ℓ≥2 fixed and p^(h0ℓ)|N, q^h0 J=(π) for integral compensator ideal J coprime p such that J^ℓ=(T) is rational principal with positive integer T. (Principal case J=O,T=1; depth2 with ramified-square compensator from the [quadratic angular contact theorem](shifted-power-fixed-quadratic-angular-contact.md) works for ℓ=2.) Put B=Norm J, so T²=B^ℓ, P=Norm π=p^h0 B. Then α'=Tα=π^ℓδ integral δ, since ideal of δ equals (α)/q^(h0ℓ). N'=Norm α'=B^ℓ N, C=N'/P^ℓ=N/p^(h0ℓ). Express π=(b+c w)/2, δ=(e+f w)/2; thus b²+d0c²=4P, e²+d0f²=4C. For U_ℓ,V_ℓ as above, F=eU_ℓ−d0 f V_ℓ or F=f U_ℓ+e V_ℓ gives exact value Z=2^ℓ T z or 2^ℓ T t respectively at (b,c). Both forms nonzero and height O_(d0,ℓ)(√C). Choose whichever actual coordinate is smaller for the estimate. Zero Z allowed, with first branch then absent. Power coords (U,V)=(U_ℓ(b,c),V_ℓ(b,c)) have norm U²+d0 V²=(4P)^ℓ, and F_lin=eU−d0 f V or fU+eV equals Z.

For any integral degree d homogeneous G coprime F, same resultant lemma above with first S F term multiplied by |Z| proves either P^ℓD≪N'^(D−1) H_G^(2ℓ) Z² or P^(ℓ+1)≪N'(H_G^(ℓ−1)|G(b,c)|)^(2/D), where capital D=d denotes degree in these formulas (not quadratic radicand). Cancelling compensator factors T²=B^ℓ, absorbing fixed 2^ℓ into constants, yields
 p^(h0 ℓ D)≪N^(D−1) H_G^(2ℓ) z_*², or p^(h0(ℓ+1)) B≪N(H_G^(ℓ−1)|G(b,c)|)^(2/D),
with z_*=z or t as chosen. Similarly for degree D form G0 coprime F_lin the power-coordinate result is
 p^(h0 ℓ D)≪N^(D−1) H_G0² z_*², or p^(2h0ℓ) B^ℓ≪N |G0(U,V)|^(2/D).
All constants depend only d0,ℓ,D. These give strict high-tail savings near p^(h0)≈N^(1/ℓ) when chosen actual coordinate z_* and G heights/values are subheight, and no extra loss from nonprincipal compensator. 

Common-root exception for fixed G or G0, d0,ℓ and nonzero fixed actual z_* and fixed J: root fixes unique rational direction of (e,f), as U_ℓ,V_ℓ cannot both vanish at a projective vector. Now gcd(e,f) divides Z (not necessarily 1), so C remains bounded because Z fixed. In fixed-shift applications where N is a fixed nonzero rational multiple of 2^n+c and p^(h0ℓ) divides it, bounded C reduces to generalized equation 2^n+c=c_*p^(h0ℓ) for finitely many positive rational c_*; clearing fixed denominators and separating parity, Siegel gives finitely many integer points when h0ℓ≥3 and c≠0. For h0ℓ=2 require a separate fixed-cofactor finiteness theorem (e.g. existing +1 parity-kernel uniqueness if c=1, or fixed S-unit form). No blanket assertion for h0ℓ=2 in every shift without that input. As before moving common factor is a genuine exception.

Simplification of all fixed-C, exponent two finiteness cases (including arbitrary fixed nonzero shifts in general extension): instead of separating n mod2 or appealing to parity kernel, split n=3k+j, j∈{0,1,2}, and use X=2^k, Y=p. The curve c_* Y²=2^j X³+c (fixed c≠0, fixed positive rational c_*, clear denominators) is genus one because cubic has no repeated root. Siegel gives finitely many integral pairs. Thus fixed-form common factor eventually impossible for every fixed nonzero shift in the general extension when total exponent h0ℓ≥2, with nonzero chosen coordinate and fixed compensator (use parity split and separable hyperelliptic for total exponent≥3). This removes need for a separate h=2 kernel uniqueness assumption. In general displayed equations, P^(ℓD) means exponent product and D=degree of G, while d0 is the fixed quadratic radicand.
