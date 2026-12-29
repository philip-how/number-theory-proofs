# Irreducible 3-division fields and exact rank-one criterion for shifted factorials

29 December 2026. AI-assisted research note; no priority claim. Companion to [prime division fields](factorial-prime-division-parity-discriminants.md). The prime3 case has a ramified CM representation and needs a separate argument. This gives actual-field parity and Kummer constraints, not fixed-shift squarefree infinitude.

**Theorem.** Uniformly for n sufficiently large and signed nonzero c with log|c|≤n^(3/4), use the same actual factorial data
 n!=a b³, n!+c=Tz², K=Q(√T), B=ca², N=ab, E:y²=x³+B, P=(N,y), y=az√T.
Here a positive cubefree, T>0 squarefree, z>0. For every R with [3]R=P, the field L₃=Q(x(R)) has degree9, the x-fiber is irreducible over K as well, and K(R)=K(x(R)). Put
 H=K(E[3]), S=H(R), V=E[3], W=Gal(S/H)⊂V,
 V₀={O,(0,±√B)}.
Then W either equals V₀ or V, and the latter always holds when c and T have distinct rational squareclasses. In the matching squareclass case (c>0, √c∈K), put u=y/√B=z√(T/c)>1 with the positive square root. The exact criterion is
 W=V₀  iff  at least one of 4(u−1), 4(u+1) is a cube in Q.
These conditions are mutually exclusive. At each fixed signed c, W=V for all but O_c(log(2X)) of the indices n≤X (with finitely many small indices absorbed); at negative c it holds for every large n.

For q∤6c the maximal-order discriminant of L₃ has exponent:
 - q≤n, 3∤v_q(n!): 6;
 - q≤n, 3|v_q(n!): 0;
 - q>n: 4 when v_q(n!+c) is odd, 0 when it is even.
In particular the root-disc logarithm is ≥(2/3)(C−o(1))n uniformly, with C=(log3)/2+π/(6√3). For fixed c, for sufficiently large n,
 log|disc L₃| = 6 log rad(a) + 4 log D + O_c(1),
 D=∏_(p>n, odd v_p(n!+c))p,
and the bounded exceptional factors are supported on 6c. The field has 3 real embeddings and 3 pairs of complex embeddings, so signed discriminant negative.

No assertion is made that D contains every exterior prime factor; actual even-depth owners away from 6c are precisely erased in the field discriminant.

## 1. Actual CM torsion field and dual-isogeny cubic

Let w=√B=a√c (chosen in the algebraic closure) and F₀=K(ζ₃,w), a multiquadratic field. The 3-division polynomial 3x(x³+4B) shows
 H=F₀(θ), θ³=−4B,
since the other nonzero 3-torsion x-coordinates are the cube roots of −4B and their y-coordinates square to −3B. The cube root θ, w and ζ₃ are all in the torsion field (ζ₃ also follows from the Weil pairing). The internal prime bank of the actual primitive theorem contains q>3, q∤c with e=v_q(a) in {1,2}, t=v_q(b)≥1. Since T/c is a local square at such a prime and c unit, F₀ is unramified there. Hence v_q(−4B)=2e is not divisible by3, so H/F₀ is cyclic of degree3 (Kummer theory).

The two dual rational 3-isogenies φ:E_B→E_{−27B}, ψ:E_{−27B}→E_B can be written
 φ(x,y) = ((x³+4B)/x², y(x³−8B)/x³),
 ψ(v,w') = ((v³−108B)/(9v²), w'(v³+216B)/(27v³)).
Their composition is [3] and φ has kernel V₀. Direct substitution verifies that these are rational maps of the stated elliptic curves, extending to morphisms and sending O to O; hence they are homomorphisms. The kernel of φ is exactly V₀. For the chosen signs the formal parameter multipliers of φ and ψ at O are respectively 1 and3, as follows from leading x,y terms. Thus ψφ=[3]: their difference is an elliptic endomorphism of differential zero, necessarily the zero endomorphism in characteristic zero.

The x-coordinates of ψ-preimages of P solve
 g(U)=U³−9NU²−108B=0.
They are distinct since g'(U)=3U(U−6N) and both B and A=N³+B=y² are nonzero. Define α=y+w, α'=y−w, so αα'=N³. For r³=α², s=N²/r, one has s³=(α')² and
 U=3(N+r+s)
