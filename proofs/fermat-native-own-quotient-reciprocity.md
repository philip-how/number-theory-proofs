# Exact own-base normalized Fermat-quotient reciprocity on all actual native ranks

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


## Complete mixed-rank formula with imprimitive corrections (no gcd restriction)

Keep s>=2, C=2^(s+1), X=2^(2^s), and let d>1 be arbitrary odd. For every e|d define T_e=Phi_(Ce)(2), primitive part U_e and imprimitive factor I_e=T_e/U_e. The familiar actual cyclotomic valuation law gives either I_e=1, or I_e=ell for a unique odd prime ell with e=m_ell ell^t, t>=1 and ord_ell(2)=C m_ell. All other primes of T_e have exact rank Ce. Uniqueness follows because ell>C m_ell implies ell is the unique largest prime factor of e. This imprimitive factor appears only once, regardless of the primitive depth of ell in T_{m_ell}. Every factor of T_e is 1 mod8 (native and imprimitive both have order 2-adic valuation s+1), so all T_e,I_e,U_e are 1 mod8. Distinct U_e are coprime.

At every rank prime ell|d put M_ell=d/ell^v_ell(d). Assign m_ell only if ord_ell(2) has 2-adic valuation s+1 and its odd part m_ell divides M_ell. Define a symbol E_ell by

   E_ell = (U_(M_ell)/ell), if no such m_ell is assigned;

   E_ell = product over E|M_ell, E<M_ell, lcm(E,m_ell)=M_ell
               of (U_E/ell), if m_ell is assigned.

All symbols are nonzero, since ell can divide U_E only when E=m_ell, and that case is excluded in each product (if m_ell<M, lcm(m_ell,m_ell)<M; if m_ell=M, E proper). The empty product is +1. The exact own quotient aggregate is

   product over q|U_d with h_q odd of (H_q/q) = product_{ell|d prime} E_ell.       (B)

This is fully computable from the rank primes and earlier cyclotomic integer values modulo these primes, with their unique imprimitive prime removed. Formula (A) is the special case when no rank-prime m_ell is assigned, or equivalently gcd(d,X^d+1)=1.

### Proof with normalized imprimitive factors

As before the own quotient formula at native q gives the aggregate (B_d/T_d / U_d) times (I_d/U_d), because the cofactor T_d/q^h_q includes I_d. However every prime ell dividing d has symbol (ell/q)=1 at native q of Crank d (q=1 mod ell and q=1 mod4). Thus I_d, and all I_e in B_d/T_d=product_{e proper}T_e, contribute +1. We may write the aggregate as

   product_{e proper}(U_e/U_d) = product_{e proper}(U_d/U_e).

Fix a native q|U_e for e proper. For u with e|u, put v=u/e. Normalize the integer B_u/B_e by removing q^v_q(v). Then

   (B_u/B_e)/q^v_q(v) = v/q^v_q(v) mod q.

Indeed for v prime to q the alternating geometric sum at X^e=−1 gives v; for a q-multiplier its quotient divided by q is 1 mod q (expand Z=-1+q^h b, h>=1, in (Z^q+1)/(Z+1), or use the q-binomial expansion). Factor v into q-powers times prime-to-q part and iterate the exact ratio identity. For e∤u, B_u is already a unit at native q.

In the Möbius identity for T_d the B_e exponents cancel, while the total q-valuation from the normalized ratios is 1 precisely when d/e is a pure q-power, and otherwise zero. This follows directly by Möbius sum of v_q(v), or from product_{v|n} v^mu(n/v) being the prime underlying n if n is prime power and 1 otherwise. Thus the normalized multiplier is P(d/e), with P(n)=ell for an ell-power and 1 otherwise, except remove q if that multiplier equals q. Dividing T_d by its fixed imprimitive I_d gives U_d. Therefore

 (U_d/U_e) =
   ((P(d/e)/I_d)/U_e) · product_{u|d, e∤u}(B_u/U_e)^mu(d/u),

