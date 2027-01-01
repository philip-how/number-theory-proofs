# Dense integer rows: recurrent native private gcd lies below the square-root/log scale

1 January 2027. Direct actual fixed +3 owner theorem for ALL integer exponents in (N,2N], not a sparse prime-product subbank and not inherited-source-only. Apart from a density-zero set of integer rows, every native owner recurring from an earlier positive exponent has gcd(d,n) < sqrt(N/log N) times an arbitrary unbounded multiplier. Also a rank-relative joint upper bound on g logp/f for all growing f. Completely unconditional, supports arbitrary fixed signed shift with fixed multiplicatively independent bases by identical primitive inventory.

## 1. Exact count on a dense interval

Let n∈(N,2N] and p²|2^n+3 with p>3, d=ord_p(2), D=ord_{p²}(2). Focus native D=d. Put g=gcd(d,n), f=d/g=ord_p(−3). The pair p,f determines g uniquely as d/f, whether or not g is prime/smooth. For each f all supporting p are primitive divisors of Φ_f(−3); since p>d=g f≥g, those with g≥G>1 number at most
    O(φ(f)/log G)≤O(f/log G),
and their total log p mass is O(φ(f))≤O(f).
If p also owns some earlier positive exponent n'<n at square depth then n'≡n mod d, hence d<n≤2N. We can generously allow all native owners with d≤2N, including first hits. For a fixed p in this region, all active rows n lie in one residue modulo d; their count in (N,2N] is O(N/d+1)=O(N/d). Thus if g≥G and d≤2N, then f≤2N/G, and total bad incidence is at most
    O( Σ_{f≤2N/G} [f/log G] [N/(G f)] )
      ≪ N²/(G² log G).
This uses exact phase spacing, not independence. Taking G= sqrt(N/log N) w(N), w(N)→∞ arbitrarily slowly, gives o(N), since log G≍log N (if G≥N the claim trivial). Therefore density-one integer rows have:
    every native owner with gcd(d,n) ≥ sqrt(N/log N) w(N)
    is a TRUE FIRST positive square-contact (indeed d>2N).
The threshold improves a bare √N cap by almost √log N. No restriction on factorization of n beyond being a positive integer. In particular for every fixed δ>0, on density-one integers, if n has a prime factor r>N^(1/2+δ), no genuinely recurring native owner can have r|d. Such a factor occurs on positive-density sets of integers; this is a direct structural constraint, not only a theorem conditional on a special subbank.

## 2. Joint rank-relative g–height cone on dense rows

Use the same actual d≤2N phase count and the primitive log mass O(f) at each f. If an actual recurring native owner has
    g log p ≥ f K(f)
for any positive function K, then for that candidate p,
    O(N/d) = O(N/(g f)) ≤ O(N log p/[f² K(f)]).
Summing over all candidate p with a given f, the bad incidence is O(N/[f K(f)]). Hence for any fixed ε>0 and any F(N)→∞, set K(f)=(log(2f))^(1+ε); the weighted sum over f≥F(N) converges with tail o(1). On density-one integer rows EVERY actual native owner with period d≤2N and f≥F(N) obeys
    g log p < f (log(2f))^(1+ε).                        (1)
This is a joint moving height constraint, valid without an old-contact hypothesis and with no factorization stratum. Since log p≥log(g f), it implies g < Cε f (log(2f))^ε for all large f, and in particular
    g² log p < d (log(2f))^(1+ε).
Together with the almost-root gcd cap, this excludes both very highly private and very high-height recurrent native profiles. For a uniform moving threshold at ALL f, including bounded f, take K(f)=w(N) (log(2f))^(1+ε), w(N)→∞; the total convergent sum makes exceptions o(N). The fixed threshold statement (1) is stronger in the growing rank range.

One may combine with the generic rank-two native cone logp < sqrt(d) (log(2d))^(1+ε) on density-one integer rows with growing d: indeed at d dyad T, support log mass O(T^(3/2)); if logp≥sqrt(d)(log(2d))^(1+ε), candidate count O(T/log^(1+ε)T), phase capacity O(N/T), and the dyadic tail sum over T→∞ converges. Thus all growing recurrent native owners satisfy both cones simultaneously on density-one rows.

## 3. Scope and adaptation

Everything is direct in fixed +3. The same proof holds for any fixed coprime multiplicatively independent integer bases a,C>1 and either sign in a^n±C, using primitive target Φ_f(∓C) and deleting p|aC (impossible actual contacts under coprimality). The almost-root gcd cap uses only primitive target logmass, so dependence distinction actually unnecessary for sections 1–2; multiplicative independence is used for the optional rank-two cone. No claim on existence or sparsity of common-native owners. The remaining native small-g and all fresh first-hit branches still possible, so this does not prove infinitely many squarefree rows.
