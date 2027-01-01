# Actual prime-square owner: exact cofactor residue class transfer in a natural pure-radical field

1 January 2027. This is a tame transfer for any actual integer factorization N=p^h t, including N=n!+c or 2^n+c, with no companion quadratic splitting hypothesis and no near-square cofactor profile. It produces exact ordinary class quotient images of actual prime ideals in one natural pure-radical field. It does not prove arbitrary owner absence or give a conflicting class-number upper bound.

## Theorem

Let N>1 be an integer, p an odd prime, h=v_p(N)>=1 and t=N/p^h, p∤t. Let m>1 be an odd integer with m|(p−1) and gcd(h,m)=1. Set K=Q(zeta_m), F=K(theta), theta=N^(1/m) positive real root, and E_p the unique cyclic degree m subfield of Q(zeta_p). Then [F:Q]=m phi(m), and E_p F/F is everywhere unramified cyclic of degree m. Every prime P of F over p has residue degree one over Q. Its actual ideal class image under the unramified Artin quotient

    Cl(O_F) -> Gal(F E_p/F) ≅ C_m

has EXACT order

    ord( t mod p in F_p^×/(F_p^×)^m ).

Thus if t is not an ell-th power modulo p for any prime ell|m (equivalently the displayed residue order equals m), the class of every actual p-prime of F has order divisible by m. No condition that theta or any actual cofactor be close to a square. For an exact square owner h=2, all odd divisors m of p−1 qualify, in particular the full odd part.

More generally take finitely many distinct actual prime factors p_i of the same N, with exact depths h_i, such that one common odd m>1 divides each p_i−1 and gcd(h_i,m)=1. For the same single F=Q(zeta_m,N^(1/m)), the compositum of all E_(p_i) F is unramified over F with Galois group direct product C_m^s. For any chosen actual prime P_i over p_i:
- its diagonal quotient image at E_(p_i) has the exact cofactor residue order above, with t_i=N/p_i^(h_i);
- its other coordinates j!=i are the arithmetic cyclotomic Frobenius image of rational p_i in the degree m quotient of (Z/p_j Z)^× (since its residue degree over Q equals one).
Thus the actual prime ideal bank has explicit class quotient vectors in a single field. The higher class structure and independence of those particular column vectors beyond their explicit images are not claimed.

## 1. Global degree and disjointness

Since p≡1 modm, K splits completely at p. Every local completion K_v=Q_p. The equation theta^m=N has valuation h/m at p, reduced denominator m by gcd(h,m)=1. Hence any local extension containing theta has ramification index divisible by m, and because degree <=m it is exactly m, totally ramified. Therefore [F:K]=m globally as well, and every p-place of F has absolute residue degree one.

The field F is the splitting field of X^m−N over Q. Each element of Delta=Gal(K/Q) extends to F fixing theta because the polynomial is irreducible over K and rational. The cyclic rotation theta->zeta_m theta gives Gal(F/K)=C_m. Thus Gal(F/Q)=C_m semidirect Delta with the usual cyclotomic action on rotations. Inversion delta_{−1} exists in Delta and its commutator with a rotation is rotation^±2. Since m odd, this generates all rotations. Conversely quotient by rotations is abelian. The maximal abelian-over-Q subfield of F is exactly K.

For distinct p_i the E_(p_i) are cyclic degree m, totally ramified at rational p_i, unramified all other finite primes, and real (degree odd; complex conjugation maps trivially). Their compositum E is abelian over Q, degree m^s by pairwise coprime cyclotomic conductors (equivalently CRT in Gal(Q(zeta_(product p_i))/Q)); it is disjoint from K by conductors coprime to m. Thus E∩F⊂K, but E∩K=Q, so E∩F=Q. Both Galois fields, giving Gal(E F/F)≅Gal(E/Q)=C_m^s. The one-prime result is the case s=1.

## 2. Tame ramification absorption

