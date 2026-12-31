# Actual +3 singleton cofactor sources survive stripping all small and short-relation prime companions

31 December 2026. Fixed-shift actual-cofactor arithmetic. Combines the published variable-bank residual-height rigidity theorem with a new arbitrary prime-inventory/prime-exponent weighted average. No ABC/ERH or generic singleton exclusion.

## 1. Uniform log-inventory sieve on actual rows

Write A_n=2^n+3. Fix 0<δ<3, and let a prime inventory \mathcal B_N, chosen independently of n∈[N,2N], consist of any finite set of rational primes coprime to 6 whose total log-weight is K_N=∑_(q∈\mathcal B_N) log q≤(log N)^(3−δ). Define W(n)=∑_(q∈\mathcal B_N,q|A_n)log q; only DISTINCT factors count. Then for any fixed ε>0, all but o(N/log N) prime indices n∈[N,2N] and all but o(N) integer indices have W(n)≤ε log N. The constants and little-oh are uniform over all such inventories (including primes of unrestricted height).

Proof. Discard incompatible q, those for which −3 is not a power of 2 mod q. For d_q=ord_q(2), every compatible q hits one residue class mod d_q. The established elementary rank inventory
  ∑_(compatible q,d_q≤D) log q≪ D^(3/2)
follows by multiplying the nonzero numerators of all 2^i(−3)^j−1 with |i|,|j|≤ceil(sqrt D), excluding the zero exponent pair, as in the published large-valuation-one note. Its use does NOT require the ABC input for that note's valuation-one supply. Consequently
  ∑_(q∈\mathcal B_N compatible) log q/d_q ≪ (1+K_N)^(1/3)
by summation by parts up to D=(1+K_N)^(2/3) and then K_N/D on larger orders. Since d/φ(d)≪loglog(3d), a similar split gives
  ∑_(q∈\mathcal B_N compatible) log q/φ(d_q)
      ≪ (1+K_N)^(1/3) loglog(3+K_N).
For the latter large-order contribution, use that loglog(3d)/d is bounded by O(loglog(3D)/D) for d≥D, including D near1. The integer-row total is ≤K_N+O(N (1+K_N)^(1/3)).

For prime indices n split orders d≤N^(1/2) and d>N^(1/2). For d≤N^(1/2), a nonreduced hit class mod d contains no prime n≥N; for reduced class Brun–Titchmarsh on [N,2N] gives O(N/[φ(d)log N]) hits, with d=1 handled by the prime number upper bound. The large-order terms each cost ≤1+N/d≤1+sqrt N even without primality, so their total weighted contribution is O((1+sqrt N)K_N). Thus the prime-row total W is
 O((N/log N)(1+K_N)^(1/3)loglog(3+K_N) + (1+sqrt N)K_N)
which is o(N), while the integer-row total is o(N log N). Markov proves both claims. Equivalently W(n)=o(log N) in relative density, uniformly for the menu family.

## 2. Concrete growing actual cofactor menus

In a fixed row with exactly one repeated prime p of exact depth two, write A_n=p² C_n with squarefree positive C_n coprime to p. Select the bank of oriented prime ideals corresponding to every q|C_n in \mathcal B_N, each once. Its rational norm is B=exp(W(n)) (or smaller if p was itself in the inventory). On the preceding relative-density-one rows, this is ≤N^ε≤p^ε simultaneously for EVERY ordinary singleton owner p>N. This needs the physical sqrt-free C_n; it does not bound multiplicities at additional repeated owners.

One may take the union of all the following inventories simultaneously, with a small fixed margin in the displayed exponents so total log weight is ≤(log N)^(3−δ):

  (i) all primes q≤(log N)^(3−2δ) (use Chebyshev);
  (ii) all compatible primes with ord_q(2)≤(log N)^(2−2δ) (use rank inventory);
  (iii) every prime divisor of every nonzero signed relation marker 2^h−(−3)^j after clearing negative h, for 1≤j≤Q, |h|≤H, where Q(H+1)(Q+H)≤(log N)^(3−2δ).

Here choose δ<1/2 for convenience. More generally (iii) may be any prescribed signed-pair menu of total height ∑(|h|+j+1)≤(log N)^(3−2δ). All marker logarithmic heights are O(|h|+j+1), so the union log cost follows by bounding the radical by the product. The strict exponent slack absorbs fixed constants and all three inventories. This includes high prime heights if they occur in the marker inventory, not just q bounded by a size cutoff.

## 3. Residual source arithmetic at the actual singleton

Fix A>1 and any positive ε,η with A(ε+3η)<1. On a relative-density-one set of integer and prime exponents n in a dyad, all actual base-2 ordinary singleton depth-two owners n<p≤n^A have the following property. After stripping ALL actual companions from the above inventories (not selected post hoc), the aggregate unstripped cofactor source in the fixed appropriate imaginary quadratic field, modulo the oriented prime ideal squared and the global units, has NO rational representative of height ≤p^η. In particular this residual source is nonidentity. At least one actual exact-once companion q must lie outside ALL three inventories, and its conjugate norm-generator class is nonidentity in the p² source quotient.

Indeed section 6 of the published variable-bank residual-source-rigidity theorem gives O_ζ(R H_0^(3+ζ)) exceptional p in each p dyad, for bank norm R and rational height H_0 with H_0²R≤P²/100; it has no unproved distribution input. Choose R=(2P)^ε, H_0=(2P)^η, and ζ>0 small. Since A(ε+(3+ζ)η)<1 and ε+2η<1<2, both the local size condition and the global polynomial exceptional-row bound O(N^(A(ε+(3+ζ)η))) hold. Each p>n is private in the actual interval (ordinary lifted period p ord_p2>N). The inventory sieve above guarantees the physical bank norm ≤p^ε outside o(N/log N) prime rows and o(N) integers, so the residual-height theorem applies to every such actual owner there. For singleton all remaining multiplicities are one and at least one nonidentity generator is forced by the aggregate.

Also if the unstripped companion count is k≥1, at least one such companion has no rational representative of height ≤p^(η/k) up to fixed global units: otherwise multiplying their rational representatives yields a representative of height ≤p^η for the entire residual. This last conclusion is informative when k is bounded; no bounded-k hypothesis was used for aggregate height.

Thus every actual singleton in the given ordinary polynomial-height corridor must leave a genuinely high-rank cofactor source (an actual q with q and ord_q2 outside the stated growing cutoffs, escaping every marker in the menu), even after stripping all the low-complexity prime factors automatically supplied by the row. This is a new application of uniform variable-bank rigidity to a large unavoidable actual bank, rather than assuming bank size as a condition on the row. It neither forces an additional repeated companion nor excludes the arbitrary large private owner. For p of superpolynomial height the row-charge of the residual theorem is not supplied by this proof.
