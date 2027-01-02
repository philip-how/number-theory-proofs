# Actual squareowner profiles with moving rough rational scalar denominators

2 January 2027, 08:00 pass. AI-assisted structured exclusion using actual-owner Newton transitivity, Faltings on resolvent curves, unconditional Lemke Oliver–Smith bad-field inventory, and the previously audited two-root bounded-height extraction. It treats a rational scalar of numerator AND denominator moving independently, not only integral images/homogeneous scaling. No arbitrary intermediate squareowner closure.

## 1. Statement

Fix odd prime degree d>=5, fixed monic integer Morse polynomial G of degree d with ONE critical value zero (all d−1 critical points simple and all critical values distinct), fixed c!=0 integer, fixed A0>0, and fixed finite rational prime set S0. Outside X^o(1) physical rows n in [X,2X], there is no equality

    n!+c = (a/b) G(U/V),

with positive coprime integers a,b<=X^A0, b squarefree and every prime divisor of b either >X or in S0, U,V coprime integers with V>0, and some rational prime p>X with p^2|a and d∤v_p(a). (In fact p|a with that nondivisible exponent suffices.) No bound on U is imposed; the rational input denominator V is automatically polynomial height.

In particular, if p>n is a genuine actual squareowner, this excludes the cofactor profile

    (n!+c)/p² = (a1/b) G(U/V),

whenever gcd(p² a1,b)=1, a=p² a1 has the indicated nondivisible p-valuation and polynomial height, and b is any independent moving rough squarefree denominator of polynomial height (not required to divide n!+c). Arbitrary polynomial-height a1 and b menus are allowed, not a prescribed sublinear list. This is distinct from the earlier integral scalar/homogeneous factorization theorem.

## 2. Newton transitivity and geometric quotient curves

Write Z=a/b. Consider f_Z(Y)=G(Y)-c/Z. At the given p, since gcd(a,b)=1 and p∤c for large X, the constant term has valuation −e with e=v_p(a)>0, all other coefficients integral, leading coefficient1. Newton polygon is a single segment of slope e/d, every root of valuation −e/d. Since d is prime and d∤e, every monic Q_p factor must have degree divisible by d (its constant coefficient valuation is integral). Thus f_Z irreducible even over Q_p and its specialized Galois group is transitive, primitive since d prime. Singular specializations are impossible here (or discard the fixed finite branch parameters).

The generic cover G(Y)=t has geometric and arithmetic S_d, regular, by the connected-transposition graph argument in the earlier all-fixed-Morse proof. Here change variables t=c/z is just a rational Möbius transformation, so the cover over z also has regular S_d. Its d−1 simple critical branches each have transposition inertia; the zero critical value corresponds to z=infinity, the other d−2 to distinct finite nonzero z. Its remaining branch at z=0 has a d-cycle.

We claim all non-full specialized TRANSITIVE groups not contained in A_d occur at only finitely many rational Z, independent of height. Indeed every such group lies in a maximal proper subgroup J<S_d which is transitive (since it contains the specialized transitive group), hence primitive. A primitive subgroup containing a transposition is S_d, so J contains NO transpositions. If the specialized group is not contained in A_d, neither is J. In fact the following argument covers every transitive maximal proper J other than A_d.

Let m=[S_d:J]. Its quotient curve of degree m over the z-line is geometrically connected, as the generic cover is regular. A transposition fixes no coset of J (otherwise some conjugate belongs to J), so its index in the coset permutation action is m/2. The d-cycle at z=0 has nontrivial action because the normal core of J is trivial: the only proper nontrivial normal subgroup of S_d for this prime d>=5 is A_d, by simplicity, and J not equal A_d cannot contain it. Thus the d-cycle, which has prime order d, has at least a cycle of length d on these cosets, and index at least d−1. Riemann–Hurwitz now gives

    2g_J−2 = −2m + sum_(branch indices)
             >= −2m+(d−1)m/2+(d−1)
             = ((d−5)/2)m+d−1 >=4.

So each such fixed smooth projective quotient curve has genus>=3. Apply the classical named Faltings theorem (finiteness of rational points on a fixed smooth projective curve of genus>=2 over Q). A specialization subgroup lying in a conjugate of J gives a rational quotient-fiber point above its rational Z, by the étale specialization torsor/coset argument of the previous Morse proof. There are finitely many maximal J, hence finitely many rational Z with a transitive proper group other than those contained in A_d. We need no effective height bound for this finite set.

The sign-trivial specializations (group contained in A_d) are handled below through the same sign polynomial extraction with D=1.

## 3. Literal factorial roots and bad field inventory at polynomial rational height

The primitive rational numerator/denominator of Z=a/b are polynomial height, so f_Z clears to a fixed degree integer polynomial a G(Y)−cb. Its coefficient heights, leading/discriminant support and splitting-field discriminant cap are polynomial as in the earlier fixed Morse proof. For each rational prime q<=X avoiding a b, discriminant, and V, the ACTUAL equality gives a root of f_Z modulo q. We can discard all q|V without expanding the bad support substantially: monicity of G makes

    H_G(U,V)=V^d G(U/V)

