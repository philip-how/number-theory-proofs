# Exact own-base normalized Fermat-quotient reciprocity on actual native rays and composite ranks

This is an actual fixed-base valuation-and-quadratic-character aggregate, distinct from previous cross-base anchor signature transfers. It isolates genuine native primes with a nonresidue of their OWN normalized base-2 Fermat quotient, not the Fermat quotient of an auxiliary base modulo an old anchor.

Let s>=2, a=2^s, C=2a, F_s=2^a+1, r an odd prime, j>=1. Define
   X=2^(a r^(j-1)), B_j=X+1, T_j=Phi_(Cr^j)(2)=(X^r+1)/(X+1).
Let U_j be the primitive part of T_j, removing its possible imprimitive r to exact exponent one. Call q native when q|U_j, so ord_q(2)=Cr^j; no hypothetical labels. Set h_q=v_q(T_j)=v_q(U_j)>=1 and k_q=(q−1)/(Cr^j).
Define nonzero normalized own quotient
   H_q=(2^(q−1)−1)/q^h_q mod q.
The integrality and nonvanishing follow from cyclotomic LTE and q∤k_q, so h_q is exactly the true base-2 Wieferich depth of q.

## Theorem

For every such actual layer, the following exact product holds:
   
   product over native q with h_q odd of (H_q/q)
     = (r/F_s) if r does not divide F_s,
       +1 if r divides F_s.
   
Here symbols are Legendre in the product and Jacobi on the right. In particular for any fixed prime r with (r/F_s)=−1, EVERY layer j>=1 contains a native q of odd exact depth whose own normalized quotient H_q is a quadratic nonresidue modulo q. These primes are distinct across j because their actual native ranks differ.

If on a given such layer every repeated native prime has even depth, then the q forced by the sign is necessarily actual depth one (ordinary/non-Wieferich at base two), and its usual first Fermat quotient (2^(q−1)−1)/q is nonzero and a quadratic nonresidue. As q=1 mod 2^(s+1) and 2 is a quadratic residue at q, actually v2(q−1)>=s+2, so this quotient has multiplicative order with full 2-primary component >=2^(s+2). For fixed s, one half of prime-rank rows r satisfy the negative seed character, by prime number theorem in residue classes modulo F_s (character nonprincipal because F_s lies between consecutive squares). One can alternatively fix any one negative-character r and use all its prime-power layers; no moving-rank density assumption needed.

Without the even-repeat hypothesis the theorem forces a true odd-depth q (possibly depth >=3 Wieferich), NOT necessarily an ordinary prime. The result does not eliminate the repeated owner coexisting with the ordinary factor.

## Exact proof

Write N=Cr^j and A=(2^N−1)/T_j=(2^(a r^j)−1)B_j. For any native q, q∤A. Since 2^(q−1)=(2^N)^k_q, the binomial expansion at 1+q^h_q A(T_j/q^h_q) gives
   H_q = k_q A (T_j/q^h_q) mod q.

Every native q is 1 mod8. Its coindex k_q has all prime divisors in q−1, so (k_q/q)=1: each odd prime l|k_q has (l/q)=(q/l)=1 by reciprocity and q=1 mod4, and (2/q)=1. Also 2^(a r^j)=−1 mod q, hence A=−2B_j mod q, and (-2/q)=1. Thus (k_q A/q)=(B_j/q).

