# Actual ordinary first-hit reciprocal inverse corridors exclude prime roots of a quadratic
*AI-assisted research note, independently checked by another AI pass. These are partial owner restrictions, not a proof of Erdős #1102.*


1 January 2027. A qualitatively different direct joint-phase restriction, using prime-modulus root equidistribution rather than old-divisor inheritance or one-row rank inventories. For prime exponent r~X and any actual bilateral ordinary squareowner p²|2^r+3, form its unique reciprocal inverse phase m modulo the square period. On density-one prime rows, no such owner can have bounded order coindex, bounded reciprocal winding quotient, and p≤C X simultaneously. No primality or roughness assumption on m. Fully unconditional via classical Duke–Friedlander–Iwaniec/Tóth. This excludes actual early reciprocal first-hit corridors, not all isolated owners.

## 1. Fixed quadratic prime-root avoidance lemma

Let P(T)∈Z[T] be a fixed degree-two polynomial with nonzero constant term and no positive prime integer root. For any fixed C>0, among prime moduli r∈(X,2X] the set for which there is a prime p≤C X with P(p)≡0 mod r has relative density zero. This also holds relative to any fixed reduced AP of r containing infinitely many primes.

If P irreducible, fix an integer L>2C, to be chosen arbitrarily large after the limit in X. For p>L prime write p=a+L t with 0≤a<L, gcd(a,L)=1 and 0≤t≤CX/L. For each fixed a, the transformed polynomial P_a(T)=P(a+L T) remains irreducible quadratic (divide fixed content if needed; finitely many exceptional r irrelevant). We therefore require t one of its roots modulo r, with 0≤t/r≤C/L (<1). The theorem of Duke–Friedlander–Iwaniec (negative discriminant) and Tóth (positive nonsquare discriminant) says these root fractions at prime moduli are uniformly distributed. See Duke–Friedlander–Iwaniec, Annals of Mathematics 141 (1995), pp. 423–441, https://annals.math.princeton.edu/1995/141-2/p08 ; Á. Tóth, Roots of quadratic congruences, IMRN 2000 (14), pp.719–739, https://doi.org/10.1155/S1073792800000404 . Precise statement including arbitrary fixed AP of prime moduli appears in Tóth's own dissertation Theorem 6.1.3, pp.94–96, https://real-d.mtak.hu/1120/7/dc_1553_18_doktori_mu.pdf#page=97 (verified primary text); combined theorem also in Iwaniec's lecture notes p.20, https://www.ias.edu/sites/default/files/video/ams/2001/Automorphic%20Forms/AutomorphicForms-Spectral_Theory_of_Automorphic_Forms_and_Analytic_Number_Theory-Iwaniec.pdf .

For each a, by equidistribution the root count with t/r∈[0,C/L] in r∈(X,2X] is at most (2C/L+o(1)) times the number of allowed prime r (at most two roots per r). To justify subtracting two ranges in an AP, the total root count has a fixed asymptotic constant times X/log X by quadratic reciprocity and PNT-AP; if the AP has no roots the count is zero outside finitely many. Equidistribution then gives interval count in the dyadic window. The upper bound 2 is uniform in a,L. Finite p≤L cannot cause infinitely many r because P(p) nonzero. Sum over all φ(L) reduced a. Relative limsup ≤2C φ(L)/L. Choose L product of sufficiently many fixed small primes to make ratio arbitrarily small; the equidistribution is only used for fixed transformed polynomials before X→∞. This proves density zero. No uniform equidistribution or simultaneous large-modulus sieve needed.

If P reducible over Q (including repeated linear factor), clear denominators into a fixed product of integral linear factors A T+B with A,B nonzero. At every sufficiently large prime r dividing P(p), r divides one such factor A p+B. Then A p+B=j r for an integer j with |j| bounded by a constant depending on P,C. The case j=0 would make p a fixed positive integer root, excluded (for p prime). For fixed j≠0, primality of both p and r has relative density zero by the following finite congruence sieve: choose L product of arbitrarily many odd primes ℓ avoiding A B j and any fixed AP modulus for r. For each ℓ, large prime r nonzero modulo ℓ, and prime p=(j r−B)/A nonzero modulo ℓ except finitely many p=ℓ (each gives only finitely many r for fixed j). Exclude the one nonzero r residue B/j modulo each ℓ. PNT-AP gives relative limsup at most ∏_{ℓ|L}(1−1/(ℓ−1)), tending to zero. Finite union over linear factors and j proves lemma. It covers both signs of discriminant and Δ=0.

