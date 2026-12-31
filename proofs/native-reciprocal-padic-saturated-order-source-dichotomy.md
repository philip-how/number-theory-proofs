# Exact auxiliary-digit incidence and cyclotomic-degree barriers for a hypothetical squarefree dyadic shift

31 December 2026. This gives two new finite-prefix restrictions on the genuine native (base-two Wieferich) source primes of a hypothetical all/eventually-squarefree positive odd shifted dyadic family. The main distinction from [the pure-primary slice theorem](dyadic-eventual-squarefree-pure-primary-slice.md) is that we compare the **full p-adic digit orbit of each actual exponent block**, forcing sources on a density approaching one of an ordinary prefix, rather than one source in one special pure CRT slice. A separate cyclotomic annihilator avoids taking a giant common period. Both arguments are elementary and use neither rank summability nor ERH/abc. The alternatives do not rule out arbitrary huge-period sources or settle the fixed-shift question.

## 1. Squarefree anchor and the actual source bank

Fix odd c>0 and suppose every sufficiently large positive row N_n=2^n+c is squarefree. Any square contact recurs periodically, so all positive rows are squarefree. Every actual odd contacting prime q is native to base 2 (2^(q−1)≡1 mod q²), since at an ordinary q the tame phase lifts to a recurring square phase. Its contact depth at each row is exactly one.

Fix a positive r and A=N_r. Let p be any odd auxiliary prime, not necessarily an actual contact. Let L be the lcm of the tame orders d_q=ord_q(2) for q|A and ord_p(2), with optional additional fixed factors. Put
  G=2^L,  C=2^r/A,  R(t)=N_(r+Lt)/A=1+C(G^t−1),   t≥0.
All anchor factors recur exactly once, so R(t) is an integer, squarefree, and coprime to A. In particular R(0)=1. It is a p-adic unit: if p|A, the fixed valuation is canceled; otherwise L includes ord_p(2), so p never divides a row on the progression. Write
  a_p=v_p(L), w_p=v_p(2^(p−1)−1), I=1_{p|A}, h=a_p+w_p−I.
Here h≥1 (if I=1, p is a native prime in the anchor, so w_p≥2). By LTE v_p(G−1)=a_p+w_p, hence v_p(R(t)−1)≥h for all integer t≥0.

Every outsider q dividing some R(t) has a unique parameter phase t≡r_q mod e_q with e_q=d_q/gcd(d_q,L)>1. This is the solution class of G^t=b modulo q, b=−c/2^r. The phase is nonzero modulo e_q because R(0)=1. All such q are distinct from auxiliary p.

Let log_p denote the usual convergent p-adic principal-unit logarithm. Put
  f(t)=log_p(R(t)^(p−1)),  z_q=log_p(q^(p−1)) ∈ pZ_p.
The squarefree factorization gives for each actual t
  f(t)=Σ_{q|R(t)} z_q.
For any fixed precision k≥1 call q active if z_q is not 0 modulo p^k, equivalently q^(p−1)≠1 mod p^k. Thus modulo p^k only actual active source primes matter; on every finite prefix this is a finite sum of periodic indicator terms with coefficients z_q.

The exact digit fact used repeatedly is: for integers t,t'≥0 with t≠t',
  v_p(f(t')−f(t))=h+v_p(t'−t).                                  (1)
Indeed
  R(t')/R(t)−1 = C G^t (G^(t'−t)−1)/R(t)
(for t'<t take inverse or use negative unit powers), whose valuation is h+v_p(t'−t) by LTE. This is positive, so log preserves the valuation, and p−1 is a p-unit. Moreover, for H>0 with v_p(H)=v,
  f(t+H)−f(t)≡U_H p^(h+v) mod p^(h+v+1),                       (2)
where U_H is a nonzero residue independent of t. In the ratio formula G^t and R(t)^(-1) are both 1 mod p; the log's higher terms do not affect the first digit. These statements hold regardless of any prime-bank growth or reciprocity convergence.

