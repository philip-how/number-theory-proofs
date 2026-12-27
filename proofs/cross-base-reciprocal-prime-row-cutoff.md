# Cross-base reciprocal prime-row square cutoff under absence of recurring dyadic squares
AI-assisted partial result, 27 December 2026; internally checked, not externally refereed. This is a supplementary necessary condition for a hypothetical eventually squarefree fixed shift, not a squarefree-infinitude result or a solution of #1102.

## Statement
Let c be a fixed positive integer >1, and suppose all sufficiently large values of 2^n+c are squarefree. Put b=−c. Then no odd prime p not dividing 2c has b in <2 mod p²>, since any such congruence repeats at its finite order infinitely often.

For each sufficiently large odd prime r, every odd p with p² | c^r+2 satisfies p ∤ 2c, p≠r, and
  d_b = r d_2, p=kr+1, d_2 | k,
where d_x=ord_p(x), k is a positive integer, and d_b=ord_p(−c). The native exponents s_x=v_p(x^(p−1)−1) satisfy s_b=1 if and only if s_2=1. More generally if p^h | c^r+2 with h≥2, min(s_b,h)=min(s_2,h). Thus every prime-square owner on these prime reciprocal rows is either ordinary for both bases or Wieferich for both.

Pointwise p−1≥r log_2(p+1); for common Wieferich p, p−1≥2r log_2 p. More generally p−1≥s_2 r log_2 p.

Uniform dyadic count. For R→∞, 1≤K<R/3, and integer S≥1, the number of prime r in [R,2R] with some such p≤rK+1 and s_2≥S is
  ≪ K²/(S log R).
The implicit constant is absolute once R exceeds the fixed exceptions. In particular for every function ω(R)→∞ (with positive cutoff), all but o(R/log R) prime r∈[R,2R] have no odd prime-square owner p≤r R^(1/2)/ω(R)+1. Taking ω comparable to R^ε gives Oε(R^(1−2ε)/log R) exceptional rows through the p≤r^(3/2−ε) cutoff. The result concerns genuine contacts in c^r+2, not an ideal order model.