## 2. Apply to genuine reciprocal inverse phase

Let r>5 be prime, actual p²|2^r+3, p>3 and p ordinary to2. Write d=ord_p(2), D=ord_{p²}(2)=d p. Suppose bilateral gcd(r,d)=1, which is automatic at large r if p≤C r: otherwise r|d, so f=ord_p(−3)=d/r<C, forcing p into finitely many divisors of fixed Φ_f(−3), incompatible with r|d growing. Also p≠r because 2^r+3≡5 modr. Thus gcd(r,D)=1. Define m∈{1,...,D−1} uniquely by r m≡1 mod D. Since −3≡2^r modulo p²,
    (-3)^m≡2 mod p²,
and ord_{p²}(−3)=D, so m is the actual first positive reciprocal square contact of the fixed reciprocal sequence (-3)^m−2. This is not an artificial inverse phase. The original high-p first positive contact corresponds to actual r<D; the arithmetic below also works if its first-hit status not stipulated.

Put h=(p−1)/d a positive integer (ordinary tame coindex), and k=(r m−1)/D a positive integer (reciprocal winding quotient; r>1 implies r m−1≥1, divisible D). Exact relation:
    h r m = k p(p−1)+h.
In particular r divides fixed quadratic P_{h,k}(p)=k p²−k p+h. For each fixed h,k≥1, P has nonzero constant h and is strictly positive at every positive integer p (h>0), satisfying §1. For any fixed C,H,K, density-zero prime r∈(X,2X] have ANY actual ordinary squareowner with p≤C X, h≤H, k≤K. Finite union over h,k. The same relative statement holds in any fixed reduced AP of r.

In particular fix constants c,C,H,B>0. On density-one prime rows, every actual ordinary squareowner with c r≤p≤C r and d≥(p−1)/H has reciprocal first positive phase m>B r. Indeed if m≤B r, k=(r m−1)h/[p(p−1)] is bounded in terms of c,H,B. Thus m/r→∞ in the density-one sense for this linear-height, bounded-coindex ordinary first-hit sector, with no primality/roughness restriction on the reciprocal exponent m.

One can allow h,k and p/r bounds to increase arbitrarily slowly along some diagonal (not explicit) using the finite-parameter density-zero theorem. No uniform effective rate claimed.

## 3. Scope

This is a restriction on actual first-hit prime-square owners via their actual reciprocal row, not a generic polynomial quotient model. It eliminates simultaneous early reciprocal inverse contacts in the bounded-coindex linear ordinary corridor; reciprocal m may still be of order D~r², coindex may grow, owner p may be much larger, and native/common-W owners are outside this argument. It does NOT establish squarefree infinitely many original rows, nor exclude isolated first hits generally.


## All-height actual reciprocal winding obstruction from negative discriminants

1 January 2027. An exact prime-AP exclusion for actual bilateral ordinary squareowners of fixed +3, valid at arbitrarily large prime height. Unlike the quadratic prime-root equidistribution corridor (Section 1), this argument imposes no relation p=O(r). It eliminates every early positive reciprocal winding whose reduced discriminant has a prescribed smooth factor bank, and extends through higher even depths via simultaneous complex-conjugation Frobenius. No generic first-hit closure.

## 1. Actual reciprocal winding and its discriminant

Let r>5 prime and actual p²|2^r+3, p>3. Put d=ord_p(2), D=ord_{p²}(2). Suppose ordinary D=d p and bilateral gcd(r,d)=1. Also p≠r since 2^r+3≡5 modr. Thus gcd(r,D)=1. Let m∈{1,...,D−1} be the reciprocal inverse of r mod D. It is the actual first positive square contact of (-3)^m−2 since −3≡2^r modp² and ord_{p²}(−3)=D. Write h=(p−1)/d, k=(r m−1)/D≥1. REDUCE k/h=a/b with positive coprime integers a,b. Exact integer identity
    b(r m−1) = a p(p−1),
