# Strong Kim tails for genuine above-native surplus and polynomial growing affine profiles at every first-lift depth

1 January 2027. AI-assisted partial proof. Fix a and signed −c multiplicatively independent modulo sign with integers a≥2, |c|>1, gcd(a,c)=1. For odd p∤ac put d_p=ord_p(a), w_p=v_p(a^{d_p}−1). Define the genuine surplus above the native first-lift plateau at exponent n by
    L_p(n)=max(0,v_p(a^n+c)−w_p).
For a fixed profinite Haar exponent ξ use the same valuation defined by finite modular congruences; the infinite-depth exceptional set has measure zero. The full surplus factor and its radical are
    T(ξ)=∏_{p odd} p^{L_p(ξ)},    R(ξ)=rad T(ξ).
The products are finite almost surely, as proved below.

## Theorem 1: unrestricted Haar genuine surplus

For every fixed κ<2/3, as Z→∞,
    P(T(ξ)>Z) ≪_{a,c,κ} exp(−κ B(Z)),
    B(Z)=log Z log_3 Z / log_2 Z.
The same bound holds for R and for the ordinary full squarepart ∏_{p: w_p=1}p^{floor(v_p(a^ξ+c)/2)}. This is a strong tail for the genuine all-prime *above-native* profile, including arbitrarily high first-lift w_p; it deliberately omits the native plateau of an unknown nonordinary square contact. It is a profinite Haar law, not an unqualified asymptotic natural density statement about all physical n.

## Theorem 2: polynomial growing actual affine surplus menus

For primitive (u,v) with 1≤u≤U, |v|≤V, define the full genuine surplus factors
    T_{u,v}(n)=∏_{p odd, p|un+v} p^{L_p(n)}
and the marked depth profiles (p,L_p(n)) on the same affine line (omit the pair at un+v=0). In the whole finite menu let T_M(n) be the product using each contributing p once, with exponent L_p(n), i.e. the maximum p-depth over all pair profiles. Define the analogous Haar law. If U≤X^α,V≤X^β for fixed α,β≥0 with
    α<1/3, α+2β<1,
then uniform physical X<n≤2X, or 1≤n≤X, has total variation distance O((log X)^−2/3) from the matching Haar law of the entire joint marked all-surplus profile. The constant is uniform over all U,V in those bounds. In particular
    P_X(T_M(n)>Z) ≪ exp(−κ B(Z)) + (log X)^−2/3
uniformly for sufficiently large Z, all such menus and all sufficiently large X. All ordinary squarepart factors on the menu are bounded by T_M, while even unknown-Wieferich surplus depths are fully included. This extends the ordinary joint profile theorem to every first-lift depth, without merely taking a union bound over separate affine lines.

## Proof of Theorem 1

For a surplus L_p≥1 one has a^n+c≡0 mod p^{w_p+1}. In this modulus the order of a is exactly p d_p, by lifting the exponent. The set of exponents satisfying the congruence is either empty or one residue class modulo p d_p, even if w_p>1. At depth L_p≥h, h≥1, the exact modulus for the phase is d_p p^h. Thus each active p has −c∈⟨a⟩ modp, so d_p is its rank-two joint order. The known independent-base order inventory implies
    Σ_{p>Y, supporting} 1/(p d_p) ≪ Y^−2/3.
Therefore R is finite almost surely; each p has finite L_p almost surely by the lifting-order bound. See [the exponent-sharing owner distribution](fixed-shift-exponent-sharing-owner-distribution.md) and [the rank-sensitive joint order reciprocal average](rank-sensitive-joint-order-reciprocal-average.md) for the supporting-prime and composite rank-two inventories. We use their rank-two Kim tail, in the form
    Σ_{squarefree d≥W, supported} 1/(d D(d))
        ≪ exp(−(σ−o(1)) B(W)),  σ<2/3,
where D(d)=lcm_{p|d} d_p. Indeed on this support D(d) is the joint order of the two independent bases modulo d; the displayed bound follows by partial summation from the rank-sensitive reciprocal average.

Suppose R>Z. From its finite squarefree support choose a squarefree divisor d by descending greedy order: include p unless it divides the lcm of d_q for earlier selected q. Since d_q<q, no later selected q can have d_q divisible by an earlier selected (larger) prime; consequently gcd(d,D(d))=1. Every discarded prime divides D(d), so d D(d)≥R>Z. Simultaneous genuine surplus phases at selected primes are either incompatible or exactly one residue class modulo dD(d), by the CRT on their exact p d_p periods. Hence for any such selected d the Haar probability of this event is ≤1/(dD(d)).

