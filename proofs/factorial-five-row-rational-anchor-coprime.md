# Five consecutive shifted factorials with disjoint actual exterior supports

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Uses the previously attributed smooth quadratic input (Teräväinen Proposition 2.10) plus a rational-anchor factorization specific to five consecutive rows. This is a structural actual-owner statement, not exclusion of isolated owners.

Fix any nonnegative offset a and fixed congruence n=b0 mod M. There is a set of starts of positive lower natural density within the progression such that the five genuine shifted-factorial values
    (n+a+i)! + k d_i,   i=0,...,4,
have pairwise disjoint prime supports above n, simultaneously for every integer k with 0<|k|<=n. The fixed integer menu is
    (d_0,d_1,d_2,d_3,d_4) = (28561, −46137, 28392, 10920, 15120).
The set of starts depends only on a and the progression, not on k. The same argument permits any nonzero n-smooth k for which all values are nonzero; bounded k ensures eventual positivity. The statement is full ordinary prime-support disjointness and so applies at every actual square-owner depth.

## Rational-anchor factorization

Set s=13, lambda=−a−34/13, and
    d_i = s^(4−i) product_{j=1}^i (13j−34).
These give the displayed nonzero integers. For 0<=i<j<=4, write b=a+i, h=j−i and P_h(T)=product_{l=1}^h(T+l). Then
    d_j/d_i = P_h(lambda+b).
The actual transfer marker polynomial is
    M_ij(n)=d_i P_h(n+b)−d_j
            =d_i[P_h(n+b)−P_h(lambda+b)].
All marker polynomials are nonzero. Every one has the common rational root n=lambda, hence the corresponding primitive linear factor 13n+13a+34 over Z.

For gap one, the divided difference is constant. For gap two the difference of the two quadratic values factors completely into two rational linear factors, since the common rational root leaves a degree-one quotient.

For gap three, there are exactly two pairs (b=a or b=a+1). Put x=n+b+2, y=lambda+b+2. Since P_3(n+b)=x³−x, the difference is
    (x−y)(x²+xy+y²−1).
For b=a we have y=−8/13, and the quotient discriminant 4−3y²=484/169=(22/13)² is a rational square. The two quotient roots in x are 15/13 and −7/13. Thus this marker splits completely into rational linear factors. For b=a+1, y=5/13 and the quotient discriminant is 601/169, not a rational square since 24²<601<25². This marker has a single irreducible rational quadratic quotient in addition to its linear factor. Its quotient may explicitly be written in x as
    169x²+65x−144.
Here x=n+a+3. The leading coefficient is positive.

For gap four (only b=a), put x=n+a+5/2, y=lambda+a+5/2=−3/26. The centered product is x⁴−(5/2)x²+9/16. Its difference from the anchor product factors as
    (x²−y²)(x²+y²−5/2).
The first two roots are ±3/26; the remaining two are ±41/26 because 5/2−y²=(41/26)². Hence all four roots are rational and the marker splits completely.

Consequently every marker factors over Q into linear factors, except for the single irreducible quadratic Q(n)=169(n+a+3)²+65(n+a+3)−144 appearing in the second gap-three marker. By Gauss's lemma we may take primitive integral linear factors and this primitive integral quadratic, with a fixed nonzero integer multiplier in each original marker (gcd of the quadratic coefficients is one); repetitions are immaterial.

## Actual support proof

Enumerate the finitely many distinct nonconstant primitive integral linear factors occurring in all ten markers. For every one choose a distinct auxiliary prime q coprime to M and greater than twice the absolute value of its (nonzero) leading coefficient. Force that linear factor to vanish mod its assigned q by augmenting the AP via the Chinese remainder theorem. Their leading coefficients are fixed integers and invertible mod q. The resulting AP is nonempty, of fixed modulus M'.

On this AP for all sufficiently large n, each such factor is nonzero, divisible by its assigned q, and its quotient by q has absolute value <n. Thus every factor is n-smooth in absolute value. The fixed nonzero integer multipliers of the markers are also n-smooth for large n.

Apply Property S to the displayed positive-leading quadratic Q(n), using Joni Teräväinen, *On the Liouville function at polynomial arguments*, Proposition 2.10, https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-teravainen-FINAL.pdf (Definition 2.8 and Proposition 2.10 on p.5, proof pp.27–28). This theorem gives positive lower density of n-smooth values in every fixed AP; in the augmented progression the lower density in all positive integers is at least eta(Q)/M'>0. Therefore all ten markers are n-smooth simultaneously on that set. No assertion that unrelated quadratics are simultaneously smooth is used.

