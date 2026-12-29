# Overlap-sensitive adaptive valuation anchor for actual native recurrent covers

29 December 2026. Unconditional necessary inequality for genuine native square-contact banks, tracking actual complementary order-overlap rather than requiring h small. Generalizes proofs/dyadic-adaptive-factor-count-native-cover-hierarchy.md. Not a squarefree-infinitude theorem.

Use fixed a≥2, gcd(a,c)=1,c≠0, genuine squarefree nonzero anchor a^{n0}+c, normalized b=−c/a^{n0}. For every odd native actual square owner p let d_p=ord_p(a)=ord_{p²}(a), τ_p=ord_{p²}(b)=ord_p(b)>1, h_p=d_p/τ_p=gcd(d_p,t) whenever t=n−n0 hits p². Define
    J_p=prod_{ℓ|τ_p} ℓ^{v_ℓ(h_p)}     (actual complementary overlap),
    E_p=J_p /(τ_p/rad τ_p).
In particular J_p=1 means gcd(h_p,τ_p)=1, regardless of how large h_p is. This includes every native squarefree base order d_p, not only the reduced h=1 branch.

Let C(N) count all actual prefix square owners and B=N/(1+C(N))→∞ along a chosen sequence, L=log B. Fix 0<θ<θ'<1, z=floor(2θL). Let P(N) be ANY selected subset of genuine native square owner primes by N; no h or order cutoff needed. Let Q0=L/f with f→∞ arbitrarily slowly, log f=o(log L), Q0≫√z. Then there exists adaptive genuine anchor H≤B^{θ'} and M=floor((N−n0)/H)→∞ such that, if original sequence eventually nonsquarefree and Z_need counts rows on t=Hm with no ordinary square owner and no owner in P(N),

    1−Z_need/M−o(1) ≤ (1+o(1)) Σ_{p∈P(N)} W_z(p),          (A)
    W_z(p)= (1/τ_p) prod_{ℓ|τ_p} min(1, ℓ^{vℓ(h_p)+1}/z)
          ≤ E_p / z^{ω(τ_p)}.

