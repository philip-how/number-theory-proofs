# Rough direction and prime-order multiplicity dichotomy for the actual reduced native cover

*AI-assisted proof note, 29 December 2026; independently internally checked.* Unconditional necessary restrictions on a hypothetical eventual-bad cover on a sublinear actual prefix-owner subsequence. This isolates reduced h=1 and all bounded/small order-gcd branches; not a proof of fixed-shift squarefree infinitude.

Fix integer a≥2, c≠0, gcd(a,c)=1, a genuine nonzero squarefree anchor A=a^{n0}+c with n0≥1. Put b=−c/a^{n0}, so b≠±1. Define C(N)=#{distinct actual p: p²∣a^n+c for some 1≤n≤N}. For a native (base-a Wieferich) odd square owner p, let

    d_p=ord_p(a)=ord_{p²}(a), τ_p=ord_{p²}(b)=ord_p(b), h_p=d_p/τ_p.

Thus at each actual shifted row t=n−n0, h_p=gcd(d_p,t) exactly, independent of which row the owner hits. τ_p>1 by squarefree anchor. In particular h_p=1 is the genuine REDUCED native phase, where both base and target generate the same order d_p and p is common Wieferich for the fixed rational base and target.

Suppose a^n+c eventually nonsquarefree. Take any subsequence N→∞ with B_N=N/(1+C(N))→∞, write L=log B_N. Choose fixed 0<θ<1, Q=floor(θL), and arbitrary real H0=H0(Q)≥1 with H0=o(Q) (may tend to infinity arbitrarily close to Q, e.g. Q/loglog Q). Construct

    H = lcm(1,2,...,⌊Q⌋) × product_{ℓ≤H0 prime} ℓ.

Then log H=ψ(Q)+θ_cheb(H0)=(1+o(1))Q. For M=floor((N−n0)/H), consider actual rows t=H m, 1≤m≤M. Let Z_high denote the number of these rows having ANY native owner with h_p>H0, and let P_low be the set of distinct actual native owners with h_p≤H0 that occur on these rows. All low owners (including h=1) have τ_p Q-rough: every prime factor >Q. Write R=|P_low|. Then

   Σ_{p∈P_low}1/τ_p ≥ 1−Z_high/M−o(1),
   R ≥ (1−Z_high/M−o(1)) Q.                       (1)

Moreover the number of distinct τ_p among P_low is at least
   (2/log max(|c|,a^n0)−o(1))·(1−Z_high/M−o(1)) log Q.   (2)

Consequently, if the genuine eventual-bad cover is supplied on all but o(M) of these rows by small-h native owners or by ordinary owners (i.e. high-native-needed fraction vanishes; sufficient Z_high/M→0, or use refined "needs" version below), then R≥(1−o(1))Q. Taking θ arbitrarily close1 implies a near-linear log B_N low-h native growth requirement, stronger than the previous general all-h sqrt(log B_N)loglog B_N bound. The orders are actual Q-rough ones, not synthetic slots.

An even more specific arithmetic obstruction under near-minimal support. Suppose for some fixed η>0 and K>0 one has Z_high/M≤1−η and R≤KQ along this same subsequence. Then there exist ≫_{a,c,n0,η,K} log Q distinct PRIME direction orders τ∈(Q,C_*Q] (C_*=max(2,8K/η) fixed), each supporting ≫_{η,K} log Q distinct ACTUAL native primes of P_low, all satisfying p²∣Φ_τ(−c,a^n0) and d_p=h_p τ. In the strictly reduced case, obtained by taking H0=1, these are ≫log Q prime base orders near Q, each with ≫log Q genuinely actual common-Wieferich square owners (also p²∣Φ_τ(a,1)). No claim that such banks are impossible has been made; this forces much more concrete structure than count alone. If R grows superlinearly in Q, the lower-multiplicity concentration statement need not hold.

Proof.

1. Log anchor and roughness. For any p≤Q, p∤a, ord_{p²}(a)|p(p−1)|lcm(1,...,⌊Q⌋), since p and p−1 coprime. Hence every actual owner p≤Q is excluded on anchor: a^{Hm}≡1 modp² but b≠1 modp² by squarefree seed. All prime factors of H are ≤Q. For every prime ℓ≤Q, ℓ^{vℓ(H)}>H0: if ℓ>H0 the lcm itself suffices; if ℓ≤H0 the extra factor ensures ℓ^{vℓ(H)}>Q≥H0 (largest ℓ-power in lcm times ℓ). Thus for any low-h native owner on t=H m, if ℓ≤Q divided τ=d/h, then vℓ(h)<vℓ(d), so vℓ(h)=vℓ(t)≥vℓ(H), forcing h≥ℓ^{vℓ(H)}>H0. Contradiction. Hence τ Q-rough and >Q since τ≠1.

