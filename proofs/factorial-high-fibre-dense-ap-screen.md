# Exact factorial high-fibre dense arithmetic-progression screen (scoped)

*AI-assisted proof note, 30 December 2026. No priority claim.* Direct arithmetic restriction for repeated gap starts of actual exterior prime-power owners, developing the binomial entropy minimum gap. This only screens dense arithmetic progression / periodic gap configurations: no combinatorial implication that a large arbitrary physical fibre must contain them.

Fix same nonzero signed shift c, exponent e≥2, prime p, physical indices n_i,n_i+h<p with h≥1, so p∤c. Suppose r+1 distinct starts n_i=x+D z_i (0≤z_0<...<z_r≤L integers, D positive integer), all n_i+h≤X, r≥1. Let P_h(T)=∏_{j=1}^h(T+j). Then P_h(n_i)≡1 mod p^e and h! divides P_h(n_i). Since r≥1 distinct start roots, r≤h−1 by degree modulo p. Define
M_z=lcm_i ∏_{j≠i}|z_i−z_j|.
Then

**p^e h! ≤ M_z D^r binom(h,r) X^{h−r}.**                           (1)

Proof. Let f(T)=P_h(x+DT). Its order-r divided difference over z_i is positive by real mean-value formula and f^(r)/r! positive on physical interval. It is bounded by D^r binom(h,r) X^{h−r}. Multiplying by M_z produces integer linear combination of f(z_i) with coefficient sum zero (divided difference annihilates constants). Therefore divisible p^e and h!, because each value ≡1 mod p^e and divisible h!. Since p>h these moduli coprime. Positive integer then at least p^e h!, proving (1). No requirement z_i<p separately; since D≥1 and physical n_i<p, differences of z_i<p automatically.

For arbitrary distinct grid nodes 0≤z_i≤L the denominator M_z divides L!: for each i, distinct positive distances on either side divide z_i! and (L−z_i)! respectively, whose product divides L!. Thus (using falling factorial bound)
e log p ≤ log(X^h/h!) + r log(Dh/X) + log(L!)-log(r!).               (2)
For consecutive grid nodes L=r, denominator lcm is r!, as endpoint product equals r! and all i products i!(r−i)! divide r!. Inequality reduces to positive r-th ordinary finite difference bound (q h!≤D^r (h)_r X^{h−r}).

## High-fibre near-entropy application

Write u=log p→∞ with fixed e. Let X=u^β, β>2 fixed; h≤(1+δ)e u/((β−1)log u) with fixed δ>0, and h≥c0 u/log u for fixed c0>0 (automatic for actual gaps from q≤X^h). Suppose grid step D≤u^(1+κ) with κ≥0 and κ<β−2. Assume grid density L≤(1+η)r for fixed η≥0, and κ+η<β−2. Uniformly r≤h−1=O(u/log u), log h≤logu+O(1); by Stirling log(X^h/h!) ≤ (1+δ+o(1))eu. Also log L!−log r!≤(L−r)log L≤(η+o(1))r logu (if r small the same inequality upper bound holds using L≪u/logu). Inserting (2) gives
(β−2−κ−η−o(1)) r log u ≤ (δ+o(1)) e u.
Hence **r ≤ (δ e/(β−2−κ−η)+o(1)) u/logu.**

In particular no consecutive-grid progression of start roots at step D=O(u/logu) with length a positive proportion of h can occur for arbitrarily small entropy excess δ, fixed β>2. For an actual owner sequence whose ordered gaps repeat a fixed finite word k0 times in period, and each gap in the near-entropy range, each phase of that word supplies consecutive arithmetic-progression start points with D the sum of one period's gap lengths. If period length bounded, D=O(u/logu); more generally if period length≤u^κ and gaps O(u/logu), D≤u^(1+κ), same exclusion. Thus the critical hypothetical near-entropy high fibre cannot be explained by long periodic gap runs. An arbitrary aperiodic sparse set of factorial hits evades this screen, and even critical harmonic saturation has no known implication of these long dense grid configurations.

Distinct same-length fixed h root count via divided difference without h! was in preceding bank draft; new (1) exploits integer coefficient sum zero and common factorial modulus to keep h! exactly, accounting for node denominator explicitly. This is more than root-count capacity but strictly configuration-specific.
