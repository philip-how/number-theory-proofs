# Both Gaussian Aurifeuillian factors have a native odd-valuation prime

30 December 2026. Elementary Gaussian quadratic reciprocity plus Möbius parity and cyclotomic/LTE. This strengthens the already audited Gaussian nonsquare theorem by excluding the possibility that all odd valuations occur only at an imprimitive prime dividing the rank. The proof uses the actual primitive factorization, no moving shifts or prime-density assumptions. It does not show existence of valuation-one primes or eliminate a repeated owner of large class order.

## 1. Statement and antecedent

Let m>5 be odd, b=1+i, and consider the Gaussian factors Φ_m(b), Φ_m(−b)=Φ_(2m)(b). Each has at least one Gaussian prime factor Q with odd valuation and whose rational prime q has exact native order ord_q(2)=4m. Consequently each factor's rational norm has a native rational prime to odd exponent. For m=3 the first factor has such a prime (norm13), the second is a unit; for m=5 the first norm41 has native prime, second norm5 is entirely imprimitive. These exceptions are exact for the second factor.

Use the antecedent [Gaussian Jacobi parity and nonsquare norms](gaussian-aurifeuillian-nonsquare-norms.md). With A_k=1−b^k, D=m/rad(m) odd, and u invertible modulo m, its symbol formulas are:
 - for Φ_m(b), choose k inverse of u modulo m and sign exponent S_2(u) mod2;
 - for Φ_(2m)(b), choose an odd lift u modulo 2m, k inverse modulo2m, and sign exponent S_1(u) mod2;
where for λ∈{1,2},
 S_λ(u) = #{j∈Z: λu/D<j<=4u/D, gcd(j,m)=1}.     (1)
For λ=1, replacing u by u+m preserves parity (count changes by 3φ(rad(m)), even), permitting any positive u coprime m and taking odd lift afterward. Antecedent proved both sign functions take an odd value (except m=3 for λ=1), hence each norm nonsquare in relevant range; also Gaussian factor coprime to its conjugate, and no inert prime factors.

## 2. Native vs imprimitive Gaussian factors

Let Q be a Gaussian prime dividing Φ_N(b), N=m or 2m. It lies above an odd rational split prime q≡1 mod4: dyadic excluded by b≡0, and no inert factors by coprimality with conjugate (antecedent §3). Let q^a||m, with a=0 when q∤m. Write m=q^a d. Standard cyclotomic reduction shows b mod Q has order d for N=m or 2d for N=2m; this is because in characteristic q the reduction of Φ_(q^a M) for q∤M and a>=1 equals Φ_M raised to φ(q^a), with simple roots of order M, and for a=0 roots have exact order N. Since b²=2i, the residue of 2=b²/i has order 4d in either sign (b² order d odd, i order4). Thus Q is native (ord_q2=4m) precisely when a=0; otherwise we call it imprimitive. In the latter case 4d|q−1, so
 d <= (q−1)/4, q>4d.     (2)
In particular q is larger than every other prime divisor of m. There can be at most one rational imprimitive prime for either factor, and at most one ideal over that q in the factor, by coprimality with its conjugate.

Its Gaussian valuation in Φ_N(b) is exactly one. Indeed write N=q^a M with M=d or2d, M exact residue order. In cyclotomic Möbius product only divisors of N that are multiples of M contribute valuation at Q; nonzero terms reduce to M q^a and M q^(a−1). Their difference of valuations v_Q(b^(M q^a)−1)−v_Q(b^(M q^(a−1))−1)=1, by ordinary local LTE at q (odd q, unramified split Gaussian prime). This also holds if a=1. The Gaussian symbol (A_k/Q)_2 depends only on k modulo M, since b mod Q has order M.

If a sign factor has no native odd valuation, and has no imprimitive prime, its Gaussian ideal exponents are all even, inconsistent with nonsquare theorem of antecedent. If it has one imprimitive prime Q, then for all k coprime N (so A_k coprime Φ_N(b)), the Gaussian Jacobi symbol (A_k/Φ_N(b))_2 equals (A_k/Q)_2. In this case parity function S_λ(u) from (1) must be constant on units u in each fiber modulo d: inverse k modulo d is determined by u modulo d; for N=2m take odd lifts of u first, so congruence u mod d together with oddness determines inverse modulo 2d. Thus the sole issue is to exhibit u,u' coprime m with u'≡u mod d but opposite S_λ parity. We do this for both λ simultaneously, using (2).

