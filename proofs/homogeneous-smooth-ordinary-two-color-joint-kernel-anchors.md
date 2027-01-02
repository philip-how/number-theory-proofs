# Simultaneous stretched-log parity kernels of 2^n±1 on near-dense actual smooth-order anchors

January 2, 2027. AI-assisted proof note. This uses as a named primary preprint input Vitaliy Ogarko, [More than one third of primes are non-Wieferich](https://arxiv.org/abs/2612.36233v2), Theorem 1.1 (stated lower relative prime density >0.336767575, with a reported Lean formalization; the external archive has not been independently replayed here). The weaker independently checked [repository density lower bound](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/non-wieferich-density-kernel-extraction-barrier.md) >0.33592569 is also sufficient. All remaining ingredients are fixed-field Chebotarev and the elementary uniform two-linear-form upper-bound sieve. The slight numerical gap between the ordinary-prime lower density and the largest exact two-adic order color yields two simultaneous actual squarefree-factor banks. It is a kernel lower bound, not a bound excluding arbitrary repeated factors.

Write sf(x) for the product of the rational primes of odd valuation in the positive integer x. There exist fixed constants 1/2<β<γ<1 and c,C>0, such that at every sufficiently large real scale X at least

    X exp(−C(log X)^(β/γ))                                  (1)

integers n∈[X,2X] satisfy BOTH

    sf(2^n−1), sf(2^n+1) ≥ exp(c(log X)^(1/γ)),                (2)

and each of these actual kernels has at least

    c (log X)^(1/γ)/loglog X                                 (3)

distinct primes that divide the respective shifted row to exact valuation one. At each scale the exponents in (1) all have the same two-adic valuation from a fixed finite menu and lie on a single exact smooth-order anchor. One may fix that valuation on an infinite sequence of scales. The estimate (1) is X^(1−o(1)), not a positive relative natural-density assertion. The exponent 1/γ>1 may be very close to 1 but is a fixed genuine improvement over every polynomial lower bound for that sequence of actual rows.

## 1. Exact two-adic order colors

For an odd rational prime p let k(p)=v_2(ord_p(2)) (including k=0), and write t=v_2(p−1). The natural prime densities of k=0,1,2 are respectively

    7/24, 7/24, 1/3.                                        (4)

For k≥3 the relative prime upper density is at most 1/4, since p≡1 mod 8. We give the fixed-field proof of (4), in particular the exact 1/3 upper barrier for every individual color.

For fixed t≥3, 1≤j≤t, put L_{t,j}=Q(ζ_{2^t},2^(1/2^j)). Then

    [L_{t,j}:Q]=2^(t+j−2).

Indeed F=Q(ζ_{2^t}) contains sqrt(2) but not 2^(1/4): its subfields are Galois over Q because F/Q is abelian, whereas the real pure quartic field Q(2^(1/4)) is not Galois. For j=1 the result is immediate. For j≥2, adjoining α=2^(1/2^j) to F gives a Galois extension, all its conjugates over F differing by a 2^(j−1)-th root of unity because α^(2^(j−1))=sqrt(2)∈F. These roots of unity are in F. If the degree were smaller than 2^(j−1), the image in that cyclic roots-of-unity group would have order dividing 2^(j−2), so α^(2^(j−2))=2^(1/4) would lie in F, contradiction. This proves the degree formula, also when t is replaced by t+1.

Away from the finite ramified primes, p splits completely in L_{t,j} precisely when p≡1 mod 2^t and 2 is a 2^j-th power in F_p^*. The subset with v_2(p−1)=t and this power condition is therefore the complete splitting set of L_{t,j} minus that of L_{t+1,j}. Chebotarev gives its density

    2^(-(t+j−2))−2^(-(t+j−1))=2^(-(t+j−1)).                  (5)

For cyclic F_p^*, k(p)≤k with t≥k is equivalent to 2 being a 2^(t−k)-th power. In particular for t≥3, k=0 has density 2^(-(2t−1)) within this exact t class by (5) with j=t; for k=1 or 2, take j=t−k and subtract the analogous j+1 condition to get density 2^(-(2t−k)). For t=1, p≡3 mod8 gives k=1 and p≡7 mod8 gives k=0, each density 1/4. For t=2, p≡5 mod8 gives k=2, density 1/4. These follow directly from (2/p). Summing the convergent geometric tails for t≥3 yields k=0 and 1 each 1/4+1/24=7/24; k=2 gives 1/4+1/12=1/3. Passage from finite sums to the densities is justified by the tail t≥T lying among p≡1 mod2^T, of prime density 1/2^(T−1). Thus each color has relative prime upper density at most 1/3, as Y→∞ (the finitely many colors needed below have uniform o(1) errors).

## 2. Two compatible ordinary color banks with smooth p−1

Call p ordinary when v_p(2^(p−1)−1)=1. Use the named Ogarko preprint density bound liminf #ordinary(p≤Y)/π(Y)>0.336767575>1/3 (the repository bound >0.33592569 suffices independently). Choose a fixed η>0 so small that this lower bound exceeds 1/3+6η. For all sufficiently large real Y the ordinary-prime count up to Y is at least (1/3+6η)π(Y). Choose a fixed small ρ>0 so that π(ρY)≤η π(Y) for large Y, and work only with p∈(ρY,Y].

We next remove p with a large prime factor of p−1. For fixed β∈[3/4,1), if p≤Y and some prime ℓ>Y^β divides p−1, write p=kℓ+1 with 1≤k≤Y^(1−β). For each fixed k in this range the ordinary uniform upper-bound sieve for the two linear forms ℓ and kℓ+1, over ℓ≤Y/k, bounds the count by

    O( (Y/k)/log²(Y/k) · (k/φ(k))² ).

One may sieve up to a fixed small power of Y/k; at each prime at most two residue classes are removed, and if it divides k the local correction costs at most an extra factor bounded by (k/φ(k))². The coefficients k≤Y^(1/4) and the interval length Y/k≥Y^(3/4) make the logarithmic bound uniform here. In the usual upper-bound sieve one may discard the finitely many primes below the sifting level separately; in this application the candidate ℓ>Y^β and p>ℓ always exceed it. The standard mean bound ∑_{k≤K}(k/φ(k))²≪K follows by the nonnegative squarefree divisor expansion with prime coefficients (1−1/p)^(-2)−1=O(1/p), and partial summation gives the harmonic sum O(1+log K). Consequently the total number of such p is

    O( [(1−β)+1/log Y] Y/log Y ),                        (6)

with an absolute implied constant for β∈[3/4,1). Choose β<1 sufficiently close to 1, fixed independently of Y, so (6) is at most η π(Y) for all sufficiently large Y. This discards a superset of the undesirable ordinary primes, without requiring a prime distribution theorem specifically about ordinary primes.

Next discard all p with k(p)≥K for a sufficiently large fixed K. These lie among p≡1 mod2^K, so their count is at most η π(Y).

Finally remove every prime p∈(ρY,Y] which divides q−1 for another prime q in the same broad interval (regardless of q's ordinary or color status). Every such pair has q=kp+1 with 1≤k≤1/ρ fixed. For each k the standard two-linear-form upper-bound sieve gives O_ρ(Y/log²Y) pairs; the total is o(π(Y)), hence ≤η π(Y) for large Y. This pair pruning is what permits every large Y rather than just a subsequence of dyadic intervals. Thereafter no remaining selected p can divide the order of any other selected q.

For EVERY sufficiently large Y the remaining ordinary primes have all prime factors of p−1 at most Y^β, have k<K, and number at least (1/3+2η)π(Y).

By (4) and the upper density for k≥3, any one of those finitely many colors contains at most (1/3+o(1))π(Y) primes up to Y. Thus the most abundant remaining color has ≥π(Y)/(3K) primes; outside that color there are ≥η π(Y) remaining primes for sufficiently large Y, so another color has ≥η π(Y)/K. Hence for every sufficiently large Y there are distinct color indices k_1<k_2<K for which BOTH banks P_i(Y) of remaining ordinary smooth primes of color k_i in (ρY,Y] have ≥c_0 Y/log Y elements for a fixed c_0>0. The pair can be made fixed on an infinite sequence of Y by pigeonhole. In particular k_2≥1. All these are actual rational primes, and no conjectural compatibility of independent tame phases is invoked.

## 3. One actual odd multiplier for both signs, all selected depths exactly one

For each sufficiently large Y and p∈P_1∪P_2 let d_p be the odd part of ord_p(2). Define the positive ODD integer

    m_Y = lcm_{p∈P_1∪P_2} d_p,
    n = 2^(k_2−1) m_Y u,

where u ranges over positive odd integers coprime to every selected p. Because d_p|p−1 and p−1 is Y^β-smooth, all prime factors of m_Y are ≤Y^β, and each maximal prime power dividing m_Y is <Y. Therefore

    log m_Y ≤ ∑_{ℓ≤Y^β prime}log ℓ
                 +∑_{j≥2, ℓ^j≤Y}log ℓ
             ≪ Y^β+√Y log Y ≪ Y^β.                       (7)

Here ℓ ranges over primes; β>1/2. No selected p divides m_Y: by the pair pruning above, p∤q−1 for any other selected q, and trivially p∤p−1. Thus p∤d_q for every selected q. In particular p∤n by the coprimality condition on u.

For p∈P_1 we have ord_p(2)=2^k1 d_p dividing n, since k_1≤k_2−1. The ordinary lifting formula gives

    v_p(2^n−1)=v_p(2^(ord_p 2)−1)+v_p(n/ord_p 2)=1.

For p∈P_2 the order is 2^k2 d_p, and n is an odd multiple of 2^(k_2−1)d_p, so 2^n≡−1 modp. The same LTE formula in the plus orientation gives

    v_p(2^n+1)=v_p(2^(ord_p 2/2)+1)+v_p(n/(ord_p 2/2))=1.

The initial valuation one in each case holds because these p are ordinary, and the order coprime to p divides p−1. Thus every selected prime is a genuine exact-one factor, not merely a potential parity label. Consequently

    log sf(2^n−1) ≥∑_{p∈P_1}log p≫Y,
    log sf(2^n+1) ≥∑_{p∈P_2}log p≫Y,

and each kernel contains ≥c_0 Y/log Y designated primes of exact depth one. Both statements hold simultaneously for every allowed u.

## 4. Near-dense actual exponent rows

Fix any γ with β<γ<1, and for every sufficiently large X put Y=(log X)^(1/γ); the two banks from §2 exist at this scale. Count allowed odd u such that n=2^(k_2−1)m_Yu∈[X,2X]. The corresponding u interval has length H=X/(2^(k_2−1)m_Y)≫X exp(−C Y^β), tending to infinity much faster than Y, by (7). It contains H/2+O(1) odd integers. The number of integers in it divisible by any selected p is at most

    H∑_{ρY<p≤Y}1/p + π(Y)
    =O(H/log Y+Y/log Y)=o(H),

using the prime number theorem and H≫exp(Y^γ−C Y^β). Thus ≫H allowed u exist, and they give distinct actual exponents in [X,2X]. Absorbing fixed constants into C in (1), the count is at least X exp(−C(log X)^(β/γ)); the kernel mass and number of designated primes become (2) and (3) because Y=(log X)^(1/γ), log Y=(1/γ)loglog X. Every exponent at this scale has v_2(n)=k_2(Y)−1, drawn from the same fixed finite color menu.

If one wants just a single color for the positive sign, the full two-color step needs only an ordinary lower density exceeding the odd-order density 7/24. For the genuinely simultaneous signed conclusion, the stronger gap above the maximum individual color 1/3 is what ensures two distinct colors. No quantitative non-Wieferich upper bound or Dedekind GRH is used. The theorem is valid as a consequence of the named Ogarko density theorem (or the independent repository density calculation); it does not resolve independent fixed shifts or exclude arbitrary additional square factors in either of these actual rows.

## 5. Generic compatible smooth-order anchors for fixed signed shifts

The exact-depth mechanism also works for any fixed finite menu of nonzero signed integers c_i, without assuming homogeneous phases. Suppose that on infinitely many scales Y there are sets P_i of actual ordinary primes in (ρY,Y] for fixed ρ>0, with P⁺(p−1)≤Y^β, each of size ≫Y/logY. Assume the given tame phase for p∈P_i, namely n≡a_{i,p} mod ord_p(2) with 2^n+c_i≡0 modp, is compatible simultaneously over all i,p. For instance compatibility holds when all selected primes are actual factors of their corresponding shifts at one common row. We do NOT assert such plentiful compatible banks for multiplicatively independent fixed shifts.

First prune the O_ρ(Y/log²Y) primes involved as a smaller prime in a relation q=kp+1 within the broad window, just as in §2; each bank still has ≫Y/logY members. Let L=lcm_{i,p} ord_p(2) over the retained sets, so log L≪Y^β by the same prime-power estimate as (7). Write n≡a0 modL for the common tame class. No selected p divides L, because p∤q−1 for every selected q. At each selected ordinary p, the square-hit exponent class modulo p·ord_p(2) is unique. Thus on the anchored progression n=a0+Lk, at most one residue of k modulo p must be forbidden to force exact valuation one: p∤L and the true p-digit phase is independent of the frozen tame part.

At X=exp(Y^γ), β<γ<1, the progression has H≈X/L≫X exp(−C Y^β) members in [X,2X]. The union of the forbidden p-classes deletes at most

    H∑_{ρY<p≤Y}1/p + π(Y)=o(H).

Every surviving row consequently contains every designated ordinary p in its corresponding shift to exact valuation one. This proves the analogue of (1)–(3) for the entire fixed shift menu under the stated *actual compatible-bank* hypothesis, using no modulus product over the high p digits. The homogeneous signed construction supplies exactly these compatible large banks unconditionally from the named ordinary density theorem. The remaining independent-shift obstacle is the existence of the simultaneous compatible tame contacts, not the wild valuation control or smooth-order anchor size.