## 2. Entire-prefix high-source incidence at arbitrary precision

Fix integers v≥0 and m≥1, and set k=h+v+m. For any fixed rank cutoff Y≥2, form the low bank of actual active outsider primes q with
  e_q≤Y and v_p(e_q)≤v.
This is finite: d_q≤L Y, so each such q divides the fixed finite product of 2^j−1 over j≤floor(LY). Let H_Y be the lcm of p^v and all these e_q (empty bank permitted). It has v_p(H_Y)=v exactly.

On any block of p^m actual parameter rows
  t, t+H_Y,...,t+(p^m−1)H_Y,
the set of low prime factors and hence their contribution to f mod p^k is constant. But (1) says the p^m target values f are pairwise distinct mod p^k: differences of their j indices have p-adic valuation <m. Therefore at most one row of any such block can have no active outsider of the complementary high bank
  e_q>Y  OR  v_p(e_q)>v.
Every other row needs an actual high source; otherwise its f-value would be the common low contribution. Group the integer prefix 0≤t≤N into H_Y residue classes and take consecutive blocks of p^m within each. The leftovers cost O(p^m H_Y). We conclude
  #{0≤t≤N : some actual high active q divides R(t)}
      ≥ (1−p^(−m))(N+1)−O(p^m H_Y).                            (3)
In particular, for every fixed Y,v,m the lower natural density of rows carrying such a source is at least 1−p^(−m). This is an entire-prefix pointwise incidence result; it does not follow merely from a positive density of abstract phases. For actual high active primes q appearing by time N, the finite AP count gives the exact necessary consequence
  Σ_q [N/e_q+O(1)] ≥ (1−p^(−m))(N+1)−O(p^m H_Y).              (4)
The sum is over distinct actual q, not hypothetical prime classes. Rank cutoff Y may vary with N if p^m H_Y=o(N), for example if a separate period budget supplies it.

There is also a useful fixed-block rank-spectrum inequality. For each block above only high primes having e_q∤H_Y can alter its low contribution; any active q with e_q|H_Y can be added to the constant even if it lay outside the selected low bank. A prime with step-period s=e_q/gcd(e_q,H_Y)>1 can hit at most 1+floor((p^m−1)/s) rows of that block. Since the f-values are all distinct, at least p^m−1 rows require a nonconstant high-source occurrence. Thus the sum of these exact per-prime block occupancies is at least p^m−1. If there are K distinct nonconstant sources in the block, their binary occurrence patterns can take at most 2^K values and must distinguish all p^m rows, so K≥ceil(m log₂ p). This count includes no constant factors.

## 3. Exact full auxiliary-primary saturation at ordinary auxiliary primes

Now let p be ordinary to base 2. Then I=0 because the anchor contains only native primes, w_p=1, and h=a_p+1. Take m=1, so k=a_p+v+2. If a high active source has v_p(e_q)>v then v_p(d_q)=a_p+v_p(e_q)≥a_p+v+1=k−1. Since d_q divides q−1, q≡1 mod p^(k−1). Activity at precision k forces v_p(q−1)<k, because when q≡1 mod p the p−1 power preserves this valuation. Hence
  v_p(d_q)=v_p(q−1)=a_p+v+1,                                  (5)
and in particular p does not divide the residual index (q−1)/d_q of base 2 at this q. Conversely, every actual outsider in this exact rank/residue class is automatically active at k with high p-primary period. These are genuine native q, not ordinary q.

Define S_(p,v) to be this actual saturated source class in the fixed anchor progression. Define T_(p,v,Y) to consist of other active outsiders with e_q>Y and v_p(e_q)≤v. By (3) with m=1,
  lower density of {t: a source in S_(p,v) or T_(p,v,Y) divides R(t)} ≥1−1/p.
This holds for every v≥0 and Y without any sparsity premise. The S_(p,v) are pairwise disjoint for different v because their exact p-adic rank valuations differ. Thus the alternative is either full-primary native sources at a specific exact depth, or large-period non-Teichmuller sources lacking that depth.

