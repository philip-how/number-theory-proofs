# Arbitrary-erased-factor short-block weighted multiplicative height separation

2 Jan 2027, 09:00 pass. Elementary exact valuation and factorial-gap argument, no abc, spectral lower bound, Kummer, or restriction to repeated-factor erasures. Extends the earlier repository proof factorial-exact-cofactor-height-separation.md on local blocks of length ≍√X: here every cofactor may remove arbitrary simple as well as repeated factors; quantitative logarithmic height is nearly half the total retained mass for shorter blocks. No generic squareowner exclusion or forced structured image.

## 1. General positive-integer weighted gcd lemma

Let K_1,...,K_m be arbitrary positive integers and put
    W_i = log K_i,
    B_i = sum_{j≠i} log gcd(K_i,K_j).
For an arbitrary nonzero signed integer vector u and rational product R=prod K_i^{u_i}, its absolute logarithmic rational height h(R) obeys

    h(R) >= (1/2) sum_i |u_i|(W_i - 2 B_i).              (1)

Also if i0 is any index with |u_i0|=max_i |u_i|,

    h(R) >= (1/2) |u_i0| (W_i0 - B_i0).               (2)

In particular if every W_i>B_i the K_i are multiplicatively independent, without any sign, size, or support restriction on u.

Proof of (1). At prime p let v_i=v_p(K_i), positive/negative weighted mass A_p=sum_{u_i>0}u_i v_i and C_p=sum_{u_i<0}|u_i|v_i. The cancellation mass min(A_p,C_p) is at most the sum over opposite-sign pairs of min(|u_i|v_i, |u_j|v_j): if A_p≤C_p, every positive term a satisfies sum of min(a, negative terms)≥a, and vice versa. Each pair minimum is ≤max(|u_i|,|u_j|) min(v_i,v_j), hence ≤(|u_i|+|u_j|) min(v_i,v_j). Sum with log p weights to bound total cancellation by sum_i |u_i| B_i. Since 2h(R)≥log numerator+log denominator=total weighted mass−twice cancellation, obtain (1).

Proof of (2). Define disjoint dominant-prime sets E_i={p: v_i>sum_{j≠i}v_j}. At each p of E_i0, absolute valuation of R is at least |u_i0|(v_i0−sum_{j≠i0}v_j), as all other exponents bounded by |u_i0|. For every p, the positive part of (v_i−sum_j v_j) is at least v_i−sum_j min(v_i,v_j): if the latter is positive then every v_j<v_i and it equals the former; otherwise trivial. Therefore the summed dominant excess is at least W_i−B_i. This yields (2). The disjoint E_i also give an explicit dominant-factor decomposition of each K_i: E'_i=prod_p p^{max(v_i−sum_{j≠i}v_j,0)} have pairwise coprime supports and log E'_i≥W_i−B_i. No claim that their contributing primes are absent from other rows.

## 2. Application to actual factorial erased factors, sharp short-window constants

Let X≤n_i≤X+H with H=o(X), and fixed c≠0. Select any distinct physical rows and arbitrary literal positive divisors a_i | (n_i!+c), including factors of valuation one if desired. Write K_i=(n_i!+c)/a_i. For large X all K_i positive. For i<j, if R_ij=prod_{n_i<k≤n_j} k, then

    gcd(K_i,K_j) | gcd(n_i!+c,n_j!+c) | c(R_ij−1),

a nonzero integer. Therefore

    B_i ≤ sum_{j≠i}|n_j−n_i| log(X+H)+O_c(m),      (3)
    W_i = log(n_i!)−log a_i+o(1).

For one label at every row X,X+1,...,X+H, the distance sum at position i is i(i+1)/2+(H−i)(H−i+1)/2, at most H(H+1)/2. Arbitrary subsets only reduce it. Suppose uniformly log a_i≤(β+o(1))XlogX with fixed β<1 and H≤(τ+o(1))√X for fixed τ≥0. Equations (1)-(3) yield, uniformly across arbitrary selected actual divisors and all signed vectors,

    h(R) ≥ (1−β−τ²−o(1)) (XlogX/2) sum_i |u_i|,   (4)
    h(R) ≥ (1−β−τ²/2−o(1)) (XlogX/2) max_i |u_i|. (5)

