# Infinitely many primes of two prescribed residue classes dividing fixed dyadic shifts

## 1. Elementary theorem

For every fixed positive odd integer b, each of the classes 3 and 5 modulo 8 contains infinitely many distinct odd primes p for which

    2^n ≡ b (mod p) and 2^n' ≡ -b (mod p)

for some nonnegative integers n,n'. In particular both signed shifted-power families 2^n±b have infinitely many distinct contact primes in each class. Each congruence recurs at all sufficiently large exponents in its order class.

More strongly, fix any m=2^j with j≥1. For either class, infinitely many distinct such primes occur to odd valuation in actual reciprocal rows

    M_a = b^m + 2^a,

where a ranges over positive odd exponents for class 3, and positive even exponents for class 5. For any finite set of primes F, there is an explicit infinite arithmetic progression of such a on every sufficiently large member of which a prime of the specified class outside F has odd valuation in M_a.

Proof. Every odd prime p dividing M_a is prime to 2b. Since b^m is a square, the identity b^m=-2^a modulo p implies

    (-2/p)=1 if a is odd,
    (-1/p)=1 if a is even.

Thus all prime divisors of M_a are congruent to 1 or 3 modulo 8 in the odd case, and 1 or 5 modulo 8 in the even case, by the ordinary quadratic supplementary laws. In either case, M_a is odd.

Now let p be in the relevant nontrivial class, 3 or 5 modulo 8. Since (2/p)=-1, the order d_p of 2 modulo p has the full 2-primary part of p-1: writing p-1=2^t u with u odd, Euler's criterion 2^((p-1)/2)=-1 implies that 2^t divides d_p. Hence H_p=<2> has odd index in the cyclic group F_p^×, and it contains -1. The congruence b^m=-2^a lies in H_p. Raising to the power m is an automorphism of the odd-order quotient F_p^×/H_p, so b itself lies in H_p. Then so does -b. This is an actual-root argument, not merely an order-density inference.

For the odd-exponent family, use the anchor a0=1 and color c=3. For the even-exponent family use a0=2 and c=5. Because b^m≡1 mod8, the anchor M_a0 is congruent to c modulo 8. All its prime divisors are 1 or c modulo 8. Since c²≡1 mod8, the sum of the valuations at primes of color c in the anchor is odd. On the other hand, every a≥3 of the required parity gives M_a≡1 mod8, and thus the total color valuation sum is even.

Enlarge any finite set F to a finite set S containing all color-c prime factors of the anchor. Remove from S primes outside color c (they are not needed). Set h_p=v_p(M_a0)+1 for p in S and

    P=lcm(2, ord_{p^{h_p}}(2) : p in S).

For every a=a0+tP≥3, the congruence 2^a≡2^a0 mod p^{h_p} makes v_p(M_a)=v_p(M_a0) exactly for each p in S. Therefore the total valuation at S is odd, while the total over all color-c prime factors is even. Some prime of color c outside S must occur to odd valuation. This prime divides both signed original shifted-power families by the preceding argument. This proves all assertions. In particular, taking S to include an arbitrary finite collection of previous witnesses gives infinitely many distinct witnesses.

## 2. Explicit bounds and order cutoff

The progression construction gives a simple effective order cutoff. For R≥2, let F consist of all color-c primes p with d_p≤R, a finite set since every such prime divides one of 2^d−1 for d≤R. Let S be the union with the anchor's color-c prime factors. Put L_R=lcm(1,...,floor R) and M=M_a0.

Since ord_{p^h}(2) divides d_p p^{h−1}, the chosen period satisfies

    P ≤ 2 M² L_R.

Indeed, the lcm of the d_p for low-order primes divides L_R. The remaining d_p from anchor primes have product at most the product of these distinct anchor primes, at most M. The product of all p^{h_p−1} over S is at most M. Including 2 gives the displayed bound.

Taking a=a0+P gives a≥3 and yields an odd-valuation witness with d_p>R and

    p ≤ b^m + 2^{a0+2M² L_R}.

Consequently there are witnesses of arbitrarily high tame order in each class, with log log p=O_{b,m}(R), by the elementary Chebyshev estimate log L_R=O(R). This bound concerns actual contact primes, not their ordinariness.

Similarly, to force a prime outside an arbitrary finite set S, the same proof bounds P by 2 M times the product of d_p over S (where S already includes the anchor factors). One can use the actual lcm for sharper numerical bounds.

