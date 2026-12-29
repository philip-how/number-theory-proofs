# Mirror cubic maximal order and generator height gap at an actual +3 singleton

AI-assisted partial theorem, 29 December 2026. This constructs a different cubic field from the fixed +3 sequence, with quadratic resolvent Q(sqrt(-3T)) or Q(sqrt(-6T)), rather than Q(sqrt(-T)) in the earlier [cubic conductor transfer](dyadic-plus3-cubic-conductor-owner-transfer.md). The actual repeated prime controls an explicit maximal integral basis and its index form; small p-index-free representations are forced to have exponentially large coordinates and house. This is not a proof that the mirror field is monogenic or that the actual square owner cannot occur.

## 1. Actual singleton, mirror cubic and exact local basis

Suppose
    2^n+3=p²T
with p>3 prime, p∤T, T positive squarefree. Put
    n=2m:     d=3, X=2^m,     δ=1,
    n=2m+1:   d=6, X=2^(m+1), δ=2.
Then X²+d=δ p²T. Define
    G(Z)=Z³+3d Z+2d X,     H=Q(θ), G(θ)=0.
For all sufficiently large m this is irreducible: a rational root is an integer, necessarily negative, so its absolute value R>0 would satisfy
    R(R²+3d)=2d X.
Both factors on the left have odd parts dividing the fixed odd part of 2d. If v₂(R) is bounded, this bounds R; otherwise v₂(R²+3d)=v₂(3d) is fixed and its bounded odd part bounds R²+3d, hence R. The right side is unbounded. A reducible monic cubic would have a rational root. The cubic has one real embedding and a complex conjugate pair, since G is strictly increasing on the real line.

Its polynomial discriminant is
    disc G=−108 d²(X²+d)=−108 d²δ p²T.
At 3 the polynomial is Eisenstein: v₃(3d)=2 and v₃(2dX)=1, so the local index is zero and the field discriminant exponent is 5. At a prime l>3 dividing X²+d, the cubic modulo l has double root −X and simple root 2X, because
    G(−X)=−X(X²+d),   G'(−X)=3(X²+d).
The simple root has unit derivative. Hensel splitting as a linear times a quadratic local algebra gives quadratic discriminant squareclass equal to disc G, since the factor-resultant is an l-unit square in the discriminant formula. The maximal local discriminant exponent is therefore v_l(X²+d) mod 2. The index exponent of Z[θ] is floor(v_l(X²+d)/2). At other l>3 there is no index. Thus the only odd index prime is the singleton p, with exponent 1.

At 2, in the even-row case the reduction is Z(Z+1)^2 with unit-resultant linear/quadratic decomposition. The quadratic squareclass is −3T, a dyadic unit congruent 7 mod8 since T≡3 mod8 for n≥3. The quadratic discriminant exponent is 2, equal to v₂(disc G); hence no dyadic index. In the odd-row case the Newton polygon has one linear segment of slope −(m+2) and one length-two segment of slope −1/2 (the valuations of constant and linear coefficients are m+3 and 1). The linear root is also seen by substituting Z=2^(m+2)Y, dividing by 2^(m+3), and using the simple root of Y+1 mod2. The remaining quadratic has squareclass −6T of valuation one at 2, so its dyadic discriminant exponent is 3, whereas v₂(disc G)=5. Hence the index at 2 equals 2. In particular
    [O_H:Z[θ]]=J=δ p,
    disc(H)=−972 T   (n even),  or  −1944 T   (n odd).
Here −1944T has squareclass −6T, not −3T.

Choose integer r≡−X modp of size |r|≤2p, even if n odd (this is always possible because p odd). Put
    β=(θ−r)(θ+2r)/J = (θ²+rθ−2r²)/J.
