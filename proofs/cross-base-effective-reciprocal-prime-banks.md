# Polynomial-height directed reciprocal banks when the original unbounded-contact set is finite

*AI-assisted proof note. Unconditional extensions of the [reciprocal contact theorem](cross-base-unbounded-prime-depth-reciprocity.md) and the [lossless reciprocal bank](cross-base-lossless-logarithmic-reciprocal-bank.md), with no computational or analytic conjectures.* Fix a,b≥2, ε∈{−1,+1}, A=ab+ε, and let U,W be the sets of odd primes p∤ab at which a^n+εb, respectively b^m+εa, have unbounded p-adic contact depths. Suppose U finite, u=|U|. For p∤ab write d_a(p)=ord_p(a), s_a(p)=v_p(a^{d_a(p)}−1) and analogously for b. Put B=A∏_{p∈U}p^{s_a(p)}. For each fixed M≥1 there exist M distinct primes p∈W\U with s_a(p)>s_b(p), all p≤B^{C_{a,u,M}}. The constant is independent of b and all individual U ranks/depths; it depends only on a,u,M. Each such prime supports arbitrary exact reciprocal depths h≥s_b(p) at some positive exponent m≤p^{h+1}. In particular an actual recurring square contact occurs at m≤p². This includes U empty and strengthens the effective bank to arbitrary finite U, not merely to a finite list of low heights. It does not prove original-family recurrence or squarefree infinitude.

## 1. Inverse row and uniform avoidance

Let F_r=b a^r+ε, with r an odd prime. Every odd prime factor p satisfies a^(−r)≡−εb mod p, and p∤ab. If p∉U then s_a>s_b and v_p(F_r)=s_b by the cyclic order-lifting comparison (otherwise original tame contact would lift to every depth). If moreover r∤d_a(p), invert −r modulo d_a, choosing an odd inverse m (automatic if d_a even; add d_a if odd). Then b^m≡−εa mod p, and s_a>s_b gives reciprocal unbounded contact, hence p∈W. Thus every odd factor outside U∪W is congruent to 1 mod r. Writing C_r=2^{v₂(F_r)} and V_r for the full U∪W-supported odd factor (with exact valuations), we have
  C_r V_r≡F_r≡A mod r.

There is an allowed set of prime r in (R/2,R] with uniform logarithmic mass ≥cR for all R≥R₀ (absolute c,R₀), on which C_r is constant C≤2A and no actual U∪W-supported product can equal A, even if arbitrary subsets of odd prime factors are used at their true valuations (or smaller valuations). Proof follows. When ab odd put t=v₂(A), D=v₂(a²−1)≥3.
- If t>D, use r≡3 mod4: LTE gives v₂(F_r−A)=D, so C=2^D differs from 2^t.
- If t=D, F₃,F₇ have valuations ≥D+1 and their difference has valuation D+1, so one has exact valuation D+1. Its class r≡3 or7 mod8 fixes that valuation, differing from t. Thus C=2^{D+1}≤2A.
- Otherwise (ab even, or t<D), C is constant equal to the even part of A for all odd prime r. If some odd p₀|A has d_a(p₀)>2, allow r≠1 mod d_a(p₀); this removes p₀ entirely from F_r. If all odd p|A have d_a≤2 and some odd p₀|A has v_p₀(A)>s_a(p₀), allow r≠1 mod p₀. Since d_a≤2 and r odd, LTE gives v_p₀(F_r−A)=s_a(p₀)+v_p₀(r−1)=s_a(p₀), and the valuation of F_r equals this, strictly less than v_p₀(A). In either case all possible supported products multiplied by C fail the required p₀ valuation. If neither p₀ exists, each odd p|A has v_p(A)≤s_a and d_a≤2, hence A|a²−1 (including its even part). Since ab≡−ε mod A this implies b≡−εa mod A. In plus case A>a+b, impossible; in minus case A>|a−b| implies a=b. Then all odd p∤a belong to U, contradicting finite U. This exhausts the cases.

