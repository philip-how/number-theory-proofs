# Higher-degree Bernoulli rigidity: degree 19 on composite ranks, degree 25 on odd prime powers

29 December 2026. AI-assisted research note; no priority claim. Strengthens the [earlier composite-rank polynomial collapse](fermat-wild-composite-bernoulli-rigidity.md). It is conditional on a physical polynomial wild profile at an actual native square owner, not an unrestricted squarefreeness theorem.

Let r>3 be odd composite, p with ord_p(2)=2r and p²|2^r+1, and W(z)=Q_p(1−2^(−2z)) for 1≤z≤r−1. For all sufficiently large r, W is identically zero if it equals a polynomial of degree ≤19 on these representatives. If r is an odd prime power, the degree bound increases to ≤25. As before the full order-2r Teich binomial quotient profile vanishes and p≫r³/log^(3/2)(2r). Sufficiency of these polynomial restrictions does not assert that arbitrary actual wild phases satisfy them.

## 1. Two distinct prime factors: remaining subgroup exponents 15 and 17

Use the exact subgroup norm and harmonic recurrence as in the earlier note. Reflection makes any nonconstant degree D even; p≥c r² for these bounded degrees. The earlier argument excludes every D≤14 with two distinct prime factors. For the increased degree ≤19, only D=16 or18 remain, hence k=D−1 is 15 or17. Put q the least prime factor and s another prime factor, q<s, qs≤r. Then q→∞ and q^k=s^k=1 modp by the exact polynomial norm at d=q,s.

We use two height regimes.

### Balanced regime s³≤p/2

Any mixed relation q^a=s^b modulo p with 1≤a,b≤3 is impossible, since both unequal prime powers lie below p. Any positive relation q^a s^b=1 modulo p with a,b≥1 and a+b≤5 is also impossible. Indeed the positive quotient (q^a s^b−1)/p is at most qs·s³/p≤qs/2, but is −1 modulo qs because p≡1 mod qs. This is incompatible for large qs.

If k=15, the two orders can only be 5 or15, since order1 is impossible and order3 contradicts q³,s³<p. If both have order5, their reductions generate a subgroup of size5, impossible by the earlier 14-point monomial argument (or simply using six distinct small monomials 1,q,s,q²,qs,s²). If one has order5 and the other order15, the latter cubed must be a nontrivial power of the former, with exponent 1,2,3 or4 mod5. The first three are forbidden mixed relations; the last gives a forbidden positive relation with total degree4.

Hence both have order15. Write s=q^j in the cyclic order-15 subgroup with j∈{1,2,4,7,8,11,13,14}. The slopes 1,2 give mixed relations; 14,13 give positive q s=1 or q²s=1; 7 gives qs²=1; 8 gives s²=q; 11≡−4 gives q⁴s=1. Only j=4 remains. In that case q⁴=s modp. The integer difference must be positive and ≥p for large r: if q⁴<s then both integers are <p, impossible. Therefore p≤q⁴ and p≥c q²s² imply s≤c^(−1/2)q. The positive integer K=(q⁴−s)/p is bounded, since p≥c q⁴. Reducing modulo q gives s=A q−K for a positive bounded integer A. Both q and s have order15 modulo p, so p divides each Φ_15(q) and Φ_15(Aq−K).

For fixed positive integers A,K the polynomials Φ_15(X) and Φ_15(AX−K) have no common complex root. If ξ and Aξ−K are both primitive 15th roots, taking norms of their complex magnitudes gives 2AK Re ξ=A²+K²−1, making Re ξ rational. But a primitive 15th root has degree8 over Q; ξ+ξ^(-1) rational would give a quadratic equation, contradiction. Therefore their resultant is nonzero, and p divides one of a fixed finite set of integer resultants indexed by the bounded positive A,K. This contradicts p→∞. All slopes are eliminated for k=15.

If k=17, both orders are 17. Write s=q^j, j=1,…,16. The slopes ±1,±2,±3 are excluded by the elementary mixed or positive relations. For j=4, q s⁴=1; for j=−4, q⁴s=1. For j=5, q²s³=1; for j=−5, s³=q². For j=6, s³=q; for j=−6, qs³=1. For j=7, q³s²=1; for j=−7, s²=q³. For j=8, qs²=1; for j=−8, s²=q. All are forbidden relations in the balanced regime, proving exclusion.

### Unbalanced regime s³>p/2

Here s≫r^(2/3) and q≪r^(1/3). The 16 positive monomial argument of the earlier note remains valid with this half-threshold: q⁵,s²<p eventually, and relevant positive quotients are O(r^(1/3))<s−1. Thus k=15 is impossible.

