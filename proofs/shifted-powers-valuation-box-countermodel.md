# What short S-unit valuations do not determine about shifted squares

*AI-assisted proof note.* This is a comparison of varying lifts, not an obstruction theorem for the actual fixed base 2. It isolates what cannot be deduced from full labeled tame data, joint lifted order, all short-marker support valuations, and in some cases one full quotient digit. All constructions are explicit p-adic/CRT comparisons.

Let p≥5 support \(s=-3\in\langle2\bmod p\rangle\); set \(d=\operatorname{ord}_p2\), \(2^\lambda\equiv s\bmod p\), and \(q_A=(A^{p-1}-1)/p\bmod p\). Take \(X<p/2\), \(X/d\to\infty\), and \(pd/X\to\infty\) (for example \(d\asymp P^{3/5}\), \(X\asymp P^{9/10}\), \(p\asymp P\)). Fix small constant \(c>0\), e.g. \(c=1/100\), and use the whole integer S-unit box
\[
 0\ne(u,v),\qquad |u|\le cX,\quad |v|\le c p d/X.
\]
A marker is tame when \(u+v\lambda\equiv0\bmod d\).

## Early ownership forces exactly first depth throughout the box

For any lifts \(A\equiv2\), \(C\equiv3\bmod p\) with q_A nonzero, suppose p² divides \(A^n+C\) for an integer \(n\in[X,2X]\). Then \(-C\equiv A^n\bmod p^2\) and A has order pd there. For any nonzero box marker \(A^u(-C)^v-1\), square divisibility would require \(pd\mid u+vn\). But \(|u+vn|\le c X+2c pd<pd\), and this integer is nonzero: for v≠0, \(|vn|\ge X>|u|\), and for v=0, u≠0. Thus every tame box marker has exact p-valuation one, and every non-tame marker has valuation zero. Unlike a two-vector test this is an entire anisotropic box of area comparable with pd; it may involve ~P^0.9 exponents on 2 and ~P^0.7 exponents on −3 in the critical residual band.

## Affine early/late realizations with identical entire marked valuation data

Suppose \(\Delta=3q_3-2q_2\ne0\bmod p\). Let \(A_t=2+pt,\ C_t=A_t+1\). Their quotients are \(q(A_t)=q_2-t/2\) and \(q(C_t)=q_3-t/3\); the ratio \(a=q(C_t)/q(A_t)\) takes every finite value except \(2/3\), once, at ordinary A_t. The complete tame lattice is identical to the original since reduction modulo p is unchanged. Choose any integer n in the interval with n≡λ mod d and n≠2/3 mod p; there are such n by X/d→∞. Taking a=n gives early ownership. If a prime n in that tame class is available, this also plants a prime-row square; general existence of prime n in a short class is not asserted.

For a late label, exclude every residue of n∈[X,2X], n≡λ mod d, and each residue a=−u/v for a tame box marker with v≠0. The number of pairs to exclude is bounded by
\[
 (2c pd/X+1)(2c X/d+1)=4c^2p+o(p)
\]
in the stated regime (the lower-order terms are \(o(p)\), since \(d/X\to0\), \(X<p/2\), and \(d\ge\log_2(p+1)\)). Markers with v=0 impose no ban, since 0<|u|<p. The interval contributes only O(X/d+1) banned slopes. Hence many late labels remain, and choosing one with a≠2/3 gives no early integer owner but the same valuation of every marked short S-unit as the early label. Both have the same reduction mod p, exact affine identity C=A+1, ordinary order of A equal to pd and joint group order pd.

They additionally preserve actual box marker values modulo p² in direction \(3u+2v=0\): the local expansion of the unit shows its derivative in t is proportional to \(u/2+v/3\). For the early label the derivative of \(A^n+A+1\) in A reduces to \(1-3n/2\ne0\); Hensel or a one-step digit adjustment lets one impose any exact depth \(\ge2\) while retaining all box valuations. Finite sets of primes can all be programmed together by CRT on the required powers, using one positive integer A and C=A+1. This finite comparison never makes a claim that the actual fixed base can vary in the theorem.

