# Adaptive randomized anchor hierarchy for reduced native cover by direction factor counts

*AI-assisted proof note, 29 December 2026; independently internally checked.* New targeted necessary conditions for actual eventual-bad covers at reduced or small h. This improves [preceding fixed rough cutoff proof](dyadic-low-h-rough-cover-prime-order-dichotomy.md) via fractional/randomized anchor choice with an inexpensive universal predecessor closure, and controls direction factor-count profiles. Not a fixed-shift squarefree-infinitude theorem.

Keep a≥2, coprime c≠0, genuine nonzero squarefree anchor a^{n0}+c, b=−c/a^{n0}, all notation of the preceding low-h dichotomy proof. For every native square owner p define h_p=d_p/τ_p (d_p=ord_p(a), τ_p=ord_{p²}(b)=ord_p(b)). It is the fixed actual gcd at all contacts. Let Ω(τ) count prime factors with multiplicity and ω(τ) count distinct. In particular h=1 and Ω(τ)=1 means an actual reduced native square owner of PRIME full base order (hence p² divides Φ_τ(a) and homogeneous Φ_τ(b)).

Suppose eventual nonsquarefreeness, and take prefix endpoints N with B=N/(1+C(N))→∞, L=log B. Fix any 0<θ<θ'<1. Let H0=o(L) be arbitrary positive cutoff ≥1, and choose Q0=o(L) with Q0≥H0 and Q0=L/f, f→∞ arbitrarily slowly, log f=o(log L), in particular Q0≫√L. Put z=floor(2θL). Let P_low(N) be the finite bank of distinct actual native owners by N with h_p≤H0, of size K.

**Adaptive theorem.** There exists an actual anchor multiplier H≤B^{θ'} (depending on the genuine prefix inventory) and M=floor((N−n0)/H)→∞ such that all p≤Q0 and every coefficient-free prime p|H are frozen against square ownership. Define Z_need to count nonsquarefree rows t=H m with neither an ordinary owner nor any native h≤H0 owner (so need native h>H0). Then
    1−Z_need/M−o(1)
       ≤ (1+o(1)) Σ_{p∈P_low(N)} 1/[z^{ω(τ_p)} Q0^{Ω(τ_p)−ω(τ_p)}].       (A)
All error terms on left uniform along given subsequence (fixed a,c,n0,θ,θ′); right multiplicative error only.

Consequences for a pure low-h or reduced cover, meaning every sufficiently late original row admits ordinary or low-h native ownership (if H0 varies, sufficient h bound on the actual anchored rows or original prefixes). Equivalently assume Z_need/M→0 on anchors produced. 
(i) K≥(2−o(1))L by all τ>1 and bound ≤1/z per summand, taking θ→1; strict h=1 case H0=1.
(ii) If K=o(L²), then PRIME normalized direction owners already number ≥(2−o(1))L. Indeed choose Q0=o(L), Q0≥H0, Q0≫K/L and Q0≫√L; allowed f arbitrarily slow. Composite τ weights ≤1/(z Q0), total o(1); prime τ weights ≤1/z. Thus if almost all low-h bank has composite directions, pure cover forces K not o(L²) (more precisely for K_prime=o(L), liminf K/L²>0 via subsequence contradiction). This is a specific necessity of many reduced native prime orders unless inverse-square log-growth inventory already large.
(iii) If every τ in low-h bank has at least j distinct prime factors for fixed j≥1, then K≥(2−o(1))^j L^j. More generally only owners with ω(τ)≥j have RHS contribution ≤K_j/z^j. If every τ has Ω(τ)≥j (allowing prime powers), then pure cover forces liminf K/L^j>0: otherwise choose Q0=o(L), Q0≥H0 with Q0≫(K/L)^{1/(j−1)} if j≥2, and high-Ω RHS≤K/(z Q0^{j−1})=o(1), contradiction. Even for mixed banks, this bound shows that if K=o(L^j), directions with Ω≥j can be ignored completely in (A) by selecting Q0 accordingly. No distribution assumption on bank, adaptive selection only uses fixed genuine prefix inventory.

**Pure recurrent variant without prefix-count assumption.** Suppose for all sufficiently late rows n≤N (for all large N or along a subsequence), each admits native low-h owner p with d_p≤N^α, fixed 0<α<1. Use L=log N and K bank of only actual low-h native owners with d≤N^α. Choose θ<θ'<1−α. Same H≤N^{θ'}, M∼N/H≫N^α. Therefore all relevant compressed periods s_H≤d≤N^α=o(M), and each owner count M/s_H+1≤(1+o(1))M/τ_p uniformly. No C(N)/M assumption or ordinary contribution since pure native low-h recurrent cover is given. Formula (A) holds with left 1−o, yielding (i) K≥(2(1−α)−o)log N, (ii) if K=o((log N)^2) same lower bound on PRIME direction bank, (iii) factor-count exponent j results with constant (2(1−α))^j for ω case, and positive liminf for Ω case. These are actual recurrent-cover constraints, not a proof all owners must be recurrent/low-h.

## Proof

### 1. Cheap universal predecessor closure

H must not create uncontrolled ordinary primes dividing the anchor multiplier. We build a fixed preparatory multiplier H_base:

