# Actual dyadic power menus: near-quadratic squarefree-kernel collision bound

This is a regulator lower bound for an actual moving-menu collision. For fixed finite shift menus, the [earlier normalized-field separation](prime-power-base-cross-shift-normalized-field-separation.md) is stronger; the growing menu is the extension here.

1 January 2027. Extends the [fixed-shift ideal-collision argument](fixed-shift-squarefree-kernel-collision-linear-regulator.md) to all actual integer-labeled shifts 3^u with u possibly of linear size. It is a restriction on small cofactors, not a bound against generic isolated square prime owners.

Fix a small constant κ>0, say κ=1/10, and let 1≤U≤κX. Consider labels (n,u) with X<n≤2X, 1≤u≤U, and their actual squarefree kernels
    2^n+3^u=k z².
For each fixed parity τ of n, distinct labels sharing k necessarily satisfy
    R_K ≫ X/log(2U),    k ≫ X²/[log²(2X) log²(2U)],
where R_K is the regulator of K=Q(sqrt(2^τ k)). Constants absolute. The same estimates hold within prime rows. Thus there is an absolute b>0 so every kernel below bX²/[log²(2X)log²(2U)] appears at most once per parity across the entire actual menu. For U=⌊κX⌋, a density-one proportion of all labels (including prime-row labels) has k≥b X²/log⁴(2X). This does not assert squarefree infinitude for any fixed shift.

Proof. Since 2^n+3^u is odd and coprime to 3, k is odd and coprime to 3. Put s=ceil(n/2), x=2^s, D=2^τ k. The Pell identity x²−D z²=−2^τ3^u gives β=x+z sqrt D, of norm −2^τ3^u. The field is genuinely quadratic: if D were square, |x−z sqrt D|≥1, so |2^τ3^u|≥x, impossible uniformly for X large since κ log3<log2/2. For two labels sharing parity and k, use the same K. Define
    γ=β²/2^τ.
This is integral: for τ=0 obvious; for τ=1, D=2k squarefree even and 2 is ramified, v_{P2}(β)=1 by ideal norm, so β² divisible by (2)=P2². γ totally positive with norm 3^{2u}. At 3, β and β' have no shared prime ideal, since their trace 2x is coprime to 3. Hence 3 splits and all its ideal valuation is in exactly one of the two split prime ideals Q,Q'. Thus
    (γ)=Q^{2u} or (Q')^{2u}.
All other ideals have zero valuation. The same split pair is fixed across the labels with shared k and τ.

Let ε be a fundamental totally positive unit and L=log ε (R_K or 2R_K). Put t=3^u/2^n. The exact real expansion is
    γ=2^{n+2} f(t),  f(t)=((1+sqrt(1+t))/2)^2.
In the whole menu 0<t≤exp(−cX), c=log2−κlog3>0. Hence g(t)=log f(t)>0 is strictly increasing and O(t) uniformly. For two labels (n_1,u_1),(n_2,u_2) write γ_i,t_i accordingly.

Case same split-prime orientation. The positive quotient γ_2^{u_1}/γ_1^{u_2} is an integral unit of norm 1 by ideal cancellation, so equals ε^m, m∈Z. Therefore
    Λ=mL−d log 2=u_1 g(t_2)−u_2 g(t_1),
    d=u_1(n_2+2)−u_2(n_1+2).
It obeys |Λ|≤O(U exp(−cX))≤exp(−cX/2) for large X. If d≠0, Λ not zero, since ε^m=2^d contradicts norms. If d=0, distinct labels have u_1≠u_2; after exchanging labels suppose u_2>u_1. Then ρ=(n_i+2)/u_i≥1/κ and t_2/t_1=(3·2^(−ρ))^(u_2−u_1)<1, giving u_1g(t_2)−u_2g(t_1)<0. Thus Λ nonzero. In fact d=0 would imply nonzero mL exponentially small, impossible for uniform L≫1. Also m cannot be zero for large X: then nonzero d gives |Λ|≥log2, or d=0 gives Λ=0. From the equation |m|≪UX/L (using U>=1 and L≫1).

Case opposite orientations. The product γ_1^{u_2}γ_2^{u_1}/3^{2u_1u_2} is an integral unit of norm 1 because its ideal exactly cancels (3)^{2u_1u_2}; it is totally positive. Write it ε^m. Then
    Λ=mL−d' log2+2u_1u_2 log3=u_2 g(t_1)+u_1 g(t_2),
    d'=u_2(n_1+2)+u_1(n_2+2).
The residual is positive and ≤exp(−cX/2). Also m>0 for X large, since d'log2−2u_1u_2log3≫X(u_1+u_2) given U≤κX. Again |m|≪UX/L.

Use Bugeaud's 2020 Theorem 2.1 (primary PDF https://msp.org/cnt/2020/9-4/moscow-v9-n4-s.pdf), the refined coefficient term B', exactly as in the fixed-shift collision and supported-shift proofs. For same orientation use logarithms of 2 and ε; for opposite use 2,3,ε, ordering ε last. The field degree 2, number of logs≤3, and fixed rational generators yield product logarithmic height parameters O(L), since h(ε)=L/2. Other coefficients are O(UX), because U≤κX implies U²≤UX. Last coefficient O(UX/L). Therefore B'≪1+UX/L. The nonzero logarithmic form satisfies
    log|Λ|≥−O(L log(2+UX/L)).
Compare the upper bound to get X≪L log(2+UX/L). Write q=X/L. Since log(2+Uq)≤log(2U)+log(1+q) for U≥1, this forces q≪log(2U): absorb log(1+q) by q/(2C) for q sufficiently large, bounded q already trivial. Consequently R_K≫X/log(2U). The elementary quadratic regulator upper bound R_K≪sqrt(k) log(2k) (radicand ≤2k) and split into k≤X², k>X² yield k≫X²/[log²(2X)log²(2U)].

With U=⌊κX⌋, threshold bX²/log⁴(2X) and at most two labels per k at that threshold, there are O(X²/log⁴X) exceptional low-k labels. All labels number asymptotically κX², prime-row labels asymptotically κX²/log X. This is o of either denominator. The pair theorem can also be used for any smaller U, but density claim only made when sufficiently large menu. No generic owner exclusion results: squarefree kernel can be exponentially larger than these polynomial thresholds even for nonsquarefree values. No novelty priority claimed before literature comparison.
