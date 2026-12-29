# Infinite ordinary Hilbert 2-class towers from actual plus-three rows

AI-assisted proof, December 29 2026. Independently checked. The strongest unconditional statement is in §6: every sufficiently late actual plus-three row gives an infinite tower, regardless of squarefreeness. The construction starts from any actual p²∣2^n+3 and gives infinitely many fields attached to recurring square-contact rows of the same fixed shift. It is not an obstruction implying squarefree infinitude. No priority claim; compare [explicit infinite 2-class towers from +1 rows](dyadic-kernel-explicit-infinite-class-towers.md) for a different cyclotomic construction.

## 1. Actual progression and radical field

Fix any n₀≥3 and p>3 with h=v_p(2^n₀+3)≥2. Fix m=p C where C is a squarefree product of odd primes other than p, none dividing 2^n₀+3; C can be arbitrarily large. Since the reciprocal sum over primes diverges and only finitely many primes are excluded, choose C so φ(m)/m<1/32 and m≥100 (or any smaller positive ratio). Refine n≡n₀ modulo
    lcm( 2, m, ord_(p^(h+1))(2), {ord_l(2): l prime dividing C} ).
This gives infinite positive exponents n preserving parity, n mod m, exact h, and ensures all q∣C are coprime to A_n=2^n+3. Including 3 in C is harmless (ord_3(2)=2 and 3 never divides A_n). Fix n sufficiently large in this progression so n>2m. Write A_n=T z² with T positive squarefree.

Let c_n=−3/2^n and R_n be its real m-th root. Set E=Qζ_m, L=E(R_n). We have [L:Q]=m φ(m) and L is Galois over Q. Indeed for every odd prime ℓ|m, c_n is not an ℓth power in E: if such a root exists, multiply by an ℓth root of unity in E to obtain the real root, whose polynomial X^ℓ+3/2^n is Eisenstein over Q_3, hence degree ℓ over Q. The degree-ℓ real pure field is not normal over Q because the remaining roots are nonreal. It cannot be a subfield of the abelian E. This gives full m-th Kummer degree: if c_n has class order <m in E^×/E^{×m}, some ℓ|m has c_n^(m/ℓ) an mth power, then c_n differs from an ℓth power by a root of unity of order dividing m/ℓ, itself an ℓth power because E contains μ_m, contradiction. The field L is splitting field of X^m−c_n. Since n stays fixed modulo m, R_n is a rational scaling of R_n₀; thus L is the same fixed field for the whole progression.

For i=0,...,m−1 put a_i=1−ζ_m^i R_n. Then
    ∏_i a_i=1−R_n^m=(2^n+3)/2^n.
All nonzero.

## 2. Actual repeated p yields a large independent squareclass module

Since c_n≡1 mod p^h and h≥2, a rational local m-th root R_*=1+O(p) exists in Q_p: the p-power map 1+pZ_p→1+p²Z_p is onto by p-adic log, and the C-power map is automorphism of 1+pZ_p because gcd(C,p)=1. Moreover v_p(R_*−1)=h−1 by LTE since v_p(m)=1. Fix any prime of E above p. Its absolute ramification index is p−1 (the C-th cyclotomic part unramified at p). The polynomial X^m−c_n splits in that completion with m distinct roots ζ_m^j R_*, so its m primes in L are split over E and indexed by j. Thus L has normalized v(p)=p−1 at all these primes.

At branch j, valuation of a_i is zero if C∤i+j (the residue C-component of the root of unity is not 1); if i+j≡0 mod m the valuation is (p−1)(h−1), even. Otherwise C|i+j, valuation exactly 1, since the nontrivial p-root ζ_m^(i+j) satisfies v_p(1−ζ)=1/(p−1) whereas v_p(1−R_*)=h−1≥1. Thus the mod2 valuation matrix on these m places has, after permutation of columns, C disjoint p×p blocks J_p+I_p (J all ones), each of rank p−1 in F₂ because p odd. It follows the squareclass span of the a_i in L^×/L^(×2) has dimension ≥C(p−1)=m(1−1/p). The use of h≥2 is exactly what makes the local mth radical split; all even and odd h≥2 yield the same parity pattern.

## 3. Kill all finite ramification by at most three square roots

Let λ=1−ζ_p (ζ_p naturally in E), and
    F=L(√T,√2,√λ),
degree over L ≤8. Map L^×/L^(×2)→F^×/F^(×2) has kernel dimension ≤3 (multiquadratic extension), so the images of a_i have rank at least m(1−1/p)−3. Their square roots give an elementary abelian 2-extension of F of at least that rank. We show it is unramified everywhere.

