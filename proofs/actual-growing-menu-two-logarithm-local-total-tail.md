# Two-logarithm local and total surplus tails for polynomial growing affine menus

2 January 2027. AI-assisted extension of [uniform fixed-affine half tail](actual-affine-two-logarithm-uniform-half-tail.md) and [uniform actual growing-menu tail](actual-affine-full-uniform-log-tail.md), using the latter's §4. Fix coprime integers a≥2, |c|>1, and let the menu M_X contain all primitive affine forms un+v with 1≤u≤U, |v|≤V, U≤X^α, V≤X^β for fixed nonnegative α,β with α<1/3, α+2β<1. Omit each zero form evaluation. For odd p∤ac put W_p=v_p(a^n+c), d_p=ord_p(a), w_p=v_p(a^{d_p}−1), L_p=max(0,W_p−w_p). A menu-support prime is one with L_p≥1 and p|un+v for at least one nonzero menu evaluation. Let T_M=∏p^{L_p} over that support, counting a prime only once. Define

    γ=1/3−α,    δ=1−α−2β,    η=min(γ,δ),
    ρ=(1−3α)/(2+3α),    λ=α+β,    ℓ=min(ρ,δ).

All constants are fixed by a,c,α,β. Uniformly X≥1 and large R, the local event E_X(R) that some menu-support p satisfies L_p log p≥R has probability

    P_X(E_X(R)) ≪ R^(-ρ)(log R)^(ρ−1) + R^(-δ)/log R.        (1)

Moreover set e=ηℓ/(η+λℓ). If e>η, the total menu surplus obeys

    P_X(log T_M>L) ≪ L^(-e)(log L)^(ρ−1)                    (2)

uniformly X≥1 and sufficiently large L. If e≤η retain the earlier uniform O(L^−η/log L) tail. Thus in a genuine small-menu range where ℓ(1−λ)>η the BL refinement improves the previous uniform total exponent, with no menu-size-independent Kim-support assumption. For example α=0,β=.2 gives η=1/3, ρ=ℓ=1/2, and e=5/13≈.3846, stronger than 1/3. For α=β=0 it reproduces the fixed-affine 1/2 exponent. These are genuine above-native surplus tails, not full native-inclusive squarepart tails for polynomial menus.

## 1. Rank-sensitive p-adic two-logarithm local height

