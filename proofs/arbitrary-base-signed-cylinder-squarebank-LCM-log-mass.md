# Signed fixed-cylinder squarebanks: a quadratic LCM bound and a logarithmic unconditional mixed bank

January 2, 2027. AI-assisted elementary result for all integer bases, both signs, and arbitrary integer-exponent cylinders. This supersedes the earlier finite-squarebank/valuation-freezing alternative. The mixed bank is unconditional; the assertion that any fixed cylinder admits arbitrary high square-contact witnesses is conditional for general independent shifts. It is not a fixed-shift squarefree-infinitude theorem.

## 1. Statement

Fix integers a≥2, c≠0 (signed shift), modulus M≥1, residue u mod M. For large positive n≡u mod M, write F_n=a^n+c>0. Consider odd primes p∤acM. Define two disjoint actual prime banks:

* S: p² divides at least one sufficiently large F_n in the cylinder.
* B: p divides at least one such F_n, and v_p(a^{p−1}−1)≥2 while v_p(c^{p−1}−1)=1.

Use v_p(0)=∞, in particular when c=±1. The sign of c does not affect the native valuation.

Then for all sufficiently large X,

    #S(X)+#B(X) >>_{a,c,M,u} log X,                         (1)

where each count is over distinct primes ≤X. More strongly, an actual block of consecutive cylinder rows with max F_n≤X has its least common multiple satisfying

    log lcm(F_n in the block) >>_{a,M} (log X)^2,           (2)

and the same lower bound holds after removal of all prime factors in any fixed finite set. Every remaining factor belongs to S∪B. If S is finite, then

    ∑_{p≤X, p in B} log p >>_{a,c,M,u} (log X)^2.            (3)

In particular, writing W_a(X) for the number of base-a Wieferich primes ≤X, the explicit hypothesis

    liminf_{X→∞} W_a(X)/log X=0                            (4)

ensures S is infinite in every fixed cylinder for every nonzero signed c. If W_a(X)=o(log X), (1) gives #S(X)>>log X for every sufficiently large X. No such upper bound for W_a is asserted here. In the special case c=±1 or multiplicatively dependent |c| and a, the count #S(X)>>log X is unconditional.

## 2. Exact local square-contact classification

Every odd prime p∤acM that divides at least one F_n in the cylinder either belongs to S or B. Indeed let t=ord_p(a). Its contact repeats at arbitrarily large positive exponents in the same cylinder, as a single compatible tame phase modulo lcm(M,t).

If a is ordinary, so v_p(a^{p−1}−1)=1, then a generates a subgroup of the units modulo p² of order tp. This subgroup is the full preimage of its reduction modulo p, so the target −c lies in it. A unique square phase exists modulo tp. The wild p digit is compatible with the original cylinder since p∤Mt. CRT therefore supplies arbitrarily large actual p² contacts in the cylinder.

If both a and c are Wieferich, both a^n and −c lie in the prime-to-p order subgroup modulo p²; reduction is injective there, so each tame contact is already a square contact.

The remaining type is a Wieferich and c ordinary. Here a^n and −c cannot agree modulo p², by comparing their (p−1)st powers. These primes belong to B, are disjoint from S, and every actual incidence is of exact depth one. This exhausts all possibilities.

If c=±1, B is empty. If |c|>1 and a,|c| are multiplicatively dependent, choose positive integers r,s with a^r=|c|^s. For p∤rsac, raising both sides to p−1 and using LTE shows their native valuations coincide. Thus B is finite in this case as well.

## 3. Valuation-layer overlap and actual LCM

Take a large integer N and let n_1 be the first n≥N in the prescribed cylinder. Let K=floor(N/(8M)), and n_i=n_1+(i−1)M for 1≤i≤K. All these rows are positive for large N. For each prime dividing a, v_p(F_{n_i}) is exactly v_p(c) when N is sufficiently large, so the total fixed factor C_a supported on primes dividing a is independent of i. Put Q_i=F_{n_i}/C_a; then gcd(Q_i,a)=1 and

    ∑_{i=1}^K log Q_i ≥ K N log a−O_{a,c}(K).              (5)

For each prime power p^j with p∤a define h_{p,j}=ord_{p^j}(a) and its effective cylinder period

    e_{p,j}=h_{p,j}/gcd(h_{p,j},M).

