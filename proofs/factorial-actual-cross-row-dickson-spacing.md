# True cross-row prime-square spacing and variation at factorial-scale owner heights

AI-assisted partial result, 27 December 2026. The argument treats actual fixed shifted factorial prime-square owners at distinct rows, with no assumed relation or regularity between the primes. It does not rule out an isolated owner or an arbitrarily widely scattered cover. It uses the exact algebraic recurrence of the [same-row Dickson spacing theorem](factorial-square-owner-dickson-hierarchy.md) (source blob 56675b38dbe9862b4254d975915967923d9ae1c2); the new arithmetic obstruction is a valuation-one prime in the genuine factorial transfer product minus one. This bypasses fixed-shift Galois/irreducibility arguments at every terminal degree, even though the two effective shifts at the common parent grow with the rows.

## 1. Statement

Fix a nonzero signed integer c, write g=|c| and s=c/g in {-1,1}, and define Y_n=(n!+c)/g for sufficiently large n. If p>max(n,g) is prime with p² dividing n!+c, then p² divides Y_n.

At fixed positive lag a, put m=n+a, R=m!/n! and F=m!/g. Call n locally good for a if some odd prime lambda dividing n!/g has v_lambda(R−1)=1. All but density-zero n are locally good; moreover, for each fixed H, the exceptional density for being locally good simultaneously at all lags 1≤a≤H tends to zero uniformly in every row interval of length tending to infinity. A quantitative finite-CRT version is given in Section 7.

Fix a lag a, and take actual prime-square owners at n,m with smaller prime p and larger p+h. Equal primes are impossible whenever p is factorial-scale: they would satisfy p²|R−1, whereas R=n^{O(a)}. The following estimates hold for sufficiently large locally good n.

* For every fixed theta>1/4, if p≥F^theta, then h>eta (p^4/F)^(1/3) for a fixed absolute sufficiently small eta>0 (uniform for fixed c,a). Without local goodness, failure of this estimate forces the explicit cube exception of Section 3; in particular it forces p³/F between a positive constant times 1/R and an absolute upper constant.
* For each fixed positive integer k and epsilon>0, if p≥F^(k/(2k+1)+epsilon), then

        h > F^(-epsilon) (p^(4k+4)/F^(k+1))^(1/(2k+3)).      (1)

  For a fixed lag, the growing effective shift difference has height F^{o(1)}, so the polynomially dependent recurrence grids and all corrections are dominated by the positive power margins in (1).
* Independently of local goodness, for every fixed lag and factorial-scale primes,

        h ≫ p³/F.                                            (2)

  This is the direct cofactor-drop bound.

At lag a=1, the possible exceptional rows in the first two estimates (for any fixed number of hierarchy levels) are contained in O_k(X^(1/3)) integers n≤X, rather than just a density-zero set.

### Uniform geometric consequence for actual high covers

Take intervals of rows [A,T] with T=A+L−1≤2A, A→∞, L→∞, and set F_* = T!/g. Choose any distinct rows n_1<...<n_J in each interval and any actual prime-square owner p_i≥F_*^theta on each chosen row. Fix 1/4<theta<1/2. Define an admissible positive exponent sigma to be any number strictly below at least one of

    (4theta−1)/3;
    3theta−1;
    (k+1)(4theta−1)/(2k+3), for a fixed k≥1 with theta>k/(2k+1).

Then, uniformly over all actual choices, including adaptive choices of the interval and assignment,

    sum_{i<J} |p_(i+1)−p_i|/F_*^sigma ≥ J−o(L).             (3)

Consequently every adaptive single moving prime-coordinate corridor with halfwidth o(F_*^sigma) and total center variation o(L F_*^sigma) contains an owner on only o(L) rows. The same holds for a fixed finite collection of such corridors, and for any fixed number of intervals each of absolute width at most F_*^sigma, with arbitrary heights above the threshold F_*^theta. This is a genuinely cross-row spacing bound without any low-degree or additive structure imposed on the owner set. Large variation remains compatible with an arbitrary scattered cover.

## 2. Exact equations from the actual factorial recurrence

Scaling the earlier row by R turns the two actual values into

    F+Rs,   F+s.

Thus, in whichever order their primes occur in the prime coordinate, write

    p² q = F+c_0,     (p+h)² q' = F+c_1,
    {c_0,c_1}={Rs,s},  d=c_1−c_0=±(R−1),  u=(c_0+c_1)/2.