For fixed mod4/8 the allowed prime logarithmic mass follows by PNT in fixed classes. For the other cases it suffices uniformly for any d≥3 to exclude r≡1 mod d. When d≥√R, O(√R) integer candidates are excluded. When d<√R and φ(d)≥16, Brun–Titchmarsh gives ≤4R/(φ(d)logR)≤R/(4logR), leaving a fixed fraction of the prime block. For φ(d)<16 finitely many d≥3 have φ(d)≥2, so PNT leaves a fixed fraction uniformly in that finite set. In each case multiply remaining prime count by log(R/2) to get the absolute cR bound.

## 2. Uniform constant-depth caps at the finite exceptional primes

For u≥1 choose an absolute constant L>1000/c and k_p=min{k≥1:p^k≥Lu}, for each p∈U. (If u=0 this section is empty.) Then k_p−1<log(Lu)/log p; the count of possibilities 0,s_a,...,s_a+k_p−1 is at most K=2+log₃(Lu), uniform over p.

For each p∈U, delete prime r in (R/2,R] for which p^{s_a+k_p}|F_r. If this condition is solvable at all, it defines one class modulo ord_{p^{s_a+k_p}}(a)=d_a(p)p^{k_p}, and hence a single class modulo p^{k_p}. If that latter class is not reduced, at most one prime r=p is deleted. If reduced, then for p^{k_p}≥√R at most √R+1 integers are deleted; otherwise BT gives at most 4R/(φ(p^{k_p})logR)≤8R/(Lu logR). Thus the sum of deleted prime logarithmic masses over all U is at most u(√R+2)logR+8R/L. For R≥R₁(u) large enough this is ≤cR/2, leaving ≥cR/2 on the allowed prime set of §1. The threshold depends only on u, not on prime sizes, tame orders or target b.

On the remaining primes r, every p∈U has either v_p(F_r)=0 or s_a≤v_p(F_r)≤s_a+k_p−1. The lower bound when positive holds because the original unbounded condition gives s_b≥s_a; raising the inverse congruence modulo p to power p−1 compares a^{r(p−1)} and b^{p−1}, both 1 modulo p^{s_a}, and v_p(F_r)=v_p((b a^r)^{p−1}−1). Thus the full U-supported factor is a product over ≤K^u possible valuation patterns, each of log size ≤ ∑_{p∈U}s_a logp+u log(Lu). Write K_u=ceil(K)^u and D_u=u log(Lu); for u=0 take K_u=1,D_u=0.

We restrict these patterns to those compatible with the §1 avoidance: if p₀ is excluded completely, its exponent is zero; if p₀ has reduced depth, its exponent is at most s_a(p₀). Analogous restriction will be used on any selected W\U factors below. This can only decrease the number of possibilities.

## 3. Effective directed reciprocal selection

All primes in V_r\U are in W\U and have the fixed exact inverse depth s_b. Suppose we have selected j distinct primes p_i of W\U, and put P_j=∏_{i≤j}p_i^{s_b(p_i)}, empty product1. If no new prime from W\U occurs in the next retained row, V_r equals a product D consisting of one of the capped U patterns of §2 and a subset of these j frozen exact-depth powers. Restrict the products to comply with the avoidance (when a p₀ is missing/deficient), irrespective of whether such a product actually arises. By §1 every A−CD is nonzero. There are ≤K_u2^j products, each with log size at most log P_j+log(B/A)+D_u. Define N_j=∏_D |A−CD|, empty product1. Since C≤2A,
  log N_j≤K_u 2^j [O(1)+log B+D_u+log P_j].

Choose R=max(R₁(u), C₁[1+log N_j]) with absolute C₁>2/c. The allowed capped prime logarithmic mass ≥cR/2 is larger than log N_j; thus some such prime r∈(R/2,R] does not divide N_j. In particular
  r≪_u 2^j (1+log B+log P_j).
If there were no new factor, C V_r=CD for a listed product, contradicting C V_r≡A mod r. Therefore some actual p_{j+1}∈W\U distinct from all previous ones divides F_r, and
  s_b(p_{j+1})log p_{j+1}≤log F_r≤log(2b)+r log a.
Writing H_j=1+log B+log P_j gives H_{j+1}≤C_u(1+log a)2^j H_j. After M steps,
  H_M≤[C_u(1+log a)]^M 2^{M(M−1)/2}H_0.
Since B≥A≥3 and log p_i≤H_M, each p_i≤B^{C_{a,u,M}} as claimed. No individual U prime, large native depth, or order is hidden in the constant except through the explicitly displayed B.

