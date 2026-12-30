# Signed Newton–Hankel screen for actual repeated factorial transfers

2026-12-30 11:49 UTC. An unconditional improved root-count restriction in the high log-height/short-index corridor. It does not improve the known root-cap exponent or solve generic singleton ownership. The earlier divided-difference root bound is stronger in much of the range, notably the natural-density root cutoff.

Fix p prime, e≥1, q=p^e, positive h and a unit residue a mod q. Suppose k distinct positive integers n_i with n_i+h<p and n_i+h≤X satisfy P_h(n_i)=∏_{j=1}^h(n_i+j)≡a mod q. This includes actual physical same-length transfer starts of one fixed ordered pair of shift labels. Set l=h−k≥0. For every integer R with 1≤R and 2R−1<h the following explicit inequality holds:
  e log p·max(R−l,0) ≤ R log((h+k) X) + R(R−1)log(2X)
                            −2∑_{j=0}^{R−1} log(j!).              (1)
Equivalently, by Stirling or elementary sum estimates the upper expression is at most R² log(X/R)+O(R²+R log X).

Proof. Over Z/qZ the monic polynomial F_h(Z)=P_h(Z)−a factors as A(Z)Q(Z), with A(Z)=∏_{i=1}^k(Z−n_i) and Q monic degree l. Successive monic division by roots works since n_i−n_j are p-units (the starts distinct and in (0,p)), so each remaining root survives cancellation of earlier factors. For each j<h the Newton sum of F_h is that of P_h, since coefficients through degree h−j are identical; formal Newton sums here are universal integral polynomials in monic coefficients. Newton sums are additive under product of monic polynomials, hence for j<h those of Q are congruent to
  s_j=∑_{r=1}^h(−r)^j−∑_{i=1}^k n_i^j
(and s_0=l). Equivalently the Newton sums of Q are traces of powers of its l-dimensional companion matrix C, valid over Z/qZ by the universal polynomial identities. Degree-zero Q=1 has all positive Newton sums zero and empty trace.

Use the R integer-valued polynomial functions b_j(z)=binom(z,j), j=0,…,R−1, whose denominators j! are p-units as R≤h<p at any nonempty physical fibre (if k=0, (1) trivial since R≤l). Define symmetric integer matrix
  M_{ij}=∑_{r=1}^h (−r) b_i(−r)b_j(−r) −∑_{ν=1}^k n_ν b_i(n_ν)b_j(n_ν).
This is negative definite over R: for a nonzero real linear combination f(z)=Σ v_j b_j(z), degree<R, its quadratic form is a negative sum of squares with strictly positive absolute weights at every support node. Such f cannot vanish at all h distinct negative nodes because R≤h. Thus det M is nonzero.

Moment degrees i+j+1≤2R−1<h, so modulo q the matrix entries are trace(C b_i(C)b_j(C)). The algebra spanned by I,C,…,C^{l−1} is closed under polynomial operations (Cayley–Hamilton over the ring). Express b_i(C) in this spanning set and use bilinear trace pairing trace(CUV). Therefore M≡L T L^T mod q with L of dimensions R×l, T of dimensions l×l over Z/qZ. Taking integer lifts gives an integer matrix LTL^T of rational rank≤l, differing entrywise from M by multiples of q. In determinant expansion by columns no term with more than l columns from LTL^T can survive, so q^{max(R−l,0)} divides det M exactly. This argument does not assume the companion matrix diagonalizable or that the complementary roots are distinct.

Finally −M is a Gram matrix of columns indexed by b_j with row weights sqrt(r) at −r and sqrt(n_ν) at positive node n_ν. Since all absolute support nodes ≤X and j≤R≤X, |b_j(z)|≤(2X)^j/j!, so squared column norm at most (h+k) X (2X)^{2j}/(j!)². Gram–Hadamard yields
  0<|det M|≤[(h+k)X]^R (2X)^{R(R−1)}/∏_{j=0}^{R−1}(j!)².
Combine divisibility for (1). This is ordinary exact integer arithmetic.

## Asymptotic comparison

Write u=log p, G=e u/log X and H=e u/log(X/G). Suppose e fixed, α=log u/log X ranges in a fixed compact subinterval of (0,1), and h is comparable to G, i.e. fixed positive lower and upper constants times G, so G,H,h→∞ uniformly. Take R=floor((min(h,H)−2)/2), altering by O(1) to meet 2R−1<h. Then log(X/R)=log(X/G)+O(1), and all O(R²+R log X) terms divided by e u are o(H). From (1), even when R≤l (trivial), we always have
  l≥R−R²/H−o(H).
In terms of ρ=h/H, if ρ≤1, this gives k≤ h/2+h²/(4H)+o(H)≤3h/4+o(h). If ρ≥1, it gives k≤h−H/4+o(H). In particular h=(1+o(1))H yields k≤(3/4+o(1))h.

The prior direct divided-difference bound in factorial binomial-enhanced owner bank density §5 gives l≥G−o(G) throughout these comparable-height regimes (log binom(h,k−1)=O(h)=o(eu)). Thus at h≈H the new signed Hankel bound is stronger only when α>3/4 (H/4>G), and the older bound is stronger at α≈1/3, where the root-cap cutoff controlling second-order natural capacity lives. Also when h even and p≫X, the centered reflection Z→−h−1−Z preserves P_h, producing a separate stronger k≤h/2 via paired roots outside the physical positive range. The new gain is therefore in odd h, high α near entropy scale; no new global exponent or improved second-order coefficient follows. The result is independent of actual same-label or mixed-label interpretation, but must be applied separately to each fixed target a.

Research note prepared with AI assistance and independently checked. This partial root-count screen is not a resolution of Erdős #1102.
