# Ordinary square-owner clearance by native rank, independent of prime height

1 January 2027. This is an actual ordinary-owner screen complementary to earlier linear prime-height clearance and polynomial private-rank screens. It excludes low native orders for ordinary square contacts even at primes of unrestricted, possibly exponential height. It leaves common Wieferich owners and high-order ordinary singleton owners.

Fix an odd integer B>1 and epsilon>0. There is a fixed positive integer k such that for C=B^k the following holds. For any T=T(X) with T=o(X^(2/3)), a bank of at least (1-epsilon-o(1)) Pi_X prime rows r in [X,2X], Pi_X the number of primes there, has NO actual ordinary square owner p²|2^r+C with D_p=ord_p(-2)<=T. Here ordinary means q_p(2) nonzero mod p, equivalently ord_(p²)(-2)=pD_p. No upper bound on p and no residual-index condition are used. In terms of d=ord_p(2), use D_p<=2d: for example every ordinary square owner in the retained bank has d>X^(2/3-delta) for any fixed delta>0, once X is large. At T=h X^(2/3) the additional relative loss is O_C(h^(3/2)), so the fixed critical-scale constant can be made arbitrarily small after fixing C.

## 1. Uniform convergent small-period tail and a fixed power clearing its head

For every odd p write D=D_p. Since p divides the nonzero integer (-2)^D-1, D>=log(p-1)/log 2. Also D|p-1. The usual elementary bound phi(D)>>D/loglog(3D) gives
    1/phi(p D)=1/((p-1)phi(D))
       << loglog(3p)/(p log p).
The latter sum over all primes converges (Chebyshev bound or PNT and dyadic summation). Its tail is independent of the shift C, because D depends only on base 2.

Choose fixed U sufficiently large that the tail sum for p>U, times the absolute Brun--Titchmarsh constant in the estimate below, is at most epsilon/2. Choose the fixed k divisible by every odd prime <=U. For p<=U ordinary, actual divisibility p²|2^r+B^k implies
    r q_p(2)=k q_p(B) mod p
(by taking (p-1)-st powers), unless p divides B, when no contact is possible at all. The right side is zero while q_p(2) is nonzero, and r prime exceeds U for large X. Contradiction. Thus there are no ordinary square owners p<=U on those prime rows.

For any p>U ordinary with any actual square contact, the exponent phase modulo pD is a single class; its reduced classes with pD<=sqrt X contain at most O(X/(phi(pD)log X)) primes by Brun--Titchmarsh. A nonreduced phase cannot have a sufficiently large prime row in this range, because all prime divisors of the modulus are <=sqrt X. Summing over all p>U (overcounting those without a contact) deletes at most epsilon/2 times Pi_X for large X, by the choice of U and Pi_X~X/log X. No rank restriction is needed for this small-period part.

## 2. Large lifted periods, low native rank, and rank-two inventory

It remains to exclude actual ordinary square owners with pD>sqrt X but D<=T=o(X^(2/3)). For sufficiently large X, T<X<=r, and the intrinsic quotient order Q=ord_(F_p^×/<C>)(-2) divides r. It cannot equal r because r>D, so Q=1. The actual contact (-2)^r=C yields equal tame cyclic subgroups <−2>=<C> modulo p. Thus we may use the elementary rank-two collision inventory:
    # distinct such primes p with L/2<D<=L <<_C L^(3/2)/log(2L)
for every L>=2. Proof: in the subgroup of size D<=L, among more than D signed monomials (-2)^i C^j with 0<=i,j<=floor(sqrt L) there is a collision. Hence p divides a nonzero rational numerator of (-2)^u C^v-1 with |u|,|v|<=sqrt L and (u,v) nonzero. Nonvanishing follows from multiplicative independence (C odd >1). Each numerator has log absolute size O_C(sqrt L), and there are O(L) of them. Since p>D>L/2, the total count follows by the logarithmic product budget. Summing dyadically bounds the full order<=L inventory by the same order of magnitude.

Set L0=(log X)^B0 with any fixed B0>2, e.g. 4. The inventory of all candidate primes with D<=L0 is polylogarithmic in X. If pD>sqrt X, its ordinary square phase has at most 1+X/(pD)=O(sqrt X) integer-row hits. Thus their entire contribution is o(Pi_X), using the fixed inventory constant (k and C are now fixed).

For each higher dyadic order bin L/2<D<=L with L between L0 and O(T), p>D>L/2. The square phase modulus pD exceeds L²/4, so by integer spacing each p has at most O(1+X/L²) row hits, regardless of p height. Consequently the bad rows contributed by the bin are at most
    O_C((L^(3/2)/log(2L))(1+X/L²)).
These bounds even count all ordinary-period contacts in the bin, whether or not their period exceeds sqrt X, which is harmless. Summing geometric dyadic ranges and dividing by Pi_X, the removed relative fraction is
    O_C(log X [ L0^(-1/2)/log L0 + T^(3/2)/(X log(2T)) ]).
The first term tends to zero because B0>2. The second tends to zero for T=o(X^(2/3)): for T>=X^(1/3) the log ratio is O(1), and smaller T have a stronger polynomial saving. If T<L0 only the preceding small-inventory count is needed. At T=h X^(2/3), its size is O_C(h^(3/2)).

Together with Section 1 this proves the claimed high-relative-density bank; adjust U once to absorb harmless factor-of-two choices in the epsilon convention. No unknown Wieferich distribution was needed. The entire large-period low-native-order obstruction was removed by actual rank-two contact inventory and exact period spacing.

## Scope

The ordinary-square phase pD is essential here. At a base-two Wieferich prime the square phase may instead equal the native period D, so the large-order spacing argument does not give the same result for that branch. The statement concerns a fixed chosen power shift C=B^k and creates no universal bound on arbitrary c. It may be combined with earlier ordinary linear-height screens and native private-rank barriers at their respective additional density losses. In particular it does not establish a squarefree value or close Erdős #1102.