For p_i in W\U, arbitrary exact reciprocal valuation h≥s_b is attained by the ordinary p-adic cycle lifting of b; the exponent class modulus is ord_{p_i^{h+1}}(b)≤p_i^{h+1}. A square contact class exists at modulus ord_{p_i²}(b)≤p_i². These contacts recur, but the proof does not synchronize them across different p_i. There is no conclusion that any original row is squarefree or that original unbounded contact occurs.

The entire argument is elementary apart from PNT in fixed arithmetic progressions and Brun–Titchmarsh. Even if U is finite but unknown, the conditional bound is mathematically effective once its native support mass and cardinality are specified.

## 4. Unconditional joint M-prime bank with uniform height dependence and growing M

No finiteness hypothesis on U is needed for a joint bank. For all a,b≥2, ε=±1 and M≥1, there are M distinct actual primes in U∪W with
  log p_i ≤ (1+log A) exp[(log 2)M²/2 + O(M²/log(M+2) + M log(M+2) + M log(1+log a))],
where the O constant is absolute. In particular the bound is polynomial in A for fixed a,M. It is uniform for growing M and b. This is a joint result: it may supply all witnesses in U or all in W.

Proof. Exclude first the diagonal case a=b, ε=−: here every odd prime p∤a lies in both U,W. By PNT and the fact that the number of prime divisors of a is at most log a/log 2, there are M suitable primes ≤C(M+1+log a)² for an absolute C, which satisfies the claimed weaker bound after enlarging its absolute constant. In every other case, the §1 avoidance proof works verbatim, without assuming finite U: its only exceptional conclusion was this diagonal.

At stage j, let S_j be the j actual selected primes, U_j=S_j∩U, and W_j=S_j\U⊂W\U. Assign native weights w_p=s_a(p) for p∈U_j and w_p=s_b(p) for p∈W_j, and P_j=∏_{p∈S_j}p^{w_p}. These are fixed weights, each at most the corresponding actual F-row valuation at which the prime was selected. Cap only U_j, by k_p=min{k≥1:p^k≥L max(1,j)}, with L as in §2. The forbidden classes have combined logarithmic mass ≤j(√R+2)log R+8R/L. For a sufficiently large absolute C₀ and R≥C₀(1+j)² log²(j+2) this is ≤cR/2: use that log R/√R decreases for R≥e², check at the lower threshold, and increase C₀ if necessary.

For retained r, every previously selected U-prime has exponent either zero or s_a,...,s_a+k_p−1, and every previously selected W\U-prime has exponent zero or its frozen s_b. If V_r has no new joint prime then all its support lies in S_j. Enumerate all such capped/frozen patterns, restricted to the avoidance, and take product of nonzero differences A−CD as before. The baseline count is two options per selected prime, so 2^j times an excess factor for p∈U_j with k_p≥2, i.e. p<L max(1,j). For j→∞, p in [√(Lj),Lj) have k_p≤2, at most three options, and there are O(j/log(j+2)) such primes by PNT. Smaller p<√(Lj) have at most 2+log₃(Lj) options and count O(√j), so their contribution to the logarithm of the excess factor is O(√j loglog(j+3))=O(j/log(j+2)). Thus the number of possible products is ≤2^j exp[O(j/log(j+2))], uniformly in the selected primes. For bounded j enlarge the absolute constant. Likewise the extra log weight over log P_j is bounded by ∑_{p<Lj}(k_p−1)log p≤π(Lj)log(Lj)=O(j) for j≥1, using the same fixed L. For j=0 no excess.

The product N_j of nonzero differences then satisfies
  log N_j ≤ 2^j exp[O(j/log(j+2))] [O(1)+log A+log P_j+O(j)].
Choose R≥C₀(1+j)²log²(j+2) and R>C₁(1+log N_j), so a retained prime r∤N_j exists. All implied constants are absolute. Put H_j=1+log A+log P_j. Since w_p≥1 and p≥3, H_j≥j log3, and for j=0 H_j≥1. Therefore
  r ≤ (1+j)^C 2^j exp[O(j/log(j+2))] H_j
for an absolute C (enlarging C handles the lower R threshold and all fixed additive constants). As above the selected r forces a new joint prime p_{j+1} dividing F_r. Its corresponding w_p satisfies w_p log p≤log F_r≤log(2b)+r log a, so
  H_{j+1} ≤ C(1+log a)(1+j)^C 2^j exp[O(j/log(j+2))] H_j.