## Freezing any one full marker digit in a rational-unit model

Given one desired direction \((u_0,v_0)\) with \(v_0\ne0\) and \(u_0q_2+v_0q_3\ne0\), take \(z=1+pt\), \(A=2z^{v_0}\), \(C=3z^{-u_0}\) as p-adic rational units. Then the marker \(A^{u_0}(-C)^{v_0}\) itself is exactly fixed, not just its first digit. The quotient ratio sweeps all finite labels except \(-u_0/v_0\) because \(q(A)=q_2-v_0 t\), \(q(C)=q_3+u_0t\). For a tame desired direction in the box, any early label avoids the missing slope by the first part. Late labels can again be chosen outside the entire box and early menu of bans. Integer representatives exist modulo any chosen finite p power, although this variant does not retain the identity C=A+1. Two independent balanced tame markers, of determinant d prime to p, do distinguish the labels if their first digits are known (they solve a nonsingular linear system). In the fixed-base problem q_p(2) is also known, so one exact normalized marker quotient can already recover the label. This precisely identifies the missing arithmetic input: valuations or only incomplete quotient data do not control that label across actual primes.

## Actual tame-support finite example, with prime planted row

Use p=45,595,709, d=41,564, index 1097, λ=2117 for s=-3. X=ceil(p^0.9)=7,816,847; the prime n=8,023,969 lies in the tame class. Actual quotients are q2=20,844,294, q3=11,471,816, and Δ=38,322,569 mod p. The early affine parameter t=37,070,338 gives A=1,690,248,343,979,644 and ratio n; p² divides A^n+C. The late parameter t=34,415,448 gives A=1,569,196,752,112,634 and ratio 0, so none of the interval rows are square owners. Both use C=A+1. Over the whole box \(|u|\le78,168,\ |v|\le2,424\) there are 18,236 nonzero tame markers. Exact BigInt enumeration gave zero square-tame markers for BOTH lifts. The prime tests, phase class, first quotients, early square, and late non-square were checked directly by powers modulo p and p². The actual unmodified base 2 has its least target −3 lifted exponent 164,532,717,113 here, so neither constructed label is a claim about that base.

## Actual dynamical nonconcentration criterion, independent of a particular short-marker basis

For an actual ordinary supporting p take the full relation lattice \(\Lambda_p^{(2)}=\{(u,v):2^u(-3)^v\equiv1\bmod p^2\}\), determinant \(T=pd\). On the row scale X set
\[
 \mathcal L_{p,X}=\operatorname{diag}(X^{-1},X/T)\Lambda_p^{(2)}.
\]
This is unimodular. An early owner produces its primitive vector \(w=(n/X,-X/T)\), with first coordinate in [1,2]. Whenever \(T>X\), such a lattice belongs to one fixed Mahler compact set: if v had sup norm at most 1/5, then \(|\det(w,v)|<1\), so the unimodular lattice forces zero determinant. A collinear vector is an integer multiple of w, because the unscaled owner has second coordinate −1; hence no such nonzero short vector exists.

Therefore at a critical scale \(T/X\to\infty\) where the total candidate pool is \(O(X/\log X)\), it would suffice to show that every vague limit of the candidate empirical measures, normalized by \(X/\log X\), gives zero mass to lattices with a horizontal vector of length in [1,2]. Indeed owner lattices lie in the fixed compact set, and every limit point carries such a horizontal vector. The exceptional set is Haar-null; Siegel mean applied to horizontal strips even gives O(strip width) Haar mass. No quantitative shrinking-strip equidistribution or global tightness is needed at that endpoint. Above it a suitably quantitative local bound is needed once the pool exceeds \(X/\log X\). The criterion is exact and only reformulates, rather than establishes, the necessary true-label nonconcentration. The early/late affine construction exhibits arithmetic finite models with unrestricted concentration behavior when full quotient labels are not fixed.
