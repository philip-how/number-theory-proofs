# A single nonowner place: Hilbert-90 reduction and fixed/moving polynomial abc exclusion

31 December 2026. This advances the prior single-place cyclic norm-one barrier: the affine Hilbert-90 solution necessarily has FULL relative degree, because the owner ideal has only one p-orientation. That permits a polynomial radical contradiction for cyclic degree at least three (and for degree two at depth at least three). Two tiers are kept distinct: the bounded-bank/height theorem uses the named independently verified relative abc via a classical fixed-divisor consequence; the subpower-height extension uses the moving binary forms theorem of the public OpenAI December 11 preprint, not claimed independently kernel-verified here. Neither tier proves that arbitrary actual singleton owners admit a small representative or that fixed-shift rows are squarefree infinitely often.

## 1. Actual setup and statement

Fix D=2^t, t≥3, d=φ(D), K=Q(z), z=ζ_D. Let a≥2 vary, p odd satisfy actual p^h|a^d+1 with fixed h≥2. Then p splits completely in K and η=a−z vanishes at exactly one place P above p, with depth at least h. Choose ideal bank I prime to p of norm B, a bounded compensator J₀ of norm κ from a fixed finite menu prime to p, and a balanced generator W of P^h I J₀, as in the earlier joint-collapse notes. Thus Norm W=κ B p^h, valuation exactly h at P and zero at every other p-place, and every archimedean embedding has magnitude between fixed positive constants times (B p^h)^(1/d). The lower bound follows from the upper balance and the product norm. When bank and compensator are actual physical factors the quotient V=η/W is integral; the local argument allows arbitrary banks.

Fix a nonidentity automorphism σ of K/Q of order l≥2, and L=K^<σ>, m=[L:Q]=d/l. Require ONE reconstruction only: at nonowner Q=σ^(−1)P, assume V≡α/β mod Q^h with α,β∈O_K nonzero, houses ≤H and β a Q-unit. This refers to the chosen balanced W, no independent arbitrary unit corrections.

If h(1−1/l)>1 (in particular h=2,l≥3, or h≥3,l≥2), then:
* For any fixed bounded B,H, all sufficiently large actual p exclude such a one-place reconstruction, using the independently verified fixed-field abc theorem and its classical fixed-polynomial consequence.
* Using the public OpenAI December 11 2026 moving binary forms Theorem B, the same holds uniformly for B,H=p^o(1). More quantitatively there exists a positive constant ε₀ depending on K,h,σ and the named theorem's error constant such that the same holds for B,H≤p^ε₀. No explicit ε₀ is claimed from that theorem.

This overcomes the previous norm-one branch for a cyclic automorphism of order at least three without requiring a second nonowner reconstruction, even for algebraic fractions. In h=2,l=2 the polynomial radical degree remains critical, so no general exclusion follows by this argument.

## 2. One-place difference and cyclic norm one

Write Z=Wα+βz. Owner P and the single reconstructed Q both satisfy Z≡aβ modulo their h-th powers. The algebraic integer
  F=σ(Z)β−Zσ(β)
is therefore divisible by P^h. Let T=F/W. Its denominator ideal is supported in the fixed compensator and bank: T I J₀ is integral, so κB T∈O_K. Every archimedean embedding has |τ T|≪_K H² by the two-sided balance of W, hence h_abs(T)=O_K(1+log B+log H) (including T=0 separately).

Expanding F gives the exact affine difference equation
  σW=A W+C,
  A=(T+ασβ)/(σα·β),      C=−(σβ/σα)(σz−z).
Here α,β nonzero and σz≠z so C≠0. The absolute heights of A,C are O_K(1+log B+log H), by bounded field operations and fixed roots of unity. In the ranges B,H=p^o(1), this implies each archimedean conjugate of C is p^o(1), while W has every conjugate at least p^(h/d−o(1)). Thus A=σW/W−C/W is nonzero for large p, and its relative cyclic norm a_A=N_(K/L)A obeys
  |τ(a_A−1)| ≤ p^(−h/d+o(1))
at every embedding τ of L: the product of the cyclic ratios σW/W telescopes to one, all are bounded by constants from balance, and each perturbation C/W is p^(−h/d+o(1)).
The algebraic number a_A−1 has absolute height O_K(1+logB+logH)=o(log p). If nonzero, its finite denominator norm is at most exp(O_K(h_abs(a_A−1)))=p^o(1), so its nonzero rational norm has absolute value at least p^−o(1). Contradiction with all archimedean values p^(−h/d+o(1)). Consequently a_A=1 exactly. This gives the precise cyclic norm-one branch in the earlier single-place note, now for general algebraic α/β and subpower heights. The same argument is valid with fixed bounded B,H, and with small fixed power exponents after choosing them below a fixed threshold; all O constants involve only fixed K,σ,h.