Suppose p>n divides two shifted factorials in this five-row pattern. For large n, no such p divides any fixed d_i or any k with 0<|k|<=n (more generally n-smooth k). If p were <= the later row index, its factorial would vanish mod p but its shift k d_j would be a p-unit, impossible. Thus p exceeds the later row and both factorials are p-units. Multiplying the earlier congruence by P_h(n+b) and subtracting the later one shows p|k M_ij(n), whence p|M_ij(n). Contradiction since the marker is n-smooth. This proves the simultaneous support disjointness.

For any fixed k, large n permits normalization of each raw value by the absolute value of its fixed nonzero shift k d_i. The normalized integers are positive and prime to all p<=n, by factorial divisibility, so they are exactly pairwise coprime on the same set. Any square removals preserve that exact coprimality. The same full normalized conclusion holds for |k|<=n^theta with any fixed theta<1 for large n by the strict small-prime valuation margin. This does not force any value or normalized cofactor to be squarefree; independent isolated owners remain possible.

## Four consecutive colors: rational anchors and alternating signs

The same rational-anchor method for a block of four rows is universal in its anchor: choose any rational lambda=r/s (s>0, gcd(r,s)=1) distinct from −(a+1),−(a+2),−(a+3). Take integer d_i=s^(3−i) product_{j=1}^i(r+s(a+j)), i=0,...,3. All markers d_i P_h(n+a+i)−d_j have the common rational root lambda. For h<=2 they split into rational linear factors and for the sole gap h=3 the residual quotient is quadratic. Thus CRT and Property S on that sole positive-leading quadratic (multiply by sign if needed) give complete simultaneous exterior-support disjointness of four physical labels with shifts k d_i on positive lower density in every fixed AP, for all nonzero |k|<=n. The same proof covers even a reducible quadratic, using its smoothness trivially by CRT or directly via Property S.

For the canonical four colors b=a,...,a+3, an alternating-sign variant of the previous same-sign theorem also holds. Let F_b=(n+b)!/b!+(−1)^b c for |c|<=n, c nonzero. The marker required at a common p>n is
    product_{j=b+1}^{b'}(n+j)−(−1)^(b'−b) product_{j=b+1}^{b'}j.
For gap one this is n+2(b+1); for gap two it is n(n+2b+3); and for the unique gap three (set u=a+2, x=n+u, y=u) it is
    (x³−x)+(y³−y)=(n+2u)(n²+u n+u²−1).
Again all linear factors are n-smooth on an augmented AP by CRT and Property S applies to the one displayed quadratic. The same actual common-prime proof gives complete simultaneous exterior disjointness, and fixed-c normalized coprimality after division by |c|. All statements concern structural constraints on actual physical rows, not a proof of arbitrary singleton avoidance.


## All-positive coefficient variant

The same five-row actual exterior-support theorem holds with all five shift coefficients positive, specifically
    (d_0,d_1,d_2,d_3,d_4)=(1874161,151959,164280,341880,1053360).
For each fixed a>=0 and AP, on a positive-lower-density set of starts in that progression, the five values (n+a+i)!+k d_i, i=0,...,4, have pairwise disjoint entire prime supports above n, simultaneously for all 1<=k<=n (indeed for every nonzero n-smooth k with nonzero values). In particular every actual square owner of one row is private within the whole five-row pattern, though existence of independent owners remains unrestricted.

To verify, choose lambda=−a−34/37 and d_i=37^(4−i) product_{j=1}^i(37j−34). The numerator list is 3,40,77,114, all positive. As in the companion, every transfer marker equals d_i[P_h(n+b)−P_h(lambda+b)] where b=a+i and h=j−i. Gap one and two split over Q because they have the rational root lambda.

For gap three write x=n+b+2, y=lambda+b+2, giving (x−y)(x²+xy+y²−1). The first pair b=a has y=40/37 and 4−3y²=(26/37)², so its quotient roots are −7/37 and −33/37. The second b=a+1 has y=77/37 and 4−3y²=−12311/1369<0. Thus the unique irreducible quadratic factor is
    Q(n)=1369(n+a+3)²+2849(n+a+3)+4560.
For gap four write x=n+a+5/2, y=lambda+a+5/2=117/74. The difference is (x²−y²)(x²+y²−5/2), and 5/2−y²=1/74² because 10*37²−117²=1. Hence all four roots ±117/74 and ±1/74 are rational.

Consequently once again all ten transfer markers consist of primitive integral linear factors and exactly one irreducible positive-leading quadratic (up to fixed integer multipliers). The companion's CRT construction forces every linear factor to be n-smooth on one augmented AP; Teräväinen Proposition 2.10 supplies positive lower density of n-smooth Q(n) in that progression. Every shared p>n at two actual labels would be a p-unit against k and d_i and exceed both row indices, then divide the corresponding n-smooth marker, a contradiction. Fixed-k normalized values are exactly pairwise coprime, even after arbitrary square removals, as in the companion. This is a positive fixed-shift coefficient pattern, not five equal shifts, and proves no individual squarefreeness.
