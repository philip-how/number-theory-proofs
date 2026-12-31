# Mixed-shift CRT support-disjointness supplement

Companion to the actual coprime triple quadratic smoothness note.

## Arbitrary fixed endpoint shifts and a finite middle menu

Fix nonzero integers c0,c2, and a finite set C1 of distinct nonzero integers. Fix also any target arithmetic progression n=b mod M. There is a set of starts of positive lower natural density in this progression on which the entire exterior prime supports of all the labels
    n!+c0,  (n+1)!+c1 (c1 in C1),  (n+2)!+c2
are pairwise disjoint, not just their repeated-prime supports.

Indeed choose pairwise distinct auxiliary primes q for each of the finitely many linear transfer markers
    L01,c1(n)=c0(n+1)−c1,
    L12,c1(n)=c1(n+2)−c2.
Choose each q coprime to M and larger than twice the absolute values of both coefficients of its marker, in particular larger than twice the absolute nonzero leading coefficient. Each marker has a (unique) root modulo its assigned q. The Chinese remainder theorem augments the target progression by all those roots, producing one fixed progression of modulus M' = M times the product of auxiliary primes. On this progression, all these linear markers are n-smooth for sufficiently large n: they are each nonzero for all large n, each divisible by its assigned fixed prime q, and the other factor has absolute magnitude <= (|lc| n+O(1))/q < n.

Apply Teräväinen Proposition 2.10 to the quadratic
    Q02(n)=sign(c0)[c0(n+1)(n+2)−c2],
which has positive leading coefficient and degree two. Its property S supplies a positive lower density of n-smooth values on the augmented progression, at least eta(Q02)/M'. The density relative to the original progression is positive, but the lower bound depends on that progression and menu through the chosen auxiliaries; no stronger uniformity is asserted.

For all sufficiently large n in this set, a common p>n of two labels at different rows necessarily exceeds both row indices: otherwise the later factorial vanishes mod p and its fixed nonzero shift is a p-unit. Subtraction after multiplying the earlier factorial by the appropriate ratio shows p must divide one of the above n-smooth linear markers, or the n-smooth quadratic Q02. All are nonzero for large n. This is impossible. For two distinct middle-row labels a shared prime divides their fixed nonzero difference, so no p>n can do so for large n. These prove complete exterior disjointness of the whole finite pattern. Equivalently after dividing each label by the absolute value of its own fixed shift, the resulting positive rough normalized integers are exactly pairwise coprime (for large n), because each is coprime to every p<=n by factorial divisibility. Arbitrary actual square removals preserve that coprimality.

This includes arbitrary signed triples (take C1 a singleton), arbitrary fixed APs, and an arbitrarily large but **fixed** same-row middle menu. Simultaneous arbitrary different outer-endpoint menus would require smoothness of several distinct quadratic transfer polynomials, which is not provided by the cited theorem and is not claimed.


## Four consecutive canonical factorial colors

Fix a nonnegative integer a and any fixed AP n=b0 mod M. There is a set of starts of positive lower density within this progression on which, simultaneously for every integer c with 0<|c|<=n, the four genuine normalized factorial expressions
    F_b=(n+b)!/b!+c,  b=a,a+1,a+2,a+3,
have completely disjoint prime supports above n. The same set works for all such c; it depends only on a and the progression. In particular this describes genuine four-color supports in the canonical consecutive-factor root construction, not artificial approximations.

For b<b' in the color block, a common p>n and p|F_b,F_b' necessarily exceeds n+b' as c is a p-unit and b'! is a p-unit for large n. Multiplying by b'! and comparing factorial ratios therefore gives
    p | product_{j=b+1}^{b'} (n+j) − product_{j=b+1}^{b'}j.
For gap one the marker is n. For gap two it is n(n+2b+3). For gap three (only b=a, b'=a+3) it is
    n [n²+3(a+2)n+3(a+2)²−1].
Enforce that each of the two gap-two linear factors n+2a+3, n+2a+5 is divisible by its own fixed auxiliary prime (distinct and coprime to M), by augmenting the AP through CRT. Their quotients are less than n for all large n. Apply Property S (Teräväinen Proposition 2.10) to the displayed positive-leading quadratic in that augmented AP. On the resulting positive-density set all markers are n-smooth, contradicting the existence of any common p>n. This proves the assertion. As before the numerical positive density bound is relative to the augmented AP, not uniformly independent of the originally prescribed progression.

For fixed c and sufficiently large n the expressions F_b are all divisible by |c|, and F_b/|c| is coprime to every prime <=n: if p<=n, the product (n+b)!/b! has p-valuation greater than v_p(c), since b is fixed and n tends to infinity (for p not dividing c, the product of n consecutive integers is divisible by p). Thus the four positive normalized integers F_b/|c| are exactly pairwise coprime. They remain so after arbitrary square removals. Similarly this exact normalized coprimality holds simultaneously for |c|<=n^theta, for each fixed theta<1 and all large n: when p|c one has p<=n^theta, and the factorial valuation after subtracting v_p(b!) still dominates log_p|c|.

The four physical raw shifted values (n+b)!+b!c have the same exterior prime supports (p>n>b), so the result simultaneously applies to actual shifted-factorial rows with these fixed scaled shifts. In particular, for a=0 these shifts are c,c,2c,6c. The proof does not require that any of the rows actually has a square owner, and does not exclude arbitrary isolated ones.
