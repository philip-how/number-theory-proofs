# Actual shifted-power cofactor block words have large additive sumsets

AI-assisted proof, 28 Dec 2026. Extends the [norm-injection digit result](dyadic-equal-block-resultant-digit-law.md) to repeated sums and transfers genuine additive energy / full ordinary orbit expansion to the integer digit-word vectors. It is not a generic square-owner exclusion.

Fix A0>1, actual ordinary prime n<p≤n^{A0}, p²|2^n+3, D=p². Let 2≤r≤(log n)^γ with γ<1/2 (fixed r allowed). Pad t=re−n<r digits as in the earlier addendum, e=ceil(n/r), y=2^e, C=3·2^t, so y^r+C≡0 mod D and F(T)=T^r+C irreducible by Eisenstein at 3. For an integer k≥2 fixed, take L_k=ceil(log₂(k r M_C D^{1/r})), M_C=max(1,|C|). In a contiguous window I of W≤e fitting all r blocks and avoiding the terminal O(log p+L_k+r) changed positions, let B_j be the r-vector of integer L_k-bit words at aligned starts j, j∈I. Each coordinate is floor(2^{L_k}·{2^{j+ie}/D}), i=0,...,r−1. The B_j are distinct by the previous injection (ordinary period >n). Treat the block words as integers with ordinary coordinatewise addition, not bitwise XOR or addition with cross-coordinate carries.

## 1. An exact homomorphism-on-sums property

