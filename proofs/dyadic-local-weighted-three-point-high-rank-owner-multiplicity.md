# Local prime-row bank: unrestricted high-rank owner multiplicity at most two

This extends the [consecutive-power disjoint-palette theorem](dyadic-consecutive-power-palettes-local-private-owner-cover.md). Fix all its parameters, including R>=2, 0<eta<1/2, 0<epsilon<1, and its fixed integers a>=R, K0, c_s=B^(K0(a+s)), s=1,...,R. Let H=floor(X^eta/(10R)). For every sufficiently large X there is a prime-row subbank S_X contained in a window of length at most H+1 within the selected X/a-window, with
    |S_X| >>_(R,a,epsilon) H exp(-O_R(sqrt(log H)))/log X.
All previous clearance and selected-index palette constraints remain true. On its full Cartesian label bank S_X x {1,...,R}:

(i) Every shared square owner is base-two Wieferich, and cross-color sharing implies common base-B Wieferich, as before.
(ii) Every square owner whose true tame order d=ord_p(2)>4R(H+1) occurs in AT MOST TWO labels, with no restriction on its residual index. If two labels share such an owner, they have different rows and different colors.
(iii) Every square owner in the selected partial-moderate index menu and either rank band [X^eta,X^(1-eta)] or [theta X,CX] occurs in EXACTLY ONE label (provided it occurs). Here C=6+4R as in the companion. In particular, every selected-menu shared square owner lies below X^eta or strictly between X^(1-eta) and theta X, since the determinant bound excludes d>CX for any shared owner.
(iv) Under property P, let L=R|S_X| denote the actual required square-owner labels. If L_high of these labels have ANY owner with d>4R(H+1), then at least L_high/2 distinct actual high-rank square-owner primes occur. If L_selected labels have such an owner in the two selected rank bands and index menu, then at least L_selected distinct high-rank primes occur, those primes each private to a single label. These are incidence bounds, not any assertion that L_high or L_selected is a large fraction of L.

## 1. Tiny-window localization without a moving short-interval PNT

The companion gives a bank of >=(1-epsilon+o(1))X/(a log X) rows in some window of fixed length X/a. Partition this into at most ceil(X/(aH))+1 integer-coordinate intervals of H consecutive integers each (the endpoint pieces may be shorter). The pigeonhole principle gives one interval I with at least (1-epsilon+o(1))H/log X retained prime rows. Indeed H=o(X/a), so the number of intervals is (1+o(1))X/(aH). No prime asymptotic on length-H intervals is used. If the selected interval is a short endpoint piece, extend to H consecutive integers within distance H+1; only its existing bank points will be used.

## 2. A translated weighted-three-point-free subset

For any sufficiently large integer H and fixed R there is A subset {0,...,H-1} of size >=H exp(-O_R(sqrt(log H))) such that for any positive integers u,v with u+v<=R-1 the equation
    u x + v z = (u+v)y,  x,y,z in A,
implies x=y=z. For R=2 the requirement is empty and take the entire interval.

Proof: Choose k=floor(sqrt(log H)) and integer m=floor(H^(1/k)/(2R)), and use base M=2Rm. Then M^k<=H. Encode all vectors of k digits in {0,...,m-1} as integers in [0,M^k-1]. Select a largest fiber of squared Euclidean norm among at most k(m-1)^2+1 possible norms. It contains >=m^k/(k(m-1)^2+1) vectors. For H large, m>=H^(1/k)/(4R), and the latter quotient is >=H exp(-O_R(sqrt(log H))). Weighted equality has no carries on either side, since (u+v)(m-1)<M, so it is a vector equality. A strict convex combination of two distinct vectors with equal squared norm has strictly smaller squared norm. This is impossible in the selected fiber, proving the claimed weighted-three-point-free property.

Translate I to coordinates [0,H-1]. Every retained integer coordinate r has exactly |A| representations r=b+t with b in A and -H+1<=t<=H-1. Summation over these 2H-1 shifts shows that some translate A+t meets the retained bank in >=|A|/(2H-1) times its size. Take S_X to be this intersection (translated back). It inherits weighted-three-point avoidance because translating an equality with coefficients summing to zero preserves it. The stated size follows.

## 3. Exact group-lattice multiplicity

For an actual common square owner p, write D=|<2²,B^(2K0)> mod p²|. The relation lattice in Z² for the generators 2² and B^(-2K0) contains (r,a+s) for every label (r,s) it owns. Its index is D, and d<=2D (the order of 2 modulo p is at most twice the order of 2² modulo p²). The determinant of any two vectors in the lattice is divisible by D.

If p owns two labels in the same color s, the original UNSQUARED sign congruence modulo p yields 2^(r-r')=1; hence d divides nonzero r-r', of absolute value at most H+1. If p owns two labels on the same row r with different colors s,t, division of the sign congruences gives p|B^(K0|s-t|)-1. The latter primes belong to one fixed finite set, independent of X, so their ranks are <4R(H+1) for all large X. Thus any d>4R(H+1) owner's distinct labels have pairwise distinct colors and rows.

If there were three such labels (r_i,s_i), their two difference vectors
    (r_2-r_1,s_2-s_1), (r_3-r_1,s_3-s_1)
belong to the lattice. The absolute value of their determinant is at most 2(R-1)(H+1)<2R(H+1)<d/2<=D. Divisibility by D forces that determinant to vanish. Order the three distinct colors as s_1<s_2<s_3. Vanishing now reads
    (s_3-s_2)r_1+(s_2-s_1)r_3=(s_3-s_1)r_2.
Both coefficients on the left are positive integers with sum <=R-1; the Behrend condition prohibits this unless all three rows coincide. Contradiction. Exactly the same argument works for a prime ordinary contact bank with D defined mod p instead of mod p², so the multiplicity at most two is actually valid for all high-rank first-power contacts too.

## 4. Private selected-menu labels

For sufficiently large X, 4R(H+1)<X^eta. A shared owner in a selected screened rank band thus has to be across different colors by Section 3, but the disjoint-palette condition prohibits this for any selected residual index. Therefore such an owner is private even without excluding same-row labels separately.

For any shared owner, the companion already supplies d<= (4+4R)X<CX. Combining with the palette prohibition, a shared selected-index owner must have d<X^eta or X^(1-eta)<d<theta X.

Finally under P all L labels are eventually nonsquarefree. Select one actual high-rank owner for each of the L_high labels admitting one; multiplicity at most two makes the selected union size >=ceil(L_high/2). Independently select one actual private owner for each of the L_selected labels; the selected union has size exactly L_selected. No lower bound on either label count is inferred merely from P.

## Scope and remaining obstruction

The weighted three-point construction upgrades the local disjoint-palette theorem to an unrestricted multiplicity bound for all native high-rank shared owners, including indices outside all effective Kummer menus. It does not exclude isolated owners, pairs of different colors, very low ranks, or the unscreened upper-gap branch. In particular it does not yet rule out any common-W plateau composed of a single owner per value, or prove fixed-shift squarefree infinitude. Its key advantage is that the high-rank threshold is polynomially small while the rank ceiling for surviving pair-sharing is O_R(X) independent of the huge fixed CRT parameter a.