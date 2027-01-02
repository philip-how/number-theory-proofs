# Pointwise escaping radical support for actual high square owners via named EffectiveSubspace

2 January 2027. This upgrades several earlier classical density screens to pointwise moving-support exclusions at exponential heights, using the independently kernel-checked **named** EffectiveSubspace theorem, not its separate rational ABC theorem. The conclusion is a restriction under that named input, not an elementary proof and not a restriction on unrestricted native owners. No independent replication of the EffectiveSubspace proof is asserted.

## 1. Named inputs and general fixed-frame extraction

Use exactly the EffectiveSubspace theorem and normalization recorded in shifted-power-effective-subspace-full-specialization.md, §1: theorem EffectiveSubspace.ExplicitBounds.SubspaceTheorem.exists_hyperplane_of_singleBound, source https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/logs/EffectiveSubspace.lean , independently checked with the three standard axioms in the named archive. Over Q for dimension D, a fixed finite menu of R0 forms, normalized product at all infinite and selected finite places ≤H(z)^(-D-1/(t+1)), and

    h(z)> B(D,R0,1,t) (1+max formheight + ∑_{q selected} log q),

the conclusion is a nonzero rational relation of absolute logarithmic projective height ≤4^D(D+1)^2(1+max formheight). Here h=log H and determinant-independent frames at each place as in the theorem. All frame choices among the fixed menu are allowed; the number or identity of the selected places is not fixed, only their sum of log norms enters the threshold.

Suppose an actual row n has primitive integer vector z from a fixed-dimensional construction with h(z) between c0 n and C0 n for fixed positive constants, fixed-menu local frames, and unnormalized product of their evaluations ≤exp(−ηn) for fixed η>0. Since finite maximum norms equal 1, the normalized product is ≤H(z)^(-D) exp(−ηn). Choose fixed t with C0/(t+1)<η (e.g. half the margin). If the selected finite support has log product ≤ε n for sufficiently small effective ε>0 depending on the fixed parameters, the strict height threshold holds for large n, because B and formheight are fixed. Therefore every such vector lies on one of a FINITE, fixed menu of rational hyperplanes, since their relation heights are absolutely bounded. Zero evaluations themselves give one of finitely many fixed forms as a relation.

The relevance is the previously proved classical result in fermat-fixed-exponential-algebraic-graph-finiteness.md: for fixed nonzero algebraic graph P(b^n,p)=0 and p²|b^n+c, the actual owner primes p are bounded (ineffectively), using the classical p-adic Subspace theorem and fixed resultant/square-depth marker. The target polynomial T+c is squarefree with nonzero constant since c≠0. Graphs containing only the exponential variable give finitely many n directly, and graphs containing only p give bounded primes. Thus a fixed finite graph menu excludes every exponentially high actual p at all sufficiently large n. The fixed-graph finiteness is classical; only the pointwise finite-menu extraction from moving support is using named EffectiveSubspace.

## 2. Predecessor radical support at an actual square owner

Fix b≥2,c≠0, δ>0, J≥2, η>0. At actual p²|b^n+c with log p≥δ n, put X=b^n, Y=p−1=tV and

    x=log X, y=log Y.

Suppose the retained smooth predecessor part V (which may have arbitrary moving prime support) satisfies

    (J+1)y−x−J² log t ≥ η n.                       (1)

Then there exists effective ε>0 (depending only the fixed parameters and named theorem constant) such that all sufficiently large such actual owners must satisfy

    log rad(V) > ε n.                               (2)

The eventual threshold n0 need not be effective because the final fixed-graph finiteness is classical. In particular no sequence of exponentially high genuine W p with log rad(V)=o(n) is possible in this residual regime, even if V uses many moving primes and its radical greatly exceeds every polynomial in n. This is broader than the fixed-S coindex support statement, under the named stronger input.

Use the original audited predecessor determinant coordinates, integral and primitive with z_01=−1:

    z_0j=((−Y)^j−1)/p,     1≤j≤J,
    z_1j=(−X(−Y)^j−c)/p,  0≤j≤J.

