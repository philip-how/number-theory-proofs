# Size-sensitive Haar tails for union native plateaus across arbitrary finite affine menus

2 January 2027. AI-assisted extension of the [weighted native plateau bank proof](weighted-native-plateau-bank-extra-log-tail.md). Fix coprime integers a≥2, |c|>1. Let a menu contain at most M≥1 fixed primitive affine forms un+v, u≥1, with arbitrary finite integer coefficients (not required to satisfy any polynomial bounds in this Haar theorem). For odd p∤ac write d_p=ord_p(a), w_p=v_p(a^{d_p}−1), W_p=v_p(a^ξ+c) at a profinite Haar exponent ξ. Define I_p=1 if W_p≥2 and p divides a nonzero evaluation of at least one menu form. Native depth h_p=min(W_p,w_p) and genuine surplus L_p=max(0,W_p−w_p). Count each prime only once, let A_M=∏p^{I_p h_p}, and full odd union squarepart S_M=∏_{I_p=1}p^{floor(W_p/2)}. The zero evaluations are null events for each fixed form, so may be excluded.

Uniformly over all such menus, with constants depending only on a,c,
    E_Haar[log A_M] ≪ sqrt(M/log(2M)),
    E_Haar[log S_M] ≪ sqrt(M/log(2M)).                      (1)
For every fixed ε>0, sufficiently large L with M≤L^{1−ε}, put Q=M log_2 L/log L. Then
    P_Haar(log A_M>L) ≪_ε Q max(1,Q)/L².                   (2)
The same bound for log S_M holds when M≤(L/2)^{1−ε}, by adding the global genuine-surplus tail; a fixed rescaling of Q at threshold L/2 is harmless. Equivalently one may use any strictly smaller exponent margin in M≤L^{1−ε}. For M≪log L/log_2 L, this is linear in M, matching the fixed-form extra logarithmic saving. For larger M≤L^{1−ε} it is quadratic in M, not the cubic dependence of a coordinate union bound at threshold L/M. The expectation statement covers all M, with no L restriction. These are joint union size bounds, not independence assertions.

## 1. Intrinsic weights and union CRT

For a supporting prime p, the contacting native plateau h_p is fixed throughout its tame exponent phase, because a modulo p^{w_p} has order d_p. The rank-two collision at modulus p^{h_p} gives for every rank bank H≤d_p<2H
    0<x_p=h_p log p/sqrt H≤C,
    Σ x_p≪H,
    Σ x_p/p ≪ log_2 H/log H                             (3)
(with a bounded constant for small H). This is the weighted marker inventory from the cited proof: the product of O(H) nonzero integer numerators of two-base monomial differences with exponent bounds O(sqrt H) contains p^{h_p} for every supporting p in the bank, giving total logarithmic weight O(H^{3/2}). All p>H.

For each p, a nonzero affine evaluation divisible by p forces p∤u by primitivity; its residue condition fixes n mod p. The union of at most M forms specifies a set of at most min(M,p) possible residues mod p. Intersect it with the unique tame phase modulo d_p. Thus
    P_Haar(I_p=1)≤min(M,p)/(p d_p).                       (4)
This is an upper bound also for the square-contact restriction. The sum over p of (4) is finite for fixed M by the rank-two reciprocal prime-height estimate; hence the supported product is almost surely finite, and all h_p are intrinsic finite integers.

As before color the directed rank-bank graph with edges p→q if q|d_p into two colors. Every vertex exceeds H and d_p<2H, so there is at most one outgoing edge, edges decrease, and the undirected graph is a forest. For a nonempty subset J in one color, the selected primes' product P and the lcm D of their tame orders are coprime. The simultaneous tame phases combine to at most one class mod D, and D≥H. The allowed residues modulo each selected p form fixed sets of size ≤min(M,p); the CRT therefore gives
    P_Haar(all I_p=1, p∈J) ≤ (1/H) ∏_{p∈J} min(1,M/p).  (5)
There is no assumption any phases or residue choices are compatible.

## 2. Expectation with sublinear dependence on menu size