Both q,q' are positive integers: the cofactor from the earlier row is multiplied by R. If an odd prime lambda≤n divides R−1 and n!/g, both q,q' are units at lambda. Indeed R is a lambda-unit, and the normalized genuine factorial values are congruent to s modulo n!/g. This unit assertion is made only at such primes; the scaled cofactor need not be coprime to every prime in n!.

For a fixed lag, |c_i|,|d|=n^{O(a)}=F^{o(1)}, hence negligible compared with every positive power of F. Put b=q−q'. For factorial-scale p, b>0: if q'≥q then d=q'(p+h)^2−q p²≥2p, contrary to |d|=o(p). Define

    Z=2p+h,
    D=4h q'−2bp+bh.

The exact difference and average identities are

    D Z = b h²+4d,                                         (4)
    16h(F+u)=b Z(Z²−3h²)+D(Z²+h²).                         (5)

The first follows by expanding d=q'(2ph+h²)−b p². For the second, equivalently q'=(D+2bp−bh)/(4h) and q=q'+b; substitute into the sum of the two exact factorizations. These are exactly the identities in the cited same-row note, now with a genuine growing row-transfer shift.

## 3. Base gap, exact cube exception, and the special lag-one count

Suppose p≥F^theta, theta>1/4, and h≤eta(p^4/F)^(1/3). Since p²≤F+|c_0|≤2F, we have h=O(p^(2/3))=o(p). From

    b p² = q'(2ph+h²)−d,   q'≤2F/p²

it follows that b≤6 Fh/p³+|d|/p² for large n. By (4),

    |D| ≤ 3Fh³/p⁴ + |d|h²/(2p³)+2|d|/p
         ≤ 3 eta³+o(1).

Choose eta sufficiently small that the strict last bound is <1 for large n. Thus the integer D vanishes, and (4) gives b h²=−4d. Since b>0 this forces d<0 and b h²=4(R−1). Moreover D=0 gives h|2bp; as gcd(h,p)=gcd(p,p+h)=1 for distinct primes, h|2b. Therefore h³ divides 8(R−1). With

    kappa=(R−1)/h³>0

the denominator of kappa in lowest terms divides 8, and the exact cofactors are

    b=4 kappa h,
    q'=kappa(2p−h),  q=kappa(2p+3h).                       (6)

In particular kappa≥1/8 and kappa≤R−1. Since h=o(p), the identity F+c_1=kappa(2p−h)(p+h)^2 forces p³/F≍1/kappa, hence

    const/R ≤ p³/F ≤ const.                                (7)

This is a size restriction on the exception even without local goodness. It is impossible above a sufficiently large constant times the cube-root center, or below the cube-root center by a factor exceeding a constant times R^(1/3).

For locally good n, choose the odd lambda in the definition. Since the denominator of kappa divides 8, v_lambda(kappa)≥0. If v_lambda(kappa)>0, both q,q' in (6) are divisible by lambda, contradiction to the unit fact from Section 2. Thus v_lambda(R−1)=3v_lambda(h), contrary to v_lambda(R−1)=1. This proves the base gap.

For a=1, R−1=n. At every odd prime lambda dividing n, sufficiently large n have lambda|n!/g (the fixed finitely many primes dividing g are harmless), and both q,q' are units at lambda. The preceding argument shows every odd prime valuation of n is divisible by 3. Thus n is 2^j times an odd perfect cube, giving O(X^(1/3)) possibilities up to X. Higher-level exceptional powers are counted below. So in this case the base gap is true outside an explicit power-small set, without a Chebotarev density estimate.

## 4. Exact grid recurrence with the growing shift difference

For locally good n there is already the base gap from Section 3. Consider the upper-bound hypothesis contradicting (1), with a fixed k≥1 and epsilon>0. In this range p≥F^(k/(2k+1)+epsilon), so p≥F^(1/3+epsilon). The proposed h upper bound gives

    h/p ≤ const F^(-epsilon−1/(4k+6))=o(1),

using p²≤2F. The base gap gives h of positive factorial-scale height. Taylor expansion here is uniform with the true growing shifts:

    b=(2+o(1)) Fh/p³,
    D=(1+o(1)) Fh³/p⁴>0.

Indeed the shift contribution to b is O(R/p²)=o(Fh/p³), since R=F^{o(1)}, F≥p²/2 and h≥1. Also b h²≫|d| by the base gap (b≥1 and h factorial-scale), and (4) gives D~b h²/(2p).

Eliminate Z in (5) using (4). After multiplying by D³ and reducing modulo h, the right-hand side is 64bd³+16d²D². The left-hand side is an integer multiple of h (u may be half-integral, but 16h(F+u) is integral). Hence

    K=16d²(D²+4db)/h

