# All fixed composite division fields for actual shifted powers of two
29 December 2026. AI-assisted structural result, no priority claim. Extension of [dyadic primitive modulo torsion](dyadic-primitive-modulo-torsion.md) and [odd composite division fields](dyadic-odd-composite-division-fields.md). No fixed-shift squarefree infinitude or exclusion of prime-square owners.

**Theorem.** Fix positive odd integer c and integer m≥2, with no restriction on the prime divisors of m. Write 2^n+c=Tz², T positive squarefree, n=3s+r, 0≤r<3, and use the actual point E_B:y²=x³+B, B=2^(2r)c, N=2^(s+r), P=(N,2^r z√T) over K=Q√T. Then for all sufficiently large n (depending on c,m), the splitting field of [m]^-1(P) over L=K(E_B[m]) has full translation group E_B[m]. In particular its rational x-fiber over Q is irreducible of degree m², also irreducible over K, and has m real embeddings. If 3∤m and B noncube, the theorem holds throughout the uniform dyadic primitivity range, with no dependence of threshold on m. This note does not give a quantitative bound on the finite exceptional n for a fixed m.

## 1. General preliminaries

The point P is primitive over K for n≥60 log₂(2c) by the earlier actual dyadic theorem. It is non-torsion. Fix a residue r, so B and the rational torsion field A=Q(ζ₃,E_B[m]) are fixed. When 3|m, A contains √B from the 3-torsion point (0,√B). In every case M=K(ζ₃)⊂L (if m≥3 and some odd prime divides m, use CM conjugation on that torsion or Weil pairing at 3; if m a power of 2, the roots of x³+B in the 2-torsion field yield ζ₃). Thus L=KA.

The CM automorphism ρ:(x,y)↦(ζ₃x,y) commutes with Gal(L/M). Its matrix centralizer on E_B[m] is abelian, including at 2 and 3. Indeed modulo each ℓ|m the matrix ρ is non-scalar: for ℓ=2 its irreducible characteristic polynomial is X²+X+1, for ℓ=3 it is nontrivial unipotent (only O,(0,±√B) fixed), and for ℓ≥5 its two distinct eigenvalues are the primitive cube roots. There is a vector v such that v,ρv is a basis modulo ℓ, and lifting to ℓ^k gives a basis on every primary component. A commuting matrix is determined by its image of v, hence is a polynomial in ρ. As the full torsion action is faithful, the group G=Gal(L/M) is abelian.

If R is a chosen [m]R=P, the relative splitting-field group W embeds via τ↦τR−R as a G_K-invariant subgroup of E_B[m]. It suffices to prove each prime projection [m/ℓ]W=E_B[ℓ], because this maps the ℓ-primary component onto its mod-ℓ quotient, up to an invertible factor. Iterating Nakayama on the finite Z/ℓ^k-module gives the entire primary component, and Chinese remainder decomposition gives W=E_B[m].

## 2. Odd primes ℓ≥5, including when 3|m

The explicit q=3 good-reduction model in the companion [global rational discriminants](elliptic-global-rational-prime-division-discriminants.md) yields an inertia automorphism acting as [-1] on E_B[ℓ] over M. Recall the construction: adjoin d³=B, u⁴=3d² over a sufficiently unramified base at 3, then x=u²X−d,y=u³Y gives good reduction Y²=X³−√3 X²+X. Fixing d and changing u to −u preserves the relevant ramified quadratic √3 and hence the local M (over the maximal unramified field every ramified quadratic is the unique tame quadratic). Its good-reduction action negates Y and fixes X; because ℓ≠3 this acts as [-1] on ℓ-torsion. This inertia element lifts into the full composite torsion field (even if 3|m), by restriction of local inertia or simply extension of the local automorphism. We need only its mod-ℓ action. It is central in G, since G is abelian.

If an ℓ-division point of P lies in L, its coboundary c(g)=gR_ℓ−R_ℓ lies in E_B[ℓ]. For the above central h, Sah's identity (h−1)c(g)=(g−1)c(h) with h−1=−2 invertible on E_B[ℓ] makes the cocycle a coboundary, so changing R_ℓ by torsion gives an ℓ-division point over M. Trace from M to K has degree2, coprime ℓ, contradicting primitivity via Bézout. Hence the projection [m/ℓ]W cannot vanish. Prior dyadic irreducibility of E_B[ℓ] over K, including bad ℓ, proves the projection full.

## 3. Prime 2

