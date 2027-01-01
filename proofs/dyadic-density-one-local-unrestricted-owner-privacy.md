# Density-one local privacy for high-rank actual contacts of arbitrary odd shifts

This is a stronger elementary local privacy result than the [earlier consecutive-power palette](dyadic-consecutive-power-palettes-local-private-owner-cover.md) and [logarithmic-window cyclotomic height bounds](dyadic-cross-color-unrestricted-rough-rank-cyclotomic-height.md). It does not need a palette, Chebotarev, multiplicative independence, or any distribution of common Wieferich primes.

Fix R>=2 distinct positive odd integers c_1,...,c_R and 0<gamma<=1. Let H=H(X)→infinity with H=o(X^(gamma/2)). For every sufficiently large X there is a set of
    (1-o(1)) Pi_X
prime rows r in [X,2X], Pi_X the count of all primes there, such that in EVERY window of length H the following holds simultaneously on all retained rows and all R colors: every actual prime contact p|2^r+c_s with d=ord_p(2)>=X^gamma is private among all distinct labels in that window. In fact any high-rank contact at a retained row cannot share its prime with a distinct label on ANY prime row within H, even if that other row was not retained. This holds for arbitrary first-power contacts and thus for all square owners, ordinary or native, with no residual-index restriction.

For gamma<1 one may take the larger regime
    H=o(X^(gamma/2) sqrt(log X/loglog X)).
In particular a local window with complete high-rank privacy and >>H/log X retained prime rows exists, and the result intersects any earlier fixed-shift bank with positive relative density at only an additional o(1) loss of the full prime-row density. It then localizes into some window with >>H/log X rows by pigeonhole, without a short-interval PNT.

## 1. A small-difference inventory of every potentially shared high-rank prime

If a prime p shares between same-color labels with different rows r,r', then d divides r-r'. Thus it cannot share within H when d>=X^gamma and H=o(X^gamma).

If two distinct colors s,t at prime rows r<=r' with delta=r'-r<=H have a common prime p, multiplication of 2^r=-c_s mod p by 2^delta and comparison gives
    p | 2^delta c_s-c_t.
Every such integer is nonzero: at delta=0 the shifts are distinct; at delta>0 the first term is even and the second odd. For high rank p>d>=X^gamma, its logarithm is >=gamma log X. Define P_X to be the union of primes p>X^gamma dividing at least one of the nonzero integers 2^delta c_s-c_t for 0<=delta<=floor H and s≠t. The sum of logarithms of the absolute nonzero integers is at most
    sum_(s≠t) sum_(0<=delta<=floor H) log(2^delta c_s+c_t)
       = O_(c_1,...,c_R)(H²)
for H>=1. Therefore
    |P_X| = O_(c_1,...,c_R,gamma)(H²/log X).
No depth, primality of delta, or actual rank condition is needed in defining this candidate superset. Note that for shifts c_s=B^(K0(a+b_s)) as in the companion, after removing the common B factor the analogous inventory constant can be chosen independent of a and depends only on B,K0,max |b_t-b_s|.

## 2. Remove all incident rows, using actual group order

For a fixed candidate p with d>=X^gamma and fixed color s, actual contacts 2^r=-c_s mod p occur in at most one residue class modulo d. Hence there are at most 1+X/d = O(X^(1-gamma)) integer rows in [X,2X], and no more prime rows. Removing every prime row incident to any such high-rank candidate p, in any color, removes at most
    O(H² X^(1-gamma)/log X)
rows. Dividing by Pi_X~X/log X gives O(H²/X^gamma)=o(1). All remaining rows now meet the stronger locality claim: if a high-rank shared contact at a retained row has another row within H of a different color, that p necessarily belonged to the removed inventory and the row would have been removed. This is a contradiction even if the other row lies outside the retained bank (or outside [X,2X]). Same-color sharing was already impossible by d>H.

For gamma<1 sharpen the count by splitting d at X^beta, where beta=(1+gamma)/2 strictly between gamma and 1. For X^gamma<=d<=X^beta, a nonunit residue class contains at most one prime, which is negligible in the following bound. For a unit residue class Brun--Titchmarsh gives O_(gamma)(X/(phi(d) log X)) primes up to 2X. The standard elementary bound phi(d)>>d/loglog(3d) implies
    # prime rows = O_(gamma)(X^(1-gamma) loglog X/log X).
For d>X^beta use the integer spacing bound O(X^(1-beta)). Multiplying each by |P_X| and dividing by Pi_X, the removed fraction is
    O(H² loglog X/(X^gamma log X) + H²/X^beta).
Both terms are o(1) for H=o(X^(gamma/2) sqrt(log X/loglog X)), since beta>gamma. This proves the stronger regime. For gamma=1 the original spacing estimate suffices, giving H=o(sqrt X).

## 3. Actual-owner cover consequence and interaction with previous results

For the full density-one bank, partition [X,2X] into at most ceil(X/H)+2 integer intervals of length at most H. One has >=(1-o(1))H/log X retained rows by averaging. More generally if the high-rank privacy bank is intersected with any pre-existing bank of >=alpha Pi_X rows for fixed alpha>0, some interval has >=(alpha-o(1))H/log X rows. Thus one may combine ordinary-square clearance, incompatible native-index palettes, or any other actual-contact restriction on a fixed finite shift menu with complete unrestricted high-rank privacy in these polynomial-scale local windows.

Under property P, all labels on this local bank require actual square owners once X is sufficiently large (finite fixed shifts). Every label admitting ANY square owner with d>=X^gamma then contributes an actual distinct private prime to the high-rank source union. A shared owner, if any, must have d<X^gamma. This is stronger than a multiplicity-at-most-two conclusion for high ranks, at the cost of smaller polynomial window scale. It gives no lower bound on the number of high-rank labels merely from P, and no exclusion of isolated square owners or low-rank owners. In particular no fixed-shift squarefree-infinitude theorem follows.