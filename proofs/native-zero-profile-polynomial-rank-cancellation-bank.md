# Native zero-profile forces a polynomially large actual primitive cancellation bank
2 Jan 2027. Genuine consequence of the previously checked [full-order zero-branch law](fermat-full-order-wild-zero-rigidity.md), using a named known distribution theorem for vanishing Fermat quotients. Applies at ALL native owner heights, even exponential in N. It is a zero-profile restriction, not a contradiction of that profile or an unrestricted squareowner exclusion.

## Statement
Let p be an actual base-two Wieferich prime (p odd), N=ord_p2→∞ and p²|2^N−1. Assume its full lower wild spectrum zero at first depth, equivalently L_p(2^z−1)=0 mod p for every 1≤z<N, where L_p is normalized p-adic principal-unit logarithm ignoring p-factor (equals −q_p on units). Fix 0<η<1 and Y=p^η.
For all sufficiently large p, all but o_η(Y/log Y) rational primes ℓ∈[Y/2,Y] have:
* L_p(ℓ)≠0,
* d=ord_ℓ2 not divisible by N,
* every rational prime dividing Φ_d(2) has exact multiplicative order d (no nonprimitive cyclotomic factors),
* there exists a second rational prime q≠ℓ dividing the SAME Φ_d(2) with ord_q2=d and L_p(q)≠0.
Moreover for some absolute small c>0, at least ≫_η Y/logY such ℓ have d≥c√Y, and they occupy ≫_η√Y/loglog(3Y) DISTINCT ranks d not divisible by N, with a pair of distinct actual primitive nonzero sources in each (pairs disjoint across ranks).
This is a polynomial-in-p bank of forced *cancellations*: each marked prime-power contribution is a nonzero L_p value but total E_d=L_p(Φ_d(2))=0. Unlike earlier logarithmic-count lower source bank at p≤N^{3−δ}, no upper height condition on the actual p. Most obtained ranks may exceed N; does not claim they all occur in original lower rows. For p^η≤N the whole bank lies at ranks<N.

