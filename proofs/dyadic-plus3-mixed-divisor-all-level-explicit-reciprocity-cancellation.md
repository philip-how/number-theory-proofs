# All-level explicit LT cancellation of the moment-balanced mixed divisor Artin bank

31 December 2026. Completes the all-level moment-balanced non-torsion divisor route. We prove the exact finite-level actual Kummer pairing of the specialised norm-distributed torsion ratios by the generalized Hilbert formula; it cancels the independently computed torsion norm deformation through every precision. Thus this whole genuine mixed-divisor family gives no local contradiction at any p-power level. No generic owner exclusion.

Use the earlier all-level mixed-divisor norm theorem. At connected CM prime let C₀ have residue size q₀=p^f₀ with f₀=1 split or2 inert, F/C₀ the unramified local base, σ its q₀-Frobenius, ϖ the CM LT uniformizer reducing to q₀-Frobenius, and p=κϖ with κ a unit. The actual formal target H=P−S has logarithm ℓ∈pO_F of exact depth one. Let L_k=F(E[ϖ^k]), Q_k primitive connected torsion with parameter θ_k, and d_k=(q₀−1)q₀^(k−1). Fix a prime-to-p torsion-divisor function f over F and torsion evaluation basepoints Z₀=O, Z₁=S₀ of order two, away from its divisor. Set g(t)=f(Z₀+t)/f(Z₁+t), analytic unit near the origin, and D=(invariant derivative of log g)(0)=Dlog f(Z₀)−Dlog f(Z₁)∈O_F.

We shall prove the exact [p^k]-Kummer translation coefficient, in the label based on Q_k:
 Art_P(g(θ_k))
    = p^(−k) Tr_(F/C₀)[ ℓ(ϖ^k σ^k D − ϖ^(k−1) σ^(k−1)D) ]
                                                mod p^k O_C₀.   (1)
This is a precise finite formula, not just an appeal to complex special-value nonvanishing or an unspecified unit scalar.

## 1. Norm-distributed derivative sum

On prime-to-p torsion, [ϖ] acts as σ exactly by reduction injectivity. By the divisor pushforward/norm identity already proved, for every j≥0
 ∏_(R∈E[ϖ^j]) g(t⊕R) = (σ^j g)([ϖ^j]t).