is a root of g: after depression the equation is (r+s)³−3N²(r+s)=2N³+4B=α²+(α')². Multiplying r by each of the three cube roots of unity gives all three distinct roots.

Over any field containing F₀, a root of g exists iff α is a cube there. Indeed if a root U exists, some Cardano pair r,s gives r+s=(U−3N)/3 and rs=N²; r has degree at most2 and satisfies r³=α². A noncube over a field containing ζ₃ gives an irreducible cubic, so r belongs to that field and α is a cube. The converse follows from the formulas directly. At a bank prime q as above, v_q(y)=v_q(w)=e and y²−w²=N³. Both terms are q-adic units after q^e scaling, and q odd, so the two valuations of α,α' are e and 3t+2e in some order. At every place of F₀ above q, v(α) is thus nonzero modulo3. Consequently α is not a cube in F₀, and g has no root there. In particular g is irreducible over K.

Since H=F₀(θ) with θ³=−4B and ζ₃∈F₀, α becomes a cube in H iff its class in F₀*/F₀*³ lies in the span of the class of −4B. Indeed a cube root of α in H transforms under the cyclic Kummer generator by multiplication by an element of μ₃, and the associated eigenspaces in H over F₀ are F₀, F₀θ, F₀θ². The case α itself a cube in F₀ has just been excluded. If the squareclasses of c and T differ, there is an automorphism of F₀ over Q that flips exactly one of y,w (their quadratic characters are distinct, including the possibility one is trivial). It swaps α with ±α'. Conjugate places above the same bank prime thus give valuations e and 3t+2e for α, distinct modulo3, whereas the rational −4B has valuation 2e at every one of these unramified places. This excludes either constant cube-class multiple of −4B. Hence α is not a cube in H in the distinct-squareclass case.

## 2. Nonzero translation group and full irreducibility at3 in every case

We first prove W nonzero, without using the torsion-field-degree trace argument (that degree is divisible by3 here).

For large n choose a prime
 q∈(n/5,n/4], q≡2 or5 mod9, q∤c.
The ordinary PNT in fixed arithmetic progressions ensures a log-weighted mass ≫n in these intervals before deletion, and deleting q|c costs at most log|c|≤n^.75. Thus such a q exists uniformly. For this q, v_q(n!)=4 (q>√n), so e=t=1. The local field F₀ at q is the unramified quadratic F_ur/Q_q: ζ₃ generates it since q≡2 mod3, and the other square roots are unramified because c unit and T has the same local squareclass as c.

Write a=q a₀ with a₀ q-adic unit. Since q≡2 mod3, every q-adic unit has a cube root in Q_q, by the cyclic residue group and Hensel's lemma (q≠3). Thus θ³=−4c q²a₀² generates exactly F_ur(q^(1/3)) over F_ur. The torsion field H has this completion at the chosen place, with residue field F_(q²), since the cubic factor is totally ramified. Over this local field, scaling (x,y)=(q^(2/3)X,qY) gives the good curve
 E':Y²=X³+c a₀²
over Q_q. The point P' reduces to (0,±√(c a₀²)) of exact order3: X has valuation t+e/3>0, while Y unit. Over F_q the curve E' has q+1 points since cubing is a permutation and ∑ χ(X³+c a₀²)=0. Consequently its Frobenius satisfies π²+[q]=0; over F_(q²) its group of points equals the kernel of [q+1] (π²−1=−[q+1]). In particular the 3-primary exponent divides3, since q≡2 or5 mod9 has 3|q+1 but 9∤q+1. No point there triples to a nonzero point of order3: such a preimage would have order9. Therefore no R∈E(H) can divide P by3, as reducing the good scaled model at this place would give such a preimage. This proves W nonzero.

For any bank prime q≠3, q∤c with e=1 or2, the scaling of Section 1 in the prime-division companion shows inertia on E[3] acts by ρ:(x,y)↦(ζ₃ x,y), a nontrivial order-three matrix on F₃². It fixes exactly the line V₀, since its only fixed geometric points are O and the two points of x=0. Thus the matrix is nontrivial unipotent, with unique invariant proper nonzero subspace V₀. The subgroup W⊂E[3] is invariant under the actual Galois image, so being nonzero contains V₀; either W=V₀ or W=V.

The quotient of the 9 actual [3]-preimages by V₀ is the set of the three ψ-preimages of P under φ. Their x-cubic g is irreducible over K by Section 1, and distinct points have distinct x (otherwise their negatives would force P of order ≤2). Hence the Galois action over K is transitive on those three quotient classes. Since it contains all translations by V₀, it is transitive within each class, proving irreducibility on all 9 labels regardless of whether W has size3 or9. As in the prime-division companion x-labels are distinct, K(R)=K(x(R)), and σP=±P implies the x-fiber polynomial descends to Q. Thus its degree9 irreducibility over K implies irreducibility over Q.

Moreover W⊂V₀ iff φ(R)∈E_{−27B}(H), because an automorphism over H translates R by an element of W and φ annihilates precisely V₀. If an x-coordinate of a ψ-preimage lies in H then that point lies in H (a sign change by an automorphism fixing H would negate its ψ-image P, impossible by positive height). Therefore
 W=V₀ iff α is a cube in H.
The forward implication follows from g having a root in H, the reverse from Cardano and the translation criterion. This proves the full-rank assertion in distinct squareclasses.

## 3. Exact rank-one criterion and sparse fixed-shift exceptions

Suppose c and T have matching squareclasses. Necessarily c>0, w∈K (also if both classes trivial). Put u=y/w=z√(T/c)>1 rational with w chosen positive; u²−1=n!/c=ab³/c. The cube class of α=a√c(u+1) in F₀ agrees with the rational number a(u+1)/c, since their quotient is (√c)³. A rational number that becomes a cube in a multiquadratic field is already a cube in Q: otherwise its cube-root polynomial irreducible cubic would give a degree3 subfield in an extension of 2-power degree. Hence α cube in H iff
 [a(u+1)/c]/(−4ca²)^j
is a rational cube for j=1 or2. For j=1 this is −(u+1)/(4c²a), a cube iff 4(u−1) is a rational cube, by (u−1)(u+1)=ab³/c. For j=2 it is (u+1)/(16c³a³), a cube iff 4(u+1) is a rational cube (multiply by (4ca)³ or divide). These conditions cannot both occur since the class of −4B is nontrivial of exact order3 and would then give two distinct equal powers. Thus the rank-one criterion is exact.

For fixed c>0 write c=d s² with d positive squarefree, s∈Z>0. Matching means T=d, hence u=z/s. If v³=4(u±1) for v∈Q, the denominator of v divides s (its cube divides s in lowest terms), so x=sv∈Z. Rearranging u=(x³/(4s³))∓1 and n!=c(u²−1) gives
 16s⁶ n! = c(x⁶∓8s³x³).
The fixed integral polynomial on the right does not split completely over Q: the nonzero roots are the cube roots of ±8s³ and two are nonrational. Apply the [previous nonsplit polynomial-factorial count, Theorem 1 in the TeX note](../source/factorial-polylog-bound.tex) to each sign (its F is the nonzero integer constant 16s⁶). This gives O_c(log(2X)) rows n≤X where the rank-one condition holds. Matching cannot happen at c<0 as T positive, so there every sufficiently large row has full W.

## 4. Exact field discriminants

At internal q≤n with q∤6c, K is locally unramified. If e=v_q(a)=0, E has good reduction, [3] finite étale and all preimages unramified; exponent zero. For e=1 or2, the short minimal model is additive with singular reduction origin. The actual P has both coordinates of positive valuation (v x=e+t≥1 and v y=e), even for t=0, so its reduction is singular and it has nonzero component class. Over a maximal unramified extension the component group has order exactly3: potentially-good reduction gives size at most4, and P₀=(0,√B) is order3, reduces to the singular origin and gives a nonzero component class. Thus [3] cannot map any point from the unramified field to P, since multiplication by3 on the component group vanishes. Over the tame cubic scaling extension q^(e/3) the curve has good reduction, hence [3]-preimages unramified there. Inertia in the degree9 x-fiber therefore has order3 and no fixed labels (a fixed x-label would give a fixed point of the fiber over the unramified field, since P unramified and not 2-torsion). Its three cycles of length3 give maximal-order discriminant exponent 9−3=6.

For q>n, q∤6c, E good and 3 invertible, so both torsion and preimages unramified over K as in the prime-division companion. If h=v_q(n!+c) even, K unramified, exponent0. If h odd, over Q_q the sign-absorbed inertia involution acts v↦b−v on V=F₃², with one fixed label and four transpositions. Thus exponent4. Complex conjugation fixes P (K real), det−1 on E[3] and eigenvalues ±1; its affine involution has exactly3 fixed labels (as in the companion) and three transpositions. Hence L₃ signature (3,3) and negative discriminant.

The uniform lower bound follows by applying the cube-radical log mass Cn from the prime-division companion and deleting q|6c at cost o(n): degree9, internal exponent6. For fixed c each exceptional q|6c has fixed local K_v=Q_q√c eventually. The same deep-formal argument as in the prime-division companion gives P−P₀ arbitrarily deep in the formal group (choose the local sign P₀), and a formal [3]-preimage exists over this fixed local field for large n by the formal logarithm domain. Choose also a 9-torsion point Q₀ with [3]Q₀=P₀, defined over F(E_B[9]); adding it gives one preimage, and all the others lie in that field (which contains E[3]). Finite local sextic twist classes Q_q*/Q_q*⁶ imply bounded splitting fields here, hence bounded local discriminant exponents independent of n. This proves the displayed fixed-parameter discriminant formula.

These actual prime-division fields contain an exact rank-one-vs-rank-two Kummer criterion at3. The field discriminants capture parity of exterior valuations, not the exclusion of all squareful rows. In particular neither irreducibility nor the sparse rank-one exceptions imply squarefreeness.
