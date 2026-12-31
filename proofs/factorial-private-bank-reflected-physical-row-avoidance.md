# Long-distance reflected-row avoidance at actual canonical private primes

Companion to the [nearby-physical-row determinant note](factorial-private-banks-against-nearby-shifted-supports.md). Here the distant physical row depends on the private prime q itself; Wilson reflection turns the condition into an unexpectedly small determinant independent of q. The conclusion avoids those primes in specified shifted factorials at reflected rows, not all possible square owners of those rows.

Fix c≠0, n large, P=p²>n² actual owner of n!+c. For an admissible central exact divisor H_t=Bt of n!, H_t/P∈[5/4,7/4], take a bank member a_t=v_t or w_t. Define ε=+1 and K=H_t−P on the v side; ε=−1 and K=2P−H_t on the w side. Both K,H_t are positive integers with 1/7≤K/H_t≤3/5. The exact identity is
   |c| P H_t a_t=n! K+ε c H_t.
Thus at any exterior q|a_t with q>3L0≫n, one has n!K+ε cH_t≡0 modq.

Let physical reflected row m=m(q,h)=q−1−n+h for an integer h with |h|≤n/2. It lies between 0 and q−1 for such q and h. Let d be any nonzero signed integer with |d|≤n^(1−ε0) for fixed ε0>0 (in particular any fixed shift). Put σ=(-1)^(n+1). Wilson yields n!(q−1−n)!≡σ modq.

If h≥0, put R_h=(-1)^h n(n−1)…(n−h+1), R_0=1. The exact reflection shift gives n! m!≡σ R_h modq. If q also divides m!+d, multiplication and elimination using m!≡−d gives
   q | σ R_h K−ε c d H_t.                                      (A)
If h=−j<0, let S_j=(-1)^j(n+1)…(n+j), so m! S_j≡(q−1−n)! modulo q. Thus n! m! S_j≡σ; a reflected ordinary contact at shift d implies
   q | σ K−ε c d H_t S_j.                                      (B)
No inverses are required: in (A), n! m! K≡−ε cH_t m!≡ε cdH_t, etc. All displayed determinant integers are independent of q.

They are nonzero for large n in the stated menu. At h=0, |K|<H_t≤|cd|H_t. At h≥1, |R_h|≥n/2 and K≥H_t/7, while |cd|=o(n); at h<0, |S_j|≥n+1 and |cd|≥1, so second term dominates. Their log absolute heights are O_c(log P + |h| log(2n)+log(2+|d|)). Thus even when m(q,h) is astronomically far from n, its potential shared prime q lies in a fixed short-height determinant.

## Full private bank with simultaneous reflected avoidance

Take the audited pointwise adequate-cofactor full bank with L0=P/B comparable to min(P,H*), H*=exp((1−η)logn loglogn/logloglogn), and Λ=(log n)^2/loglog n. For each fixed prime exponent ell, all but o(T) labels have logarithmic radical of their ell-core ≥c_ell Λ; the total prime-log mass below 3L0 across the two sides is o(T Λ). Fix an arbitrary menu E_n of pairs (h,d) with |h|≤n/2, 0<|d|≤n^(1−ε0), satisfying
  Σ_((h,d)∈E_n) [log P + |h| log(2n)+log(2+|d|)] = o(Λ).
For each bank member a_t, prime divisors q>3L0 for which even one of the shifted reflected rows m(q,h)!+d is divisible by q lie in the support of the corresponding (A)/(B) product. Its log radical mass is o(Λ) uniformly, by the determinant bound. Therefore all but o(T) members retain an ell-nondivisible valuation prime q>3L0 which avoids every one of its own reflected shifted rows m(q,h)!+d for (h,d)∈E_n. The proof is the same mass budget as the nearby-row theorem: a failing large core spends ≥c_ell Λ among the small-prime budget and this new determinant support. Union over finitely many ell leaves (2−o(1))T bank members with their original private-coordinate full rank and all requested reflected exclusions. A nearby fixed physical row menu from the other note may be adjoined provided the combined log-height budget remains o(Λ).

For polynomial P one may take every |h|≤H and a fixed finite menu of nonzero integer shifts d, with H=o(sqrt(log n/loglog n)); more generally any sparse offsets with total absolute size o(log n/loglog n) and number o(log n/loglog n) suffice for fixed or polynomially small shifts satisfying the nonzero condition above. All such reflected rows are >n for q>3L0≫n. This produces many distinct physical reflected rows as private q vary, although a selected bank member may use different private q for different ell.

The key restriction is on the **particular pivot private q**, not on every prime in those distant factorials and not on arbitrary m independent of q. If every reflected row is nonsquarefree, its owner must be some other prime r at each avoided shift, but r may be arbitrarily larger than q. No branching contradiction or density estimate follows solely from this transfer. This is an exact long-distance structural bridge, not a solution of the underlying fixed-shift singleton problem.