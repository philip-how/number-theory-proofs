# Quantitative regulator and small-norm height gaps from non-Pellian polynomial specializations

AI-assisted proof note, 30 December 2026. The derivation was checked internally in a separate proof audit, not independently Lean-formalized. Elementary polynomial continued fractions/Padé and classical Lutz–Nagell. The applications to actual shifted square divisors and factorial arguments use only the previously named ABC inequalities for the squarepart estimate; no new Vojta theorem is used. This is a structural lower bound, not an exclusion of arbitrary isolated prime-square owners.
Polynomial Pell equations, their continued fractions and Jacobian interpretation are classical; see [Zannier, *Hyperelliptic Continued Fractions and Generalized Jacobians*](https://arxiv.org/abs/1602.00934). In particular quadratic growth of polynomial convergent logarithmic heights in the non-Pellian setting is classical (see [the corresponding lecture notes, p. 19](https://www.jossenpeter.ch/PdfDvi/Alpbach.pdf#page=19)). Arithmetic specialization and period lengths have also been studied by Schinzel and Louboutin; see [Farhane's discussion](https://www.numdam.org/item/AST_1991__198-199-200__107_0.pdf). We give a direct common-denominator estimate and apply it to the small-norm house at moving specializations; no priority claim is made about continued-fraction specialization itself.

## 1. General quantitative specialization lemma

Fix g≥2. For each large positive integer F let f(T)∈Z[T] be monic, squarefree, of degree 2g (it may vary with F). Put L=log F and h=log(2+max coefficient absolute value of f); assume h=o(L). Define
[
\kappa=\min\{\deg(A^2-fB^2):A,B\in\mathbb Q[T],\ B\ne0\}.
]
The polynomial norms here are nonzero, since f is squarefree nonconstant and hence not a square in Q(T). Assume f is non-Pellian, by which we mean no such pair has nonzero constant norm. Equivalently κ≥1 (a constant norm can be converted to 1 by taking the square of the unit and dividing by that constant). Taking B=1 and A the polynomial part of √f shows κ≤g−1, so this assumption is compatible with g≥2. The number κ may vary with f.

For large F, f(F)>0 and f(F)=F^(2g+o(1)). Write f(F)=D W² with D positive squarefree, W positive integer. Fix 0<δ<1. There exists c=c(g,δ)>0 such that every nonrational quadratic integer ξ∈O_{Q(√D)} satisfying
[
 W^2|N_{\mathbb Q(\sqrt D)/\mathbb Q}\xi|\le F^{\kappa-\delta}
\tag{1}
]
has
[
\boxed{\log\max(|\xi|,|\bar\xi|)\ge c\frac{L^{3/2}}{\sqrt h}.}
\tag{2}
]
Here D>1 is automatic when (1) is possible for large F, since W²≤F^(κ−δ) by the nonzero integral norm and κ≤g−1. The assertions are uniform along such rows whenever h/L→0. In particular the same bound holds for the logarithm of the fundamental unit if W²≤F^(κ−δ). The weaker cutoff W²|Nξ|≤F^(1−δ) applies to every non-Pellian f without knowing κ.

### Polynomial continued fractions and uniform heights

Let a(T)=√f(T)=T^g Σ_{i≥0} c_i T^(−i), c_0=1, in Q((T^-1)), with the polynomial part as floor. This nonrational Laurent series has the usual infinite sequence of rational-function continued-fraction convergents A_j/B_j. Write d_j=deg B_j. The denominator degrees increase strictly from d_0=0; numerator degree is d_j+g and consecutive pairs have determinant a nonzero constant. The error E_j=A_j−B_j a has degree exactly −d_{j+1}: the standard convergent error formula writes it as a nonzero constant times the inverse of B_j times the next complete quotient plus B_{j−1}; the former has degree d_{j+1} and dominates the latter. In particular the norm A_j²−fB_j² has degree d_j+g−d_{j+1} at least κ. Thus gaps satisfy
[
1\le d_{j+1}-d_j\le g-\kappa.\tag{3}
]
This includes atypical missing denominator degrees.

Write a(T)=T^g (1+Q(T^-1))^(1/2), where Q is an integer polynomial of degree at most 2g, zero constant and coefficients ≤e^h. The binomial expansion gives denominators of c_i dividing 4^i (binomial(1/2,j) has denominator dividing 4^j and j≤i). On a sufficiently small circle of radius e^(−C_g h) the polynomial Q has modulus ≤1/2, so Cauchy's estimate gives |c_i|≤2 e^(C_g ih). Thus all c_i for i≤J have common denominator 4^J and logarithmic heights O_g((i+1)h).

For a convergent with denominator degree d, take unknown polynomial B of degree ≤d and impose vanishing of the coefficients of T^-1,…,T^-d in B a. Define A as its polynomial part. The nonzero convergent pair is a solution by (3). For any two such nonzero pairs their cross determinant A B'−A' B is O(T^-1), a polynomial, hence vanishes identically. Comparing to the coprime convergent pair, a solution is a polynomial scalar multiple and by the denominator degree bound the scalar is constant. Thus the d×(d+1) linear system has rank d (d=0 is immediate); this proves uniqueness including every gap degree. Its entries are c_i with i≤2d+g. After clearing common denominator 4^(2d+g), they are integers of log-size O_g((d+1)h). A nonzero vector of signed maximal minors gives integral B of coefficient log-size
O_g((d+1)^2 h+(d+1)log(2d+2))=O_g((d+1)^2h)
by Hadamard, since h≥log2. Multiplying by 4^(d+g) as needed makes its polynomial part A integral as well. We may choose these integral rescalings of convergent pairs and choose their signs so B_j has positive leading coefficient. For all d_j≤M their coefficients have logarithmic maximum at most
[
 H_M=O_g((M+1)^2 h).
]
The same type of bound, with another constant depending only on g, holds for their norm polynomials and the consecutive determinant (products and a polynomial number of summands). The latter remains a nonzero integer constant after rescaling.

If H_M≤c_0 L for sufficiently small absolute c_0 (absorbing the fixed g-dependent enlarged constants), these values at F are governed by their leading terms, whose integer coefficients have modulus at least one. In particular B_j(F)≳F^{d_j}, A_j leading coefficient equals B_j's, and A_j(F)+B_j(F)√f(F)≳F^{d_j+g}. From the exact norm polynomial degree above we deduce uniformly
[
 |B_j(F)|\le e^{O_g(H_M)}F^{d_j},\qquad
 |A_j(F)-B_j(F)\sqrt{f(F)}|\le e^{O_g(H_M)} F^{-d_{j+1}}.\tag{4}
]
This last bound uses only coefficients of the j-th pair and remains valid when d_{j+1}>M.

### Specializing the approximation

After conjugating and changing sign, write ξ=(v+u√D)/2 with v,u nonnegative integers, u>0 because ξ nonrational. If v=0 then W²|Nξ|=f(F)u²/4≫F^(2g), contradicting (1); thus v>0. Put A=Wv, B=u, positive integers, so
A²−f(F)B²=4W²Nξ.
As A+B√f(F)≫BF^g, its actual error satisfies
[
 E=A-B\sqrt{f(F)},\qquad |E|\ll F^{\kappa-\delta-g}/B
\]
by (1).

Select M=floor(c_1√(L/h)) with sufficiently small c_1>0 depending only on g,δ. Then M→∞ and H_M≤O_g(c_1² L)+o(L). Suppose log max(|ξ|,|ξ'|)≤(M/2)L. Since B=u=(ξ−ξ')/√D, we have β=log B/L≤M/2+o(1). Choose consecutive denominator degrees d_j≤β<d_{j+1}≤β+g−κ≤M, possible for large rows because d_0=0 and (3).

Write the actual integer pair as a rational combination of the two evaluated integral convergent pairs:
(A,B)=c(A_j(F),B_j(F))+d(A_{j+1}(F),B_{j+1}(F)).
Cramer's rule gives common nonzero integer denominator Δ equal to the consecutive determinant with |Δ|≤e^{O_g(H_M)}. The numerator of c, up to sign, is E B_{j+1}(F)−B E_{j+1}(F); that of d is B E_j(F)−E B_j(F). By (4) and the actual error bound their absolute values are respectively
[
\le e^{O_g(H_M)}(F^{\kappa-\delta-g+d_{j+1}-\beta}+F^{\beta-d_{j+2}}),\quad
\le e^{O_g(H_M)}(F^{\beta-d_{j+1}}+F^{\kappa-\delta-g+d_j-\beta}).
]
All exponents are negative: the first is ≤−δ by (3), the others by the choice of interval and κ≤g−1. Hence both numerators have log-size O_g(H_M), independent of the norm size in (1).

Take polynomial pairs A_*(T)=c A_j(T)+d A_{j+1}(T), B_*(T)=c B_j(T)+d B_{j+1}(T). They have single common denominator Δ and their integral numerators have coefficient log-size O_g(H_M). Since B_*(F)=B>0, the integer polynomial
Q_*(T)=Δ²(A_*²−fB_*²)
is nonzero, of degree at least κ by its definition. Its coefficient log-sizes are O_g(H_M). For c_1 sufficiently small, all these log-sizes and twice log|Δ| are ≤δ L/4 for sufficiently large rows (choosing c_1 to absorb every fixed enlarged constant). Leading-term dominance for an integer polynomial at F gives
[
 |Q_*(F)|\ge \tfrac12 F^{\deg Q_*}\ge\tfrac12 F^\kappa,
]
because its leading coefficient has modulus ≥1, and the sum of lower terms is bounded by F^(δ/4)·F^deg/(F−1). On the other hand
[
 |Q_*(F)|=4Δ²W²|Nξ|\le4 F^{\kappa-3\delta/4},
]
contradicting the lower bound eventually. This proves (2), as M≍√(L/h). A useful point is that coefficient bounds use the single determinant denominator throughout, so no additional factor M multiplies the height.

## 2. Actual mixed dyadic projections: superlogarithmic regulator and dyadic-order penalty

Let F=2^n, x=p²>1 an actual odd prime-square divisor of F+1, y=(F+1)/x. Put
f_x(Y)=(Y²−x²)²+16xY−16,
P_x(T)=((T+1)²−x⁴)²+16x⁴ T.
Then P_x(F)=x⁴ f_x(y)=x⁴ Δ+Δ−, the product of the two projection discriminants times x⁴. Write this as D0 W² with D0 positive squarefree; K0=Q(√D0) is the third mixed projection field. The preceding [mixed projection theorem](fermat-mixed-projection-class-orders.md), deduced from the named rational and fixed Gaussian ABC statements in [the original projection theorem](actual-square-owner-projection-class-orders.md), gives log x=o(log F), D0=F^(4−o(1)). Since P_x(F)=F^(4+o(1)), log W=o(log F). The coefficients of P_x have h=O(log(2+x)).

To verify non-Pellian pointwise, on z²=f_x(Y) set u=z+Y²−x², X=2u, V=4uY+16x. Direct completion of the square gives the birational model
[
 V²=X³+4x²X²+64X+256x²=(X+4x²)(X²+64),
]
with inverse Y=(V−16x)/(2X). The cubic is nonsingular for every positive real x. Thus the quartic is squarefree (a repeated root would reduce the smooth model to genus zero, contrary to the birational genus-one curve). Its two distinct infinities z∼±Y² map to the group identity O (X pole) and P=(0,−16x), respectively, the negative branch satisfying u=−8x/Y+O(Y^-2). Tangency gives X(2P)=4/x²−4x². Pass to integral short model X'=9X+12x²,V'=27V, yielding
X'(2P)=36/x²−24x².
For every actual odd square x≥9 this is nonintegral, so P is nontorsion by classical Lutz–Nagell. A polynomial unit of constant nonzero norm on the quartic has divisor supported at the two infinities (it and its inverse are regular on the affine curve); if nonconstant, its divisor makes a nonzero multiple of their difference principal, forcing P torsion. Thus no polynomial Pell pair exists. Linear substitution T=xY−1 and scaling √P_x=x²z transfer this obstruction to P_x.

Apply §1 with g=2 and δ=1/4 (here κ=1 since 1≤κ≤g−1), giving
[
R_0=\log\epsilon_0\gg\frac{(\log F)^{3/2}}{\sqrt{\log(2+x)}}.
]
In particular R0/log F→∞ uniformly at actual subexponential square owners. For polynomial-height p≤n^A this gives R0≫_A n^{3/2}/√log n. Moreover the stronger small-norm height gap (2) holds for any nonrational integer in K0 with |Nξ|≤F^(1−δ') for any fixed δ'>0, choosing δ smaller and using W²=F^o(1).

There is also a penalty for the exact ordinary dyadic class order d0 in K0. The mixed projection theorem gives a principal dyadic prime power of exponent m=n−2v₂(x²−1), so d0|m. Set q=m/d0. Then
[
\boxed{R_0\gg q\frac{(\log F)^{3/2}}{\sqrt{\log(2+x)}}.}
]
For q=1 this is proved above. If q≥2, choose a principal generator γ of the oriented dyadic prime at exponent d0. Let M=floor(q/2)≥1 and g0=(log|γ|−(d0/2)log 2). Among 0,g0,…,M g0 modulo R0, two lie within circular distance at most R0/M (partition a fundamental period into M equal intervals). Hence there are 1≤u≤M and an integer v with |u g0+v R0|≤R0/M. The nonrational integer ξ=γ^u ε0^v generates the primitive dyadic ideal at exponent u d0>0 (it cannot be rational, which would give equal two dyadic depths). Its absolute norm is 2^(u d0)≤2^(m/2)≤F^(1/2), and the max of its two absolute logarithms is bounded above by R0/M+(u d0/2)log 2≤3R0/q+L/4, since M≥q/3 for q≥2. The preceding low-norm/height gap gives this ≥c L^(3/2)/√log(2+x). As L/√(L log(2+x))=√(L/log(2+x))→∞, the additive L/4 is negligible relative to this bound. Thus the asserted q penalty follows. This still allows large R0 and does not determine d0 or eliminate an owner.

## 3. Fixed-polynomial factorial arguments without Vojta

Let f∈Z[T] be fixed monic squarefree non-Pellian of degree 2g≥4, F=n!, and f(0)≠0. The previous [factorial polynomial-Pell dichotomy](factorial-polynomial-pell-dichotomy.md), §2, proved using the named fixed-field ABC inequalities that f(F)=D W² has W=F^o(1): apply ABC in a fixed splitting field to the nonzero-root factors F−α, whose pairwise supports overlap only at finitely many fixed primes, using log rad(F)=O(n)=o(log F); log rad f(F)≥(deg f−o(1))log F, hence the squarepart is subexponential. This use of ABC precedes and does not need the Vojta graph argument of that note. Apply §1 with fixed h and δ=1/2 to obtain
[
\operatorname{Reg}(\mathbb Q(\sqrt{f(n!)}))\gg_f(\log(n!))^{3/2}.
]
This strengthens the earlier qualitative superlogarithmic dichotomy in its monic non-Pellian fixed-polynomial sector while avoiding Vojta.

Examples:
- f(T)=∏_{j=1}^6(T+j) is non-Pellian by the earlier note's explicit elliptic certificate in §5. After centering, z²=(Y²−1)(Y²−9)(Y²−25) maps by U=Y^-2,V=z/Y³ to the elliptic cubic described there, with infinity difference mapping to 2P; the coordinate of its doubling is nonintegral in the short integral model. Thus the new quantitative regulator bound applies.
- A smaller explicit non-Pellian quartic is f(T)=(T+1)(T+2)(T+3)(T+5). Put t=T+1, so z²=t(t+1)(t+2)(t+4). Set X=8/t,V=8z/t², yielding V²=X³+14X²+56X+64 with three distinct roots (the original quartic has four distinct roots and the map is birational). The two infinities map to ±P=(0,±8). Tangency at P has slope 7/2, so X(2P)=−7/4, and the integral short-model coordinate X'=9X+42 at 2P is 105/4, nonintegral. Hence P and 2P nontorsion; a polynomial Pell unit is impossible. The quantitative bound therefore holds for this quartic as well.
- If f(0)=0 but κ≥2, the same conclusion holds: factor f=T f_1 with f_1(0)≠0, squarefree. The fixed-field ABC argument gives the squarepart of f_1(F) subexponential; gcd(F,f_1(F)) divides the fixed nonzero integer f_1(0). Thus W²≤F^(1+o(1)), which fits F^(κ−1/2). If κ=1 we do not assert this extension. In particular the existing factorial odd-valuation *mass* concentration is not a squarefree-kernel estimate: the kernel of F is bounded by rad(F)=F^o(1). It does not justify W²≤F^(1/2+o(1)) in the zero-root case.

The centered sextic in the first example has exactly κ=2, including its translate with a zero root. Indeed let h(Y)=(Y²−1)(Y²−9)(Y²−25), and C:z²=h(Y). The second elliptic quotient U=Y²,V=z maps C to E:V²=(U−1)(U−9)(U−25). Both infinity points of C map to the sole infinity O of E, while every finite point maps to a finite point. Suppose A+Bz, B≠0, has norm polynomial A²−h B² of degree one. Its divisor on C has exactly one simple finite zero R and no finite poles: pushforward under the hyperelliptic double cover to the Y-line equals the divisor of the norm, which has one simple finite zero, and the affine function is regular. Its remaining divisor is supported at the two infinities with total coefficient −1. Pushforward of this principal divisor along the finite map C→E is principal (divisor of the function-field norm), and equals (image R)−O. This is impossible on a genus-one curve for a finite point image R distinct from O. Nonconstant polynomial units of constant norm were excluded by the other elliptic quotient in the earlier note. Hence κ≥2; equality follows from A=Y³−(35/2)Y, B=1, whose norm is (189/4)Y²+225. The argument excluding degree-one norm works for any squarefree even polynomial G(Y²) with deg G odd ≥3, because V²=G(U) has genus at least one, a unique point at infinity and a finite image of every finite point on C. If that even polynomial is non-Pellian, its κ is at least two.

Affine change of variable and nonzero square scaling of the polynomial preserve the minimal norm degree. Thus f(T)=∏_{j=0}^5(T+j) also has κ=2: take Y=2T+5 and scale z by 8 to recover the same centered sextic. At factorial arguments its squarepart satisfies W²≤F^(1+o(1)) by the zero-root argument above, and κ=2 makes this fit the cutoff F^(2−δ) with fixed δ∈(0,1), for instance δ=1/2. This gives the same quantitative regulator lower bound for the zero-root sextic and, more generally, every fixed non-Pellian monic polynomial with this even-polynomial odd-degree quotient and a rational center. The auxiliary quotient argument is independent of ABC; only the arithmetic W² estimate uses the earlier fixed-field ABC radical bound.

No fixed-shift owner exclusion follows from any of these regulator lower bounds. The genuinely new ingredient is the small-norm height gap from growing polynomial Padé degrees with controlled common denominators; the earlier ABC discriminant estimate supplies its actual arithmetic hypotheses.