so
    r | a p²−a p+b.                                           (1)
No bound on p, h, k, m is assumed. The discriminant Δ=a(a−4b). If r|a, (1) impossible since gcd(a,b)=1. Otherwise (1) requires Δ to be a quadratic residue or zero modr, by completing the square (2a p−a)²≡Δ modr.

## 2. Smooth negative discriminant palettes at all owner heights

For Y≥5, put
    M_Y = lcm(8, ∏_{odd prime ℓ≤Y} ℓ,
                  ord_{q²}(2) for odd primes q≤Y).
Take prime r≡−1 mod M_Y. Such r is >Y for sufficiently large Y. By elementary quadratic reciprocity EVERY positive Y-smooth integer is a quadratic residue modulo r: for odd ℓ≤Y, r≡−1 mod ℓ and r≡3 mod4 give (ℓ/r)=(−1/ℓ)·(−1)^(ℓ−1)/2=1; also r≡−1 mod8 gives (2/r)=1. Since (−1/r)=−1, every NEGATIVE Y-smooth integer is a quadratic nonresidue. Here Y-smooth means all prime factors of the absolute value ≤Y, including integer 1 with no factors.

Consequently for EVERY actual bilateral ordinary squareowner p of the selected row, at ANY prime height, if its reduced reciprocal winding ratio λ=a/b lies in (0,4), then at least one of a, 4b−a has a prime factor >Y. Otherwise Δ=−a(4b−a) is a negative Y-smooth integer, nonzero modulo r, contradicting (1). In particular the entire rational menu 0<a<4b, b≤Y/4 is excluded (then a,4b−a≤Y). This is stronger than merely a bound on h,k: reduction is intrinsic; h,k individually may be arbitrarily large with common gcd.

At the same time these selected rows have NO squareowner p≤Y: r≡−1 modulo each D(q) yields 2^r+3≡7·2^(-1) modq², which is never zero. The prime2 cannot divide the values. Thus actual rows avoid small squareowners AND every negative-discriminant smooth early reciprocal winding, including high p beyond any polynomial cutoff.

## 3. Growing logarithmic palette unconditionally

For each Y choose least prime r in the above AP. The lcm of ord_{q²}(2) divides lcm(1,...,floor Y)^2 because each order divides q(q−1). Hence log M_Y=O(Y), and also ≫Y from its prime factors. Linnik's theorem (absolute exponent, no precise constant needed) gives r≪M_Y^L for an absolute L; r≥M_Y−1 because r≡−1 mod M_Y and r positive. Thus r→∞ and log r≍Y. This produces infinitely many actual prime rows with no squareowner p≤c log r and no bilateral ordinary reciprocal λ∈(0,4) whose negative discriminant is c log r-smooth. In particular all reduced λ∈(0,4) with denominator ≤c' log r are excluded, entirely uniformly in p. One can also fix Y to get a positive relative-density AP of prime rows and combine with any other relative-density-one result within that AP.

For source of standard Linnik bound see the theorem's exact statement in J. Li, K. Pratt and G. Shakan, A lower bound for the least prime in an arithmetic progression, introductory attribution to Linnik and P(k)≪k^L, https://jligit.github.io/paper/PrimesAps.pdf . No reliance on a nonstandard conjectural exponent.

## 4. Higher even-depth analogue by complex conjugation, finite menus

Suppose actual p^e|2^r+3 with e≥2 EVEN and ordinary p (d p square order). By elementary order lifting ord_{p^e}(2)=D_e=d p^(e−1). Under bilateral gcd(r,d)=1 and p≠r define unique reciprocal inverse m_e mod D_e, actual first positive p^e contact of (-3)^m−2. Let h=(p−1)/d, k_e=(r m_e−1)/D_e≥1 and reduce k_e/h=a/b. Then
    b(r m_e−1)=a p^(e−1)(p−1),
