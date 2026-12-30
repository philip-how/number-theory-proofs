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

## 4. Deficit-sensitive quantitative small-norm height gap

Refinement of the general non-Pellian Padé lemma in §1. Retain its monic squarefree non-Pellian polynomial f, degree 2g fixed, minimum polynomial norm degree κ≥1, coefficient logarithm h=log(2+max|coeff f|), large integer F with L=log F, and f(F)=D W². Let ξ be a nonrational integer in Q(√D), with nonzero integral norm. Define its logarithmic deficit
[
 S=\kappa L-\log(W²|N\xi|).
]
There exist constants c_g,C_g>0 depending only on g such that whenever S≥C_g h (and F is sufficiently large), 
[
\boxed{\log\max(|\xi|,|\bar\xi|)\ge c_g L\sqrt{S/h}.}
]
Thus this tends superlogarithmic even when the savings from the critical weighted norm F^κ are subexponential, provided S/h→∞. The principal theorem for any fixed δ is the special case S≥δ L.

Proof. Since W²|Nξ|≥1, 0<S≤κL≤(g−1)L. Taking C_g large, S≥C_g h ensures h/L small enough for f(F)≫F^(2g), positive. Moreover D>1, since W²≤F^κ and κ≤g−1. Normalize signs/conjugation so ξ=(v+u√D)/2 with v,u>0; v=0 would make W²|Nξ|=f(F)u²/4≫F^(2g), impossible. Put A=Wv,B=u and a=√f(F). Their norm difference is A²−f(F)B²=4W²Nξ, hence
[
 |E|=|A-aB|\ll e^{-S} F^{\kappa-g}/B.
]
Choose M=floor(c_0√(S/h)) with c_0 small depending only on g, then C_g so large that M≥4g. The polynomial-CF coefficient bound H_M=O_g((M+1)²h) from the principal theorem is ≤O_g(c_0² S), so H_M ≪_g c_0² L as well. Take c_0 small enough to ensure all evaluation estimates of that theorem and all enlarged constants below.