At p, the double-component roots each differ from −X by valuation 1: the Taylor polynomial about −X has constant and linear coefficients of exact valuation 2, quadratic coefficient −3X a unit, and cubic leading coefficient 1; its two positive-valuation roots have slope −1 and the simple root slope 0. The simple root is congruent to 2X modp by Hensel. Thus (θ−r) is p-divisible in the double component and (θ+2r) p-divisible in the simple component, proving β p-integral. At 2 for odd n, θ²/2 is integral in both local components by the Newton slopes, and r is even, so β is also 2-integral there. Elsewhere its denominator is a unit. Therefore β is integral and {1,θ,β} is a basis of the maximal order: its rational determinant relative to {1,θ,θ²} is 1/J, exactly  reciprocal of the already computed index.

For any nonrational integral ψ=w+u θ+v β (w,u,v integers), put A=J u+r v, B=v. Pair differences give the exact index form
    I(ψ)=[O_H:Z[ψ]] = |G(A,B)|/J²,                            (1)
    G(A,B)=A³+3d A B²+2d X B³.
Indeed θ has trace zero, so β_i−β_j=(θ_i−θ_j)(r−θ_l)/J for the remaining l. The norm of A−B θ is G(A,B); comparison of discriminants gives (1). If v=0, I(ψ)=J|u|³, divisible by the actual owner p.

## 2. The angular congruence is the mirror maximal index form

This explains the binary cubic arising from the [actual angular inequality](dyadic-plus3-pointwise-owner-angle-depth.md), for the even case (and the same rational transformation holds in the odd case before dyadic saturation).

Use s=√(-d), η=X+s and actual integral equality ρ² Γ=h₀η, where ρ=a+bs generates the oriented owner in the imaginary field (or its product with the ramified dyadic ideal in the nonprincipal odd case), Nρ=κp, Γ=c+e s. Here κ=h₀=1 in the even or principal odd cases; κ=h₀=2 in the nonprincipal odd case at depth two, using the choice in the angular proof. Thus
    2ab c+(a²-d b²)e=h₀,
    (a²-d b²)c−2dab e=h₀ X.
For λ=u+v s write ρ barλ=A₁+B₁s and λ²Γ=J₁+I₁s. The integer binary cubic
    K(u,v)=A₁ I₁+2B₁ J₁
is precisely the quotient (h₀ (Nλ)²+d B₁² I₁)/A₁ when A₁≠0, by the original imaginary-coordinate identity. Its explicit polynomial is
    (2bc+ae)u³−3dbe u²v+3dae u v²+(2ad c−d²be)v³.
Substituting λ=ρ(U+V s) gives A₁=κp U,B₁=−κp V and λ²Γ=h₀η(U+V s)², hence the exact polynomial transformation
    K(ρ(U+V s))=κ p h₀[U³+3d U V²+2dX V³].
Equivalently
    K(u,v)=h₀/(κp)² · G(A₁,−B₁).                           (2)
The linear change (u,v)→(A₁,−B₁) has determinant κp. The discriminant scaling (degree-three binary form, power six of determinant; power four of scalar) yields
    disc K=−108 d² h₀² NΓ.
In the even singleton case NΓ=T and this is exactly disc(H). More explicitly ρ is primitive in Z[s] since Nρ=p, so complete ρ to a determinant-one integer basis (ρ,λ₀) of Z[s]. For λ=ρ u+λ₀ v, we have A₁=p u+r v and B₁=−v, where r=A₁(λ₀). This r satisfies r≡−X modp: a≡b X from the oriented ideal dividing η, and thus A₁(λ₀)≡X B₁(λ₀)=−X modp. Replacing λ₀ by λ₀+jρ if needed gives |r|≤p as before. Equation (2) then identifies K on this unimodular basis with the signed maximal-order index form (1), not just a formal discriminant coincidence.

For the odd cases one should use (1) for the full dyadic-saturated order; K as written has discriminant 4 or16 times the field discriminant according to the principal/nonprincipal choice, so it is not asserted to be the maximal form before that saturation. The rational identity (2) is unconditional in both parities.

## 3. Exponential coefficient and house gap for p-index-free generators