## 3. Consequences for a hypothetical finite set of unbounded contact primes

For an odd prime p prime to 2b put s_2=v_p(2^{p−1}−1) and s_b=v_p(b^{p−1}−1), interpreting s_b=∞ when b=1. At a tame contact in either signed original shifted family, its valuations are unbounded as the original exponent varies if s_b≥s_2, and otherwise the valuation is constantly s_b. This follows from the cyclic unit group: modulo p^h the principal part of <2> is exactly the subgroup 1+p^{s_2}Z/p^h, and the unit −b or b belongs to it after matching the tame part precisely when its principal depth is at least s_2. Its principal depth equals s_b because p−1 is a p-adic unit. In the bounded case the first mismatch occurs at exactly s_b.

If a reciprocal witness p|b^m+2^a is a bounded original contact, then its exact reciprocal valuation is also s_b. To see this, compare

    (b^m)^{p−1} − (-2^a)^{p−1}.

Since m=2^j is prime to p, LTE gives v_p((b^m)^{p−1}−1)=s_b. The other term has v_p((-2^a)^{p−1}−1)=s_2+v_p(a)>s_b. Their difference has exact depth s_b. Because b^m≡-2^a mod p, the quotient of the difference by b^m+2^a is a p-adic unit (the derivative of X^(p−1) at a nonzero residue). Thus v_p(M_a)=s_b.

It follows from the odd-valuation reciprocal theorem in §1 that infinitely many source primes in each color are either unbounded contacts or bounded contacts of odd depth. More precisely, for every finite prescribed exclusion, there is such a prime outside it. In particular:

- If the original family 2^n+b (or 2^n−b) has only finitely many unbounded odd contact primes, there are infinitely many base-2 Wieferich primes in class 3 and infinitely many in class 5 modulo 8, each an actual contact prime with bounded odd depth for BOTH signed shifts. Indeed s_2>s_b≥1 at every bounded witness, so s_2≥2.
- If either signed family is eventually squarefree, there are no unbounded contacts and every bounded contact has depth one, so each color contains infinitely many base-2 Wieferich primes of actual exact-once depth. A repeated contact cannot evade eventual squarefreeness by occurring only in an initial finite range.
- Even the weaker premise that there are only finitely many ordinary (non-Wieferich) actual contacts forces infinitely many Wieferich contacts of each color, directly by §1, without any claim about their depth.

These are unconditional implications, not an unconditional contradiction to eventual squarefreeness: infinitude of Wieferich primes in the two specified residue classes is not ruled out here. The result proves infinitely many actual contact primes, but does not show any of them must recur at square depth.

## 4. A complementary result for color 7

For every fixed positive odd b and every fixed m=2^j with j≥1, infinitely many distinct primes congruent to 7 modulo 8 occur to odd valuation in actual rows

    N_a = |b^m − 2^a|,   a positive odd.

Every such prime is a contact prime of exactly one of the two signed original families.

Indeed every odd prime divisor of N_a has (2/p)=1, and hence is 1 or 7 modulo 8. A color-7 prime has v_2(p−1)=1 and ord_p(2) odd, by Euler's criterion. The quotient F_p^×/<2> therefore has 2-primary part exactly C_2. The actual equation b^m=2^a implies the class of b in this quotient is annihilated by a power of 2; that class is either identity or the unique involution represented by -1. Exactly one of b,-b belongs to <2>. For b=1, this is always b, so the color-7 witnesses belong to the minus family 2^n−1, never the plus family. This is the only signed conclusion here.

For b≥3 take a0=3: b^m≥9, so N_3=b^m−8≡1 mod8 is positive. For b=1 take a0=1, N_1=1≡1. Thus the total color-7 valuation at the anchor is even. For every sufficiently large odd a, 2^a>b^m, and N_a=2^a−b^m≡7 mod8, so that total is odd. Freeze valuations at any finite set of color-7 primes by fixing 2^a modulo each p^{v_p(N_a0)+1}, and include all color-7 anchor factors. Taking large a in the resulting odd arithmetic progression preserves the even frozen contribution and forces a new odd-valuation prime outside that set. In particular the union of the two signed source sets contains infinitely many such primes; at least one sign does. No assertion is made that each sign separately has infinitely many color-7 source primes.

