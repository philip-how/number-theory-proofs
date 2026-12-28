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