Here suppose n→∞ through actual singleton rows with p=2^o(n), e.g. any polynomial-height ordinary owner. All statements below concern the explicit maximal basis of §1, with |r|≤2p, J=δp, and are unchanged by an arbitrary integer translation w.

There is an absolute constant c>0 such that every integral ψ with v≠0 has
    house(ψ) ≥ c |v| X^(2/3)/J.                            (3)
In fact the coefficient of θ² in ψ expressed in the rational basis 1,θ,θ² is exactly v/J. The real root and complex roots of G have pairwise differences comparable to X^(1/3), since scaling by X^(1/3) gives a polynomial tending to Z³+2d with three distinct roots. Vandermonde interpolation bounds the absolute quadratic coefficient by C house(ψ)/X^(2/3), proving (3). Consequently every p-index-free generator already has house≫X^(2/3)/p, since it must have v≠0 by (1). In particular every generator of house O(disc(H)^(1/4))=O(X^(1/2)/√p), the usual Hunter scale, has v=0 for subexponential p. The short generators at that scale all retain the p-index; the existence of Hunter generators does not produce a contradiction.

We can strengthen (3) in the small-index sector. Fix ε>0 and assume
    p² I(ψ) ≤ X^(1/3−ε),   v≠0.                            (4)
For every fixed γ>0 and all sufficiently large n in this sector,
    |v| > X^(1/6−γ).                                      (5)
The threshold is ineffective as it uses Ridout's theorem.

Proof. Put A=Ju+rv and B=v. By (1) the integer G(A,B) has magnitude at most δ² X^(1/3−ε). Divide by B³ and let θ₀ be the negative real root. It follows first from monotonicity and the root scale that A/B and θ₀ are both negative and comparable to −X^(1/3); then the mean-value theorem, using G'(Z)=3Z²+3d, gives
    |A/B−θ₀| ≤ C X^(−1/3−ε)/|B|³.
Write X=2^m or 2^(m+1) as appropriate, and let X=2^(3j+s), s∈{0,1,2}. Put the fixed irrational α=(2d·2^s)^(1/3) (each d=3,6 so 3-adic exponent one). Since θ₀=−2^j α+O(2^(−j)), the preceding comparison yields
    |α+A/(2^j B)| ≪ 2^(−2j).
The constants are uniform on the finitely many d,s classes. If |B|≤X^(1/6−γ), this gives |B|≤C 2^((1/2−3γ)j).

