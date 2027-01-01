# Anchor-ratio uniform relative clearance of ordinary owners and sparse common-W owners

1 January 2027. This is a stronger version of the preceding fixed-anchor progression sieve. A genuine tame order of the fixed anchoring ratio controls conditional densities inside an arbitrarily huge anchor modulus. The ordinary low-native-rank branch can consequently be made arbitrarily rare *relative to a suitable fixed anchor refinement*, unconditionally; there is no need to track the tiny absolute density of a finite CRT sieve. The conditional common-W part needs sparsity only for primes native to BOTH bases, not for all Wieferich primes of the ratio. High-order ordinary singleton owners remain open.

Fix odd c>1 with squarefree anchor 2+c, especially c=3. Put A=-2 and z=c/A=-c/2. All owner primes p are odd and coprime to 2c. Let
    D_p=ord_p(A), F_p=ord_(p²)(A), e_p=ord_p(z).
For every actual square owner p²|2^r+c at an odd prime row r we have A^r=c modulo p², hence in particular
    A^(r-1)=z mod p,  e_p=D_p/gcd(D_p,r-1).
The ratio is a fixed non-torsion rational, so the nonzero numerator of z^(e_p)-1 divisible by p proves e_p >>_c log p. In particular
    sum_p 1/((p-1)phi(e_p)) < infinity,
since phi(e_p)>> e_p/loglog(3e_p), e_p<=p-1, and the prime dyadic count bounds the resulting terms O_c(loglog(3p)/(p log p)) summably.

## 1. Uniform compatibility bound on a fixed anchor progression

Let L be any fixed positive modulus, and restrict prime rows to r=1 mod L. A square phase for p is one residue class modulo F_p whenever soluble. To be compatible with the anchor progression, an actual row has gcd(D_p,L)|r-1. Thus
    e_p | q_p(L):=D_p/gcd(D_p,L).
The intersection of the square phase and anchor progression is at most one class modulo lcm(L,F_p)=L J_p, where
    J_p=F_p/gcd(F_p,L).
For J_p<=X^beta (fixed beta<1), the combined modulus is at most L X^beta<X eventually, and Brun--Titchmarsh gives phase proportion relative to the PRIME anchor rows asymptotic to X/(phi(L)log X) bounded by
    O_beta(phi(L)/phi(L J_p)) <= O_beta(1/phi(J_p)).
If the combined class is nonreduced it contains no such large prime rows. The constant in this relative bound is independent of the fixed L once X is sufficiently large relative to L (log(X/(L J_p)) >= (1-beta)log X/2). The inequality follows prime-power by prime-power from phi(LJ)/phi(L)>=phi(J).

For an ordinary owner p, F_p=pD_p. If p does NOT divide L, then gcd(F_p,L)=gcd(D_p,L), whence J_p=p q_p(L) with p prime to q_p(L). Since e_p|q_p(L),
    phi(J_p)=(p-1)phi(q_p(L)) >= (p-1)phi(e_p).
Thus the conditional relative loss for any such ordinary source with residual period J_p<=X^beta is at most O_beta(1/((p-1)phi(e_p))). This stronger denominator holds EVEN if the anchor ratio z is Wieferich at p, and does not involve the huge modulus L.

If p is common-W (native to both A and c), its square period is F_p=D_p. Then J_p=q_p(L) and its corresponding relative bound is O_beta(1/phi(e_p)). This is a different tail without the ordinary p factor.

## 2. Unconditional ordinary clearance with arbitrarily high relative density

Given any eta>0 and any prescribed fixed anchor modulus L*, choose a fixed U containing all prime divisors of L* and large enough that
    sum_(p>U) 1/((p-1)phi(e_p))
is less than eta divided by a sufficiently large absolute BT constant for beta, say beta=3/4. Enlarge L* to L by all pD_p for ordinary odd primes p<=U. This adds no prime factors >U since D_p|p-1. The anchor value 2+c is squarefree, so on r=1 mod L none of these finitely many p owns a square.

