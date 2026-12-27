# All-center high-prime packing for genuine shifted-power owners, via divided differences

AI-assisted internally checked partial proof, 27 December 2026. An unconditional elementary restriction on multiple DISTINCT actual owners in arbitrary narrow prime-coordinate intervals, using true depth-h cofactors of nearby shifted-power rows. The argument does not require a rational anchor for the prime, a restricted binary predecessor, or a primitive multiplicative order. It does not exclude an isolated owner, nor assert squarefree infinitude.

Fix integers B≥2, c≠0, h≥2. Let N≥1,H≥0 be integers. Consider the distinct primes p for which
    p^h | B^n+c,   N≤n≤N+H,   P≤p≤P+Δ,   p≡a (mod g),  (1)
with B^n+c≠0, where P>1, Δ≥1 are real and g≥1 an integer. We give a packing bound over the entire exponent window, even if a prime is an owner on several rows. For odd primes one may take g=2,a=1; for no congruence restriction take g=1.

## 1. Exact determinant criterion, including every center P

For an integer r≥1 write
    C_{r,h}=binom(r+h−1,h−1),
    F_r=prod_{j=0}^{r−1} j!,
    Q=B^(N+H),
    E=|c| B^H 2^r/(P^h g^r r!).
If
    Q C_{r,h}/(P+Δ)^(r+h) > E,                         (2)
and
    Δ^(r(r+1)/2) [Q C_{r,h}/P^(r+h)+E]
              < g^(r(r−1)/2) F_r,                     (3)
then there are at most r distinct primes satisfying (1).

Proof. Suppose there are r+1 primes p_0<...<p_r, and choose one witnessing row n_i=N+t_i, 0≤t_i≤H, for each. Define the genuine integral scaled cofactor
    b_i=B^(H−t_i)(B^(N+t_i)+c)/p_i^h
       = Q/p_i^h + c B^(H−t_i)/p_i^h.
The matrix with rows (1,p_i,...,p_i^(r−1),b_i) has integer determinant
    Z= V · [p_0,...,p_r]b,
where V=prod_{i<j}(p_j−p_i)>0 and the last factor denotes the divided difference (Lagrange formula sum of b_i/prod_{j≠i}(p_i−p_j)). This notation only interpolates the actual b_i, not arbitrary continuously defined cofactors.

For f(x)=Q/x^h, its rth divided difference is
    [p_0,...,p_r]f
       = (−1)^r Q H_{h−1}(1/p_0,...,1/p_r)/prod_{i=0}^r p_i,
where H_{h−1} is the complete homogeneous symmetric polynomial of degree h−1. To prove the exact formula, start with the divided difference of 1/(x+u), namely (−1)^r/prod(p_i+u), and differentiate h−1 times in u, multiplying by (−1)^(h−1)/(h−1)! and setting u=0. The product rule gives the stated sum of monomials. Every monomial positive; the count is C_{r,h}. Thus its sign is (−1)^r and its magnitude lies between Q C_{r,h}/(P+Δ)^(r+h) and Q C_{r,h}/P^(r+h).

The error e_i=b_i−f(p_i) has |e_i|≤|c|B^H/P^h. Because the p_i lie in one congruence class mod g and are distinct sorted integers, |p_j−p_i|≥g|j−i|. Hence the divided-difference error has absolute value at most
    (|c|B^H/P^h) sum_{i=0}^r [g^r i!(r−i)!]^−1 = E.
By (2), the determinant is nonzero.

On the other hand replace the first r columns by the integer-valued polynomial basis binom((p_i−a)/g,j), j=0,...,r−1. All these values are integers (also for negative integer upper arguments). The change is triangular with leading coefficient 1/(g^j j!) in column j, so the new determinant is Z/[g^(r(r−1)/2) F_r], a nonzero integer. Consequently |Z|≥g^(r(r−1)/2) F_r. But V≤Δ^(r(r+1)/2) and the upper divided-difference bound gives the opposite strict inequality by (3). Contradiction.

This proof uses the actual square/higher-depth divisors to make b_i integral; the h-dependent saving below is intrinsic to h≥2.

## 2. Convenient r=floor(N/log_B P) choice

Put A=log_B P, r=floor(N/A), and suppose r≥r0(c,h) is large enough that
    C_{r,h} r! > e |c| 2^r.                           (4)
For h=2,c=3 one may take r0=5: (r+1)r!/(3e·2^r)>1 at r=5 and increases thereafter. This condition is automatic for fixed c,h when r→∞. Suppose also
    Δ≤P/(r+h).                                       (5)
Then (2) holds uniformly in H≥0. Indeed the ratio of the main lower bound to E is
    [C_{r,h} r! g^r/(|c| 2^r)] · B^N P^h/(P+Δ)^(r+h)
      ≥ [C_{r,h} r!/(|c| 2^r)] (P/(P+Δ))^(r+h)
      ≥ C_{r,h} r!/(e |c|2^r) >1.
