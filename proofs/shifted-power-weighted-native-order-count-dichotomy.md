# Actual native order-mass/count dichotomy for finite directed contact support

*AI-assisted proof note, 29 December 2026. Independently internally checked. The main implication below is unconditional; a separate corollary invokes the named effective rank input. It is a necessary condition for finite directed recurring contact support, not a claim of fixed-shift squarefree infinitude or priority.*

Let a≥2 be even, b odd signed, |b|>1, gcd(a,b)=1. Let S be odd p∤ab such that b∈<a mod p>, E⊂S the primes having unbounded individual p-adic contacts. Write d_p=ord_p(a), t_p=log p and ℓ_p=min_{(i,j)≠(0,0),a^i≡b^j mod p} max(3|i|,|j|). Let N(t)=#{p∈S\E:t_p≤t}. For positive x let L_*(x)=max(1,log^* x), where log^* is the number of successive base-two logs to reach ≤2.

THEOREM. If E is finite and N(t)=o(t²/log t), then

    Σ_{p∈S\E} 1/(d_p L_*(ℓ_p)) =∞,
    Σ_{p∈S\E} 1/(d_p L_*(d_p)) =∞.                    (1)

In particular, either the actual native count has limsup N(t)log t/t²>0, or its actual weighted reciprocal ORDER mass diverges. All these p are base-a Wieferich with exact contact depth s_b<s_a. This is different from the preceding [shortest-relation divergence theorem](shifted-power-shortest-relation-divergence.md), whose weight ℓ_p^{-2}/L_*(ℓ_p) is much larger than d_p^{-1}/L_*(ℓ_p) in elongated lattices and whose proof did not use the separate weak count condition. It handles large second minima and arbitrary count irregularity below the stated threshold.

Corollary using named effective rank input (separate): if d_p≫t_p² F(t_p), F(t)=log_2 t/log_3 t, as in [effective rank theorem](congruence-group-effective-logarithmic-order-growth.md), then under finite E and N(t)=o(t²/log t),

    Σ_{p∈S\E} 1/[t_p² F(t_p) L_*(t_p)] =∞.           (2)

Thus a global Wieferich count o((log X)²/loglog X), together with convergence of this more weakly weighted reciprocal rank sum on all base-a Wieferich primes, suffices to force infinitely many distinct unbounded contacts for every fixed admissible b. Neither global input is proved.

Proof of (1).

1. Genuine grid, growing frozen cutoff. Use exactly the prior shortest-relation divergence proof §§1, quantitative-strengthening section. Stabilize finite E by fixed progressions n mod H_n, r mod H_r (r a reduced prime class). For large T use U=floor(T/3), grid 1≤n≤U, r∈(T/2,T] prime in these progressions. Grid size ≫T²/log T, every pair primitive. All F=a^n−b^r are nonzero and odd; p outside S dividing F is 1 mod r, because b's quotient class modulo <a> has exact order r. So its S-part V satisfies V≡±(a^n−b) mod r. For p outside E exact depth in every hit r≠p is s_b<s_a, by principal-unit comparison.

Freeze additionally all p outside E with d_p≤Z=c0(log T)^(2/3) for fixed small c0>0. Their total logarithmic depth-weighted mass is O(Z^{3/2}): at modulus p^{s_b} the group <a,b> reduces injectively to tame group of order d_p, so some nonzero relation among the integer box |i|,|j|≤ceil√Z+1 has numerator divisible by p^{s_b}; product log heights O(Z^{3/2}). Each frozen p≤a^Z<T/2 hence differs from r. Taking c0 small, the entire frozen contribution including E is ≤T^(1/5). If no unfrozen contact occurs, V≤T^(1/5), and a^n mod r lies in ≤O(T^(1/5)) residues b±m. For all but o(T/log T) prime r in block, ord_r(a)>sqrt(T)/(log T)^2 via product bound ∏_{h≤sqrt(T)/log²T}(a^h−1). Such residues account for at most O(T^(7/10)log²T)=o(U) n. Thus almost every actual grid pair needs an unfrozen p, d_p>Z.

2. Primitive lattice packing, new ingredient. The lattice Λ_p of (i,j) satisfying a^i=b^j mod p has determinant d_p and projection onto second coordinate equal Z. In norm max(|i|/U,|j|/T) its shortest λ_p satisfies ℓ_p/T≤λ_p≤(4/3)ℓ_p/T; d_p≫λ_p² T²≍ℓ_p² by Blichfeldt, and t_p≪ℓ_p from nonzero relation numerator. Every grid hitter has λ≤1 and ℓ_p≤T. The norm box contains at most

     O(T²/d_p+1) primitive integer lattice points.     (P)

If box lattice points are on one line, at most two of them are primitive in Z² (including both signs). If there are two independent points in the box, both successive minima ≪1 and the standard two-dimensional lattice packing bound O((1+1/λ1)(1+1/λ2))=O(T²/d_p) applies by Minkowski's second theorem; equivalently reduce a companion basis vector along a shortest vector and count lines. The primitive restriction is essential for elongated geometries.

