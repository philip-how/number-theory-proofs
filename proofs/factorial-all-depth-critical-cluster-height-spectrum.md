# All-depth exact critical-value spectrum of actual factorial root clusters

Let P_n(T)=prod_{k=1}^n(T+k), G(T)=P_n(T)+c with c a p-adic unit, p>n+1, G separable and v_p(G(0))>0. Write F for the monic positive Hensel factor, with t distinct roots α_i of positive valuation, and write the other n−t roots of G with valuation zero. Work in one finite splitting extension containing also the roots of P'_n, normalized v(p)=1. If t=1 the spectrum below is empty.

Construct the rooted ultrametric tree of the t positive roots. Every nonsingleton node C is a closed root cluster with characteristic depth d_C=min_{α,β distinct in C} v(α−β)>0. Its children are equivalence classes for the strict condition v(α−β)>d_C. For any α∈C define

    H_C = |C| d_C + ∑_{β outside C, β a root of G} v(α−β).

The sum is independent of α by the ultrametric inequality; nonpositive roots contribute zero. If C' is a nonsingleton child then H_C'−H_C=|C'|(d_C'−d_C)>0. Put b_C equal to the number of children of C.

**Theorem.** The multiset of valuations of the translated critical values G(τ), where P'_n(τ)=0 and v(τ)>0, is exactly

    { H_C with multiplicity b_C−1 : C a nonsingleton root cluster }.       (1)

Each critical point attached to C satisfies v(τ−α)=d_C simultaneously for every α∈C. If C is in a Galois orbit of q clusters, its H_C occurs at least q(b_C−1) times. Set S_n(Y) to the primitive squarefree part of Res_T(P'_n(T),P_n(T)−Y), and Δ_n=|disc S_n|. If λ_1≤...≤λ_{t−1} are the sorted entries in (1), then

    2∑_{j=1}^{t−2}(t−1−j)λ_j ≤ v_p(Δ_n).                         (2)

In particular every proper critical height except possibly the largest one is bounded uniformly in the shift c, with the sharper bound q(b_C−1)[q(b_C−1)−1] H_C≤v_p(Δ_n) whenever q(b_C−1)≥2. If the largest critical height is unbounded as c varies for fixed n,p, then its cluster must be a rational Galois-invariant pair of positive roots, and all other cluster heights remain bounded. The exceptional pair may only shrink around the unique rational p-adic critical point in its disk. This is a shift-independent constraint on all depths of the *canonical* polynomial, not a generic exclusion of actual prime-square owners.

## Proof of the spectrum

For each node C fix α∈C, let u be any field element with v(u)=d_C (e.g. a difference attaining the minimum). Let D_C={T:v(T−α)≥d_C}. Scale T=α+uY and divide G(α+uY) by

    M=u^{|C|} ∏_{β outside C}(α−β).

The resulting polynomial over the valuation ring has reduction a monic degree |C| polynomial Q_C(Y)=∏_{child B}(Y−y_B)^{|B|}, up to the harmless sign/unit arising from root ordering. Here distinct children yield distinct y_B in the residue field. To see this, inside factors divided by u become Y−(β−α)/u, while outside factors divided by α−β are 1+uY/(α−β) and reduce to 1. Derivative with respect to Y therefore reduces to Q_C', whose degree is |C|−1 since p>n. It has exactly |B|−1 roots counted with multiplicity at each y_B, since the residual multiplicity |B| is nonzero mod p. It has |C|−1 roots counted with multiplicity in the full residue-field closure; exactly b_C−1 of these, counted with multiplicity, are not any y_B.

We use the elementary Gauss factorization fact: for a polynomial over a valuation ring with at least one unit coefficient, the number of roots of nonnegative valuation, counted with multiplicity over a splitting field, equals the degree of its nonzero reduction, and the number reducing to a specified residual root equals its residual multiplicity. Indeed factor into linear factors over the splitting field; divide each nonintegral root factor by its constant, making its reduction 1, while integral root factors are monic with nonzero reduction. The product has unit Gauss norm by multiplicativity, hence overall scalar is a unit. Apply this to the scaled derivative. It follows that D_C contains exactly |C|−1 critical points, and each open subdisk for y_B contains exactly |B|−1. If child B is nonsingleton, its own closed disk D_B is contained in that open subdisk and contains exactly |B|−1 critical points by the same argument; thus there are none in the intermediate annulus. A singleton child contains no critical point in its open subdisk. The remaining b_C−1 critical points of D_C have scaled residue distinct from every y_B. They therefore satisfy v(τ−β)=d_C for every β∈C and v(τ−β)=v(α−β) for every outside root. Taking the product gives v(G(τ))=H_C exactly.

Reduction of G modulo p has root zero of multiplicity t, and reduction of G'=P'_n has root zero of multiplicity t−1 (p>n). All positive critical points are consequently in the root cluster disk (which already contains t−1), and the recursive partition above is disjoint and exhaustive. This proves (1), including Galois equivariance. G separable guarantees every G(τ) nonzero; the derivative roots are distinct because P_n has distinct real roots and Rolle supplies one in every interval.

## Critical-value discriminant and bound

As shown in the preceding repeated-residual critical-value ceiling note, the real critical values of P_n are distinct except for possible reflection τ→−(n+1)−τ when n is even. For completeness: the roots of P_n are −1,…,−n, and the unique critical point on each interval attains its maximum absolute P_n there. Reflection has sign (−1)^n. On the right of the midpoint, the ratio |P_n(x+1)/P_n(x)|=|(x+n+1)/(x+1)|>1 for x and x+1 in consecutive intervals moving outward, so the maxima strictly increase outward. The central paired intervals when n is odd reflect with opposite signs; when n even the central interval maps to itself. Thus equal values can arise only from even-n reflection. Both reflected critical points cannot be positive p-adically because their sum −(n+1) is a p-adic unit. In particular all t−1 critical values P_n(τ) of the positive critical points are pairwise distinct. The primitive squarefree S_n has leading coefficient dividing n^n, hence a p-adic unit, and all critical values are p-integral since P'_n has leading coefficient n a p-unit. Consequently v_p(Δ_n) is the sum of twice all pair valuations of its distinct roots, each nonnegative. For two positive critical points τ,σ,

    v(P_n(τ)−P_n(σ))=v(G(τ)−G(σ))≥min(v(G(τ)),v(G(σ))).

Summing over pairs gives (2), since each sorted λ_j enters t−1−j minima. For q distinct conjugate clusters the critical height is the same and the relevant b_C−1 points in each are disjoint (disks of equal cluster depth in distinct conjugates are disjoint), proving the indicated packet bound.

Finally if a sequence of shifts with n,p fixed gives unbounded largest λ, the second-largest remains bounded by (2). Thus along the unbounded subsequence the highest cluster must be Galois-invariant and b_C=2, otherwise it supplies two heights of the same size. It cannot have a nonsingleton child: that child would produce a strictly larger height, contradicting maximality. It is therefore a two-root cluster. Its sole assigned critical point is Galois-fixed and belongs to Q_p, and the finite set of actual critical points implies the same rational point along a further subsequence. All the other heights bounded as above. This permits a single rational critical pair to become extremely close, but no simultaneous unbounded heights or high Galois orbit packet. No statement about density or the generic fixed-shift problem is implied.