For an example of the resulting conditional restriction, fix v. Suppose the p-active outsiders with v_p(e_q)≤v have summable reciprocal periods, and their distinct actual prefix count is o(N) (or merely has limsup normalized count κ<1−1/p). Choosing Y large then using the AP upper bound in (4) on this low-primary tail leaves lower density at least 1−1/p (respectively ≥1−1/p−κ) of actual rows containing a saturated source from S_(p,v). More precisely apply (3) for fixed Y, subtract N times the reciprocal tail plus its prefix count, then let Y tend to infinity. If the saturated source prefix count is also o(N), this implies
  Σ_{q∈S_(p,v)} 1/e_q ≥ 1−1/p (respectively ≥1−1/p−κ in the limsup variant)
(if the sum is infinite the claim is automatic). This uses no summability of the high-primary bank. For infinitely many v with those hypotheses, the disjoint exact levels give divergent reciprocal-rank mass already in p-fully-saturated native primes. These are conditional consequences of the unconditional density alternative, not premises established for the actual native bank.

For m>1 in §2, a high-primary active source at precision h+v+m must have
  a_p+v+1 ≤ v_p(d_q) ≤ v_p(q−1) < a_p+v+m+1
when p ordinary. Thus its residual p-index exponent is at most m−1. This gives the tradeoff of density ≥1−p^(−m) against the allowable residual p-index window.

## 4. Finite cyclotomic-degree obstruction without a giant lcm

Fix v≥0 and take k=h+v+1 (one digit). In the actual prefix 0≤t≤N, let B_N be the finite set of active outsider primes that occur at some row in that prefix. If some q∈B_N has v_p(e_q)>v, we have the high-primary alternative, with (5) when p ordinary. Otherwise all e_q have p-adic exponent at most v.

Let P(X) be the monic polynomial lcm over Q[X] of X^(p^v)−1 and the polynomials X^(e_q)−1 for all q∈B_N (if empty, just the first). It is an integral product of distinct cyclotomic polynomials. Write
  P(X)=(X^(p^v)−1)Q(X).
Then Q(1) is a p-adic unit: every pure p-power cyclotomic factor of the lcm already divides X^(p^v)−1; all additional cyclotomic factors Φ_j have j>1 not a p-power. Their values at 1 are either 1 or a prime other than p. Let E be the shift operator on sequences in t. The identity (2) with H=p^v shows
  (E^(p^v)−1)f(t)≡U p^(h+v) mod p^k,
constant in t with p∤U. Thus
  P(E) f(t) ≡ Q(1) U p^(h+v) not≡0 mod p^k.                   (6)
On the other hand each actual indicator 1_{t≡r_q mod e_q} is annihilated exactly by E^(e_q)−1 and hence by P(E). On 0≤t≤N, the finite sum of these indicators with coefficients z_q agrees with f(t) mod p^k by actual squarefree factorization; primes not appearing in the prefix contribute zero there. If deg P≤N, applying P(E) at t=0 uses only actual prefix values and would give zero mod p^k, contradicting (6).

Consequently for every actual prefix either the high-primary alternative holds or
  deg P = Σ_{j∈D_N} φ(j) > N,                                  (7)
where D_N is the union of all positive divisors of p^v and of all distinct active source periods e_q. In particular p^v+Σ_{distinct active periods e} e>N. Counting different primes with the same period is unnecessary. This is a rank-weighted finite-prefix pressure, not merely a logarithmic count of color primes. It can be informative even if the lcm of periods is enormous: the annihilator consults its cyclotomic-degree union rather than its numerical exponent lcm.

Neither the large-period incidence (3) nor the degree bound (7) is ruled out for the unrestricted genuine native bank. Very high-period singleton sources can evade them; they are exact local arithmetic constraints toward, not a proof of, an all-good contradiction.