Here Z_need rows necessarily require unselected native owners, apart from finitely many squarefree original values; all statements hold for arbitrary finite actual prefix bank. In particular if (#P=K), all selected owners have E_p≤D and ω(τ_p)≥j, the adaptive residual cover fraction is bounded by (1+o)KD/z^j. Thus on each such anchor either the selected bank meets a factor-count growth bound or a positive fraction of actual rows need native owners with deeper overlap/lower factor-count than that bank. If K=o(L^j/D), almost every anchored row needs such a different native owner. This is a direct obstruction for the order-overlap part of the native recurrent cover.

For the special bank gcd(h_p,τ_p)=1 (h arbitrary), all previous reduced/low-h hierarchy consequences extend exactly: per surviving Q0-rough τ the refined bound
       W≤1/[z^{ω(τ)} Q0^{Ω(τ)−ω(τ)}]
holds, and all τ with any small factor≤Q0 are killed. Thus a pure coprime-complement native/ordinary cover (no actual row needs a native with gcd(h,τ)>1) has:
- at least (2−o)L genuine such native owners;
- if their total K=o(L²), at least (2−o)L have PRIME τ (base order d=hτ may composite but h coprime τ);
- at least (2−o)^j L^j such primes when all directions have ≥j distinct prime factors;
- liminf K/L^j>0 when all directions have at least j factors with multiplicity.
All apply in particular to a cover using ordinary and native SQUAREFREE base-order d. Failure of such growth forces a positive fraction of anchored rows to need a native whose complementary gcd and direction share a prime (hence native order contains that prime squared). This is stronger than saying merely "nonreduced h>1" necessary.

Pure recurrent variant: if for every sufficiently late original row n≤N there is an owner from selected P(N) with d_p≤N^α, fixed α<1, drop sublinear prefix assumption, set L=log N and choose θ<θ'<1−α. The same construction with d=o(M) gives (A)'s left 1−o(1), using uniform endpoint absorption. If cover is pure coprime-complement native, thresholds replace L by (1−α)L as in previous hierarchy. No assumption that such a cover exists.

## Proof

1. The identical cheap universal predecessor closure of previous proof supplies H_base of log cost o(L). Include all prime powers ≤z of primes≤Q0; then p−1|H_base for p≤z unless it has a prime factor q>Q0. Include every such large q from p−1 of any prime p≤z. Since Q0≫√z, exponent1 suffices; uniform two-linear-form upper sieve with p=dq+1, d≪f gives count ≪z log f/(log z)^2, log cost o(L). Thus p−1|H_base for every p≤z, all anchor factors≤z, and every coefficient-free p that divides final H will be frozen once p itself is included. All p≤Q0 already included and frozen. Ordinary p∤H retain wild factor p, compressed square period ≥p ord_p(b), so their recurrent relative total S_b(Q0)=o(1), count rounding C(N)/M=o(1) as before.

2. For each prime ℓ≤z independently choose nonnegative integer valuation V_ℓ with tail
     Pr(V_ℓ≥k)=max(0,1−ℓ^k/z), k≥1.
This is a finite decreasing tail and defines a probability law; choose H=lcm(H_base,prod ℓ^{V_ℓ}). Expected added log cost ≤Σ_{ℓ^k≤z}(1−ℓ^k/z)logℓ = (1/2+o(1))z = (θ+o(1))L by PNT (prime powers k≥2 cost O(√z log z)). Each individual random log cost bounded by log z, variance total ≤π(z)(log z)^2≪z log z=o(L²). Thus logH≤θ′L with probability1−o(1), and all prime divisors of H are ≤z and frozen whenever p itself divides H (p−1 present).

If ℓ|τ_p and chosen V_ℓ>vℓ(h_p), then p cannot own a row t=Hm: since vℓ(d_p)>vℓ(h_p), actual gcd requires vℓ(t)=vℓ(h_p), impossible with H containing higher power. Hence probability that p has not been killed by these random exclusions is at most
      ∏_{ℓ|τ_p} Pr(V_ℓ≤vℓ(h_p))
      = ∏_{ℓ|τ_p} min(1,ℓ^{vℓ(h_p)+1}/z),
where V_ℓ=0 when ℓ>z. Additional deterministic base kills harmlessly more. Multiply by 1/τ_p and sum, expectation residual mass ≤Σ W_z(p). Conditional mean on good-cost event ≤(1+o) unconditional bound, so one good H achieves it. The displayed E_p/z^ω bound follows factorwise even when ℓ^{v(h)+1}>z (min≤its second argument).

3. Each remaining selected p covers ≤M/s_H+1≤M/τ_p+1 genuine rows, because actual compressed period s_H=d_p/gcd(d_p,H) and gcd(d_p,H)|h_p at any hit. Sum selected owner rounding +1 and ordinary rounding +1 ≤C(N), negligible relative M∼N/H if B→∞ and H≤B^{θ′}. Subtract unselected-needed rows and finite exceptions; gives (A). Pure recurrent variant s_H≤d≤N^α=o(M), endpoint factor (1+o) instead of prefix rounding. If gcd(h,τ)=1, then on ℓ|τ vℓ(h)=0, so local survival simply min(1,ℓ/z). The base H_base kills τ if any ℓ≤Q0. For τ Q0-rough remaining, factorwise weight ≤1/(z Q0^{e−1}) and all previous prime-factor hierarchy algebra carries verbatim.

No claim of an ordinary- or common-W global sparsity bound. The theorem isolates genuine native complementary overlap as the obstruction that persists beyond the reduced phase, rather than mere nontrivial gcd.

## Sharper compressed-period inequality

Continue with the lcm construction of H. Put D_ℓ=ℓ^{floor(log z/log ℓ)} for primes ℓ≤z and D_ℓ=1 for ℓ>z. All local powers in H are ≤D_ℓ. At any compatible p, gcd(d_p,H)|h_p, so s_H=τ_p h_p/gcd(h_p,H). Therefore the uniform bound on compressed reciprocal period is
    1/s_H≤(1/τ_p) prod_{ℓ|h_p} min(1,D_ℓ/ℓ^{vℓ(h_p)}).
This deterministic bound can replace 1/τ_p in the expectation argument. In (A) one may replace W_z by the possibly strictly sharper
    W̃_z(p)=W_z(p) prod_{ℓ|h_p} min(1,D_ℓ/ℓ^{vℓ(h_p)}).
Indeed, the expectation of actual reciprocal period (defined to be zero for incompatible p) is at most this deterministic upper bound times survival probability, and all good-cost conditioning and rounding bounds are unchanged. This screens even coprime complementary factors too large for the anchor to absorb, as well as extreme shared valuations. For each shared prime ℓ with u=vℓ(h_p), the two local penalties are min(1,ℓ^{u+1}/z)min(1,D_ℓ/ℓ^u): both are unsuppressed only near the transition scale ℓ^u between z/ℓ and D_ℓ≤z. No restriction on the number or size of actual shared factors is asserted.