Apply the classical Ridout rational approximation theorem ([Rational approximations to algebraic numbers, 1957](https://doi.org/10.1112/S0025579300001182); [p-adic generalization, 1958](https://doi.org/10.1112/S0025579300001339)) with the single finite prime 2, to the reduced rational P/Q=−A/(2^j B) with Q>0, writing g=gcd(|A|,2^j|B|). Its height is comparable to Q, because it converges to fixed α>0, and Q tends to infinity along any proposed infinite exceptional sequence. Also
    |P Q|₂ ≤ 2^(−j) g²,      Q=2^j|B|/g.
For sufficiently small fixed μ>0 in terms of γ,
    |α−P/Q| |P Q|₂ · Q^(2+μ)
       ≪ g^(−μ) 2^(−(1−μ)j) |B|^(2+μ) →0,
since (1/2−3γ)(2+μ)<1−μ. This contradicts Ridout's finiteness of reduced rationals for which |α−P/Q| |P Q|₂<Q^(−2−μ). Thus (5).

Combining (3),(5), any p-index-free generator in the low-index sector (4) necessarily has, for every fixed γ>0 and sufficiently large n,
    house(ψ) ≫ X^(5/6−γ)/p.
This provides an exponential house gap even for a hypothetical monogenic generator (I=1) at a polynomial-height true singleton. The elementary coefficient comparison alone says all smaller generators with v=0 have I=J|u|³, which is divisible by p. No uniform upper bound for p-index-free generators of house below this gap is known; (5) therefore does not eliminate arbitrary actual square owners.

In particular the mirror cubic field has an exact order/basis/index representation directly attached to the owner-square and to the angular congruence. Neither its monogenicity nor a small-height p-index-free generator is asserted. The fixed-shift squarefree question remains open.

## 4. Stronger three-coordinate Subspace Theorem bound

In fact (5) can be strengthened to
    |v| > X^(5/9−γ)                                      (6)
for every fixed γ>0 (with γ sufficiently small being the nontrivial range), under the same small-index condition (4), for all sufficiently large n. Hence the house gap in that sector is at least a constant times
    X^(11/9−γ)/p.
This strengthening uses three rational coordinates and the second term of the actual mirror cubic root expansion.

Keep B=v≠0, A=Ju+rv, and X=2^(3j+s) with α=(2d·2^s)^(1/3) fixed on each of finitely many d,s classes. As before A/B is close to the negative real root θ₀, and
    |A/B−θ₀| ≤ C X^(−1/3−ε)/|B|³.
The sharper elementary root expansion is
    θ₀ = −α 2^j + (d/α) 2^(−j)+O(2^(−5j)).
Indeed put M=α2^j, so M³=2dX. Substitution of −M+d/M into G gives the residual d³/M³ exactly (the order-M and order-M^(−1) terms cancel); near that point G' is comparable to M². The mean-value theorem proves the stated error bound.

Use the integer vector
    (x₁,x₂,x₃)=(2^j A, 2^(2j) B, B).
Its max norm H is comparable to 2^(2j)|B|, by the approximation A/B≈−α2^j. At the archimedean place take the independent linear forms
    Λ=x₁+α x₂−(d/α)x₃,  x₂,  x₃,
and at the 2-adic place take the three coordinate forms. The root approximation gives
    |Λ| ≪ |B| 2^(−4j)+2^(−3εj)/|B|².
The product of absolute values of the three archimedean forms and the three 2-adic forms is therefore bounded by
    C [ |B|³ 2^(−5j) + 2^(−(1+3ε)j) ].
For explicit verification, the two other archimedean coordinates have absolute product 2^(2j)|B|², and the 2-adic coordinate product is at most 2^(−3j) since A,B are integers.

Suppose (6) fails on an infinite sequence. For a fixed sufficiently small γ>0, this gives |B|≤C 2^((5/3−3γ)j), and the displayed product is ≤H^(−ε') for some fixed ε'>0 on all sufficiently large members, since H≤C 2^((11/3−3γ)j). The three archimedean forms are algebraic and independent, as are the coordinate forms at 2. The classical p-adic Subspace Theorem (e.g. H. P. Schlickewei, [Die p-adische Verallgemeinerung des Satzes von Thue-Siegel-Roth-Schmidt](https://doi.org/10.1515/crll.1976.288.86), J. Reine Angew. Math. 288 (1976), 86–105; *The p-adic Thue–Siegel–Roth–Schmidt theorem*, Arch. Math. 29 (1977), 267–270) therefore puts these integer vectors in a finite union of proper rational linear subspaces. If a primitive-vector formulation is used, first divide by the gcd g of the coordinates: the product decreases by the factor g³|g|₂³≥1 and the norm decreases, preserving the required inequality. Scaling back leaves the same rational subspaces.

Pass to one d,s class and one proper rational subspace along an infinite subsequence. There is a nontrivial fixed rational relation c₁x₁+c₂x₂+c₃x₃=0. Dividing by 2^(2j)B, which is nonzero, gives
    c₁ A/(2^j B)+c₂+c₃ 2^(−2j)=0.
Taking the limit uses A/(2^j B)→−α, so −c₁α+c₂=0. Irrationality of α forces c₁=c₂=0, whence the original relation gives c₃=0, a contradiction. This proves (6). The house conclusion follows from (3).

The bound is ineffective and is restricted to low index (4); no upper bound preventing such large-coefficient generators is known. In particular it does not prove nonmonogenicity or exclude an actual high singleton by itself.
