# Simultaneous finite-base all-height native rank-power exclusion

2 January 2027. AI-assisted proof note; scope: actual prime candidates, not a complete squarefree theorem. The covering method adapts the multiple-base Sierpiński construction (Filaseta–Groth–Luckner, Generalized Sierpiński Numbers, arXiv:2305.09219, https://arxiv.org/pdf/2305.09219) to variable rank powers. The proof follows directly below; its inputs are Bang–Zsigmondy, the prime number theorem, and standard prime distribution in progressions.

**Theorem.** Fix a finite menu of even positive integer bases b≥2, of size B, maximum b_*. For each integer J≥2 there is a modulus M and a unit residue R mod M such that every prime r≡R mod M, r>max_{ℓ|M}ℓ, has
    1+r^j b^a composite
for every menu base b, 1≤j≤J and integer a≥0. Moreover log M ≤ exp(C_B,b_* (log(2J))^2). Consequently for all sufficiently large X there are ≥ X/(log X)^{1+o(1)} prime r∈(X,2X] excluding all these forms for J=floor(exp(c_B,b_* √(log_3 X))), and infinitely many prime r with J≥exp(c'_B,b_* √(log log r)). Here log_i denotes iterated natural logarithm. For actual primitive native owners of homogeneous 2^r+1, this excludes every prime p with p−1=r^j b^a in the indicated menu (where j≥1), regardless of p's size or Wieferich status.

**Proof.** Write S=floor(log_2 J) (base-two logarithm only here). Choose Y=ceil(C_B log(2J)) for a sufficiently large constant C_B, and let Q be the pool of odd primes in (Y/2,Y]. Reuse this SAME pool for every s. By the prime number theorem, for sufficiently large Y, θ(Y)−θ(Y/2)≥Y/3 and |Q|≤2Y/log Y. Choosing C_B large also handles the bounded small J. Choose T=ceil(100(B+1)(S+1)Y + S+10).

1. Initial bank. For each b, every l=0,...,T−1, choose one prime divisor of b^{2^l}+1. All are odd since b is even. Their union I has at most BT primes; impose r≡1 mod each prime in I. If v_2(a)=l<T, then b^a≡−1 modulo the selected prime, as a/2^l is odd; thus 1+r^j b^a has that prime divisor. The case a=0 is already even for odd r. Consequently it suffices to cover a=2^T v, v positive.

2. Tail banks. Process the B bases in any order, and for each process all q∈Q. For every candidate (q,h) with S+3≤h≤T, choose once and for all a primitive prime ℓ dividing b^{q2^h}−1. The exponent >6 ensures existence by Bang–Zsigmondy; ord_ℓ b=q2^h. For this fixed b, all primes chosen for distinct pairs (q,h) are distinct. Mark q good if at least (S+1)q of these candidates are not in I and not used by an earlier selected tail bank; select any (S+1)q of them, partitioned into q primes ℓ_{s,0},...,ℓ_{s,q−1} for each s=0,...,S. Otherwise mark q bad and select none. This greedy construction guarantees all selected tail primes are pairwise distinct globally (including across bases), and distinct from I.

To check the loss of q, consider any fixed b. The union U of I and all selected tail primes at the very end has size at most BT+B(S+1)Σ_{q∈Q}q ≤ BT+B(S+1)Y|Q|. For every q marked bad for this b, more than T−S−2−(S+1)q > T/2 candidates were already blocked, hence belong to U. Distinct q for fixed b have disjoint candidates by the exact order property. Therefore the number of bad q for b is <2(BT+B(S+1)Y|Q|)/T ≤ 2B+|Q|/50. Their logarithmic product is at most 2B log Y+(|Q|/50)log Y ≤ 2B log Y+Y/25. The good-prime pool has logarithmic product ≥Y/3−Y/25−2B log Y>log J for C_B sufficiently large (increase C_B to ensure this uniformly for all J≥2). Thus for every j≤J there exists a good q not dividing j; the selected q-bank for every s is available.

3. Tail congruences. For each selected bank for b,s,q, choose ξ_i mod ℓ_i of exact order 2^{s+1}; such a unit exists since ord_{ℓ_i} b=q2^{h_i}, h_i≥S+3≥s+3. Impose
    r ≡ ξ_i b^{−i2^T} (mod ℓ_i),    0≤i<q.
The prime ℓ_i does not divide b, and all these residues are units. All CRT requirements including the initial bank are compatible: only identical initial primes can repeat, and those impose the same residue 1. Let M be the product of the distinct initial and selected tail primes and R its specified unit residue. Given a=2^T v, j=2^s j_0 (odd j_0), choose good q∈Q, q∤j, and i with ij≡v mod q. By h_i≤T, ord_{ℓ_i}(b^{2^T})=q. Hence
    r^j b^a ≡ ξ_i^j b^{2^T(v−ij)} ≡ −1 (mod ℓ_i).
All actual candidate numbers 1+r^j b^a exceed every selected covering prime when r>max_{ℓ|M}ℓ, so the divisibility proves compositeness. This applies to the actual p−1 equation without any restriction on height.

4. Quantitative modulus. For an initial prime at level l, log ℓ≤2^l log b_*+log 2; summing gives O(B 2^T log(2b_*)). A tail prime at h≤T, q≤Y has log ℓ≤Y 2^T log b_*, and there are ≤B(S+1)Y|Q|. Thus log M ≪ B((S+1)Y³+1)2^T log(2b_*), so log M≤exp(C_B,b_* (log(2J))^2). For J=floor(exp(c √(log_3 X))), with c sufficiently small, log M≪(log_2 X)^{1/2}, hence M=(log X)^{o(1)} and all cover primes <X. Siegel–Walfisz, uniformly for such moduli, gives #prime ranks in (X,2X] in this AP ≫ X/(φ(M)log X) ≥ X/(log X)^{1+o(1)} (with lower bound interpretation).

For the infinitely many prime ranks version, choose any J→∞ and construct M. To enforce r>max ℓ, select an additional prime Q with M+1<Q<2(M+1) by Bertrand; impose r≡1 mod Q. The enlarged modulus M Q≪M², and a prime in the class satisfies r≥Q+1 (since the only smaller positive number congruent to 1 mod Q is 1). Linnik gives r≪(MQ)^L, thus log log r ≪_{B,b_*} (log(2J))^2. It follows for all sufficiently large J that J≥exp(c' √(log log r)). The ranks obtained tend to infinity: the initial bank for any fixed even b has T distinct primes for its T levels (orders 2^{l+1}), so M→∞.

**Scope and limitation.** This handles rays p−1=r^j b^a for every fixed finite menu of even b, at arbitrary a and j≤J. In particular each finite menu can incorporate finitely many fixed ratios of valuations across small-prime support in p−1, e.g. all pure powers of 12, 18, 20, etc., in addition to 2. It does not cover independent products like 2^a 3^b with unrestricted a,b, nor arbitrary native high-index Wieferich owners. The AP density may tend to zero; not a proof that all square factors disappear on any infinite family of original rows.

## Growing base menus and primitive valuation complexity

The construction is quantitative uniformly also in B and b_*. One can take
    Y=ceil(C[log(2J)+B log(2B+2J)])
    T=ceil(100(B+1)(S+1)Y+S+10)
with an absolute C chosen sufficiently large, since the same good-pool estimate Y/3−Y/25−2B log Y>log J holds uniformly. A sharper (useful) choice is
    Y=ceil(C[log(2J)+(B+1) log(2B+2log(2J))]).
Indeed write T0=log(2J)+(B+1)log(2B+2log(2J)); then log T0=O(log(2B+2log(2J))) absolutely, so 2B log Y≪ B(log(2B+2log(2J))+log C) is dominated by a sufficiently large absolute C in Y. This also guarantees the PNT pool bounds for all B,J≥2. The resulting explicit estimate is
    log log M ≪ T+log(2B Y(S+1))+loglog(2b_*),
with absolute implied constant, by §4. Thus if B≤(log_3 X)^β, b_*≤exp(exp((log_3 X)^κ)) with κ<1, and log J≤(log_3 X)^γ, then
    log log M = O((log_3 X)^(β+γ+max(β,γ)+o(1)) + (log_3 X)^κ).
Whenever β,γ>0 and β+γ+max(β,γ)<1, this is o(log_3 X). Consequently M=(log X)^{o(1)} and Siegel–Walfisz gives ≥X/(log X)^{1+o(1)} prime ranks in every large dyad simultaneously excluding the entire growing menu.

In particular take β=γ=1/3−ε for any fixed 0<ε<1/3, B_* = floor((log_3 X)^β), all even bases 2≤b≤B_*, and J=floor(exp((log_3 X)^γ)). For these prime ranks r, every actual primitive owner with j=v_r(p−1)≤J must have the primitive integral perfect-power base of (p−1)/r^j greater than B_*. Namely (p−1)/r^j is even, write it as b^a with a=gcd of all its positive prime valuations and b≥2 not itself a proper perfect power; b is even. A smaller b is excluded by the complete growing base menu. For any fixed smooth support this means its normalized exponent profile cannot stay in a bounded family: sum_q [v_q((p−1)/r^j)/a] log q > log B_*. This is an actual pointwise all-height exclusion for growing arithmetic ray menus, not merely density-zero at a given height. It leaves arbitrary primitive bases and arbitrary coindices unresolved.