Fix θ<θ'<1. PNT gives log H=θ L+o(L)<θ' L for large N. Therefore H≤B_N^{θ'}, M→∞ and C(N)/M=O(B_N^{θ'−1})=o(1).

2. Actual ordinary/private and low native phase coverage. For any owner p let square period D_p=ord_{p²}(a), compressed period s_H=D_p/gcd(D_p,H). Contact on m is one class mod s_H. For a native owner, D_p=d_p, h_p=gcd(d_p,Hm) at a hit, so gcd(d_p,H)|h_p and s_H≥τ_p. Thus low owner covers ≤M/τ_p+1 rows. For ordinary p>Q, p∤H and p divides compressed period. Tame target order d_b,p=ord_p(b) divides that same compressed period, coprime to p. Hence s_H≥p d_b,p. The elementary reciprocal bound from proofs/dyadic-all-integer-privacy-growth-alternative.md applies:
   Σ_{p>Q,p∤ac}1/[p ord_p(b)] ≪_{a,c,n0}1/(√Q log Q) =o(1).
This uses only fixed target numerator inventory for small target orders and the prime-count bound for larger orders. Each ordinary actual owner thus covers ≤M/[p d_b,p]+1 rows. Summing all distinct low/ordinary owners, the rounding +1 terms together cost ≤C(N) (if sets disjoint by native/ordinary). High-native owner rows at most Z_high. Eventual-bad D/M=1−o(1) on anchored rows, giving
    1−o(1) ≤ S_b(Q)+C(N)/M + Σ_{p∈P_low}1/τ_p + Z_high/M.
This proves (1). In fact one may replace Z_high by Z_need, the number of rows that are nonsquarefree BUT have neither an ordinary nor a low-h native owner. Such rows necessarily need high-h native ownership. Then the same union bound holds using Z_need instead; no assumption about additional high-h factors on already-covered rows is needed. In particular a "reduced recurrent" cover in the sense every eventually bad row admits an ordinary or h≤H0 native owner has Z_need=0, which suffices.

3. Direction capacity and multiplicity. Write b=A0/B0 in lowest terms, A0=−c,B0=a^n0 and h*=log max(|A0|,B0)>0. For a native p with τ order mod p² equal to tame order, p∤τ and exact order modp yields p² divides the homogeneous cyclotomic integer Φ_τ(A0,B0): all proper divisors have p-unit values. Uniform log height ≤h*φ(τ)+O_{a,c,n0}(1), e.g. by Möbius product and absolute-convergent log corrections since |A0|≠B0. Since p≥τ+1, multiplicity of any fixed τ in P_low ≤(h*φ(τ)+O(1))/(2 log(τ+1)). Thus for Q-rough τ>Q the grouped reciprocal mass ≤(h*/2+o(1))/log Q uniformly. Equation (2) follows from (1).

Assume Z_need/M≤1−η, R≤KQ (can instead use Z_high, stronger assumption). Low mass≥η−o. The mass from τ>C_*Q is at most R/(C_*Q)≤K/C_*≤η/8. Hence mass ≥η/2 from Q<τ≤C_*Q for large Q, and ≥(η/2)Q actual primes in this band. Since τ Q-rough, composite τ would exceed Q², so these orders are PRIME for large Q. There are ≤2 C_*Q/log Q such prime orders. Define small multiplicity as less than c_*log Q with c_*=η/(16 C_*). All small-multiplicity directions together contribute <η Q/8 actual primes. Hence ≥η Q/4 actual primes belong to orders each with multiplicity at least c_*log Q. Per order τ≤C_*Q the cyclotomic bound gives multiplicity O_{a,c,n0,K,η}(Q/log Q), forcing Ω(log Q) distinct high-multiplicity prime orders. For h=1, d_p=τ, so p² divides both Φ_τ(a,1) and Φ_τ(A0,B0), exact modp roots and native lift. For h_p≤H0 arbitrary the second division persists, with d=hτ.

Relation to previous notes: [all-integer optimized anchor theorem](dyadic-all-integer-privacy-growth-alternative.md) obtains sqrt(log B)loglog B all-h native lower bounds via high valuation capacities; this specific reduced/small-h result uses much cheaper ordinary lcm anchor plus one extra low prime factor to force rough target order directly. It does not remove unrestricted high gcd owners. The existing all-exponent weak-L² nonreduced sieve can be applied independently to any high-h row, but does not yet eliminate them. The prime-direction multiplicity concentration is specific to a bank whose size barely reaches the necessary log B threshold.

No unrestricted count on actual native primes, no sublinear prefix-owner hypothesis established, and no fixed-shift squarefree infinitude conclusion claimed.