For ordinary p>U, p does not divide L. The uniform relative phase bound of Section 1 for J_p<=X^beta, summed over all such p, removes at most eta of the anchor prime rows, with no factor phi(L) loss. This is a genuine tail union bound at each scale, not an interchange of densities. For the remaining ordinary p with J_p>X^beta, necessarily F_p>sqrt X. If D_p<=T(X)=o(X^(2/3)), then the already proved large-lifted-period actual low-native-rank screen gives only o(Pi_X) rows in the entire prime dyad, by the equal tame subgroup rank-two inventory and period spacing; on the fixed anchor AP this is still o(1) relative. Thus in this refined fixed AP, a relative fraction >=1-eta-o(1) of prime rows has no ordinary actual square owner with D_p<=T(X). The result is unconditional for the fixed c and arbitrary eta, though the absolute prime density of the chosen progression may be small.

This strengthens the positive-density triangular finite sieve: no lower bound on the small surviving absolute density need be traded against an unconditional ordinary tail, since the anchor ratio supplies the uniform relative bound. The remaining high-native-rank ordinary branch is not counted.

## 3. Conditional uniform removal of ALL common-W square owners, using only common-W sparsity

Impose the explicit additional hypothesis that the number of primes native to both fixed bases 2 and c up to Y satisfies
    W_both(Y) <<_c (log Y)^gamma
for some fixed 0<=gamma<1. This is NOT known, and is not a consequence of the known density of non-Wieferich primes. It is weaker than imposing the same sparsity on all Wieferich primes of the anchor ratio z.

For any common-W prime we have F_p=D_p and e_p>>log p as above, so the count of these primes with e_p<=E is
    O_c(E^gamma)
by applying the assumed global envelope at p<=exp(O_c(E)). Therefore
    sum_(p common-W) 1/phi(e_p) < infinity:
the dyadic E-bin contributes O_c(E^(gamma-1) loglog(3E)), summable for gamma<1.

Choose beta strictly between max(gamma,1/2) and 1, and a fixed E0 making the tail over common-W e_p>E0 sufficiently small relative to eta. The set of primes e_p<=E0 is finite because each divides a numerator of one of the finitely many nonzero z^e-1; in particular clear all common-W primes in that set by choosing L* divisible by their square periods D_p. Then enlarge L* by the ordinary-small-prime construction of Section 2, choosing U after L* so p>U does not divide the resulting L and all ordinary tail probabilities are small.

For every remaining common-W prime with J_p<=X^beta, Section 1 gives relative bound O_beta(1/phi(e_p)), summable with tail <eta/2 by the choice of E0. This bound is uniform in the final huge L, so the additional ordinary clearing cannot enlarge the relative tail estimate. For larger J_p>X^beta, each square owner hits at most 1+X/(L J_p)=O(1+X^(1-beta)/L) integer rows inside the anchor dyad. Such p is at most sqrt(2^(2X)+c), hence the global envelope bounds their number by O_c(X^gamma). Divide the total spacing bound by the anchor's prime count asymptotic to X/(phi(L)log X): the relative incidence is
    O_L(X^(gamma-1) log X + X^(gamma-beta) log X)=o(1)
since gamma<beta<1. This counts ALL common-W square owners of larger residual period, with no native-rank or height restrictions.

Consequently under the stated common-W envelope, for each eta>0 and every prescribed fixed anchor modulus one can choose a fixed refinement L so that at least relative 1-eta-o(1) of its prime rows have NO common-W square owners of ANY rank, and NO ordinary square owner with D<=T=o(X^(2/3)). Split eta between the two summable tails before choosing E0,U. The proof uses only common-W sparsity, not all ratio-W primes. In fact at any actual square contact on sufficiently large prime rows p!=r, the Fermat-quotient identity forces A-W implies c-W, because r q_p(A)=q_p(c), so there is no additional unmatched A-W square-owner branch outside common-W. Thus all square owners on this bank, if any, must be ordinary with high native rank.

## Scope

The unconditional part makes ordinary low-order owner loss arbitrarily small in a fixed anchor refinement, independent of its tiny absolute density. The conditional common-W part cleanly eliminates the whole W square-owner branch at the same high-relative-density scale under the explicit gamma<1 envelope. Neither part controls the ordinary high-order isolated-owner branch, proves the common-W hypothesis, or yields an actual squarefree value/infinitude theorem.