Under the named checked rational ABC* inequality (Alpöge–Anonymous–Claude, AbcInequalityRationals.lean, independently verified by Sutherland's site), use the precise previously checked consequence
  Δ(k)=log[(2^k−1)/rad(2^k−1)] ≪ k/L(k),
  L(t)=log log(t+e^e),
as in proofs/dyadic-eventual-squarefree-high-order-matching.md §1. For S≥2, the count improves to
  ≪ K²/[(S−1)L(K) log R]
for K tending to infinity (when K small, absorb finite terms and no contacts eventually).
Consequently for each fixed 0<ε<1/2 all but Oε(R/[L(R)^(2ε)log R]) prime reciprocal rows have no *common-Wieferich* square owner up to p≤r R^(1/2)L(R)^(1/2−ε)+1. The ordinary-common case keeps the unconditional cutoff above.

## Proof of exact arithmetic
A prime p|c cannot divide c^r+2 unless p=2. If c is even, for r≥2 c^r+2≡2 mod4, so 2 is never a square owner; if c odd the values are odd. Fermat gives c^r+2≡c+2 mod r, so r itself is excluded once r>c+2. Thus p∤2cr. For odd r, b^r≡2 mod p^h. Let D_x=ord_(p²)(x). Then D_2=D_b/gcd(D_b,r). Since b would belong to <2 mod p²> if gcd(D_b,r)=1, this gcd must equal r, so D_b=rD_2. The tame part of D_x is d_x and the other part is 1 or p. Because r≠p, d_b=r d_2, and both wild components agree. This implies p≡1 mod r, since d_b|p−1. Let k=(p−1)/r. Then d_2|k. Raising b^r=2 mod p^h to k gives
  b^(p−1) ≡ 2^k (mod p^h).
As k|p−1, LTE identifies v_p(2^k−1)=s_2. This proves min-depth equality. For h=2, s_b=1 iff s_2=1, including actual p-adic quotient identity
  Q_p(b) ≡ (2^k−1)/p ≡ −k Q_p(2) (mod p),
since 2^(p−1)=(2^k)^r and r≡−1/k mod p. If s_2≥2 this identity is simply zero on both sides. The unsigned c has the same Fermat quotient modulo p as b.

In all cases p^(s_2)|2^k−1, so 2^k≥p^(s_2)+1. Hence k≥log_2(p^(s_2)+1)>s_2 log_2 p; multiply k by r to obtain pointwise claims.

## Proof of count
Fix R,K as stated. Every candidate prime p divides the integer product Π_(1≤k≤floor K)(2^k−1) and contributes at least S log p to its logarithmic size. This log size is at most (log2) K(K+1)/2. Since p≡1 mod r it is >R. Also p≤2RK+1<R²+1 for sufficiently large R and K<R/3. Thus p−1 has at most one prime divisor r∈[R,2R]. Each candidate label p accounts for at most one prime r, even if several candidates occur on a row. The count follows. For all cutoffs claimed, K may be replaced by its ceiling; this affects no asymptotic. Dyadic estimates sum over intervals if one wants a prefix version; density-one is relative to prime r by PNT.

Under the named ABC* consequence, count using each p's radical-deficit contribution in its k factor. Each contributes at least (S−1)log R, and Σ_(k≤K) Δ(k) ≪ K²/L(K), by splitting at sqrt K and using monotonicity of L for the upper half. The same rank-label uniqueness applies. For K=R^(1/2)L(R)^(1/2−ε), L(K)∼L(R), so the exceptional count is as stated.

## Overlap audit
Prior proofs/cross-base-reciprocal-squarefree-obstruction.md §§1–5 indeed implies all inverse rows 2^j c+1 are squarefree with every odd factor W_2 and ordinary to c. It supplies infinitely many distinct reciprocal p with this mixed pair of statuses, and proves their square phase must be m≡0 mod p. This already excludes mixed-status owners on prime reciprocal rows outside fixed primes c+2. The current additional observation is exact order quotient r for the remaining same-status owners, translating actual prime square divisibility into the small-k Mersenne product inventory and the R^(3/2) conditional cutoff. The same-status split is therefore consistent with the prior theorem and not a new exclusion of its mixed-status bank.
Prior proofs/reciprocal-shifted-power-shared-owner-rank-restrictions.md concerns common owners of reciprocal families, not this no-owner first-family hypothesis. Prior proofs/reciprocal-shifted-power-large-prime-matching.md treats ordinary prime factors of arbitrary valuation without the eventual-good hypothesis. Neither includes this exact conditional rank quotient and count in its main theorem.
It does not force absence of p beyond R^(3/2), nor prove the original b=c shifted family has recurring squares.

## Stronger ordinary-factor classification
The unconditional count actually applies to every odd prime factor p of c^r+2 having r | d_b, whether or not p² divides the value: the tame identity b^r=2 implies d_b=r d_2, hence p=kr+1, d_2|k, and the same Mersenne product argument applies.

If instead r ∤ d_b, then d_b=d_2 and b belongs to <2 mod p>. Such a p cannot be ordinary for 2; otherwise ord_(p²)(2)=p d_2, the subgroup modulo p² is the full inverse image of <2 mod p>, and the actual b lifts, contradicting the hypothetical eventual-good family. Nor can p be Wieferich for b as well as for 2: the roots of X^(p−1)−1 modulo p² lift uniquely from their residues, so if b≡2^j mod p, both units would have identical Teichmüller lifts b≡2^j mod p², again a contradiction. Thus p is W_2 and ordinary for b; and its actual valuation in b^r−2 is precisely one (raising to p−1, if the valuation were at least two then r Q_p(b)=Q_p(2)=0 would contradict r≠p and ordinary b).

Consequently outside the same exceptional O(K²/log R) prime rows, EVERY odd prime factor p≤rK+1 of c^r+2 has d_b=d_2, W_2 status and ordinary-c status, and exact valuation one. This is stronger than square exclusion and independent of ABC. It says nothing about whether any such low factor exists on every row. The strengthened native-depth counts also apply when an ordinary factor is considered with r | d_b and native s_2≥S, since their proof only used the tame identity and LTE.

## A direct reciprocal row's exact-one mass in a fixed prime class (odd c)
Assume c>1 odd in addition to the same hypothetical eventual-good original shift. Choose any odd prime p0|c+2. Then b=−c≡2 mod p0. Since membership of b modulo p0² is forbidden, p0 is W_2 and ordinary for b by the tame-membership argument above. In particular d0=ord_(p0)(2)>2: order 1 is impossible for 2, and order 2 would imply p0=3, an ordinary base-two prime.

For every odd prime r≡−1 mod d0 large enough, p0∤c^r+2: b^r≡2^(−1) mod p0, which cannot equal 2 because d0>2. Let A_r be the product of all odd prime factors of c^r+2 with r∤d_b. Each such factor is W_2, ordinary for c, and of valuation exactly one. Every remaining prime factor is 1 mod r by r|d_b|(p−1). The row is odd, so Fermat and factorization give
  A_r ≡ c^r+2 ≡ c+2 (mod r).
Since p0 divides c+2 but not A_r, equality is impossible. Thus A_r≥r+c+2 whenever r>c+2, giving log A_r≥log r. Dirichlet supplies infinitely many prime rows in this reduced class, and PNT in fixed progressions a positive relative density. This is a direct actual reciprocal-row lower bound for exact-one mixed-status factor mass on every prime in the class, complementary to the high-rank square cutoff. The earlier inverse-row congruence argument in proofs/cross-base-reciprocal-squarefree-obstruction.md §5 gives related reciprocal banks but not this direct factorization A_r; neither excludes extra same-status square owners at high p.
