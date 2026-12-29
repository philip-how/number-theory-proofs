# Random valuation-unit CRT anchors remove the overlap loss in the native-cover count

29 December 2026. AI-assisted proof, independently internally checked. This strengthens the [rough-multiplier unrestricted anchor](dyadic-rough-multiplier-unrestricted-native-cover.md). It preserves the sharp leading 2 log B lower count even when ALL actual complementary orders h overlap their target directions, and imposes many distinct prime directions in efficient banks. It is a quantified necessary condition on original fixed-shift recurrent cover, not a squarefree-infinitude proof.

Use the same fixed a,c,n0,b, true prefix count C(N), native p, d_p,τ_p>1,h_p=d_p/τ_p and B=N/(1+C(N))→∞, L=log B as in the preceding note. All native owners are actual p² divisors of original rows, and all have gcd(d_p,t)=h_p at hits, t=n−n0. No restriction on h, d or overlap is made.

## Statement

Fix constants 0<ε<θ<1. Set

    Q=floor(2(θ−ε)L),
    z=floor(γ L/log L),
    Q_all=floor(κ L/sqrt(log L)),

with γ,κ sufficiently small positive constants depending on the fixed data and ε. Thus sqrt Q<z<Q_all<Q for large L. A selected native prefix bank P(N) may contain arbitrary genuine owners.

There is an adaptive integer H supported on primes ≤Q, and an adaptive squarefree CRT modulus P_* supported on primes ≤Q, with H P_*≤B^θ, and a single reduced multiplier residue m≡m_* mod P_*. The rows t=Hm, 1≤m≤M=floor((N−n0)/H), m≡m_* mod P_* have R=(1+o(1))M/P_* members. On these rows ordinary owner fraction=o(1), and every native owner with τ≤Q_all, or with prime-power τ=ℓ^e≤Q and e≥2, is excluded. The selected native coverage is at most

    #{rough CRT rows covered by P(N)}/R
      ≤ (1+o(1)) Σ_{p∈P(N)} W(p) + o(1),                      (A)

with the following compatible upper weights:
    
    W(p)=0                      if τ_p≤Q_all;
    W(p)=0                      if τ_p=ℓ^e≤Q, e≥2;
    W(p)≤1/Q                   if τ_p is prime;
    W(p)≤(8/z)^ω(τ_p)/(τ_p/rad τ_p)  for every other τ_p.     (B)

These weights imply, for an eventually nonsquarefree family and a pure selected cover (i.e. all but o(R) of these rows have an ordinary or selected native owner):

1. Every arbitrary-h pure native bank has at least (1−o(1))Q actual native primes. Since θ can approach 1 and ε approach 0, the unrestricted universal pure cover count is ≥(2−o(1))log B, the same leading lower constant previously available only for small/coprime complementary orders.
2. If K=#P(N)=o(L^(3/2)/log L), then at least (1−o(1))Q actual native primes have PRIME direction τ_p>Q_all. Indeed all composite directions contribute o(1). Taking θ↑1 and ε↓0 yields (2−o(1))log B actual prime-direction owners. A conditional factor hierarchy also holds if all surviving directions have at least j≥2 distinct primes: K≥(1−o(1))(z/8)^j.
3. If total bank size K≤C L for a fixed C, any pure selected cover also requires ≫_C L/log L DISTINCT rational prime target orders among τ_p (indeed already among τ_p≤A_C L, where A_C is a sufficiently large fixed constant). This additional conclusion uses an alternative deterministic choice of CRT set in §5.

If instead every late row n≤N has an ordinary or selected native square owner whose FULL period ord_(p²)(a)≤N^α for fixed α<1, all pure recurrent conclusions hold without C(N) sublinearity, with L=log N, θ<1−α. In particular the leading unrestricted count and, under the same efficient-bank premise, prime-direction count are ≥(2(1−α)−o(1))log N. No assertion is made that this recurrent-period hypothesis holds.