is an integer. Let

    Y_0=h,  Y_1=D,  Y_2=K/(16d²),  C_i=4d b^(2i−1).

Use the exact linear recurrence

    Y_(i+1)=L_0 Y_i−b²Y_(i−1),   L_0=(Y_2+b²h)/D         (8)

starting from Y_0,Y_1 (the i=1 step indeed gives Y_2). Its determinant invariant gives

    Y_(i−1)Y_(i+1)=Y_i²+C_i      (i≥1).                    (9)

To see this directly, Y_(i−1)Y_(i+1)−Y_i² is multiplied by b² at each step of (8), and the initial value is hY_2−D²=4db.

Importantly the rational lattice grid remains sufficiently coarse even for our growing d. Put m_0=16d². The identities give

    h(K+m_0 b²h)=m_0 D(D+bZ),  gcd(h,D)|4d.

Indeed the first identity is hK+m_0 b²h²=m_0(D²+4db+b²h²), and (4) identifies the last two terms as bDZ. The gcd assertion follows also from (4). The denominator of (K+m_0 b²h)/D divides both D (integral numerator) and h (the displayed identity); it therefore divides 4|d|. Thus the denominator of L_0 divides M_0=64|d|³. Because Y_0,Y_1 are integers, (8) implies

    Y_i ∈ M_0^(-(i−1)) Z    (i≥1).

For any fixed stage i this lattice spacing is F^{-o(1)} since |d|=F^{o(1)}. This is the required replacement for the fixed grid in the same-row result.

Suppose no earlier zero has occurred. Inductively the positive nonzero terms satisfy Y_i≍D^i/h^(i−1), with constants permitted to depend on the fixed k. The next correction in (9) is

    |C_i/Y_(i−1)| ≪ |d| F^i/p^(2i+1)
      ≤ F^{-(2i+1)epsilon+o(1)}  (1≤i≤k),

since i/(2i+1)≤k/(2k+1). The estimate follows by substituting b≍Fh/p³ and Y_(i−1)≍D^(i−1)/h^(i−2) with D≍Fh³/p⁴ (for i=1 use Y_0=h). Thus it is smaller than half the next lattice spacing. The positive main term Y_i²/Y_(i−1) implies a nonzero next grid value is positive; its main term differs from it by less than half a grid step and is consequently comparable to it. This proves the induction and the indicated sizes as long as the terms are nonzero.

At the final step i=k the positive main term is

    ≍ D^(k+1)/h^k ≍ F^(k+1)h^(2k+3)/p^(4k+4)
      ≤ F^{-(2k+3)epsilon+o(1)}.

This, together with the correction estimate, is smaller than the next grid spacing. Hence a zero occurs by Y_(k+1).

## 5. A terminal equation and a uniform local arithmetic contradiction

Suppose the first zero is Y_(j+1), 1≤j≤k. By (9), Y_j²=−4d b^(2j−1), so d<0 and W=Y_j/b^(j−1) is positive rational with W²=−4db. Normalize

    x_i=Y_i/(W b^(i−1)) (i≥0),  x_(−1)=bZ/W.

Then x_j=1 and x_(i−1)x_(i+1)=x_i²−1, also at i=0 by (4). Let U=x_(j−1) and define monic integer polynomials S_0=1, S_1=U, S_(v+1)=U S_v−S_(v−1). Their elementary identity S_(v−1)S_(v+1)=S_v²−1 follows by induction. The backward recurrence (all intervening x_i positive) gives x_0=S_j(U), x_(−1)=S_(j+1)(U), x_1=S_(j−1)(U).

Put G=S_(j+1)(U), V=S_j(U). Then h=(W/b)V, Z=(W/b)G and D=W(UV−G). Substitution into (5) and division by the nonzero W V/b gives

    4(F+u) = −d [U(G²+V²)−4GV].                          (10)

The bracket is a monic integer polynomial in U of degree 2j+3 (indeed the usual Dickson polynomial, but monicity is all we need). This also proves the cited terminal identity directly without evaluating its field discriminant or presupposing a fixed shift difference.

At the odd lambda of a locally good n, v_lambda(d)=1 while lambda divides F and R≡1 mod lambda. Hence the left of (10) is 4F+2s(R+1)≡4s mod lambda, a unit. If rational U is lambda-integral, the right side has valuation at least 1. If v_lambda(U)=−a_0<0, monicity and integral coefficients make the leading term uniquely smallest in valuation: the bracket has valuation −(2j+3)a_0. The right side then has valuation 1−(2j+3)a_0, not zero. Both contradict the unit left side. This rules out all terminal stages and proves (1).

