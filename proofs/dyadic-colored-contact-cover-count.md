# Explicit logarithmic count of actual colored contacts from a residue-class cover

29 December 2026. AI-assisted research note; no priority claim. Sections 1–3, 5, 7–8 and the finite-prefix density lemma in 9 give unconditional structural and counting statements for the actual source bank. The upper-count implications in §§4, 6–11 are conditional.

This quantifies the actual color source theorems in the published reciprocal norm and Gaussian quartic notes. It is not a proof that any indicated prime is ordinary; the prior reciprocal bank count is stronger globally in a different, non-color-specific sense.

## 1. A covering lemma

Let k residue classes t≡r_i mod e_i with r_i nonzero modulo e_i cover every integer t=1,...,N, but not t=0 (the latter is exactly the nonzero condition). Then

    2^k > N.                                         (1)

Proof. Write xi_i=exp(2πi/e_i) and form

    F(t)=∏_{i=1}^k (1−xi_i^(t−r_i)).

We have F(0)≠0 and F(t)=0 for t=1,...,N. Expanding the product and grouping equal frequencies expresses F(t) as a sum of at most 2^k terms c_j lambda_j^t with distinct nonzero complex roots of unity lambda_j. Drop zero coefficients. If h≤2^k is the number of retained terms and N≥h, the equations F(t)=0 for t=1,...,h have coefficient matrix (lambda_j^t). Its determinant is the nonzero Vandermonde determinant times ∏ lambda_j. All coefficients would vanish, contrary to F(0)≠0. Therefore N<h≤2^k. No assumptions on the moduli being coprime or on the density of the covered classes are needed.

## 2. Color 3 and color 5

Fix b=u/v positive rational, u,v odd positive coprime integers, and m=2^j, j≥1. Use the actual norm M_a=u^m+2^a v^m. For color c=3 choose anchor a0=1 and odd a; for c=5 choose a0=2 and even a. Recall the established properties (proved in [reciprocal norm prime colors](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-fixed-shift-reciprocal-norm-prime-colors.md), or use the corresponding published rational addendum):

- All prime divisors of M_a belong to colors 1,c modulo 8; M_a0≡c mod8, whereas all sufficiently large a of that parity give M_a≡1 mod8.
- Every prime divisor p of color c is an actual contact prime of both signed numerator families 2^n v±u: 2 is a nonresidue at p, its subgroup has odd index and contains -1, and b^m=-2^a belongs to it.
- The total valuation at color-c factors is odd at the anchor and even at the later values.

Let E be any fixed finite exclusion set of primes of color c. Enlarge it to S by adjoining all color-c factors of M_a0. For each p in S put H_p=v_p(M_a0)+1, and fix

    L = lcm(2, ord_{p^H_p}(2) : p in S).

Then for EVERY a=a0+L t, t≥1, the valuations at S are exactly the anchor valuations. Since a≥3, the total color valuation outside S is odd. In particular at least one new prime outside S has odd valuation in M_a.

Consider t=1,...,N and collect the distinct new color primes of odd valuation that occur in at least one of these N rows. Each such prime p has a unique tame contact phase for the parameter a modulo d_p=ord_p(2): indeed M_a≡0 is 2^a≡−b^m. Restricted to a=a0+Lt, its hits form one residue class modulo e_p=d_p/gcd(d_p,L), because the linear congruence in t has a solution. This phase is not zero modulo e_p. Otherwise t=0 would be a hit, meaning p|M_a0, whereas all such color factors were placed inside S. In particular e_p>1. It is irrelevant that the valuation might be odd at only some hits; we retain the entire tame progression, which still does not contain t=0 and covers every hit we used.

By the anchor parity argument these tame progressions cover every t=1,...,N. The covering lemma shows that the number k of distinct new primes is strictly larger than log N/log 2. Every one of them is at most

    max_{1≤t≤N} M_(a0+Lt) = u^m+2^(a0+L N) v^m ≤ exp(C_0 N)

