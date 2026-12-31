# Almost logarithmically many compatible ordinary exact-depth owners on a single shifted dyadic row

This substantially strengthens the logarithmic-logarithmic common-row multiplicity bound in [Uniform polylogarithmic ordinary square-contact bounds](dyadic-uniform-polylog-ordinary-square-recurrence.md), §5, and its radical-height refinements. Analytic input is only that earlier ordinary-contact block theorem, which uses the named Ogarko arXiv:2612.36233v2 compact Wieferich inequality and Dedekind ERH, not an independent proof of those inputs. The new compatibility lemma is elementary and unconditional for arbitrary residue classes with distinct bounded moduli in the indicated dense regime. This result produces highly nonsquarefree rows; it does not prove existence of infinitely many wholly squarefree rows.

## 1. Statements

There is an absolute c>0 such that, for every fixed λ>0 and all sufficiently large X (threshold depending on λ), any collection of at least λX/log X distinct positive moduli d≤X, equipped with arbitrary residues a_d mod d, contains at least
  floor(exp(c log X/(loglog X)^2))
moduli whose prescribed congruences are jointly compatible. No bound on the residues or arithmetic structure of the original collection is assumed.

Consequently fix any nonzero signed integer b and P=1+log rad(|b|). Use the ordinary tame-contact block theorem with bounded index i_p=(p−1)/ord_p(2)≤J, for an absolute J. For every X≥C P² (enlarge the absolute C) there is a subset of at least
  floor(exp(c' log X/(loglog X)^2))
distinct actual ordinary contact primes p∈[X/12,X] such that all these primes can simultaneously occur in one actual row 2^n−b at any individually prescribed finite exact depths k_p≥2. The exact depths may be assigned arbitrarily after choosing the prime subset. Every such simultaneous pattern recurs at arbitrarily large exponents.

More quantitatively, for any M≥1 and exact depths k_1,...,k_M∈[2,H], there exist M distinct ordinary contact primes and a positive actual exponent n for which all these exact-depth conditions hold, with
  log n ≪ (H+1) M [log(2P)+log(2M)(loglog(3M))²].
The implied constant is absolute; harmless enlargement deals with small M and logs. If a positive signed row 2^n−b>0 rather than merely nonzero is required, one can instead choose the next recurring representative above log₂|b|, at the corresponding additive period cost.

In particular, for each fixed signed nonzero b and fixed H≥2, for every sufficiently large N there is a nonzero actual row of positive exponent n≤N with at least
  c_H log N / [loglog N (logloglog N)²]
distinct ordinary prime owners of exact depth H. This is close to logarithmic in the row exponent upper bound; it replaces the earlier c loglog N bound. No claim is made about optimality. The stronger uniform expression in the preceding display controls the dependence on the target radical.

## 2. Elementary dense-modulus compatibility lemma

Let S₀ be the number of the supplied distinct moduli (λX/log X lower bound). We first discard many-factor and very smooth moduli. Put L=loglog X, K=ceil(10L), and
  Y=exp(log X/(100L)).
The identity 2^ω(n)=Σ_(d|n) μ²(d) gives Σ_(n≤X)2^ω(n)≤X(1+log X). Thus integers n≤X with ω(n)>K number O(X log X/2^K)=o(X/log X), by the chosen K. This bound is independent of the residues.

Also the number Ψ(X,Y) of positive integers ≤X with no prime factor >Y is o(X/log X). For a direct proof put δ=1/log Y, s=1−δ≥3/4 for sufficiently large X. Rankin's estimate gives
  Ψ(X,Y)≤X^s ∏_(p≤Y)(1−p^(−s))^(−1).
The logarithm of the product is at most Σ p^(−s)+O(Σ p^(−2s))≤e Σ_(p≤Y)1/p+O(1)≤e loglog Y+O(1), by the usual prime harmonic sum estimate. The O(1) is absolute since s≥3/4; the quadratic tail is bounded by Σ n^(−3/2). Also X^s=X exp(−100L). Hence Ψ(X,Y)≪X(log X)^(e−100), as claimed. In particular modulus 1 is discarded. After both deletions, the remaining S≥λX/(2log X) distinct moduli all have at most K distinct prime factors and each has a prime factor >Y.

Let M=floor(exp(c log X/L²)), with fixed c=10^(−4), say. Assume for contradiction that no M of the retained congruences are jointly compatible. Let L₀=ceil(log X/log 2) and B=M K L₀. Construct a descending sequence of nonempty subfamilies as follows. At stage r, Q_r is a product of exact prime powers common to all retained moduli; every d in the stage has Q_r|d and gcd(Q_r,d/Q_r)=1; the prescribed residues all agree modulo Q_r. Let S_r be the stage's size. Start with Q₀=1, S₀'=S after deletions. Our invariant is
  Q_r S_r≥ S/B^r.
Every residual d/Q_r has nonempty support, provided all chosen prime powers so far are ≤Y: otherwise d=Q_r would itself be Y-smooth, which was discarded.

If M residual prime supports are pairwise disjoint, the corresponding residual moduli are pairwise coprime and also coprime to Q_r. Since all their residues agree modulo Q_r, CRT gives M jointly compatible original congruences, contradiction. Hence a maximal collection of pairwise disjoint residual supports has at most M−1 members. Their union contains ≤MK primes and hits every residual support by maximality. Some prime ℓ in that union therefore divides at least S_r/(MK) of the residual moduli. Pigeonhole further by the exact positive exponent e=v_ℓ(d/Q_r), with e≤L₀; some exponent e is shared by at least S_r/B residual moduli. The distinct original moduli in this pre-residue subfamily are all multiples of Q_rℓ^e and at most X. Therefore
  S_r/B ≤ X/(Q_r ℓ^e), and consequently ℓ^e ≤ B X/(Q_r S_r) ≤ B^(r+1) X/S.
Choose the most frequent residue of a_d modulo ℓ^e inside that subfamily, retaining at least S_r/(Bℓ^e) congruences. Set Q_(r+1)=Q_rℓ^e. Because ℓ was in residual supports, it is coprime to Q_r; exact valuation selection guarantees gcd(Q_(r+1),d/Q_(r+1))=1 in the new stage. The common residue is maintained by CRT. The claimed invariant follows immediately, and the new subfamily is nonempty. Integer rounding poses no problem: a most-frequent group among finite nonempty possibilities has size at least their average.

For every r<K and all sufficiently large X the preceding prime-power bound is at most Y. Indeed
  log(B^K X/S) ≤ K log M + K log K + K log L₀ + log(2log X/λ)
               ≤ (10c+o(1)) log X/L
               < (1/100) log X/L = log Y.
Here K=(10+o(1))L, log M≤c log X/L², log K+log L₀=O(L), and λ is fixed. This proves inductively that every extracted prime power is ≤Y. At each step a new distinct prime has been removed from all remaining residual supports. After at most K iterations any surviving original d with ω(d)≤K must equal the product Q_r of the extracted exact powers, so would be Y-smooth. That is impossible. The assumption of no compatible M is thus false.

This argument is a variable-overlap version of the descending-core strategy used for genuinely disjoint systems of arithmetic progressions (e.g. de la Bretèche, Ford and Vandehey, *On non-intersecting arithmetic progressions*, Acta Arith. 157 (2013), §4, https://www.ford126.web.illinois.edu/wwwpapers/NAP.pdf). No bound or conjecture about disjoint systems or sunflowers is needed: the maximal disjoint residual-support collection and the elementary smooth-number count suffice in the dense-modulus regime.

## 3. Actual ordinary tame bank and wild-coordinate compatibility

By the cited block theorem and radical refinement, for all X≥C P² the interval [X/11−O(1),X] contains ≫X/log X distinct ordinary primes p∤2b that are actual tame contacts and satisfy i_p=(p−1)/d_p≤J. Thus for each such p there is one prescribed actual exponent phase a_p mod d_p with 2^n≡b mod p. For any fixed modulus d, at most J primes p can have d_p=d, since p=i_p d+1 and 1≤i_p≤J. Retain one prime per distinct modulus, still ≫X/log X moduli ≤X with constants absolute. Section 2 gives a jointly tame-compatible subset of size at least exp(c log X/L²) up to rounding.

To lift the tame-compatible family to arbitrary exact depths, eliminate conflicts between distinct primes' wild coordinates. Put an edge between p<q if p|d_q. Since p≥X/12 and q≤X, such an edge implies q−1=t p with positive integer t≤12, so each p has at most 12 larger neighbors; each q has at most 12 smaller neighbors by the same formula. The maximum degree is ≤24 independently of X. A greedy independent set has at least 1/25 of the vertices. The resulting family remains jointly tame-compatible. By decreasing c to c' if needed, it contains at least floor(exp(c' log X/L²)) primes for all sufficiently large X.

For any selected finite subfamily, put D=lcm(d_p). Joint tame compatibility gives a residue a mod D. Each selected p is ordinary, so ord_(p^j)(2)=d_p p^(j−1). For desired exact depth k_p≥2, the unique tame phase modulo d_p extends to a residue modulo d_p p^(k_p−1) giving depth at least k_p; of its p extensions modulo d_p p^k_p, exactly one gives depth >k_p. Choose a different extension. Equivalently this prescribes a residue modulo p^k_p compatible with the fixed tame phase modulo d_p. The independent set guarantees p∤D for each selected p (also p∤d_p itself). All these wild prime powers are pairwise coprime and coprime to D. CRT therefore gives one concrete recurring exponent progression modulo
  T=D ∏_p p^k_p ≤ ∏_p (d_p p^k_p) ≤ X^((H+1)M)
for M chosen primes with max depth H. Choose a positive representative n≤2T to avoid any zero row (at exact finite depth zero is already impossible). All desired valuations hold exactly for every exponent in this progression. In particular they recur arbitrarily late. The prime subset works for every individually prescribed finite depth, not merely identical depths.

## 4. Inverting the compatibility size to an exponent bound

There is absolute C₁ such that for every M≥1, taking
  X=max(C P², exp(C₁ log(2M)(loglog(3M))²))
with C and C₁ sufficiently large ensures the independent-family bound in §3 is at least M. Indeed for large M, log X≥C₁ log M (loglog M)² and loglog X=(1+o(1))loglog M when the second term governs; the function log X/(loglog X)² is eventually increasing. For small M constants may be enlarged. The first term is the radical-height ordinary-bank threshold (also enlarge it to cover the absolute dense-modulus threshold; the bank coefficient λ is absolute). This choice satisfies
  log X≪log(2P)+log(2M)(loglog(3M))².
The period bound in §3 gives the asserted uniform log n estimate with absolute constant multiplied by H+1.

For fixed b,H and sufficiently large N, set M=floor(c_H log N/[loglog N (logloglog N)²]). Then log M≤loglog N and loglog M≤logloglog N, while log(2P) is fixed. Taking c_H small enough makes the uniform log n bound at most log N, so some actual positive exponent n≤N has the M prescribed distinct exact-depth-H owners. This remains valid if we also require the signed row to be positive for large N, by taking a representative sufficiently far along the same recurrence; any fixed lower exponent bound is absorbed by enlarging the absolute constant or reducing c_H. This is a frequency/existence theorem for rows with many bad prime-power contacts, not a squarefree-infinitude result.

## 5. Prime-specific improvement: remove one iterated-log factor

For actual bounded-index prime banks, the general dense-integer-modulus lemma's smoothness deletion can be strengthened by an elementary estimate for p−1. This produces the sharper bound
  log n ≪ (H+1) M [log(2P)+log(2M)loglog(3M)],
and for fixed b,H, a row n≤N with ≫_H log N/[loglog N·logloglog N] distinct ordinary exact-depth-H owners. The general abstract lemma in §2 retains its original stated bound; the improvement here specifically uses p−1.

Let λ₀>0 be the absolute lower bank count coefficient, so that there are at least λ₀X/log X actual bounded-index ordinary contact primes in [X/12,X]. Take a fixed small absolute ε∈(0,1/4) and Y=X^ε. We claim that the number of primes in this interval with Y-smooth p−1 is at most Cε X/log X+o(X/log X), where C is absolute (for each fixed ε the o term tends to zero). To prove this, sum the logarithm of the Y-smooth part of p−1 over all primes p≤X. This nonnegative sum is
  V=Σ_(ℓ≤Y prime) Σ_(k≥1, ℓ^k≤X) (log ℓ) · #{p≤X : p≡1 mod ℓ^k}.
For ℓ^k≤√X the ordinary Brun–Titchmarsh bound gives the count ≪X/[φ(ℓ^k)log X], with an absolute implied constant because log(X/ℓ^k)≥(log X)/2. Use Σ_(k≥1)1/φ(ℓ^k)=ℓ/(ℓ−1)^2≪1/ℓ and Σ_(ℓ≤Y)(log ℓ)/ℓ≪1+log Y. This portion of V is ≪X(1+log Y)/log X≪εX+X/log X. For ℓ^k>√X use the elementary bound X/ℓ^k+1. For each ℓ the X/ℓ^k terms form a geometric tail ≤2√X; the number of possible powers is ≤log X/log ℓ. Multiplying by log ℓ and summing over ℓ≤Y bounds this portion by O(Y√X log Y +Y log X)=o(X), since ε<1/4. Thus V≤C'ε X+o(X) for an absolute C'. Each Y-smooth p−1 in the specified interval contributes log(p−1)=(1+o(1))log X to V, which proves the claim after enlarging C.

For large X the fixed bound J on i_p is <Y. If an actual d_p is Y-smooth, then its p−1=i_p d_p is Y-smooth as well. Choose ε sufficiently small absolutely that Cε<λ₀/4. Deleting all such primes loses <half the bank for sufficiently large X. Retain one prime per distinct modulus as before (loss factor ≤J) and discard d_p with ω(d_p)>K=ceil(10 loglog X), whose distinct integer count is o(X/log X) exactly as in §2. We now have ≫X/log X distinct tame moduli each with a prime factor >X^ε and at most K distinct primes.

Repeat the exact descending-core induction from §2 with this stronger Y and with M=floor(exp(c₁ log X/loglog X)), where c₁=ε/100, say. The sole change is in the final controlling exponent:
  log(B^K X/S) ≤ (10c₁+o(1)) log X < ε log X = log Y.
Everything else (the maximal disjoint collection ≤M−1, its union of ≤MK primes, the exact valuation and phase selections, invariant Q_r S_r≥S/B^r, and final smooth residual contradiction in at most K stages) is unchanged. Thus the same-block prime bank contains at least exp(c₁ log X/loglog X) jointly tame-compatible congruences up to integer rounding. Cross-edge deletion in §3 only costs the fixed factor 25 and the exact-depth CRT is identical.

To get M distinct owners choose X=max(CP²,exp(C₁ log(2M)loglog(3M))) with sufficiently large absolute constants. The function log X/loglog X is eventually increasing, and when the second term dominates it is at least a sufficiently large constant times log M. Hence the new compatible-family bound, after bounded cross-edge deletion, ensures at least M owners. The period ≤X^((H+1)M) gives the sharper uniform log n bound stated above. For fixed b,H take M=floor(c_H log N/[loglog N·logloglog N]) and apply the same inversion of §4. This yields the claimed new quantitative result from the same named analytic inputs (plus standard Brun–Titchmarsh), without relying on any delicate asymptotic or separate theorem about smooth shifted primes.