If 2|m and B not cube, x³+B irreducible over M since [M:Q]≤4, so there is an element h∈G acting on E_B[2] as a 3-cycle. Then h−1 invertible on E_B[2], and the same Sah argument would descend a hidden halving over L to M. Complex conjugation of the resulting R_2 differs from R_2 by a point of E_B[2](M)=0, so R_2 is real, hence K-rational. Contradiction to primitivity. Irreducibility of the 2-torsion representation over K gives full 2-projection.

If B=b³ is cube, hence r=0,c=b³,N=2^s, put α_i=N+bζ₃^i. The standard explicit halving field over L is L(√α_0,√α_1,√α_2); their product N³+B=Tz² is square. If α_0 is nonsquare in L, the other two are nonsquares as well by complex conjugation and the square product, and no two-product is square either; thus the squareclass rank is two and the 2-projection full.

If α_0 is square in L=AK, either α_0 or α_0T has one of the fixed finite rational squareclasses of quadratic subfields of A (including trivial class). This follows directly from Gal(AK/Q)=Gal(A/Q)×Gal(K/Q) when K is quadratic not contained in A; when contained it is immediate. The squareclass of α_0T equals that of α_1α_2=N²−bN+b². Therefore for some fixed positive squarefree integer D in this finite set, either N+b=D y² or N²−bN+b²=D y² with integer y. Both equations have finitely many powers N of 2 by the elementary S-unit argument below.

First equation: split power parity N=2^(2k) or 2^(2k+1). It becomes a Pell-type equation X²−D' y²=−b' with X a power of2 and fixed D',b' nonzero (multiply by2 in odd case). The factors α=X+y√D', β=X−y√D' are algebraic integers of fixed product −b', so are S-units at a fixed finite set of primes. Their sum is 2X. Dividing by 2X gives a nondegenerate two-term S-unit equation; finiteness of the ratios yields finiteness of X since αβ/(4X²) determines X.

Second equation: (2N−b)²−4D y²=−3b². Let α=2N−b+2y√D, β=2N−b−2y√D. Their product is fixed nonzero, and α+β+2b=4N. Divide by 4N to get a three-term S-unit equation with fixed finite S. For N>b, α+β nonzero. If α+2b or β+2b vanishes, the product forces the other to equal 3b/2 and the sum forces N=3b/8, impossible for N>b. Thus no vanishing proper subsum. By the S-unit theorem only finitely many ratios 2b/(4N), hence finitely many N. These arguments apply also when D' or D is square, using the two rational factors. We use the standard finite-rank S-unit theorem (Evertse–Schlickewei–Schmidt).

## 4. Prime 3: tangent descent and a fixed-field cube obstruction

Suppose 3|m. We first prove the tangent-line Kummer criterion. For nonzero T_3∈E_B[3](L), its tangent function f_T has divisor 3(T_3)−3(O). Let φ:E_B→E' be the quotient isogeny with kernel <T_3> and ψ its dual, so ψφ=[3], φψ=[3]. The divisor D'=ψ^*((T_3)−(O)) on E' is principal: its degree is zero, and if ψU'=T_3, the sum of its three preimages minus the sum of the preimages of O is [3]U'=φψU'=φ(T_3)=O. Thus D=φ^*D'=[3]^*((T_3)−(O)) is principal, with a defining function g invariant under translation by <T_3>. The L-rational principal divisor D admits an L-rational defining function (by Riemann–Roch and base change), with pole order one at O. Normalize its leading coefficient in t=−x/y to −1/3: since f_T has leading coefficient −1 in t^(-3) and [3]t starts 3t, the functions g³ and f_T∘[3] have the same divisor and leading coefficient −1/27, hence are equal. Invariance under the kernel follows also by choosing g as a scalar multiple of the pullback of a defining function for D'. For any chosen [3]R_3=P, if [m/3]W is contained in <T_3>, then every relative automorphism over L changes R_3 by translation in this kernel; g(R_3) is therefore L-rational and its cube equals f_T(P). This proves the criterion without a Weil-pairing convention. P is non-torsion, so no zero or pole is involved.

Only finitely many actual rows have K⊂A: there are finitely many possible T, and for each T the original equation 2^n+c=Tz² has finitely many n by exactly the first Pell S-unit argument of Section 3 (with b=c). Discard these finite rows. Then τ the nontrivial element of Gal(L/A) fixes √B and sends y=y(P) to −y.