for a fixed positive C_0 depending on the frozen data. Therefore the number of actual source primes of each class c up to X, outside E, which occur to odd depth in reciprocal norms, is at least

    (log log X)/log 2 − O_{b,m,E}(1).                (2)

All logarithms here are natural. Take N=floor((log X)/C_0) for sufficiently large X to obtain (2).

If there are only finitely many ordinary (base-2 non-Wieferich) actual contact primes in either one of these colors, choose E to include those primes. Then (2) is a lower bound on the number of actual base-2 Wieferich contacts in that color. If the original signed family has finitely many unbounded contacts, instead put all of its color-c unbounded primes into E. Every remaining witness is bounded with s_b<s_2, hence Wieferich; its exact reciprocal depth is s_b (the fixed m is prime to p, so the (p−1)st-power comparison with the 2-term gives this exact depth). Since we selected odd reciprocal valuations, these bounded witnesses have odd original depth. Eventual squarefreeness gives depth exactly one. All implications apply to either sign, because these color primes contact both signs and the principal depth criterion is unchanged on multiplying by −1.

In particular, finite unbounded contacts for either sign force at least

    (2/log 2) log log X − O(1)

distinct actual Wieferich contacts across the two disjoint colors, with odd bounded original depth. The same lower bound without depth assertion follows under finite ordinary contacts in both colors.

## 3. Gaussian color extension for square rational targets

For a positive rational square b=u/v as above fix m=2^j≥8. The published Gaussian quartic refinement supplies a third actual source color: p≡17 mod32 with 2 a quadratic but not quartic residue, all such primes that occur in the actual norms M_a=u^m+2^a v^m with a≡4 mod8.

Use anchor a0=4. In the Gaussian norm the quartic symbol of 2 is −1 at a0 and +1 at every larger a≡4 mod8. Thus the total valuation at its nonquartic-2 prime factors is odd at the anchor and even later. The earlier actual equation proves that all these nonquartic factors have precisely the indicated refined color and are actual contacts of both signs. Freeze the finite exclusions and all anchor factors of this refined color, now making L a multiple of 8. Exactly the same nonzero-phase covering argument gives (2) for the refined class.

Consequently finite unbounded contacts for a square rational shift force at least

    (3/log 2) log log X − O(1)

actual base-2 Wieferich contacts across these three disjoint types, with bounded odd depth (exact depth one under eventual squarefreeness).

## 4. Limitation and comparison

This explicit color-wise leading coefficient does not follow just by counting all unbounded reciprocal contacts, which need not occupy specified residue classes. The existing cross-base reciprocal recurrence theorem gives a stronger order of magnitude for a non-color-specific bank, namely asymptotically at least a constant times iterated log_2 X·log_3 X/log_5 X in the independent case. The point here is the separate bound in each indicated color and the elementary consecutive-zero proof; no priority claim is made.

The bound supplies a conditional obstruction using only a localized counting hypothesis: if, for even one of the two classes 3 or 5 modulo 8, the number of base-2 Wieferich primes up to X has liminf after division by log log X strictly less than 1/log2, then a fixed odd rational positive shifted-power family cannot have only finitely many ordinary contacts in that class. In fact it must have infinitely many ordinary contacts there. For square rational b the same statement applies to the refined color 17 modulo 32 with 2 nonquartic. This is a conditional implication: no such Wieferich-prime upper bound is presently invoked or established. These results do not unconditionally exclude eventual squarefreeness or prove squarefree infinitude.

## 5. Complementary color 7 over the sign union