so r divides P_{e,a,b}(p)=a T^e−a T^(e−1)+b evaluated at p.
For e even and positive a,b, P is positive at x≤0 and x≥1. For 0<x<1 its minimum is b−a (e−1)^(e−1)/e^e. Thus whenever
    0<a/b < e^e/(e−1)^(e−1),
P has no real roots. It is separable: derivative roots only 0 and (e−1)/e, neither a root under strict bound.

For ANY fixed finite menu of triples (even e,a,b) satisfying this inequality, take the compositum of all splitting fields. Complex conjugation is one global automorphism with no fixed root in any P. By the Frobenius cycle-factor correspondence and Chebotarev's density theorem for this automorphism's conjugacy class, a positive density of primes r have NO root mod r in any polynomial of the menu (discard finitely many ramified and bad leading-coefficient primes). Therefore no actual ordinary bilateral owner at any prime height can have reciprocal e-depth winding ratio in that finite menu on these r. This generalizes the quadratic simultaneous palette result; no irreducibility hypothesis is necessary. See e.g. H. W. Lenstra, The Chebotarev Density Theorem, Theorem3.1 and Frobenius factorization correspondence p.3, https://websites.math.leidenuniv.nl/algebra/Lenstra-Chebotarev.pdf#page=3 .

One may additionally impose the same small-owner elimination r≡−1 mod M_Y for any FIXED Y, by adjoining cyclotomic field Q(ζ_{M_Y}) to the compositum: complex conjugation acts as −1 on roots of unity, so its Frobenius class has this AP restriction. It continues to be fixed-point-free on every root menu. No quantitative growing Chebotarev claim for higher e.

## 5. Exact scope

On the infinite logarithmic AP sequence, if eventual nonsquarefreeness of original +3 holds, each row must carry a growing-height native owner or an ordinary private owner (r|d), or an ordinary bilateral owner with λ≥4 or negative discriminant having some prime factor beyond c log r. For private r|d, elementary Φ_f(-3) budget implies p≥r f and f≫log r, so p≫r log r (but still possible). This is an actual structural obstruction on isolated first hits at UNRESTRICTED p height; it does not rule out large winding, nonsmooth discriminant, private or common-native owner branches. No fixed-shift squarefree-infinitude theorem.


## Actual private inverse winding obstruction for composite exponent banks

1 January 2027. Extends the prime-row all-height winding theorem (preceding result) to nontrivial private gcds on actual composite exponents. Every remaining quotient prime in a chosen inert AP can enforce the same high-height root obstruction. This covers ordinary private first hits as well as bilateral, except the fully private or p-dividing-exponent branch. No owner height cap.

## 1. Exact arbitrary private reciprocal equation

Let n≥1, actual p^e|2^n+3 with p>3 ordinary to2, e≥2. Write d=ord_p(2), D_e=d p^(e−1), h=(p−1)/d. Put g=gcd(d,n), f=d/g=ord_p(−3), u=n/g. Suppose p∤u and u>1. Then gcd(u,f p^(e−1))=1 by exact gcd definition. Let F=f p^(e−1), and m∈{1,...,F−1} the inverse u modF. Since −3≡(2^g)^u modp^e and ord_{p^e}(2^g)=F, we have
    (-3)^m≡2^g mod p^e,
and m is the actual first positive contact of the reciprocal moving-shift sequence (-3)^j−2^g at depth e. It is not an arbitrary modular denominator. Define k=(u m−1)/F with 1≤k<u. (u>1 ensures positivity.) Reduce λ=k/(h g)=a/b coprime positive integers. Then exact
    b(u m−1)=a p^(e−1)(p−1),
thus EVERY prime r dividing u divides P_{e,a,b}(p), where
    P_{e,a,b}(T)=a T^e−a T^(e−1)+b.
For e=2 and r odd, if r∤a this requires Δ=a(a−4b) quadratic residue or zero modr; if r|a then r∤b and impossible. This is identical detector as prime bilateral case but all coprime quotient factors participate simultaneously.

