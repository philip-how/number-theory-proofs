# Classical logarithmic depth gap at 45/7 and a named effective positive linear gain

This refines the [unconditional elementary 45/7 positive-shift theorem](shifted-power-pointwise-owner-depth-positive-shifts.md). The earlier theorem is independent of this result. Sections 5–6 prove an unconditional classical unbounded additive gap and, using a classical explicit hyperelliptic bound, a logarithmic additive rate. The stronger linear gain of Sections 1–4 uses the explicit-threshold Mordell height bound in the comparator-verified Sernau version of the Alpöge–Anonymous–Claude results. This deduction has not separately been formalized in Lean; we use the named statement with its usual arithmetic interpretation of plane-model, genus, absolute logarithmic height and root discriminant. It is not a fixed-shift squarefree-infinitude theorem.

**Classical theorem.** For fixed b≥2 and C≥1, along every sequence of actual square divisors (1+k b^m)²|b^n+C with m→∞,

    n−(45/7)m ≥ (log m)/(51200 log b)−O_(b,C)(1).

In particular the additive gap tends to positive infinity. Section 5 gives a short classical Faltings proof of the latter; §6 obtains the logarithmic rate by classical effective hyperelliptic estimates.

**Stronger theorem (using the named effective statement).** Define

    K_* = 60^(2·10^8),   ω = 1/(1000 K_*).

For every fixed integer base b≥2 and fixed positive integer shift C, all sufficiently large integers m satisfy, for every integer k≥1 and n≥1,

    (1+k b^m)^2 | b^n+C  implies  n>(45/7+ω)m.

Thus a fixed positive gain above 45/7 holds pointwise for arbitrary residual index and arbitrary cofactor. The gain is extremely small; the improvement comes from a fixed-degree genus-two representation of the previously unresolved rational norm carry.

## 1. Named height input

Use the precise statement `mordell_effective` in the comparator-verified Sernau presentation, https://math.mit.edu/~drew/abc-lean/index.html, lines 1254–1270 (independent verification summary at the top of the page). For a geometrically irreducible affine plane curve over a number field K of degree d and discriminant D_K, birational over an algebraic closure to a smooth proper curve of genus at least two, if its polynomial has total degree at most δ and coefficients of absolute logarithmic heights at most H, every rational point of the curve over K has each coordinate of absolute logarithmic height at most

    (15δ)^(2·10^8) (H + log |D_K|/d)
       + (15δ(1+log d))^(10^15).

Here we use degree δ=4 over a field of degree at most two, with bounded-in-terms-of-row logarithmic root discriminant. The coefficient multiplying H+log(root discriminant) is K_*. We rely on this entire explicit height bound, not just ordinary Faltings finiteness.

## 2. Reduction to the remaining near-square norm obstruction

Use the exact normalization of the positive-shift theorem: X=b^m, Q=(b^n+C)/(C D²), D=1+kX, P=b^{n-6m}/C, B=3P. Its independently proved preliminary bound n≥6m−O_(b,C)(1) remains valid. Suppose n≤(6+η)m, with η=3/7+ω, and choose δ=ω/2, so θ=η+2δ=3/7+2ω<1/2.

The small-index tiny-cube and extra-carry arguments in §3a of that theorem use only η<1/2, not η<3/7: the square-lift term is o(D²), and kA1=O(X^(4η−1)+X^(η−1/3))=o(X), J=o(k). The middle-index branch again uses just positive δ and θ<1/2. The entire large-index branch in §4 uses h²=o(X) from θ<1/2 and h^5=o(X²) from η<4/5; hence it is unchanged. All of those branches remain excluded for our η,δ.

The only remaining case is the near-square range

    sqrt(X/(6C)) ≤ k ≤ X^(1/2+θ/2).

In the notation of the earlier proof, its exact carries have r>0, a≠0, and

    3k²=aX+t, 4kt=3a+rX,
    z=t/X, U=17B−ℒ, ℒ=8a²−3rt−12dk,
    z²−U=−(2ak+17r)/X²,
    az−(B−U)=(4ak+16r)/X²,

all fixed lattice denominators, with z>0. Define z0=(B−U)/a, Δ=a(z−z0), and

    F=(B−U)^2−a²U
     =a²(z²−U)−2azΔ+Δ².