At any actual menu-support p, the joint order of a,−c modulo p equals d_p. Exactly as in the fixed-affine half-tail proof, Bennett–Bugeaud, Acta Arithmetica 155 (2012), Theorem 2.1 (https://personal.math.ubc.ca/~bennett/BeBu-Acta-2012.pdf), applied to a^n−(−c), gives
    W_p log p ≪ d_p log²(C X)/log p ≤ p log²(C X)/log p.      (3)
Here p≤2 X^{1+α}+X^β on any nonzero affine menu evaluation; taking logarithms gives log p≪log(C X), the only change from the fixed-form proof. The bases are fixed rational p-units and multiplicatively independent modulo sign, and we use their actual joint order, not an assumed primitive root. One may check the explicit theorem by choosing log A_i=max(h(alpha_i),log p) and b_1=n,b_2=1; its log-square maximum is O(log²(C X)) and its log A_1 log A_2 factor O((log p)^2), leaving the divisor (log p)^2 in the valuation.

The local event E_X(R) and total event log T_M>L are impossible unless X≥c R or X≥c L respectively, because each local surplus factor and T_M divide |a^n+c|.

## 2. Uniform local tail in the menu

For X≥X_*=(R/log R)^{3/(2+3α)}, use θ=2/3+α<1 and split at p=X^θ. The exact surplus congruence fixes n modulo d_p p^{ceil(R/log p)}. As in the earlier local estimate the aggregate main probabilities are O(exp(−R/2)), with rounding at most π(X^θ)/X≪X^−γ/log X. The high-menu first-marker argument (see the earlier growing menu proof) also gives relative count O(X^−γ/log X+X^−δ/log X); the surplus phase fixes n mod p and hence a unique v per p,u,t when t=k−v with un+v=p k. A potential small-row discard X^{β−1} is negligible, or one may observe a nonzero negative affine form has absolute value at most V<X^θ and cannot be divisible by a high p. Thus the local probability is
    ≪ exp(−R/2)+X^−γ/log X+X^−δ/log X
    ≪ R^−ρ(log R)^(ρ−1)+R^−δ/log R,
since γ·3/(2+3α)=ρ and X≥c R.

For the remaining nonempty regime c R≤X<X_*, the log sizes log X and log R are comparable. From (3), L_p logp≥R gives first p≫R/(log R)^2 and hence log p≫log R, and applying (3) again gives p≫R/log R. Take Y=c'R/log R sufficiently small so all eligible p>Y. For large R this cutoff also exceeds 2V and U uniformly in this regime: the powers of R bounding V and U are 3β/(2+3α)<1 and 3α/(2+3α)<1, respectively. The first strict inequality follows from β<(1−α)/2, the second directly; also X/Y≫1. Negative nonzero affine evaluations have absolute value at most V and are irrelevant.

For p>Y with actual support write un+v=p k>0 and t=k−v. Then |t|≤C uX/Y+V, and
    a^t≡(−c)^u mod p.
The nonzero rational marker, cleared of denominators, has log height O(u+|t|). Each p>Y costs at least log Y in that marker's factorization. Since genuine surplus fixes n mod p, for fixed u,t,p the congruence v≡−u n mod p gives at most one v in [−V,V]; then n=[p(t+v)−v]/u is unique. Summing the marker heights over u,t using X/Y≫1 gives relative count
    ≪ (U³ X²/Y² + UV²)/(X log Y)
     ≪ X^{1+3α} log R/R² + X^−δ/log R.
By X<X_* and (1+3α)·3/(2+3α)−2=−ρ, the first term is O(R^−ρ(log R)^(ρ−1)); the second is O(R^−δ/log R) using X≥c R. This proves (1). The balance is independent of statistical assumptions about native Wieferich primes because the local event is genuine above-native surplus.

## 3. Total menu improvement in the small-menu range

Assume e>η, and set A=e/η=ℓ/(η+λℓ)>1. Then λA<1 and
    (1−λ A)ℓ=e.                                            (4)
We split the nonempty total event at X=L^A.

If c L≤X≤L^A, put P_0=√L/(log L)^2. By (3) every supported p≤P_0 contributes at most O(p log²(CX))=O(p log²L), so their total is O(P_0² log²L)=o(L) even using all integers in place of all primes. No menu count is needed for this estimate. For p>P_0, the product of such distinct primes on any one nonzero affine evaluation divides its absolute value ≤C X^{1+α}, so that each form has at most O_A(1) distinct contributing large primes (since log P_0≍log L and log X≤A log L). There are O(UV)=O(X^λ) distinct forms, whence the union's number of large primes is O_A(X^λ) even allowing the same prime to appear multiple times in this count. The factor T_M itself counts each once. Therefore log T_M>L implies a local event E_X(R) at R=c_A L/X^λ≥c_A L^{1−Aλ}. This grows as a positive power of L. By (1), (4), and ℓ=min(ρ,δ), its probability is O(L^−e(log L)^(ρ−1)). The logarithm estimate uses log R≍log L on the nonempty X range.

If X>L^A, choose a fixed number s strictly between (3/2)e and min(1,A−e). This interval is nonempty: e<ℓ≤1/2 gives (3/2)e<1, and e=Aη with η≤1/3 gives (3/2)e<A−e. Put Y=L^s. By the earlier uniform growing-menu high-support estimate, the event some menu-support prime p>Y costs
    O(Y^−2/3+X^−η/log X)=O(L^(−2s/3)+L^−e/log L).
For clarity this high-support estimate remains valid if Y>X^θ: omit the low-prime sector and overcount using the same high-marker bound at X^θ. If Y≤X^θ the low sector is the rank-two reciprocal-support sum over p>Y plus prime rounding. On the complement of the high-support event, at most π(Y)≤Y distinct p contribute. A total log mass >L therefore requires a p≤Y with L_p logp>L/Y. The exact single residue modulo d_p p^{ceil((L/Y)/log p)} and the local main-term sum from §2, without requiring a menu predicate, cost at most
    O(exp(−L/(2Y))+π(Y)/X)
      ≪ exp(−L^(1−s)/2)+L^{s−A}/log L.
By choice of s, both noncritical powers have exponents strictly greater than e, and 1−s>0. Hence this larger-X branch costs O(L^−e/log L), absorbed by the previous smaller-X bound. This proves (2). If e≤η the old uniform estimate is at least as strong as the present claimed exponent and is retained.

The argument preserves the entire union menu factor and never assumes a uniform Kim distribution of its support count. It relies on actual affine-form integer divisibility for the support-size bound in the small-X regime. It gives improved genuine surplus tails in the stated parameter region, and thereby controls ordinary squareparts; it does not control all native plateaus across polynomially many forms, unrestricted empirical high owners, or fixed-shift squarefree infinitude.