integer coprime to V, since gcd(U,V)=1 and the highest monic term U^d is the only one that survives mod any prime dividing V. The equation

    a H_G(U,V)= b V^d(n!+c)

therefore implies V^d|a. In particular V's primes are already among those dividing a. All these bad primes total O(log X). At every other q<=X Frobenius has a fixed point.

For full S_d specializations, apply the same named unconditional Lemke Oliver–Smith Theorem1.9 and Proposition1.10 at epsilon=M loglog X/log X and polynomial field discriminant cap, as in §3 of the earlier all-fixed-Morse proof. The derangement d-cycle class contradicts local roots unless the splitting field contains one of a polylogarithmic inventory of nontrivial bad Galois fields. Every such subfield contains the unique sign quadratic (normal subgroup contained in A_d). Thus its signed squarefree discriminant class D belongs to a polylogarithmic inventory of polynomial height, also allow D=1 for the proper sign-trivial cases. The other non-full groups were finite by §2.

## 4. A rough squarefree denominator is detected in the full sign class

Let Delta(t)=disc_Y(G(Y)−t). It has degree d−1, simple distinct roots at the critical values, and exactly one zero root. Define H(z)=z^(d−1) Delta(c/z). Its degree is d−2, ODD, its roots are distinct and nonzero (the nonzero critical values map to c/κ), and its leading coefficient is fixed nonzero. It is an integer polynomial because Delta has integer coefficients and c fixed. Since d−1 even, the rational sign squareclass of Delta(c/Z) equals that of H(Z). For Z=a/b reduced, put Hhom(a,b)=b^(d−2) H(a/b) ∈Z. The sign class is consequently the signed squarefree class of

    b Hhom(a,b)

(the denominator b^(d−1) is a square). At every q|b outside fixed leading-coefficient support, Hhom(a,b) is a q-unit (reduces to its nonzero leading coefficient times a^(d−2)). Since b squarefree, v_q(b Hhom)=1. Therefore every such q divides |D|. This argument uses the ENTIRE sign class and does not claim to identify the primes of an individual critical factor.

For each fixed D from §3, b lies among squarefree products of primes of D together with fixed leading-coefficient primes, so there are at most exp(O(1+omega(|D|)))=X^o possibilities. Also the hypothesis that b is rough apart from fixed S0 makes omega(b)<=|S0|+A0 uniformly. These two facts serve different purposes: the first inventories b, the second bounds the unit rank in the next step independent of varying denominator.

## 5. Uniform two-root extraction for a fixed b,D

Choose a fixed number field K containing the roots alpha_j of H, and a fixed rational prime set S containing leading coefficients, root denominators and pairwise nonzero difference supports, together with primes ramified in K. For fixed b,D, at every prime ideal of K outside primes over S,D,b, the factors a−alpha_j b are integral and pairwise coprime (their pair differences are b times fixed root differences). Their product times fixed leading coefficient equals Hhom(a,b). Since b Hhom has rational squareclass D, each of these factors has even valuation there. The localized squareclass argument of the previous two-root theorem therefore gives exp(O_K(1+omega(D)+omega(b)))=X^o allowed squareclasses for each of any two distinct factors, and at most X^o bounded-degree fields K'=K(sqrt(a−alpha1 b),sqrt(a−alpha2 b)). Nonzero factors assumed; zero would be a finite singular specialization already excluded.

For a field K' on this list, take x²=a−alpha1 b and y²=a−alpha2 b. These square roots are integral outside primes over the FIXED set S (a,b integers). Hence x−y and x+y are both units outside primes over S and b, since their product is (alpha2−alpha1)b. Put A1=x−y!=0. Its absolute logarithmic height is O(log X) by polynomial heights of a,b. The rational prime support S∪{q|b} has uniformly bounded size (roughness of b). Thus the uniform bounded-degree S-unit height-count argument of exact7819b applies even as this support varies: logarithmic vector dimension uniformly bounded, fixed-degree non-torsion height floor via Northcott and Kronecker gives uniformly separated vectors, torsion order bounded. It counts O((log X)^C) possibilities for A1 in any fixed K' and fixed b, with C uniform in b,K'. Given A1, x+y=(alpha2−alpha1)b/A1 is determined, then x and a=x²+alpha1 b fixed. Thus X^o numerators a per b,D. Multiplying the subpower inventories and polylog sign list gives X^o rational scalar pairs (a,b). This argument also counts all sign-trivial D=1 cases regardless specialized group; no Faltings assumption there.

## 6. Transfer to physical rows and scope

For every extracted (a,b), the possible positive V have V^d|a, hence at most τ(a)=X^o choices by a's polynomial-height bound (U,V reduced). For each fixed (a,b,V), the equation

    a H_G(U,V)−c b V^d = b V^d n!

