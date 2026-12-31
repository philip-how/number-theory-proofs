# Uniform separation of all odd amplifiers from a prime-power seed

## Theorem
Fix a rational prime p and a real 0<δ<1. For all sufficiently large N (depending only p,δ), let A=p^N and let c be ANY nonzero signed integer with |c|≤A^{1−δ}. For each positive odd f write
A^f+c^f=D_f y_f², with D_f positive squarefree.
Then D_f are pairwise distinct over ALL positive odd integers f, without upper bound on f,g. In particular for every fixed prime-power base a and fixed nonzero signed c, for all sufficiently large n and every odd f≥3,
(a^{fn}+c^f)/(a^n+c)
is an integer that is not a square. The theorem is uniform also for moving shifts in the stated geometric range.

This is substantially stronger than the previous polynomial amplifier f≤n−O_c(1) elementary bound, for prime-power seeds. It is a moving-shift theorem (the shift is c^f, not fixed c), and does not close Erdős #1102.

## Argument
Use normalized element U_f=(A^f+2c^f+2y_f sqrt(c^f D_f))/A^f from the weighted rank-one proof, in K_f=Q(sqrt(c^f D_f)). Since f odd, c^f and c have identical rational squareclass, so equality D_f=D_g implies common K. The norm-one S-unit U_f is supported only at p, by integrality of numerator and explicit inverse conjugate; this holds even when p|c. At a large exponent fN, its trace U_f+U_f^-1=2+4c^f/A^f has negative p-adic valuation
−r_f,    r_f=f(N−v_p(c))−v_p(4).
Indeed N−v_p(c)≥δN and δN−v_p4>0 for large N. For quadratic K this forces p split and the two opposite U_f valuations are ±r_f. The same valuation magnitude follows for rational U_f. Thus r_f>0, r_g>r_f for g>f, and both O(fN),O(gN), with constants uniform in c. Align the sole prime orientations by conjugating one row if needed.

The chosen logarithm L_f is 2 asinh((c/A)^{f/2}) for c>0, and 2i arcsin((|c|/A)^{f/2}) for c<0. The magnitudes decrease strictly in f and are O(p^{−δ fN/2}), uniformly, because (|c|/A)^{f/2}≤p^{−δ fN/2}≤1/2 for all odd f as N large. The logarithmic height h(U_f)≤C_p fN since numerator and inverse denominator supported at p with exponents ≤fN, and the two archimedean absolute values uniformly bounded. This remains true for rational U_f.

Suppose f<g, D_f=D_g. Let σ=±1 align U_g orientation. Then W=U_g^{σ r_f}/U_f^{r_g} is a global unit. The logarithmic difference F=σ r_f L_g−r_g L_f is nonzero since r_g>r_f>0 and |L_f|>|L_g| along the same ray. Its absolute value ≤C gN p^{−δ fN/2}.

For c>0 and K real quadratic, W=ε^j>0 for fundamental ε, regulator R=log ε uniformly bounded below. Since F=jR≠0,
gN/R ≫_p p^{δ fN/2},     |j|≪_p (gN/R) p^{−δ fN/2}.                (1)
The exact nonzero logarithmic form
σ r_f L_g = r_g L_f + j log ε
has absolute magnitude O(fN p^{−δ gN/2}). Apply weighted Matveev Cor.2.3 (primary equation (1.3) and Corollary 2.3 as in companion note), with parameters A_1=C fN, A_2=C R, taking ε last. B=max(1,r_g A_1/A_2,|j|)≪1+(gN)(fN)/R. It follows that
gN ≪_{p,δ} (fN) R log(2+(gN)(fN)/R).
Writing x=gN/R, k=fN, invert x≪k log(2+xk) to x≪k log(2k) exactly as in the rank-one proof. This contradicts (1) for sufficiently large k≥N, uniformly in c,f,g and K.

For c<0, K imaginary, W root of unity of order dividing w≤6, so F=2πij/w with nonzero j. Thus gN≫p^{δ fN/2}, |j|≪gN p^{−δ fN/2}. Multiplying the logarithmic relation by w and using log(−1)=iπ gives the nonzero complex form wσr_f L_g=w r_g L_f +2j log(−1). Complex Matveev with height parameters O(fN),π and coefficient O(gN) yields gN≪_{p,δ} fN log(2gN), hence gN≪_{p,δ} fN log(2fN), again impossible. If K=Q only positive c occurs; the aligned rational positive unit W=1 would already contradict F≠0. This proves the theorem.

