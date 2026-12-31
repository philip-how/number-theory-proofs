# Actual native-owner source complexity under arbitrary rational-function reconstruction

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Extends the determinant sparsity count from polynomial interpolation to arbitrary rational functions, with both numerator and denominator coefficient heights unrestricted. Supports can be sparse and nonconsecutive. Includes the single-fiber relative version. Unconditional algebraic/grid incidence; no abc, ERH or Faltings.

## 1. Absolute source theorem

Fix D=2^t≥8, d=D/2, K=Qζ_D, h≥2, 1≤j≤h, fixed arch balance constants. Let p∈[P,2P] split completely in K, actual integer a with p^h|a^d+1, unique owner mathfrak p, W balanced integral with (W)=mathfrak p^h I, (I,p)=1, NI=B≤R.

Choose arbitrary fixed support sets E,F⊂{0,…,d−1}. Put U=span_Q{ζ^i:i∈E}, T=span_Q{ζ^i:i∈F}, S=T+ζ T. Write s=dim U=|E|≥1, v=dim S=|F∪(F+1 mod d)| (the power wrap ζ^d=−1 does not alter the span), and assume s+v≤d. Say the true source vector has a simultaneous rational reconstruction with these supports if polynomials
[
 P_0(X)=\sum_{i\in E}a_i X^i,\quad Q_0(X)=\sum_{i\in F}b_i X^i,
 \qquad a_i,b_i\in\mathbb Z/p^j
]
satisfy (a−ζ)/W≡P_0(ζ)/Q_0(ζ) at every nonowner split prime modulo its jth power, and Q_0(ζ) is a unit at every such place. No bound on least integer coefficient representatives; denominator need not be a unit at the owner. No coprimality or normalization of the two polynomials is imposed.

**Theorem.** If R^s<c P^(dj−hs) for a fixed sufficiently small constant, then the number of distinct such actual rational primes p is
[
 \ll_{D,h,s,v,\epsilon} R^{1+\epsilon}P^{(s+v-1)/d}.
]
Includes the finite union over all support patterns with the specified s,v, all a, owner places, banks, and residue coefficients. Thus at full precision j=h and fixed bounded banks, outside O(P^{1−1/d}) ambient rational primes, every common rational reconstruction must satisfy s+v≥d+1. In particular s+2|F|≥d+1. For numerator degree m and denominator degree n (both <d), s≤m+1 and v≤n+2, hence generic minimum total degree m+n≥d−2. This is SHARP since polynomial interpolation on the d−1 nonowner points always gives numerator degree≤d−2 and denominator 1.

The upper bound is ambient prime-count power saving; it does not assert relative density in an unknown potentially much sparser Wieferich set.

## 2. Exact rational relation by determinant rank defect

Lift residue coefficient integers. On every nonowner we have W P_0(ζ)≡(a−ζ)Q_0(ζ) modulo its jth power. At the owner both sides vanish automatically since W and a−ζ vanish to depth ≥h≥j and the two polynomials are integral. Hence
[
 W P_0(\zeta)\equiv(a-\zeta)Q_0(\zeta)\pmod{p^j O_K}.
]
This is a linear dependence among the s+v columns [W·U-basis,S-basis] in the integral power basis of K. It has a p-unit among the s numerator coefficients: at every nonowner the source and denominator are units, so P_0(ζ) is a unit there and not all its integer coefficients vanish modp. The right-hand term belongs by definition to S after polynomial power reduction. Therefore every (s+v)×(s+v) minor is divisible by p^j, even though the right side includes the potentially huge integer a: a occurs only in coefficients of the fixed columns, never in the minor sizes. Each minor has size O((Bp^h)^(s/d)), because only s columns involve W and all others are fixed basis powers. The assumed norm-height range forces exact rational rank defect.

W is nonzero, its s columns independent, and the v columns of S independent. Hence their spans have nonzero intersection:
[
 W T_0=R_0,\qquad T_0\in U\setminus\{0\},\quad R_0\in S\setminus\{0\},
]
with rational coefficients. Importantly these are nonzero ELEMENTS of K. Thus under EVERY embedding of K their conjugate values are nonzero. This observation is what allows arbitrary sparse supports without needing a Vandermonde rank assumption on arbitrary subsets of roots: the actual rational relation necessarily lies on the no-zero-coordinate stratum, even if some complex rank-defect components with artificially vanishing sparse polynomials have larger dimension.

## 3. Dimension of the no-zero parameter graph and uniform grid count

As earlier, for each fixed bank I factor the actual ideal W=δ V^h with (V)=mathfrak p J for a fixed inverse class representative J and δ in finitely many balanced choices modulo hth-power unit factors. All arch conjugates of V ≍p^(1/d), integral coordinates O(P^(1/d)), and N V=p N J (CM norm positive). The number of bank ideals NI≤R is O(R^(1+ε)), independent of p.