Multiplying for j=0,...,M−1 and using ∑_{j<M}j/log(j+2)=O(M²/log(M+2)) (split at √M), ∑log(1+j)=O(M log(M+2)), yields the displayed bound. Since each log p_i≤H_M, all primes satisfy it.

For fixed a, this implies at least c√log(log X/(1+log A)) joint primes below X whenever the logarithm is sufficiently large, with absolute c if a itself bounded and large enough ratio. The earlier squared-log reciprocal theorem gives a much stronger asymptotic count for fixed a,b, but not this uniform polynomial-height control in the moving target. For finite U the directed theorem remains useful because it excludes the entire exceptional U set, not merely previously selected primes.

## 5. Sharper simultaneous contradiction: exponential, not quadratic-exponential, dependence on bank size

The recursion in §§3–4 can be bypassed. Put H=1+log A. There is an absolute C for which, for every a,b≥2, sign, and integer M≥1, the actual joint set U∪W contains at least M distinct odd primes ≤b a^T+1, with
  T=C 2^M exp[C M/log(M+2)] [H+M² loglog(3M)(1+log a)],
rounded upward. In particular its individual height is at most A^{2^{M+o(M)} O((1+log a)²)} for growing M and fixed a; more precisely log p≤log(2b)+T log a, and the displayed T is uniform in a,b,M. If U finite of size u, write H_U=1+log B as above. Then there are at least M distinct primes of W\U below b a^T+1 with
  T=C_u 2^M [H_U+M² loglog(3M)(1+log a)],
where C_u depends only on u, and each has s_a>s_b and the exact-depth recurrence already stated. This is strictly sharper than the iterative dependence on M.

Proof of joint assertion. The diagonal a=b, ε=− follows directly by PNT as in §4, so otherwise use the uniformly abundant allowed prime rows of §1. Suppose fewer than M primes in U∪W are ≤X_T=b a^T+1. Denote this finite bank by S. Every prime factor of V_r for r≤T belongs to S, since F_r≤X_T. Let U_S=S∩U. Cap the exponents from U_S exactly as in §4, but choose k_p with p^{k_p}≥L M. Its lost logarithmic mass is ≤M(√T+2)log T+8T/L, which is ≤cT/4 for T≥C₀ M²log²(M+2) with absolute C₀ (and a sufficiently large fixed L).

Now also discard all prime rows touching any bank p with d=d_a(p)>D=C₁ M loglog(3M), where C₁ is an absolute large constant. When the contact p|F_r is solvable it defines one residue class modulo d. For nonreduced class it contains at most one prime r. If d>√T it contains at most √T+1 integers in (T/2,T]. All such deletions contribute O(M(√T+1)log T). For reduced d≤√T, BT bounds the prime logarithmic mass by 4T/φ(d). The elementary bound φ(d)≥c₁ d/loglog(3d) and eventual monotonicity of d/loglog(3d) show for d>D this is ≤C₂ T loglog(3D)/D. Summing over M primes gives ≤C₃ T loglog(3D)/[C₁ loglog(3M)]. Choose C₁ large enough so this is ≤cT/8 uniformly M≥1: the ratio is O(1+loglog(3C₁)) for all M, while denominator C₁ can be arbitrarily large. Increase C₀ so the previous trivial and nonreduced deletion bounds, together with those for the caps, leave at least cT/2 allowed retained logarithmic mass. No estimate depends on a,b or individual bank primes. The stated T, with sufficiently large C, satisfies T≥C₀ M²log²(M+2).

On retained rows only bank primes with d_a≤D occur. For p∈U_S their native weight s_a logp≤log(a^{d_a}−1)≤D log a. For p∈S\U_S, s_b<s_a so their frozen native weight obeys the same bound. The §4 valuation-option count with M in place of j is ≤2^M exp[O(M/log(M+2))]; excess log weight of capped exponents is O(M), as before. Thus every candidate V_r has log size at most M D log a+O(M). Restrict candidates to the §1 avoidance conditions and omit all high-order primes deleted above. The product N of differences |A−CD| over these candidates is nonzero and
  log N ≤2^M exp[O(M/log(M+2))] [O(1)+log A+M D log a+O(M)].