where the rational quotient symbol is interpreted after cancellation. It is always of a unit modulo U_e: if a prime q of U_e equals P(d/e), then d=e q^k and necessarily I_d=q too, so the numerator/denominator cancel; if I_d=q|U_e the same reasoning gives P(d/e)=q. Conversely if no cancellation is needed neither factor divides U_e. This gives the displayed formula by applying each native q-symbol to its valuation weight in U_e and multiplying.

Expand B_u=product_{f|u} U_f I_f. The native-symbol contributions (U_f/U_e) cancel in pairs by exactly the symmetric Möbius argument of (A). The imprimitive contributions (I_f/U_e) retain exponent −1 precisely when lcm(e,f)=d. They are nonzero: if I_f=ell lies in U_e, then e=m_ell and f=e ell^t, forcing lcm(e,f)=f<d. The precise unsimplified formula is thus the product over proper e of the canceled rational quotient symbols, times the product over proper e,f with lcm(e,f)=d of (I_f/U_e).

### Simplification rank prime by rank prime

Fix ell|d, write d=ell^alpha M, and e=ell^b E with E|M. The exponent of the symbol (ell/U_e) in the last formula, counted modulo two, is

 c_e = 1_{d/e is an ell-power} + 1_{I_d=ell}
       + #{f proper:I_f=ell and lcm(e,f)=d}.

If e=m_ell, when such m_ell exists, c_e=0: the first two terms both occur or both do not, and the last is empty. Thus no zero symbol is ever needed.

If no native m_ell|M of this color exists, I_f is never ell, and c_e is 1 exactly for E=M,b<alpha. If m_ell is assigned, the relevant f have shape m_ell ell^t, 1<=t<=alpha, excluding f=d if m_ell=M. Hence lcm(e,f)=d iff lcm(E,m_ell)=M and max(b,t)=alpha. For b<alpha the count is 1_{lcm(E,m_ell)=M}(1−1_{m_ell=M}), and for b=alpha it is 1_{lcm(E,m_ell)=M}(alpha−1_{m_ell=M}). Substituting these expressions and reducing mod2 shows: for b=0 the coefficient is 1 precisely when E<M and lcm(E,m_ell)=M. (When E=M the prime-power and imprimitive/cross terms cancel.) This already gives the desired formula if every b>=1 term is trivial.

For b>=1 with c_e nonzero one has E!=m_ell (by the same coefficient formula, excluding e=d). In particular T_E nonzero mod ell, because ell's only possible lower native rank is C m_ell, and E coprime to ell. The cyclotomic congruence gives

   T_e=Phi_(2ell^b E)(X)=T_E^phi(ell^b) mod ell,

an even power. If I_e!=1, it is a prime h other than ell (otherwise E=m_ell); its native rank C e/h^k contains ell^b, so h=1 mod ell. Dividing T_e by I_e therefore changes no residue character of ell. Hence (ell/U_e)=(U_e/ell)=1 for every nonzero-coefficient term b>=1. For b=0 the preceding coefficient computation yields exactly E_ell in (B). This completes the all-rank proof.

An exact JavaScript cross-check computed the actual integer cyclotomic values recursively at X=16 for all odd d<=2000, removed the unique possible imprimitive prime via divisibility by rank primes, and compared ( (X^d+1)/U_d / U_d ) to formula (B); zero mismatches. No integer factorization of primitive parts, no synthetic rank labels. This finite check is diagnostic only; the proof is the normalized Möbius and reciprocity cancellation above.

All conclusions of the previous section remain valid; the general formula now covers arbitrary odd composite ranks with actual imprimitive primes. Again odd normalized-depth nonresidue becomes ordinary precisely when all repeated native depths are even, not in general.


## Half-density for every fixed lower rank, and independent signs on finite palettes

