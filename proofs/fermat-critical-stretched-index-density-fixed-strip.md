# Critical stretched-index cutoff for actual native ranks under a fixed zero-free strip

*AI-assisted conditional research note, 29 December 2026; independently checked. No priority claim.* It strengthens the actual rank-multiples tail in proofs/fermat-stretched-index-W-density-grh.md, and uses the weaker fixed-strip input in proofs/dyadic-rare-rank-fixed-zero-free-strip.md. No arbitrary singleton square owner excluded; no fixed-shift squarefree infinitude established.

**Strongest version (proved in §6).** Let β*=1−log 2 and L(d)=log log d. For every fixed b>3/2, the actual-rank index cutoff `k≤exp(exp(β* L−(log 2)√{2L(log log L+b log log log L)}))` has a uniform thin multiples tail under the fixed-strip hypothesis below. This yields positive natural-density avoidance of these actual owner ranks, even though the previous theorem stopped at constant exponent β<β*. The main proof first establishes a convenient simpler boundary and §6 obtains the sharper upper-class curve.

Let β*=1−log 2, L(d)=log log d, B(L)=√(L log log L) for sufficiently large d. Fix s≥0 and C>√2 log 2. Define
    K_C(d)=exp{ exp[β* L(d)−C B(L(d))] }.
Assume a fixed δ∈(0,1/2) such that ζ_E is zero-free Re s>1−δ for every E=Q(ζ_n,2^(1/m)), m|n. This is an explicit hypothesis weaker than GRH; the recently stated OpenAI Artin manuscript Theorem 1.2 suffices via the elementary abelian transfer in the fixed-strip note, but its long proof was not independently audited here.

Let D_C be actual odd ranks d (large enough for the logs) admitting an odd prime p with ord_p(2)=2^(s+1)d and exact residual index k=(p−1)/(2^(s+1)d)≤K_C(d). Then for some κ>0 depending on C (and constants allowed to depend also on s,δ),
    sup_(X≥1) #{odd m≤X : ∃d∈D_C, d>T, d|m}/#{odd m≤X}
         ≪_(s,δ,C) (log_3 T)^(-κ)       (large T).
If the denominator is zero, interpret the ratio as zero. Thus any sublist of D_C with moduli >1 has positive relative natural-density avoidance. In a squarefree-seed color of zero actual logarithmic squarefree density, true Wieferich ranks with k>K_C(d) alone must be Behrend (their multiples have natural density one). This reaches arbitrarily close to the stretched critical exponent β* on the scale exp(−C√(log₂ d log₄ d)); earlier theorem only had constant β<β*. This result is conditional and does not establish a non-Behrend theorem for the residual high-index ranks.

## 1. Weighted exact-rank bound under the fixed strip

Choose constants √2<A<C1/log 2<C/log 2. For a rank block y<d≤y², put L=log log y and K_y=exp(exp(β*L−C1 B(L))). For all large y and d in this block, K_C(d)≤K_y: L(d)=L+O(1), B(L(d))=B(L)+o(1), and the positive margin (C−C1)B(L) absorbs constants. Also K_y=y^o(1).

For k≤K_y, let A_k=2^(s+1)k, F_k=Q(ζ_(A_k),2^(1/k)). An actual rank prime p=1+A_k d splits in F_k, since 2 is a k-th power in its cyclic residue group and p≡1 mod A_k. For squarefree e coprime to A_k, complete splitting in F_{k,e}=F_k(ζ_e) is exactly the same condition plus e|d (all considered primes unramified). The field degree is n_k φ(e), n_k=[F_k:Q]≥k φ(A_k)/2. The lower bound follows because the pure real radical degree over the cyclotomic field is ≥k/2 (as explained in the normalized split sieve note); the exact multiplicative e factor follows from disjoint finite ramification and Minkowski, since F_k ramifies only at primes dividing A_k and Q(ζ_e) only at primes dividing e. Degree and root discriminant bounds from fixed-strip note apply since k|A_k e.

