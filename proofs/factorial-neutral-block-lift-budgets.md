# Neutral-block lift certificates and necessary carry budgets for actual factorials

*AI-assisted proof note.* This gives a sufficient certificate excluding an individual prime-square divisor of (n!+2) or (n!+3), and strong lower bounds on the raw carry costs of two proposed classes of certificates. The existence of suitable partitions for an infinite family of the actual factorials has **not** been established. In particular, the estimates below are a limitation of this proof strategy, not a proof of squarefree infinitude or a clearance of unrestricted prime-square witnesses.

## 1. Exact lift certificate

Put (N=n!), let (p>n) be prime and (c∈{2,3}), with (p>c). Suppose there are positive integers (k,u,v), with (gcd(u,v)=1, p∤ v), and an exact identity

    N^k v^k = u^k product_i B_i,
    B_i = ε_i + p t_i > 0,   ε_i ∈ {−1,1},   t_i≥1.

Any block equal to 1 may be discarded. Require (prod_i ε_i=1) and (u+cv=pa) with integer (a). Define the signed and raw carries

    C = sum_i ε_i t_i,       T = sum_i t_i.

Then the expansion of the exact identity modulo (p^2) shows that if (p^2∣ N+c), necessarily

    k a − c v C ≡ 0 mod p.

Indeed (u=-cv+pa), and the block product is (1+pC) modulo (p^2). If (c∤ u, gcd(k,c)=1) and (|k a-cv C|<p), the congruence would force equality over the integers. That equality gives (c∣ a), hence (c∣ u=pa-cv), a contradiction. This proves the certificate.

**An exact modest example.** For (n=19, c=3, p=467), the following integer identity holds:

    19! = 931 · 468 · 935 · 17280²
        = 121645100408832000.

Take (k=v=1, u=931), all signs positive. The four block carries are (1,2,37,37), so (C=T=77), (a=2), (3∤931), and (a-3C=-229) lies strictly between (-467) and (467). Thus (467∣19!+3) but (467^2∤19!+3) (indeed the remainder modulo (467^2) is 111146). Direct modular multiplication is of course easier for this finite example; it illustrates the exact partition criterion, not an infinite construction.

Below we study the **low raw carry assumption (T<p)**. It implies (B_i<p^2+1). This assumption is stronger than smallness of the signed expression in the certificate; large positive and negative carries might cancel, which the following lower bounds do not prohibit.

## 2. Universal lower bound, permitting arbitrary splitting of factorial factors

Fix (B>1,D>0), assume (n<p≤ n^B) and (u≤ n^D). The factorial identity requires every prime (q≤ n) to occur among the blocks at least

    k max(0, v_q(N)−v_q(u))

times, counted with multiplicity; possible surplus from (v) does not hurt this lower bound. Let (r_q(p)∈[1,q-1]) be the least positive solution of (p t≡-1 mod  q). For a positive block containing (q) its carry is at least (r_q(p)); for a signed block it is at least (r_q^*(p)=min(r_q(p),q-r_q(p))).

Take primes (n/2<q≤ n). There are ((1/2+o(1))n/log n) of these by PNT, each occurs once in (N), and only (O_D(1)) can divide (u). For any (H≤ n), all (q) with (r_q^*(p)≤ H) divide at least one of the integers (1± pt, 1≤ t≤ H). Each nonzero such integer has (O_B(1)) prime divisors exceeding (n/2) by its size. Consequently only (O_B(H)) of the primes qualify. Taking (H=η_B n/log n) for a sufficiently small positive constant leaves (≫_B n/log n) prime labels whose carry must exceed (H). Any low-raw-carry block contains (O_B(1)) such prime occurrences, by (B_i<p^2+1≤ n^{2B}+1). Summing the required occurrences proves

    T ≫_B k n²/(log n)².                                         (1)

In particular a certificate with this raw budget cannot occur at (p≤ n^{2-δ}), fixed (δ>0), for all sufficiently large (n). This is a bound on the *partition strategy*, not on the actual primes dividing (n!+c).