has a fixed-degree integral polynomial in U and fixed integer multiplier D0=b V^d, both polynomial-height. The independently checked sharp 2-adic polynomial-fibre theorem in the repository factorial-polynomial-fibre-uniform-moving-height.md counts O_d(log² X) physical rows per such equation. The other finite rational scalar exceptions from §2 can be treated the same way, with their fixed a,b. Summing proves X^o bad physical rows.

The rational rough-denominator feature uses the sign branch at infinity, and the actual numerator prime depth not divisible by d forces transitivity so that all other proper rational specialization covers have genus>=3. Generic cofactor need not have such a representation. We do not claim density-one absence of arbitrary isolated squareowners, nor uniformity over moving G or removal of the rough squarefree denominator or Newton conditions.


## 7. Bounded-support odd-denominator strengthening

The rough squarefree denominator hypothesis can be replaced by the following: omega(b) is bounded by a fixed constant K0, and for every prime q|b outside a fixed finite set S0, the exponent v_q(b) is ODD, not necessarily 1. In particular the primes need not be large, and fixed exceptional denominator primes can have arbitrary powers. Indeed at q|b outside the fixed leading-coefficient support Hhom(a,b) is still a unit (gcd(a,b)=1), and the parity of v_q(b Hhom) is the odd v_q(b). Thus every such prime divides the full sign kernel D. Choose their subset of fixed size at most K0 from primes of D, at most X^o choices as before; each exponent (also at any fixed exceptional prime) has O(log X) possibilities by b's polynomial height. This costs only polylog per support and still X^o total denominators. For each fixed b, the unit support S∪{q|b} has bounded cardinality precisely by K0, regardless of prime sizes; the uniform height-packing argument is unchanged. All other steps remain as before.

Consequently the theorem includes arbitrary moving prime-power denominators q^odd with q polynomial height, arbitrary odd-exponent products of a bounded number of primes, and the previous rough squarefree case. This is a bounded-support shape condition, not a claim that arbitrary rational denominators must have the stated parity. 


## 8. Quasi-polynomial rational heights with rough denominator

The theorem with b's primes >X outside fixed S0, and odd exterior valuations as in §7, remains valid when a,b<=Y(X), log Y=o(log X loglog X), giving X^o exceptional physical rows. More quantitatively, at log Y<=delta log X loglog X the bound is X^(C delta+o(1)) for small fixed delta, with C depending on fixed data. Keep genuine numerator p>X with exponent not divisible by d. Faltings rational exceptional parameters are fixed and unchanged.

Check the growth-sensitive steps explicitly. Write L=log X,L2=loglog X. The field discriminant cap has log Bcap=O(L+log Y); the LOS argument in the high-height homogeneous note §2 with epsilon=M L2/L yields X^o bad fields throughout this height. The sign discriminant has polynomial powers of Y height, so each D has omega(|D|)=O(log Y/loglog(3Y))=O(delta L+o(L)), or o(L) under little-o.

At any eligible b, number of prime divisors >X is <=log Y/L=O(L2) (or o(L2)), since b<=Y; fixed primes add O(1). By sign detection these odd-exponent exterior primes belong to D. Their possible subsets and exponent choices number at most

    (1+omega(|D|))^(O(1+L2)) (1+log Y)^(O(1+L2))=X^o(1)

(using fixed finite prime choices for S0), since log factors are O(L2). Thus b inventory remains subpower even with growing support. The fixed-B localized squareclass classes and adjoining two roots yield exp(O(omega(D)+omega(b)+1))=X^(C1 delta+o) fields (subpower under little-o). For each K', the S-unit support over rational S∪{q|b} now has O(L2) primes, so weighted logarithmic vector dimension is O(L2) at bounded degree. Uniform non-torsion height floor still gives L1 separation bounded below by a fixed positive constant, hence Euclidean separation ≫1/sqrt(1+dimension). The vector norms are O(1+log Y) (scaled heights), so Euclidean packing gives at most (1+C(1+log Y)sqrt(1+dimension))^dimension bounded-height units, times bounded torsion order. Its logarithm is O(L2²)=o(L). Thus fixed-B extraction remains X^o per field even though support rank grows slowly. This proves X^(C1 delta+o) rational scalar pairs total.

Finally monicity still gives V^d|a. The elementary uniform divisor bound log τ(a)=O(log a/loglog(3a)) yields τ(a)<=X^(C2 delta+o) at this height (or subpower under little-o). The fixed-(a,b,V) factorial polynomial fibre has log coefficient/multiplier O(1+log Y)=o(X), so sharp uniform Gram bound unchanged. Combining proves the claimed quasi-polynomial-height rational multiplier extension. We do not extend the fixed-bad-support variant with arbitrary small-prime denominator support to growing support without controlling primes via roughness and parity, nor claim the stronger log²/loglog height for this general odd-degree sign polynomial.
