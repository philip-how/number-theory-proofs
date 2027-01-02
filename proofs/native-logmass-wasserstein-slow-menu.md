# Wasserstein native log-mass transfer beyond full-profile TV for slowly growing affine menus

2 January 2027. AI-assisted partial extension of [Haar native menu expectation](native-union-menu-haar-size-sensitive-tail.md) and [physical menu weighted expectation](actual-native-small-growing-menu-expectation.md). Fix coprime integers a≥2, |c|>1. For each X choose all primitive affine forms 1≤u≤U, |v|≤V (omit zero evaluations), where U,V≤(log X)^C for a fixed constant C and M is the number of menu forms. The same proof allows a sub-menu of these forms with M replacing the cardinality in low-prime bounds. For odd p∤ac define W_p,d_p,w_p,h_p=min(W_p,w_p), L_p=max(0,W_p−w_p) as before. Count each prime once in the union native mass A_M=∏p^{I_p h_p}, I_p=1 on a square contact shared by at least one nonzero menu form, and full odd squarepart S_M=∏_{I_p=1}p^{floor(W_p/2)}.

Write μ_X for the actual empirical law on n≤X and μ_H for the corresponding Haar profinite law, with exactly the same menu at each X. Then there exists a coupling of the actual and Haar log native masses satisfying
    E|log A_M(actual)−log A_M(Haar)| ≪ M/sqrt(log X log_2 X) + O(X^−c)       (1)
for some fixed c>0 (the right side need not decay when M is too large). In particular this bounds the Wasserstein-1 distance on the real log-mass variables. For the full squarepart, put B_M=sqrt(M/log(2M)). The bounded-Lipschitz distance of the laws of log S_M/B_M obeys
    d_BL(μ_X,μ_H) ≪ sqrt(M/log X) sqrt(log(2M)/log_2 X) + (log X)^−2/3.       (2)
Here bounded-Lipschitz means the supremum of expectation differences over real test functions bounded in absolute value by one and Lipschitz constant at most one. Thus the normalized full log-size laws converge in this metric whenever M=o(log X), a larger slowly growing range than the previously established full native-profile TV condition. It is not a TV claim for the complete marked profile, and does not give Wasserstein-1 convergence for the full squarepart (genuine-surplus first moments are not uniformly bounded by the known estimates).

## 1. High-prime Haar native log mass

For any finite menu and Y sufficiently large, the expected native log mass from p>Y is
    E_H[Σ_{p>Y} I_p h_p log p] ≪ M/sqrt(Y log Y).             (3)
To verify it, in each rank bank H≤d_p<2H use the intrinsic weights x_p=h_p log p/sqrt H with 0≤x_p≤C and Σx_p≪H, and the union phase bound P_H(I_p=1)≤min(M,p)/(p d_p)≤M/(p d_p). Its contribution is at most M/sqrt H times Σ_{p>Y} x_p/p.

For H≤Y/log Y, this reciprocal weight is at most CH/Y. Sum M sqrt H/Y over the dyads to get O(M/sqrt(Y log Y)). For H>Y/log Y, put Z=H log Y>Y. The interval Y<p≤Z contributes at most C(1+log(Z/Y))/log Y by Chebyshev's prime-count bound separately on prime-height dyadic intervals; p>Z contributes at most CH/Z=C/log Y. Thus the rank-bank contribution is
    ≪ M(1+log(H/(Y/log Y)))/(sqrt H log Y).
The dyadic sum converges with initial scale M/sqrt(Y log Y). Finite low-order primes are eventually below Y. This proves (3), keeping coefficient sizes out of the bound.

## 2. Physical high-prime native mass for polylogarithmic coefficients

Take a second cutoff Z=X^(4/7). For Y<p≤Z, the exact affine union phase count bounds the empirical native expectation by the Haar-majorant bound from (3) plus the rounding term
    M Z^(3/2)/X = M X^(−1/7),
since each local native mass is O(sqrt p). This is O(X^−c) for any fixed polylog upper bounds on U,V, because M≪UV. For p>Z, the weighted actual high-marker estimate in the physical expectation note, §2, gives
    ≪_σ X^σ[(U³+U²V) X/Z²+U V²/Z].
