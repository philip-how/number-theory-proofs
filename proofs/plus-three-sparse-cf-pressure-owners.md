# Sparse large-digit and missing-word screens for ordinary +3 square owners

AI-assisted proof note, 29 December 2026. This complements the earlier [all-direction continued-fraction large-digit exclusions](plus-three-all-direction-cf-digit-exclusions.md): here the rare event is unusually *few* large digits, or unusually few occurrences of a fixed finite digit word, in actual prime-generator norm slopes. No ownership condition is shown to force a rare shape, and no fixed-shift squarefree-infinitude conclusion.

## 1. Uniform pressure bound

A regular continued-fraction cylinder I for a finite prefix [0;a₁,…,a_j], with consecutive convergent denominators q_j=q, q_{j−1}=q', has length 1/(q(q+q')). At the empty prefix use length 1 and t=0. Its child with next digit a≥1 has relative length
    r_a(t)=(1+t)/((a+t)(a+1+t)),   t=q'/q∈[0,1].
In particular these ratios sum to 1, their tail sum over a>H is (1+t)/(H+1+t)≥1/(H+2), and
    1/((a+1)(a+2)) ≤ r_a(t) ≤ 2/(a(a+1)).
There is an absolute finite constant C≥1 such that
    sup_{0≤t≤1} ∑_{a≥1} r_a(t)^(3/4) log(1/r_a(t)) ≤ C.
Indeed the displayed two-sided comparison majorizes each summand by (2/(a(a+1)))^(3/4) log((a+1)(a+2)), a summable sequence.

For any integer H≥1 set δ=δ_H=1/(4C(H+2))∈(0,1/4]. The mean value theorem, using δ≤1/4, gives uniformly
    ∑_{a≥1} r_a(t)^(1−δ) 2^{−1_{a>H}}
      ≤ 1−(1/2)∑_{a>H}r_a(t)+Cδ
      ≤ 1−1/(4(H+2)) <1.                               (1)
Give each finite prefix the weight |I|^(1−δ) 2^{-k}, where k is the number of its digits >H. Equation (1) states that the sum of child weights is at most the parent weight. Thus every prefix-free set has total weight at most 1. This follows first for finite sets by replacing siblings with their parent and inducting on the maximum depth, then for arbitrary sets by monotone convergence.

## 2. Counting prime norm slopes

Fix positive A,B. If P≤A r²+B s²≤2P, 0<r≤s and gcd(r,s)=1, then c√P≤s≤C₀√P for positive constants c,C₀ depending only on A,B, e.g. c=(A+B)^(-1/2), C₀=(2/B)^(1/2). Write the canonical finite continued fraction of r/s. Stop at its first prefix with convergent denominator q≥c√P (take P large enough that c√P>1). Such a prefix exists as the last convergent denominator is s. The possible prefixes are prefix-free and satisfy c√P≤q≤C₀√P. Their cylinders have length at least 1/(2C₀²P); endpoints are allowed for the rational counting even though cylinders use open interiors. Each such prefix has O_{A,B}(1) rational extensions of denominator ≤C₀√P: the inverse tail is a reduced a/b∈[0,1], and the resulting denominator is qb+q'a≥qb, so b≤C₀/c. The terminal tail 0 is included.

For candidates with at most K digits >H, each stopping prefix has k≤K. Its weight is at least (2C₀²P)^(-(1−δ))2^{-K}, so (1) bounds the number of prefixes, and hence the number of pairs r,s (even without primality), by
    O_{A,B}(P^(1−δ_H) 2^K).                              (2)
All constants in (2) are uniform in H,K. In particular, among represented primes p∈[P,2P], the count with at most δ_H log p/(4 log2) digits >H is
    O_{A,B}(P^(1−3δ_H/4)).                              (3)
For fixed H this is a genuine power saving. Unlike the earlier large-digit estimates, the exponent gap has size ≍1/H without an extra log H in the denominator.

## 3. Fixed digit word variant

Let w=(w₁,…,w_l) be any fixed nonempty finite word of positive digits. Iterating the cylinder child ratios, every conditional probability of exactly this next block is at least
    ρ_w = ∏_{i=1}^l 1/((w_i+1)(w_i+2)) >0.
For any block v of length l let R_v(t) be its conditional relative cylinder length. There is a fixed C_l such that uniformly in the starting t,
    ∑_{v length l} R_v(t)^(3/4) log(1/R_v(t)) ≤ C_l.
This follows from the product comparison above: expansion of the logarithm into the sum of l individual terms bounds by l times the one-step summable bound times the (l−1)-th power of the one-step bound for ∑r_a^(3/4). Set δ_w = min(1/4, ρ_w/(4 max(1,C_l))). Then
    ∑_{v length l} R_v(t)^(1−δ_w) 2^{−1_{v=w}} ≤1.
Partition a prefix into consecutive disjoint l-blocks from its first digit; count how often one of these blocks equals w. For prefixes ending at block boundaries the resulting weights have the same tree subadditivity. For a prefix-free set of arbitrary lengths, partition by length modulo l. In a class with nonzero remainder, extend each prefix through completion of its final partial block in all possible ways. The sum of the completed-prefix weights is at least 1/2 of the partial-prefix weight, because each extension costs at most one extra factor 1/2, and the sum of conditional length powers 1−δ_w is at least the sum of conditional lengths, which equals 1. For a fixed remainder the resulting completed prefixes are prefix-free, as the original prefixes were. Thus the total weight of the original set is at most 2l. If a rational has at most K occurrences of w anywhere in its digit string, it certainly has at most K complete aligned-block occurrences in its stopping prefix. The argument of Section 2 gives
    O_{A,B,w}(P^(1−δ_w) 2^K)
pairs in the norm band having at most K occurrences. The same power saving as (3), with δ_w in place of δ_H, holds when K≤δ_w log p/(4 log2). The counting does not require statistical independence of actual prime slopes or equidistribution of finite rational continued fractions.

## 4. Transfer to the one fixed sequence 2^n+3

Let p>3 be an ordinary base-2 prime (v_p(2^{p−1}−1)=1) with p²|2^n+3. If n even, it admits a prime norm representation by A r²+B s² with A,B=(1,3) or (3,1). If n odd, the forms are (1,6),(6,1),(2,3),(3,2). These are the reduced primitive positive form classes for discriminants −12 and −24, since p splits in Q(√−3) or Q(√−6) according to n parity. Arrange 0<r≤s and coprimality follows from primality. These are the same fixed norm charts as in the earlier all-direction note.

For integer X→∞, let H=H(X)≥1 and δ=δ_H. Consider actual ordinary square owners with
    X < p ≤ X^(1+δ/4)
for which some norm chart has at most δ log p/(4 log 2) continued-fraction digits >H. By exact ordinary lifting, ord_{p²}(2)=p ord_p(2)>X, so each p can own at most one n∈[X,2X]. By (3) and dyadic summation over the finitely many charts,
    # affected rows = O(X^(1−δ/2)),
uniformly in H, since (1+δ/4)(1−3δ/4)≤1−δ/2, and the summation ratio is bounded away from 1. Consequently if H=o(log X/loglog X), these rare ordinary square owners are absent on relative-density-one prime rows, and also on density-one integer rows. For fixed H this excludes a genuinely superlinear p range. The corresponding fixed-word screen holds with δ_w in place of δ_H and the same height cutoff.

This remains a shaped-owner exclusion. Arbitrary actual ordinary square owners need not satisfy either sparse-digit condition, and common-Wieferich owners are not covered by the one-row period argument.