For this fixed δ work in split coordinates in C^d for V. Write T_l,R_l for the conjugate values of the variable T_0∈U⊗C,R_0∈S⊗C, linear functions of s and v complex coefficients respectively. Normalize one nonzero coefficient of T_0 to 1 (s finite chart choices), removing common scalar. The actual exact relations belong to the parameter locus
[
 \delta_l V_l^h T_l=R_l\ (1\le l\le d),\qquad
 Z\prod_{l=1}^d T_l=1.
]
The extra variable Z is just an algebraic way to enforce all T_l nonzero. Over the s+v−1 remaining parameters, each V_l is one of at most h roots of the fixed equation V_l^h=R_l/(δ_l T_l); Z uniquely determined. Thus the incidence graph has dimension at most s+v−1. It is defined by a bounded number of equations of bounded degrees (degrees h+1 and d+1 suffice); all degrees independent of δ heights and bank norm. Its total irreducible degree is bounded uniformly by iterative Bézout. The Zariski closure of its linear projection to the V-coordinates has dimension at most s+v−1 and uniformly bounded degree: standard linear projection degree bound for affine varieties, obtained by taking generic complementary hyperplane sections on the image and enough further generic hyperplanes upstairs to cut the generic fibers to finite sets, then applying Bézout. This avoids needing a degree bound for spurious high-dimensional components of the unrestricted matrix rank locus.

Change from split coordinates to the fixed integral power-basis coordinates by a linear invertible map (dimension/degree preserved). The elementary integer-grid estimate used before (slice each positive-dimensional irreducible component by a coordinate nonconstant on it, ≤degree each proper slice, induct on dimension) bounds the number of integral V of height O(P^(1/d)) in this projected variety by O(P^((s+v−1)/d)). Each determines p by norm. Sum over finite chart/class/unit choices and O(R^(1+ε)) banks, proving the theorem.

For the total-degree conclusion, if deg P_0≤m and deg Q_0≤n then use full consecutive supports; s=m+1, v=n+2 provided m+n≤d−3, so s+v≤d. If such a total degree ≤d−3 occurs at full precision with fixed bank, determinant threshold holds and generic count power-saving. Interpolation with constant Q gives degree d−2 upper bound by split Vandermonde.

## 4. Single-fiber relative extension

Fix proper subfield L of index e and m_L=[L:Q]. Use the relative integral basis 1,ζ,…,ζ^(e−1) (O_K=O_L[ζ]). Choose numerator and denominator relative monomial supports E,F⊂{0,…,e−1}, define U,T,S=T+ζT over L, s=dim_L U, v=dim_L S≤2|F|. The dimension v can be smaller because relative minimal polynomial reduces the wrap; choose one fixed independent set of integral basis columns for S from the original spanning vectors. Expression of the remaining spanning vectors in those columns involves only fixed L-denominators; omit the finitely many rational primes below their denominators, so modulo any split L-prime these expansions remain valid. Assume s+v≤e.

Suppose one complete L-fiber admits the common rational-function reconstruction (denominator a unit at every nonowner in that fiber), with local coefficients in O_L/mathfrak l^j arbitrary, owner ignored if present. Multiplying and using owner automatic vanishing gives W P_0≡(a−ζ)Q_0 modulo mathfrak l^j O_K. A numerator coefficient is a unit at mathfrak l because at least one nonowner source and denominator are units. Thus every maximal minor of the relative matrix [W U,S] is divisible by mathfrak l^j. Each arch value O((Bp^h)^(s/d)), absolute norm from L O((Bp^h)^(s/e)). If R^s<c P^(ej−hs), exact rank defect over L results, giving nonzero exact W T_0=R_0 with T_0∈U,R_0∈S (now relative coefficient elements). Again both are nonzero field elements and therefore every relative conjugate nonzero at every embedding of L.

Across each of the m_L embeddings of L, use the same no-zero parameter graph with e split K-coordinates and dimension≤s+v−1. Their product has dimension≤m_L(s+v−1) in the full d split V-coordinate projection. All degrees remain bounded solely in terms of fixed data. Thus integer-grid count gives O(P^((s+v−1)/e)) per bank/class/unit menu and
[
 \ll R^{1+\epsilon}P^{(s+v-1)/e}
]
actual rational primes after summing banks. The exact rank relation does not depend on which L-fiber produced it, so the count includes all fibers. Full precision fixed-bank generic numerator+denominator total degree at least e−2 follows for consecutive relative supports from the same v≤n+2 argument. At the OWNER-containing fiber this is sharp by e−1 point polynomial interpolation; a fiber without the owner may require e−1 total degree, and we assert only the lower bound e−2 there.

## Scope

This is a genuine complexity restriction for arbitrary rational-function source representations at actual native owners, beyond just polynomial sparsity or constant sources, and works in a single complete relative fiber. It uses actual owner-power factorization to count integral V rather than arbitrary algebraic W. It does not show that an arbitrary owner has a low-complexity source, or that these exceptional-prime counts are small relative to the unknown true Wieferich set. No fixed-shift squarefree-infinitude conclusion.