Take the tangent function at (0,−√B), so f_0(P)=α=y+√B. Suppose β³=α with β∈L. Then ατ(α)=−N³. Multiplying β by a suitable cube root of unity in A alters its norm by the square of that root, so arrange βτβ=−N. Set u=β+τβ∈A. It is an algebraic integer because β³=α is integral. The elementary sum-of-cubes relation gives
 u³+3Nu=2√B.
Hence u≠0 divides the fixed algebraic integer 2√B in the ring of integers of A. It is an S-unit at a fixed finite set of primes of A; so is N, a power of 2. Dividing by 2√B gives a nondegenerate two-term S-unit equation for u³/(2√B),3Nu/(2√B). There are finitely many u and N. Thus for all sufficiently large n, f_0(P) is not a cube in L.

If 4B is not a cube, the other nonzero 3-torsion x-coordinates have x³=−4B, irreducible over M of degree≤4 over Q. Their 3-cycle yields an element of order3 in the mod3 Galois image (take the 3-primary part of a lift), which acts nontrivially unipotently on E_B[3]. Its unique invariant line is generated by (0,√B), denoted V_0. Since f_0(P) is not a cube in L, the tangent criterion excludes [m/3]W⊂V_0. Every proper nonzero invariant subspace of the unipotent is V_0, so the 3-projection is full.

## 5. Exceptional 3-torsion with 4B cube

The remaining case is r=2,c=b³ and B=16b³. Besides V_0, the line V_1 generated by T_1=(-4b,4b w), w=√(-3b), is rational as a subgroup; its nonzero points are ±T_1. These are indeed 3-torsion by the 3-division polynomial, or by the tangent's triple intersection. The tangent slope at T_1 is −2w, and its function evaluates to
 f_1(P)=y+2w(N+2b).
The opposite tangent value y−2w(N+2b) has product with it equal to (N+4b)³, since w²=−3b and y²=N³+16b³. Both V_0,V_1 are distinct, and complex conjugation fixes the points of V_0 and negates the points of V_1. Consequently they are the only possible G_K-invariant lines: every such line must be invariant under complex conjugation, whose eigenvalues +1,−1 are distinct in F_3.

Again discard the finitely many K⊂A rows. The number w belongs to A, since it is y(T_1)/(4b). If β³=f_1(P) in L, then βτβ=−(N+4b) after adjusting by a cube root of unity, because f_1(P)τ(f_1(P))=−(N+4b)³. For u=β+τβ∈A integral we now obtain
 u³+3(N+4b)u=4w(N+2b).
Let v=3u−4w. Rearranging after substituting u=(v+4w)/3 and w²=−3b gives
 27Nv=−v³−12wv²+36bv−24bw.
In particular v≠0 and divides the fixed nonzero algebraic integer 24bw, so is an S-unit. Divide by v and then by 27N to obtain the four-term S-unit equation
 −v²/(27N)−12wv/(27N)+36b/(27N)−24bw/(27Nv)=1.
All four terms are nonzero. Nondegenerate solutions are finite by the fixed-field S-unit theorem. If some nonempty proper subset of summands vanishes, multiplication by 27N gives a nonzero Laurent polynomial in v with fixed coefficients (the four exponents 2,1,0,−1 are distinct); each of the finitely many subsets has only finitely many possible v. The displayed equation then determines N. Thus even degenerate solutions give only finitely many rows. It follows that f_1(P) is also noncube for all sufficiently large n.

Now the tangent criterion excludes the 3-projection being contained in V_1 as well as V_0, so full E_B[3] follows.

## 6. Conclusion

Each prime projection of W is full outside the finite union of exceptional rows, so Section 1 gives W=E_B[m]. This acts transitively on all m² preimages of P. Distinct points in that fiber have distinct x-coordinates (equal x implies equality or negatives, but negatives send P to −P≠P). The polynomial of these x-coordinates is rational since Gal(K/Q) changes P only by sign. Transitivity over K proves irreducibility over K, hence over Q. The real elliptic curve y²=x³+B for B>0 is connected, a circle group, so there are exactly m real preimages of real P, and a real x-label is represented by a real point because complex conjugation cannot negate a preimage of non-torsion P. Thus exactly m real embeddings.

This extends the uniform noncube theorem at m coprime3 and the fixed-even-m theorem to every fixed composite modulus, including arbitrary 3-powers. It is a statement about global division fields of the actual primitive points, not about excluding individual even-depth exterior contacts.