If both signed families have only finitely many ordinary actual contacts, this also forces infinitely many color-7 base-2 Wieferich primes. If both have finitely many unbounded contacts, then all sufficiently new odd-valuation witnesses are bounded odd-depth contacts for their corresponding sign by the same unit-derivative argument as in §3.

No analytic prime distribution theorem or unproved preprint is used in the arguments above. No claim of literature priority is made. The proofs do not establish the existence of ordinary contacts for arbitrary fixed b, nor any fixed-shift squarefree-infinitude result.


## Addendum: rational targets, exponent parity, and simultaneous contact pairs

This is an elementary extension to the reciprocal norm prime-color theorem. No analytic density input is used.

### 5. Odd rational targets

Replace the positive odd integer b by any positive rational b=u/v, with u,v coprime positive odd integers. The two signed original families are now the integer numerators 2^n v±u, and a contact at an odd prime p prime to uv has the equivalent form 2^n≡∓b modulo p.

Fix m=2^j, j≥1, and use

    M_a = u^m+2^a v^m.

Because u,v are odd, both their mth powers are 1 modulo 8. Every prime dividing M_a is odd and prime to uv. The same quadratic norm conditions hold: odd a gives only prime colors 1,3 modulo 8, while even a gives only 1,5. For p in color 3 or 5, the index of <2> in F_p^× is odd and -1 belongs to <2> because (2/p)=-1. The actual equation b^m=-2^a modulo p implies b and -b both lie in <2>, since m is a power of 2.

The anchors a0=1 and a0=2 still have total color valuation odd, while every a≥3 has total relevant color valuation even. The same finite-period freezing of M_a at any finite set of primes gives infinitely many odd-valuation witnesses in both colors, actual contacts of both signed numerator families. To preserve exact valuations at p, it suffices to preserve 2^a modulo p^{v_p(M_a0)+1}.

All bounded-depth conclusions also extend. For p prime to uv let s_b=v_p((u/v)^{p−1}−1), with infinity allowed when u=v=1. If s_b<s_2, comparing the (p−1)st powers as in the integer theorem gives exact reciprocal valuation s_b, since m is prime to p. Multiplication by v^m does not affect the valuation. Thus every finite-set exclusion yields a color witness which is either an unbounded original contact or a bounded contact of odd depth.

For the complementary color 7 use odd signed integer coefficient exponents a, and the odd integer numerator

    N_a=|u^m−2^a v^m|       if a>0,
    N_a=|2^(−a)u^m−v^m|    if a<0.

Since a is odd, these numerators are coprime to 2uv and nonzero. Every prime divisor is 1 or 7 modulo 8, as b^m=2^a. At color 7 the quotient F_p^×/<2> has 2-primary part precisely C_2, and the class of b is annihilated by m. Exactly one of b,-b belongs to <2>, giving exactly one signed original contact.

If b≤1, use the anchor a0=1, for which N_a0=2v^m−u^m≡1 mod8. If b>1, use a0=−1, for which N_a0=2u^m−v^m≡1 mod8. For all sufficiently large positive odd a, N_a=2^a v^m−u^m≡7 mod8. Freeze all anchor color-7 valuations and an arbitrary finite color-7 set by fixing rational 2^a modulo each p^{v_p(N_a0)+1}; multiplication by a power of 2 and the absolute value do not change odd prime valuations. The even frozen contribution and odd total force a new odd-valuation color-7 prime. This gives infinitely many witnesses across the union of the two signs. In the edge case b=1 all color-7 witnesses are minus contacts, never plus contacts.

### 6. Exponent parity in color 5

For any rational b as above, color 5 has infinitely many actual contacts in EVEN exponent rows of both signs, with the same odd-valuation reciprocal witness property.

Use m=2 and constrain a≡2 mod4, starting from the anchor a0=2. In the finite-set freezing proof include 4 in the period rather than merely 2, so all large a still have the requisite even anchor parity class and M_a≡1 mod8. At every resulting color-5 prime write d_p=ord_p(2)=4w with w odd, and b=2^r modulo p. Then -1=2^{2w}, and the equation b²=-2^a yields

    2r ≡ a+2w ≡ 0 (mod 4).

Thus r is even. Both contact exponent classes r and r+2w are even.