At infinity use coordinates. For finite q|bV use reference z_0J, differences z_0j−z_0J for j<J, one-row differences z_1j−z_1J for j<J and cross z_1J−c z_0J. Determinant ±1, fixed coefficients. The actual unnormalized arch log sum is (J+1)x+(J²−J−1)y+O_J,c(1); finite forms give at most −Jx−J² log V (since p not among retained primes: p∤p−1 and large p∤b). Thus total upper is x−(J+1)y+J²log t+O(1)≤−ηn+O(1). The coordinate height is x+(J−1)y+O(1)=Θ(n) since fixed J and p² contact bound p²≤X+|c|. Selected log support is log rad(bV). Apply §1 with log rad V≤small ε n. Any extracted nonzero linear relation among z coordinates gives a fixed nonzero polynomial relation in X,Y (distinct nonconstant monomials in numerators ensure nonzero), hence a fixed graph in X,p. Contradicted by fixed-graph finiteness for growing p. This proves (2).

For Y fully retained (t=1), any fixed exponent fraction y/x≥θ0>0 permits J large enough for (1) with η>0. Near square-root log height y/x≈1/2, J=2 permits omitted log fraction strictly below 1/4, as in the elementary density result; crucially the retained radical may now have logarithmic size small constant times n, not merely n^γ. More generally any fixed partial mass satisfying (1) is allowed. This does not prove any such smooth mass at a generic high owner.

## 3. Diagonal cofactor neighbor and general polynomial profile pointwise variant

The same fixed-frame extraction also applies to the three-coordinate diagonal vector z=(1,X+c,C), C=(X+c)/p², fixed b,c, at exponential p. Choose a fixed menu of prime/cofactor neighbors and disjoint retained assignments of total log mass M (at base primes cap root-neighbor valuations as in the earlier elementary diagonal theorem). The local forms (1,X,C), (1,C,PC−d²C), (1,PC,C−a), or their simultaneous base variants with rational unit coefficients C−c/d² all belong to one fixed menu. The total unnormalized arch-minus-finite gain is log C−M+O(1). If M−log C≥ηn, then under the named EffectiveSubspace input any such sequence must have log(rad retained support)>ε n for sufficiently small fixed ε, since otherwise §1 gives a bounded-height relation u X+v C+w=0. Multiplying by p² and using C p²=X+c gives a nonzero fixed algebraic relation in X,p (the original nonzero coefficients cannot make the transformed polynomial identically zero). Fixed actual-square graph finiteness excludes exponentially growing p.

Likewise for ANY fixed finite polynomial menu F_i(C,p) (not n-dependent), choose fixed monomial coordinate set containing 1, an X monomial and every cleared G_i(X,P)=P^(2k)F_i((X+c)/P²,P), k≥max deg_C F_i. If retained assignments outside bp have total log mass M≥S_p log p+η n where S_p is sum of P exponents over the coordinate set, use coordinate forms at base primes and at any assigned q replace a row by G_i (fixed nonzero coefficient determinant multiplier). Total selected coefficient multiplier losses are O_menu(1). Arch cost S_X x+S_p log p+O(1), base gain S_X x, retained valuation gain M; hence fixed gap ηn. Coordinate 1 makes the vector primitive, and its log height Θ(n) (all exponents fixed, X and p bounded at exponential scale). If log rad retained support ≤εn, effective extraction gives a fixed polynomial graph P(X,p)=0 as above. Again this excludes the entire sector pointwise, forcing a positive fraction of n logarithmic radical in any such retained mass.

These pointwise variants do not use the rational ABC input, but explicitly rely on the named independently checked effective Subspace theorem plus classical fixed-graph finiteness. They cannot be applied when log p=o(n) and the unnormalized gain is only o(n) with parameters growing arbitrarily: the required t may then grow and its explicit threshold must be separately checked. In particular no blanket high-W exclusion follows.
