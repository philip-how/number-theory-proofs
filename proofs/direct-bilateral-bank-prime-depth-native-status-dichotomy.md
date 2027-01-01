# Native-status dichotomy and prime-depth recurrence in the direct bilateral bank

Short addendum to the direct nonprivate mass and entropy theorems. For every fixed odd c>1, the preceding proof supplies at each large scale X a growing set of actual nonprivate primes p occurring in 2^r+c at original prime rows r∈[X,2X]. They are bilateral tame contacts of the FIXED families 2^n+c and c^v+2. The quantitative entropy lower bound is >>_c (log X)^3/[(loglog X)(logloglog X)^3], with log p=O_c(X); the separate mass argument supplies a weaker unconditional bound. We sharpen the recurrence interpretation.

## 1. Same observed finite depth at prime exponents in both fixed families

At a counted actual prime p, let h=v_p(2^r+c)>=1, A=-2, and D=ord_p(A)=ord_p(c). The equality of tame subgroups and c=A^r modulo p imply gcd(r,D)=1, and p differs from r for sufficiently large r. Therefore r is coprime to the full order of A modulo p^(h+1), as that order differs from D only by a p-power. The original exact-depth class is a reduced arithmetic progression, containing infinitely many primes by Dirichlet; all sufficiently large such primes are odd, so they give the correct positive dyadic values.

The exact-depth quotient transfer theorem supplies a reciprocal tame phase c^v=A modulo p^h, of exact depth h on some class modulo L_{h+1}=ord_(p^(h+1))(c). To verify this class can be reduced, choose any v0 with c^v0=A modulo p^h, write L_h=ord_(p^h)(c). The original relation A^r=c gives r v0=1 modulo L_h, so v0 is a unit modulo L_h. If L_{h+1}=L_h, its exact-depth class is already reduced. If L_{h+1}=pL_h, the p lifts v0+jL_h include exactly p-1 classes of exact depth h and at most one class not coprime to p (none if p|L_h). Since p odd, some exact-depth class is reduced, giving infinitely many PRIME reciprocal exponents v as well. Thus EVERY counted bilateral source has its observed finite depth h recurrent on prime exponents in BOTH fixed reciprocal families. This does not assert h>=2.

## 2. Exact depth-two classification on prime rows in the two directions

Write A0=q_p(2), B0=q_p(c) modulo p. At a bilateral tame contact, the first principal-unit digit for the original square relation is
    n A0=B0 mod p;
for the reciprocal it is
    v B0=A0 mod p.
These equations follow by raising to p-1 and reducing modulo p². Conversely, conditional on the tame contact, the relevant equality of Fermat quotients is sufficient for the square congruence: the ratio is 1 mod p, and raising principal units to the coprime exponent p-1 is injective modulo p². The same fixed reduced tame phases modulo D are available for both directions by Section 1 at depth one.

If both A0,B0 are nonzero, each square lift imposes one nonzero residue modulo p together with its reduced tame phase mod D. Since p∤D, CRT gives a reduced progression mod pD and therefore infinitely many prime square-owner rows in both fixed families.

If both A0,B0 vanish, every tame contact in either fixed family lifts automatically to depth two by injective reduction on Teichmüller units. The reduced tame phase itself gives infinitely many prime square-owner rows in both.

If exactly one of A0,B0 vanishes, the direction with ordinary base can only lift at exponents divisible by p, and the direction with Wieferich base cannot lift at all. Thus neither direction has infinitely many prime exponents of square contact at this p (the isolated exponent equal to p is irrelevant). The lower-native-depth direction still has unbounded contact on positive integer exponent classes.

Consequently a counted bilateral p is recurring at square depth on prime exponents in BOTH fixed families if and only if the native statuses of 2 and c match at p (both ordinary or both Wieferich). If statuses are mixed, the p is instead an exclusive Wieferich prime of one of the two multiplicatively independent bases.

This yields the unconditional alternative at each scale X: either the two fixed families share a bank of prime-recurring square owners of cardinality >>_c (log X)^3/[(loglog X)(logloglog X)^3], or the union of the two exclusive one-base Wieferich banks has at least that order of cardinality, up to fixed factors in the constant. Indeed partition the actual bilateral source bank by the two native-status types. In particular if one fixed family has only finitely many primes recurring at square depth on prime rows, then all but finitely many of the counted direct bilateral primes must be mixed, forcing infinitely many Wieferich primes in at least one of the fixed bases. This is a necessary alternative, not an assertion of which type occurs.

## 3. Additional signs where modular nonprivate mass forces the bank

The direct mass and entropy proof only used M(r)!=anchor and M(r)>=r+O(1) on a positive proportion fixed prime progression, apart from multiplicative independence and the fixed bilateral tame-order arithmetic. Thus it also applies to the following variants.

For actual values 2^r-c with odd c>2, set A=2. A private prime Q=r is 1 mod r as before, so the positive nonprivate product M(r) is congruent to 2-c mod r. This fixed residue is negative, forcing M(r)>=r-(c-2) on EVERY sufficiently large prime row. No avoidance progression is needed. The fixed reciprocal is c^v-2; tame orders and exact-depth prime recurrence work as above (with the sign altered), and the direct bank estimates are unchanged.

For even c>1 not a power of two, write c=2^j b with b odd, j>=1. The value 2^r+c has fixed valuation j at 2 for r>j, but v_2(c+2) is NOT j: it is one for j>=2 and at least two for j=1. Multiply the odd nonprivate product M_odd(r) by the fixed 2^j. Modulo r this equals c+2, and cannot equal that anchor as an integer because their depths at 2 differ. Hence log M_odd(r)>=log r-O_c(1) for EVERY large prime row. The odd owner primes are units for 2 and c, and 2,c remain multiplicatively independent, so the same mass and entropy proof applies to M_odd after this fixed adjustment in the product congruence (a fixed product value forces rows to divide the corresponding nonzero 2^j M_odd-(c+2)). This extension does not assert squarefree infinitude of even shifts, many of which trivially always have a square factor 2².

## Scope

None of these conclusions forces matched native status rather than mixed status, nor does either bilateral recurrence type exclude current private square owners. The fixed-shift squarefree-infinitude and Erdős #1102 closure remain open.