Set R_H=Σ x_p min(1,M/p) over a rank bank. Its expected native log mass is at most R_H/sqrt H by (4). For M≥3 put B=M/log M. For H≤B, use R_H≤Σx_p≪H; dyadic summation gives O(sqrt B).

For H>B take Z=H log M>M. Primes p≤M contribute at most C π(M)≪M/log M=B by (3)'s uniform individual weight. Those M<p≤Z contribute at most C M Σ_{M<p≤Z}1/p ≪ B(1+log(Z/M)): partition into O(1+log(Z/M)) prime-height dyadic bands and use Chebyshev upper bounds, with every log p≥log M. The tail p>Z contributes at most (M/Z)Σx_p≪MH/Z=B. Thus
    R_H≪ B(1+log(H/B)).
Its contribution summed over dyadic H>B is O(sqrt B), because Σ_{j≥0} (1+j)2^{-j/2} converges. The finite d_p<2 bank contributes a fixed bounded native mass. M=1,2 are covered by the existing fixed-form expectation (or the same argument with log(2M) constants). This proves (1) for A_M.

For full S_M, one has S_M≤A_M T_global, with T_global=∏p^{max(0,W_p−w_p)} the unrestricted genuine-surplus factor. Its Haar tail is the strong Kim bound of [actual affine surplus Kim tail](actual-affine-surplus-Kim-tail-growing-menu.md), giving finite E log T_global independent of menu. Adding this fixed expectation proves (1) for S_M.

## 3. Weighted exponential expansion for a growing menu

For a color C in a rank bank let Z_C=Σ_{p∈C}x_p I_p. For 0<t≤1 expand its exponential minus 1 and apply (5):
    E(e^{t Z_C}−1)
        ≤ H^{-1}[∏_{p∈C}(1+(e^{t x_p}−1)min(1,M/p))−1]
        ≤ H^{-1}(exp(C_1 t R_H)−1),                      (6)
because x_p is uniformly bounded and e^{t x_p}−1≪t x_p. Apply Markov and union bound over two colors to get P(Z_H>s)≪ H^{-1}(exp(C_1 t R_H)−1)/(exp(ts/2)−1).

Fix ε>0 as in (2), and choose a fixed μ with 0<μ<min(ε,1/2). For rank banks H≥L^μ, (3) gives R_H≤M Σx_p/p≪_ε Q, because log_2 H/log H is eventually decreasing, and at H=L^μ has size O_μ(log_2 L/log L). Put q=max(1,Q), t=1/q. Then (6) and the bound on R_H give, uniformly H≥L^μ,
    P(Z_H>s) ≪_ε (Q/(q H))/(e^{s/(2q)}−1).               (7)
Banks H<L^μ contribute deterministically at most O(Σ H^{3/2})=O(L^{3μ/2})=o(L) by the weighted inventory. The finite small-rank bank remains bounded.

Let H_0 be dyadic with H_0≤(L/q)^2<2H_0. Since M≤L^{1−ε} and Q≤M for large L, H_0≫L^{2ε}, so it lies above the ignored banks for large L. For H=H_0 2^i allocate thresholds L b_i, b_i=C_2 2^{−|i|/4} with total 1/2 across all integral i. If log A_M>L, some nonignored bank has Z_H>s_i=L b_i/sqrt H. By the choice of H_0,
    s_i/q ≍ 2^{−3i/4} for i≥0,
    s_i/q ≍ 2^{|i|/4} for i<0.
The first half of (7) sums to O_ε(Q/(q H_0)) via the geometric factor 2^{−i/4}. The second half sums to the same bound via the convergent series Σ_{j≥1}2^j exp(−c 2^{j/4}). Since H_0≍L²/q², this proves (2). For S_M use S_M≤A_M T_global and split at log threshold L/2. The strong Haar Kim tail for T_global is negligible compared with the displayed bound even at M=1.

The results are Haar statements. They can only be transferred to empirical growing full profile menus where a sufficient total-variation estimate, or other physical high-support estimate, has actually been proved. They do not themselves imply that unrestricted native contacts are rare, and do not prove a fixed-shift squarefree-infinitude case.
