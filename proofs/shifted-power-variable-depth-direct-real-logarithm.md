# Direct weighted real-logarithm bound on arbitrary actual power depth and moving leading content

A simple generalization of the repository note "Variable actual power depth: effective weighted cofactor lower bound in fixed imaginary norm fields" (proofs/shifted-power-variable-depth-weighted-cofactor-bound.md). This direct real logarithm works for either shift sign, all fixed positive binary bases, arbitrary integer power divisors without any coprimality, and even moving leading coefficients after reduction of their ratio to the actual complementary cofactor. It bounds a genuine actual depth, not just the radical.

## Theorem

Fix integers b>d>=1. Choose a fixed epsilon0>0 sufficiently small depending on b,d, e.g. epsilon0<min(1, log(b/d)/4). For positive integers a and signed nonzero integers c, possibly moving with n, require log max(2,a,|c|)<=epsilon0 n. For all sufficiently large n set N=a b^n+c d^n>0. Suppose an actual relation

    N=A^e H, A>=2, H>=1, e>=2

with arbitrary integers A,H, no coprimality required. Let L_A=1+log A and L_R=1+h(H/a), where h of the positive rational ratio in lowest terms is log max(numerator,denominator). Then with effective constants depending on fixed b,d,epsilon0,

    e ≪ L_R log(2+e min(1,L_A/L_R)),                   (1)
    e ≪ L_R [1+log min(L_A,L_R)].                    (2)

In particular for fixed a the bound is

    e ≪ (1+log H)[1+log(1+min(log A,log H))],

uniformly for either sign of c in the stated height range. For bounded H and fixed a, e is uniformly effectively bounded; if H<=X^C,n~X, then e=O_C(log X loglog X).

## Proof

Put E=(c/a)(d/b)^n. Since c≠0, E≠0, and |E|<=exp(−κ n) for large n with κ>0 fixed: indeed log|c/a|<=epsilon0 n and log(b/d)>4epsilon0. Thus N=a b^n(1+E)>0, and log(1+E)=O(exp(−κ n)). The real logarithm

    Λ=n log b−e log A−log(H/a)=−log(1+E)

is nonzero and satisfies −log|Λ|>=κ n−O(1). The relation also gives

    n log b=e log A+log(H/a)−log(1+E),

so n≪ e L_A+L_R (since |log(H/a)|<=h(H/a)). Conversely e log A≤log N because H>=1, and log N=log a+n log b+O(1)≪n by the coefficient-height restriction. Hence e L_A ≪ n uniformly since log A>=log2.

Use Matveev, Izv. Math. 64:6 (2000), 1217–1269, Corollary 2.3, primary English text https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf , with weighted logarithmic coefficient parameter B in (1.3), as in the already audited repository note. It applies to any nonzero linear form in logarithms, permitting dependent logs, and we work over Q with positive real logs. Put a fixed multiple of height 1 for b, L_A for A, L_R for H/a. Order them with the maximal height parameter last; use the fixed constants needed to satisfy the stated logarithmic and height lower bounds. The coefficient parameters n,e,1 then give

    B ≪ max(1,n,e L_A,L_R)/max(L_A,L_R)
      ≪ 1+ e min(1,L_A/L_R).

The product of height parameters is O(L_A L_R), with a constant depending only on b. If H/a=1 omit that zero logarithm; same estimate follows with L_R=1. Therefore weighted Matveev gives

    −log|Λ| ≪ L_A L_R log(2+e min(1,L_A/L_R)).

Combine the exponentially small Λ upper bound and e L_A≪n to prove (1). Put v=e/L_R and U=min(L_A,L_R)>=1. Then v≪log(2+v U)≤log(2+U)+log(1+v). Absorb log(1+v) via log(1+v)≤epsilon v+O_epsilon(1) with epsilon chosen relative to the constant. This gives v≪1+log U, proving (2). All constants effective since the height comparison and Matveev constant explicit. No irrational field, ideal orientation, or gcd assumption is required.

The same proof accepts rational positive a,H ratios as long as the actual positive integer relation is valid and coefficient log heights satisfy the same bound; the displayed theorem uses positive integral a,H to make e log A≤log N automatic.

## Several actual groups

If N=H prod_(i=1)^r A_i^{e_i} for fixed r, all A_i>=2 integers, e_i>=1, not necessarily pairwise coprime, set L_i=1+log A_i, L_R=1+h(H/a), and L_max=max(L_R,L_1,...,L_r). The nonzero exponentially small real form is Λ=n log b−Σe_i log A_i−log(H/a). The same size identities give n≪L_R+Σe_iL_i and log N≍n (uniformly). Weighted Matveev for fixed number of logs yields

    log N ≪_{b,d,r} L_R (prod_i L_i)
                         log(2+max_i e_i L_i/L_max).

Constants can also depend epsilon0. This extends the fixed imaginary norm grouping inequality and preserves actual ratio height rather than unreduced leading content.

## Scope

For an actual near-maximal prime-power divisor p^e of fixed shifted power b^n+c with polynomial complement H, the theorem implies e=O(log n loglog n) and hence log p≫ n/(log n loglog n); any such root is exponentially large relative to polynomial palettes. The already established all-fixed-m kernel theorem rules out density-one rows with small complement when e is divisible by any particular fixed m>=2. Combining over each finite menu of small divisors shows all surviving near-maximal depths on a density-one set must avoid every fixed bounded prime divisor (a diagonal, as yet no uniform numerical rate), within the explicit logarithmic upper cap. This is a precise residual moving-depth sector, not an exclusion of all such depths. Arbitrary intermediate/high-complement squareowners, including depth two, are not controlled by this depth bound. No fixed-shift squarefree-infinitude claim.