Here P^r≤B^N by the floor choice, g≥1, and (1+1/(r+h))^(r+h)≤e. The sign of the c-error is irrelevant.

For the upper bound, B^N<P^(r+1), so Q/P^(r+h)<B^H/P^(h−1). Define
    C^* = C_{r,h} + |c|2^r/r!.
Then (3) is implied by the simple weak inequality
    B^H C^* Δ^(r(r+1)/2) ≤ P^(h−1) g^(r(r−1)/2) F_r. (6)
Strictness of (3) follows from the strict upper bound on its main term, even if (6) is equality, and the error term is bounded by B^H |c|2^r/(P^(h−1)r!) (P>1,g≥1). At h=2,c=3,r≥5, C^*<r+2, so the cleaner condition
    2^H(r+2) Δ^(r(r+1)/2) ≤ P g^(r(r−1)/2) F_r
suffices for B=2.

Thus under (4)–(6) there are at most floor(N/log_B P) distinct actual depth-h owners in the **entire** indicated window and arbitrary center interval. When they are ordinary primes not dividing B, and P>H, their square period p ord_p(B)>H, so each prime can hit at most one row of the window. Consequently the number of rows in that window admitting any ordinary depth-h owner in the specified prime interval is also at most r. Nonordinary primes may repeat; only the distinct-prime bound is claimed for them. For H=0 a one-row trivial size bound may be stronger, but the theorem concerns arbitrary H>0.

## 3. Quantitative high-prime width and the factorial basis gain

For fixed h,c,B,g, let A=log_B P→∞ with A=o(N) and r=floor(N/A)→∞. Then (6) permits
    log Δ ≤ [2((h−1)log P−H log B−log C^*)]/[r(r+1)]
             + [(r−1)/(r+1)] log g
             + [2 log F_r]/[r(r+1)].
Stirling's formula (or summation of log j!) gives
    log F_r = (r²/2)log r−3r²/4+O(r log r).
So the last term is log r−3/2+o(1) as r→∞. In particular if H≤η A for fixed η<h−1, permit any Δ meeting (5) and
    log Δ ≤ log(g r)−3/2+o(1)
                 + (2(h−1−η)+o(1)) A³ log B/N².       (7)
Use the exact inequality (6) at the boundary; (7) describes the scale, not a substitute with unspecified error sign.

At depth two and c=3, the bound is genuinely nontrivial as an integer-coordinate packing for log_B P≫N^(2/3), and clearly improves the trivial prime-coordinate density bound for log_B P≥N^(2/3+ε) with fixed ε>0 in the subexponential range A=o(N): then the exponential factor in (7) exceeds any power of N. More precisely to beat a crude interval prime count O(Δ/log Δ) uniformly it suffices A³/N²≫loglog N. This distinction prevents confusing the geometric integer packing threshold with a comparison to the prime sieve at very short widths. Without the binomial-column determinant divisor F_r, the basic monomial argument would need A³/N²≫log N to permit a diameter greater than r integer spacings. The factorial basis gains that factor r in width.

For example with h=2,B=2, A=N^α, 2/3<α<1, choose H=floor(η A), 0<η<1, and Δ=floor(2^(κ N^(3α−2))) for 0<κ<2(1−η). With g=2 (all odd primes) and all sufficiently large N, conditions (4)–(6) hold. There are at most r=(1+o)N^(1−α) such distinct owners over a window of ≍N^α rows, and at most this many rows with ordinary owners in the interval. Thus a single arbitrary narrow high-coordinate corridor cannot cover more than O(N^(1−2α)) fraction of this window. The center P is not assumed a power of two, a binary anchor, or any rational expression in n. Owner heights A=o(N) are compatible with the known effective-abc upper cap, but this packing bound itself uses no abc input.

Comparison to prior repo work: [shifted-power rational-anchor corridors](shifted-power-actual-square-rational-anchor-corridors.md) require prescribed short rational relations between exponent and prime (or true order), and [high-owner binary leading-word gaps](dyadic-high-owner-binary-leading-word-gap.md) require dyadic/binary location restrictions. The [factorial exponential-width corridors](factorial-actual-exponential-width-corridors.md) concern another source and factorial modulus determinant. Searches for divided differences and cofactor Vandermonde arguments in the dyadic shifted-power files did not reveal this all-center integer scaled-cofactor determinant. The new statement is a multi-owner packing bound, not a pointwise exclusion of one prime in any arbitrary interval.

No theorem here forces actual owners to lie in one such interval or a small family of them. Arbitrary scattered high ordinary singleton owners remain open.