It suffices to check E_p F/F for its own p. Away from p, E_p/Q unramified, preserved after arbitrary local base change to F. Both E_p and F contain no problematic infinite ramification: F is totally complex since m>2, and E_p real. At p, K_v=Q_p, and F_w=Q_p(N^(1/m)) totally ramified of degree m, as proved. Also E_(p,w')/Q_p is totally ramified of degree m, since full cyclotomic Q_p(zeta_p) is tame totally ramified p−1. Both extensions Galois and tame. The inertia group of their compositum is cyclic, injects by restriction into product of two cyclic inertia groups of order m, and surjects onto each (the usual Galois local inertia quotient property). Its exponent divides m, so its order is m. Therefore the compositum has ramification index one over F_w. This proves everywhere unramified; Hilbert class field reciprocity gives the asserted ordinary class quotient.

## 3. Exact local Kummer identification and actual Frobenius

In the fixed local algebraic closure of Q_p containing mu_m, the local cyclotomic subfield of degree m equals Q_p(p^(1/m)). Verify via local class field theory, not merely ramification degree (there are many totally ramified tame degree-m fields). Both are cyclic, tame totally ramified degree m. The norm subgroup on local units for either is exactly the units whose mod-p residue is an mth power: a norm necessarily has residue an mth power by total ramification; all such units are mth powers already in Q_p by Hensel on principal units (m coprime p), hence norms. The scalar p is a norm from cyclotomic E_p because norm_{Q_p(zeta_p)/Q_p}(1−zeta_p)=p, and the norm tower factors through E_p. Scalar p is also a norm from Q_p(p^(1/m)) since m odd and norm of p^(1/m) is p. Thus the two full local norm subgroups (p^Z times the same unit subgroup) coincide. Local reciprocity identifies their fields.

With N=p^h t and gcd(h,m)=1,

    Q_p(N^(1/m),p^(1/m)) = Q_p(N^(1/m),t^(1/m)),

by rational Bezout on h,m. Adjoining t^(1/m) to Q_p is unramified, with degree exactly the order of t modp in F_p^×/(F_p^×)^m. Indeed Hensel and unramified lifting turn the residue Kummer extension of finite fields, which contains mu_m, into the local one, and its degree is that exact order. A totally ramified extension such as F_w=Q_p(N^(1/m)) has residue field still F_p and is disjoint from every unramified extension; hence the relative unramified extension FE_p/F at the p-place has the same degree. The decomposition group is generated by arithmetic Frobenius and has that order. Under ordinary Artin reciprocity this is exactly the image order of the actual p ideal class. If desired, choose h^{-1}=s modm and k integer with hs=1+mk. The local p-root transforms by the inverse s power of t-root's Frobenius multiplier, since p^(1/m)=(N^(1/m))^s p^(−k) (t^(1/m))^(−s), up to fixed root of unity. This gives the diagonal element as well once the local Kummer identification is fixed (the order is independent of identification).

At p_i!=p_j, E_(p_j)/Q unramified, and F has residue degree one at p_i, so its local Frobenius equals rational arithmetic cyclotomic Frobenius p_i, not p_i raised to a higher residue degree. This proves all stated simultaneous coordinates.

## Scope and examples

For N=2^r+1, r odd prime and actual exact native p², r|p−1. Choosing m=r, t=N/p² and W_p=(2^(p−1)−1)/p², elementary expansion yields t≡r W_p modp; hence actual p class of F=Q(zeta_r,N^(1/r)) has image of order r iff r W_p is not an rth power in F_p^×. This applies whether the real quadratic companion splits or is inert at p, unlike the [quadratic ring-class tame transfer](odd-fermat-actual-native-owner-tame-cyclotomic-class-transfer.md). For factorial exact h=2 similarly any odd divisor m of p−1 works, with the actual normalized factorial cofactor itself controlling the Frobenius. The class degree can be large and there is no known conflicting upper bound; this remains a necessary arithmetic consequence of an actual owner, not proof of its absence.


## Unconditional high-owner nonprincipality and exact second-digit alternative

For exact h=2 with p>3 and odd part m>1 of p−1, write p−1=2^nu m. In the natural field F of the theorem let d be the exact quotient image order of an actual p-prime. The cofactor residue criterion gives

    t^(2^nu d) ≡ 1 (mod p).

For positive t>1 the left integer before reduction is greater than one, so t^(2^nu d)≥p+1, giving d≥log(p+1)/(2^nu log t). In particular if t<p^(1/2^nu), d>1: the actual p-prime cannot be principal in F. This covers sufficiently high owners for a fixed 2-adic color of p without checking the particular cofactor residue.

More sharply, if p≡3 mod4, then nu=1 and trivial quotient image means exactly t≡±1 modp. If N is odd (as for the usual odd shifts of n! or 2^n), positive t is odd. Thus in the actual high-owner corridor p³>N (i.e. t<p), with nontrivial t>1, neither t=1 nor t=p−1 is possible, so the quotient image is nontrivial and every actual p-prime of F is nonprincipal. Even without this height assumption, principality in F can occur only if the actual second digit t is congruent to ±1 modp. For odd prime rank Fermat owner this specializes to r W_p≡±1 modp, from the exact expansion above. This is unconditional structural nonprincipality in the specified natural field, not any exclusion of the actual p² owner. There is no general reason its ideal should be principal.
