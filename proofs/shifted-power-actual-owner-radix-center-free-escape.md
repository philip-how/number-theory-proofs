# Broad power-width radix window escape for actual repeated divisors

The theorem gives both broad window widths and a stronger escape fraction at subexponential prime heights. It is an elementary pointwise restriction for actual prime-power owners of shifted powers, not a generic rarity or squarefree-infinitude theorem.

Fix integers a≥2,c≠0,e≥2, and real 0<σ<e. At any actual p^e|a^n+c with prime p∤ac, normalize c_a=∏_(ℓ|a)ℓ^{v_ℓ(c)}, c_*=c/c_a, Q=(a^n/c_a+c_*)/p^e. For prefix indices j with F_j=a^j/c_a integral, let r_j=Q mod F_j be the least nonnegative residue and x_j=r_j/F_j. Fix integer denominator bound B≥1 and ω(n)>0 tending to zero. A prefix j is good when there exist arbitrary integers b,u with 1≤b≤B and
 |b x_j−u|≤ω(n)/p^σ.
For all actual owners with p^e>B, uniformly as n→∞ at least
 (σ/(2e−σ)−o(1)) n
prefixes j∈[ceil(sqrt n),n] are not good. Along sequences with log p=o(n), the stronger escaped fraction is at least σ/e−o(1). Thus at square depth e=2 and σ=1, the full-height escaped fraction is ≥1/3, and the subexponential-height fraction is ≥1/2. More notably one may take any fixed σ>0, however small: this permits much wider windows than the earlier 1/p width while retaining a positive excluded fraction. No assertion is made for p^e≤B (then exact rational centers with denominator p^e could capture all prefixes).

## Exact local transitions at the power-width scale

Set P=p^e. The actual residue identity P r_j=F_j k_j+c_* gives integer k_j≡a^(n−j) mod P, hence k_j is a unit mod P. For good j choose b_j,u_j and d_j=b_j k_j−u_j P. Since 1≤b_j≤B<P and k_j is a unit, d_j is a nonzero integer even if p divides b_j. Uniformly
 |d_j|≤ω p^(e−σ)+B|c_*|/F_j.
As F_j→∞ uniformly over j≥sqrt n, existence of any good prefix implies ω p^(e−σ)≥1/2 for large n, so all good prefixes have |d_j|≤2ω p^(e−σ). In particular bounded p allows no good prefixes for large n.

For a moving prime p→∞ put g=floor(σ log_a p), so g→∞. For good j>j' with j−j'≤g, write M=a^(j−j')≤p^σ. The identity k_j'≡M k_j mod P gives
 b_j d_j'−b_j' M d_j ≡0 mod P.
Its size is ≤2Bω p^(e−σ)(1+p^σ)≤4Bω P<P, so it vanishes exactly. Partition good indices into maximal clusters with consecutive gaps≤g. Within a cluster of span S, telescoping gives
 a^S≤2Bω p^(e−σ),
 hence S≤(e−σ)log_a p+log_a(2Bω).
Between clusters there are at least g bad indices. These statements also directly bound the length of any contiguous run of good indices.

## Sharp uniform packing at given prime-height scale

For any sequence of actual owners, bounded p is already excluded from good windows; otherwise pass to p→∞. The actual height constraint p^e≤a^n/c_a+c_* gives log_a p≤n/e+O(1).

If g=o(n), every cluster has at most ((e−σ)/σ+o(1))g good indices and gaps contribute at least g bad indices. The final cluster boundary costs O(g)=o(n). Thus writing G,U for total good and bad indices, G≤((e−σ)/σ+o(1))U+o(n), and U≥(σ/e−o(1))n.

Otherwise pass to λ=lim log_a p/n>0, λ≤1/e. The number K of nonempty clusters is bounded by the gaps; pass to fixed K. If K=0 there is nothing to prove. For K=1, G/n≤(e−σ)λ+o(1)≤1−σ/e+o(1). For K≥2, the cluster spans and intercluster gaps give
 G/n ≤ min(K(e−σ)λ, 1−(K−1)σλ)+o(1).
Hence U/n is bounded below by the larger of 1−K(e−σ)λ and (K−1)σλ, up to o(1). Minimizing over real λ (even without λ≤1/e) gives the intersection value
 (K−1)σ/(Ke−σ) ≥ σ/(2e−σ)
because e>σ and K≥2. The prefix start at sqrt n changes normalized counts only by o(1). These exhaustive subsequence arguments yield uniformity in p and the stated theorem. If σ=e or larger, no good prefixes occur for sufficiently large n since |d_j|≤ω+o(1)<1.

One may also allow a growing integer denominator bound B_n<P, provided B_n ω(n)→0 and log B_n=o(n). Choose instead a start j_n=o(n) tending to infinity with F_(j_n)≫ B_n, so B_n|c_*|/F_j=o(1) uniformly in the counted prefixes. All transition bounds above depend only on B_nω→0 and nonzero d_j from b_j<P, and the packing is unchanged. This counts escape from an increasing rational-center menu as well as allowing adaptive choices.

The theorem constrains the actual full sequence of radix-prefix cofactor phases at every repeated divisor. It makes no assumption on prime density, primitive/native rank, or Wieferich status, and no claim of a squarefree density result.

---

## Center-free fine radix phase anti-concentration at actual shifted-power repeated divisors

This is a consequence of the broad power-width radix prefix theorem, but removes the rational-center condition entirely. It applies to arbitrary moving real centers and yields a quantitative obstruction to a small alphabet of long radix blocks in the actual prime-power cofactor.

Fix integers a≥2,c≠0,e≥2 and 0<σ<e. Consider any sequence of actual p^e|a^n+c with p prime, p∤ac, p→∞. Use c_a,c_*,Q and the radix prefix phases x_j=(Q mod F_j)/F_j, F_j=a^j/c_a, as in the preceding power-width theorem. Let ω(n)>0 tend to zero. For any fixed integer M≥1 and any arbitrary moving collection of M circle intervals (arcs) of radius at most ω(n)/p^σ, the number of prefixes j∈[ceil(sqrt n),n] whose phase x_j lies in their union is at most
 [1−σ/(2e−σ)+o(1)]n.
If log p=o(n), the stronger upper bound is [1−σ/e+o(1)]n. Both estimates are uniform in the interval locations. They do not assume the centers rational, algebraic, fixed, or independent of the owner.

More generally the same bounds hold with a growing number M=M(n) of intervals provided
 M=o(log(1/ω)),     M=o(log p).
For this extension count all j≥j_n for a suitable j_n=o(n) chosen below. Equivalently one may retain j≥sqrt n, since adding or removing an initial o(n) set of indices does not change an asymptotic fraction.

### Proof

The normalized phases satisfy the exact circle transition
 x_j' ≡ a^(j−j') x_j (mod 1) for j>j',