For k=17 both orders are 17. Any mixed relation s^b=q^a with 1≤a≤5,1≤b≤2 is impossible because both powers are <p. Any positive q^a s=1 with 1≤a≤5, or q^a s²=1 with 1≤a≤3, is impossible since the positive quotient after subtracting1 and dividing by p is O(r^(1/3))<s−1 but congruent to −1 modulo s. We also exclude s³=q and q s³=1. For the first, s³−q>0 and, if divisible by p, its quotient is ≤s³/p≪s/q²=o(s), whereas modulo s it equals −q and must be ≥s−q=(1−o(1))s. For the second, the positive quotient is ≤q s³/p≪s/q=o(s) and congruent to −1 modulo s. Both impossible because q→∞, q=o(s).

Writing s=q^j, j±1,…,±8, now j=1,…,5 or j=−1,…,−5 are excluded by the mixed or positive height inequalities. The slopes ±6 are precisely s³=q or qs³=1, and the slopes ±7,±8 are the four equalities listed in the balanced proof. Thus k=17 is excluded also here. This proves the increased degree≤19 collapse on ranks with two distinct prime factors.

## 2. Prime-power ranks, degree≤25

Let r=q^e, e≥2. Reflection makes the actual degree ≤24, and p≥c q^(2e). The Bernoulli multiplication identity in the earlier note forces any nonconstant polynomial P to be a linear combination of B_j(z/r) with j even, j≡1 mod f where f=ord_p(q), and 2≤j≤24. The order f is necessarily odd, at most23. Since p|Φ_f(q), the degree bound φ(f)≥2e holds eventually; q→∞ on any hypothetical unbounded sequence. Thus f∈{5,7,9,11,13,15,17,19,21,23}. There are at most two active indices: (6,16) for f=5, (8,22) for f=7, and just f+1 in all other cases.

The base-2 anchors provide two homogeneous constraints:
    P(1)−P((r−1)/2)=0,
    P((r−3)/2)−2P((r−1)/2)=0.
They hold because the actual arguments of Q_p are 3/4, 3, 9, with Q_p(2)=0. For each active j define two integer polynomials
    A_j(X)=M_j X^j [ B_j(1/X)−B_j((X−1)/(2X)) ],
    B_j^*(X)=M_j X^j [ B_j((X−3)/(2X))−2B_j((X−1)/(2X)) ],
where M_j=2^j times the least common denominator of Bernoulli numbers B_0,…,B_j. The shared scale in both rows of a column is necessary: it preserves the kernel after multiplying the corresponding coefficient by (M_j r^j)^(-1), a unit modp for large p.

For a single active j, a nonzero solution requires p|A_j(r). For two active j,l a nonzero solution of the two anchor equations requires
    p | A_j(r) B_l^*(r)−A_l(r) B_j^*(r).
Whether there is one or two indices, let F_f be the corresponding integer polynomial divided by its positive coefficient gcd. This content is fixed and can be canceled modulo p for all sufficiently large p. Hence p|F_f(q^e). In addition p|Φ_f(q). We check by exact monic division that each polynomial remainder F_f(X^e) modulo Φ_f(X) has a nonzero constant term for every f in the displayed finite set and 2≤e≤φ(f)/2. The associated [exact checker](../checks/fermat-wild-composite-higher-bernoulli.js) uses rational Bernoulli recurrence, integer coefficient products, content normalization and monic cyclotomic division. It reports the following complete table (for each f, the entries are ordered by e=2,3,…,φ(f)/2):
- f=5: -17360475820050.
- f=7: 13109206973376288357, 22447349632787879329.
- f=9: 1023, 675.
- f=11: 1365, 1365, 25290, -13661.
- f=13: -5797530, 2817648, 81915, 81915, -1160690.
- f=15: 47586975, 68667965, -54131097.
- f=17: 212775481, 145635, 15001255, -484518415, -552264265, 695145143, -3568100.
- f=19: 1468005, -1353372291, -67418893059, 1468005, 1468005, 6167120043, 1468005, -45018953.
- f=21: -2213749938433, -1100567940765, -6826666748785, -228641569790, 19124342035209.
- f=23: 5592405, 5592405, 5592405, 5592405, 5592405, 5592405, 33408353715611, 5592405, 29284358591130, -251658271.

All 47 remainders are nonzero (the checker asserts the exact count, and the above table includes all admissible e). Since Φ_f is irreducible, every resultant Res(Φ_f(X),F_f(X^e)) is a fixed nonzero integer. A Bézout identity shows p divides one among finitely many such integers, contradiction as q→∞. This proves the degree≤25 collapse for prime-power ranks.

As in the earlier note, a constant P must be zero from the second base-2 anchor, and full-order Teich binomial quotient vanishing plus the finite-log ratio argument proves the cubic-log lower bound for a resulting actual square owner. All results above are polynomial profile restrictions, not a resolution of fixed-shift squarefree infinitude.
