# Algebraic owner-curve coverage obstruction for actual factorial divisors

2 January 2027. AI-assisted proof note, independently audited internally. A cardinality result extending the total-variation obstruction beyond a single owner selection or prescribed branch: arbitrary switching between branches of a moving low-degree real algebraic curve is allowed, and the curve need not have rational coefficients or bounded height. Uses the already checked aggregate window/triple-resultant estimate. Does not treat arbitrary isolated owners or close the fixed-shift problem.

## Theorem

Fix a finite menu of signed nonzero integer shifts C, a constant C_0>1, and 0<=eta<beta<1/4. For each large X let P_X(T,U) be any nonzero real polynomial of total degree d=d(X)>=1 with d<=log X. Its coefficients may depend arbitrarily on X. Let M be the number of distinct physical integer rows n∈[X,2X] for which there exist a prime p, shift c∈C, a depth r>=1, and a real y satisfying

    n<p<=C_0 n,    p^r|n!+c,
    P_X(n,y)=0,    |p-y|<=X^eta.

A common lower bound r>=1 is enough; the proof already counts ordinary contacts. Then uniformly in the polynomial and its coefficient height,

    M <<_(C,C_0,beta) d² + (d³ X^beta+dX)/log X
                                  + (d X^(1+beta))^(4/5) + X/log X.       (1)

In particular if d=o(log X), then M=o(X), and for bounded degree M=O(X/log X). This excludes a positive-density covering by any such moving low-degree algebraic locus even when the selected owner and branch switch at every row. It also excludes approximate owner loci of vertical width X^(1/4-delta) for any fixed positive delta<1/4. No coefficient-height or rationality assumption is used. A finite menu of curves can be combined into their product, or bounded separately.

## 1. Input: actual aggregate window bound

We use the independently checked existing aggregate window estimate ([aggregate windows](factorial-owner-total-variation-obstruction.md) and [triple resultants](factorial-arbitrary-window-triple-resultant.md)). For primes in [X,A X] with A fixed, give each prime an arbitrary finite family of physical row windows within [0,p-1]. Let K be the total number of windows, S the sum of their spans, and N the number of distinct actual contacts n!+c=0 mod p^r covered by their union, where shift may range over the fixed menu and common depth lower bound is r>=1. Then, for every positive integer H_0<X,

    N <= 2K + O_C,A(X/log X) + 2S/H_0
                         + O_C,A(H_0^4 log(2H_0)/(r log X)).             (2)

We will use r=1, so no common depth beyond actual ordinary divisibility is necessary. This input arises by sorting each window's assigned contacts, charging short adjacent triples of gaps to nonzero resultants and bounding the two boundary contacts and long gaps. Overlapping windows cause no issue because each contact is assigned to one containing window. We only need the stated bound on distinct actual contacts; our output counts distinct covered rows, which is no larger.

## 2. Elementary real-algebraic monotone decomposition

Take the squarefree product of all distinct irreducible real factors of P_X, without changing its real zero set. Separate factors depending only on T (vertical components) and only on U (horizontal components). Their real zero lines occur at at most d values each. Discard the at most d integer source rows on vertical components. Each horizontal line can be treated as one constant graph on [X,2X] if it is within the rectangle used below; lines outside it cannot witness the approximation.

Let F be the remaining squarefree product of factors depending on both variables, or a nonzero constant if none remain. Its total degree is at most d, and if nonconstant, both gcd(F,F_T) and gcd(F,F_U) equal 1 in R[T,U]: differentiation has smaller degree and each irreducible mixed factor has both derivatives nonzero in characteristic zero, so the product rule proves the assertion modulo each individual factor. Since no factor depends only on T, F is primitive as a polynomial in U over R[T] up to nonzero real constants. Gauss's lemma therefore gives nonzero resultants

    Res_U(F,F_T),   Res_U(F,F_U)

in R[T]. Their degrees in T are O(d²), from the Sylvester determinant with O(d) rows and polynomial entries each of degree O(d). Also include the leading U coefficient of F (nonzero, degree <=d).

Any y witnessing the approximation lies in a fixed rectangle [X,2X]×[Y_-,Y_+] with Y_-=X-X^eta, Y_+=2C_0 X+X^eta. Include the polynomials F(T,Y_-), F(T,Y_+) in the critical list; neither vanishes identically, since that would give the horizontal factor U-Y_±, already separated. Their degrees are <=d. Cut the horizontal interval at all real zeros of the critical polynomials, and at its endpoints. There are O(d²) cut values, independent of coefficient heights. Discard integer rows at these cut values, at cost O(d²) rows (including endpoints).

On each open slab between consecutive cut values, every real root U=y(T) of F inside [Y_-,Y_+] is a smooth graph with no collision, escape to infinity, or boundary crossing. Indeed the leading coefficient and resultant with F_U stay nonzero, so implicit differentiation and continuity of simple polynomial roots permit the ordered real roots to be continued throughout the slab. Boundary polynomial zeros were excluded, so a real root cannot enter or leave the rectangle through its horizontal sides. The resultant with F_T also stays nonzero, so

    y'(T)=-F_T(T,y(T))/F_U(T,y(T))