If we normalize g(0)=1, the identity may acquire a nonzero constant independent of t, which is irrelevant below. Base F^× constants have zero actual connected Artin image at every k: they are fixed by the full tame scalar group and the translation module has a scalar a with a−1 a unit. Thus we may normalize g(0)=1 for the explicit Hilbert calculation. Write 𝒟=(1/log_F'(X)) d/dX for the invariant derivative in a formal LT coordinate. Differentiating the product at t=0 gives
 Σ_(R∈E[ϖ^j]) 𝒟 log g(R) = ϖ^j σ^j D.
Subtract the j=k−1 case:
 Σ_(R exact level k) 𝒟 log g(R)
                = ϖ^k σ^k D − ϖ^(k−1) σ^(k−1)D.      (2)
This algebraic derivative identity does not evaluate a p-adic logarithm of a torsion parameter itself.

## 2. Exact finite explicit reciprocity computation

Use a tangent-one integral LT isomorphism for which [ϖ](X)=ϖX+X^(q₀), and write ξ_k for the corresponding parameter of Q_k. Denote the actual formal coordinate of H in this isomorphic group by β. Set
 Z(X)=[ϖ^(k−1)](X),   b=β/(−ϖ)∈O_F,   β(X)=b Z(X)^(q₀−1).
Indeed Z(ξ_k) is primitive level-one torsion and Z(ξ_k)^(q₀−1)=−ϖ, so β(X) evaluates to β at ξ_k. At lower-level torsion roots it evaluates to 0, and at every primitive level-k torsion root it evaluates to β.

Apply the generalized Hilbert pairing formula for odd p in Fesenko–Vostokov, Local Fields and Their Extensions, Ch. VIII §2.4, https://ivanfesenko.org/wp-content/uploads/2021/10/vol.pdf (text extraction lines 10270–10316), using α(X)=g(X). The result for the [ϖ^k]-translation label is [Tr Res(Φ/s)](ξ_k), with
 s(X)=[ϖ^k](X),
 Φ=(g'/g) l_F(β) − l_m(g) [(Δ/ϖ)log_F β]',
 l_F=(1−Δ/ϖ)log_F,    l_m=(1−Δ/q₀)log.
Δ raises X to X^(q₀) and applies σ to unramified coefficients. The formal group logarithm and g are taken in the chosen LT coordinate; 𝒟 denotes its invariant differential operator as above. This is the same arithmetic Artin convention and formula rigorously evaluated at k=1 in the preceding compensated note.

The residue can be evaluated by summing over the q₀^k simple torsion roots r of s. For each root s'(r)=ϖ^k log_F'(r), by differentiating log_F([ϖ^k]X)=ϖ^k log_F X and using s(r)=0. Therefore
 Res_X(Φ/s) = ϖ^(−k) Σ_(r∈E[ϖ^k]) [Φ(r)/log_F'(r)].      (3)
This identity first holds for polynomials by partial fractions (the coefficient of X^−1 outside all the roots equals the sum of simple residues). The canonical p-adic Laurent expansion in the Hilbert formula is the expansion outside all torsion roots, where |r|≤|ξ_k|<1. Approximate Φ by polynomial truncations on any closed disk of radius strictly between |ξ_k| and 1; each series in Φ converges there, since integral power series, formal group log (integral derivative) and p-adic log of a constant-one integral unit have coefficients of valuation bounded below by −O(log n). Derivatives preserve convergence on a slightly smaller such disk, and Δ preserves it. The partial-fraction identity then passes to the limit; equivalently the Laurent coefficient converges in that annulus. This justifies (3) without an unsupported residue manipulation.

Expand the summands of (3) as
  (𝒟 log g)(r) log_F(β(r))
   − (𝒟 log g)(r) [(Δ/ϖ)log_F β](r)
   − l_m(g)(r) · 𝒟[(Δ/ϖ)log_F β](r).                 (4)
The first term sums to ℓ times (2), because β(r)=β precisely at primitive level k, and 0 at every lower level. We now prove that BOTH correction terms are zero modulo p^(2k) before the factor ϖ^(−k) in (3), with explicit valuation bounds.

For each nonzero torsion root r, v_p(r)≥1/d_k. Set y=r^(q₀) and note [ϖ](r)=ϖr+r^(q₀). The ordinary difference y−[ϖ](r)=−ϖr has valuation 1+v_p(r); the formal difference δ=y⊖[ϖ](r) has identical valuation because formal subtraction is ordinary difference times an integral unit on the open disk. Since [ϖ^k](r)=0, Z(y)=[ϖ^(k−1)]δ thus has valuation k+v_p(r): on depth>1 the formal logarithm is an isometry and multiplication by ϖ raises depth by one. At r=0 all relevant Δ β terms vanish. Therefore at every nonzero root
 v_p(β^σ(y)) ≥ (q₀−1)(k+v_p(r)),
 v_p([(Δ/ϖ)log_F β](r)) ≥ (q₀−1)k−1.
The invariant log derivative 𝒟 log g(r) is integral, since g is an analytic integral unit. With q₀≥11 (p>7) this second term in (4) has valuation ≥2k.

For the third term, differentiation of the Δ expression gives, up to integral-unit factors,
  ϖ^−1 q₀ r^(q₀−1) · (Z(y))^(q₀−2) · Z'(y).
The derivative Z' has valuation k−1 by the invariant differential identity; all other normalizing log_F' ratios and b,q₀−1 are integral units. Thus
  v_p(𝒟[(Δ/ϖ)log_F β](r)) ≥ (q₀−1)k+f₀−2.
It remains to bound the possibly ramified logarithm l_m(g)(r). For g(0)=1 and integral coefficients, v_p(g(r)−1)≥v_p(r)≥q₀^(-k), and the log series term n has valuation ≥n q₀^(-k)−v_p(n)≥−f₀ k (if n<p^(f₀k) this is immediate; otherwise x=n/p^(f₀k)≥1 gives x−log_p x≥0). At r^(q₀) the analogous bound is −f₀(k−1), so after division by q₀,
       v_p(l_m(g)(r))≥−f₀k.
Hence the third term has valuation at least (q₀−1−f₀)k+f₀−2, again ≥2k for q₀≥11, f₀∈{1,2}. At r=0 the Δ derivative vanishes, so no exception. This proves both correction sums vanish modulo p^(2k); trace on the unramified base preserves the required divisibility.

Combining (2)–(4), the [ϖ^k]-Kummer coefficient is congruent modulo ϖ^k to
  ϖ^(−k) Tr_(F/C₀)[ℓ(ϖ^k σ^k D−ϖ^(k−1) σ^(k−1)D)].
The actual [p^k]-division preimage is obtained from a [ϖ^k]-preimage by the CM unit [κ^−k] (p=κϖ), and its translation label is accordingly multiplied by κ^−k. Thus the coefficient is exactly (1), with the same arithmetic reciprocity sign as the k=1 computation. Returning to P rather than H only adds an invertibly divisible rational two-torsion shift and does not change the map.

## 3. Consequence for the actual mixed bank at every level

Apply (1) to each specialised torsion ratio u_i⁰=f_i⁰(Q_k)/f_i⁰(Q_k+S₀) with D=D_i. The actual u_i have exactly the same local Art_(P_i) by the previous conductor comparison (their deformation is at absolute depth≥1, above connected conductor 2q₀^(k−1)). Summing (1) gives
   Σ_i Art_(P_i)(u_i)
     = p^(−k) Tr Σ_i ℓ_i(ϖ^k σ^k D_i−ϖ^(k−1)σ^(k−1)D_i).
The independently established torsion-norm deformation formula for the genuine non-torsion divisor u_Q gives EXACTLY the negative of this coefficient for Art_(Q_k)(u_Q), through the full precision p^k. Hence
      Σ_i Art_(P_i)(u_i)+Art_(Q_k)(u_Q)=0
pointwise on every connected local axis, at every p-power level. The opposite split axis is already trivial as in the preceding theorem: these inputs are units there and the actual opposite CM division on P_i is locally split. The result holds for the actual reciprocal pair as well as the single-point stencil.

Thus the complete moment-balanced vector principal-divisor bank, despite genuine non-torsion support and exact exterior cancellation without extra torsion, is an all-level local reciprocity identity. Increasing the division level or nonlinear stencil width does not create a new Artin obstruction from this bank. Any successful route must break out of this exact norm/deformation mechanism. No arbitrary h2 singleton owner is excluded.