## 1. Nonzero colors and exclusion of N-multiple ranks
Primary I.E. Shparlinski, On vanishing Fermat quotients and a bound of the Ihara sum, Kodai Math. J. 36(2013)99–108, Thm8 ([PDF](https://www.jstage.jst.go.jp/article/kodaimath/36/1/36_99/_pdf/-char/en)) states: for fixed a>463/252, u=log p/log Y≥1, number of primes ℓ≤Y with q_p(ℓ)=0 is ≪ uY p^(−1/ceil(a u)). Taking u=1/η fixed gives o_η(Y/logY). Thus by PNT all but o(Y/logY) primes in [Y/2,Y] have nonzero L_p.
If N|ord_ℓ2 then ℓ≡1 modN. For N≤√Y, Brun–Titchmarsh gives ≪Y/(φ(N)logY)=o(Y/logY) (N→∞); for N>√Y the trivial count ≤Y/N+1=O(√Y) suffices. Thus discard this rare set. Also p>Y excludes p itself.

## 2. Remove all ranks with nonprimitive cyclotomic factors
Standard cyclotomic divisibility for odd q: q|Φ_d(2) iff d=ord_q2 or d=ord_q2·q^a (a≥1); in latter case q appears once and gcd(ord_q2,q)=1. This follows directly by LTE and Möbius inversion. Since Φ_d(2) odd, no 2 exception. Define
 T={ord_q2·q^a : q odd prime, a≥1}.
We prove that all but o(Y/logY) primes ℓ∈[Y/2,Y] with d=ord_ℓ2 have d∉T.

Two summability estimates. Put r_q=ord_q2≥log_2(q+1) by q|2^{r_q}−1. Then
 Σ_{d∈T} 1/φ(d)
 ≤ Σ_q 1/φ(r_q) Σ_{a≥1} 1/φ(q^a)
 = Σ_q q/[(q−1)² φ(r_q)] <∞.
Indeed φ(t)≫t/loglog(3t), and monotonicity of loglog(3t)/t for large t gives 1/φ(r_q)≪logloglog(10q)/log q; the resulting prime sum converges by partial summation/PNT (e.g. dyadic intervals).
Also
 Σ_{d∈T,d>Z}1/d ≪ 1/log² Z + o(1/log² Z)  (Z→∞).
For q<Z^{1/3}, the geometric sum over a with r_q q^a>Z is at most (1−1/q)^−1/Z≤2/Z, yielding O(Z^{-2/3}). For q≥Z^{1/3} sum all a, ≤2/(q r_q). On dyadic q∈[Q,2Q], the primes with r_q≤(log q)² have cardinal O((log Q)^3), by divisibility of ∏_{r≤(log 2Q)²}(2^r−1), logarithm O(log^4 Q), and log q≥log Q; their reciprocal contributions over Q≥Z^1/3 are negligible O(Z^{-1/3} polylog Z). Remaining q have r_q>(log q)², and Σ_{q≥Z^1/3}1/(q log² q)≪1/log² Z by prime partial summation. This proves second estimate.

To apply, first choose a fixed small c>0 and discard ℓ with d<c√Y. Their number is at most
 log ∏_{j<c√Y}(2^j−1) / log(Y/2) ≪ c² Y/logY,
which can be made <1/10 of total primes in interval; this discards a positive small fraction, not o. But we also want all but o for the main primitive-only claim independently of this cutoff. For that purpose instead first take d<Y^{1/3}, whose discarded count is O(Y^{2/3}/logY)=o(Y/logY).
For Y^{1/3}≤d≤Y^{3/4}, d∈T, ℓ≡1 mod d. Brun–Titchmarsh in interval ≤Y gives ≪Y/(φ(d)logY) candidates per d. Summing and using convergent φ-tail yields o(Y/logY). For d>Y^{3/4}, the trivial ≤Y/d integer candidates (ℓ≤Y, ℓ≡1 mod d implies positive quotient) yields O(Y/log²Y)=o(Y/logY) by reciprocal tail. Thus all but o have d∉T, as asserted.

## 3. Forced actual pair cancellation at each genuine rank
For each of the remaining ℓ, d=ord_ℓ2≤ℓ−1≤Y<N? This inequality with N is NOT assumed. Since N∤d, the full-order zero-branch all-rank law states E_d=L_p(Φ_d(2))≡0 mod p even when d≥N. It follows by Möbius inversion from L_p(2^z−1)=0 for every z not multiple N, because actual powers reduce modulo p² and the L-p profile repeats at order N away from singular residue.
As d∉T every prime q dividing Φ_d(2) has ord_q2=d. In particular p does not divide this value (its only possible cyclotomic ranks are N p^a; excluded by N∤d). The exponent h_ℓ=v_ℓ(Φ_d(2)) is positive and <p: Φ_d(2) divides 2^d−1<2^Y, so h_ℓ≤Y log2/logℓ<p. Therefore h_ℓ L_p(ℓ)≠0 in F_p. The weighted sum of all q contributions zero forces at least one OTHER prime q≠ℓ with nonzero L_p(q). This is exact genuine same-order companion, not a new repeated owner.
For distinct d such pairs are disjoint because each prime has unique multiplicative order.

## 4. Many distinct ranks
Use the earlier c√Y cutoff (small c absolute) leaving ≫Y/logY remaining ℓ. For d∈[c√Y,Y^{3/4}], BT bounds number of ℓ at this rank by O(Y/(φ(d)logY))≪√Y loglog(3Y)/logY, since φ(d)≫d/loglog(3d). For d>Y^{3/4}, trivial ≤Y/d≤Y^{1/4}, smaller than this upper bound for large Y. Thus the ≫Y/logY marked primes occupy ≫√Y/loglog(3Y) distinct ranks. If desired choose Y=p^{1−ε} for any fixed ε>0, yielding ≫_ε p^{1/2−ε/2}/loglog p distinct rank pairs. For lower ranks choose Y≤N (then all d<N); if N polynomial in p use Y=N or N/2 via Shparlinski with u bounded (or take fixed η based on the polynomial corridor).

## 5. Scope
This exposes a large hidden cancellation bank at an actual zero spectrum even when p exponentially high in N. It supersedes any inference that if all lower cyclotomic values have zero color then their primes individually have zero color (false in general). The theorem proves actual many same-rank nonzero companion primes using known distribution over small rational bases; it does not show that those cancellations are impossible or that any companion is itself ordinary or repeated at its own rank. It does not solve fixed-shift squarefree infinitude.

## 6. Higher polynomial rank exponent via positive-density large orders

A stronger distinct-rank count follows from the primary P. Kurlberg and C. Pomerance, On the periods of the linear congruential and power generators, Acta Arith.119(2005),149–169, Lemma20 ([primary PDF](https://www.impan.pl/shop/en/publication/transaction/download/product/82225)), proved there using Baker–Harman. For any fixed integer base e≥2, a positive proportion of primes ℓ have ord_ℓ(e)>ℓ^0.677; in fact their Theorem21 proof obtains some positive improvement, but use stated exponent0.677. In the lower asymptotic density statement take e=2. Choose fixed small κ>0 so that the positive-proportion lower bound up to Y still leaves ≫Y/logY such primes in [κY,Y] (discard at most π(κY)). All o(Y/logY) discards from §§1–3 hold on that enlarged constant-fraction interval with constants depending κ (replace log(Y/2) by log(κY) in product counts). Thus ≫_η Y/logY genuine marked ℓ with d≫Y^0.677 and the required second exact primitive rank source q≠ℓ, which automatically also has q≥d+1≫Y^0.677.

For d≤Y^0.8 but d≫Y^0.677, BT gives at most O(Y^0.323 loglogY/logY) ℓ per rank, and above Y^0.8 the trivial bound Y^0.2 suffices. Hence the cancellation bank has ≫_η Y^0.677/loglogY distinct exact ranks, each supporting two distinct actual nonzero-color primes >cY^0.677. In terms of p choose η arbitrarily close to1 to obtain ≫_ε p^(0.677−ε) such rank pairs (for fixed small ε>0, absorb loglog into exponent with η adjusted). This remains all-height under the zero profile. Named density result of Kurlberg–Pomerance is an additional known input, not proved here. All this says nothing about an upper bound or rarity of these ranks' repeated owners; the actual zero aggregate still may coexist with cancellation.

## 7. Entirely elementary color input and genuinely distinct values

Even the named Shparlinski input is unnecessary for the qualitative fixed-η conclusions of §§1–4, and a simple uniform bound gives more color information. Put (s=lfloor2/ηfloorge2). For any fixed color λ in F_p, let M be the number of primes ℓ≤Y with (L_p(ℓ)=λ). Consider products of s of these primes with repetition. By unique factorization there are ≥ M^s/s! distinct positive integers among them, all ≤Y^s≤p², all p-units, with color sλ. They are distinct modulo p² and lie in a single principal-log fiber of cardinal p−1 modulo p². Hence
[
 M ≤ (s!(p−1))^{1/s}.
]
For fixed η<1, s>1/η so this is polynomially smaller than Y/logY. In particular the zero-color input used in §1 holds purely by unique factorization and the cardinality of a principal-log fiber. More generally *any* set of o(Y/(p^{1/s}logY)) forbidden colors can be removed from the marked primes at negligible cost, uniformly even when the set depends on the actual p.

The retained ≫Y/logY small prime sources in §4 (and separately in §6) therefore span ≫_η Y/(p^{1/s}logY) distinct nonzero individual colors. Taking η close to 1 and s=2 gives ≫_ε p^{1/2−ε} such colors across the actual bank. Within every retained rank there are in fact at least two *different* nonzero individual colors: otherwise let all nonzero colors equal λ≠0 and write (H=Σ_{q:L_p(q)=λ}v_q(Φ_d(2))). This is positive and at most Σ_q v_q(Φ_d(2))≤ d log2/log3<p since d≤Y<p. Then the signature equals Hλ≠0 modulo p, contrary to zero. The companion prime can thus be chosen with color distinct from the marked prime's color. This conclusion uses d≤Y, not any bound on the companion prime itself. The zero aggregate cannot be modeled as a one-color component even among its genuinely primitive sources. As before, no contradiction with the actual native owner follows.