## 3. Affine Hilbert-90 line and unique-owner full degree

By cyclic Hilbert 90, a_A=1 means the homogeneous difference equation σu=A u has a nonzero solution u∈K, and its L-solution space is one-dimensional. Since the inhomogeneous equation has the actual solution W, choose a particular solution w₀∈K. Then every solution has
  W=w₀+u R=u(R−r₀),     R∈L,    r₀=−w₀/u∈K.
The choices u,w₀,r₀ can be made with absolute heights O_K(1+logB+logH) without invoking an ineffective search. Fix an L-basis of K once and write the L-linear map X↦σX−AX as an l by l matrix. Its coefficients and those of C in this basis have heights O_K(1+logB+logH) by fixed trace-dual coefficient functionals and bounded field operations. Gaussian elimination on a nonzero minor gives one nonzero homogeneous solution and a particular solution, with boundedly many field operations at fixed dimension l; their heights have the same logarithmic bound. The height bound for r₀ follows. For fixed B,H, T and α,β have finitely many possibilities (Northcott, or bounded coordinates after multiplication by κB), and this selection can be fixed across that finite menu.

Because W is balanced and u,r₀ have subpower heights, every archimedean conjugate of R=W/u+r₀ has magnitude p^(h/d+o(1)). More precisely for sufficiently small power exponents of B,H,
  h_abs(R) ≥ (h/d)log p−O_K(1+logB+logH).                                         (1)
The finite denominator support of R is contained among rational primes below ideals where u is not a unit or r₀ not integral, with total logarithmic weight O_K(1+logB+logH); this follows since W is integral. The same bound holds after pushing these places down to L (each rational/relative prime log norm can only decrease).

Crucially r₀ must generate K over L for sufficiently large p in these ranges. If r₀ belongs to a proper intermediate field L' then R−r₀∈L'. Since u has subpower height and p splits in K, u is a p-unit at every place above p for large p (a nonzero additive valuation costs ≥(log p)/d in the absolute height of u or its inverse). The element W/u therefore has the unique positive p-adic valuation h at P, all other places zero. But an element of L' has identical valuations at all primes of K above its L'-prime, since p splits completely and relative ramification degree is one; each such fiber has [K:L']>1 primes. Contradiction. Thus [L(r₀):L]=l. In particular
  f(X)=N_(K/L)(X−r₀)=prod_(j=0)^(l−1)(X−σ^j r₀)
is a SEPARABLE monic degree-l polynomial over L, and its coefficients have height O_K(1+logB+logH). If r₀ or u vary with p, the same argument applies pointwise once their height bounds make u p-unit (choose fixed power exponents sufficiently small). This full-degree constraint is forced by the actual unique owner ideal, not an assumption on a generic polynomial.

## 4. The radical of the norm polynomial is concentrated at p

We have exact f(R)=N_(K/L)(W/u)≠0. Let `mathcal F(X,Y)=Y f_h(X,Y)`, where f_h is the homogeneous form of f of degree l. This form is squarefree of degree l+1 (monicity ensures infinity is not already a root). Its height is O_K(1+logB+logH). Put point R_*= (R:1)∈P¹(L), off its zero divisor.

Use the normalized truncated reduction count N_L^(1)(mathcal F,R_*), with each prime ideal counted once when the form and point, scaled locally to primitive, meet after reduction. Outside p, the following are bad primes whose total log-norm weight is O_K(1+logB+logH): those below bank/compensator primes, those below a nonunit of u or a denominator of r₀, and fixed base-field constants as necessary. This bound follows from the norm of the bank and the absolute heights of u,r₀ (finite zeros and poles counted with multiplicities dominate their supports). At every other prime of L, R is integral, f coefficients integral and monic, W and u are units at all places above it, so f(R) is a unit; reduction of mathcal F at R_* is nonzero. At rational p all of u is a unit and r₀ integral for sufficiently small powers, so R integral there. Exactly one L-prime P_L has f(R) valuation h, inherited from the sole positive W-valuation and relative residue degree one. All other L-primes over p have zero valuation. Hence
  m N_L^(1)(mathcal F,R_*) ≤ log p + O_K(1+logB+logH).                              (2)
This remains valid when coefficients and point vary, since at good primes the polynomial has integral monic coefficients and R integral; the bad set accounts for every denominator.

## 5. Fixed bounded menu: consequence of the named independently verified relative abc

Use Alpöge–Anonymous–Claude AbcInequalityRelative.AllDegrees at pinned d4095ece07abc1a29b3b774a14932f72dc158b13, statements/AbcInequalityRelative.lean and its independently kernel-checked proof wrapper, Sutherland exact target report https://math.mit.edu/~drew/alpoge-anon-claude/. For every fixed number field the named verified slope-one theorem gives ordinary logarithmic abc with each fixed increment. We use this published theorem, not a new Lean replay.

For clarity the standard fixed squarefree-divisor consequence is as follows. For a fixed squarefree binary form F of degree n₀ over a fixed number field L, let S₀ be its n₀ geometric zeros in P¹. Choose a fixed Belyi map ψ:P¹→P¹ over a finite extension L' of L, sending S₀ into {0,1,∞} and branched only above those three values (standard marked-point Belyi theorem, used in Elkies's deduction of Mordell from abc). If the map has degree b, Riemann–Hurwitz gives exactly b+2 distinct geometric preimages of {0,1,∞}. Outside finitely many bad places, the abc truncated count of ψ(P) is bounded above by the count of contacts with S₀ plus the sum of counts with the b+2−n₀ extra fixed points. Each extra point contributes at most h(P)+O(1), by the elementary normalized local-height bound for a point divisor on the line. The normalized height h(ψ(P))=b h(P)+O(1). Applying fixed-field abc over L' and choosing its increment arbitrarily small gives
  (n₀−2−δ) h(P) ≤ N_L^(1)(F,P)+O_(F,L,δ)(1)
