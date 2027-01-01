# Actual Fermat second-CM orbit has rank two over every CM local order at all owner depths

1 January 2027. This removes the exact-depth-two restriction in the prior rotated-point independence theorem using a genuinely actual denominator height at 2, independent of the magnitude of the owner. Its all-layer local determinant then gives an exact doubled second-CM unramified quotient (not merely a containment). It does not exclude any individual owner.

Let n be a positive multiple of 8, tending to infinity; write s=2^{n/8}, u=s², u⁴+1=2^n+1=Tz², T positive squarefree and z positive integer. Let K=Q(ζ8), ζ=ζ8, i=ζ², δ=ζ+ζ³=√−2 and O₂=Z[δ]. The fixed curve E'_1:y²=x³−4x²+2x has CM differential δ; its quadratic twist E_T:y²=x³−4T x²+2T²x has the four points

    P_j=(T(1+s_j²)²/s_j², T² z(1+s_j²)/s_j³),
    s_j=ζ^j s, j=0,1,2,3.

The exact point substitution and CM identification are those of the previously audited second-CM theorem. Untwist over K'=K(√T), degree at most 8, where

    x_j=(1+s_j²)²/s_j²,
    y_j=√T z(1+s_j²)/s_j³.

Every point has canonical height O(n), uniformly in T,z,n: its x-coordinate on the fixed curve has height O(log s)=O(n), and the fixed-curve height comparison applies.

**Theorem 1.** For every sufficiently large n as above, uniformly for every prime p>n, the four-point Z-span has rank FOUR modulo pE_T(K). It equals the free rank-two O₂-span of P_0,P_1, with exact relations

    P_{j+2}=[δ]P_{j+1}+P_j,    P_{j+4}=−P_j.

In particular the two fixed points P_0,P_1 are independent modulo each CM prime factor of p, including all actual native owners p with ord_p(2)=2n, at every contact depth.

## 1. Exact relation and rational independence

At the unique place of K above 2, normalized v₂(s)=n/8. Since Tz²=2^n+1≡1 mod8 and z odd, T≡1 mod8, hence √T is already in Q₂. Thus either choice of √T embeds K' into the same fixed local field Q₂(ζ8). The common √T z is one choice of ±√(1+s⁸).

All four untwisted points lie in the formal group at infinity of the integral fixed Weierstrass model E'_1 (good reduction at 2 is not required): their formal parameters have depth n/8. Regard the local parameter w as varying near zero, with the analytic square root of 1+w⁸ of constant term 1. The coordinates

    x(w)=w²+2+w^{−2},
    y(w)=(1+w²)√(1+w⁸)/w³

satisfy the curve equation and their invariant differential is exactly

    dx/(2y)=(w²−1)/√(1+w⁸) dw.

Therefore their formal elliptic logarithm, with one fixed sign for all rotations, is

    G(w)= integral from 0 to w of (a²−1)/√(1+a⁸) da.

The formal group log is injective on all parameters of depth >1 at 2. The binomial series for (1+w⁸)^{−1/2} has coefficient at w^{8k} of 2-adic valuation ≥−2k, since the coefficients are (−1)^k binom(2k,k)/4^k. Integration divides by the odd exponents 8k+1 and 8k+3, so it does not reduce the 2-adic valuation. In particular the series converges for our w, G(w)=−w+w³/3 plus terms with valuation ≥9v₂(w)−2, and the first term has exact least valuation.

The only exponents in G are 1 or3 modulo8. For each such exponent ℓ,

    (ζ^ℓ)²−δ ζ^ℓ−1=0,

since ζ,ζ³ have sum δ and product −1. The exact recurrence of G(ζ^j s) follows termwise. The endomorphism [δ] acts on the formal log by δ, with our choice of sign of the CM differential. Formal log injectivity proves the exact equality of points at this completion and hence globally (twisting commutes with the CM endomorphism). The second relation follows directly from the coordinates. In particular [δ]P_1=P_2−P_0 and [δ]P_0=P_3+P_1. Thus the Z-span of the four points equals the O₂-span of the first two.