## Native odd-valuation companions for prime amplifiers
Now additionally suppose gcd(A,c)=1 (for example fixed odd c and dyadic base). For any odd prime ℓ with ℓ∤A+c, the integer Q=(A^ℓ+c^ℓ)/(A+c) is nonsquare by the theorem. It has no factor 2, because A,c coprime and ℓ odd (if both odd, the alternating homogeneous sum of ℓ odd terms is odd; otherwise the end surviving term is odd). It is coprime A c. It is also coprime ℓ by Fermat modulo ℓ and the assumption ℓ∤A+c. For any q|Q, reducing the quotient at A≡−c modulo q would give ℓ c^{ℓ−1} nonzero, so q∤A+c. Hence ord_q(A/c)=2ℓ (its ℓth power is −1, it is not −1 itself, and q odd). Nonsquareness provides at least one such q of odd valuation, with q≥2ℓ+1. Distinct ℓ give disjoint native q. No upper bound on ℓ is required. If c<0, the equivalent order of A/|c| is ℓ, but the signed rational base A/c retains order2ℓ.

## Full prime-power rays

In this section continue to assume gcd(A,c)=1.
Fix now any odd prime ℓ and define X_j=A^{ℓ^j}+c^{ℓ^j}, D_j=sf(X_j), Q_j=X_j/X_{j-1} for j≥1. By the theorem all D_j are distinct. All q≠ℓ dividing Q_j are native, meaning ord_q(A/c)=2ℓ^j: taking order in (A/c)^{ℓ^j}≡−1 and using q∤X_{j-1} gives this. Indeed gcd(Q_j,X_{j-1}) can only involve ℓ by evaluating the homogeneous sum at negative base, and q is odd and coprime A c as before. If ℓ∤X_0, Fermat gives ℓ∤X_j for every j, every Q_j nonsquare yields a native odd-valuation q. If ℓ|X_0, LTE gives v_ℓ(Q_j)=1 exactly. A layer with no native odd-valuation q then has sf(Q_j)=ℓ, so D_j=sf(ℓ D_{j-1}). Two consecutive such layers would force D_{j+1}=D_{j-1}, forbidden by exact distinctness. Thus at least one out of every two consecutive layers has a native odd-valuation q.

Every native odd-valuation q in layer i persists in D_j for all j≥i: it divides X_i, and since q≠ℓ, later LTE on odd ℓ powers does not change its valuation. Order 2ℓ^i distinguishes the primes across layers and gives q≥2ℓ^i+1. Therefore
log D_j ≥ (log ℓ) j(j+1)/2             if ℓ∤X_0,
log D_j ≥ (log ℓ) floor(j/2)^2         in general.
For the latter, each disjoint pair of layers (2k−1,2k) has a good layer of index≥2k−1, whose sum for k≤floor(j/2) is floor(j/2)^2. These quantitative conclusions are unconditional and uniform over rays from eligible seeds.

## Eventual full density on each fixed ray

Continue to assume gcd(A,c)=1.
In fact for a fixed eligible A,c, and fixed ℓ|X_0, only finitely many layers can be missing a native odd-valuation prime. Such a missing layer implies Q_j=ℓ z². Put t=(A/c)^{ℓ^{j-1}}, a rational S-unit for fixed S support of A,c, and Y=z/c^{(ℓ−1)ℓ^{j-1}/2}, which is S-integral. Then
ℓ Y²=Φ_{2ℓ}(t),
with Φ_{2ℓ}(T)= (T^ℓ+1)/(T+1) squarefree of degree ℓ−1≥2 and constant1. On the smooth projective curve of this equation, t and 1/t and Y are S-integral after enlarging S by ℓ; the punctures consist of the two distinct geometric points at t=0 and the points above infinity (at least one). Thus there are at least three geometric punctures, and Siegel's theorem gives finiteness, including ℓ=3 (genus zero, four punctures). Since |t| tends strictly to infinity, only finitely many j qualify. Hence every fixed ray satisfies
log D_j ≥ (log ℓ) j(j+1)/2 − O_{A,c,ℓ}(1).
The constants and eventual layer cutoff here are not asserted uniform in ℓ or the seed.

## Limitations
The amplifiers really change the shift from c to c^f; they cannot be interpreted as native odd contacts in the single fixed shift c unless c=±1 (for odd powers). For general c, the results produce actual parity-kernel primes on growing-shift rows, not unrestricted actual square-owner exclusion at fixed c. No claim of squarefree infinitude.