First suppose r does not divide F_s. Since r^(j−1)=1 mod r−1, X=2^a mod r and B_j=F_s mod r. Consequently r∤B_j and T_j has no imprimitive r; U_j=T_j. Multiply the displayed quotient congruence symbols over q with odd h_q. In the cofactor symbol (T_j/q^h_q)/q, all even-depth factors are squares. Every pair q,q' of odd depth contributes (q'/q)(q/q')=1 because both q,q' are 1 mod4. The cofactor product therefore cancels exactly. The remaining product is (B_j/T_j), because even powers are immaterial in Jacobi's symbol. Since B_j=1 mod4, reciprocity gives (T_j/B_j)=(r/B_j): substitute X=−1 into the alternating polynomial T_j to get r modulo B_j. Reciprocity again, B_j=1 mod4 and B_j=F_s mod r, yields (r/B_j)=(F_s/r)=(r/F_s).

If r divides F_s, it has actual order C at base2 (Fermat number prime factors), so r=1 mod C, in particular 1 mod8. Cyclotomic LTE gives T_j=r U_j with v_r(T_j)=1 and U_j wholly native; write B_j=r^b B0 with r∤B0. For every native q, (r/q)=(q/r)=1 since q=1 mod r and q=1 mod4. Thus the imprimitive r makes no contribution in the cofactor symbols, and (B_j/q)=(B0/q). The same pairwise cancellation yields aggregate (B0/U_j). Both B0,U_j are 1 mod4, and T_j=r mod B0 implies U_j=1 mod B0 (r invertible). Hence the aggregate equals (U_j/B0)=1. The convention for B0=1 or U_j=1 is the empty symbol product +1.

## Exact ordinary-character graph in the even-repeated profile

Assume (r/F_s)=−1 and all repeated native depths even. Let O be the set of genuine ordinary native primes of T_j, nonempty by the theorem. For each q in O write
   a_q=(B_j/q), b_q=(H_q/q).
The proof before aggregation gives the individual relation
   b_q = a_q product_{q' in O, q'!=q} (q'/q),
and both product_{q in O} a_q and product_{q in O} b_q equal -1.

Thus either some actual ordinary q has a_q=b_q=−1, or there exists a pair q,q' of ordinary native primes with a_q=−1, a_q'=+1 and their two mutual quadratic symbols equal −1. To see this, if no prime has both negative signs, the set E={q:a_q=−1} has odd cardinality and every such q has b_q=+1. So multiplying b_q/a_q over E is −1; all internal pairs cancel by reciprocity, leaving precisely the product of cross-pair symbols between E and its complement, which must be −1. At least one cross pair is negative; its reverse symbol equals it.

For prime rank j=1, a_q=(F_s/q)=(q/F_s), so the first branch gives an actual ordinary q which is itself a negative seed-character rank, as well as having nonresidue first Fermat quotient. In the particularly sparse singleton profile T_1=p^(2e) q with p repeated and q the only ordinary prime, this branch is forced (no cross pair possible), hence the negative seed character propagates to rank q. If such a profile persists at successive ordinary ranks, it creates a chain of actual ordinary primes with nonresidue first quotients and unchanged negative seed character. This is conditional propagation, not an exclusion of the p owner.

## Color s=1 extension

The same argument works for s=1 (C=4,F_1=5), except that A=−2B_j modulo native q with q=1 mod4, so an extra aggregate factor (2/U_j) appears. Still (k_q/q)=1: odd part by reciprocity; if v2(k_q)=0 there is no factor2, and if v2(k_q)>=1 then q=1 mod8. All pairwise reciprocity signs still cancel. Therefore aggregate is (2/U_j) times (r/5) for r !=5, and (2/U_j) for r=5. For r!=5, (2/T_j)=−1 at j=1 (X=4,T_j=5 mod8) and +1 at j>=2 (X divisible8,T_j=1 mod8). For r=5, T_j=5U_j so (2/U_j)=+1 at j=1 and −1 at j>=2. In the imprimitive r=5 case the same removal argument gives (B0/U_j)=1, since q=1 mod4 and q=1 mod5, hence (5/q)=1. These exact signs and depth restrictions hold for all actual indices even though an imprimitive factor may already make a full row nonsquarefree.

This result uses only actual valuations, order, ordinary quadratic reciprocity, and PNT in arithmetic progressions for the optional half-prime-rank count. No claim about literature novelty until checked; no general singleton square-owner exclusion.


## Mixed composite ranks: exact rank-prime residue formula

Fix s>=2, a=2^s, C=2a, X=2^a as above. Let d>1 be any odd integer with

   gcd(d, X^d+1)=1.

This includes C>largest prime factor of d, but is much weaker: it suffices for each odd rank prime ell|d that the 2-adic valuation of ord_ell(2) differ from s+1. For every e|d set T_e=Phi_(Ce)(2)=Phi_(2e)(X), and for u|d set B_u=X^u+1=product_{f|u} T_f. The gcd hypothesis implies all prime factors in each T_e are genuinely native of exact order Ce: no rank prime ell|e (or 2, since T_e odd) can give the standard imprimitive cyclotomic factor. Distinct divisor layers are therefore pairwise coprime, and all their primes are coprime to d. Moreover T_e=1 mod8 by X divisible by 16 and constant term 1 of the cyclotomic polynomial.

For each actual q|T_d let h_q=v_q(T_d), k_q=(q−1)/(Cd), H_q=(2^(q−1)−1)/q^h_q mod q, always nonzero. Then

   product_{q|T_d, h_q odd} (H_q/q)
     = product_{ell|d prime} (T_{d/ell^v_ell(d)} / ell).       (A)

The right-hand side is a finite product of Legendre symbols modulo the actual rank primes, requiring no factorization of T_d. Under the gcd hypothesis they are all nonzero. In particular a negative result forces an actual native odd-depth prime with quadratic-nonresidue own normalized quotient, and if every repeated native prime has even depth forces actual ordinary native q with nonsquare first base-2 Fermat quotient.

Proof. Put B=B_d/T_d=product_{e|d,e<d}T_e. Then 2^(Cd)−1=T_d (X^d−1) B, with (X^d−1)B nonzero at native q. Its character at q is (B/q) since X^d=-1 mod q and q=1 mod8. Also (k_q/q)=1 by the earlier reciprocity proof. The same binomial/LTE argument and pairwise cancellation over all odd-depth native q yield aggregate (B/T_d)=product_{e proper divisor of d}(T_d/T_e), using reciprocity and all T_e=1 mod4.

For each proper e|d, evaluate T_d modulo an actual prime q|T_e. The cyclotomic Möbius formula is

   T_d=product_{u|d} B_u^mu(d/u).

When e|u, B_u/B_e is an integer congruent to u/e modulo q: as q|B_e, substitute X^e=-1 into the alternating geometric polynomial of length u/e, which is odd. These ratios are q-units since q∤d. For e∤u, B_u is a q-unit by native order. The exponent sum of B_e over all e|u|d is zero, since e<d, so we may cancel it before reducing. Hence

 T_d = [product_{e|u|d}(u/e)^mu(d/u)] · product_{u|d,e∤u} B_u^mu(d/u) mod q.

The bracket equals ell if d/e is a positive power of prime ell, and 1 otherwise (standard identity product_{v|m}v^mu(m/v)=ell for m an ell-power, else1). Raising this identity's Legendre symbols to actual valuations of q in T_e and multiplying gives the corresponding Jacobi identity over T_e even when T_e has repeated factors.

When the resulting Jacobi identities are multiplied over all proper e, their B_u-symbol parts cancel in pairs. Indeed expand B_u=product_{f|u}T_f. Since e∤u, each f differs from e and is proper. The total exponent of (T_f/T_e) in this product is

 sum_{u|d, f|u, e∤u} mu(d/u)
   = − sum_{u|d, lcm(e,f)|u} mu(d/u)
   = −1 if lcm(e,f)=d, else 0,

where the full sum over f|u is zero as f proper. This is symmetric in e,f. Pairwise Jacobi reciprocity cancels because T_e,T_f are coprime and both 1 mod4. Thus only the bracket contribution remains:

 aggregate = product_{ell^k|d, k>=1} (ell / T_{d/ell^k}).

By reciprocity these equal (T_{d/ell^k}/ell). Write d=ell^alpha m, (ell,m)=1. For k<alpha we have T_{ell^(alpha-k)m}=Phi_(2ell^(alpha-k)m)(X) congruent modulo ell to Phi_(2m)(X)^phi(ell^(alpha-k)), using the standard prime-power cyclotomic formula and Frobenius. The exponent is even and the value nonzero (gcd hypothesis), so these terms have symbol +1. Only k=alpha remains, proving (A). This is exact cancellation, not a density heuristic.

### Permanently negative mixed rays

For every s>=2 and beta>=1 take d=3·7^beta. The gcd hypothesis holds since ord_3(2)=2 and ord_7(2)=3. In (A), the ell=3 term is Phi_(2·7^beta)(X) mod3, equal to Phi_(2·7^beta)(1)=1, having symbol +1. For ell=7 the value is Phi_6(X)=X²−X+1 modulo7. X=2^(2^s) has order3 mod7, so X²+X+1=0 and this value is −2X, whose symbol is −1 since an element of odd order is square and (-2/7)=-1. Consequently the exact aggregate is −1 on every one of these mixed native layers. The resulting odd-depth nonresidue-quotient primes are genuinely distinct as beta grows (native ranks C·3·7^beta distinct). Under even repeated profiles the resulting primes are ordinary. This gives explicit composite rays, not just pure prime powers.

The same holds for d=3·13^beta because ord_13(2)=12, for s>=2 the X order mod13 is 3, and (-2/13)=-1. More generally choose a fixed odd prime r!=3 for which the odd part of ord_r(2) is exactly 3^alpha (alpha>=1) and (-2/r)=-1, and let s>=2 with s>=v2(ord_r(2)). Then for d=3^alpha r^beta, the gcd condition holds (rank primes 3,r both have strictly smaller 2-adic order valuation than s+1). The ell=3 term is Phi_(2r^beta)(1)=1 mod3. In the ell=r term let z=X^(3^(alpha−1)), a primitive cube root mod r. Then Phi_(2·3^alpha)(X)=z²−z+1=−2z, so the symbol is −1. Formula (A) gives the same exact negative aggregate.

These composite extensions use actual base-2 order and valuation and make no assumption about relative sizes of q or coindices beyond the stated color and gcd condition. The only conversion of odd depth to ordinary is under the explicit all-even repeated profile; no general square-owner exclusion is asserted.