## 3. Additive large sieve: sharper raw bounds for almost all candidate primes

For prime (q≤ n), extend (r_q(m)) periodically to integers (m), setting it to zero when (q∣ m). Its mean is ((q-1)/2), and its centered Fourier coefficient squared sum is (O(q^2)) by Parseval. The analogous (r_q^*(m)) has mean ((q^2-1)/(4q)) for odd (q), and the same variance bound (the prime 2 is harmless).

The nonzero frequencies with distinct prime denominators (q≤ n) are separated by at least (1/n^2). The [additive large sieve of Montgomery–Vaughan](https://doi.org/10.1112/S0025579300004708) therefore implies, for arbitrary real weights (w_q),

    sum_(P≤m≤2P) |sum_q w_q(r_q(m)−(q−1)/2)|²
       ≪ (P+n²) sum_q w_q² q²,

and likewise for the starred representatives after centering.

Take (w_q=v_q(N) log q). By Legendre's formula (v_q(N)≤ n/(q-1)), so the right side is (O((P+n²)n³log n)). The mean of the unstarred weighted sum is

    (1/2) sum_(q≤n) v_q(N)(q−1) log q ∼ (π²/24)n².

For this evaluation, higher prime powers (q^j, j≥2) contribute (O(n^{3/2}log n)=o(n^2)), and replacing (q-1) by (q) costs (O(n log n)). Partition the remaining primes by (⌊n/q⌋=j), use PNT partial summation for fixed (j), and bound the tail (q≤ n/J) by (O(n^2/J)). The resulting series is ((1/4)∑_{j≥1}j(j^{-2}-(j+1)^{-2})=ζ(2)/4=π²/24). The starred mean is half the same asymptotic.

By the large sieve, for each fixed deviation parameter, exceptions at scale (n^2) have size (O((P+n^2) log n/n)). Their proportion among primes in ([P,2P]) tends to zero uniformly when (n^{1+δ}≤ P≤ n^B), for fixed (δ>0). A slowly decreasing deviation parameter gives the asymptotic means on this density-one set of primes.

For each block,
    
    t_i log B_i ≥ sum_q v_q(B_i) r_q(p) log q

in the positive case, with (r_q^*) in the signed case. Because (log B_i≤2log p+o(1)), summing and applying the required exponent budget yields

    S = sum_i t_i ≥ (π²/48−o(1)) k n²/log p    (positive blocks),
    T ≥ (π²/96−o(1)) k n²/log p                (signed blocks).      (2)

Removed residual mass costs at most (k n log u=O_D(kn log n)) before dividing by (2log p), negligible in the mean. The exceptional prime sets and error are independent of the partition and (k,u,v) subject to the stated hypotheses.

### A sharper packing constant above (n^2)

Suppose (n^{2+δ}≤ P≤ n^B). Fix (0<ε<1), and restrict initially to primes (Q_ε={q:ε n<q≤ n}). Set (H=n√(log n)). For a pair (q,r∈ Q_ε), including a repeated (q=r), a block with (t_i≤ H) containing the product (qr) requires (pt_i≡-1 mod {qr}) in the positive case, or one of the two signs in the signed case. The interval Brun–Titchmarsh bound (with modulus (qr≤ n^2) and interval length (P≥ n^{2+δ})) shows that among primes (p∈[P,2P]), the proportion admitting one of these classes for this pair is (O_{B,δ,ε}(H/(qr))). There are at most (H) reduced classes per sign. Summing over pairs gives a mean number of qualifying pairs

    O_ε(H (sum_(q∈Q_ε) 1/q)^2) = O_ε(n/(log n)^{3/2}).

By Markov, on a density-one set of the primes (p) there are just (o(n/log n)) such pairs and hence that many involved prime labels. This exceptional set depends only on (n,p,ε), not on the cover.

Assume (T≪ k n^2/log n), since otherwise the desired lower bound is immediate with a sufficiently large fixed implied bound. Blocks with carry (t_i>H) number (o(k n/log n)); each contains (O_{B,ε}(1)) occurrences of primes in (Q_ε). Low-carry blocks containing multiple (Q_ε) prime factors involve only the exceptional labels just counted. Each label has at most (k⌊1/ε⌋) **required** occurrences (tag exactly the required number; surplus from (v) is unnecessary). Thus after discarding the high-carry blocks and multi-prime low-carry blocks, all but (o(k n/log n)) required occurrences are alone among the (Q_ε) primes in their block. Their carries are at least the corresponding (r_q) or (r_q^*). The residual removes only (O_{D,ε}(k)) of these occurrences.

Apply the same additive large sieve with weights (⌊ n/q⌋) on (Q_ε). The unstarred mean is

    (1+o(1)) n²/(2log n) · integral_(ε)^1 floor(1/x) x dx.

The variance sum is (O_ε(n^3/log n)), so deviation by a fixed fraction of (n^2/log n) holds on a density-one set of primes, by the same calculation. Each omitted occurrence costs at most (n) in the lower sum. Taking the two small parameters to zero slowly and using ∫₀¹ ⌊1/x⌋ x dx = ζ(2)/2 = π²/12 gives

    S ≥ (π²/24−o(1)) k n²/log n    (positive blocks),
    T ≥ (π²/48−o(1)) k n²/log n    (signed blocks).                 (3)

These are uniform necessary carry costs for almost all primes at the stated polynomial heights. In particular low raw carry entails (k≪ p log n/n^2). They do not exclude cancellations of large positive and negative signed carries.

## 4. Stronger raw bounds when the original factors cannot be split

Suppose instead each of the original integers i=2,…,n is kept indivisible and occurs exactly k times, either as a factor in one block or among the omitted copies whose product is u^k. Here v=1. For each entire original integer (i≥2), not merely its prime factors, define (r_i(m)) for units (m mod  i) by (m r_i(m)≡-1 mod  i, 1≤ r_i<i). Nonunits will be assigned zero in the centered functions below. As before, an occurrence of (i) within a positive or signed block imposes a carry at least (r_i(p)) or (r_i^*(p)=min(r_i(p),i-r_i(p))).

We prove, uniformly for (n^{1+δ}≤ P≤ n^B) and almost all primes (p∈[P,2P]),

    sum_(i≤n) r_i(p) log i  = (1/4+o(1)) n² log n,
    sum_(i≤n) r_i^*(p) log i = (1/8+o(1)) n² log n.                (4)

The composite denominators need care because their Fourier frequencies overlap.

For the unstarred case put (h_i(m)=1_{(m,i)=1}(r_i(m)-i/2)), periodic mod (i). Its mean is zero by inversion and reflection. At a reduced nonzero frequency (u/d) with (d∣ i), group invertible (m) by the class (a mod  d). The map to (r=r_i(m)) bijects this group with invertible residues (r≡-a^{-1} mod  d). Apply inclusion–exclusion over (k∣ i), ((k,d)=1), to the invertibility of (r). If (i=kdL), the resulting progression (r=k(b+jd)), (0≤ j<L), has (b≡-k^{-1}a^{-1} mod  d) in ([0,d-1]). Its centered sum equals ((i/d)(b-d/2)). Dividing by (i), the Fourier coefficient of (h_i) at (u/d) is therefore

    (1/d) sum_(k|i,(k,d)=1) μ(k)
             sum_(a mod d)^* (b−d/2) e(−ua/d).

Here and below (e(z)=e^{2π iz}), and the star restricts to invertible residues.

The normalized discrete Fourier coefficients of the sawtooth (b-d/2) on this residue ring have absolute sum (O(d log (2d))), by summing its first differences. Expand it into these coefficients. The complete sums over (a) are Kloosterman sums with first coefficient (u), coprime to (d). The classical [Weil–Estermann composite-modulus bound](https://doi.org/10.1112/S0025579300002187) bounds every such sum by (τ(d)√d), including the zero reciprocal-coefficient term. Hence

    |ĥ_i(u/d)| ≪ τ(i) τ(d) √d log(2d).

For the starred function use (h_i^*=1_{(m,i)=1}(r_i^*(m)-i/4)). In the progression calculation set (x=b/d). The centered triangular sum divided by (kd) is

    sum_(j=0)^(L−1) [min(j+x,L−j−x)−L/4].

It is zero if (L) is even; if (L) is odd it equals (min(x,1-x)-1/4), as follows by splitting at the midpoint. After division by (i=kdL), this replaces the preceding sawtooth sum by a bounded triangular function times (1/L). Its normalized discrete Fourier coefficients have absolute sum (O(log (2d))) by bounded variation, so the same (or better) Kloosterman estimate applies. Its mean, unlike the unstarred one, need not be exactly zero; using (d=1) in the progression formula gives (O(τ(i))), which will be negligible.

Now group all equal frequencies in (∑_{i≤n}(log i)h_i(m)). The total coefficient at a nonzero reduced frequency (u/d) has magnitude at most

    sum_(d|i≤n) (log i)|ĥ_i(u/d)| ≤ n^(1+o(1))/√d.

Summing squared coefficients over (u mod  d) and (d≤ n) costs at most

    n^(2+o(1)) sum_(d≤n) φ(d)/d ≤ n^(3+o(1)).

The signed centered functions satisfy the same upper bound, and their total mean weighted by (log i) is (n^{1+o(1)}). Distinct reduced frequencies are separated by (n^{-2}). The additive large sieve bounds the mean square over (P≤ m≤2P) by ((P+n^2)n^{3+o(1)}); the proportion of primes for which the absolute deviation exceeds a fixed multiple of (n^2log n) is at most

    (1+n²/P)n^(−1+o(1)),

which tends to zero uniformly in the stated polynomial ranges. Slowly decreasing the deviation threshold and adding the explicit means ((1/2)∑_{i≤ n}i log i) and ((1/4)∑_{i≤ n}i log i) proves (4).

For indivisible original factors the deterministic block inequality now uses each whole factor:

    t_i log B_i ≥ sum_(original factors j in B_i) r_j(p) log j,

or (r_j^*) for signed blocks. Removing omitted copies costs at most (k n log u=O_D(kn log n)). Under (T<p) use (log B_i≤(2B+o(1)) log n) and (4) to obtain

    S ≥ (1/(8B)−o(1)) k n²     (positive blocks),
    T ≥ (1/(16B)−o(1)) k n²    (signed blocks).                     (5)

These stronger bounds require indivisible original factors, unlike (1)–(3).

A deterministic version in this indivisible-factor setting is also useful. Uniformly for every prime n<p≤n^B and polynomially bounded residual u, the same low-raw-carry hypothesis implies T≥k n^(2−o(1)). Indeed, consider the original integers i in (n/2,n]. An i with signed minimal carry at most H must divide one of 1+pt or 1−pt with 1≤t≤H. For H≤n these nonzero integers are at most n^(B+1)+1 in magnitude; the usual divisor bound gives n^o(1) divisors per integer, uniformly. Choosing H=n^(1−η) for any fixed η>0 leaves all but o(n) of the original factors in this range with carry requirement >H. The omitted factor copies have total logarithmic height k log u=O(kn^0 log n), so only O_D(k) such large copies are omitted. A low-raw-carry block contains O_B(1) of them because its product is ≤p²+1. Thus T≫_B k n^(2−η) for every fixed η>0, giving the stated deterministic bound by a slow diagonal choice. This uses no large sieve and still cannot bound the signed net carry when the raw budget is abandoned.

## 5. What remains missing

An exact product identity with small signed carry, residual coprime to c, and admissible fractional denominator would exclude a candidate square owner. No theorem supplying such partitions for an infinite family of the physical factorial rows is proved here. The low-height decomposition is strongly constrained even before matching and exact valuation coverage are addressed. Allowing signed cancellation can bypass these *raw* bounds but does not by itself produce such a decomposition.

The unrestricted isolated prime-square divisor of a fixed shifted factorial therefore remains unresolved. 