The complementary norm theorem gives the same count in color 7 modulo 8 over the union of the two signed source families. For positive rational b=u/v as above and m=2^j, use odd signed a and the odd numerator N_a=|u^m−2^a v^m| for positive a, or |2^(−a)u^m−v^m| for negative a. At color 7, ord_p(2) is odd and the quotient F_p^×/<2> has 2-primary part C_2. The actual equation b^m=2^a implies exactly one sign of b belongs to <2>. Take a0=1 if b≤1 (N_a0=2v^m−u^m≡1 mod8) or a0=−1 if b>1 (N_a0=2u^m−v^m≡1 mod8). For all sufficiently large positive odd a, N_a=2^a v^m−u^m≡7 mod8, and all its prime divisors are 1 or 7 modulo 8 by the quadratic supplementary law for 2. Thus the anchor color valuation parity is even and the later parity odd. Freeze any finite exclusions and all relevant anchor factors by fixing rational 2^a modulo p^(v_p(N_a0)+1); choose an even period L sufficiently large that a0+L t is in the positive large range for every t≥1. Multiplication by a power of 2 or absolute sign does not affect valuations at odd p, so the same exact tame-phase covering proof applies to these rows, yielding (2) for the sign union.

If b is a rational square, each such color-7 contact belongs to the minus sign only: b is a square modulo p, hence has odd order (since v2(p−1)=1), and in the two possible quotient classes only its own class can be the identity (−1 has even order and is outside <2>). For arbitrary b no single sign density assertion is made. Thus if both signed families have finitely many unbounded contacts, the three disjoint colors 3,5,7 give at least (3/log2) log log X−O(1) actual bounded odd-depth Wieferich primes across the sign union, and for square b adding the refined color17 gives (4/log2) log log X−O(1). The single-sign conclusions of §§2–3 are unchanged. Finite ordinary contacts in both signs of the relevant color give the same count without odd bounded-depth assertion.

## 6. A stronger localized upper-count obstruction by uncovered density

On any one of the fixed anchor progressions constructed above, enumerate increasingly the distinct new color primes that actually occur to odd depth on some positive t, outside the frozen set:

    p_1 < p_2 < ...,
    Z(X)=#{i:p_i≤X},   d_i=ord_{p_i}(2).

Each has one tame contact class t≡r_i mod e_i, e_i=d_i/gcd(d_i,L), r_i nonzero. These classes cover all positive integers, by the anchor argument. The same exponential-polynomial lemma shows that ANY block of 2^j consecutive integers contains a t uncovered by the classes of the first j primes. Indeed the product for this finite list is nonzero at 0 and has at most 2^j distinct nonzero frequencies. Consecutive zeros starting anywhere would again contradict the Vandermonde determinant (multiplying each column by a nonzero power of its frequency).

Every uncovered positive t≤N is covered by some prime p_i with i>j and p_i≤exp(C_0 N), by the actual norm size bound. This remains valid for color 7 with its rational negative anchor because the parameter is eventually positive and its odd numerator has the same exponential bound; the initial finite t are handled by selecting L sufficiently large. A class with modulus e_i hits at most N/e_i+1 integers in this interval. Thus whenever Z(X)=o(log X), for every fixed j we may divide by N and let N→∞ to obtain

    2^(−j) ≤ L ∑_{i>j} 1/d_i.                       (3)

If the tail diverges the inequality holds in the extended sense. More explicitly, the finite sample upper cover count is at most N L∑_{i>j}1/d_i + Z(exp(C_0 N)); the last term is o(N) by hypothesis. No interchange of upper density of an infinite union without that actual height control is used.

Suppose now that b≠1 (positive odd rational), so 2 and b are multiplicatively independent. Every prime in the new bank is an actual contact of at least one sign, hence the subgroup generated by 2 and b modulo p is contained in the group generated by 2 and −1, of order at most 2d_p (for colors 3,5 and the refined color, −1 is already in <2>). A square box of exponent pairs (i,j) with side length O(sqrt(d_p)) has more than 2d_p elements. Two distinct pairs collide modulo p, giving p dividing the nonzero numerator of 2^i b^j−1 with |i|,|j|=O(sqrt(d_p)). Multiplicative independence makes this numerator nonzero, and its logarithmic height is O_b(sqrt(d_p)). Therefore

    d_p >>_b (log p)².                                  (4)

This is the elementary rank-two collision bound; no density or square-lift assumption enters.