## 3. Parity variation, a>=2

Now D=q^(a−1) D_d, where D_d=d/rad(d), so D>=q>4d. At u=1 the interval in (1) is entirely below 1 (since D>=5), count zero both λ. Choose positive u'≡1 mod d in [D/4,D/2) not divisible q. Width D/4>d gives at least one integer progression point. If D=q, all candidates are positive <q, hence nonzero modulo q. If D>q, then D/q is odd integer >1, hence interval width >=3q/4>3d; at least two consecutive progression points, not both divisible q since q∤d. Thus choose such u' unit modulo m. In (1), upper endpoint 4u'/D in [1,2), lower endpoint λu'/D <1, so interval contains exactly integer1. S_1(u')=S_2(u')=1, opposite to u=1. This proves contradiction to constant fiber for a>=2 even when d=1.

## 4. Parity variation, a=1,d>1

Now D=D_d, R_d=d/D=rad(d) odd>1, so φ(R_d) even. Choose positive integer u in half-open interval
 [qD/4−d, qD/4)
and u'=u+d, both coprime m. The interval is positive since q>4d and D>=1; length exactly d, contains exactly d consecutive integers (endpoints fractional since qD odd), hence exactly one of each class modulo d. At least φ(d)>=2 candidates are coprime d. Among all candidates at most one is forbidden by q (u≡0 or−d modq): the two forbidden residue classes have minimal cyclic separation d because q>4d, and no two integers in an interval of length d half-open have distance >=d. Thus there is a valid u. Then u'≡u mod d.

First compare counts (1) with coprimality only to R_d. Shifting u to u' shifts lower endpoint by λ R_d and upper by 4R_d, so count change exactly (4−λ)φ(R_d), even by periodicity. To enforce coprimality also to q, remove q multiples from these counts. In the newly added upper interval (4u/D,4u'/D], exactly one q multiple occurs, namely q: both endpoints lie within 4R_d<q of q, and by choice of u the lower endpoint <q<upper endpoint, so no other multiple; q coprime R_d. In the newly removed lower interval (λu/D, λu'/D], endpoints both within λR_d<λq/4 of the center λq/4. For λ=1 this center is at distance q/4 from nearest q multiple; for λ=2 distance q/2, so neither lower interval contains any q multiple. Therefore adjusting for q changes the previous even difference by one mod2. Thus S_λ(u')−S_λ(u) odd for both λ. Again constant fiber impossible.

The sign λ=1 uses odd lifts modulo2m when evaluating symbols; adding m to either u or u' individually does not change parity by antecedent and preserves congruence modulo d, while both lifts odd imply congruence modulo 2d. Their inverses k modulo2m therefore give the same residue modulo2d, as required. The sign λ=2 needs no parity lift.

## 5. Remaining tiny case and actual application

When a=1,d=1, m=q prime. For λ=2, an imprimitive prime would require b≡1 modQ, impossible since b−1=i unit. For λ=1, would require b≡−1, thus Q divides b+1=2+i, norm5, so m=q=5. This is the excluded small rank. Thus every potential imprimitive case for m>5 is handled in §§3–4. We have proved native odd Gaussian valuation for both factors. Coprimality with conjugate and splitting ensure these are native odd rational exponents in their norms.

In the [exact cyclotomic divisor classification](native-cyclotomic-element-factorization.md), C=4 irreducible factor ideals correspond to b±ζ_m^(1/2), with rational norms N Φ_m(±b), including either primitive dyadic orientation by conjugation. The new odd valuation occurs at a native supporting rational prime, so **even if all imprimitive ideals are factored off or localized away**, each C4 irreducible factor's primitive norm has an odd prime exponent. Consequently an actual native owner of even depth cannot exhaust the native support of either factor; there must be a different native prime of odd depth in that same factor. This removes the imprimitive loophole in class-relation boxes after ignoring the possible rank prime. C!=4 analogous assertion follows from Granville Theorem1. It still permits an arbitrary isolated repeated even-depth owner with other ordinary/odd-depth companions; no squarefree infinitude conclusion.
