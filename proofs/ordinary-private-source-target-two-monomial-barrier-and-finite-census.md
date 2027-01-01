# Exact source/target relation-lattice barrier for ordinary private squareowners, with finite original +3 census

*AI-assisted research note, 1 January 2027; exact checks independently replayed.* This note gives a precise obstruction to attempts to derive a second short multiplicatively independent p^2 marker from the two actual constraints A^r=C mod p^2 and p|Phi_f(C). It also records an exhaustive finite original-source census. No statistical inference or general rarity theorem follows.

## 1. Exact source/target lattice at an actual contact

Fix coprime multiplicatively independent integers A,C with |A|>1,C>1; A may be negative. At a prime source r>3 suppose p is an actual ordinary private squareowner, so p^2|A^r−C, p∤2AC, and the tame quotient Q=ord_{F_p^*/<C>}(A)=r. Let f=ord_p C. Then D=ord_p A=r f, and p≥r f+1, so p∤r. Because A is ordinary and the actual equality holds at depth 2, C is ordinary as well. In particular p||C^f−1, NOT p^2|C^f−1. (The depth-one equality of orders d_A=r f, and LTE with p∤r, establishes this with no distribution hypothesis.)

Let h0=v_p(A^r−C)≥2. For any 1≤h≤h0, the exact lifted orders are ord_{p^h} A=p^(h−1) r f and ord_{p^h} C=p^(h−1) f. The relation lattice of the two actual signed bases is
  Λ_h={(u,v)∈Z²: A^u C^v=1 mod p^h}
     = Z(r,−1) + Z(0,p^(h−1) f).                      (1)
Indeed the actual contact permits C=A^r mod p^h, so the relation iff p^(h−1)rf divides u+r v. Reducing modulo r gives r|u; writing u=r k gives k+v a multiple of p^(h−1) f. Thus this basis is exact, including arbitrary negative rational powers (all bases p-units).

For any such vector define the actual S-unit height H(u,v)=log max(numerator,denominator) of |A^u C^v| in lowest terms. Since A,C are coprime,
  H(u,v)≥max(|u| log|A|, |v| log C).
If the vector in (1) is not a multiple of the actual source vector (r,−1), then
  p^(h−1)f ≤ |u|/r+|v|
             ≤ H(u,v) (1/(r log|A|)+1/log C).
Therefore every multiplicatively independent unit marker A^u C^v−1 divisible by p^h must have
  H(u,v) ≥ p^(h−1) f /(1/(r log|A|)+1/log C)
         = (log C+o(1))p^(h−1)f.                        (2)
For a signed marker A^u C^v+1 divisible by p^h, square the monomial to enter Λ_h; a multiple of (r,−1) has residue +1 and cannot supply a minus contact at odd p. Thus any such signed marker also obeys (2) with an extra factor 1/2. Clearing a denominator supported on AC does not alter any p-valuation.

In particular at depth2, p≥r f+1 implies the least height of an independent two-monomial p² witness is at least order r f². At critical f≈sqrt r it is quadratic in r, while the original source marker has height of order r and the target C^f−1 has height of order sqrt r. As r tends to infinity with fixed C, f tends to infinity (since p divides C^f−1), so every two-monomial depth-two marker of height O(r) is a dependent power of the actual source A^r/C. Its valuation is exactly h0+v_p(k) for the k-th nonzero power by LTE (negative k causes no difference). This explains concretely why merely adding short two-base S-unit gcd markers cannot exploit the ordinary square depth of the actual source: the primitive target C^f−1 contributes only depth1, and a second independent p² relation costs a quadratic-scale height. It is not a barrier to all additive or cross-prime methods.

At common-native square contacts the corresponding lattice remains Λ_1 through the common native plateau, and (0,f) really is an independent low-height p² marker. That is the structural reason the previous ABC-weighted target native critical floor gains a loglog factor specifically in the common-W branch, not the ordinary branch.

## 2. Exact wild slope and why one moving-base transformation is redundant