- Include all powers ℓ^e≤z with primes ℓ≤Q0 (if z not integer use floor), and if necessary one extra factor ℓ when ℓ≤H0 to ensure ℓ^{vℓ(H_base)}>H0 for EVERY ℓ≤Q0 (in fact if ℓ>H0 first power suffices). Cost log product ≤ψ(z; primes≤Q0)+θ_cheb(H0) ≪ Q0+√z log z=o(L). This includes lcm(1,...,⌊Q0⌋), so all p≤Q0 already frozen.
- Include every prime q>Q0 which divides p−1 for some prime p≤z. Since Q0≫√z, such q occurs to exponent1. This set costs o(L) in log product. To see it, p=dq+1 with d≤z/Q0=O(f), q>Q0. The standard uniform two-linear-form upper sieve ([uniform two-linear-form sieve](shifted-smooth-prime-exponents-actual-square-sieve.md), §1; plus sign same root counts) bounds number of such q for each d by ≪(z/d) (d/φ(d))/log² Q0. Here interval length ≍z/d≥Q0, logs comparable log z, both primes exceed interval^1/20. For odd d count zero except trivial p=2; even d standard. Summing over d uses Σ_{d≤O(f)} (d/φ(d))/d≪log(2f), by elementary divisor identity. Thus total number ≪ z log f/(log z)^2 and log product ≪ z log f/log z=o(L). Counting all pairs overcounts harmlessly.

Consequently for EVERY prime p≤z, p−1|H_base: its small prime powers are in first part, large prime factors in second. In particular this closes all new large-prime predecessors at once (no recursive closure charge). Every prime factor of H_base is ≤z. If any p coefficient-free divides H_base, or later is added with p≤z, then p and p−1 both divide final H and are coprime, hence ord_{p²}(a)|H. Such p is frozen because squarefree anchor means b≠1 modp². Ordinary owners not dividing H therefore preserve their full wild p-factor in compressed period, and all p≤Q0 cannot be owners.

### 2. Independent random addition and mass expectation

For each prime ℓ∈(Q0,z] independently add it to H_base with probability f_ℓ=1−ℓ/z. (Can skip ℓ already in H_base; including them as random costs only overestimate.) Let cost S=Σ selected ℓ logℓ. By PNT partial summation,

    E S=Σ_{Q0<ℓ≤z}(1−ℓ/z)logℓ ≤ (1/2+o(1))z=(θ+o(1))L,
    Var S ≤ Σ_{ℓ≤z}(logℓ)^2 ≪ z logz=o(L²).

As log H_base=o(L), Chebyshev gives Pr(log H≤θ′L)=1−o(1). This remains true for any admissible slowly growing f (rounding z irrelevant).

For each bank p, τ_p>1. If any ℓ≤Q0 divides τ_p, preliminary high powers force h_p>H0 on t=Hm, so p killed. If any selected random ℓ divides τ_p, then ℓ>Q0≥H0 and h_p≥ℓ>H0, likewise killed. Therefore the expected remaining possible-owner reciprocal mass per p is bounded by

   (1/τ_p) ∏_{ℓ∣τ_p, Q0<ℓ≤z} (ℓ/z)  ≤ 1/[z^{ω(τ_p)} Q0^{Ω(τ_p)−ω(τ_p)}].

The product formula applies to τ Q0-rough only (otherwise mass zero). For a factor ℓ^e with ℓ≤z, multiplying survival probability ℓ/z by reciprocal ℓ^{−e} gives 1/(z ℓ^{e−1})≤1/(z Q0^{e−1}); for ℓ>z its own reciprocal ≤same bound. Universal closure may kill more, so this is an upper bound. Let X_res be random sum of 1/τ over the bank with no prime factor of τ included in H (or simply over survivors of mandatory high-small and independent additions). Every actual low-h owner on t=Hm is included: h_p≤H0 and τ factor in H forces contradiction because all small primes≤Q0 have high power, large primes>H0. Thus E X_res ≤ explicit RHS sum. Conditioning on good-cost event of probability1−o, choose one outcome with X_res≤E X_res/(1−o). No independence between cost and survivor mass required.

### 3. Actual cover inequality

For chosen H, (log H≤θ'L); in prefix-sublinear regime M∼N/H→∞ and C(N)/M=O(B^{θ'−1})=o(1). Ordinary p∤H have compressed period containing p·ord_p(b), all p>Q0, so total ordinary recurring mass S_b(Q0)=o(1) from previous anchor sieve; count rounding errors across ordinary and low native ≤C(N). Native low-h p has compressed period d_p/gcd(d_p,H)≥τ_p and is in survivor bank, so contribution ≤M/τ_p+1. Eventualbad coverage yields 1−o≤Z_need/M+S_b(Q0)+C(N)/M+X_res. Insert the conditional expected-mass inequality proving (A).

If pure recurrent variant: H≤N^{θ'} with θ'<1−α so M≫N^α; for each owner with d≤N^α, count ≤M/s+1≤(1+o)M/s≤(1+o)M/τ uniformly. No count rounding terms needed, pure recurrent native demand 1−o≤(1+o)X_res. This proves stated variants.

Consequences follow algebraically. Since Ω≥ω≥1 and Q0<z, each individual weight ≤1/z, giving (i). For composite τ, Ω≥2; weight ≤1/(z Q0) regardless ω. If K=o(L²), can choose admissible Q0=o(L) tending sufficiently close to L that K/(L Q0)=o(1); all other requirements still met. Then only prime τ weight ≤1/z matters. For ω≥j, weight ≤1/z^j; for Ω≥j, weight ≤1/(z Q0^{j−1}), and K=o(L^j) permits Q0 sufficiently near L to make aggregate o. Take θ arbitrarily close1 (or 1−α in recurrent variant) AFTER limits for constants.

This is an unconditional covering-mass inequality using actual rational membership, fixed squarefree anchor, native direction orders, and one-step predecessor closure. It places a polynomial-in-log-prefix-growth hierarchy on genuine reduced/small-h native period banks and specifically forces prime direction proliferation for near-quadratic-sparse bank. No prefix sublinearity, native prime sparsity, or squarefree infinitude proved.