Assume the original signed family has only finitely many ordinary actual contacts in a selected color 3 or 5 (or the refined color for square b), and suppose

    limsup_{X→∞} W_color(X)/log log X < 2/log 2,         (5)

where W_color counts ALL base-2 Wieferich primes in that class, not only contact primes. Freeze the finitely many ordinary contacts in the initial excluded set. Pick a constant C strictly between the limsup in (5) and 2/log 2. Every new p_i is Wieferich and in that color, so

    i ≤ Z(p_i) ≤ C log log p_i+O(1),
    log p_i ≥ exp((i−O(1))/C),
    Z(X)=O(log log X)=o(log X).

By (4), the tail sum in (3) is then O(exp(−2j/C)). Since 2/C>log 2, this is o(2^(−j)) as j grows, contradicting (3). Thus, under finite ordinary contacts in that color, necessarily

    limsup_{X→∞} W_color(X)/log log X ≥ 2/log 2.         (6)

Equivalently, the strict localized upper-count hypothesis (5) implies infinitely many ordinary actual contacts of both signs in the selected color. In particular it rules out either signed family being eventually squarefree. The same implication with color 7 in the union can be stated whenever there are only finitely many ordinary contacts over that union; for square b they all belong to the minus family as before.

For b=1 the multiplicative independence argument is not available, but d_p≥log(p+1)/log2 is immediate from p|2^{d_p}−1. The same tail argument gives the weaker limsup threshold 1/log2, already implied by the unconditional cover count under finite ordinary contacts. The upper-count hypothesis (5) is strictly an additional conditional assumption and is not supplied by any current global density bound. The prior non-color-specific inverse-contact count is stronger in order of magnitude, but cannot replace this localized color class condition.

## 7. Two-scale source count and stronger lower-limit threshold

There is a useful finite-scale strengthening of (3) that avoids any asymptotic interchange. For the exact new source bank of one fixed anchor progression, put j=Z(X). If b≠1, choose N=floor((log X)^2) for X sufficiently large. As above, each block of 2^j consecutive t contains an uncovered integer. Every such t in 1..N must be covered by a new source p_i>X with p_i≤exp(C_0 N). The rank-two bound (4) gives d_i≫_b(log X)^2 and e_i=d_i/gcd(d_i,L)≥d_i/L; consequently each tail class covers at most

    N L/d_i + 1 = O_{b,L}(1)

members of the finite sample. Summing over them proves the unconditional two-scale inequality

    floor(N/2^{Z(X)}) ≤ C_1 [Z(exp(C_0 N))−Z(X)],        (7)

with a fixed C_1. In particular,

    2^{Z(X)} ≥ N/[1+C_1 Z(exp(C_0 N))].                (8)

The latter follows by adding 1 to the floor bound, and remains valid if 2^{Z(X)}>N.

Under the hypothesis that there are finitely many ordinary contacts in the selected color, freeze all of them so that the bank consists of actual Wieferich primes. Suppose just the additional upper hypothesis

    W_color(Y) ≤ (log Y)^{o(1)}                         (9)

as Y tends to infinity (equivalently, for every epsilon>0 the count is O_epsilon((log Y)^epsilon)). Since Z≤W_color and log log exp(C_0 N)=2 log log X+O(1), the logarithm of the denominator in (8) is o(log log X). Taking logarithms gives the stronger necessary lower limit

    liminf_{X→∞} W_color(X)/log log X ≥ 2/log 2.         (10)

If the localized count has the stronger order upper bound W_color(Y)=O(log log Y), then (8) instead gives

    W_color(X) ≥ (2/log 2) log log X
                 − (1/log 2) log log log X − O(1).     (11)

Thus in the subpower-logarithmic regime even a strict *lower-limit* deficit below 2/log2 forces infinitely many ordinary contacts in the selected color. More generally if W_color(Y)=O((log Y)^alpha) for a fixed 0≤alpha<1, (8) gives liminf at least 2(1−alpha)/log2. For b=1 replace N by floor(log X), using d_p≫log p; the same calculation gives thresholds 1/log2 and (1−alpha)/log2 respectively. No such upper count is established here. The finite two-scale (7) itself is unconditional and concerns the actual contact bank, not all primes.