because F_j=a^(j−j')F_j' and they are residues of the same integer Q. Fix an arbitrary small δ>0, and call a moving interval heavy if it contains at least δ n/M prefix phases among the counted indices. The union of light intervals accounts for at most δ n visits, regardless of overlaps.

Each heavy interval has two distinct visiting indices j>j' with gap Δ≤H=ceil(2M/δ), by consecutive-gap averaging in an interval of n integer indices (as n/M→∞ under the hypotheses). If θ is the interval center, the two visits and exact transition imply
 ||(a^Δ−1)θ||≤(a^Δ+1)ω/p^σ.
For any other visit x_i to this same interval, the triangle inequality on the circle therefore gives
 ||(a^Δ−1)x_i|| ≤ 2a^H ω/p^σ.
Thus every visit to a heavy interval is good in the sense of the preceding power-width theorem, with common enlarged denominator bound B_n=a^H (integer, and b=a^Δ−1≤B_n) and common accuracy parameter ω'_n=2a^Hω.

For fixed M,δ these are a fixed denominator bound and a parameter tending to zero, and p^e>B_n eventually because p→∞. For growing M with the two little-o hypotheses, log B_n=O_δ(M)=o(log p) and B_nω'_n=2 a^(2H) ω→0. In particular B_n<P=p^e, log B_n=o(n) by the actual height bound, and we may apply the growing-denominator extension of the previous theorem. Choose j_n=o(n) with F_(j_n)≫B_n and add back at most o(n) initial indices if necessary. Thus in either case all heavy interval visits lie in a good-prefix set obeying the previous global upper fraction 1−σ/(2e−σ)+o, or 1−σ/e+o in the subexponential-height regime. Add δn for light visits and let δ decrease to zero (a contradiction-subsequence argument gives uniformity in all interval locations). This proves the stated anti-concentration.

### Digit-block implication

For radix a, an initial length-ℓ fractional digit block of x_j specifies an interval of length a^(−ℓ). If ℓ≥σ log_a p+log_a(1/ω)+O(1), each such interval has radius ≤ω/p^σ. Consequently no bounded menu of length-ℓ blocks can account for more than the displayed fraction of actual cofactor prefix phases. Likewise no menu of M=o(log(1/ω)) and M=o(log p) such blocks can do so. Indeed x_j=frac(c_a Q/a^j) is exactly the ordinary radix-prefix phase of the ORIGINAL integer cofactor c_a Q=(a^n+c)/p^e. For the normalized cofactor Q itself, its ordinary phase y_j=frac(Q/a^j) satisfies x_j=frac(c_a y_j); multiplication by the fixed c_a sends any such short arc to an arc of at most c_a times the length (split at the origin if necessary). Thus the same anti-concentration conclusion also holds for Q's ordinary radix block positions after a harmless constant-factor width adjustment.

In particular at e=2 and σ=1, no bounded menu of sufficiently long blocks can cover more than two thirds asymptotically of the actual prefixes, or more than half in the subexponential prime-height range. This is an exact restriction on the digit-block population attached to each actual moving repeated divisor. It is not a statement about density of owners, and fixed owner primes are deliberately excluded because their phase orbit can repeat among finitely many rational centers.