These identities are exact. As in the prior proof r=o(X) because kz=O(X^(1+η)/k)=O_C(X^(1/2+η)), and k=o(X). If a<0 then |a|<z, |ak|≤kz=o(X), so Δ=o(1/X) and its fixed lattice forces Δ=0 even without a bound on F. But then z=z0 and z²+az−B=z²−U. We require additionally F=0 in the prior argument; here this follows directly: |a|<z≤O(X^η), and the exact norm with Δ=0 satisfies
    |F|≤a²(2|a|k+17r)/X²=O(X^(−3/2+3η))=o(1),
using kz,r=O(X^(1/2+η)). Since F has fixed denominator, F=0. Thus z²+az=B, and the exact expanded product gives 2k(t−k²)=a≠0, impossible |a|<z=o(k).

Hence a>0. Then z−z0=(4k+16r/a)/X²=o(1/X), whereas z≥1/(CX), so 0<z0<z. Also z²−U<0. Thus F<0, in particular F≠0. We will show this is impossible via the named effective Mordell theorem.

## 3. Small height of the moving target

From 3k²=aX+t, we have a≤3k²/X; from the actual quotient bounds k²t=O(X^(2+η)), hence z=O(X^(1+η)/k²) and r≤4kz=O(X^(1+η)/k). Expanding the exact formula for F using these estimates gives

    |F| = O(k^7/X^5)
         + O(k³ X^(η−3))
         + O(X^(2η−1)/k)
         + O(k^6/X^6 + X^(2η−2)/k²).

Indeed the first term bounds a³k/X², the next two bound a²r/X², a²zk/X² and azr/X², and the last two bound Δ². In this range k≤X^((1+θ)/2), θ<1/2; every term except k^7/X^5 is o(1) with a fixed power margin. Since F is a nonzero rational of bounded denominator, |F|≫1; therefore k≫X^(5/7).

It follows that

    a=3k²/X−z ≫ X^(3/7),
    z=O(X^(η−3/7))=O(X^ω).

The error z²−U=−(2ak+17r)/X² is o(1), so U>z²≥0 and U≤O(X^(2ω)); as U has bounded denominator, U≫1. Since |F|=O(X^(−3/2+7θ/2)+1)=O(X^(7ω)), the identity F=(B−U)^2−a²U and positivity B−U=a z0 imply

    B−U ≍ a sqrt(U),   B ≍ a sqrt(U).

Indeed |F|/(a²U)→0 and U/(a sqrt(U))=sqrt(U)/a→0. All implicit constants so far depend only on fixed b,C,η,δ. In particular B≫X^(3/7). Since B=3b^j/C with j=n−6m, this forces j→∞ along the assumed sequence.

## 4. Exact genus-two quartic with a large rational coordinate

Split j=3t+i with t≥0 (for large X) and i∈{0,1,2}. Let Y=b^t, and b_i=3b^i/C, a member of a fixed finite rational menu. Then B=b_i Y³. From the exact definition F=(B−U)^2−a²U we obtain the rational point (Y,a) on the degree-six plane curve

    U Z² = (b_i T³−U)^2−F.

To obtain a smaller degree bound in the named height theorem, pass to K=Q(sqrt(U)), of degree d≤2, and put V=B−U−a sqrt(U)∈K. Its conjugate expression with plus sign satisfies (B−U−a sqrt(U))(B−U+a sqrt(U))=F≠0, so V≠0. Adding the expressions gives V+F/V=2(B−U). Thus the exact point (Y,V) belongs to the plane quartic

    G(T,W):=W²+2UW+F−2b_i W T³=0.                        (4)

This polynomial is geometrically irreducible: as quadratic in W over the rational function field of T, its discriminant is 4[(b_i T³−U)^2−F]. That degree-six polynomial is separable, since its roots satisfy T³=(U±sqrt(F))/b_i and the two constants are distinct and nonzero (F<0,U>0). A separable positive-degree polynomial is not a square in the algebraic closure's rational function field. Therefore the quadratic is irreducible there, and Gauss' lemma gives absolute irreducibility of the bivariate G. Its smooth projective model has genus two by Riemann–Hurwitz for the degree-two projection to the T-line: exactly the six simple finite zeros of the discriminant ramify, and infinity does not since the degree is six. Equivalently, (4) is birational over K to the preceding hyperelliptic curve by W=b_i T³−U−Z sqrt(U). Thus it satisfies the geometric hypothesis of the named plane-curve theorem.