At lag one, the same valuation comparison for every odd lambda dividing n shows that any terminal equation (10) forces v_lambda(n) to be a multiple of 2j+3, including the case where U is not lambda-integral. Thus n is 2^a times an odd perfect (2j+3)-rd power. The base cube case and the finitely many terminal degrees through 2k+3 together give O_k(X^(1/3)) exceptional n≤X.

## 6. The direct cofactor-drop gap

For clarity this bound requires neither local goodness nor the specialized recurrence. Use actual unscaled normalized cofactors Y_n=p_n² v_n, Y_m=p_m² v_m. The genuine relation gives

    (R v_n−v_m)p_n²
        =(p_m²−p_n²)v_m+s(R−1).

For equal owners p_n=p_m, the original relation forces p_n²|R−1; factorial-scale primes and fixed lag exclude this. For distinct owners and R−1<p_n, the right side cannot vanish because |p_m²−p_n²|≥p_n and v_m≥1. Thus

    |p_m²−p_n²|v_m ≥ p_n²−(R−1).

If the owner ratio is within a factor two, then |p_m²−p_n²|≤3p_n h and v_m≤2F/p_m²≤8F/p_n², giving h≫p_n³/F≫p³/F. If the ratio is larger than two, h≥p, and p²≤2F gives this bound as well. This proves (2). The reverse scaled identity similarly gives |p_m²−p_n²|R v_n ≥ p_m²−(R−1). The direct argument extends to every fixed depth e>=2 with gap ≫p^(e+1)/F when R−1<p_n^(e−1), using the same difference-of-powers estimate.

## 7. Uniform density-one local goodness

For each fixed a≥1 let P_a(T)=prod_{i=1}^a(T+i)−1. This is irreducible over Q. Indeed a proper monic integral factor of degree b≤a/2 would have values ±1 at all the a distinct integers −1,...,−a. Its square minus one, of degree 2b, would vanish at all these points. If 2b<a this is impossible. If 2b=a, the square minus one equals the monic product prod(T+i), so the factor divides P_a and also divides 2 as a polynomial, again impossible. The degree-one case is immediate.

By the Chebotarev density theorem, primes splitting completely in the fixed splitting field of P_a have positive density; outside finitely many discriminant primes the roots are simple. The reciprocal sum of these primes diverges (partial summation of their positive asymptotic prime density). Discard 2 and primes dividing g. At such an odd prime lambda, every simple root mod lambda has exactly one root lift mod lambda²; its other lambda−1 lifts give v_lambda(P_a(n))=1. Thus at least (lambda−1)/lambda²≥1/(2lambda) of residue classes mod lambda² make n locally good for that lag once n is larger than the fixed lambda.

Use a finite list of these primes. The proportion avoiding all valuation-one classes is at most prod_lambda(1−1/(2lambda)), by CRT, and can be made arbitrarily small by enlarging the finite list. The exceptional residue classes have a fixed period (product of lambda²), so the number in any interval of L consecutive integers is at most (that proportion)L+fixed period. For any fixed H, take a finite list for each 1≤a≤H to make the union exceptional proportion arbitrarily small. All the chosen primes are eventually below n and divide n!/g, while the fixed sum of periods is O(1) in L. This gives uniform density-one local goodness throughout every row interval of length L tending to infinity, even when A and the interval are chosen adaptively. No uniform growing degree Chebotarev result is required. One can alternatively truncate the fixed splitting-prime lists at (log L)^(1/2); their periods are L^{o(1)}, so the positive-density reciprocal-prime estimate also gives a log-logarithmic power decay of the exceptional proportions for each fixed H.

## 8. Derivation of the variation theorem

Fix an admissible sigma as in Section 1. Select a fixed proof route giving sigma with strict margin; in the hierarchy choose epsilon>0 small enough that theta>k/(2k+1)+epsilon and sigma < (k+1)(4theta−1)/(2k+3)−epsilon. For every fixed lag a, the corresponding estimate gives

    |p_m−p_n| ≥ F_*^sigma

for sufficiently large A whenever both owners exceed F_*^theta and n is locally good for that lag (local goodness unnecessary for the direct route). Indeed F=m!/g≤F_*, and the relevant bound p^alpha/F^beta is at least F_*^(alpha theta−beta); the F^(-epsilon) slack is at least F_*^(-epsilon). Fixed constants are absorbed by the strict exponent margin. Equal primes are impossible.