There is also an odd-exponent extension when b≡3 or 5 modulo 8, using rational modular reduction u/v. The anchor a0=0 gives M_0=u²+v² with v_2(M_0)=1; its odd part is 5 modulo 8 because u² and v² are 1 and 9 modulo 16 in either order. Every odd prime divisor is 1 or 5 modulo 8. Hence the anchor's total color-5 valuation is odd. For large a≡0 mod4, M_a=u²+2^a v² is odd and 1 modulo 8, so the same frozen-period argument forces infinitely many new color-5 primes of odd reciprocal depth. Now

    2r ≡ a+2w ≡ 2 (mod 4),

so both signed contact exponent classes are odd. No analogous odd-row assertion is made for b≡1 or 7 modulo 8.

For color 3 the two signed contact exponent classes always have opposite parity since d_p has 2-primary part exactly 2. If b is a rational square, b is a quadratic residue at every contact p, while 2 is a nonresidue in color 3. Thus the minus rows have even exponents and plus rows odd. In that square case all color-7 union witnesses necessarily belong to the minus sign.

### 7. Simultaneous actual-row pairs of colors 3 and 5

For any rational b=u/v as above, fix m=2^j with j≥1. Given any finite exclusion set F, there are distinct new primes p_3≡3 mod8 and p_5≡5 mod8 outside F, and a sign ε such that BOTH are contact primes in the SAME signed original numerator 2^n v+εu, at infinitely many common positive exponents n.

The witnesses can be chosen to odd depths in two actual reciprocal norms with one common odd parameter t:

    A_t = u^m+2^t v^m,
    B_t = u^(2m)+2^(2t) v^(2m).

At t=1, A_1≡3 mod8 is supported on colors 1,3; B_1≡5 mod8 is supported on colors 1,5. Thus each relevant total color valuation at its own anchor is odd. For all odd t≥3, both norms are 1 modulo 8 and both relevant total color valuations are even. Enlarge the finite excluded set separately by each anchor's relevant prime factors. Freeze A_t at its color-3 set and B_t at its color-5 set by choosing a single common period P, a multiple of 2 and the orders of 2 modulo each prime power p^{h_p}, where h_p is one plus the relevant anchor valuation. Then t=1+kP≥3 preserves both sets' valuations (the second equation uses 2t, so preservation of 2^t suffices). Every such t yields both an odd-valuation color-3 witness outside its excluded set and an odd-valuation color-5 witness outside its excluded set.

These primes are actual contacts of both original signs by §5. Write d_3=ord_{p_3}(2)=2w_3 and d_5=ord_{p_5}(2)=4w_5 with odd w_3,w_5, and choose integer r_i such that 2^{r_i}≡b mod p_i. Their actual reciprocal equations imply

    m r_3 ≡ t (mod w_3),
    2m r_5 ≡ 2t (mod w_5).

Here the sign -1 contributes d_i/2, which vanishes modulo the odd part w_i. Since both odd moduli are coprime to 2m, we obtain

    r_3 ≡ r_5 (mod gcd(w_3,w_5)).

For either prime, the minus-row exponent class is r_i mod d_i and the plus-row class is r_i+d_i/2 mod d_i. The sign change does not affect the congruence compatibility on the odd gcd. It flips the exponent parity at p_3, since d_3/2=w_3 is odd, but does not change parity at p_5, since d_5/2=2w_5 is even. Choose the unique common sign giving equal parities of the two exponent classes. The gcd of d_3 and d_5 is 2 gcd(w_3,w_5), so the congruences for that common sign are compatible by the ordinary CRT. Infinitely many sufficiently large positive n satisfy them simultaneously. More generally, after fixing the appropriate sign at p_3, either sign at p_5 admits infinitely many simultaneous (possibly different) exponents.

This construction can be repeated outside all previous witnesses; hence one obtains infinitely many disjoint pairs of such primes, with infinitely many pairs using one fixed common sign by the pigeonhole principle. The sign is not specified in advance. When b=1, both r_i=0 are available, and the common sign is minus (the plus class at color 3 is odd and the plus class at color 5 is even), as expected.

For a bounded original contact from either color, the reciprocal depth in A_t or B_t equals s_b by §5, because their b-exponents m and 2m are prime to these odd primes. Thus both witnesses have bounded odd depth if they lie outside the unbounded source set. They occur at these exact odd depths at every contact original exponent, including the simultaneous signed rows. In particular, under eventual squarefreeness of either original sign, both are exact-once base-2 Wieferich contacts, because colors 3 and 5 have -1 in <2> and their boundedness criterion is the same for either sign.

