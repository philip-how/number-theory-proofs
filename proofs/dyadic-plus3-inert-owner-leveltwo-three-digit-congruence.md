# Exact three-digit characteristic-p congruence at actual inert h=2 CM owners

31 December 2026. Follow-up to the higher-weight tame barrier and universal local-field theorem. An explicit new necessary arithmetic constraint at level two, not a generic owner exclusion. Inert owners retain a genuine individual local norm condition, unlike the split global cancellation.

Use actual p>7 inert in C=Q(ζ₃) with v_p(2^n+3)=2, and the fixed curve E_B. Put Q=p². At full level p² torsion the local connected torsion field F_2=Q_p(ζ₃,E_B[p²]) has residue F_Q and ramification degree Q(Q−1). The local quadratic field of the actual twist is already contained here (it is split or unramified at this even owner). The actual relative Kummer extension over F_2 has V_2≅O/p² (unramified CM coefficient ring O=Z_p[ζ₃]), with breaks 1 and 2Q−1, conductor 2Q. By the universal local-field theorem the extension itself is independent of the actual n and T at these fixed p,B,h=2. Fix the actual translation identification up to a CM unit once for the reference target of logarithm p.

Use the integral tame-linearized coordinate W and connected primitive level-two torsion uniformizer W₂, and the inert idempotent
 e=(Q−1)^−1 Σ_(a∈μ_(Q−1)) (a^−1+a^−p) σ_a.
For any actual normalized χ-anti torsion-supported unit U of the preceding higher-weight theorem set u=U(θ₂)^e. Then e u=u (multiplicative notation means u^e=u), its local Artin image agrees with that of U, and u∈U^p because degree one vanishes. The actual anti-S-unit theorem gives Art(u)=0 individually at either inert place. Work modulo U^(2Q), since that subgroup is killed by the actual Artin conductor. This truncated valuation ring has characteristic p because v(p)=Q(Q−1)≥2Q.

A general elementary observation: any unit fixed by e whose first nonzero residue occurs in degree j must have j≡1 or p mod(Q−1). The tame action on U^j/U^(j+1) is residue multiplication by a^j, and e is zero on this quotient unless j is one of these weights, as seen directly from its scalar sum. Thus the only possible successive leading degrees between p and 2Q−1 are
          p, Q, p+Q−1, 2Q−1.
This statement concerns leading terms after multiplicative removal, not raw coefficients of a product (which may contain mixed degrees).

Extract four successive residues by the following exact algorithm in F_Q. Allow a coefficient to be zero if the current unit starts at a strictly greater degree.
1. Let c be the degree-p residue of u, b its unique pth root in F_Q. For any residue x let V_x=(1+tilde x W₂)^e, with tilde x an unramified lift. It has leading first digit x. Its pth power has first degree p and coefficient x^p in characteristic p. Set u₁=u/V_b^p. It remains e-fixed with u₁∈U^(p+1), hence u₁∈U^Q by the degree selection.
2. Let c₂ be the degree-Q leading residue of u₁, and b₂ its unique p²th root (in F_Q this is c₂ itself). Set u₂=u₁/V_b₂^(p²). The removed factor is a p²th power and has initial degree Q with coefficient c₂. Then u₂ is e-fixed and in U^(Q+1), hence in U^(p+Q−1).
3. Write j=p+Q−1 and let d be the degree-j residue of u₂. Remove (1+tilde d W₂^j)^e. Because j>Q, all quadratic terms have degree>2Q, and the tame projection retains this leading degree; the factor is congruent to 1+tilde d W₂^j modulo U^(2Q). The residual u₃ is e-fixed and in U^(2Q−1).
4. Let f be its final degree-(2Q−1) residue. The final projected factor is congruent to 1+tilde f W₂^(2Q−1) modulo conductor. No further digit can contribute.
All lifts may be made in the unramified coefficient ring; a change of lift by p is invisible modulo U^(2Q). Thus these extracted residues are well-defined (for fixed W and e), and
 u ≡ V_b^p · V_b₂^(p²) · (1+tilde d W₂^j) · (1+tilde f W₂^(2Q−1)) mod U^(2Q).

The p²th-power factor has zero Artin image; each remaining factor has image in pV_2. Identify pV_2 and V_2/pV_2 with F_Q by the reference connected O-linear translation label. There exist constants α,β,γ∈F_Q, with α≠0 and γ≠0, giving the exact necessary congruence
                  α b + β d^p + γ f = 0 in F_Q.        (1)
For the first factor Art(V_b^p)=p Art(V_b), whose digit is α b because the first-digit map U¹/U²→V_2/pV_2 is an equivariant isomorphism (full first break, both cardinalities Q). Its F_p-linear map must be F_Q-scalar multiplication since tame character a on input and output is the same and a runs through all F_Q^×.