Fix s>=2 and any odd m>=1, and let r vary over primes tending to infinity, d=m r. The exact aggregate (B) is −1 for asymptotically one half of all such prime multipliers. More precisely there is a fixed modulus L, all of whose prime factors are <=m (L=1 if m=1), such that it takes each sign with asymptotic relative density 1/2 even inside every reduced residue class modulo L. Thus on any such negative row with every repeated native depth even, an actual ordinary native prime of order C m r has nonsquare own first Fermat quotient. This is an actual fixed-base statement, not an inference from cross-base signatures.

Proof. All sufficiently large r are coprime to m and have no possible native rank C e with e|m, since this would require r|X^m+1, a fixed nonzero integer. Thus the rank-prime factor E_r of (B) is simply (U_m/r). Consider any fixed ell|m with M0=m/ell^v_ell(m). The other rank-prime part is associated with M_ell=M0 r. Its rank assignment m_ell depends only on the fixed prime ell, and for large r, m_ell|M0 r iff m_ell|M0. In the assigned case of (B), E|M_ell with lcm(E,m_ell)=M_ell must contain r, hence E=E0 r for E0|M0 proper with lcm(E0,m_ell)=M0; this is a fixed finite menu. In the unassigned case it uses E=M0 r. Thus its factors use only primitive layer values U_(E0 r) for finitely many E0|m.

For large r the layer T_(E0 r) has no imprimitive prime. Indeed an imprimitive h|E0 would have native order containing r, impossible as h<=m<r; an imprimitive r would have native order C E0, hence divide fixed T_E0. Both are excluded eventually. Since r∤2E0, the cyclotomic prime-extension identity gives

   U_(E0 r)=T_(E0 r)=Phi_(2 E0)(X^r) / Phi_(2 E0)(X).

For ell odd fixed, put v=v_ell(T_E0). The residue of this quotient modulo ell is determined by X^r modulo ell^(v+1): the denominator is a fixed integer with precise ell-adic valuation v, and the numerator is a fixed integral polynomial in X^r. Hence it is determined by r modulo ord_(ell^(v+1))(X), whose prime divisors are at most ell because that order divides ell^v(ell−1). Taking the lcm over the finite menu and rank primes ell|m gives the asserted L. All factors E_ell for ell|m are signs (nonzero) depending only on r mod L, by formula (B).

It remains to see that the factor (U_m/r) is independently equidistributed. Granville, Primitive prime factors in second-order linear recurrence sequences, Theorem 1, https://arxiv.org/pdf/1212.6306, proves that 2^N−1 has a true primitive prime factor of odd valuation for every N>1 except 6. Apply this with N=Cm>=8. Such a primitive prime divides U_m with the same odd valuation by cyclotomic LTE. Thus the parity kernel D_m of U_m is a nontrivial squarefree integer. Every prime factor of U_m has exact order C m and therefore is >C m>m; in particular gcd(D_m,L)=1. Also D_m=1 mod8, so (U_m/r)=(D_m/r)=(r/D_m) for r large. This is a nonprincipal quadratic character modulo D_m, independent of L. CRT and PNT in progressions modulo LD_m show that each sign of (r/D_m) has relative density exactly 1/2 in each reduced L class. Multiplication by the fixed sign of the other factors in that class preserves this. The finitely excluded r do not change density.

Finally, fix a finite palette of distinct odd lower ranks m_1,...,m_k satisfying C min_i m_i > max_i m_i (in particular any comparable ranks, or a sufficiently high fixed color for any chosen palette). Their primitive parity kernels D_(m_i) are all nontrivial by the same Granville theorem and pairwise coprime because a prime cannot have two different exact native orders C m_i. Every prime in them exceeds max_i m_i, whereas the common small modulus L=lcm L_i has prime factors <=max_i m_i. Thus all D_(m_i) are pairwise coprime and coprime to L. The nonprincipal characters (r/D_(m_i)) are independent by CRT, and PNT in the fixed joint progressions gives every tuple of signs of the k actual own-quotient aggregates relative density exactly 2^(-k), even in every reduced L residue class. For instance density 2^(-k) negative on every one of the rows d_i=m_i r. If the even-repeated-depth profile holds on all these rows, we force k distinct actual ordinary nonresidue-quotient companions, distinct because of the different exact native orders C m_i r.