All denominators of U and F are bounded by a fixed integer because they are built from fixed-lattice carries and B. By §3, U=O(X^(2ω)) and |F|=O(X^(7ω)), so every coefficient of G has absolute logarithmic height at most 7ω log X+O_(b,C)(1). (The multiplier b_i has fixed height.) This is the ordinary rational coefficient height, which equals the absolute logarithmic coefficient height over K. If U=u/v in lowest positive terms, both integers, v is bounded and u=O(X^(2ω)). If U is not a rational square, K=Q(sqrt(uv)), hence |disc K|≤4uv=O(X^(2ω)); its logarithmic root discriminant is ≤ω log X+O(1). When U is a rational square K=Q and that logarithm is zero.

Apply the named theorem with δ=4 at the actual K-point (Y,V), using only its coordinate Y, a positive rational integer. Since B=b_i Y³≫X^(3/7),

    log Y ≥ (1/7)log X−O_(b,C)(1).

But the named statement gives

    log Y ≤ K_* (8ω log X+O_(b,C)(1))
            + (60(1+log 2))^(10^15).

The coefficient of log X on the right is 8K_*ω=8/1000<1/7, contradicting the lower bound for sufficiently large X. This excludes the final near-square case and proves the theorem. ∎

## 5. Classical unbounded additive gap at the 45/7 endpoint

The same exact genus-two construction also yields a stronger classical result than the original elementary liminf bound, with no effective Mordell input. Fix any real A0 and suppose on a sequence m→∞ that actual divisibility holds with n≤(45/7)m+A0. In the carry proof use η=3/7 and a fixed δ>0 sufficiently small that θ=3/7+2δ<1/2. All fixed multiplicative constants in the size bounds now also depend on A0 (since N=O_(b,C,A0)(X^(6+3/7))). As in §2, all branches except the near-square a>0 branch are excluded using only η<1/2 and θ<1/2. The a<0 proof remains elementary and unchanged, since 3η<3/2. Thus F<0 and the exact estimates of §3 imply k≫X^(5/7), a≫X^(3/7), and z=O(1), so U=O(1) with U>z² and bounded denominator.

We additionally have U−z²=(2ak+17r)/X²=o(1); because U is positive and has a fixed bounded denominator, U is bounded below by a positive constant, and consequently z≫1. The actual bound k²t=O(X^(2+3/7)) and t=zX now give k²=O(X^(1+3/7)), i.e. k=O(X^(5/7)). Substituting this into the exact bound |F|=O(k^7/X^5)+o(1) of §3 shows |F|=O(1). Thus both U and F range over fixed finite rational menus, because their denominators are bounded independently of the solution.

Select a subsequence where U,F are fixed, and j mod 3 is fixed. The exact relation B≈a sqrt(U)≫X^(3/7) implies j→∞. In (4) the field K=Q(sqrt(U)) and quartic G are now fixed. The geometric irreducibility and genus-two proof in §4 is classical and does not use the named height statement. Ordinary Faltings' theorem says its smooth projective model has finitely many K-points, hence its affine plane model has finitely many K-points (singular points are finite, or here use the separable quadratic presentation over the function field). Yet (Y,V) gives K-points with Y=b^t→∞, contradiction.

Since A0 was arbitrary, this proves n−(45/7)m→+∞ along every sequence of genuine owners with m→∞, without the named effective input. ∎

## 6. Classical effective logarithmic additive gap

There is also a quantitative classical refinement of §5, without the named effective Mordell theorem. We use Bérczes–Evertse–Győry, *Effective results for hyper- and superelliptic equations over number fields*, arXiv:1301.7168v1, Theorem 2.2 (page 4, equation (2.6)), https://arxiv.org/pdf/1301.7168v1. For an integer polynomial f of degree d≥3 without multiple roots and a nonzero integer b0, the theorem over Q with S consisting of the infinite place gives, for any integer solution f(x)=b0 y²,

    h(x) ≤ (4d)^(212d^4) exp(50 d^4 hhat),
    hhat=log max(1,|b0|,|coefficients of f|).