Unlike the factorial orbit, s is rational, so there is no cyclic parameter Galois action. Instead use the four distinct rational characters of Gal(K/Q)≅C₂×C₂. P_0 is rational. P_2 has rational x-coordinate and a purely imaginary y-coordinate (i times a nonzero rational number), so its point changes sign exactly under automorphisms that change i. Both are nontorsion, by the nonzero deep 2-adic G(s) and G(i s). The endomorphism [δ] is transformed by the quadratic character of Q(√−2), so the four vectors P_0,[δ]P_0,P_2,[δ]P_2 in E_T(K)⊗Q belong respectively to the four distinct quadratic-character eigenspaces (trivial, χ_{−2}, χ_{−1}, χ_2). Each is nonzero. They are consequently Q-linearly independent, and the exact recurrence makes the original four P_j Q-independent too.

## 2. Actual 2-adic denominator height excludes every hypothetical relation

Suppose the image of this Z-span modulo pE_T(K) had F_p-rank at most3. Pigeonhole in a four-dimensional integer box of side floor(2p^{3/4})+1 gives a nonzero integer vector a=(a_0,...,a_3), each |a_j|≤2p^{3/4}, with

    P=Σ [a_j]P_j=[p]R,    R∈E_T(K).

R and P are nontorsion by rational independence. The canonical height triangle inequality and multiplication law give

    ĥ(R)=p^{−2} ĥ(P) ≪ n/√p.

The untwisted R' lies on the fixed E'_1 in a number field of degree≤8. A positive uniform Northcott floor for non-torsion canonical heights on this fixed curve therefore excludes p>C n², with an absolute sufficiently large C. We may assume p≤C n² and log p=O(log n).

Set S=Σ a_j ζ^j, a nonzero algebraic integer of K since the four monomials are a rational basis and a is nonzero. Its absolute norm has logarithm at most 4 log(Σ |a_j|)=O(log p). Since 2 is totally ramified in K,

    v₂(S)=v₂(Norm_K/Q S)/4 = O(log p)=O(log n).

All four points lie deep in the formal group at 2 on the untwist, and the sum P' also lies there. Its logarithm is, up to the common sign,

    Σ a_j G(ζ^j s) = −s S + error,

where the error has valuation at least 3n/8 (the a_j are integers). The leading term has valuation n/8+v₂(S)=n/8+O(log n), strictly smaller for large n. Therefore

    v₂(log_E(P'))=v₂(t(P'))=n/8+v₂(S).

Here equality of valuations of the formal log and parameter holds in the deep injective domain; the sum is in that same domain because it is a formal subgroup.

The local field of R' at either chosen embedding of K' above 2 is the fixed Q₂(ζ8), since √T∈Q₂. On the fixed integral model E'_1, the quotient E'_1(Q₂(ζ8))/E_1(Q₂(ζ8)) by its first formal group is a finite group of FIXED order. This standard fact holds also for bad reduction (alternatively compactness and openness of the formal subgroup). For n sufficiently large and p>n, its order is prime to p. Since [p]R'=P' lies in the formal subgroup, R' is itself in the formal subgroup. On any positive-depth parameter, the integral formal endomorphism [p](t)=pt+O(t²) has unit linear coefficient at 2 and preserves depth. Thus

    v₂(t(R'))=n/8+v₂(S),  v₂(x(R'))=−n/4−2v₂(S).