This last conclusion is a necessary structural condition, not a proof of ordinary or square-depth recurrence. In the unbounded case this CRT argument only synchronizes tame contacts; it does not assert that arbitrary prime-power contact lifts at the two primes remain simultaneously compatible.


## Addendum: Gaussian quartic refinement for square rational shifts

### 1. Statement

Let b=u/v be a positive rational square, with u,v coprime positive odd integers. Fix m=2^j with j≥3. There are infinitely many distinct primes p satisfying

    p≡17 (mod 32),    (2/p)=1,    2^((p−1)/4)≡−1 (mod p),

which are actual contact primes of BOTH numerator families 2^n v±u. In fact, for every finite exclusion set and a suitable explicit progression of coefficient exponents a≡4 mod8, every sufficiently large member gives a new prime of this type to odd valuation in the actual norm

    M_a = u^m+2^a v^m.

At such primes ord_p(2) has 2-primary part exactly 8. These are tame contact and odd reciprocal depth conclusions, not ordinary-prime conclusions.

### 2. Gaussian quartic character and norm parity

Use the standard quartic residue symbol over Z[i], taking values in the fourth roots of unity at prime ideals of odd norm. An odd Gaussian integer x+iy with x odd and y even is primary if x+y≡1 mod4; it can be made primary by a sign. The supplementary laws are

    (i/(x+iy))_4 = i^((1−x)/2),
    ((1+i)/(x+iy))_4 = i^((x−y−1−y²)/4)