## 8. Two disjoint color-5 subtypes by the target's quadratic character

For an odd rational target b≡3 or5 modulo 8, the color theorem's rational addendum supplies two disjoint anchor progressions with m=2, namely a≡2 mod4 anchored at 2, and a≡0 mod4 anchored at 0. In the latter progression the anchor norm M_0=u²+v² has 2-adic valuation one; its odd part is 5 modulo8 since u² and v² have opposite residues 1,9 modulo16. Thus both anchor types have odd color-5 valuation, whereas all large positive later rows have even color-5 valuation. Freeze all color-5 factors of each respective anchor, and take each corresponding L to be a sufficiently large multiple of4. The same covering argument applies separately (the factor2 at the second anchor does not affect odd-prime valuations).

At any color-5 witness the order d=ord_p(2) is 4 times an odd integer w. Write b≡2^r modulo p. The equation b²=−2^a implies 2r≡a+2w modulo4. Hence on the first progression r is even, on the second it is odd. Since 2 is nonresidue, these distinguish exactly the two possible quadratic character values of b at the *actual contact prime*. Both signs have the same parity exponent class and b and −b both belong to <2>, as in the original theorem. The banks are disjoint, not just different reciprocal representations.

All the unconditional counts (2),(7) and conditional localized thresholds apply separately to these two color-5 subtypes, with W_color replaced by the count of Wieferich primes satisfying p≡5 mod8 and the indicated quadratic character (b/p)=+1 or −1. In particular finite ordinary contacts combined with (9) forces each subtype's lower limit at least 2/log2 (b≠1 is automatic from b≡3,5 mod8), and together with color 3 it forces the sum of three disjoint subtype counts to have lower limit at least 6/log2, if (9) holds on each. Without an upper hypothesis, (2) already forces the total lower bound (3/log2) log log X−O(1) under finite ordinary contacts, or under finite unbounded contacts with the bounded odd-depth assertion. No claim is made about these localized counts unconditionally from above.

## 9. Sharper odd-modulus uncovered density

For any of the color banks above, enlarge L to be divisible by 2,4,1,8 for the colors 3,5,7,refined17 respectively. The corresponding source orders have those exact 2-primary parts (color 7 has odd order), so every remaining contact modulus e_i=d_i/gcd(d_i,L) is odd.

Here is a sharpened density lemma for arbitrary odd moduli, still assuming every class avoids 0. Given j finite forbidden classes t≡r_i mod e_i, for each choose an odd prime q such that v_q(r_i)<v_q(e_i) (choose any representative of r_i and a prime-power divisor where it is nonzero). Put h=v_q(r_i) and a=r_i/q^h mod q, with a∈{1,...,q−1}. Enlarge the forbidden class to

    t≡a q^h mod q^{h+1}.

It still avoids 0. For a fixed q these enlarged classes are disjoint unless identical: each specifies both the valuation v_q(t)=h and the first nonzero q-adic digit a. At each h≥0 there are q−1 such classes, each of density q^{−h−1}. If k_q is the number of original classes assigned to q (counting duplicates), at most the k_q largest cylinder densities can be removed. Writing k_q=(q−1)d+r with 0≤r<q−1, their union leaves density at least

    q^{−d}(1−r/q) ≥ q^{−k_q/(q−1)}.

The inequality follows from concavity of log(1−r/q) between r=0 and r=q−1. The restrictions at distinct q are independent by the Chinese remainder theorem, since only finitely many prime-power moduli occur. The actual uncovered density is therefore at least

    exp(−∑_q k_q λ_q),       λ_q=log q/(q−1).           (12)

In particular λ_q≤λ_3=log3/2, since λ_q decreases for q>1, and ∑k_q=j. Hence that density is at least 3^{−j/2}, stronger than the earlier 2^{−j}. We use (12) only for density of a fixed finite prefix, not for a bound on gaps or arbit