Define Fermat quotients q_p(A)=(A^(p−1)−1)/p mod p and analogously q_p(C); at the actual ordinary square contact they are nonzero and q_p(C)=r q_p(A) mod p. Put w=(p−1)/r=f t with t=(p−1)/(rf). Then 1+r w=p implies the wild relation kernel
  {(u,v): u q_p(A)+v q_p(C)=0 mod p}
has exact basis (r,−1),(1,w), determinant p. Indeed both vectors belong, their determinant is p and the kernel has index p as q_p(A)≠0.

The moving base B=A C^w obeys B≡A^p mod p² because
  C^w ≡ A^(r w)=A^(p−1) mod p².
This is the unique prime-to-p order (Teichmüller) lift of A mod p², so B is native at p². However the seemingly new reciprocal relation is exactly
  B^r−C^p = C^(p−1)(A^r−C).
It is not an independent short marker. The equality holds as ordinary integers, not simply modulo p². More generally using w_j=(p^j−1)/r gives B_j^r−C^(p^j)=C^(p^j−1)(A^r−C), again redundant. For ordinary target, if h0≥j+2 then the true native depth of B_j is j+1 (because B_j^r≡C^(p^j) mod p^h0, r is a p-unit, and LTE gives C^(p^j) native depth j+1). These exact transformations cannot by themselves exclude the original owner.

## 3. Exact finite original +3 source census (prime p≤90,000,000)

For the actual sequence 2^r+3 and prime r>3, a private first-power contact necessarily has r|ord_p(2)|p−1. Therefore every such candidate at p≤90,000,000 is among all pairs p,r prime, r>3, r|p−1. (This is valid for the signed-base private quotient too, since r is odd.) The standalone exact checker is [90-million checker](../checks/plus3-private-prime-source-census-90m.js). It sieves all odd p up to the bound and loops over every prime r≥5 up to half the bound; for each r every odd p=1+2r k is tested. For Number modular multiplication both operands <90,000,000, so their product <8.1×10^15<2^53 and is an exact integer. BigInt is used for the square-modulus test. The order divisibility screen divides p−1 by its full r-primary power, and tests whether the resulting exponent of 2 is nonidentity mod p.

Executed output at the exact bound:
  total primes ≤90,000,000: 5,216,954
  candidate pairs (r,p): 12,209,438
  tame hits: 2
  private tame hits: 2
  square hits: 0
Both actual (r,p) pairs are
  (191,5344181), (2593,570461).
For (r,p)=(191,5344181), ord_p2=5344180, f=27980, t=1, and (2^r+3)/p mod p=686402.
For (r,p)=(2593,570461), ord_p2=114092, f=44, t=5, and (2^r+3)/p mod p=443694.
The residues are nonzero, certifying exact valuation one at both. In particular this is an exhaustive finite exclusion of every original +3 ordinary OR common-native private squareowner with p≤90 million and source prime r>3.

A separate independent enumeration by smallest-prime-factor decomposition of p−1 up to 10,000,000 was executed: 664,579 primes, 1,459,296 pairs, exactly the same two tame/private hits and zero square hits. No claim is made beyond the 90-million bound.

Although the numerical sparsity illustrates that the primitive target mass inventory can be very loose, it is not a theorem about growth or asymptotic distribution. Neither this finite count nor the exact two-monomial lattice proves the original fixed-shift squarefree-infinitude assertion. Unrestricted high ordinary isolated owners remain open.

## 4. Exact independent checker replay

The independent SPF decomposition checker is saved as [10-million independent checker](../checks/plus3-private-prime-source-census-10m-independent.js). It loops over primes p and factors p−1 to enumerate the distinct possible source primes r, instead of the 90m checker's r-first progression enumeration. Both exact saved checkers, including their explicit output assertions, were independently replayed successfully, with a further independent replay of the 90-million census. Output matched all counts above and the two exact tame hits. There is no extrapolation beyond the completed 90m bound.