Consider the selected ordered rows. At most (L−1)/H consecutive selected gaps exceed any fixed H>0, because the sum of their disjoint physical lengths is at most L−1. Among the remaining gaps, at most o(L) have earlier endpoint not locally good for every lag up to H, by Section 7; each earlier endpoint is charged only once. Thus for every fixed H,

    V/F_*^sigma ≥ J−1−(L−1)/H−o_H(L).

Taking the uniform limsup of the normalized possible deficit, and then H→∞, proves (3). This argument needs no assumption that every row has an owner, and permits any J, even small J; it is most useful at a positive selection density J/L.

For a moving corridor with real center f(n), halfwidth w and sum W of absolute center increments, every chosen assignment has V≤W+2w(J−1). If W=o(L F_*^sigma), w=o(F_*^sigma), comparison with (3) proves J=o(L). For a fixed finite collection, assign each covered row to one corridor and sum the individual o(L) bounds. For an interval of width ≤F_*^sigma, choose a slightly larger exponent sigma' still below the strict admissible bound; its halfwidth is then o(F_*^sigma') and its center variation is zero. This also proves the stated fixed finite interval result.

The estimates do not limit arbitrary high-center variation or an unrestricted number of independently scattered intervals. In particular they cannot exclude a singleton at each row with globally widely spread prime coordinates; neither fixed-shift case of Erdős #1102 P follows. No novelty priority or external human verification is claimed.

## 9. Pointwise packing throughout a short block above the cube root, and actual growing-lag transfer

A useful genuinely uniform part of the argument does not need local goodness. Take T=A+L−1, L=o(A), F_*=T!/g, and fix theta>1/3. For every threshold P≥F_*^theta, consider ALL actual prime-square owners p≥P on every row in [A,T]. If no such owner exists the conclusions are vacuous. For all sufficiently large A the owner primes are distinct across the block (including any possible contacts at the same row), and every two of them, with smaller prime p, have spacing

    |p'−p| ≫ max{ (p^4/F_*)^(1/3),  p³/F_* }.              (11)

The implied constant is fixed, independent of the interval placement and width. In particular, every adaptive prime-coordinate interval of absolute width W contains at most

    1+O(W / max{ (P^4/F_*)^(1/3), P³/F_* })

of these genuine owner rows, and the total number in the block is

    O(min{F_*^(1/3)P^(-1/3), F_*/P²}).                   (12)

Proof: for distinct physical rows n<m in the block, write F=m!/g and R=m!/n! as before. Uniformly log R≤(L−1)log T=o(log F), so R=F^{o(1)} even though the lag is not fixed; also p≥F_*^theta≥F^theta. The base derivation in Section 3 used only the growing-shift bounds |d|,|c_i|=F^{o(1)} and p of positive factorial-scale height. Its cube exception (7) would force p³/F=O(1), contrary to theta>1/3. Hence the base gap holds pointwise for any pair in the block. The direct recurrence bound in Section 6 also needs only R−1<p_n and distinct primes, valid uniformly here. Combining the two and F≤F_* proves (11). A shared prime at two rows would have p²|R−1, again impossible. Distinct primes at a single row would have product p²p'^2≥P^4>2F_* for large A, larger than Y_n; hence each row has at most one of the stated high owners.

The interval count follows by ordering its primes and using the common lower spacing in (11). To obtain (12) without a number-of-bands error, put delta(x)=c_1 max{(x^4/F_*)^(1/3),x³/F_*}, with c_1 a sufficiently small positive absolute constant. By (11), the intervals [p,p+delta(p)] for all actual high primes sorted in increasing order are disjoint except possibly endpoints. Also p²≤2F_* whenever p is an actual owner, so delta(p)≤p/2 for small c_1. For t in this interval, delta(t)≤8 delta(p), by the positive-power formulas. Each such interval therefore contributes at least 1/8 to the integral of 1/delta(t) from P to infinity. Integrating the two separate inverse-power majorants gives (12).

More generally, the pointwise locally good spacing estimates of Sections 3–6 extend to any growing actual lag a=o(n) with the stated valuation-one local prime: the same argument has log R=o(log F), the shift difference remains F^{o(1)}, and every fixed-level grid and correction estimate is unchanged. This is not a density-one assertion for an arbitrary growing-lag selection; the uniform density proof in Section 7 was for fixed finite lag menus. The total number bound (12) is generally far too large to exclude a dense row cover in the intermediate owner-height range.