Use the self-contained prime-line sieve from [unanchored prime-lattice theorem](shifted-power-unbounded-contact-quadratic-native-growth.md), §§2–4 unchanged: if d≤U then hits≪T²/(d log T). For d>U and λ<1, line index bound J_0=O(λ T²/d). In few-line case J_0<(log T)^C0 for fixed absolute C0, raw hits≪(log T)^C0/λ; otherwise hits≪T²/[d log(1/λ)] for λ→0. Totient factors cancel by that interval sieve, valid down to polylog line length.

3. Tower-scale order mass. Fix large H; put L0=2^(H/7), L1=2^(3·2^(2H)), B_H=Σ_{p∈S\E,L0≤ℓ_p≤L1}1/d_p. Claim B_H≫1 for every sufficiently large H. Suppose B_H≤δ small. For integers h∈[H,2H], M=2^h, choose J∈[M,2M], T=2^J below. Then Z≫2^(2H/3), T≤L1. The universal count #ℓ_p<L0≪L0³ follows by numerator product over O(L0²) relations, each height O(L0) and prime log≥log2. For all unfrozen hitters with ℓ_p<L0, Σ1/d≪L0³/Z=o(1), since 3/7<2/3. All remaining hitters have ℓ_p∈[L0,L1], giving Σ1/d≤B_H. Therefore low d≤U and short many-line λ<T^{-1/4} each cover ≪(δ+o(1))T²/log T by the preceding hit bounds.

Few-line short λ<log^{-B}T (B>C0+3 fixed): every band (L/2,L] has at most N(C LT)≪(LT)^2 hitters from t_p≪ℓ_p≤LT; this follows uniformly for LT≥1 from N(t)=o(t²/log t) (and constants for bounded t). Its raw bound gives O(L T² log^{C0}T) hits, summed geometric in L≤log^{-B}T yields o(T²/log T). This step uses only weak count upper O(t²).

Long λ≥log^{-B}T: use primitive packing (P), with +1 sum for all hitters ≤N(C T)=o(T²/log T), uniformly in J. The remaining T²/d contributions are concentrated in ℓ_p∈[cT/log^B T,T], all inside [L0,L1] for J≥2^H.

Medium many-line T^{-1/4}≤λ<log^{-B}T: prime-line sieve gives T²/[d log(1/λ)]; ℓ_p∈[cT^{3/4},T], also inside [L0,L1]. Write F_k=Σ_{p∈S\E,L0≤ℓ_p≤L1,2^(k−1)<ℓ_p≤2^k}1/d_p. (All ℓ_p≥L0>1 here.) Its total sum is B_H. For T=2^J the long reciprocal contribution and medium contribution together are

     ≪ T² A_J,     A_J=Σ_{0≤i≤C log J} F_{J−i}
                       +Σ_{1≤i≤J/4+C} (F_{J−i}+F_{J−i−1}+F_{J−i+1})/i,

for fixed C, allowing bounded index enlargement also in first sum if desired. This follows immediately from dyadic λ-band and ℓ/T comparability; i≈log_2(1/λ). One may enlarge the first sum by O(1) integer indices to cover endpoint choices.

Group J∈[M,2M]. Every contributing k lies in [M/2,3M]; each F_k appears O(log M) times in the long sums and with total harmonic weight O(log M) in the medium sums. Thus Σ_{J=M}^{2M}A_J≪log M·G_h, G_h=Σ_{M/2≤k≤3M}F_k. These k intervals have bounded overlap over h∈[H,2H], yielding Σ_h G_h≪B_H. Since Σ_{h=H}^{2H}1/h≫1, choose h with hG_h≪B_H. Then choose some J∈[M,2M] with J A_J≪hG_h≪B_H. At this T the long and medium contributions are ≪(δ+o(1))T²/log T. The +1 and few-line errors uniformly vanish because J≥2^H→∞. Taking δ small relative to the fixed grid density constant, all unfrozen p together hit fewer than half of grid, contrary to actual demand from §1. Thus B_H≥δ for all sufficiently large H.

4. Iterated log-star divergence. Choose H_1 large and H_{j+1}=ceil(22·2^(2H_j)); the intervals [2^(H_j/7), 2^(3·2^(2H_j))] are pairwise disjoint. Each supplies ≥δ to Σ1/d. Since log-star H_{j+1}≤log-star H_j+O(1), the upper endpoints have log-star O(j). Each interval hence adds ≫1/j to Σ 1/[d L_*(ℓ)]. Divergence follows. Also d≤p−1, t=log p≪ℓ, hence L_*(d)≤L_*(ℓ)+O(1), proving second weighted divergence. Under named effective rank input t≪ℓ and d≫t²F(t), every first weighted summand is ≪1/[t²F(t)L_*(t)], proving (2).

Finite E remains unproved impossible unconditionally; result supplies a stricter necessary order-mass/count dichotomy rather than solving #1102.