At p, λ has odd normalized valuation 1 at every p prime of L (as above). Thus in F the ramification index over L at all such primes is even (λ becomes square), and *every* a_i has even valuation. Local square root of even-valuation element in odd residue characteristic is unramified or trivial.

At q=3, R_n has positive valuation, hence all a_i are units. At every q|C, q∤A_n and q≠2,p. For q≠3, R_n unit; if any a_i had positive valuation, its reduction R_n^m would be 1, forcing q|A_n, contradiction. So units. At other odd q≠p, q∤m, the roots ζ_m^i remain distinct in residue, so at most one a_i can have positive valuation. As R_n is integral at every odd q (certainly q≠2), all factors integral. Their product A_n/2^n has even valuation in F because A_n=Tz² and √T is adjoined. Thus any sole nonunit has even valuation; all other factors units. This also covers q=3 if q∤m, though the simpler direct argument above already handled it. All odd places unramified.

At any q|2, normalized absolute v₂(R_n^{-1})=n/m>2. Write a_i=−ζ_m^i R_n(1−ζ_m^{-i}R_n^{-1}). The second factor is a local square by Hensel in absolute v₂>2. The first factor also square locally in F: ζ_m^i is globally a square because m odd, and squareclass −R_n equals squareclass (−R_n)^m=3/2^n. Since T≡3 mod8 (n≥3 and z odd), T/3 is a square in Q₂, so adjoining √T provides local √3; √2 explicitly adjoined if n odd. Therefore all a_i are squares at dyadic places. F contains nonreal ζ_m, so no real places, all archimedean places complex.

Global class field theory gives
    d₂ Cl(F) ≥ m(1−1/p)−3.
This is ordinary, not narrow class group.

## 4. Infinite towers and bounded-degree infinite family

The usual Golod–Shafarevich bound for ordinary Hilbert 2-class towers says a number field of signature (r₁,r₂) has infinite tower if d₂ Cl > 2+2√(r₁+r₂+1); see Hajir–Maire, Tamely Ramified Towers and Discriminant Bounds for Number Fields, Compositio Math. 128 (2001), 35–53, Theorem 3 with empty ramification set, DOI 10.1023/A:1017537415688 (same criterion used in [dyadic kernel towers](dyadic-kernel-explicit-infinite-class-towers.md)). Here r₁=0, r₂≤4mφ(m). Since φ(m)/m<1/32 and p≥5, for m≥100 we have
    m(1−1/p)−3 ≥ 0.8m−3 > 2+2√(4mφ(m)+1).
Indeed RHS ≤2+√(m²/2+4) <3+ m/√2 for m≥100, while (0.8−1/√2)m>6. Thus F has infinite Hilbert 2-class tower.

For the fixed progression chosen in §1, m, L, √2, √λ are fixed. The varying actual kernel T takes infinitely many distinct values by the unconditional lower bound sf(2^n+3)≫n²/log²n ([partial-smooth single-log regulator](partial-smooth-single-log-regulator.md)), or uniform S-unit kernel multiplicity [here](torsion-anchored-sunit-uniform-field-multiplicity.md). The map of rational squareclasses into fixed F*=L(√2,√λ) has finite kernel (finitely many quadratic subfields). Thus infinitely many distinct T give infinitely many distinct quadratic extensions F*/√T (write F*(√T)); all but finitely many are nontrivial and have the same absolute degree 2[F*:Q]. Every one beyond the cutoff has infinite ordinary Hilbert 2-class tower. These are distinct as number fields up to isomorphism as well: each degree-bounded field has only finitely many embeddings into a fixed algebraic closure, and infinitely many distinct subfields cannot all be finitely many isomorphism classes.

Unconditional example: n₀=17, p=5, since 2^17+3=25·5243 (5∤5243). This supplies explicit fixed m and progression and infinitely many bounded-degree distinct number fields with infinite ordinary Hilbert 2-class towers arising from the actual +3 odd-valuation kernels while every row retains the same square owner. More generally any actual h≥2 owner p in +3 admits such a progression. This imposes no contradiction: existence of class towers is compatible with the square contacts. It does not show any actual row squarefree, nor exclude an isolated owner on an arbitrary new row.

Optional degree improvement: when seed n₀ is even, √2 unnecessary. For example 2^38+3=7²·5609753203 with 7∤5609753203. Degree≤4mφ(m), threshold permits larger ratio φ(m)/m<1/16 with m≥100; same fixed-degree infinite family.

## 5. General even bases and signed fixed shifts