Let b_{p,j} count the incidences p^j|Q_i across the K actual rows. Since Q_i is a unit factor times F_{n_i} at p∤a, the contact criterion is exactly a^{n_i}≡−c mod p^j. Whenever nonempty, this is a single residue class of i modulo e_{p,j}: two hits imply h_{p,j}|M(i−l), and conversely multiplying by a^{M e_{p,j}} preserves a hit. If b_{p,j}≥2, e_{p,j}≤K−1 and

    b_{p,j}−1 ≤ K/e_{p,j}.

For a fixed e≥1, every p^j with e_{p,j}=e divides a^{Me}−1, since its full order divides Me. For each such p, the number of j with this effective period is at most v_p(a^{Me}−1). Consequently

    ∑_{(p,j): e_{p,j}=e} log p ≤ log(a^{Me}−1) ≤ Me log a.

No primitive divisor input is involved, and the same order argument is valid at p=2 when gcd(a,2)=1. The exact overcount between the log product and log LCM is bounded by

    ∑_i log Q_i−log lcm_i Q_i
    = ∑_{p,j:b_{p,j}≥1} (b_{p,j}−1) log p
    ≤ ∑_{e≤K}(K/e)∑_{(p,j):e_{p,j}=e} log p
    ≤ M K² log a.                                         (6)

Only repeated valuation layers enter; no assumption of squarefree rows is needed. Comparing (5) and (6), using K≤N/(8M), gives

    log lcm_i Q_i ≥ K N log a−O_{a,c}(K)−M K² log a
                 ≥ (3/4) K N log a >>_{a,M} N²             (7)

for all large N.

Since n_i≤N+M+N/8, every F_{n_i} is at most exp(C_a' N) for a fixed C_a'>2 log a, all sufficiently large N. Given X, take N=floor((log X)/C_a'); then all row values are ≤X and (7) gives (2). Any fixed finite set of primes accounts for at most O(log X) per prime in the log LCM, because the largest power contributed by a given prime is ≤X. We may delete primes dividing 2acM or any fixed additional inventory and retain the quadratic log mass. Every remaining prime lies in S∪B by §2, and every prime contributes at most log X to that mass. This gives (1). If S is finite, it too can be removed, retaining the same quadratic mass on B, where all individual valuations are one. This proves (3). The remaining statements follow immediately since #B(X)≤W_a(X), and B is finite for the two dependent-shift special cases in §2.

## 4. Signed finite-family frozen-anchor diagonals at base two

Take a=2. Let C be any finite family of nonzero signed integers, with a genuine squarefree positive anchor F_{n0}=2^{n0}+c>0 for every c∈C and n0>v_2(c) for every c. Under (4) for base two, arbitrarily high square witnesses exist for every c in every fixed exponent cylinder. The condition is unnecessary if all shifts are signed powers of two.

Fix a prime cutoff P and requested congruence n≡n0 mod A. Adjoin every odd prime p≤P order ord_{p²}(2) to A and freeze the anchor exponent residue. The resulting progression is nonempty and all its large positive rows remain squarefree at every p≤P for all shifts, by equality of odd p² residues and by v_2(2^n+c)=v_2(c) for n>v_2(c). Process each signed c in turn: find a p>P outside the finite previously used inventory with an actual p² contact in the current cylinder, then freeze the corresponding row residue modulo ord_{p²}(2), along with all current constraints. This leaves an infinite compatible arithmetic progression containing arbitrarily large positive rows. If desired, one can preserve the exact valuation at each chosen witness by adjoining the order modulo one higher power. Continue through every c∈C.

Repeat with P→∞, A containing k!, and any increasing lower bound on n. The actual positive exponents n_k converge profinitely to the genuine integer anchor n0, remain squarefree at every p≤P_k for every shift, yet all those shifted powers are nonsquarefree at every n_k via distinct new high witnesses. For example n0=2 and C={1,2,3,6,7,9} gives squarefree anchor values {5,6,7,10,11,13}. Signed homogeneous families already admit unconditional primitive-rank constructions, and here they also follow from the unconditional dependent-base squarebank.

The new mixed count is an actual integer-row arithmetic constraint. It does not exclude the possibility that all but finitely many prime factors available in a cylinder belong to the asymmetric bank; precisely that hypothesis forces quadratic logarithmic mass in B by (3). Nor does it assert nonsquarefreeness or squarefree infinitude for all full integer rows of any one fixed shift.