Use the uniform smooth prime-ideal splitting formula in the fixed-strip note, choosing a fixed nonnegative smooth w compactly supported in (1/2,4) and w≥1 on [1,3]. At rational height H=A_k Z with y/2≤Z≤y², weight w(p/H)log(p)/log H. This majorizes the indicator for Z<d≤2Z, p=1+A_kd; the weighted count of split primes with e|d is
     X_k/φ(e)+O_(δ,w,s)(Z^(1−δ/2+o(1))),
where X_k=H ŵ(1)/(n_k log H)≪_s Z/(φ(k)log y).
This follows from the uniform power-saving formula because k=Z^o(1), e≤J² where J=Z^(δ/100); root discriminant log O_s(log(2ke)), and the O(√H log H) and ramified contributions are smaller. The o(1) is uniform over k,e in these ranges as y→∞. The smooth majorization outside the dyad is harmless: all weighted primes still satisfy the divisibility condition on d=(p−1)/A_k.

Fix t=1/2. Independently select each odd prime ℓ≤J^c, ℓ∤A_k, with probability 1−t, where c>0 is small fixed. For any d, the probability it avoids selected prime divisors is t^(# distinct tested divisors)≥t^Ω(d), with Ω counting multiplicities. For each realization use the Selberg upper-bound quadratic sieve on the split primes with e|d. The local density g(ℓ)=1/(ℓ−1) is exact by degrees. The optimizing coefficient weights supported on squarefree e≤J have λ_1=1, |λ_e|≤e, main term X_k/G(J), where G sums ∏_(ℓ|e)g(ℓ)/(1−g(ℓ)). As in the earlier stretched-index note, the full Euler product captures at least half of its mass in e≤J by Markov because its expected log e is O(log(J^c))<½ log J. Hence 1/G(J)≪ product_selected(1−1/(ℓ−1)). The signed errors cost at most J^4×Z^(1−δ/2+o(1))=O(Z^(1−δ/3)), uniform in the selections. Each actual prime is counted with weight at least one in the nonnegative smooth sum. Averaging over selections leaves
    ∏_(odd ℓ≤J^c,ℓ∤A_k)(1−(1−t)/(ℓ−1))
    ≪_(t,δ,s) (log y)^(t−1) k/φ(k).
This is Mertens and the summable local second-order correction; omitted primes contribute ≤O(A_k/φ(A_k)). The power-saving error is absorbed because k=Z^o(1) and the upper main-term scale is Z^(1−o(1)). Thus, counting actual rank pairs with fixed k,
    Σ_(Z<d≤2Z, actual p) t^Ω(d) ≪ Z [k/φ(k)^2] (log y)^(t−2).       (1)
Here and below all d odd. Dyadic summation gives weighted prefix count for y≤Z0≤y² bounded by the same expression with Z0 in place of Z, and weighted harmonic mass for whole block bounded by [k/φ(k)^2](log y)^(t−1).

Finally Σ_(k≤K_y)k/φ(k)^2≪1+log K_y, since (k/φ(k))²=Σ_(a|k)u(a), u squarefree multiplicative with u(ℓ)=O(1/ℓ), and Σ u(a)/a converges. Let D_y=D_C∩(y,y²]. Counting pairs only overcounts D_y, so for t=1/2:
    H_y:=Σ_(d∈D_y)t^Ω(d)/d ≪ exp[(β*−1/2)L−C1 B(L)],               (2)
    W_y(Z0):=Σ_(d∈D_y,d≤Z0)t^Ω(d) ≪ Z0 exp[(β*−3/2)L−C1 B(L)].  (3)
The latter exponents are β*+t−2=β*−3/2 and β*+t−1=β*−1/2, respectively.

## 2. Haar model and uniform upper LIL

Use independent geometric valuations V_p for odd primes p, P(V_p=j)=(1−1/p)p^(−j); this defines Haar divisibility of a formal odd integer N. Write Ω_Y(N)=Σ_(odd p≤Y)V_p. For any A>√2 (the one fixed above) there exists κ_0>0 such that
    P(∃Y≥T : Ω_Y(N)>log log Y + A B(log log Y))
         ≪ (log_3 T)^(-κ_0).                                     (4)

Here is a proof using only an exponential maximal inequality, no unproved LIL. Let I_p=1_(V_p≥1), M(Y)=Σ_(odd p≤Y)1/p=log log Y+O(1). Higher powers H=Σ_p(V_p−I_p) are a.s. finite, with E H=Σ_p1/[p(p−1)]<∞. By Markov the probability H>ε B(log log T) is O_ε(1/B(log log T)), for small fixed ε. Choose a with √2<a<A and c>1 with a²/(2c)>1. With a slight margin between a and A, for all sufficiently large Y≥T outside the exceptional H event, a crossing in (4) forces S(Y)=Σ_(p≤Y)(I_p−1/p) > a √(c^j log j) if M(Y)∈[c^j,c^(j+1)] (since log log M(Y)=log j+O(1), and the O(1) mean shift and εB are absorbed by margin). 

For independent Bernoulli I_p, E exp(λ(I_p−1/p))≤exp((e^λ−1−λ)/p), so exp(λ S−(e^λ−1−λ)M) is a nonnegative supermartingale. Doob's maximal inequality over all sites M≤c^(j+1) bounds the probability of S≥a√(c^j log j) by
    exp{−λ a√(c^j log j)+(e^λ−1−λ)c^(j+1)}.
Choose λ=a√(c^j log j)/c^(j+1)→0. Its exponent equals −(a²/(2c)+o(1))log j. For some q>1 it is ≤j^(−q) eventually. Sum for j≥(log log log T)/log c−O(1), giving O((log_3 T)^(1−q)). The higher-power exception is smaller than any such negative log_3 power. This proves (4). It also proves the familiar a.s. upper LIL by Borel–Cantelli, but only (4) is needed.

## 3. Haar tail of actual rank multiples

Memorylessness, independently prime by prime, gives the exact identity for d≤Y:
    E[1_(d|N) t^Ω_Y(N)] = (t^Ω(d)/d) E[t^Ω_Y(N)].
The product E[t^Ω_Y]=∏_(odd p≤Y)(1−1/p)/(1−t/p) ≪_t (log Y)^(t−1). In a block y<d≤Y=y² with L=log log y, this and (2) give
    E[ Σ_(d∈D_y)1_(d|N) t^Ω_Y(N) ]
          ≪ exp[(β*−1)L−C1 B(L)].
On a hit and the typical event Ω_Y≤log log Y+A B(log log Y), the sum on the left is at least t^(log log Y+A B(log log Y)). Since β*−1=−log2 and t=1/2, the probability of a hit jointly with the typical event is
          ≪ exp[−(C1−A log2)B(L)+O(1)].
We used log log Y=L+log2 and B(L+log2)=B(L)+o(1); the last O(1) may also absorb fixed large-y constants. The exponent margin C1−A log2 is positive.

Sum across blocks y_j=T^(2^j), L_j=log log T+j log2. The sum of exp(−c B(L_j)) tails is smaller than any fixed negative power of log_3 T: for large L, B(L)≥√L, and integral comparison gives O((1+√L_0)e^(−c√L_0)). By (4) the event of any atypical Ω_{y²} at Y≥T has probability O((log_3 T)^−κ0). Hence
    P_Haar(∃ d∈D_C, d>T, d|N) ≪ (log_3 T)^−κ0.                 (5)
This is stronger than merely almost-sure finite number of rank divisibility hits.

## 4. Transfer to the finite uniform integer measure

Define L_X=log log X, u=L_X, Y0=X^(1/u) for sufficiently large X. Classical Kubilius approximation states that the joint law of valuations v_p(m), p≤Y0, for uniform integers 1≤m≤X is within O(e^(−c u)) in total variation of the independent geometric model. Primary source: Gérald Tenenbaum, *Crible d'Ératosthène et modèle de Kubilius*, introduction, https://tenenb.perso.math.cnrs.fr/PPP/EK.pdf ; the uniform bound with u=(log X)/log Y0 is attributed there to Kubilius' historical theorem. Conditioning on v_2=0 multiplies the error by at most 4: for any event A, compare P(A∩odd) and Q(A∩odd) and then denominators, using P(odd)≥1/2 and Q(odd)=1/2. Under the product law the odd-prime coordinates remain independent. The event of an actual rank d satisfying T<d≤Y0 dividing m depends only on v_p for p≤Y0, hence its relative probability among odd m is at most (5)+O(e^(−c u)).

For higher ranks d>Y0 we require a separate finite-X bound because the full factorization is not approximated by Kubilius. First, elementary positive divisor expansion gives
    P_X[Ω(m)>L_X + A B(L_X)] ≪ (log_3 X)^(-κ1)              (6)
for some κ1>0, where m is uniform odd ≤X and Ω counts all prime factors. Indeed for α=e^λ≤3/2, α^Ω(m)=Σ_(a|m)g_α(a), with nonnegative multiplicative g_α(p^j)=(α−1)α^(j−1). The odd-m divisor probability is ≤2/a. Thus
    E_X α^Ω(m)≤2∏_(odd p≤X)(1+(α−1)/(p−α))
              ≤exp[(α−1)L_X + O(1)]
uniformly for α≤3/2. Markov with λ=A B(L_X)/L_X→0 gives exponent −(A²/2+o(1))log log L_X, proving (6), e.g. κ1=A²/3.

Next for each block D_y and Y=y² the weighted pair sum obeys
    Σ_(d∈D_y) Σ_(h≤X/d, h odd) t^Ω_Y(dh)
        ≪ X exp[(β*−1)L−C1 B(L)], t=1/2.                    (7)
If X≥y³ then every H=X/d≥y. The one-form random Selberg upper bound gives ∑_(odd h≤H)t^Ω_Y(h)≪ H(log y)^(t−1). For detail, test random odd primes ℓ≤y^c with inclusion probability 1−t, use ordinary integers sieve density 1/ℓ and level y^(1/20); each progression count is H/e+O(1) (ignoring odds only raises count if desired). Quadratic error O(y^(1/5)), absorbed for H≥y. The usual denominator Euler product and Markov argument gives main term H∏_selected(1−1/ℓ); averaging yields the stated Mertens bound. Multiplying by X/d and t^Ω(d) and summing (2) gives (7). If y≤X<y³, reverse the sum, h≤X/y<y² so Ω_Y(h)=Ω(h); then (3) gives
    ≪ X exp[(β*−3/2)L−C1B(L)] Σ_(odd h≤y²)t^Ω(h)/h
    ≪ X exp[(β*−1)L−C1B(L)],
using the Euler product ∑ t^Ω(h)/h ≤∏_(odd ℓ≤y²)(1−t/ℓ)^(-1)≪(log y)^t. X<y gives no pairs.

On the event Ω(m)≤L_X+A B(L_X), a hit from D_y means some pair contributes at least t^Ω(m), since Ω_Y≤Ω. Thus by (7), relative hit probability on this event is bounded by
    ≪ exp[log 2 (L_X−L) + A log 2 B(L_X)−C1B(L)].             (8)
Consider only blocks y_j=T^(2^j) containing a rank Y0<d≤X. Then y_j<X and y_j²≥Y0, so
    L_X−log(2u) ≤ L_j ≤ L_X.
There are O(1+log u) such blocks (L_j spaced by log2). Since log u=log L_X=o(B(L_X)), and B(L_j)/B(L_X)=1+o(1) uniformly over this range, (8) is O(exp(−c B(L_X))) for c>0 (C1>A log2). Summing over these blocks preserves exponential decay. Adding (6), the total high-rank hit probability is O((log_3 X)^(-κ1)). 

For X≥T large, L_X≥L_T, all bounds above are at most O((log_3 T)^(-κ)) for some κ>0; for X<T the rank event is empty. This proves the uniform claimed thin tail, not merely logarithmic density. No hidden exchange between Haar and natural densities is being used.

## 5. Consequences and limitation

Any sublist of D_C with moduli >1 has a positive natural-density avoidance set. For a finite truncation, its avoidance density exists by periodicity and is positive (m≡1 mod the odd lcm). The uniform tail proves convergence of the natural densities to that of the infinite list. In the Haar model the tail event has probability tending to zero by (5), so pick a finite truncation with tail avoidance probability ≥1/2. The finite avoidance and tail avoidance are both decreasing in independent valuations, so positive association (finite product Harris inequality, then limit) bounds their joint probability below by half the positive finite one. Its Haar probability equals the natural density by finite truncation and the uniform integer tail. 

In a squarefree seed color, all true Wieferich ranks exceed one. The existing B-free logarithmic-density reduction and association then imply that if the actual squarefree density is zero, the sublist of high-index true Wieferich ranks with k>K_C(d) alone must already be Behrend: otherwise intersect the two positive avoidance sets (and ordinary-owner positive avoidance), contradiction. This conclusion uses an explicit weaker-than-GRH strip assumption; under GRH it follows as well. No claim that high-index ranks are non-Behrend, no unconditional exclusion of depth-two W primes, no full result for fixed-shift #1102.

The initial critical coefficient √2 log2 arises from the elementary upper LIL constant √2 for independent prime incidence, not from any assertion of optimality. The proof permits all C strictly larger than this constant. No priority claim; the novel refinement is the actual rank multiple upper bound using Haar weighting, a maximal Chernoff bound, and Kubilius transfer while retaining uniform natural density.

## 6. Stronger upper-class cutoff at exact leading constant, any b>3/2

The full conclusion strengthens to the following larger cutoff, for any fixed b>3/2:
    U_b(L)=√{2L(log log L+b log log log L)},
    K_b^sharp(d)=exp{exp[β*L(d)−(log 2)U_b(L(d))]}.
The uniform thin tail is O((log₄ T)^−κ) for some κ>0 depending on b (and constants also s,δ). All statements conditional on the same fixed strip. Since U_b(L)/B(L)→√2, this cutoff is eventually larger than every preceding cutoff with constant C>√2 log2. The proof below is an elementary upper-class argument with the sharp Gaussian log-log-log coefficient, independently of external LIL theorems. It makes no claim of sharpness of the arithmetic cutoff.

Choose 3/2<a0<a<b1<b. We prove a strengthened replacement for (4):
    P_Haar(∃Y≥T : Ω_Y(N)>L(Y)+U_a(L(Y)))
              ≪ (log₄ T)^−κ0,                                 (9)
with any sufficiently small κ0>0, e.g. κ0<(a0−3/2). Again M(Y)=Σ1/p=L(Y)+O(1), S(Y)=Σ(I_p−1/p), and H the total geometric higher-power contribution. The margin
    U_a(L)−U_a0(L) ≍_(a,a0) √L log log log L/√(log log L)
is positive, eventually growing (or bounded below uniformly for L≥L(T) by a constant times its value at L(T)). Markov with E H<∞ therefore shows H exceeds a suitably small fraction of this margin for L≥L(T) with probability smaller than any fixed negative power of log₄T. The O(1) mean shift is negligible, since derivatives of U_a0(L) are O(√(log log L/L)) for large L. Outside this H exception, a crossing of (9) implies S(Y)≥U_a0(M(Y)).

Use a finer variance grid M_j=exp(j/log j) for integers j≥3. Its ratio M_(j+1)/M_j=1+O(1/log j). As U_a0 is increasing eventually, a crossing with M(Y) in [M_j,M_(j+1)] implies max S over all sites with M≤M_(j+1) is at least u_j=U_a0(M_j).

We need the Gaussian prefactor in the maximal probability bound. Let S_N be any finite centered partial sum of the odd-prime Bernoulli indicators, and τ the first site S≥u≤∞. Conditional on τ≤N and the past, the remaining centered independent Bernoulli sum Z has probability at least 1/16 of being ≥−2, uniformly in the remaining indices. To prove this: write V=E Z². For V<1, Chebyshev gives ≥3/4 (also true for V=0). For V≥1, independence and |individual centered variables|≤1 give E Z⁴≤V+3V²≤4V². Hölder interpolation gives E|Z| ≥ V^(3/2)/(E Z⁴)^(1/2)≥√V/2. Since E Z=0, E Z_+≥√V/4. By Cauchy, E Z_+≤√(V P(Z>0)), so P(Z>0)≥1/16. Conditional on the first crossing, endpoint S_N≥u−2 with ≥1/16 probability. Therefore
    P(max_{sites≤N} S≥u) ≤16 P(S_N≥u−2).                       (10)

For the terminal tail put M=Σ_{p≤N}1/p. Exponential tilting by λ∈(0,1] gives a product of Bernoulli probabilities θ'_p=θ_p e^λ/(1−θ_p+θ_p e^λ), θ_p=1/p≤1/3. Thus tilted variance V'≍M. Each atom of the uncentered sum under the tilted law has probability O(M^−1/2): by Fourier inversion of the integer sum the integrand modulus is ≤exp(−2V' sin²(t/2)), whose integral on [−π,π] is O(V'^−1/2). The same bound holds for atoms of the centered lattice, with step 1. Since log E e^(λ S_N)≤M(e^λ−1−λ)=½ Mλ²+O(Mλ³), summing the tilted tail atoms with weights e^(−λ S_N) gives, for v>0, λ=v/M≤1,
    P(S_N≥v) ≪ (λ√M)^−1 exp{−v²/(2M)+O(v³/M²)}.
(The geometric sum is ≤O(1/λ).) This bound will only be used when λ√M≫1.

For the terminal site with largest M≤M_(j+1), its M differs from M_(j+1) by at most 1 (each increment ≤1/p). Apply the bound with v=u_j−2; it differs insignificantly from u_j. Here v/√M ≍√log j and v³/M²=o(1). Direct calculation gives
    u_j²/(2M_(j+1))
    = (M_j/M_(j+1)) [log log M_j + a0 log log log M_j]
    = log j + (a0−1)log log j + O(1),
because log log M_j=log j−log log j, log log log M_j=log log j+o(1), and the ratio differs from one by O(1/log j). Equations (10) and the terminal tilt therefore bound the j-th maximal crossing event by
    O(1/[j (log j)^(a0−1/2)]).
This is summable precisely for a0>3/2. For Y≥T start the sum at j_T with M_j≈L(T); log j_T ≍ log log L(T)=log₄ T. Partial summation of the elementary j-series yields (9), since its exponent exceeds one. No continuity issue: only sites where the prime indicators are updated need be considered; when Y moves between primes, Ω_Y stays constant and the threshold is increasing.

Now repeat §§1–4 with K_y=exp(exp(β*L−(log2)U_b1(L))). The margin between b and b1 absorbs the O(1) change in L across a block, so K_b^sharp(d)≤K_y there. K_y=y^o(1) as before; weighted bounds (2), (3), and (7) hold with C1 B(L) replaced throughout by (log2)U_b1(L). On the typical Haar event Ω_Y≤L(Y)+U_a(L(Y)), the hit probability for each block is
    ≪ exp[−(log 2)(U_b1(L)−U_a(L))+O(1)].
The difference is ≍√L log log log L/√(log log L), hence its decay sums over the log-dyadic blocks and is much smaller than any log₄-tail power. The exceptional Haar events are controlled by (9), and the Kubilius transfer is unchanged.

For the high ranks in the finite-X transfer, replace the typical cutoff Ω(m)≤L_X+A B(L_X) by Ω(m)≤L_X+U_a(L_X). The same nonnegative divisor expansion bound with λ=U_a(L_X)/L_X gives exceptional probability
    ≪ exp[−log log L_X−a log log log L_X+O(1)],
which is smaller than any fixed negative log₄ X power. Indeed the mgf remainder O(U_a(L_X)^3/L_X²)=o(1). For the O(log u) relevant large-rank blocks, L_X−L≤log(2u), u=L_X. The derivative bound U_b1'(L)=O(√(log log L/L)) shows that U_b1(L_X)−U_b1(L)=o(1) uniformly there. The replacement of (8) is therefore
    ≪ exp{log 2 (L_X−L) − (log 2)(U_b1(L_X)−U_a(L_X))+o(1)}.
The positive margin U_b1−U_a≫log L_X, hence the high ranks after summing blocks remain negligibly small; low ranks use Kubilius exactly as before. This completes the uniform natural-density tail at K_b^sharp with κ>0 and all B-free consequences. The exact order and actual-owner assumptions are unchanged.