## 2. All-height AP detector on composite banks

Use M_Y from the preceding theorem (8, primorial≤Y, small square periods). Choose n a product of distinct odd primes all ≡−1 mod M_Y. Then n≡±1 modulo every small square period, so no owner p≤Y (anchors 5 or 7/2). For EVERY actual ordinary p-squareowner with p∤n and g≠n, u>1 and some prime r|u belongs to the same AP. Thus if its reduced private winding ratio λ=k/(h g)=a/b lies in (0,4), then at least one of a,4b−a has a prime factor >Y; smooth negative discriminant impossible at ANY p height. This holds for all private subset strata simultaneously, including gcd g=1, with no relation between p and n. The exception g=n has u=1 and k=0 and is not an inverse winding.

For fixed Y, choose polynomially unbalanced prime-factor product banks with all primes in this AP. Prior direct first-hit and dominant-factor theorem remains valid relative to this fixed AP (absolute o exceptions divided by fixed positive relative density), so every ordinary growing private squareowner on density-one rows is genuine first hit. The new detector restricts their actual reciprocal winding all the way to p near its maximal exponential height; it does not only screen inherited contacts.

For arbitrary dense smaller multiplier m0~X, dominant prime r~Z=X^A,A>2 in fixed AP, n=m0 r, the detector applies to every ordinary p owner whose g excludes r and p∤n. Prior nearly-dense global ordinary rank gap gives p>N^(2/3)/w on density-one rows outside low recurrence; hence p cannot divide m0 (p≫X). The possible equality p=r is also negligible: tame r|2^(m0 r)+3 implies r|2^m0+3 by FLT; summing logmass of 2^m0+3 over m0∼X gives O(X²/logZ) possible (m0,r) incidences, or even possible r, o(Z/logZ). Consequently all growing ordinary first hits in this smaller-g branch have p∤n on density-one rows. Their private inverse winding must avoid the complete smooth negative discriminant menu, at all p heights.

## 3. Fixed small multiplier, growing-coindex palette

Fix any finite smaller multiplier m0≥1 and h cap H. Choose Y≥4 H m0, and take arbitrarily large prime r≡−1 modM_Y. For any actual ordinary squareowner p of n=m0 r with r∤g, one has g|m0. Once p>m0 and p≠r (automatic for r>2^m0+3, since p=r implies r|2^m0+3), the inverse detector applies using r|u. If h≤H and k<4 h g, then a≤k<4H m0 and 4b−a≤4b≤4H m0, both Y-smooth. Thus this entire early winding is impossible. No bound on p. The surviving bounded-coindex ordinary smaller-g owners necessarily satisfy k≥4 h g, equivalently
    u m−1 ≥4 p(p−1).
This bound uses the actual reciprocal moving-shift contact m, not the same-shift old exponent. It generalizes the prime-row h-bounded m≥4p(p−1)/r inequality. If desired choose m0 itself growing and Y≥4 H m0 before finding r via Linnik: then r≥M_Y−1≫2^m0 when Y is a sufficiently large fixed multiple of m0, log r=O(Y), so smaller multiplier can grow on the logarithmic scale. No assertion that these n avoid all small squareowners unless m0 is in suitable residue classes too.

## 4. Higher even-depth menus

For any even e and fixed λ below e^e/(e−1)^(e−1), P_{e,a,b} has no real roots as in the preceding theorem. Select any fixed finite menu and prime r from complex-conjugation Frobenius Chebotarev class in compositum, optionally also r≡−1 mod fixed M_Y by adjoining cyclotomic field. Every composite actual n having such r in its reciprocal quotient u has the same all-prime-height exclusion, with no dependence on private g. For exponent products whose every prime factor lies in this Chebotarev class, all non-full private gcds satisfy the detector whenever p∤n.

## Scope

These are direct constraints on arbitrary private ordinary prime-square first hits through a true reciprocal shifted row, at UNRESTRICTED p height. They force large winding or nonsmooth discriminant; actual owners with g=n, p|n, common-native, or large/nonsmooth winding remain possible. No squarefree-infinitude theorem.
