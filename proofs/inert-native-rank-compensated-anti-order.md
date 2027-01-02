# Inert rank compensation and maximal two-primary ordinary companion order

2 January 2027. Extends the published split-rank anticyclotomic order theorem to inert rank primes in the natural fixed norm field of the odd plus-one sequence. For r≡7 mod24 it forces maximal two-primary angular order in at least one actual odd-depth companion at ALL owner heights. At a true singleton exact-depth-two owner this is an ordinary companion. It excludes a specific low-order cofactor sector, not the unrestricted native singleton.

## 1. Actual odd plus rank layers and exact inert compensation

Let H≥1 be fixed and odd, E=Q(s) with s²=−2 (class number one, units ±1). Fix an odd prime r>3 with r∤2H(2^H+1) and (−2/r)=−1, i.e. r is inert in E. Let ε=(−1)^((r−1)/2), w=v_r(2^(r−1)−1)≥1. For j≥0 define actual oriented elements and rank-layer products

    A_j=2^((H r^j−1)/2),  λ_j=1−ε^j A_j s,
    M_j=(2^(H r^j)+1)/(2^(H r^(j−1))+1) for j≥1,
    α_j=λ_j/λ_(j−1),  L_j=w+j−1.

Since s^r=ε 2^((r−1)/2)s, (ε^(j−1) A_(j−1)s)^r=ε^j A_j s. Thus λ_(j−1)|λ_j in O_E and N_E α_j=M_j. Every q|M_j is odd, distinct from r and all primes of the previous row by LTE and Fermat. Its order of 2 has exact r-part r^j, hence q≡1 mod r^j. For H=1 the order is exactly 2r^j by the elementary order test. Since λ_j and bar λ_j sum to 2, their ideals share no odd prime. Therefore each q|M_j splits in E with a unique oriented prime generator π_q of norm q dividing α_j, and α_j=±∏π_q^e_q, e_q=v_q(M_j). The same disjoint orientation applies to previous row λ_(j−1).

At the inert r, the signed ratio ε A_j/A_(j−1) equals (ε·2^((r−1)/2))^(H r^(j−1)), an odd power of a rational integer congruent −1 modulo r. The valuation of that base plus 1 equals w (square it and use that its minus 1 is an r-unit). Thus, by LTE,

    ε A_j/A_(j−1) ≡ −1 mod r^L_j,

and λ_j≡bar λ_(j−1) modulo r^L_j O_E. Since the previous norm is prime to r, the exact inert compensation is

    α_j ≡ bar λ_(j−1)/λ_(j−1) mod r^L_j.              (1)

In particular α_j λ_(j−1)^2 ≡ N λ_(j−1) mod r^L_j, a rational scalar, and the associated anti ratio is a literal square of the seed anti ratio. This is the inert analogue of the split-rank homogeneous congruence α_j≡1. No assumption on a rational prime p's own Wieferich depth is made here.

## 2. Full inert norm-one ray class and compensated actual squarepart

For L≥1 let T_L be the norm-one subgroup of (O_E/r^L O_E)^×. Because r is inert and unramified, T_L is cyclic of order (r+1)r^(L−1) (Teichmuller norm-one factor of order r+1 and rank-one trace-zero principal logarithm factor of order r^(L−1)). The global-unit ratio is trivial, so there is no additional unit quotient. For each actual oriented q define a_q∈T_L as reduction of π_q/barπ_q. Since q≡1 modr, π_q modr itself lies in T_1, hence a_q is a square in T_1.

Decompose e_q=2d_q+δ_q, δ_q∈{0,1}. Define the actual squarepart root and the actual odd-support aggregate

    B=∏ q^d_q,
    β=λ_(j−1)∏π_q^d_q,  Nβ=(2^(H r^(j−1))+1)B=:C_0 B,
    Z=∏ a_q^δ_q ∈ T_(L_j).

By (1), applying the anti ratio to the factorization gives the exact relation

    (β/barβ)^2 Z=1 in T_(L_j).                          (2)

Let k=ord Z. Then (β^k/barβ^k)^2=1 mod r^L_j, so its anti ratio equals ±1 mod r^L_j (unramified local ring, odd r). Write β^k=a+b s, a,b integers. The + sign gives r^L_j|b, the − sign gives r^L_j|a (since 2,s are units). The indicated coordinate is nonzero: otherwise β^k is associate to its conjugate, impossible because its nonempty ideal support consists solely of actual oriented prime divisors of λ_(j−1) and α_j, disjoint from their conjugates. Consequently

    (C_0 B)^k = a²+2b² ≥ r^(2L_j),
    ord Z ≥ 2L_j log r / log(C_0 B).                    (3)

This holds at all depths, including no squarepart (B=1). For a true odd prime row r with H=j=1, C_0=3, L_j=w. If M_1=p²Q with p exact depth two and all other q exact-once, B=p. Trivial ordinary companion aggregate would force p≥r^(2w)/3, in particular p≥r^4/3 at a base-two Wieferich rank. The analogous split bound has no seed compensator; (3) is exact inert compensation, and involves the actual cofactor rather than hypothetical residues.