The single selected completion already contributes a fixed positive multiple of n to the absolute logarithmic height of x(R') (local degree weight at least 1/8); at every place the remaining contributions are nonnegative. Therefore the fixed curve comparison gives ĥ(R')≫n, contradicting ĥ(R')=ĥ(R)=O(n/√p)=o(n) uniformly for p>n. This proves rank four and hence the rank-two O₂/pO₂ freeness. For ramified p=2 this statement is not used; all primes p>n here are odd and O₂/pO₂ is étale, so restriction to each factor gives independent P_0,P_1 as asserted.

## 3. Exact all-layer doubled local inertia at the actual native p

Now assume actual ord_p(2)=2n and exact h=v_p(2^n+1)≥1. In particular p≡1 mod16 and splits in K. Write h=2b or 2b+1. Choose λ above p in O₂, and the two K-places v,v' over its connected K₂-place, exchanged by τ:ζ↦ζ³. Let L_e=K(E_T[λ^e]) and M_e=L_e([λ^e]^{−1}P_0,[λ^e]^{−1}P_1). The full connected torsion scalar group is (O₂/λ^e)^×, from the prior audit (also on the odd quadratic twist). Its tame scalar minus one is invertible for some element. Theorem 1 and the standard Sah/Nakayama argument therefore give full global translations

    Gal(M_e/L_e)=(O₂/λ^e)^2 ≅ (Z/p^e)^2

at every level e. This time no local first-layer independence assumption or height cutoff is needed.

At v and v' the rotated points reduce to simple nonzero order-two points on the good untwist. The local translated formal elliptic logarithm, divided by the common positive-depth factor √T z/u^{3/2} on the untwist, has nonzero first residue digit

    L_j=ζ^{−3j}(1+i^j ξ)/[4(1+X_j)],
    ξ=u mod p primitive order8, X_j=i^j ξ+(i^j ξ)^{−1}.

Indeed the coordinate y vanishes to depth h/2 and the invariant differential coefficient of dy at the corresponding simple root 2+X_j is 1/[4(1+X_j)]. The remaining terms have strictly higher valuation. In the even case √T is a unit in the unramified good comparison extension; in the odd case it is the ramified quadratic anti-invariant factor. The two local rows for P_0,P_1, with this same common factor, are (L_0,L_1) and (L_0,L_3) under comparison by τ. The prior exact determinant proof gives L_0(L_3−L_1)≠0: equality L_1=L_3 would imply ξ^{−1}(1−ξ³)=0. In particular their first normalized digits remain independent at EVERY h, not only when h=2.

To pass from these digits to exact relative inertia, use the prior all-depth local CM division calculation in its rank-one form. In the even case, the good formal logarithms over each local base have integral valuations and the translated local formal module is λ times the local O₂,λ-module of rank one. Divide both point logs by λ^{b−1}; the resulting formal points have depth one, and every local formal point is a unique completed O₂,λ-multiple of any selected depth-one generator. The rational order-two translates have unique λ-division and play no role. In the odd case work on the ramified quadratic good untwist: the rational twisted points after their local rational order-two translates have anti-invariant formal logs in √T O₂,λ, a rank-one completed module; divide by λ^b to obtain depth one-half generators. Again the local translated points are completed scalar multiples of a chosen such generator. Their first coefficient ratios modulo λ are exactly the normalized residue ratios just computed. The completed scalars can be replaced by O₂ scalars modulo any required λ^e, because λ^e-divisible local differences have trivial level-e Kummer symbol. The rank-one local calculation proves that the selected generator at depth one (respectively one-half) has full totally ramified λ^e translations over its connected torsion field, and that the actual P_j has image multiplied by λ^{b−1} (respectively λ^b). This calculation includes ramified quadratic untwist and descent in the odd case, as established in the earlier all-depth proof.

Consequently set d=min(e,floor((h−1)/2)). The two exact connected-place relative inertia groups of M_e/L_e are scalar multiples of two rows in (O₂/λ^e)^2, each multiplied by λ^d, with residues of the underlying rows proportional to (L_0,L_1) and (L_0,L_3). If d=e both groups are zero; otherwise the determinant is a unit, so together they generate EXACTLY λ^d (O₂/λ^e)^2. Each place has the full projected rank-one local group, not a diagonal cancellation. Because L_e/K has full scalar inertia at each connected K-place, there is a unique place above each v or v', and this accounts for all ramified p-places. At nonconnected p-places λ is étale with unit derivative on the corresponding translated formal points. At every odd q|2^n+1 and at 2 the joint points satisfy the same splitting argument as the prior audited rotated bank; at q∤2p the torsion comparison and good reduction give no other relative ramification. These statements hold at every h and e. We do NOT include the earlier P_0-specific opposite predecessor u+1 in the common rotated S bank.

It follows that the canonical largest everywhere-unramified subextension inside M_e/L_e, splitting every place above the actual own-side bank 2(2^n+1) and all places above p, has exact degree and group

    (O₂/λ^d)^2 ≅ (Z/p^d)^2.

All induced quotients are compatible with level transition. At h=2 the prior independent two-place first-digit S-unit condition is recovered. At h≥3 the doubled unramified module is a new all-depth consequence, not an arbitrary owner exclusion. The analogous other half λ̄ follows by complex conjugation; combining with the earlier distinct-character joint CM compositum can amplify its second-CM contribution, with the same common bank but no new cross-field ramification assumption. No class upper bound or violating explicit S-unit is established.