The density assertion concerns the unconditional SIGN of each actual aggregate. It does not assert that the even-repeat profile holds on a positive fraction, or that every negative row has an ordinary prime without that explicit profile hypothesis. No squarefree-infinitude or arbitrary singleton owner exclusion follows.


## Stable actual native-descendant sign transfer (no external coindex hypothesis)

Keep s>=2, C=2^(s+1), X=2^(2^s). For any odd d define the finite order modulus

   L(d)=lcm_{ell|d prime, E|d} ord_(ell^(v_ell(T_E)+1))(X),

with L(1)=1. (Unlike a modulus augmented to a full Euler totient, these are exact multiplicative orders.) Suppose the rank satisfies the closure condition L(d)|C d. Let q be ANY actual native prime of T_d, so ord_q(2)=C d and q>Cd. For every integer j>=1 the following exact aggregate sign transfer holds:

   product_{q'|U_(d q^j), h_q' odd} (H_q'/q')
      = ( [product_{E|d,E<d} U_E] / q)
      = ((B_d/T_d)/q).                              (C)

Moreover the new rank d q^j again satisfies L(d q^j)| C d q^j. Thus closure is stable under every actual native prime multiplier, not a repeated imposed congruence condition.

Proof by formula (B) at rank d q^j. The new rank prime q has precisely native m_q=d; its q-factor in that formula is product_{E|d,E<d}(U_E/q). For every old ell|d, the rank assignment for ell is unchanged because q>ell and its possible native odd rank is fixed below ell; its factor in formula (B) consists only of U_(E0 q^j) residues modulo ell with E0|d proper (since the ell-free rank has its new q^j factor in every least-common-multiple menu). No such U_(E0 q^j) has an imprimitive factor: the new q is native only at d, not E0, and any old possible imprimitive h|E0 would need its native order to include q, impossible as h<q. Thus U=T there. The exact identity

 T_(E0 q^j)=Phi_(2 E0)(X^(q^j))/Phi_(2 E0)(X^(q^(j−1)))

holds since q∤2 E0. Let w=v_ell(T_E0). By the closure hypothesis and q=1 mod C d, both q^j and q^(j−1) are 1 modulo ord_(ell^(w+1))(X). Both numerator and denominator in this quotient are therefore T_E0 mod ell^(w+1). Their common ell-valuation w is exact, and the integer quotient is 1 modulo ell. All old rank-prime factors of (B) are consequently +1. This proves the first equality in (C). For the second, B_d/T_d=product_{E proper}T_E, and all imprimitive factors I_E have prime divisors dividing d; their symbols at q equal1 since q=1 modulo d and 1 modulo4.

To prove stable closure, consider any old rank prime ell|d. Its valuation in T_E can be nonzero only for its own fixed native rank of color C or an ell-power multiple of that rank. Neither possibility can include the new q>ell. Hence for E|d q^j with q|E, v_ell(T_E)=0; for old E|d all valuations are unchanged. The orders relevant to old ell in L(d q^j) thus divide the original L(d). For the new rank prime q, write h=v_q(T_d)>=1. Its valuations along divisor layers E|d q^j are h at E=d, 1 at E=d q^b for b>=1, and zero elsewhere, by actual cyclotomic LTE. Since ord_q(X)=2d and v_q(X^(2d)−1)=h, LTE gives ord_(q^(h+1))(X)=2d q, and the order at every precision v_q(T_E)+1 divides this. The new factor 2d q divides C d q^j, proving closure.

### Unconditional negative-sign tree from d=3

