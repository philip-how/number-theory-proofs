# Fixed-field algebraic angular restrictions at actual shifted-power square contacts

*AI-assisted proof note, internally checked. Unconditional structural restriction for actual prime-power divisors. This does not exclude arbitrary isolated square owners.*

This extends the [rational angular theorem](shifted-power-fixed-quadratic-angular-contact.md) to algebraic directions in an arbitrary field with a real embedding, including compensated nonprincipal contacts.

## 1. Exact norm setup

Let d≥1 be squarefree, w=√−d, and E=Q(w). Write α=(z+t w)/2∈O_E nonzero with z,t integers and N=Norm(α). Let p∤2d be an actual rational prime such that exactly one prime ideal q above p divides α and p^(2h)|N, for some integer h≥1. Assume a compensator integral ideal J coprime to p satisfies q^h J=(π) and J²=(T), with T=Norm J a positive rational integer. The principal case has J=O_E, T=1.

Then P=Norm π=p^h T and δ=Tα/π²∈O_E has norm C=N/p^(2h), because its ideal is (α)/q^(2h). Write π=(b+c w)/2, δ=(e+f w)/2. Thus b²+dc²=4P and e²+df²=4C. The exact two-coordinate equation gives homogeneous quadratic forms

    F(X,Y)=e(X²−dY²)−2dfXY,
    G(X,Y)=f(X²−dY²)+2eXY,

with F(b,c)=4Tz and G(b,c)=4Tt. In weighted coordinates (X,√d Y) the corresponding real symmetric matrices have operator norms M_F=2√C and M_G=2√(C/d). For either form Q∈{F,G}, let z_*=z or t respectively and M=M_F or M_G.

## 2. Algebraic direction estimate

Let K₀ be a number field of degree D with a real embedding σ₀. Take U,V∈O_K₀, not both zero. For each embedding σ of K₀ into C, define

    H_σ²=|σU|²+d|σV|²,  Ξ=∏_σ H_σ²,
    H₀=H_σ₀,  L=|b σ₀V−c σ₀U|.

Count all complex embeddings separately. Suppose Q(U,V)≠0. The norm of this algebraic integer is a nonzero rational integer. For each embedding, the complexified weighted matrix gives |σ(Q(U,V))|≤M H_σ² by Cauchy–Schwarz applied to its complex bilinear evaluation. Consequently

    |σ₀Q(U,V)|/H₀² ≥ B₀=1/(M^(D−1) Ξ).

The normalized actual contact value is z_*/p^h. If B₀≥2|z_*|/p^h, the absolute difference of normalized form values is at least B₀/2. Choose the sign of the second real direction to make its angle θ with the first acute. For unit vectors the form difference is at most 2M times their distance, at most 2√2 M sinθ. Thus sinθ≥B₀/(4√2M). The weighted determinant is √d L, and the first vector length is 2√P, so

    L ≥ √P/(2√(2d) M^D H₀ ∏_{σ≠σ₀} H_σ²).

Squaring and canceling the exact compensator yields

    p^{h(2D+1)} T ≤ 8·4^D d N^D H₀² (∏_{σ≠σ₀} H_σ⁴) L²     (F),
    p^{h(2D+1)} T ≤ 8·4^D d^(1−D) N^D H₀² (∏_{σ≠σ₀} H_σ⁴) L² (G).

If the preliminary B₀ condition fails, its alternative is precisely p^h<2|z_*| M^(D−1) Ξ.

For a fixed small nonzero coordinate z_*, bounded direction heights and bounded L, these alternatives exclude actual contacts with p^h≥C₀ N^(D/(2D+1)) for a sufficiently large constant C₀ depending on these bounds. Indeed the preliminary alternative alone has exponent only (D−1)/(2D)<D/(2D+1). The rational case D=1 recovers the earlier constants exactly.

## 3. Root exception for a fixed field

The discriminants of F,G are 16dC,16C respectively. A nonzero vector in K₀² at which a form vanishes forces its discriminant to have a square root in K₀; if the leading quadratic coefficient vanishes, the discriminant is already a rational square. Since a fixed number field has only finitely many quadratic subfields, root exceptions force dC or C into a finite rational squareclass menu. As N/C=p^(2h), the same is true of N.

In particular suppose N=λ(B^n+a) with fixed positive rational λ, fixed integer base B≥2, and fixed nonzero integer a. Each exceptional squareclass yields B^n+a=c_* y² for a fixed positive rational c_* and integer y. Split n=3k+j, j=0,1,2, and put x=B^k. The resulting curve c_*y²=B^j x³+a has genus one because the cubic is separable. Clearing fixed denominators, Siegel's theorem on integral points gives only finitely many integer pairs. Thus for every fixed angle field K₀, all sufficiently large n avoid the root exception uniformly over its integral directions. This is ineffective finiteness and does not cover varying fields.

## 4. Concrete all-owner +3 bounds

For even n≥2, take E=Q(√−3), α=2^(n/2)+√−3, h=T=1, N=A=2^n+3. Every actual p>3 with p²|A has an unshared split ideal in this norm-Euclidean field. Use G, z_*=2. The general inequality gives p^(2D+1)≤8·4^D 3^(1−D) A^D H₀² (∏_{σ≠σ₀}H_σ⁴) L² in the above admission range.

For odd n=2m+1≥3, use E=Q(√−6), α=2^(m+1)+√−6, N=2A. Its class group has order two by the Minkowski bound; choose T=1 or 2 according as the split prime ideal is principal or requires the ramified prime over 2 as compensator. In integral coordinates π=b+c√−6, δ=e+f√−6, one has b²+6c²=Tp, e²+6f²=2A/p², and f(b²−6c²)+2ebc=T. The imaginary form has weighted norm M=√((2A/p²)/6) and normalized actual value 1/p. The same proof (now first vector length √(Tp)) gives

    p^(2D+1) T ≤ 32·2^D 6^(1−D) A^D H₀² (∏_{σ≠σ₀}H_σ⁴) L²

whenever M^(−(D−1))/Ξ≥2/p. This explicitly includes both principal and nonprincipal exact square owners. Neither rational nor algebraic direction height/determinant bounds hold automatically for arbitrary owners, so there is no fixed-shift squarefree infinitude conclusion.
