# Actual single square owner: fixed reciprocal bank or a macroscopic private rank

1 January 2027. This is a direct local theorem for the original shifted-power values themselves, not cyclotomic derived norms. It identifies the exact reciprocal alternative for EVERY actual square owner at sufficiently large prime exponents. It also shows that pairwise-coprime power colors can share a square owner only through recurring square owners of BOTH fixed reciprocal families. It does not require a rank sieve or Wieferich-prime distribution input.

Fix odd C>1, and distinct fixed positive integers u_1,...,u_R (R may be 1). Consider actual square owners of
    2^r+C^(u_s),  r a sufficiently large odd prime, s=1,...,R.
For an odd prime p coprime to 2C, write d=ord_p(2), and define the intrinsic quotient order
    Q_p=ord_(F_p^×/<C>)(-2).
Let J_rec be the set of odd prime recurring square owners of the single FIXED reciprocal family C^v+2, meaning p² divides infinitely many positive integer exponent values. It is immaterial here whether p lifts to every higher depth.

Then, outside the fixed finite set of primes dividing the u_s, every actual square owner is in exactly one of the following two alternatives:

(A) Q_p=1. The prime p is a genuine tame reciprocal contact and belongs to J_rec (not merely a congruence for a derived shift).
(B) Q_p=r. In this case r|d, p≡1 mod r, and p is PRIVATE to the row r across the whole fixed power-color menu of prime exponents. For all sufficiently large r it is also private to its single color label, because a same-row different-color contact would force p in a fixed finite set.

In particular every actual square owner with d<r belongs to J_rec, with no upper-height or index assumption. If p lies outside J_rec and the fixed finite exceptions, it has the macroscopic native rank divisible by r and is private globally. In fact Q_p=r>1 excludes any tame reciprocal contact and so excludes J_rec. Thus the two alternatives are disjoint.

## 1. Exact actual reciprocal color

Actual contact gives (-2)^r=C^(u_s) modulo p because r is odd. Therefore Q_p divides the prime r, and is either 1 or r. If Q_p=r then r divides ord_p(-2), hence the odd prime r divides ord_p(2), since changing base sign does not affect odd-primary orders in a cyclic group. Also d divides p-1, so p≡1 mod r. Another contact at a different prime row r' would give Q_p|r', impossible. A same-row contact in colors s≠t gives p|C^|u_s-u_t|-1, a fixed finite set of possible primes independent of r. For sufficiently large r none of them satisfies r|p-1. Thus a Q_p=r prime has one actual label in the entire prime-row bank, including across colors.

## 2. Actual square contact lifts in the fixed reciprocal family in case A

Write A=q_p(2), B=q_p(C), where q_p(b)=(b^(p-1)-1)/p mod p is the Fermat quotient. Actual divisibility by p² gives
    r A = u_s B mod p.
We may assume p∤u_s outside the fixed finite exceptions. For sufficiently large r we also have p≠r: otherwise Fermat's theorem gives r|2+C^(u_s), a fixed positive integer, impossible. Hence r is invertible modulo p. This shows A=0 iff B=0.

If Q_p=1, there is a positive integer v with C^v=-2 mod p. When B≠0, C is ordinary, its order modulo p² is p ord_p(C), and advancing v by ord_p(C) gives every first principal-unit digit; hence some exponent v' gives p²|C^v'+2. This repeats in its entire period class, and indeed lifts to all finite depths. When B=0, also A=0. Both C and 2 (and -1) belong to the Teichmüller subgroup of units modulo p²; reduction is injective there. The tame relation C^v=-2 therefore already holds modulo p², recurring by periodicity. This proves case (A).

A variant for the stronger unbounded-contact bank: if case (A) and v_p(C^(p-1)-1)<=v_p(2^(p-1)-1), then the same tame contact lifts to every finite depth by cyclicity and the native order formula. Without this native-depth inequality we assert only recurring square divisibility.

## 3. Pairwise-coprime odd power colors: every reused square source is fixed-bilateral

Now suppose all u_s are odd and pairwise coprime. An arbitrarily large fixed menu is compatible with the disjoint-palette construction: take Q=product_(ell<=R prime) ell including 2 for R>=2, fixed offsets b_s=Qs, and solve a=1 mod Q as well as the prescribed high-prime palette CRT a=-b_s. Choose a>=QR. Then u_s=a+b_s are odd, and gcd(u_s,u_t) divides Q|s-t| whose prime factors all divide Q, while each u_s is 1 mod Q. Thus gcd(u_s,u_t)=1. The high palettes remain disjoint because any common high prime divides the fixed b_t-b_s. With C=B_0^(K0) for the original odd base B_0 and baseline K0, these are shifts B_0^(K0 u_s). The same determinant/small-square palette theorem holds with the fixed offset ceiling QR, independent of the huge CRT center a.