If B_{j1}+...+B_{jk}=B_{j'1}+...+B_{j'k} as integer r-vectors, the corresponding sum of powers is equal modulo D:
 Σ_a 2^{j_a}≡Σ_a 2^{j'_a} mod D.

Indeed write R_i(j)∈[0,D−1] for 2^{j+ie} mod D. Let U_i be the difference of sums of R_i over the two k-tuples. Equality of B-sums bounds |U_i|<kD/2^{L_k} (difference of two sums of fractional rounding errors, each in [0,kD/2^{L_k})). Also U_i≡Δ y^i mod D with Δ=Σ2^{j_a}−Σ2^{j'_a}. As before Z=Σ_i U_i β^(r−1−i), β root of F, satisfies (β−y)Z≡0 mod D O_E, and D^{r−1}|Norm Z. If some U_i nonzero, irreducibility yields Z≠0 yet |σ Z|< k r M_C D/2^{L_k}≤D^{1−1/r} at all embeddings, contradiction. Thus all U_i=0 and Δ divisible by D. The same proof for k′≤k folds uses the single L_k.

Write S={2^j mod D:j∈I}, distinct since W≤n<p. For any subset T of aligned starts, the set of k-fold B-sums maps surjectively to the k-fold residue sumset kS_T by the uniquely determined corresponding residue. Moreover the additive k-energy E_k(B)=#ordered pairs of k-tuples with equal integer vector sums is at most E_k(S) computed modulo D. These are exact inequalities for actual digit strings, valid at any height, including nonordinary and composite denominators under the same norm-injection hypotheses: irreducible F, gcd(D,2rC)=1, y^r+C≡0 mod D, fitting unchanged starts and distinct starts modulo the period for set-energy estimates; no assumed independence.

## 2. Near-linear ordinary regime, rank-free doubling expansion

Suppose p=n^{1+o(1)}, W=n^{1−o(1)}. Define F(h)=Σ_{j∈I} exp(2πi h2^j/D). The existing individual reciprocal theorem gives max_{p∤h}|F(h)|=o(W), uniformly in starting interval; its proof works for all p-unit frequencies from Bourgain–Chang and the ordinary small-order bridge. By Parseval Σ_h |F(h)|²=DW (S distinct). Thus p-unit frequencies contribute o(W³) to E_2(S)=D^{-1}Σ_h|F(h)|⁴.

At the p-divisible frequencies, let d=ord_p2 and m_x=# {j∈I:2^j≡x modp}, so m_x≤W/d+1. Parseval modulo p gives Σ_{u modp}|F(pu)|²=pΣ_x m_x²≤pW(W/d+1). With the trivial maximum W, their contribution to E_2(S) is ≤W³(W/d+1)/p=o(W³), since W<p and d→∞ (d≥log₂(p+1)). Hence E_2(B)=o(W³).

For any subset T⊂I of size ≥βW with fixed β>0, Cauchy–Schwarz shows |B_T+B_T|≥|T|⁴/E_2(B)≫_{β} W times a factor tending to infinity, uniformly. Thus even any positive fraction of these actual cofactor aligned block words cannot have bounded doubling (cannot, for instance, lie in a progression of any fixed rank and size O(W)). This is rank-free, unlike the density-one polynomial-height case below. It is an additive restriction distinct from marginal word normality or Hamming prediction.

## 3. Polynomial height, almost all rows: bounded-fold sums expand to full modulus

For dyadic rows X≤n≤2X omit O(X/log X) exponents with any ordinary witness p>n of tame order d≤X^(2/3), by the established rank-two prime marker argument and ordinary owner uniqueness in a dyad (see individual digit normality note). On all remaining rows any p≤n^{A0} has d≥p^κ for fixed κ>0. Fix α>0 and W≥n^α fitting r blocks.

Bourgain–Chang Cor. 4.5 (https://math.ucr.edu/~mcc/paper/122%20NewExp.pdf, eq. 4.19) applied separately at q=p² and q=p shows max_{h≠0 mod D}|F(h)|≤W n^{-δ} for some δ=δ(A0,α)>0, after weakening constants. For h divisible by p but not by p², use q=p; if W exceeds tame period d, split into bounded-length or full period pieces of sizes comparable to min(W,d), both ≥fixed powers of p (e.g. floor(W/d) full pieces, with at most one piece merged/repartitioned to avoid tiny remainder). All starts multiply the frequency by a unit and Cor.4.5 is uniform. The q=p² window is shorter than period because W<n<p. This proves the full nonzero frequency estimate, stronger than the scalar interval discrepancy needed before.

Let μ=uniform measure on S⊂Z/D, then μ^{*k}(x)=D^{-1}Σ_h (F(h)/W)^k exp(−2πi hx/D). For fixed integer k> (2A0+1)/δ, all nonzero modes sum to O(D n^{-kδ})=o(1); hence uniformly x, μ^{*k}(x)=(1+o(1))/D. In particular kS=Z/D. The exact sum-transfer gives |kB|≥D=p²; and for ANY subset T⊂I with |T|≥βW fixed β>0, number of its k-tuples of any residue sum is ≤ (1+o(1)) W^k/D by positivity of full counts, so |kS_T|≥(β^k−o(1))D. Thus |kB_T|≥(β^k−o(1))p². The conclusion holds simultaneously for all eligible r (growing as above), all admissible windows, all actual ordinary polynomial-height p outside the original density-zero set. No further exceptional rows from choosing k. The word length L_k=(2/r)log₂p+O(r+log r+log k) gives joint bit budget rL_k=2log₂p+o(log p), so this additive expansion is close to the maximal ambient integer box size (k·2^{L_k})^r=p^{2+o(1)}.

Also E_2(B)≤W⁴/D+W³ n^{-2δ} by Parseval and the full Fourier bound; because W<p, W⁴/D<W³/p, this gives power-saving E_2(B)≪W³ n^{-min(1,2δ)} and every positive-density subset has polynomially growing doubling.

A digit tuple profile contained almost wholly in an ambient set whose k-fold sumset has size o(p²) is therefore impossible on these actual rows. This is a stronger quantitative structural barrier than just fixed-word normality: it forces genuine additive expansion of short aligned integer digit words, and controls positive-density adversarial subsets. It still places no a priori restriction on arbitrary squarefree cofactors that would yield an actual singleton contradiction.