is continuous and never zero, hence of fixed sign. Thus each of these graph arcs is strictly monotone, simultaneously in both coordinates. Each slab has at most d arcs; there are O(d³) total arcs including horizontal lines, for which y is constant. If F is constant only horizontal lines remain.

Two useful aggregate length bounds improve on multiplying the number of arcs by the rectangle's size. For almost every T, at most d graph values occur (mixed plus horizontal factors), so the sum of all horizontal arc spans is at most dX by integration of the number of active graphs. For almost every y in the vertical interval, each strictly monotone arc crossing that level gives one distinct T-root of P_X(T,y) after the removed vertical factors and horizontal-line levels are ignored. This is a nonzero polynomial of degree <=d, and distinct arcs have distinct points at that regular level (critical slab endpoints are negligible). Hence at most d such crossings. Integrating over y shows that the sum of all vertical variations of the strictly monotone arcs is O_C0(dX); horizontal lines have zero variation. These bounds remain true for arbitrary moving coefficients.

## 3. Bin graphs and build actual prime windows

Set B=X^beta, and partition the vertical real axis into half-open intervals of length B. Along any monotone graph arc, the preimage of each bin is an interval (possibly open, half-open, singleton, or empty). A graph of vertical variation V meets at most 2+V/B bins; constant graphs meet one. Thus the total number J of graph-bin pieces is

    J << d³+dX/B.

For each piece, take the smallest physical integer row interval containing all integer rows in the preimage (omit empty ones); its span is no larger than the continuous preimage length. If a row n in this object has a witnessing y and p, then p lies within X^eta of the bin. Since X^eta<=B, every such prime belongs to the enlarged vertical bin of length at most 3B, intersected with [X,2C_0 X]. Assign this row window to every prime in the enlarged bin, intersect with [0,p-1], and omit empty intersections. This intersection only decreases length and count. The Brun-Titchmarsh upper bound for primes in an interval of length O(B) gives O_beta(B/log X) primes per enlarged bin, uniformly even if bins extend outside the prime rectangle; B=X^beta with fixed beta>0. Ordinary endpoint rounding adds O(1) only.

Hence the total number K of prime windows and the sum S of their spans satisfy

    K <<_(beta,C_0) (d³ B+dX)/log X,
    S <<_(beta,C_0) d X B/log X.

The second bound uses that graph-bin preimages partition each arc's horizontal interval, and the total horizontal span across all arcs is <=dX. Every approximating actual contact on a non-discarded physical row is covered by at least one assigned prime window: include its actual witnessing branch, bin, and prime. No restriction is needed on how a row selects among multiple graph branches or multiple actual owners.

Apply (2) with A=2C_0, r=1, H_0=floor((d X B)^(1/5)), for large X. Since d<=log X and beta<1/4 this is between 1 and X, with log(2H_0)=O(log X). The long gap term and resultant term together are O_C,C0,beta((dXB)^(4/5)). The boundary K and resonant X/log X terms give exactly (1) after adding O(d²) discarded rows. If d=o(log X), the first dominant term dX/log X is o(X), and d³X^beta/log X and (dX^(1+beta))^(4/5) are o(X) by beta<1/4. When d is bounded the latter terms are O(X/log X) eventually, yielding the stated stronger rate.

## Scope and attribution

The underlying fixed-residue factorial gap/resultant input is from the existing independently checked aggregate window proof, which itself builds on the factorial residue gap method of Garaev, Luca, and Shparlinski, Character Sums and Congruences with n!, https://arxiv.org/abs/math/0403422. The new step here is low-degree real-algebraic graph decomposition and aggregate horizontal/vertical span accounting, allowing arbitrary approximate moving owner branches with no height bound. A density-one absence of owners along these loci does not control primes scattered outside them. Thus this is a direct structured cardinality obstruction, not a proof of squarefree infinitude or an unrestricted exterior square-owner bound.

## 4. Full horizontal-and-vertical tube extension

The same bound (1) holds if the witnessing algebraic point need not have horizontal coordinate n: assume instead there are real x,y with P_X(x,y)=0 and |x−n|, |y−p|<=X^eta. This also covers Euclidean distance at most X^eta. Put D=X^eta and use the horizontal rectangle [X−D,2X+D]. The graph decomposition and aggregate horizontal/vertical bounds from Section 2 are unchanged up to constants since its width is O(X). Discard original integer rows within distance D of any vertical-component coordinate or critical cut value, at cost O(d²(D+1)) rows. Every other witnessing point lies on a genuine monotone graph arc or horizontal line. Use the same graph-bin pieces; to define the physical row window expand the piece's continuous horizontal preimage by D on both sides and take its containing integer row span, clipped to [X,2X] and then [0,p-1]. Its length is at most the original continuous preimage length plus 2D (if no integer lies in it, omit). Assign it to the same enlarged prime bin, whose width is <=3B because D<=B. Thus K has the same bound and

    S << B/log X * (dX + D(d³+dX/B))
       << (dXB+d³B²)/log X << dXB/log X,

using d<=log X and beta<1/4. Apply (2) as before. The additional discarded O(d²(D+1)) rows are absorbed by O((d³B+dX)/log X) since eta<beta and B/D=X^(beta−eta) dominates log X. This gives exactly (1) for arbitrary full tubes, not merely vertical approximation. No bound on slopes or curvature of the algebraic graphs is used.