For the two last factors, maps x↦Art(1+tilde x W₂^j) and x↦Art(1+tilde x W₂^(2Q−1)) into pV_2 are F_p-linear: products differ from addition by terms above conductor because both degrees exceed Q, and residue-lift changes by p are invisible. At tame a their input scalars are a^j=a^p and a^(2Q−1)=a respectively, whereas the connected target scalar is a. Thus their maps have forms β x^p and γ x. The last coefficient γ is nonzero by the exact final upper break and conductor, since the map on U^(2Q−1)/U^(2Q) is surjective. β may vanish; no nonvanishing assertion is required. Summing Artin contributions yields (1). This is a genuine individual local congruence, without canceling a global trace sum.

By the universal local-field theorem α,β,γ can be chosen once at fixed inert p,B and W₂ for the reference depth-one point of logarithm p; changing to an actual depth-two row multiplies all three by the same CM unit (depending on the translation-label convention), so the vanishing condition is unchanged. Only the actual global unit and its extracted residue digits depend on n,T.

The first c is precisely the residue of the nonzero characteristic-zero weight-p coefficient in the preceding Hecke-trace theorem. The later d,f involve exact multiplicative corrections, not simply raw Taylor coefficients, as the algorithm specifies. At level two this isolates a finite explicit p-adic relation between the three genuinely effective residues. Nonzero complex critical values alone do not prohibit (1); a new arithmetic assertion controlling the extracted residues would be needed. No arbitrary h2 singleton is excluded.

# Frobenius rationality of the universal inert level-two three-digit coefficients

31 December 2026. Tiny exact refinement of the inert three-digit relation, reducing its unknown scalar constants to F_p. Not a generic owner exclusion.

Let p>7 be inert, Q=p², and use the reference formal target H_* with logarithm p on the fixed Mordell curve E_B/Q_p. Its parameter is rational over Q_p. At torsion level two choose a primitive parameter θ₂. Its primitive torsion polynomial over Q_p is Eisenstein of degree d₂=Q(Q−1), and the full local torsion field is F₂=C_p(θ₂), C_p=Q_p(ζ₃) unramified quadratic, with [F₂:Q_p]=2d₂. These are the exact local conductor facts. Let t_* be one [p²]-preimage of H_*. Its degree over Q_p is Q² by the depth-one Eisenstein inverse theorem, and the splitting field is M_*=C_p(θ₂,t_*), with [M_*:F₂]=Q² by the full translation theorem.

It follows that the subfield J=Q_p(θ₂,t_*) has degree exactly d₂ Q²: it is at most this by the two polynomial degrees, and at least this because M_*=C_p J and [M_*:Q_p]=2d₂ Q². Consequently J∩C_p=Q_p and the nontrivial arithmetic Frobenius of C_p/Q_p extends to an involution σ of M_* fixing both θ₂ and t_*. In the torsion/translation labeling of V_2 by O_Cp/p² using θ₂, its conjugation action is coefficient Frobenius (CM conjugation): [a]θ₂ maps to [bar a]θ₂. This follows from the CM action over C_p and σ fixing θ₂; it induces x↦x^p on both V₂/pV₂ and pV₂. The choice of affine origin t_* is also fixed, though not required for the translation conjugation.

The tame-linearizing coordinate W(t) is defined over Q_p: Frobenius on C_p permutes its summands a^−1[a](t), because E is defined over Q_p and local CM endomorphisms are conjugated by the conjugation of their derivative a. Thus σ fixes W₂=W(θ₂) and acts on residue coefficients by x↦x^p. The inert tame idempotent uses the trace coefficients a^−1+a^−p and is invariant as well.

Now apply natural equivariance of local Artin reciprocity to the three digit maps constructed in the preceding note for M_*/F₂. They have forms x↦αx, x↦βx^p, x↦γx, respectively, with α,γ nonzero; coefficients live in F_Q. Since the input σ action fixes W₂ and sends x→x^p, and the output σ acts likewise, each map satisfies F(x^p)=F(x)^p. For scalar or Frobenius-semilinear forms this implies α^p=α, β^p=β, γ^p=γ. Therefore their universal reference constants belong to F_p (β may be zero). Scaling from the reference point to an actual row multiplies all three by one common nonzero CM unit modulo p; dividing that unit gives exactly the same necessary relation with F_p coefficients.

In particular every actual inert h=2 anti torsion-supported unit satisfies the extracted three-digit congruence
      b + β₀ d^p + γ₀ f = 0 over F_(p²),
with β₀∈F_p and γ₀∈F_p^×, fixed by p and B but not yet explicitly computed. No assertion about the existence of digits violating this actual congruence is made.