The same argument applies to an even integer b≥2 and fixed nonzero signed integer c, whenever a seed n₀ has A₀=b^n₀+c>0, a repeated prime p≥5 with p∤bc and h=v_p(A₀)≥2, and there is at least one rational prime q₀ such that v_q₀(−c/b^n₀) is nonzero and prime to p. (This automatically holds if some q₀∤b has nonzero v_q₀(c) prime to p; the case q₀|b is also allowed.) In particular q₀≠p.

Choose m=p C as before but additionally exclude from C the primes dividing bc, q₀, or the integer v_q₀(−c/b^n₀). Keep n fixed mod m and refine all required orders of b rather than 2. Thus every q|C avoids A_n, exact h at p persists, and v_q₀(−c/b^n) is congruent to the seed valuation modulo m, hence remains coprime to m. Set R_n^m=−c/b^n in the real embedding (m odd), and E=Qζ_m. The prime q₀ is unramified in E because q₀∤m, so the normalized valuation of R_n in a completion extending that prime has denominator exactly m. Consequently the local extension generated by R_n has ramification degree a multiple of m; the global degree [E(R_n):E] is at least m and at most m, hence exactly m. This is a direct alternative to Eisenstein plus nonnormality for the full radical degree. Keeping n fixed mod m retains the same field L.

The local root near 1 at p again exists because −c/b^n≡1 modp^h, with h≥2. All valuation parity blocks at p are unchanged. Product of a_i is now (b^n+c)/b^n=A_n/b^n. Put A_n=T z² and F=L(√T,√b,√λ). At every rational prime q|b, for large n we have v_q(R_n)<0; write a_i=−ζ^iR_n(1−ζ^(−i)/R_n). The parenthesis is square locally (positive absolute valuation at odd q, and >2 at 2 for large n). Since b even, this includes the only dyadic prime. Moreover A_n/c=1+b^n/c is locally square there for large n, so c and T have equal local squareclass. Because m odd, squareclass −R_n equals c/b^n, killed by √T and √b locally. Thus all a_i squares at base primes. At q|c not b, R_n has positive valuation and a_i are units. At q|C, excluded by progression and prime to bc, units as before; at all other odd q≠p,m,b,c, at most one factor vanishes and its valuation equals that of A_n, even after √T. At p √λ again makes all valuations even. The degree/rank/GS estimates are exactly unchanged. Uniform fixed-class multiplicity for b^n+c from the cited S-unit theorem gives infinitely many distinct T on the progression, and hence infinitely many fields of one bounded degree with the infinite ordinary Hilbert 2-class tower.

This makes the square contact a sufficient condition for a tower-producing progression in a broad even-base shifted-power family; it does not assert that such contacts can be excluded or that the progression contains squarefree terms.

## 6. Stronger fixed +3 theorem: every sufficiently late actual row

In fact the preceding radical rank mechanism admits a stronger unconditional consequence with no repeated-owner assumption at all. Fix once an odd squarefree integer m consisting entirely of primes ℓ≡23 mod24, m≥100 and φ(m)/m<1/32. For **every** n>2m write A=2^n+3=T z². Since T≡3 mod8 and coprime to 6, it is nontrivial and has an odd prime divisor q>3. None of the chosen ℓ|m can divide A (2 residue, −3 nonresidue at ℓ), so q∤6m. At q the actual depth h=v_q(A) is odd. Set E=Qζ_m and L=E(R), R^m=−3/2^n. Full degree mφ(m) as above. At q, E is unramified, and since q∤m the equation has a rational q-adic root near1 of exact v_q(R_*−1)=h by Hensel/LTE. Thus above each q place of E the m branches split in L. For a_i=1−ζ^i R, at branch j the special i+j=0 modm has valuation h odd, all others zero. The parity matrix is the identity, giving full rank m in L.

Take F=L(√(T·2^(n mod2))), degree≤2mφ(m), rank loss≤1. At every odd q outside m, only one factor vanishes and its valuation equals that of A/2^n (except q=3 where all units as before), hence even after base change. At q|m no A divisor, factors units. At 2, n/m>2 and the principal factor square as §3; squareclass −R=3/2^n killed locally by the single adjoined square root since T≡3 mod8. Consequently all factors give unramified quadratic extensions of F, and d₂Cl(F)≥m−1. The same GS criterion gives infinite ordinary Hilbert 2-class tower. Thus *every sufficiently late actual fixed +3 row*, including squarefree rows if they exist, gives such a field of uniformly bounded degree, with no √λ and no repeated owner needed. Along any fixed residue of n mod m and parity, L is fixed, while T grows by the unconditional kernel floor or finite class multiplicity, giving infinitely many distinct bounded-degree number fields with infinite towers. This shows that the tower property itself cannot distinguish squareful from squarefree original rows.
