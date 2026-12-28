# Uniform polylogarithmic ordinary square-contact bounds for every fixed signed dyadic shift

A quantitative refinement of the [universal conditional recurrence theorem, especially §11](dyadic-conditional-universal-ordinary-square-recurrence.md). Analytic inputs are the Dedekind ERH (exact hypothesis used by Hooley's residual-index prime-factor tail, and the smoothed prime ideal theorem) and [Ogarko, arXiv:2612.36233v2](https://arxiv.org/abs/2612.36233v2), compact-kernel Wieferich bound. The theorem is an implication from those named results, not an independent proof of them. The result does not concern infinitely many wholly squarefree rows.

**Theorem.** There are absolute constants C,c>0 such that for every nonzero signed integer b (put B=max(3,|b|)), for every real X≥C(1+log B)^2, the interval [X/11−O(1), X] contains at least c X/log X distinct ordinary odd primes p∤2b (ordinary: 2^(p−1)≠1 modp²) for which the shifted family 2^n−b has recurring square divisibility. In particular there is such a prime p≪(1+log B)^2 and a positive actual exponent n≪(1+log B)^4 with p² | 2^n−b. For any fixed exact depth h≥2 an exponent n≪_h(1+log B)^(2h+2) can be chosen with v_p(2^n−b)=h. The constants are independent of the target b; no moving-parameter averaging is used. They are not numerically evaluated here and may be enormous due to the fixed radical-field menu and Ogarko asymptotic threshold.

## 1. A finite contact test of uniform density

Use the explicit rank-two local conditions proved in the earlier recurrence theorem and refinement. For odd target |b|>1, write |b|=d^h with odd positive primitive d>1. For positive target use contact of d itself; for negative odd h use contact of −d; for negative even h use the improved sufficient conditions from §11.1 of the linked recurrence theorem. They depend only on d and whether v2(h)=1 or ≥2; all are sufficient when every primary condition is met. The Haar measure of the full sufficient infinite local event is uniformly >.53506 (primitive cases stronger).

Fix an absolutely large finite odd-prime cutoff Y, to be chosen in §3 from the ERH tail of the residual index of 2. Require only the odd-local conditions at ℓ≤Y and the specified 2-primary condition. Truncate every t_ℓ=v_ℓ(p−1), ℓ≤Y including2, at a fixed large K, rejecting t_ℓ≥K. The Haar mass lost by these caps is at most Σ_{ℓ≤Y}1/φ(ℓ^K), independently of d. Choose K sufficiently large to make this loss <.001. Dropping all constraints at ℓ>Y can only increase mass. Thus the finite-primary cylinder T_b has Chebotarev density δ_b>.534 (take this weaker safe constant). No GRH is needed for its qualitative finite density.

Every p∈T_b that is not an actual tame contact for b must fail a sufficient odd-primary condition at ℓ>Y, which implies ℓ divides i_p=[F_p^×:<2>]. All finite-primary statements, including the improved negative-even branch, can be expressed as a finite Boolean formula of complete-splitting conditions in Galois Kummer fields. For instance t_ℓ exact is split in Q(ζ_{ℓ^t}) but not the next cyclotomic field, and min(t_ℓ,v_ℓ(x)) or min(t_ℓ,v_ℓ(y)) is determined by splitting in Q(ζ_{ℓ^j},2^(1/ℓ^j)) or the analogous d-root field. The additional negative-even case H=1, a=j, y≡2^(j−2) mod2^(j−1) amounts to v2(y)=j−2; H≥2 added odd y means v2(y)=0. For the negative primitive root use the analogous (−d)-root fields; they lie in the compositum below with extra roots of unity. The signed target and power transfer are exact as in the earlier proof. All Boolean complexity is bounded absolutely after fixed Y,K.

## 2. Uniform smoothed Chebotarev estimate with moving target height

All fields in the finite test lie in the Galois field
 L_d=Q(ζ_{2M},2^(1/M),d^(1/M)),
where M is a fixed integer divisible by every ℓ^K with ℓ≤Y. The degree is at most a constant depending only on M. Its discriminant satisfies log|D_{L_d}|≪_M(1+log d). One elementary proof: the three displayed algebraic integral generators have conjugates bounded respectively by 1, 2 and d. Select an integral linear combination with coefficients bounded solely by the degree that separates its distinct embeddings (avoid each of the finitely many proper equal-value rational hyperplanes by a bounded integer-box argument). This generates L_d by the primitive element theorem. All conjugate differences then have absolute value O_M(d+1); the discriminant of its minimal polynomial, hence |D_{L_d}|, is at most (C_M(d+1))^C_M. For any intermediate subfield K', the discriminant tower formula gives log|D_{K'}|≤log|D_{L_d}|. This also covers composita of all subfields in any Boolean term.

Let G≥0 be a fixed smooth function with compact support in (0,∞), to be chosen below. If E/Q is Galois of bounded degree D, under ERH the prime ideal explicit formula gives
 Σ_{𝔭 in E} Σ_{m≥1}(log N𝔭) G((N𝔭)^m/Z)
 = Z ∫G(t) dt + O_{D,G}(sqrt(Z)(1+log|D_E|)).
