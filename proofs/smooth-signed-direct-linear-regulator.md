# Direct quadratic regulator floor for signed shifts of smooth integers

*AI-assisted research note, 28 December 2026; independently checked. No priority claim.*

## 1. Statement and scope

Fix a nonempty finite set S of rational primes and 0<theta<1. Let M→∞ run over positive S-smooth integers, and let c be any nonzero integer with |c|≤M^theta. Put

    r=sf(M),    D=sf(M+c),    M+c=D y²,    X=√(r M).

Here sf denotes the positive squarefree parity kernel, not the radical. Then r is in a finite set depending on S, X is a positive integer and

    X²−rD y²=−r c.

When K=Q(√(rD)) is quadratic, let R=log ε, where ε>1 is its least positive norm-one unit. Define the positive norm-one element

    alpha=X+y√(rD),    beta=−alpha/bar(alpha)          if c>0,
                       beta=(alpha/bar(alpha))²        if c<0.

For sufficiently large M we have beta>1. Define its finite logarithmic mass

    B=∑_{q split in K} |v_{P_q}(beta)| log q,

where for each split rational prime q one chooses either prime P_q over q (the absolute value makes this independent of choice). This finite sum is precisely zero if beta is a unit.

Then unconditionally, with effective constants depending only on S and theta,

    R max(1,B) >>_{S,theta} log M,                    (1)
    R log(2|c|) >>_{S,theta} log M.                    (2)

In particular for every fixed nonzero signed shift c, and any fixed smooth prime set S,

    R >>_{S,c} log M,
    sf(M+c) >>_{S,c} (log M)²/(loglog M)².              (3)

This generalizes the published direct-field linear regulator theorem for odd shifts of powers of 2 to arbitrary fixed smooth prime sets, positive or negative shifts, and no coprimality requirement. The earlier smooth-neighbour absolute bound was uniform in moving c but lost two extra logarithmic factors for general positive fixed c; here the moving-c conclusion has different dependence:

    D >>_{S,theta} (log M)²/
                   ((log(2|c|))² (loglog M)²),         (4)

valid also when K=Q makes (1) inapplicable. Formula (1) is stronger when B is small despite a moving c. No fixed-shift squarefree-infinitude theorem follows.

## 2. A large exact p-adic depth at a fixed allowed prime

Write T=log M. Since M is S-smooth and |c|≤M^theta,

    ∑_{p∈S} (v_p(M)−v_p(c)) log p
        ≥ log M−log |c| ≥ (1−theta)T.

We can select p∈S with

    (v_p(M)−v_p(c)) log p ≥ (1−theta)T/|S|.

In particular v_p(M)>v_p(c) for large M. At any place of K over this p use the rationally normalized valuation v_p(p)=1. Because v_p(M+c)=v_p(c), the two terms of alpha have exact valuations

    v_p(X) = (v_p(r)+v_p(M))/2,
    v_p(y√(rD)) = (v_p(r)+v_p(c))/2,

the first strictly larger. Thus both alpha and its conjugate have exact valuation w=(v_p(r)+v_p(c))/2. The ratios defining beta are p-adic units.

If c>0, use beta−1=−2X/bar(alpha) to obtain

    v_p(beta−1) = (v_p(M)−v_p(c))/2+v_p(2).

If c<0, use beta−1=(alpha−bar(alpha))(alpha+bar(alpha))/bar(alpha)² to obtain

    v_p(beta−1) = (v_p(M)−v_p(c))/2+2v_p(2).

In either case it is nonzero and exceeds a fixed positive multiple of T, uniformly in p∈S. Archimedean estimates are also uniform: alpha is comparable to X, while |bar(alpha)|=r|c|/alpha, so

    log beta ≍_{S,theta} T.

The norm of beta is 1. At inert or ramified finite primes its valuation vanishes by conjugation and the norm-one condition. At a split pair the two valuations are opposite. Since alpha and bar(alpha) are integral of norm −r c, their valuation difference at either split prime has absolute value at most the rational valuation of r c there. The exponent square for c<0 introduces at most a factor 2. Consequently

    0≤ B ≤ 2 log(r|c|) <<_S log(2|c|).                (5)

For any nonunit beta, B≥log2 independently of c.

## 3. Reduced norm-one rank-two lattice

First suppose B>0. The positive real elements epsilon and beta are multiplicatively independent because one is a unit and the other is not. Their group maps isomorphically to the full rank-two lattice

    epsilon^j beta^k  → (jR+k log beta, k B)   in R²,

of covolume R B. For gamma in this group, the usual absolute height satisfies the exact identity

    2 h(gamma)=|log gamma|+|k| B.

Indeed the archimedean conjugates have reciprocal positive values by norm one. The finite terms at a split pair contribute |k v_{P_q}(beta)| log q once, and all nonsplit valuations vanish. Thus logarithmic height is comparable with the Euclidean lattice length, with absolute constants. A nonzero lattice vector has a uniform positive lower bound on its length: either |k|B≥log2, or the vector is a nontrivial integral multiple of the archimedean norm-one unit generator (which is uniformly bounded away from 1, by integral trace). The vector of beta itself has length O_{S,theta}(T) by (5) and the archimedean estimate.