for a primary element. These are the classical laws, for example stated in Gao and Zhao, [Moments of central values of quartic Dirichlet L-functions](https://arxiv.org/abs/2102.02373), equation (2.2). Since 2=i³(1+i)², their combination gives

    (2/(x+iy))_4 = i^(−y/2).                 (1)

Indeed the combined exponent is (2−2x−y−y²)/2, differing from −y/2 by 1−x−y²/2, which is a multiple of 4 since 1−x≡y mod4 and y=2k gives y²/2=2k²≡2k mod4. The symbol on a composite odd denominator is multiplicative over its Gaussian prime factors; (1) also follows from the prime formulas since on multiplication of primary elements the imaginary coordinate is additive modulo 8.

Restrict a≡4 mod8 with a positive. The Gaussian integer

    beta_a = u^(m/2) + i 2^(a/2) v^(m/2)

has norm M_a and is primary up to sign. Because a is divisible by 4 and m by 4, M_a is the sum of two coprime fourth powers. Every prime dividing M_a is odd, prime to 2uv, and congruent to 1 modulo 8: over F_p the ratio of the two fourth-power bases has fourth power −1 and hence order 8. In particular every prime divisor splits in Z[i].

For such p, the two conjugate Gaussian primes over p cannot both divide beta_a. Otherwise their product p would divide both its real and imaginary coordinates, contrary to coprimality. Its valuation at the unique selected Gaussian prime equals the rational valuation v_p(M_a). At either Gaussian prime over p, the quartic symbol of 2 has value +1 or −1 because p≡1 mod8 gives (2/p)=1. Its value −1 is equivalent to 2^((p−1)/4)≡−1 mod p, independent of conjugation. Thus (1) reads

    (2/beta_a)_4 = (−1)^(sum_{p|M_a, 2 nonquartic mod p} v_p(M_a)),

where primary normalization of beta_a is understood.

At a=4 its imaginary coordinate is 4v^(m/2)≡4 mod8, up to the harmless primary sign, hence (1) is −1. At every larger a≡4 mod8 the imaginary coordinate is divisible by 8, so (1) is +1. Therefore the total valuation at the nonquartic-2 primes is odd at the anchor a=4 and even at all later exponents in this progression.

### 3. All the indicated nonquartic primes are actual contact primes of the specified color

Fix any prime p|M_a with nontrivial quartic symbol. Write t=v_2(p−1) and d=v_2(ord_p 2). Since p≡1 mod8, t≥3. The condition 2^((p−1)/4)=−1 gives d=t−1≥2 exactly: the exponent (p−1)/4 has 2-adic valuation t−2, and Euler's fourth-power character is precisely of order 2 here.

The actual root equation is

    b^m = −2^a  (mod p).

Since b is a rational square, its order's 2-primary part is at most 2^(t−1)=2^d. Also its odd-order component belongs to <2>, because b^m belongs to that subgroup and raising to m is invertible on the odd part of the quotient F_p^×/<2>. The 2-primary component belongs to <2> since that cyclic subgroup contains every element whose 2-primary order divides 2^d. Hence b∈<2>. This subgroup contains −1 since d≥2; therefore both signs of b are in <2>, and p is an actual contact prime of both original families.

It remains to identify d exactly. Let f=v_2(ord_p b); we know f≤d. The left side b^m of the actual equation has 2-primary order exponent max(f−j,0)≤max(d−3,0). On the right side v_2(a)=2.
* If d≤2, 2^a has odd order, so −2^a has 2-primary order exponent 1. The left side has exponent 0, impossible.
* If d=3, 2^a has 2-primary order exponent 1, so multiplication by −1 cancels that order-2 component. This case is compatible.
* If d≥4, 2^a has 2-primary order exponent d−2≥2, preserved when multiplied by −1. This exceeds the upper bound d−3 for the left side, impossible.

Thus d=3, t=d+1=4, which means p≡17 mod32 and ord_p(2) has 2-primary part exactly 8, as asserted.

### 4. Finite-set deletion and exact depths

Given any finite exclusion F, retain just primes of the specified type (p≡17 mod32 and 2 nonquartic modulo p). Enlarge it to S by adjoining all the nonquartic-2 prime factors of M_4; the preceding section proves these are of the specified type. Put

    h_p=v_p(M_4)+1,    P=lcm(8, ord_{p^{h_p}}(2) : p in S).

For every a=4+kP with k≥1, we have a≡4 mod8 and

    v_p(M_a)=v_p(M_4)  for every p in S,

by the congruence 2^a≡2^4 modulo p^{h_p}. The frozen valuation sum over S is odd, while the Gaussian norm parity argument gives an even total nonquartic-2 valuation sum for M_a. Therefore at least one such prime outside S occurs to odd depth. Its actual source and its exact dyadic order were proved in the actual-order argument.

The same effective order cutoff as in the earlier reciprocal theorem applies if desired: take F to consist exactly of all primes of the specified type with ord_p(2)≤R, with no additional exclusions. Let L_R=lcm(1,...,floor R) and M=M_4. Using ord_{p^h}(2)|ord_p(2) p^(h−1) gives P≤8M²L_R. Additional fixed excluded primes not dividing M can be handled by multiplying this bound by the lcm of their tame orders. Thus an odd-depth witness of tame order >R occurs by coefficient exponent a=4+P, in particular with log log p=O_{b,m}(R).

For p prime to uv let s_b=v_p(b^{p−1}−1) and s_2=v_p(2^{p−1}−1), with infinity allowed at b=1. If the original contact is bounded (s_b<s_2), then its exact depth is s_b, and so is the reciprocal depth in M_a. Indeed m is prime to p, and the difference (b^m)^{p−1}−(−2^a)^{p−1} has exact depth s_b by LTE, since the first term minus 1 has depth s_b and the second minus 1 has depth at least s_2. The quotient by b^m+2^a is a p-adic unit at the tame contact by the unit derivative of X^(p−1). Multiplying back by v^m preserves the depth.

Consequently infinitely many of the indicated primes are either unbounded original contacts or bounded contacts of odd depth. If either signed original family has only finitely many unbounded contact primes, infinitely many are base-2 Wieferich primes of this more specific residue class and bounded odd depth for both signs. If either family is eventually squarefree they are all exact-once for both signs. If only finitely many ordinary contacts occur, the infinitude of actual contact primes likewise forces infinitely many Wieferich contacts here, with no depth assertion.

### Scope and limitation

The quartic norm argument forces actual prime membership and odd valuations, not the occurrence of any non-Wieferich prime. At bounded contacts of depth one, the first Fermat quotient of b is nonzero while that of 2 is zero, fully consistent with the local root equation and the Gaussian reciprocity calculation. No known bound on the number of such Wieferich primes in this residue class is invoked; in particular their infinitude is not contradicted here. This note neither proves fixed-shift squarefree infinitude nor rules out eventual squarefreeness unconditionally.