If log max(|ξ|,|ξ'|)≤(M/2)L, then β=log B/L≤M/2+o(1) and two consecutive denominator degrees d_j≤β<d_{j+1}≤β+g−κ≤M exist. Express (A,B) in the adjacent integral convergent pair basis, with common nonzero integer denominator Δ equal to their constant determinant. As before, the two Cramer numerators are sums of actual-error and convergent-error products. Actual-error products are bounded by exp(O_g(H_M)−S) times F^(κ−g+d_next−β) or F^(κ−g+d_j−β), nonpositive exponents because d_next−d_j≤g−κ and d_j≤β. The convergent-error products are exp(O_g(H_M)) times F^(β−d_next) or F^(β−d_nextnext), again nonpositive. Therefore the two numerators and Δ have log-size O_g(H_M), independently of S except through M.

Take the polynomial pair (A_*,B_*) in this same combination over Q[T], and integer norm polynomial Q_*=Δ²(A_*²−fB_*²). Since B_*(F)=B>0, Q_* is nonzero of degree at least κ; its coefficient log-sizes are O_g(H_M). Leading-term dominance yields |Q_*(F)|≥½F^κ by the chosen c_0 (as S≤gL). But at the actual specialization,
|Q_*(F)|=4Δ²W²|Nξ|≤4 F^κ exp(−S+O_g(H_M)).
Choose c_0 to make O_g(H_M)≤S/2, and C_g such that 4 exp(−S/2)<1/2 for S≥C_g h. This contradicts dominance. Thus log house>(M/2)L≫_g L√(S/h), with absolute g-dependent constants.

Applications near the weighted norm boundary: for fixed f and W²≤F^κ exp(−G(F)) with G(F)→∞, the regulator is ≫_f log F √G(F), even if G(F)=loglog F (assuming the squarefree parameter is nontrivial, already implied by the bound). More generally the same house gap holds for elements of norm up to F^κ exp(−G(F))/W². In the actual mixed projection quartic κ=1,h≍log(2+x), a small-house primitive dyadic generator must satisfy deficit S=n log2−(d log2+2logW) ≪h times the squared normalized house; the known β0 has d=m and deficit at most 2t log2=O(h), consistent with this barrier. This is a refinement, not an unrestricted prime-square-owner exclusion.

## 5. Exact short primitive dyadic generator classification in the actual mixed field

Retain the notation of §2: F=2^n, actual odd square x=p², P_x(T)=((T+1)²−x⁴)²+16x⁴T, P_x(F)=D0 W², log x=o(log F), log W=o(log F), K0=Q(√D0), t=v₂(x²−1), m=n−2t. Let
β=(y²−x²+√(Δ+Δ−))/2, β0=β/2^(t+1)
be the primitive principal dyadic generator from the mixed projection theorem. There is an absolute c>0 such that for sufficiently large rows, the only nonrational primitive algebraic integers ξ∈K0 whose ideal is a power of one prime above 2, |Nξ|=2^d≤F, and
[
\log\max(|\xi|,|\bar\xi|)\le c (\log F)^{3/2}/\sqrt{\log(2+x)}
]
are ±β0 and ±β0'; in particular d=m. Conversely these four generators do satisfy the stated house bound eventually, by their size ≍F^2 up to subpowers.

Proof. Fix a small absolute δ0>0, say 1/8. By the earlier small-norm height gap with κ=1, W²=F^o(1), the case d≤(1−δ0)n is impossible at this house bound (choose c sufficiently small for δ=δ0/2). Thus assume (1−δ0)n<d≤n. After signs/conjugation normalize ξ=(v+u√D0)/2 with v,u>0, as in that proof; v=0 would violate |Nξ|≤F since D0=F^(4−o(1)). Set A=Wv, B=u, so A²−P_x(F) B²=±4W² 2^d. Repeat the exact Padé argument in the prior theorem with denominator degree bound M=floor(c_1 √(log F/log(2+x))), choosing c_1 small. The squarefree quartic is non-Pellian and hence its consecutive denominator degrees differ exactly one (1≤gap≤g−κ=1). The Cramer numerators remain ≤exp(O(M² log(2+x)+log W+1)): in the earlier expressions the largest exponent of the actual error term after multiplication by B_next is d/n−2+d_next−log_F B≤d/n−1≤0. Other terms have nonpositive exponents as before. Consequently the polynomial pair A_*,B_* with common integer determinant denominator Δ has integral numerators of logarithmic coefficient sizes O(M² log(2+x)+log W). Their values at F are A,B.

The norm at F equals the evaluation of the rational linear polynomial ±4W² 2^(d−n) T. Thus the integer polynomial
[
2^{n-d}\Delta^2\left(A_*^2-P_x B_*^2\right)\mp4 W²\Delta^2 T
]
vanishes at F. Its coefficient log-sizes are bounded by (n−d)log2+O(M² log(2+x)+log W+1), ≤δ0 log F+O(c_1² log F)+o(log F). Choose c_1 small so these are <(1/2)log F eventually. Integer polynomial dominance forces the identity
A_*²−P_x B_*²=±4W² 2^(d−n) T
over Q[T]. Here B_*≠0 since its evaluated B>0.

On the smooth projective curve Z²=P_x(T), the polynomial element A_*+B_*Z is regular on the affine curve and has norm aT with a rational nonzero constant. Its finite divisor consists of one simple zero over T=0 (norm pushforward to the T-line). The two points over T=0 are distinct rational points because P_x(0)=(1−x⁴)²≠0. The known norm-linear elements S_0+Z,S_0−Z, where S_0(T)=(T+1)²−x⁴, each vanish simply at one of the two points, since their product is −16x⁴T. Choose the corresponding element and take its ratio with A_*+B_*Z. This ratio has neither zero nor pole at any finite point, so its divisor is supported at the two infinities. As the difference of infinities is nontorsion (pointwise certificate in prior theorem), such a divisor must vanish, and the ratio is a constant in Q× (the curve has rational points and is geometrically integral). Hence A_*+B_*Z is a rational multiple of S_0±Z. Evaluating at T=F and using √P_x(F)=W√D0 and S_0(F)=x²(y²−x²), we get ξ a rational multiple of β or β' (undo normalization/conjugation as needed).

The norm of β is −4F, so a rational multiple yielding absolute norm 2^d has multiplier a signed rational power of 2, necessarily an integral power of 2 by rationality. The two dyadic depths of β are t+1,n−t+1. Primitivity (integral ideal supported on just one dyadic prime) forces the multiplier ±2^(−t−1). This proves the classification; the converse follows from log house β0≤(2+o(1))log F and log(2+x)=o(log F). No unrestricted owner exclusion: a shorter principal dyadic class relation can still require a generator of much larger house.

### Removing the norm cap and classifying all short dyadic S-units

Put H=(log F)^{3/2}/√log(2+x). Shrinking the positive absolute constant c in the preceding theorem, every primitive nonrational dyadic-supported integer ξ with log house at most cH is ±β0^k or ±(β0')^k for an integer k≥1, with no a priori norm cap. Indeed choose orientation β0 to match the unique prime supporting (ξ)=P^d, d>0. Since |Nξ|=2^d≤exp(2cH), writing d=km+r with k≥0, 0≤r<m gives k≤2cH/(m log 2)=(2+o(1))cH/log F. Then η=ξ/β0^k is integral with ideal P^r. We have log house(β0)≤(2+o(1))log F and |Nβ0|=2^m, so log house(β0^-1)≤(1+o(1))log F, and log house η≤(3+o(1))cH. Taking c smaller than one third of the previous bounded-norm cutoff (and the regulator lower-bound constant), η lies within that cutoff. If 0<r<m, it cannot be rational by the primitive single-prime support, nor nonrational by the bounded-norm classification, contradiction. If r=0, η is a unit and the regulator lower bound forces η=±1 (any nontrivial unit in a real quadratic field has house at least its fundamental unit). Thus d=km and ξ is a power as claimed.

For any integral nonzero element supported only at the two dyadic primes, remove its maximal rational factor 2^j, j≥0; integrality and primitivity of the residual ideal follow from its two exponents, and its house does not increase. Rational residuals are ±1. Thus the only such elements within a suitably shrunk house cutoff are ±2^j β0^k or ±2^j(β0')^k with j,k≥0, restricted of course to powers actually satisfying that cutoff.

Equivalently for arbitrary nonzero dyadic S-units in K0 with the absolute logarithmic Weil height h(ξ)≤c'H for sufficiently small absolute c', the group membership ξ∈⟨−1,2,β0⟩ holds. To see this, multiply by 2^j with j=max(0,−v_P ξ,−v_{P'} ξ) to make integral. Each negative dyadic valuation contributes its magnitude times log2/2 to h(ξ), so j log2≤2h(ξ); also log house ξ≤2h(ξ) since each embedding contributes log^+ /2. Hence the normalized integral element has log house at most 4h(ξ), in the preceding cutoff when c' small. Dividing back proves membership because β0'=−2^m/β0. This classifies short elements, not the entire dyadic S-unit group, and allows a shorter ideal class order with generators exceeding the height cutoff. No arbitrary square-owner exclusion.

## 6. Short dyadic S-units in the full mixed biquadratic compositum

Retain the mixed generator and regulator notation for actual x=p²|F+1, F=2^n, y=(F+1)/x, a=λ+, b=λ−, δ=a−b, t=v₂(x²−1), m=n−2t,k=n−2,j=n−t−1. In L=K+K− denote primes above 2 by A,B,C,D (labels AC,AD,BC,BD in the original embedding table), and S=AB,U=AC,V=AD their products. Put
α+=(a−x)/2^t, α−=(b+x)/2,
β0=Norm_{L/K0}(δ)/2^(t+1)=δδ'/2^(t+1),
γ=δ(a−x)/F,
where δ'=a⁻¹+b⁻¹ is the simultaneous conjugate of δ. This β0 is one of the signed primitive generators already classified, oriented so that V^m=(β0). We have S^m=(α+), U^k=(α−), A^m U^(−j)=(γ). Let H=(log F)^(3/2)/√log(2+x).

**Claim.** For sufficiently small absolute c>0 and sufficiently large actual rows, every dyadic S-unit η∈L× with absolute logarithmic Weil height h(η)≤cH belongs to
[
 G^*=\langle-1,2,\alpha_+,\alpha_-,\beta_0,a,b,\gamma\rangle.
]
In particular its square belongs to G=⟨−1,2,α+,α−,β0,a,b⟩. Every ordinary unit of L within this height cutoff is exactly of form ±a^r b^s, r,s∈Z. These are short-element classifications, not assertions about the entire S-unit group. They do not eliminate an actual isolated square owner.

### Norm reduction

In either K±, the group of dyadic S-units is generated respectively by −1,2,α+,a and by −1,2,α−,b. Indeed an ideal supported at two conjugate split primes has exponents with difference a multiple of the exact ordinary dyadic class order m or k; remove a rational power of 2 and a power of the displayed generator, leaving a unit, whose fundamental generator is known. Negative exponents are allowed for S-units. In K0, the preceding short dyadic S-unit classification gives group membership in ⟨−1,2,β0⟩ for small height (choosing the conjugate signed β0 does not change that group because β0 β0'=−2^m). Each relative norm of η from L to a quadratic subfield has height at most 2h(η), by multiplicativity and invariance of Weil height, and is again a dyadic S-unit since no other ideal supports can arise by norm. Therefore for small c all three relative norms are in the respective displayed groups. The rational norm is a signed rational power of 2, and the exact identity
N_{L/K+}(η) N_{L/K−}(η) N_{L/K0}(η)=η² N_{L/Q}(η)
proves η²∈G.

The squareclass of a is nontrivial in L even for odd n. Indeed the preceding plus-projection genus remark gives the nontrivial biquadratic K+(√a)/Q, with the two other quadratic subfields of radicands L+±2, squarefree parameters ≤O(F). If a were square in L, this extension, not contained in K+ since a is fundamental, would equal L. Its two other quadratic fields would then be K−,K0 with squarefree parameters F^(2−o(1)),F^(4−o(1)), impossible. If n even, the previous even-genus result also gives independence of a and α− in L×/L×².

For the shorter ordinary unit assertion, all three relative norms are ordinary units. In K0 the regulator gap forces that norm to be ±1. In K− the norm to Q of the relative norm equals N_{L/Q}η=1, since otherwise its norm to K+ would be a negative-norm unit impossible in K+. Therefore N_{L/K−}η=±b^{2s}. Similarly N_{L/K+}η=±a^r. Their product η² is positive, so sign plus, and nonsquareness of a forces r even. Taking the square root gives η=±a^{r/2}b^s.

### The explicit missing square relation and saturation

The exact algebraic identity
[
 \boxed{\gamma²=2^{-m}\beta_0\alpha_+\alpha_-^{-1}ab}
\tag{*}
]
holds. To verify orientation and powers, use δ'=a⁻¹+b⁻¹=(a+b)/(ab) and the definitions. Then
[
 \frac{\gamma²}{2^{-m}\beta_0\alpha_+\alpha_-^{-1}}=
 \frac{\delta}{\delta'}\frac{(a-x)(b+x)}{F},
]
because m+2t=n. The unit trace equations give a−b+a⁻¹+b⁻¹=2x, so (a−b)(b+x)=−(a+b)(a⁻¹−x) by expansion. Since (a−x)(a⁻¹−x)=−F, the last displayed ratio is (a+b)/δ'=ab, proving (*).

At the real embeddings AC,AD,BC,BD with a and b large at A,C, the signs of α+,b,β0 are respectively (++−−),(+−+−),(+−−+); in particular these three sign vectors have exactly the relation that the product of all three is positive at every embedding. The signs of a,α−,2 are all positive. (β0 sign follows norming δ, whose signs are (++−+), along the simultaneous conjugation.) All seven named generators except −1 are positive at the AC embedding. Therefore if a product of generators in G is a square in L, its exponent of −1 is even and the mod-two exponents of α+,β0,b must all agree.

The dyadic exponent vectors of 2,α+,α−,β0 are respectively R=(1,1,1,1), mS_vec, kU_vec, mV_vec, where S_vec=(1,1,0,0), U_vec=(1,0,1,0), V_vec=(1,0,0,1); a,b are units. If n even then m,k even, so the exponent of 2 in a square product must be even. If the common sign exponent of α+,β0,b is odd, divide by the square γ² in (*) to make all three exponents even; this preserves evenness of the exponent of 2 and changes only the remaining parity of a,α−. Their squareclasses are independent by the even-genus theorem; removing all even powers leaves only them, so their exponents must be even. If that common sign exponent was even initially the same argument applies without dividing.

If n odd then m,k odd; the three vectors S_vec,U_vec,V_vec are independent over F₂ and have sum R. Hence all four exponents of 2,α+,α−,β0 in a square product have the same parity (either all even or all odd). The sign condition forces the same parity of b. If odd, divide by γ², which toggles all five and also the exponent of a. After this, or if initially even, all exponents except possibly that of a are even. Nonsquareness of a in L forces its remaining exponent even. In either parity case, we have shown that any element of G which is a square in L is the square of an element of G·⟨γ⟩ (up to the already included sign). Applying this to η²∈G proves η∈G^*. This is an exact containment; it does not assert that every member of G^* is short. No fixed-shift owner exclusion follows.