Take a Gauss-reduced lattice basis w_1,w_2, with lengths l_1,l_2 and angle in [π/3,2π/3]. Then l_1l_2 is comparable to R B. Its positive multiplicative preimages gamma_1,gamma_2 are independent p-adic units at the place selected in §2 (both epsilon and beta are). Express

    beta=gamma_1^{k_1} gamma_2^{k_2}.

The usual determinant bounds using the angle give |k_i| l_i << T. If one coefficient is zero, the other is ±1 because beta is primitive in the generated lattice, and then l_i is comparable to at least log beta >> T. Since the other length has the positive lower bound, R B >> T directly.

Otherwise invert one of the gamma_i as necessary, preserving heights and independence, and express the valuation of beta−1 as that of the difference of two positive powers of independent p-adic units. Use Bugeaud–Laurent, [Minoration effective de la distance p-adique entre puissances de nombres algébriques](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), J. Number Theory 61 (1996), 311–342, Corollaire 1 (p. 4 of article). In its notation f is the local residue degree and D_0=[Q(gamma_1,gamma_2):Q]/f. With p in fixed S and degree at most two all their factors depending on p and D_0 are bounded. Take log A_i comparable to l_i, with the constants sufficiently large that the required bounds log A_i≥max(h(gamma_i),log p/D_0) hold. The normalized exponent

    b' = |k_1|/(D_0 log A_2)+|k_2|/(D_0 log A_1)

is O(T/(R B)). Their Corollary therefore gives

    v_p(beta−1) <<_S R B (1+log⁺(T/(R B)))².

The lower bound in §2 implies T≪R B(1+log⁺(T/(R B)))². Since x/(1+log⁺x)² tends to infinity, T/(R B) is effectively bounded. This proves (1) in the nonunit case.

## 4. Unit case

Suppose B=0. The norm-one element beta is then a positive integral unit, so beta=epsilon^k with positive integer k, and kR=log beta≍T. Let d be the order of epsilon in the residue field at the selected place over p. It divides p^f−1 with f≤2, and d|k because beta≡1 mod that place.

A fixed bounded local power puts epsilon^d in the range of the ordinary local LTE identity. Explicitly, in a degree-at-most-two completion the positive valuation of epsilon^d−1 is at least 1/2. Twice raising to a pth power increases it to more than 1/(p−1), by the binomial lower bound min(1+v,pv); this includes p=2. Hence E=epsilon^(d p²) has v_p(E−1)>1/(p−1). For such an E, binomial LTE gives v_p(E^a−1)=v_p(E−1)+v_p(a) for positive integral a. If k is not divisible by d p², compare with k p² first (raising does not decrease valuation); in all cases

    v_p(beta−1) ≤ v_p(epsilon^(d p²)−1)+v_p(k).

The exponent d p² is bounded by a constant depending on S. The algebraic integer epsilon^(d p²)−1 is nonzero, and the absolute value of its rational norm is at most exp(d p² R), since its conjugate is epsilon^(−d p²)−1. Therefore its local valuation is O_S(R). Also v_p(k)=O_S(log(2+T/R))=O_S(log T) by the uniform positive minimum of R. The linear lower bound from §2 now forces R≫_{S,theta} T, proving (1) in the unit case.

## 5. Squarefree parity-kernel consequences

Formula (2) follows from (1) and (5). Let Δ_K be the quadratic discriminant; since r is from a fixed finite set, |Δ_K|≤4rD≪_S D. The real quadratic class number formula gives

    h_K R << sqrt(|Δ_K|) L(1,chi_Δ)
          <<_S sqrt(D) log(2D),

where the ordinary regulator differs from our norm-one regulator by at most a factor 2. The last elementary L bound follows by summing up to the character period trivially and partial summation on the tail with bounded partial sums. Keeping h_K gives the more precise necessary inequality

    sqrt(D) log(2D) max(1,B) >>_{S,theta} h_K log M.

In particular, for fixed c, genus theory h_K≥2^(omega(D)−O_S(1)) can be retained if desired. Dropping h_K and restricting to D≤T² (otherwise the claims below already hold), log(2D)≪log T. Equations (1),(5) give (3),(4). The constants in (3) use c fixed; (4) is uniform up to the shift range specified.

If K=Q, then rD is a square and D=r. Writing M=r w², we have c=r(y²−w²), so |c|≥r(2w−1)≫_S sqrt M for large M unless c=0 (excluded). This case is finite for fixed c, and for moving c gives log(2|c|)≫T, making (4) automatic by D≥1.

For every square divisor z²|M+c, necessarily z divides the full square-part root y, and thus

    z≤sqrt((M+c)/D)
      <<_{S,c} sqrt(M) loglog M/log M

for fixed c. In particular this applies to all A a^n+B with integer A≥1,a≥2,B≠0 fixed, by taking M=A a^n and c=B. No largest-prime shape restriction, ordinary/Wieferich condition, or coprimality assumption is used.

This is a topmost square-owner exclusion only. Prior smooth-neighbour parity kernel bounds, the effective linear regulator for fixed odd shifts of powers of 2, and related signed-kernel results are credited; the improvement is the direct norm-one field and normalized rank-two argument for all fixed smooth prime sets, arbitrary signed/noncoprime fixed shifts, and the explicit asymmetric finite mass tradeoff for moving shifts. It does not exclude intermediate square owners or settle property P.