Likewise if k_0=ord Z in T_1 and v_0=v_r((β/barβ)^(2k_0)−1), the same coordinate argument at depth v_0 gives (C_0 B)^k_0≥r^(2v_0). Principal-unit LTE gives the exact wild-order exponent max(0,L_j−v_0), hence the rank-side r-primary order of Z is at least

    r^max(0,L_j−floor(k_0 log(C_0B)/(2log r))).

No zero-divisor issue enters: v_0 finite since β/barβ not a root of unity; local anti logarithm is trace-zero and principal units form a rank-one r-adic group. These are conditional angular-order sector exclusions, not a uniform prime height bound.

## 3. Maximal two-primary odd-companion order independent of owner height

Assume in addition (C_0/r)=−1. Since r is inert, in the residue field F_(r²) write β=g^m for a generator g of its multiplicative group. Norm β=(g^(r+1))^m in F_r^×, so the nonsquare condition on Nβ≡C_0 modr (as B≡1 modr) says m is odd. The residue ratio β/barβ = g^(−m(r−1)) is therefore a nonsquare in the cyclic norm-one group T_1. Its two-primary order is the full 2^v2(r+1). By (2), the aggregate Z has two-primary order EXACTLY

    2^(v2(r+1)−1).                                     (4)

All individual a_q are squares in T_1, because π_q modr has norm q≡1, hence π_q∈T_1 and a_q=π_q² there. No such individual has a larger two-primary order than (4). If v2(r+1)≥2, the odd-depth aggregate achieving (4) forces at least one ACTUAL q with δ_q=1 and a_q attaining this maximal two-primary order. This follows from cyclicity: products of elements of strictly smaller two-primary order cannot attain the maximum. The bound persists at every larger modulus r^L because its order quotient kernel is an odd r-group, so the two-primary order is unchanged. Thus under singleton exact-depth-two occupancy the witnessed q is genuine exact-once companion, no upper height bound on the squareowner p. The theorem also applies without singleton occupancy, where δ_q=1 only says odd actual depth.

For H=1 specifically C_0≡3 modr at every j, by Fermat. On r≡7 mod24, r is inert since r≡7mod8, (3/r)=−1, and v2(r+1)≥3. Thus every actual layer at such a rank has at least one odd-depth companion with a_q of two-primary order exactly 2^(v2(r+1)−1)≥4. In the r-prime row case, this excludes an isolated squareowner with all its exact-once companion angular symbols of smaller two-primary order, at every possible prime height. This is stricter than merely requiring another odd-valuation prime. It does not force q to be an additional squareowner.

## 4. Growing rank subsequences and power-size companion order

For any fixed A>0 and large X choose integer k≥3 with 2^k≈(log X)^A. In the reduced class r≡−1 mod2^k, r≡1 mod3 (equivalently r≡7 mod24 for k≥3), Siegel–Walfisz yields ≫_A X/(2^k logX) primes in [X,2X]. At every such actual rank the bound (4) is ≥2^(k−1)≫(log X)^A. This is a sparse but explicit genuine prime-row subsequence.

There are also infinitely many such ranks with a POWER-size ordinary companion order rather than polylogarithmic. Fix k→∞, take the reduced class r≡−1 mod2^k and r≡1 mod3 modulo Q=3·2^k. Linnik's theorem (classical absolute finite exponent L_0, no GRH) gives a prime r≤C Q^L_0 in that class. Since r≥2^k−1 and k→∞, these primes tend to infinity, and 2^(v2(r+1)−1)≥2^(k−1)≫r^(1/L_0). Therefore on this actual infinite rank subsequence any isolated exact-depth-two owner MUST have an exact-once companion whose rank-side anticyclotomic two-primary order is at least a fixed positive power of the rank, regardless of its own prime height. More generally the same lower bound is attained by some actual odd-depth prime in every +1 row of this subsequence, independently of whether an owner exists. The power exponent is only the reciprocal of a valid absolute Linnik exponent; no numerical optimization is asserted.

A related pointwise sign criterion in the H=j=1 case: write an oriented π_q=a+b s, a²+2b²≡1 modr. At r≡7mod24 the maximal two-primary order in (4) is equivalent to π_q being nonsquare in the norm-one group (since a_q=π_q²); this is determined by (2(a+1)/r)=−1 unless π_q=−1. Indeed if π_q=γ² in T_1, (γ+barγ)^2=2(a+1). Conversely if that nonzero value is square, choose trace t with t²=2(a+1); γ=(π_q+1)/t then has norm 1 and γ²=π_q. The excluded π_q=−1 is itself square in T_1 since r+1 divisible 4. This gives an explicit quadratic residue fingerprint on a true oriented prime coefficient at the forced companion, independent of the sign of π_q since −1 is a square in T_1.

Scope: compares genuine inert prime ranks in the fixed norm field Q(√−2); no generic class-group model. The all-height two-primary companion restriction is necessary even on squarefree rows, and the low-order sector bound (3) uses physical squarepart. Neither proves arbitrary high-W singleton rarity or fixed-shift squarefree infinitude.