Here the stated smoothed estimate avoids the usual extra log Z factor from a sharp prime-counting cutoff. To justify it, write the Mellin transform \hat G(s)=∫G(t)t^(s−1)dt, rapidly decaying on every fixed vertical strip. The standard Dedekind-zeta explicit formula contributes the pole at1 as Z\hat G(1), zeros ρ as −Z^ρ\hat G(ρ), and gamma/trivial terms bounded by constants times (D+log|D_E|)(1+log Z), which are absorbed by the stated error for Z≥2. ERH puts all nontrivial zeros at Reρ=1/2. The usual zero count on each unit-height interval, O(log|D_E|+D log(3+|Imρ|)), and rapid decay sum their absolute contribution to O_G(sqrt(Z)(log|D_E|+D)). Equivalently this follows by shifting the Mellin integral of −ζ'_E/ζ_E and using the functional equation on the left; all constants depend only on D,G. This is a standard explicit formula with fixed smooth compact weight, no growth of the field degree.

Divide by D to count completely split rational primes. For unramified p in a Galois field, the only prime ideals of norm p occur at completely split p and there are D of them. All other prime ideal contributions have norm power p^j, j≥2, so p≤C_G sqrt Z. For each such p at most O_D(log Z) total weight can occur, since m≤O(log Z/log p); Chebyshev bound π(C sqrt Z)≪sqrt Z/log Z makes their total O_{D,G}(sqrt Z). Ramified p with norm p terms contribute O_D(log|D_E|), and higher powers were already bounded. Thus
 Σ_{p split in E} (log p)G(p/Z)
 = Z∫G/D + O_{D,G}(sqrt(Z)(1+log|D_E|)).
Omitting any primes ramified in the full L_d incurs O_G(log|D_{L_d}|) as well.

A finite Boolean formula in splitting indicators is exactly a finite linear combination of products of these indicators. For primes unramified in L_d, a product equals the splitting indicator of the corresponding Galois compositum. The number of terms and coefficients depend only on the fixed menu Y,K (and finitely many choices of sign/branch), not on b. Summing the last estimate and using the discriminant bound yields the uniform estimate
 Σ_{p∈T_b} (log p) G(p/Z)
 = δ_b Z∫G(t)dt + O_{Y,K,G}(sqrt(Z)(1+log B)).
The coefficient of the main term is exactly the finite Chebotarev/Haar density by the same splitting-indicator identity. This is the key uniformity in the actual fixed integer target.

## 3. Subtract native primes and omitted large-index contacts

Use the previous compact kernel F(t)=max(0,min(11t/12−1,t/3,1−t/12)), supported on [12/11,12], max F=4/5, integral I=1728/385. Ogarko v2 Proposition 7.1 supplies, for integer Z→∞, Σ_{p native} F(p/Z)log p≤(R+o(1))Z with R/I<.5254231. Choose one fixed nonnegative smooth minorant 0≤G≤F with ∫G>.999 I. Such a smooth compact minorant exists, since F is continuous, nonnegative, piecewise linear and compactly supported (cut out tiny endpoint neighborhoods and smooth with a small buffer). No target dependence in G.

The ERH Hooley large-prime-index-factor estimate for the single base 2 says
 lim_{Y→∞} limsup_{x→∞} π({p≤x : ∃ prime ℓ>Y dividing i_p})/π(x)=0.
Choose the fixed Y in §1 so that the inner limsup is <10^(−4), then choose K as above. This tail is independent of d and b. For all sufficiently large Z the primes below 12Z from this tail have total G-weight at most .002 Z (bound each summand by (4/5)log(12Z), use PNT and the strict limsup). Thus all omitted actual contact failures in T_b can be subtracted at this cost.

Every ordinary prime surviving both subtractions is an actual tame contact for the target. Its weighted sum is at least
 ( .534·.999 I − R − .002 − o(1)) Z
              − O(sqrt(Z)(1+log B)).
The positive margin .534·.999−.5254231 > .008 guarantees the coefficient exceeds a fixed positive constant after the .002 loss. All fixed asymptotic and numerical constants are absolute. Choose a single large C0 so that for Z≥C0(1+log B)^2 every uniform error and fixed-threshold loss is smaller than half the margin. The resulting surviving sum is ≥c0 Z. Since G≤4/5 and p≤12Z, at least c1 Z/log Z ordinary actual tame contacts occur in the support [12Z/11,12Z]. Set Z=floor(X/12) to conclude the theorem for every X beyond the stated threshold, adjusting C,c.

For unit target ±1 the prior density computation gives a higher fixed tame density and the same kernel argument (the negative unit's 2-primary cap is adequate), so these cases fit the uniform statement; alternatively p=3 suffices for the individual exponent bound. For even b=2^v b0 with odd signed b0, apply the interval theorem to b0 and shift n by v; v≪log B, and the prime set avoids p|b iff it avoids p|b0 and p=2. The prime interval lower bound is unaffected.

## 4. Actual recurrence and exponent sizes

At an ordinary p with tame contact b modp, d_p=ord_p(2), ord_{p^j}(2)=d_p p^(j−1). The unique p-adic exponent lifting of the tame phase supplies a congruence modulo d_p p for p² divisibility. Choose its positive representative n≤d_p p<p², and for exact depth h≥2 choose a lift with p^h but not p^(h+1) divisibility, in a residue modulo d_p p^h. This always exists (exactly one of p possible next lifts has deeper divisibility); choose n≤d_p p^h<p^(h+1). For even shifts add v. Taking X at the uniform threshold ≪(1+log B)^2 gives the claimed bounds. Varying X gives infinitely many distinct ordinary contacts and infinitely many actual recurrence rows as before.

Scope: new quantitative actual recurrence for each arbitrarily large fixed shift, uniform polylogarithmic bound on first ordinary witness and exponent. Uses named ERH/Ogarko inputs only, with effective Chebotarev uniformity through a fixed finite menu, and no assumption on distribution of Fermat quotients beyond the cited global compact inequality. The theorem still says nothing about existence of infinitely many wholly squarefree values.