Since D=C₁ M loglog(3M), taking the displayed T with sufficiently large absolute C makes log N<cT/2. But each retained prime r divides N by C V_r≡A mod r. The retained distinct prime logarithmic mass ≥cT/2 contradicts the bound on log N. Hence the bank has at least M primes in the asserted height range.

Proof for finite U. Suppose fewer than M primes in W\U occur below X_T. Use §2 caps for the entire finite U set, with constants K_u,R₁(u),D_u. Keep their native mass in H_U regardless of rank. Discard rows touching a W\U-bank prime of d_a>D using the same BT argument. This gives retained prime logarithmic mass ≥cT/2 after increasing the threshold constant depending only on u (choose the cap constant L larger if needed to reserve enough deletion budget). The remaining candidate products have at most K_u2^M possibilities, log size ≤log(B/A)+D_u+M D log a. Consequently log N≤K_u2^M[O(H_U)+D_u+M D log a]. Choosing C_u sufficiently large in the stated T yields contradiction. As before the directed primes are actual, not hypothetical native primes, and satisfy individual exact reciprocal depth recurrence.

This proof also explicitly controls moving targets for growing M, unlike the fixed-(a,b) asymptotic squared-log bank. For fixed a, letting Q=log X/(1+log A), the bound gives M≫log Q joint primes for Q sufficiently large; more precisely for any fixed δ>0, M=floor((1−δ)log Q/log 2) works once Q is sufficiently large depending on a,δ uniformly in b. Indeed 2^M exp(O(M/log M)) times the polynomial factor in M is Q^{1−δ+o(1)}, whereas H≥1, log b≤O(H), and log X=QH. The same with H_U holds directed when u fixed. This remains complementary to the stronger log²log X fixed-target counting theorem, which has nonuniform constants in a,b.

## 6. Sparse support patterns yield nearly squared-log uniform bank size

For fixed a≥2 the moving-target bank bound can be sharpened further. There is C_a independent of b,M such that at least M distinct actual joint primes lie below b a^T+1 for
  T=exp[C_a sqrt(M log(M+2))] [1+log A+M² loglog(3M)(1+log a)],
rounded upward. For finite U of size u, at least M distinct primes in W\U lie below the same bound with 1+log A replaced by H_U=1+log B and constant C_{a,u}. The resulting uniform lower count for Q=log X/(1+log A) (or Q=log X/H_U in the directed case) is
  ≫_a (log Q)²/loglog(3Q)
for Q sufficiently large, with subscript a,u in the directed case. This is a nearly squared-log lower bound in the uniform height ratio Q; the older squared-log lower bound for fixed target has a slightly sharper exponent of the iterated logarithm but not the same target uniformity.

### 6.1. One-dimensional order inventory and weighted hit count

For every finite set S of at most M distinct odd primes p∤a, put d_p=ord_p(a). We claim
  ∑_{p∈S} 1/φ(d_p) ≪_a sqrt(M/log(M+2)).                 (7)
This involves only the fixed base a, not b, contact or native depth. For d=1,2 the prime set is confined to divisors of a²−1, so its contribution is O_a(1). On a dyadic band D<d_p≤2D with D≥2, and k≤2D, k|d, each such p divides at least one factor of ∏_{1≤j≤2D/k}(a^{kj}−1). This nonzero integer has log size ≤(log a)∑_{j≤2D/k}kj ≪(log a)D²/k. Since p≥d_p+1>D, the number of distinct such primes in S is at most
  min(M, C_a D²/[k log(2D)]).
By d/φ(d)=∑_{k|d}μ²(k)/φ(k), the band contribution to (7) is at most
  (1/D)∑_{k≤2D} min(M,C_a D²/[k log(2D)])/φ(k).         (8)
Use the elementary sums ∑_{k≤u}1/φ(k)≪log(2u), ∑_{k>u}1/[kφ(k)]≪1/u, ∑_k1/[kφ(k)]<∞ (all via the standard divisor expansion). Set D*=sqrt(M log(M+2)). For D≤D*, bounding the minimum by its second entry makes (8) ≪_a D/log(2D), and summing dyadic bands gives O_a(D*/log(2D*))=O_a(sqrt(M/log(M+2))). For D>D*, set v=max(1,D²/[M log(2D)]). Split k≤v using the first entry and k>v the second. This gives
  (8) ≪_a (M/D)[1+log(2v)].