In particular for τ<√(2(1−β)) all selected cofactors are multiplicatively independent. For τ<√(1−β), (4) gives strong weighted height separation, and for H=o(√X), log a_i=o(XlogX), the coefficient is (1−o(1))/2. These constants come from the explicit row-distance budget, not from any squarefree-radical estimate. A sparse arbitrary family uses its exact sum in (3), often much less than H²/2.

For actual squareowner a_i=p_i², p_i>n_i, this applies to any chosen owner (even one recurring in several selected rows) with log p_i≤(β/2+o(1))XlogX. Every polynomial or stretched-subfactorial-height owner fits β=0. Thus genuine erased cofactors on a whole short block have full rational multiplicative rank and factorial-scale systole, even if all selected owner primes coincide. This does not show that any such owner fails to exist.

Moving polynomial-height nonzero shifts c_i with max |c_i|≤X^A are also allowed, provided each pair of normalized labels c_i/n_i! is distinct (including several shifts per row). Replace the gcd marker by c_i R_ij−c_j, nonzero by this assumption, or c_i−c_j on the same row. Then (3) gains O_A(m log X). For at most s fixed labels per row multiply τ² by s in (4)-(5), because the distance sum increases by at most s; more generally keep the exact distance/label budget. No comparison of labels with equal normalization is claimed.

## 3. Actual cofactor low-rank profiles with arbitrary algebraic correction

Suppose each actual selected K_i lies in an algebraic multiplicative grid
    K_i = A_0 prod_{j=1}^d g_j^{m_ij} r_i
where A_0,g_j,r_i are arbitrary nonzero algebraic numbers, m_ij integers, and each correction r_i has logarithmic Weil height at most H_*.

If there are at least d+2 labels, the integer rows (1,m_i1,...,m_id) have nonzero integral dependence u. The grid scales and generators cancel, so h(prod K_i^{u_i})=h(prod r_i^{u_i})≤H_* sum |u_i|. In the weighted regime τ<√(1−β), (4) excludes this profile whenever H_*<(1−β−τ²−ε) XlogX/2 for fixed ε>0. In a single short block of length τ√X this gives capacity at most d+1 for arbitrary growing rank d, without any height restriction on generators or exponents, and even with arbitrary literal removals. Omitting free scale gives capacity d. The weaker (5) alternatively permits near-sharp τ<√(2(1−β)), with H_*<(1−β−τ²/2−ε)XlogX/(2m), using sum |u_i|≤m max |u_i|.

These are exact actual-cofactor constraints; they only rule out the indicated low-rank profiles. The existing spectral private-prime short-block theorem is stronger for power classes when all simple primes are retained, and supplies large simple-prime sources. This elementary extension is for arbitrary removals and near-full weighted rational height; it is not a replacement for that theorem and no unrestricted single-owner rarity or fixed-shift squarefree infinitude follows.

## 4. Exact repeated-erasure overlap improvement

The pairwise bound (3) can retain the gcd of the literal removed factors, rather than only their heights. For each prime p, if v_i=v_p(n_i!+c_i) and h_i=v_p(a_i), then
    min(v_i−h_i,v_j−h_j) ≤ min(v_i,v_j)−min(h_i,h_j).
This follows by taking i with v_i≤v_j and bounding the left by v_i−h_i, or symmetrically. Hence, for the nonzero transfer marker D_ij=c_i R_ij−c_j,
    gcd(K_i,K_j) | |D_ij|/gcd(a_i,a_j).
The quotient is integral because the common erased factor divides both actual original values and thus the marker. Subtract sum_j log gcd(a_i,a_j) from the right of (3) (or exact log marker budget). This can sharpen (4)-(5) significantly on close genuine repeated owner clusters, and does not require the removed factors to be powers of the same prime. For a common exterior squareowner p² erased at every selected row, each pairwise loss is reduced by 2log p; the marker identity also forces physical gaps |n_j−n_i|≥(2log p−O_c(1))/log(X+H). This extends the rank/height tradeoff to sparser genuine repeated-owner banks by their actual distance and overlap data. It gives no bound for an arbitrary isolated owner.