## 1. Exact phase labels and low-order forbidden inventories

For any actual native p, let s_p be the genuine exponent phase modulo d_p with a^{s_p}=b mod p². Then gcd(d_p,s_p)=h_p. If ℓ|τ_p, put u=v_ℓ(h_p)<v_ℓ(d_p). The actual phase fixes the unit label w=s_p/ℓ^u mod ℓ ∈F_ℓ^*: this is independent of the representative. At each such ℓ, a row with t valuation V_ℓ and specified unit part w_ℓ modulo ℓ can be a hit only if the ordered pair (V_ℓ,w_ℓ) equals (u,w). If ℓ∤τ_p, any hit instead needs V_ℓ≥v_ℓ(h_p) (when t's unit part is specified); there is no unit label needed.

Build a finite forbidden pair set U_ℓ from all actual native prefix p with ℓ|τ_p satisfying either τ_p≤Q_all or τ_p an ℓ-power ≤Q. For a pair (u,w) there choose one actual p carrying it. The chosen primes are distinct for distinct pairs at a fixed ℓ. Such p satisfies ℓ^{u+1}|d_p|p−1, giving (u+1)log ℓ≤log p. If K distinct pairs are listed, at most ℓ−1 have each value u. The minimum of the sum of their weights u+1 is at least K²/[2(ℓ−1)] (fill low u levels first, or use the triangular sum), hence

    K² log ℓ/[2(ℓ−1)] ≤ Σ_{chosen p} log p.

In the first low-order bank each fixed τ contributes log mass ≤log|numerator(b^τ−1)|≪_b τ, so for ℓ|τ≤Q_all the total is O_b(Q_all²/ℓ), giving K_ℓ^all≪_b Q_all/sqrt(log ℓ). In the prime-power bank, Σ_{j:ℓ^j≤Q} ℓ^j≤2Q, so log mass O_b(Q), giving K_ℓ^pow≪_b sqrt(Qℓ/log ℓ). These hold uniformly in N; when a bank is empty use count zero. Therefore |U_ℓ|≤K_ℓ^all+K_ℓ^pow and

    Σ_{ℓ≤Q} [|U_ℓ|/(ℓ−1)] log ℓ
      ≪_b Q_all sqrt(log Q_all) + Q/sqrt(log Q).             (1)

For the first sum use dyadic Chebyshev, Σ_{ℓ≤X}sqrt(logℓ)/ℓ≪sqrt(log X). For the second use Σ_{ℓ≤X}sqrt(logℓ/ℓ)≪sqrt(X/log X) as in the previous note. The first cost is made arbitrarily small O(κ L) by κ; the second is o(L) even with Q comparable to L. This is the arithmetic inventory that makes full leading-constant recovery possible.

## 2. Cheap predecessor closure, random CRT participation and hard budget on good-cost anchors

Use the [cheap predecessor closure](dyadic-overlap-sensitive-native-cover-anchor.md), §1 of its proof, with its cutoff z replaced here by Q: choose Q0=Q/f with f→∞ arbitrarily slowly, Q0≫sqrt Q and log f=o(log Q) (e.g. f=loglog Q). It gives H_base supported on primes ≤Q with log H_base=o(Q), containing every p−1 for primes p≤Q and every prime p≤Q0 itself. For completeness the construction includes all prime powers ≤Q on primes≤Q0 (cost O(Q0+sqrt Q logQ)=o(Q)). Add every prime ℓ>Q0 which divides p−1 for some prime p≤Q. Such ℓ occurs to exponent one; p=dℓ+1, d≪f. The standard uniform two-linear-form upper sieve bound used in that prior proof gives O(Q log f/(log Q)^2) possible ℓ (log product o(Q)). Thus p−1|H_base for all p≤Q. This is an already audited lemma; no primality distribution assumption beyond that upper sieve is needed. Write B_ℓ=v_ℓ(H_base).

Independently at every prime ℓ≤Q select CRT participation I_ℓ: deterministically I_ℓ=1 for ℓ≤Q_all, and otherwise with probability 1−ℓ/Q (I_ℓ=0 allowed). Independently of these selectors prepare optional pair choices at every ℓ, and use them only when I_ℓ=1. Put J_ℓ=max(1,floor(z/ℓ)). In the consecutive integer levels V≥B_ℓ, call a level good if at least (ℓ−1)/2 unit labels w∈F_ℓ^* have (V,w) outside U_ℓ. Each non-good level excludes more than (ℓ−1)/2 labels, so there are at most 2|U_ℓ|/(ℓ−1) bad levels. Use the FIRST J_ℓ good levels, choose uniformly among all their allowed pairs, and put (V_ℓ,w_ℓ) equal to this choice when selected. The choice list contains at least (ℓ−1)J_ℓ/2 pairs, so any particular pair has conditional probability ≤2/[(ℓ−1)J_ℓ]. The maximum V_ℓ is ≤B_ℓ+J_ℓ−1+2|U_ℓ|/(ℓ−1); note there is no extra +1 cost per prime. If I_ℓ=0, set V_ℓ=B_ℓ and impose no unit label.

Set H=∏_{ℓ≤Q}ℓ^{V_ℓ}, P_*=∏_{ℓ:I_ℓ=1}ℓ. Every realization of H has

    log H ≤ log H_base + Σ(J_ℓ−1)logℓ + 2Σ |U_ℓ|logℓ/(ℓ−1)
          ≤ o(L)+O(z log z)+O(Q_all sqrt(log Q_all)).

With γ,κ small, this is ≤(ε/3)L for all large L. Meanwhile expected log P_* is

    Σ_{ℓ≤Q}(1−ℓ/Q)logℓ + Σ_{ℓ≤Q_all}(ℓ/Q)logℓ
      = Q/2+o(Q)=(θ−ε+o(1))L

by the PNT; the mandatory small-prime correction is O(Q_all)=o(Q). Variance O(Q log Q)=o(L²) by independent selectors. Hence the good-cost event H P_*≤B^θ has probability 1−o(1).

For each selected ℓ choose m_* modulo ℓ equal to w_ℓ times the inverse of H/ℓ^{V_ℓ} (an ℓ-unit). CRT gives one reduced m_* modulo P_*. Then t=Hm at m in this class has EXACT prescribed t valuation and unit label at every selected prime. This CRT adjustment is needed because other random valuation factors of H cannot be ignored. Unselected primes have no such constraint. On good cost R=M/P_*+O(1) uniformly, and

    C(N) P_*/M ≪ C(N) H P_*/N ≪ B^(θ−1)=o(1),
    P_*/M=o(1).                                             (2)

All selected primes are ≤Q. If p≤Q0, H is a multiple of p(p−1), so all p² owner contacts are frozen away by the actual squarefree anchor (and p=2 similarly). More generally if p≤Q divides H, p−1|H_base ensures p(p−1)|H, so the same freezing holds.

## 3. Expected native CRT coverage and exact phase suppression

For a compatible native p, m is in one residue class modulo s=d_p/gcd(d_p,H). At a selected prime ℓ, compatibility implies v_ℓ(s)=v_ℓ(τ_p) if ℓ|τ_p, and 0 otherwise, by the valuation constraints of §1. At all primes s≥τ_p. Intersecting this residue class with m≡m_* mod P_* gives at most M/lcm(s,P_*)+1 rows, so relative main term

    gcd(s,P_*)/s ≤ [1/τ_p] ∏_{ℓ≤Q,ℓ|τ_p,I_ℓ=1}ℓ.          (3)

Incompatibility means zero contribution. At a selected ℓ|τ_p, the phase pair must match, with probability at most q_ℓ(p)=2/[(ℓ−1)J_ℓ], and zero if the pair belongs to U_ℓ. These local pair choices and selector decisions are independent across primes. Ignore all other constraints (which can only reduce main term). The expected main contribution of a native p is at most

    [1/τ_p] ∏_{ℓ≤Q,ℓ|τ_p} [(1−ρ_ℓ)+ρ_ℓ ℓ q_ℓ(p)],         (4)

where ρ_ℓ=P(I_ℓ=1). This symbolic main bound holds unconditionally over random anchors even before the good-cost event; the rounding comparison (2) is used only on good cost.

For ℓ≤z, ρ=1, J=floor(z/ℓ)≥z/(2ℓ), and a local factor of (4) including 1/ℓ^e from τ is at most 8/(z ℓ^{e−1}). For z<ℓ≤Q, J=1, bracket ≤4, hence factor ≤4/(z ℓ^{e−1}). For ℓ>Q, τ denominator yields factor ≤1/(z ℓ^{e−1}). This proves the general weight in (B).

Every ℓ≤Q_all is necessarily selected. All τ≤Q_all are killed by their forbidden pairs. Every composite prime power τ=ℓ^e≤Q has ℓ≤sqrt Q<z and is also killed. For prime τ=ℓ≤Q, its required pair is forbidden by the prime-power bank, so if selected there is no hit; if random participation is allowed the expected weight is ≤(1−ρ_ℓ)/ℓ=1/Q, and if mandatory selected it is zero. Prime τ>Q has direct weight ≤1/τ<1/Q. These are the sharp weights (B).

## 4. Ordinary main-term control, selection, and recurrent counts

For ordinary p, let d=ord_p(a), τ'=ord_p(b) and h'=d/τ'. Any true p² hit has the tame phase modulo d and full period p d. If p≤Q and divides H, it is frozen by §2. Thus any possible ordinary hit has p∤H. At selected primes ℓ≠p, the tame phase constraints of §1 apply with τ',h'. The compressed period now s=p d/gcd(d,H)≥pτ', and its selected tame small-prime factors are precisely those of τ'. If p>Q, its own wild factor is never in P_*. If Q0<p≤Q is selected in P_*, a compatible p must have V_p=0, and the full actual phase modulo p d must be a p-unit; it fixes a unit label w_p modulo p. If that phase is divisible by p, the selected unit row cannot hit. The pair (0,w_p) has conditional matching probability ≤2/[(p−1)J_p] when selected. Here p is necessarily distinct from every divisor of d and τ', since d|p−1. Thus the p CRT factor in gcd(s,P_*)/s is canceled in expectation up to an absolute constant (unselected p incurs no such factor). Additional conditions, including freezing and all forbidden pairs, only reduce the count.

It follows that expected ordinary relative main term is bounded by

    O( Σ_{p>Q0} 4^ω(τ')/[p τ'] ),

over all primes where b is a unit, even if a particular p is not an actual ordinary prefix owner. Indeed the selected tame-factor mixtures in (4) are ≤4 and the separate wild-factor mixture is O(1); for unselected or p>Q neither has an extra factor. For any fixed η∈(0,1), standard elementary divisor bound 4^ω(τ')≪_η (τ')^η holds (small primes contribute a fixed constant and each large prime factor absorbs 4). As proved by the short-order product count in the previous theorem, for p∈[X,2X] those with τ'≤X^(1/3) number O_b(X^(2/3)/log X), giving total weighted O_b(X^(-1/3)/log X) using only τ'≥1. The others contribute O(X^(-(1−η)/3)/log X). Summing dyadically shows the ordinary expectation tends to zero with Q0→∞, independently of any unknown global Wieferich sparsity.

Condition now on good cost and the event that ordinary symbolic main total is o(1), e.g. threshold square root of its unconditional expectation. Markov and §2 show this combined event has probability 1−o(1). Conditional mean of the nonnegative selected main sum is at most its unconditional bound from (4) divided by this probability. Choose a realization with selected main at most that conditional mean. On this good event every actual row count compares to its main with total relative error o(1) by (2), because roundings are at most one per actual prefix prime. Then (A) follows, and ordinary actual coverage is o(1). This also proves separate ordinary fraction control, not merely a combined expectation.

If the original family eventually nonsquarefree, except finitely many rows, a pure selected cover must therefore satisfy 1−o(1)≤(1+o(1))Σ W(p). Every W(p)≤1/Q for large L: for prime directions this is (B), composite prime powers not killed have τ>Q and τ/radτ≥sqrt Q, so W≤8/(z sqrt Q)=o(1/Q), and others ≤64/z²=o(1/Q). Thus K≥(1−o(1))Q. As θ∈(0,1), ε>0 arbitrarily near 1,0 independently of the chosen asymptotic sequence, this gives liminf K/L≥2. If K=o(L^(3/2)/log L)=o(z sqrt Q), composite weights sum o(1), so the same lower count must already come from prime τ>Q_all. For higher distinct-factor hierarchy use the general factor weight. If not a pure cover, any deficit in ΣW must be accounted for by rough CRT rows with unselected native owners; no conclusion about singleton owners follows.

In the pure recurrent variant choose θ<1−α and L=log N. Good cost gives M/P_*≫N^(1−θ) while every compatible compressed period s≤N^α for eligible owners. Each relative rounding P_*/M=o(1/s) uniformly, so it is multiplicatively o of its relative main gcd(s,P_*)/s; thus all expectation and conditioning arguments carry with no global prefix count. Ordinary expected main still o1, and the resulting liminf count constant is ≥2(1−α) by choice of θ. No upper period bound is inferred unconditionally.

## 5. Distinct prime directions for near-linear native banks

Assume K≤C L for a fixed positive C. Pick a fixed A>4C and set Q'=floor(A L), z=floor(γ L/log L) as before. Suppose the number of distinct rational prime directions τ_p≤Q' among selected actual native p is at most δ L/log L, with small fixed δ>0. Construct an alternative CRT bank with all primes ≤z and all these distinct prime directions ≤Q' selected DETERMINISTICALLY, and all other primes unselected. Use cheap predecessor H_base up to Q' (cost o(L), since A fixed). Forbid the phase pairs of all actual native owners with prime-power directions τ≤Q'; their skipped-depth cost is O(Q'/sqrt(log Q'))=o(L) by the same arithmetic inventory (1) with no first low-order bank needed. For every selected prime use the first J good levels and optional uniform pair choice as in §2 (with deterministic selectors). The H cost is O(γ L)+o(L); the CRT modulus has logarithm ≤O(z)+δ L/log L·log Q'≤(δ+o(1))L. Thus H P_*≤B^θ for small enough γ,δ, with any fixed θ<1 (or θ<1−α in pure recurrent case).

Ordinary main expectation is still o(1) by §4 using Q' and its predecessor cutoff. All prime directions τ≤Q' in the selected owner bank are killed exactly, and all τ=ℓ^e≤Q', e≥2 are killed because ℓ≤sqrt Q'<z. For other composite directions the same general bound W≤(8/z)^ω/(τ/radτ) holds: primes ≤z are selected with their uniform pairs, selected larger primes have bracket ≤4, unselected larger primes contribute just 1/ℓ^e. Therefore total composite coverage main is o(1) since K=O(L), and every remaining prime direction τ>Q' contributes ≤1/τ≤1/Q'. Total expected selected main ≤K/Q'+o(1)≤C/A+o(1)<1/4. Conditioning on ordinary small main and summing remainder as above contradicts a pure recurrent cover. Hence for fixed C one must have >δ L/log L distinct prime τ≤A L. This is a genuinely distinct-order conclusion, not a bound counting the same order repeatedly. It does not require any upper bound on how many primes can share a given τ beyond the actual forbidden-pair height inventory.

The cheap predecessor and CRT construction handles all shared-order-overlap patterns; the main remaining gap is controlling prefix first-hit/large-period owners or establishing an upper bound that contradicts these actual native bank growth demands. No such bound is proved here.


## 6. Improved deterministic low-order screen by least-prime assignment

The first threshold Q_all can be strengthened to

    Q_all=floor(κ L/loglog L),

for sufficiently small fixed κ, with every conclusion and the sharp leading 2 log B unchanged. This loses only a double logarithm from scale L, rather than a square-root logarithm.

Modify the first forbidden-label bank (actual native τ≤Q_all) by assigning each such owner to ONE prime factor ℓ of its target order: choose its least prime factor, including ℓ=τ when τ is prime. For composite τ the assigned prime satisfies ℓ≤sqrt Q_all, and τ=ℓ t with ℓ≤t≤T=Q_all/ℓ and no prime factor of t below ℓ. The elementary uniform rough-number upper sieve gives

    #{t≤T: no prime factor below ℓ} ≪ T/log ℓ   (T≥ℓ≥2).

For instance take all forbidden primes ≤min(ℓ/2,T^κ0) with sufficiently small fixed absolute κ0 and apply the interval Selberg upper sieve used in the earlier prime-lattice theorem; their Euler product gives ≪1/log ℓ since T≥ℓ. The ℓ=2 case is trivial. Consequently the total actual log-height inventory of composite low orders assigned to ℓ is

    Σ_{assigned p} log p ≤ C_b Σ_{assigned τ} τ
                        ≪_b Q_all²/(ℓ log ℓ).

Using the same distinct unit-pair triangle inequality K_ℓ² log ℓ/[2(ℓ−1)]≤Σ log p as in §1 gives K_ℓ≪_b Q_all/log ℓ for this composite bank. Thus its skipped-depth cost obeys

    Σ_{ℓ≤sqrt Q_all} [K_ℓ/(ℓ−1)] log ℓ
        ≪_b Q_all Σ_{ℓ≤sqrt Q_all} 1/ℓ
        ≪_b Q_all loglog Q_all.

The prime low orders, assigned to themselves, have Σ log p≪_bℓ at each ℓ≤Q_all, hence pair count ≪_bℓ/sqrt(log ℓ) and total skipped cost ≪_b Q_all/sqrt(log Q_all), by Chebyshev. The other (prime-power τ≤Q) forbidden bank from §1 is unchanged. Thus the new total forbidden-pair cost is

    O_b(Q_all loglog Q_all + Q/sqrt(log Q)),

and the first term is as small a fixed multiple of L as needed. Every assigned ℓ≤Q_all is still mandatorily selected, so its single forbidden pair eliminates the original owner, exactly as before; no need to forbid that owner at every other factor. The mandatory CRT cost correction remains O(Q_all)=o(L). Hence all preceding expected weights, good-cost conditioning, rounding, sharp first-order constant, prime-direction and distinct-order conclusions remain valid with this larger Q_all. This is a refinement of the genuine low-target-order screen, not closure of the residual large-period or first-hit branch.


## 7. Near-linear bank forces heavy distinct prime directions and low logarithmic heights

Assume the pure selected native/ordinary recurrent-cover hypothesis of this note and the efficient bank size K≤C L along the chosen sequence, with fixed C. Then there are fixed positive constants c_*,A,η,δ (depending on C, the fixed data and the admissible budget θ, not L) such that at least

    δ L/log L DISTINCT prime target orders ℓ∈[c_* L,A L]

each have at least η log L actual native bank primes p with τ_p=ℓ. In particular there are at least c_1 L such native primes (over these orders) with

    log p≤C_1 L/log L,     ord_(p²)(b)=ord_p(b)≥c_* L.          (7)

All are common-Wieferich to a and b, hence also to a and c in the original coprime integer family. Thus a near-linear pure recurrent cover requires at least ≫t log t genuine common-Wieferich contacts at logarithmic height t≍L/log L along the sequence. This is stronger than mere distinct-order proliferation and accounts for actual multiplicity and height simultaneously.

Proof. Choose fixed A>8C and retain the budget θ of the main theorem (θ<1−α in the pure recurrent variant). Set Q=θ L, z=floor(γ L/log L), and let the entire possible CRT prime support run to A L (enlarge A if needed). Call a prime direction ℓ∈[c_* L,A L] heavy if at least η log L selected native owners have τ_p=ℓ. Suppose the number of these heavy directions is smaller than δ L/log L. Construct a modified selector: include all primes ≤c_* L, and all the heavy ℓ≤A L, mandatorily. For the other primes ≤Q use probability 1−ℓ/Q as in §2; primes between Q and A L not already mandatory are not selected. Choose c_* and δ sufficiently small relative to θ; for large L we have z<c_* L. Predecessor H_base up to A L costs o(L), and we forbid all actual native phase pairs with prime-power τ≤A L as in §1 (the skipped-depth cost O(A L/sqrt(log(A L)))=o(L)). Use the same first J good levels with Jℓ=max(1,floor(z/ℓ)); extra H cost O(γ L)+o(L). The mandatory CRT groups cost at most (c_*+δ+o(1))L in log modulus (Chebyshev or PNT for ≤c_* L, and at most δ L/log L groups each costing log(A L)). Random selector component has mean ≤Q/2+o(L)=θL/2+o(L) and variance O(L log L). For small c_*,δ,γ the total H P_* is within the good-cost budget B^θ with probability 1−o(1).

The pair-matching, predecessor freezing and expected ordinary control of §§2–4 apply unchanged with the enlarged predecessor cutoff and this selector pattern. All native prime directions ≤c_* L or heavy in [c_* L,A L] are killed because their assigned prime is obligatorily selected and their pair forbidden. For all remaining prime directions τ_p≤A L, the expected relative weight is ≤1/Q: if τ_p≤Q the random selector kills when selected and otherwise leaves direct reciprocal ≤1/τ_p, with unselected probability τ_p/Q; if τ_p>Q the direct reciprocal is already ≤1/Q. The number of such light owners is at most η log L·π(A L)≪η A L by PNT. Their combined weight is ≤C_2 η A/θ. Prime directions τ_p>A L have total weight ≤K/(A L)≤C/A. All composite directions have total weight o(1): prime powers τ≤A L have ℓ≤sqrt(A L)<z and mandatory participation, hence are killed by the forbidden prime-power pairs; larger prime powers cost O(1/(z sqrt(A L))), and at least two distinct factors cost O(1/z²), all multiplied by K=O(L). These composite bounds do not require the all-low-order bank.

Choose η small enough that C_2 η A/θ<1/8. The total expected selected main is then <1/4+o(1) (since C/A<1/8); ordinary main remains o(1). Conditioning on good cost and small ordinary main, and applying the same uniform rounding (or pure recurrent multiplicative rounding), contradicts pure selected coverage of almost every adaptive CRT row. Hence there are at least δ L/log L heavy directions in the stated interval, as claimed.

For each such prime ℓ, every selected native p with τ_p=ℓ divides the fixed nonzero numerator of b^ℓ−1. Distinct primes give the exact height sum bound Σ_{p:τ_p=ℓ}log p≤C_b ℓ≤C_b A L. If the group has m_ℓ≥η log L owners, at least m_ℓ/2 have log p≤2 C_b A L/m_ℓ≤2 C_b A L/(η log L). Distinct ℓ groups contain disjoint primes because τ_p is uniquely determined. Thus the number of these moderate-height true native p is at least (δη/2)L up to integer endpoints, proving (7). Their τ_p is no smaller than cL; b is native because its order modulo p² equals its tame order, and a native by definition. Since b=−c/a^n0, the p-adic principal-unit conditions also imply c^{p−1}≡1 mod p². Taking t=C_1 L/log L yields t log t≍L. This yields the stated conditional common-W height lower bound, not an unconditional global count bound or resolution of any fixed shift.
