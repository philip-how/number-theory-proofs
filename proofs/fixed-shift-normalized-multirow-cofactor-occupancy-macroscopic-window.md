# Actual same-shift normalized cofactor occupancy in macroscopic exponent windows

2 January 2027. Direct adaptation of the independently audited elementary divided-difference argument to a much wider actual-row window, giving a simultaneous COFACTOR-BLOCK restriction rather than merely near-integer density or pairwise spacing. This applies to normalized literal rows of one fixed shifted-power or factorial sequence even when row differences are far larger than cofactors. It is not a fixed-shift singleton exclusion.

## 1. Generic cofactor-block theorem

Let F→infinity, L=log F and fix 0≤ρ<1/2. Consider any collection of distinct literal positive integers N with
    |N−F|≤F^ρ · O(1),
each admitting an actual chosen factorization N=A x², x>1. Fix a cofactor dyad T≤A≤2T with H_T=log T, log L=o(H_T), H_T=o(L). Choose constants 1/2<α<1−ρ and 0<β<α−1/2. Put
    k=floor(α L/H_T),   B=floor(β L/log L).
Then among the chosen actual cofactors, EVERY block of B consecutive integer A-values within the dyad contains at most k actual rows. Consequently every cofactor interval of length W in the dyad contains
    O_(ρ,α,β)((L/H_T)(1+W log L/L))
actual rows. If R distinct actual rows have such cofactors in a common dyad and R≫L/H_T, their chosen cofactor diameter is at least a constant times R H_T/log L. No structural assumption on the owners, coprimality, trace index, or relative cofactor-versus-row distance is made.

Proof: for fixed A there is at most one actual N in the collection, since consecutive possible values near F have gap at least sqrt(F)≫F^ρ. For an actual hit the integer root satisfies, with f(a)=sqrt(F/a),
    |x−f(A)|=|N−F|/[A(x+f(A))] ≤ exp(−(1/2−ρ)L+o(L)).
Suppose k+1 hits occur in a B-block and take their order-k divided differences. Its f-value is f^(k)(ξ)/k! at a node-intermediate ξ by repeated Rolle, and
    |f^(k)(ξ)/k!| = sqrt(F) ξ^(−k−1/2) binom(2k,k)/4^k
                 = exp((1/2−α)L+o(L)).
Here ξ∈[T,2T], k log T=αL+O(H_T), k=o(L), and the central binomial factor is between 1/(2k+1) and 1. The integer root divided difference differs by at most (k+1)exp(−(1/2−ρ)L+o(L)); since α<1−ρ it is nonzero and of the same magnitude as the f-value. Yet the integer denominators each divide B! (distinct left/right distances divide the corresponding left-span!/right-span!, whose product divides B!), so the nonzero rational magnitude is at least exp(−β L+o(L)), contradicting β<α−1/2. Cover any length W interval with at most W/B+O(1) blocks to conclude.

A polynomial-cofactor version also holds: for H_T=(C+o(1))log L with fixed C>1, use the sharper integer divided-difference perturbation bound η2^k/k! from the parent DD lemma. The argument then works whenever
    1/2<α<(1−ρ)C/(C−1),    0<β<α−1/2.
Indeed log k!=(α/C+o(1))L, so perturbation is exp(−(1/2−ρ+α/C)L+o(L)), smaller than the f divided difference under that condition. Thus for each dyad with T∼L^C the hit fraction among available cofactor integers is at most
    [2(1−ρ)/((1−2ρ)C+1)+o(1)]
in the limsup sense, by optimizing α and β, with negligible endpoint overhead. This fraction is <1 for every ρ<1/2 and C>1. This is a count among cofactor VALUES, not a density statement among the much wider F^ρ integer row window.

## 2. Literal fixed-shift power and factorial rows

Fix integer b≥2 and nonzero signed c. Normalize earlier rows at a common later exponent N, F=b^N, L=N log b. For distance r from N write K_r=b^r=f_r w_r². Any actual chosen original square divisors
    b^(N−r)+c=A_r x_r²
give actual normalized rows
    F+cK_r=(f_r A_r)(w_r x_r)².
For every r satisfying r log b≤ρL, their normalized integers lie in the window of §1, with distinct normalized row values for distinct r and no restriction on the sign of c. Thus the cofactor-block theorem applies simultaneously to ALL chosen owners in this macroscopic window, using their parity-normalized original cofactors f_r A_r. In the fixed-base case f_r belongs to the two-element menu {1,sf(b)}. In particular if R≫L/H_T distinct exponents in that window all have genuine squareowners whose normalized cofactors lie in one dyad T, those actual cofactors have spread at least a constant times R H_T/log L. They cannot be concentrated on a small reduced cofactor catalogue even though their actual row shifts cK_r may be exponentially larger than T.

The same holds fixed factorial shifts, at common F=N!, for earlier rows (N−r)!+c, with K_r=N!/(N−r)! and log K_r≤ρ log F. Normalize exactly by sf(K_r) as above. It also applies to any general positive divisibility chain and fixed shift whose normalized integer rows satisfy the F^ρ window. The dyad condition is on the actual normalized cofactors, which need not be small for an arbitrary chain.

These are simultaneous actual cofactor occupancy restrictions across one fixed shift. They give no reason why all unknown squareowners must have their cofactors in a short range, and do not establish a fixed shift with infinitely many squarefree rows.