for any fixed δ>0. Here normalized counts of contacts with the full L-defined S₀ do not increase under the fixed field extension outside the finitely many bad reduction/ramification primes: reduction tests pull back and normalized summed residue degrees equal the unramified base weight. All constants are fixed. Points reducing identically to an extra geometric point or branch preimage can be omitted as a finite bounded-height set. This is the usual fixed polynomial consequence of abc, with infinity marked separately.

For bounded B,H, the data mathcal F range through a finite menu, so apply this consequence with n₀=l+1 to (1) and (2). Multiplying by m=d/l and dividing by log p gives
  (l−1−δ) h/l ≤ 1+o(1).
Choosing δ>0 sufficiently small contradicts h(1−1/l)>1. This proves the bounded-menu single-place theorem using the independently verified named abc theorem and the classical fixed-divisor implication.

## 6. Moving subpower bank and height: separate published Theorem B input

For the stronger moving result we use a DIFFERENT external theorem: OpenAI, The abc conjecture, December 11 2026, Theorem B (Moving binary forms), official paper at https://github.com/openai/math/tree/main/preprints/The-abc-conjecture-December-11-2026 (paper.pdf file blob 9fbc934a8af2529c1290aea23c8103e26763cafd). Its precise statement on p. 2 is also readable in the public mirror https://4unitmaths.com/abc-openai.pdf#page=2: for field degree bounded by d, squarefree binary form F of fixed degree n₀≥3, point P away from its divisor and fixed δ>0,
  (n₀−2−δ) h(P) ≤ N_K^(1)(F,P) + C_(d,n₀,δ)(1+h(F)+log|disc K|/[K:Q]).
This is a named public moving-divisor preprint theorem. We have inspected its precise statement but are NOT claiming independent Lean verification of this moving target or identifying it with the separate Alpöge–Anonymous–Claude fixed-field theorem. Its error coefficient is not claimed effective.

Apply it in fixed L to the moving form mathcal F above. Its degree n₀=l+1 is fixed, it is squarefree by the unique-owner full-degree argument, and its height is O_K(1+logB+logH). Combining (1) and (2) gives
  (l−1−δ) h/l ≤ 1 + O_(K,h,δ)((1+logB+logH)/log p).
Thus if B,H=p^o(1), the same contradiction holds. All other steps of the proof use bounded field operations, exact ideal divisibility, and inequalities with fixed constants; consequently by choosing B,H≤p^ε₀ for sufficiently small positive ε₀ (depending on the fixed field, depth, automorphism and named theorem constant), the errors can be made smaller than the fixed gap in h(1−1/l)>1. This gives a positive power existence statement but not an explicit exponent. The moving Theorem B is the only additional input in this stronger uniformity.

This is a genuine single-nonowner-place exclusion for actual owners at small reconstruction heights, not a guarantee that an arbitrary owner has such a representative. At critical square depth it applies to automorphisms of order at least three, which exist for D≥16, and still does not eliminate unbounded generic local residuals or prove a fixed-shift squarefree-infinitude theorem.