Indeed the second contribution is ≪_a D/[v log(2D)]≤C_a M/D. Also v≤max(1,C(D/D*)²), because log(M+2)/log(2D) is absolutely bounded for D>D*. Summing geometric bands gives O_a(M/D*)=O_a(sqrt(M/log(M+2))). This proves (7), adjusting constants for bounded M.

### 6.2. Restrict to small support cardinality

As in §5 suppose fewer than M joint primes below X_T, use the allowed prime rows, exponent caps and high-order deletion with D=C₁ M loglog(3M). Delete also rows hitting any nonreduced bank phase; there are at most M such prime rows. With the same sufficiently large T threshold, retained logarithmic mass ≥cT/2 remains (increase constants to reserve the deletion budget). Let S be the bank under the contrary assumption. For p∈S still occurring, its phase modulo d_p is reduced and d_p≤D<√T (d=1 is the trivial class). By BT (or Chebyshev for d=1), the total logarithmic mass of all prime rows r∈(T/2,T] hitting p is ≤C T/φ(d_p). Summing over S and applying (7), we obtain
  ∑_{retained r} (log r) #{p∈S:p|F_r} ≪_a T sqrt(M/log(M+2)).
Take L_M=ceil(C'_a sqrt(M/log(M+2))) with sufficiently large fixed C'_a. By the weighted Markov inequality, deleting rows with more than L_M actual bank contacts costs at most cT/4. Retained mass is ≥cT/4 and every V_r has at most min(M,L_M) distinct primes of its support. For finite U, apply this hit count only to the bank W\U of size <M; the fixed U-supported pattern is capped separately and unrestricted in cardinality.

There are at most (M+1)^{L_M+1} possible subsets of size ≤L_M from the bank (if L_M≥M the same bound is more than sufficient). At each occupied prime the capped exponent count is ≤C log(M+2), and non-U primes have just their frozen depth. Hence the total number of possible V_r patterns is at most
  (M+1)^{L_M+1} [C log(M+2)]^{L_M}
       ≤ exp[O_a(sqrt(M log(M+2)))].
If U finite, multiply this by the fixed K_u cap-pattern count for all U. This enumeration requires no independence of contact classes across primes; it simply bounds all sparse possible patterns.

Each candidate product retains the same log-size bound as §5, namely O(M² loglog(3M) log a + M), plus log(B/A)+D_u in the finite-U directed case. Respect the avoidance restrictions when enumerating; the differences A−CD are nonzero. Thus the product N of all |A−CD| has
  log N≤exp[O_a(sqrt(M log(M+2)))] [1+log A+M² loglog(3M)(1+log a)]
in the joint case, and the analogous directed estimate with H_U and a,u constant. Choose T as in the stated theorem with sufficiently large C_a or C_{a,u}; it meets prior deletion thresholds and makes log N<cT/4. Every retained prime r divides N, contradicting retained mass ≥cT/4. The diagonal case remains elementary as in §4.

Finally for fixed a and sufficiently large Q=log X/H, choose M=floor(c_a (log Q)²/loglog(3Q)) with c_a>0 sufficiently small. Then exp[C_a sqrt(M log(M+2))] ≤Q^{1/2} for large Q, since log M∼2loglog Q. The polynomial factor in M and fixed a is Q^{o(1)} times H; log b≤O(H), so log(b a^T+1)≤QH=log X, uniformly in b. Directed use H_U and c_{a,u} similarly. This proves the claimed count. None of these estimates supplies true original recurrence when U is empty; it forces the reciprocal side instead.

## 7. Anisotropic native-weight entropy: hybrid bound exact squared-log for lower-height targets

Suppose a,b are multiplicatively independent. Put A_0=log a, B_0=log b, K=sqrt(A_0 B_0), H=1+log A. There is an absolute constant C such that M distinct joint actual primes lie below b a^T+1 with
  T=ceil[C H exp(C K sqrt M)].
If U finite, the directed version holds with T=ceil[C_u H_U exp(C_u K sqrt M)], independent of a,b except in H_U,K, and C_u depending only on u. Combining with §6, for fixed a and Q=log X/H (directed Q=log X/H_U) sufficiently large, the joint (directed) count is at least
  ≫_a (log Q)² / min(loglog(3Q), 1+log b)
with a,u dependence directed, provided the right-hand side is ≥an appropriate fixed threshold (otherwise the first-witness theorem suffices after enlarging the required Q). In particular when b is fixed the weighted-entropy argument reaches a squared logarithm without the §6 denominator, and describes explicitly the dependence on log b. Dependent bases are excluded from this anisotropic relation argument; their separate elementary recurrence results and §§5–6 remain available.

### 7.1. Uniform anisotropic inventory

For every actual inverse-contact p (i.e. p|b a^r+ε for some integer r), write d=ord_p(a), s=min(s_a,s_b), z_p=s log p. Modulo p^s both a and b lie in the cyclic prime-to-p torsion group, reduction to F_p^× injects there, and their joint subgroup has size h with d|h≤2d from b≡−ε a^(−r). For k|d and d≤D, the subgroup generated by a^k,b^k has size h/k≤2D/k. Then
  ∑_{actual contacts p:d≤D,k|d} z_p ≪ K D^(3/2)/sqrt k
and z_p≪K sqrt d pointwise, with absolute constants throughout.

Indeed, if D/k≥max(A_0/B_0,B_0/A_0), use a collision rectangle of exponent sides L_a=ceil(2 sqrt[(D/k) B_0/A_0]), L_b=ceil(2 sqrt[(D/k) A_0/B_0]); its number of monomials exceeds 2D/k. Two coincide, giving a nonzero relation vector (i,j), with |i|≤L_a, |j|≤L_b, and p^s dividing the reduced numerator of a^(ki)b^(kj)−1. Multiplicative independence ensures each such nontrivial numerator is nonzero. Multiply their absolute values: O(D/k) vectors, each log height O(k(A_0 L_a+B_0 L_b))=O(K sqrt(kD)), since both unrounded sides ≥1. This gives the inventory. If D/k<max(A_0/B_0,B_0/A_0), take the smaller-height base c∈{a,b}; its k-th power has joint torsion order ≤2D/k, so each p^s divides one of the nonzero integers c^(kj)−1, 1≤j≤2D/k. The product log height is O(min(A_0,B_0)D²/k)≤O(K D^(3/2)/sqrt k) by the assumed inequality. The pointwise assertion uses D=d,k=1 and a single relation numerator or power difference from the same proof.

For any finite bank S of at most M actual contacts, this implies
  ∑_{p∈S} z_p/φ(d_p) ≪ K sqrt M.                         (9)
For completeness expand d/φ(d)=∑_{k|d}μ²(k)/φ(k). On D<d≤2D the contribution from p with k|d to ∑z_p/d is bounded by O(K min(sqrt(D/k), M/sqrt D)). For D≤M sum the first estimate against 1/φ(k): ∑1/[φ(k)sqrt k]<∞, so geometric summation gives O(K sqrt M). For D>M split k at (D/M)² and use ∑_{k≤v}1/φ(k)≪log(2v), ∑_{k>v}1/[φ(k)sqrt k]≪v^(−1/2), to obtain band cost O(K M/sqrt D [1+log(D/M)]), which again sums geometrically. d=1 is included by starting the bands at d=1 (or handling those primes separately via the same D=1 inventory). This proves (9) uniformly.

### 7.2. Integer-value enumeration via weighted retained log mass

Assume contrary to the joint conclusion that the bank S below X_T=b a^T+1 has fewer than M primes. Use §5 caps and removal of high tame orders, and delete nonreduced phase hits (at most M prime rows). Every remaining tame period is ≤D=C_1 M loglog(3M). For p∈U∩S, if p divides F_r it has native valuation s_a=s, with possible extra valuation counted as one added log p for each j=1,...,k_p−1 such that p^{s_a+j}|F_r. The latter contact class modulus is d p^j. Since p^{k_p−1}<LM, these moduli are ≤D LM≪M² loglog(3M). The displayed T is ≥a sufficiently large constant times M^4(loglog(3M))², by increasing C, because K≥log 2 and exp(C sqrt M) dominates fixed powers of M. Thus all counted moduli are ≤√T. A nonreduced lifted phase can only hit r=p, and for each p it suffices to delete that one prime row (if present). The extra total deletion cost O(M log T) fits the existing reserve, leaving logarithmic mass ≥cT/2 upon increasing thresholds.

For reduced tame phases, BT bounds weighted row mass by CT/φ(d). For reduced extra lifted phases it bounds by CT/[φ(d)φ(p^j)] since p∤d. As ∑_{j≥1}1/φ(p^j)=p/(p−1)²≪1 uniformly, the logarithmic contribution of a bank prime to V_r, averaged with row weight log r, sums to at most C T z_p/φ(d_p). For W\U there are no extra layers and the native weight is s_b=s. Therefore
  ∑_{retained r} (log r) log V_r ≪ T K sqrt M
by (9). Weighted Markov discards at most cT/4 row logarithmic mass if we remove rows with log V_r>L=C_2 K sqrt M, with sufficiently large absolute C_2. At least cT/4 logarithmic mass remains and every V_r is a positive integer ≤e^L. Enumerating distinct integer candidates directly (rather than subsets of prime factors) gives ≤e^L possibilities. Restrict to the avoidance (when a p₀ is missing or valuation-deficient); all differences A−CV_r are nonzero. Define N as product of differences over these possible integers. Since C≤2A,
  log N≤e^L [O(1)+log A+L]≤C H exp(C' K sqrt M),
using K≤(A_0+B_0)/2=O(H), and absorbing sqrt M into the exponential. Selecting the sufficiently large constant in displayed T forces log N<cT/4. Every retained r divides N, contradiction to its prime logarithmic mass.

For finite U, cap the whole U support as §2 with K_u patterns, not just the bank, and prune high tame orders only of the contrary W\U-bank (size <M). Their native log weight satisfies (9) and there are no extra layers. Apply Markov to the W\U-supported integer portion only. Enumerate at most e^L values of that portion times K_u possibilities for the U portion, whose log weight is at most log(B/A)+D_u. Consequently log N≤C_u H_U exp(C K sqrt M), and the analogous T yields contradiction. The threshold constants can depend on u, but not on any individual U primes, log a or log b.

For fixed a and log X=QH, taking M≤c (log Q)²/K² ensures exp(C K sqrt M)≤Q^{1/2}; the fixed factor log a and additive log b fit in QH for Q sufficiently large depending on a. Directed similarly. If M is below1, use the appropriate first-witness bound for sufficiently large Q. Combining with §6 proves the hybrid count stated above. This is an actual prime-height result; it still supplies only a joint or directed reciprocal bank, not unrestricted original recurrence.

## 8. Quantitative original-side conditional corollary

Let W_a^nat(X)=#{odd p≤X : p∤a and p²|a^(p−1)−1}. Every joint unbounded-contact prime outside U that is counted by the inverse-row construction necessarily has s_a>s_b≥1, hence belongs to this native Wieferich set. (This assertion uses the actual inverse-contact origin of the constructed prime, not an arbitrary W-prime.) Accordingly if the proofs in §§5–7 force M distinct inverse-row joint primes below X, at least M−W_a^nat(X) of those lie in U. The diagonal case already provides all witnesses in U.

In particular, if there are only J native Wieferich primes to base a in total, set M=J+K in §6. It gives at least K distinct actual original unbounded-contact primes at height ≤b a^T+1 with T=exp[O_a(sqrt((J+K)log(J+K+2)))][1+log A+(J+K)²loglog(3(J+K))(1+log a)]. For fixed a,J,K the bound is polynomial in b, and the constants do not depend on the sizes of the hypothetical Wieferich primes. The same with §7 when a,b are independent. For base 2 this is a quantitative consequence of the conjectural finiteness of base-2 Wieferich primes; it is not an unconditional assertion of that finiteness or of unrestricted original recurrence.

More formally, in every simultaneous contradiction in §§5–7 one may define S as the subset of U∪W below X_T which divides at least one inverse row F_r with odd prime r≤T; every V_r used lies in S, and all the inventories, cap counts, deletion counts and product enumerations use only this property. Thus the assumption |S|<M itself yields the contradiction, and all M witnesses can be taken inverse-supported in this range (except the separately handled diagonal case, where every supplied prime is already in U). In particular the original-side inequality is about this stronger constructed bank, not arbitrary reciprocal contacts.