Here h is absolute logarithmic height. This is an ordinary classical effective theorem, not the named Lean statement.

Let A=n−(45/7)m and L=b^max(A,0). To prove the logarithmic lower bound it suffices to treat owners with A≤(log m)/(51200 log b), since the other owners already satisfy it. On any such unbounded sequence, L is at most a fixed power of m, in particular L=X^{o(1)}, and N≤O(X^(6+3/7)L). Use the main carry proof with a fixed η slightly above 3/7, and δ chosen with θ<1/2: all other branches are excluded exactly as in §2, leaving a>0 and F<0 of fixed denominator. Keep L explicit in the near-square estimates instead of absorbing it into η. The actual product gives k²t=O(X^(2+3/7)L). Hence z=O(X^(1+3/7)L/k²) and r=O(X^(1+3/7)L/k). The expansion in §3 now gives

    |F| = O(k^7/X^5)+o(1),

because the other terms previously bounded by a fixed negative power of X gain at most fixed powers of L=X^{o(1)}. The constants in the dominant first term, coming from a≤3k²/X, are independent of L. Since F≠0 has bounded denominator, k≫X^(5/7) follows. Therefore z=O(L), a≫X^(3/7) and U=O(L²+1)=O(L²). Also U−z²=o(1) with a fixed power margin and U positive of bounded denominator, so z≫1. Thus the product bound k²t=O(X^(2+3/7)L) gives k²=O(X^(1+3/7)L), i.e. k≤O(X^(5/7)L^(1/2)). Returning to the norm estimate gives F=O(L^(7/2)). Again B≈a sqrt(U)≫X^(3/7): indeed |F|≤L^(7/2)=X^{o(1)} whereas a²U≫X^(6/7), and sqrt(U)≤O(L)=X^{o(1)}≪a.

Now split j=n−6m=2t+i with t≥0 for large X and i∈{0,1}, and let Y=b^t, b_i=3b^i/C. The exact equation

    U a²=(b_i Y²−U)^2−F

has right-hand polynomial of degree four without multiple roots, since its roots satisfy T²=(U±sqrt(F))/b_i and those two constants are distinct and nonzero (F<0,U>0). The rational parameters a,U,F,b_i all have fixed denominators. Choose a fixed positive integer H0 with Z=H0 a∈Z. Choose another fixed positive integer H1 clearing denominators of both the polynomial (b_i T²−U)^2−F and U/H0² for all rows. This gives the integer hyperelliptic equation

    f(Y)=b0 Z²,    f(T)=H1[(b_i T²−U)^2−F],
    b0=H1 U/H0²∈Z_{>0}.

Here all coefficient magnitudes of f, and b0, are O(L^4) because the constant coefficient contains U² (|F| itself is O(L^(7/2))). The factors H0,H1 are fixed. Hence for d=4 the theorem quoted above gives

    log Y ≤ (16)^(212·4^4) exp(50·4^4 [4log L+O(1)])
          = O_(b,C)(L^51200).

Since B=b_i Y²≫X^(3/7), log Y≥(3/14)log X−O(1)≫_b m. We obtain

    log L ≥ (log m)/51200−O_(b,C)(1).

The right side tends to infinity, so L>1 for large m and thus A>0. As log L=A log b, we conclude

    n−(45/7)m ≥ (log m)/(51200 log b)−O_(b,C)(1).

This holds uniformly for all owners with m large: if violated infinitely, the violating sequence satisfies the assumed logarithmic upper bound, and the estimates just given contradict it with constants depending only on fixed b,C and the fixed choices of δ,η. Together with the automatic complementary range this proves the classical logarithmic additive theorem. ∎

## Scope

The fixed positive linear gain beyond 45/7 is extremely small, using the named explicit Mordell bound; the logarithmic additive gap at 45/7 is an independent classical conclusion. It is not an elementary gain. The introduced genus-two quartic and coefficient/discriminant estimates are actual polynomial equalities and unconditional algebraic facts; only its uniform explicit rational-coordinate height bound uses the named result. The final step needs B to be a fixed-base power times a fixed rational coefficient; it is not asserted for arbitrary integer M in the pure integer/factorial modulus theorem. No isolated owner of arbitrary small radix depth is excluded, and no fixed-shift squarefree-infinitude claim is made.