For s>=2 take d=3. X=1 mod3, neither T_1 nor T_3 divisible by 3, hence L(3)=1. The prime-rank formula gives aggregate (3/F_s)=(F_s/3)=−1 since F_s=2 mod3. At any negative-sign closed rank d, the earlier direct product identity says the aggregate is product over true odd-depth native q of ((B_d/T_d)/q), by the same pairwise cancellation of all native cofactor symbols and trivial symbols of imprimitive rank primes. Therefore at least one actual odd-depth q makes that lower-product symbol −1. Choose one such q. Formula (C) shows EVERY descendant rank d q^j has negative sign and stable closure. Iterate freely.

In particular there is an unconditional infinite increasing tree of rank layers of the fixed base 2, each with an actual native odd-depth prime having nonresidue normalized own Fermat quotient. The chosen multiplier q is an actual odd-depth prime with negative lower-product symbol; it need not be the same actual prime that has nonresidue own quotient if several odd-depth primes are present. All primes forced at different ranks are distinct by native order. If an explored parent has only even repeated native depths then its chosen multiplier is a genuine ordinary prime; if an explored descendant has only even repeated native depths, its negative sign forces an actual new ordinary prime with nonsquare first Fermat quotient. If every explored row has exactly one simple prime and all repeated depths even, the multiplier and the forced nonresidue-quotient ordinary prime are the same and this repeats along all descendants.

This sign transfer is unconditional at the level of actual ranks and normalized odd-depth aggregates and requires no upper bound on the native multiplier, no unproved prime distribution, and no cross-base interpretation. It does not assert that the even-repeated profile holds, does not eliminate even-depth owners in any of these layers, and does not prove squarefree infinitude.


### Exact positive signs for immediate mixed siblings

Let d be a closed rank as above, and q_1,...,q_t distinct actual native primes at that rank, t>=2. For arbitrary integers j_i>=1 the new rank d'=d product_i q_i^j_i is closed and its own-quotient aggregate is exactly +1. In contrast the individual pure q_i-rays follow (C), and may be negative.

Indeed for each old rank prime ell|d the factors in (B) at d' require native layers E=E0 P with E0 a proper divisor of d and P=product_i q_i^j_i. They have no imprimitive prime, because any new q_i has native rank d (not E0), and any old possible imprimitive h has native order bounded by h−1 and thus cannot involve any new q_i>d. The standard coprime cyclotomic quotient identity now is
   T_(E0 P)=product_{f|P} Phi_(2 E0)(X^f)^mu(P/f).
All f are 1 modulo L(d) by closure and actual native congruences. At each old ell, putting w=v_ell(T_E0), each factor Phi_(2 E0)(X^f) is T_E0 modulo ell^(w+1); after dividing out ell^w, their unit residues are equal and the exponent sum is zero. Consequently the full layer is 1 modulo ell.

For the new rank prime q_i, its native odd rank is d, while the q_i-free rank in (B) is d times P_i=product_{l!=i} q_l^j_l. Because this product is >1, its factor is product over E0 proper|d of (U_(E0 P_i)/q_i). The same no-imprimitive argument applies. Every f|P_i is 1 modulo C d and hence modulo ord_(q_i)(X)=2d. Thus all factors in the displayed quotient have the same value T_E0 mod q_i, which is nonzero because q_i has native odd rank d and E0<d. The exponent sum is zero, so these residues are all 1. Therefore every old and new rank-prime factor of (B) is +1, proving the mixed-sibling sign.

Closure follows exactly as for one multiplier: old rank primes cannot divide any layer with a new q_i in its rank, and each new q_i has local depth h_i at T_d, imprimitive depth one at T_(d q_i^b), and no other contacts even when the other new primes occur. Thus all new order contributions divide 2d q_i, and all old ones divide the original L(d). This is a true global mixed-rank sign difference, not an exclusion of any of the owners.