Suppose p is an actual shared first-power contact in different colors s≠t. Since the u_s,u_t are odd, (-C)^(u_s)=2^r and (-C)^(u_t)=2^(r') modulo p. Bezout on coprime u_s,u_t implies -C belongs to <2>. Thus p is a true tame contact of the fixed family 2^n+C. If the rows differ, Bezout on the distinct primes r,r' also gives -2 in <C> from (-2)^r=C^(u_s), (-2)^(r')=C^(u_t). If the rows are equal, p divides the fixed C^|u_s-u_t|-1; for large r it follows Q_p|r and Q_p|p-1<r, hence Q_p=1. So any cross-color shared first-power prime is a true contact of BOTH fixed reciprocal families at sufficiently large prime rows.

If p is a shared square owner, the two Fermat quotient equations are
    r A=u_s B,  r' A=u_t B  (mod p).
If A=0, the pairwise coprime u_s,u_t force B=0. If B=0, distinct prime rows give A=0 since p cannot divide both r,r'; for equal rows p≠r at sufficiently large r, as already proved. Thus both bases are ordinary or both Wieferich at p, with NO exception from p|u_s because two exponents cannot both be divisible by p. In the ordinary case each fixed tame contact lifts to infinitely many square-divisible values. In the common-W case each fixed tame contact automatically lifts to square depth by Teichmüller reduction. Therefore p is a recurring square owner in BOTH fixed families 2^n+C and C^v+2. At least one of them has an unbounded contact at p, and both do if their native depths are equal.

This is a global cross-color overlap theorem with unrestricted height and rank, not just a local-window or selected-index theorem. If EITHER of the two fixed families is eventually squarefree, then no actual cross-color square-sharing occurs at sufficiently large prime rows. If the two recurring-square banks have finite intersection, every cross-color repeated owner belongs to that fixed finite intersection. In any local palette bank where the ordinary sharing branch was already excluded by small-prime ordinary clearance and the lattice determinant, a shared cross-color square owner must be a common-W prime supplying these two fixed recurring square contacts.

## 4. Two elementary actual-owner cover consequences

First, for the single fixed c=3 shift (C=3,u_1=1), all actual square owners at large prime r either recur in the FIXED reciprocal 3^v+2 or have r|ord_p2 and are unique to the row. This directly concerns 2^r+3, a valid fixed positive translate of 2^r+1. If the reciprocal recurring-square bank is finite, choose the fixed modulus M as the lcm of the orders of 2 modulo p² for its finitely many primes (omit p=2, which cannot own these odd values). Since 2+3=5 is squarefree, EVERY exponent r=1 mod M avoids those owners; Dirichlet supplies infinitely many such prime rows (and PNT for fixed progression gives their positive relative proportion). Thus assuming the original fixed shift is eventually nonsquarefree and the reciprocal bank is finite, all sufficiently large prime rows in this progression MUST have isolated owner primes with r|d. More generally the same reduction holds for any odd fixed c with squarefree value 2+c.

Second, for any menu of odd pairwise-coprime u_s, define K_rec(H) to count reciprocal recurring-square primes p<=H. In the dyad [X,2X], all actual square owner primes satisfy p<=2^(X+1) for sufficiently large X, since p²<=2^(2X)+C^(max u_s). For a fixed 0<gamma<1 and an actual owner of rank d>=X^gamma, its occurrence in any fixed color covers at most O_gamma(X^(1-gamma) loglog X/log X) prime rows: split at X^beta with beta=(1+gamma)/2, use Brun--Titchmarsh and phi(d)>>d/loglog(3d) for smaller d in a unit class (nonunit at most one), and spacing O(X^(1-beta)) for larger d. Fixed finite primes dividing u_s cannot have such growing rank. Consequently if a positive fraction of all dyad prime rows possess any high-rank owner in J_rec (in any fixed color), then
    K_rec(2^(X+1)) >>_(menu,gamma) X^gamma/loglog X.
Otherwise (if the bank count is little-o of this bound), discard o(Pi_X) rows incident to ANY reciprocal-bank high-rank owner. Every remaining actual high-rank owner is then Q_p=r and private to a unique label throughout the entire dyad, not merely within a short window. In the pairwise-coprime menu one can substitute the count of primes recurring in both fixed reciprocal families when bounding CROSS-COLOR repeated square owners at these high ranks; same-color shared owners are already ruled out in a local window of length <X^gamma. No occurrence of the large-bank alternative is asserted.

## Scope

The theorem gives exact pointwise actual reciprocity and a global private macroscopic branch, including native common-W times of both square families. A finite reciprocal recurring-square bank permits full reduction to the r|d isolated-owner branch on a genuine prime progression for c=3. It does not rule out that branch or prove the reciprocal bank finite/infinite, nor does property P force any fixed positive fraction of rows into either particular rank band. It is therefore not a closure of Erdős #1102, nor an unconditional fixed-shift squarefree-infinitude theorem.