This is O(X^−c) upon fixing σ>0 sufficiently small, because X/Z²=X^−1/7. It applies to the ambient menu, hence any sub-menu. The marker relies on true native p^{h_p} divisibility and affine index integrality, not a presumed empirical distribution. Combining yields
    E_X[Σ_{p>Y} I_p h_p logp] ≪ M/sqrt(Y logY)+O(X^−c)        (4)
for Y≤Z, uniformly in the menu. If Y>Z the estimate at Y=Z plus monotonicity gives the needed upper bound at logarithmic cutoffs (which always satisfy Y≤Z for large X).

## 3. Couple finite profiles, then control the omitted mass

Choose Y=ε_0 log X, small fixed ε_0>0, and h-cap j_p=ceil(A log Y/log p), A≥4 fixed. For p≤Y, the native plateau on tame contact is fixed; square contact and affine support are determined by n modulo p d_p or the corresponding empty phase. Genuine surplus depth up to j_p is determined from n modulo d_p p^{j_p} (the possibly enormous intrinsic w_p drops out of that lifted order). All these data across the entire menu and p≤Y therefore have a common finite modulus D with log D=O_A(Y): the lcm of d_p divides lcm(1,…,floor Y), and the product of prime powers contributes at most O_A(Y) via Chebyshev. Choose ε_0 small so D≤X^{1/2}. Uniform actual n≤X residues mod D differ in total variation from Haar residues by O(D/X)=O(X^−1/2). Hence take a maximal coupling on residues; conditional on each residue draw the respective full exponent from its conditional empirical or Haar law. Both marginals are correct. With probability 1−O(X^−1/2), the full capped small-prime profiles coincide exactly.

The small-prime native log mass is deterministically bounded by O(Y^{3/2}) (each h logp≪sqrt p), so even the exceptional coupling contributes O(Y^{3/2}X^−1/2) to E absolute native difference. On all coupled outcomes, the absolute difference of the high-prime native mass is bounded by the sum of the two nonnegative high masses. Apply (3) and (4) at Y=ε_0 logX. This proves (1), with logarithmic polynomial factors in negligible errors absorbed by reducing c.

For full S_M, a cap overflow at p≤Y means L_p≥j_p, fixing at most one phase modulo d_p p^{j_p}; its probability is O(Y^(1−A)+Y/X) empirically and O(Y^(1−A)) in Haar, by summing the exact local phase bounds over p. Overcounting native menu support is harmless. A genuine surplus menu-support prime p>Y has small probability O(Y^−2/3+X^−c') in the physical measure and O(Y^−2/3) in Haar, from the genuine-surplus growing-menu support estimate (the polylog menu fits a sufficiently small fixed polynomial envelope). This estimate ignores the number of affine form choices because surplus itself fixes n mod p, with high markers controlling rounding. Thus, on a coupled event of probability 1−O((log X)^−2/3), all small-prime full depths match and neither law has a high genuine surplus menu-support prime. On this event, the high-prime squarepart log mass is contributed only by native depths, and in each marginal is bounded by the omitted native log mass in (3) or (4). 

For any bounded-Lipschitz test of log S_M/B_M, the expectation discrepancy on the bad coupling event is at most twice its probability. On the good event, Lipschitzness bounds it by B_M^−1 times the sum of omitted native masses. Thus it is
    ≪ M/(B_M sqrt(log X log_2 X)) + (log X)^−2/3,
giving (2) by B_M's definition. For M=o(log X), the logarithm ratio is bounded and the first term tends to zero. All estimates were for odd support; a fixed possible p=2 can be included by a cap with its eventual exponential lifting period and the same finite-modulus coupling, with exponentially small Haar and O(1/X) empirical overflow probabilities.

This result compares real normalized size variables, not equality in law of all prime identities or depths in larger menus. Native expectations and the genuine surplus support bound required genuinely affine-shared actual contacts. Unrestricted high fixed-shift squareowners remain untreated.