Fix η∈(0,1). If d≤Z^{1−η}, union bound over at most Z^{1−η} positive integers, restricted to those satisfying dD(d)>Z, gives probability ≤Z^{-η}. If d>Z^{1−η}, sum the rank-two Kim tail over d, with no prefix/rounding concern in Haar. Since B(Z^{1−η})=(1−η+o(1))B(Z), choosing σ near 2/3 and then a sufficiently small η proves the stated R-tail for every κ<2/3.

To pass from radical to true depth write E=T/R. For every m≥1, the event m|E imposes for each p^j∥m the genuine surplus L_p≥j+1. Each such condition already fixes the exponent modulo p^{j+1}, irrespective of the tame phase. By the CRT on these mutually coprime prime-power moduli,
    P(m|E)≤1/(m rad m).
For any fixed 0<γ<1, expand E^γ=Σ_{m|E} J_γ(m), where J_γ is the nonnegative multiplicative Jordan divisor coefficient J_γ(p^j)=p^{jγ}−p^{(j−1)γ}. Monotone summation gives
    E_Haar[E^γ] ≤ ∏_{p odd}(1+Σ_{j≥1} p^{−1−(1−γ)j}) <∞,
since the first nontrivial summand is p^{γ−2}. Thus Markov bounds P(E>Z^ε) ≪ Z^{-γε}. Combine with the radical tail at Z^{1−ε}, taking its coefficient slightly above κ and ε sufficiently small, to prove Theorem 1 for T. For ordinary w_p=1 the local squarepart exponent floor(v_p/2) is ≤max(0,v_p−1)=L_p, so the same result holds.

## Proof of Theorem 2

Use the exact uniform argument of [the growing affine index joint profile](growing-affine-index-joint-profile.md), replacing ordinary square contact everywhere by genuine surplus L_p≥1. The identical single-residue period p d_p holds at every w_p, so no step requires w_p=1. For clarity the decisive estimates are:

* Haar support p>Y on ANY affine line costs at most O(Y^−2/3), ignoring the affine condition completely.
* For empirical p≤X^θ, genuine surplus already fixes n in one class mod p d_p. Hence the count of any row with support Y<p≤X^θ is O(XY^−2/3+X^θ), independent of the number of lines.
* For p>X^θ, write un+v=pk>0, t=k−v. Then p divides the nonzero rational marker a^t−(−c)^u, with |t|≤3u X^{1−θ}+V. A surplus fixes n modulo p, so at most one v∈[−V,V] per p,u,t when p>2V. Then n is uniquely recovered. Summing marker heights yields O((U³X^{2−2θ}+UV²)/log X). Choose max(α,β,(1+3α)/2)<θ<1 to make it power saving. On 1≤n≤X remove the at most V rows where un+v might not be positive and use the same upper marker height. 
* For p≤Y cap surplus at ceil(A logY/logp); the exact order at that depth is d_p p^{ceil(A logY/logp)}, independent of w_p. The chance of cap overflow is O(Y^{1−A}+Y/X) simultaneously for all lines. The common finite congruence modulus, including ordinary/nonordinary primes and the affine support residue modulo p, has log O_A(Y). This remains independent of U,V. Choose Y=ε log X, so empirical residues have TV O(X^−1/2) from uniform. Use finite-map TV and the support/depth-tail bounds.

This proves the joint marked profile TV rate; T_M is a deterministic function of that profile, and its Haar value is bounded by T. Theorem 1 supplies the uniform Kim tail plus TV error. In particular this extends strong actual size control for all polynomial short-affine surplus profiles far beyond the previously fixed affine menu and the weaker logarithmic tail for the complete squarepart including native plateaus.

## Scope

No generic fixed-shift squarefree-infinitude result is claimed. Unrestricted empirical high ordinary and high genuine surplus contacts not meeting these affine index bounds are still open; native unknown-Wieferich plateau contacts do not even enter T. In particular the strong Haar tail alone cannot transfer to the full physical sequence without an empirical high-support estimate. The theorem gives that transfer for the stated growing actual menus.
