# Fixed prime-degree solvable monodromy cofactors: power and Dickson classification, full Kummer/dihedral extraction

2 January 2027, 08:30 pass. Structured actual factorial-cofactor image theorem, companion to exact12847b nonsolvable prime-degree synthesis. Uses unconditional fixed-group Lemke Oliver–Smith, elementary prime-degree affine monodromy classification (classical Ritt result made explicit), fixed S-unit height packing, and previously verified higher-prime kernel cutoff only for the pure-zero power case. No unrestricted isolated squareowner exclusion.

## 1. Statement

Fix odd prime d>=5, fixed monic G∈Z[Y] degree d with SOLVABLE geometric monodromy of G(Y)-t over C(t), fixed c!=0 integer, fixed integer h>=2. For arbitrary actual erased Z^h|n!+c, Z>=1, cofactor (n!+c)/Z^h=G(y) with integer y, the following density bounds hold on X<=n<=2X (L=log X,L2=loglog X):

* For every such G, compatible physical rows are X^o(1) for log Z=o(L L2), and X^(C delta+o(1)) if log Z<=delta L L2 with sufficiently small fixed delta.
* The stronger height range log Z=o(L²/L2) gives X^o rows, and logZ<=delta L²/L2 gives X^(C' delta+o) rows for sufficiently small fixed delta, except potentially for one family: Dickson form shifted by a critical value, with ODD h. No Newton coprimality or restrictions on any constituent exponents of Z in these results.
* In particular the stronger range holds for ALL solvable fixed prime-degree polynomial profiles with every even h (actual prime-square owners or any compound square erasure).
* Separately, if one invokes the explicitly named checked effective rational abc factorial radical-deficit theorem used in the repository, any fixed G having a repeated root (whether solvable or nonsolvable) is impossible pointwise on all sufficiently large rows at logZ=o(n logn), including the exceptional odd-h case. This last observation is not used for the unconditional main statements.

Together with the nonsolvable exact12847b companion (h kills the zero-inertia order), this covers all fixed prime-degree polynomial profiles at polynomial and appropriate higher heights in the stated scopes. We do not claim an arbitrary cofactor has one of these profiles.

## 2. Classical prime-degree solvable polynomial classification, explicit argument

For prime degree, geometric polynomial monodromy Gamma is primitive and transitive. A solvable primitive finite permutation group has a nontrivial minimal abelian normal subgroup (choose minimal normal within the last nontrivial derived subgroup; it is elementary abelian). Its orbits are invariant blocks, so it is transitive. An abelian faithful transitive permutation group acts regularly: all stabilizers equal by abelianness and their intersection is the kernel. Thus here this subgroup is regular of prime order d, cyclic. Its normalizer is AGL(1,d) (identify roots with F_d, conjugation of translations is multiplication by a unit), so Gamma lies in that affine group.

Each finite branch permutation has index (number of points minus number of cycles) contributing to the total d−1 of finite polynomial ramification. A nontrivial translation has one d-cycle, index d−1, so if it occurs at a finite branch it exhausts the finite ramification: a unique finite critical value with totally ramified root, giving G(Y)=(Y+alpha)^d+gamma by monicity. Otherwise every finite branch is a nontranslation affine map, conjugate within affine group to multiplier of order k>=2, with one fixed point and remaining (d−1)/k cycles. Its index is (d−1)(1−1/k), at least (d−1)/2 but strictly less than d−1. Thus exactly two finite branches occur, both k=2, each with (d−1)/2 transpositions and one fixed point. This is the usual prime-degree solvable polynomial classification (Ritt, also restated in the primary research exposition Polynomials Invertible in k-Radicals, Arnold Math J. 2 (2016), https://armj.math.stonybrook.edu/html-articles/Files-2015-2024/15-36/).

For explicit normalization of the dihedral case, write the two finite critical values gamma±lambda (lambda!=0), and P(Y)=G(Y)−gamma. Then P²−lambda² has double zeros precisely at all d−1 simple critical points and two distinct simple zeros u,v. Consequently the degree-2 quotient identity is

    d²(P(Y)²−lambda²)=(Y−u)(Y−v) P'(Y)²,

by leading coefficients and equal zeros. Set x=Y−(u+v)/2, beta=(u−v)²/16!=0. The identity in x has right coefficient x²−4beta. Substitute x=w+beta/w and write Q(w)=P(w+beta/w+(u+v)/2). Then

    (w Q'(w))²=d²(Q(w)²−lambda²).

Differentiating and cancelling nonzero Laurent polynomial Q' gives w² Q''+w Q'=d²Q. Thus only Laurent exponents ±d occur, with leading coefficient1 and symmetry under w→beta/w, yielding Q(w)=w^d+(beta/w)^d and lambda²=4beta^d. Let D_d(x,beta) denote the monic Dickson polynomial defined by D_d(w+beta/w,beta)=w^d+(beta/w)^d. We have

    G(Y)=D_d(Y+alpha,beta)+gamma, beta!=0.

Here alpha=−(u+v)/2, beta=(u−v)²/16, gamma average of the two critical values are rational: the sets of two critical values and of the two simple preimages are Galois invariant, and their symmetric expressions rational. The pure power parameters alpha,gamma are rational as well (unique critical point and value). Thus we need only fixed rational coefficients, no arbitrary varying algebraic normalizations.

## 3. Power form G(Y)=(Y+alpha)^d+gamma

If gamma=0, the literal integer equation n!+c=Z^h(y+alpha)^d shows its canonical positive d-power-free radical ≤rad(Z) (rational root y+alpha must in fact be integral when its dth power is an integer). The named earlier uniform higher-prime-power kernel exponential sieve, repository proofs/factorial-odd-prime-power-kernel-radical-exponential-sieve.md, gives X^eta+o rows with radical ≤exp((eta/(2(d−1))) L²/L2) for any fixed positive eta, simultaneously fixed shifts. Thus the present stronger height conclusion follows directly, choosing eta small with delta or arbitrary eta in little-o case.

Suppose gamma=a/b nonzero, coprime fixed signed integer a, positive b. For actual Z put t0=c/Z^h−gamma (zero specializations finite). In K=Q(ζ_d), the polynomial (Y+alpha)^d−t0 has cyclic splitting field of degree d unless t0 is a dpower in K. The latter is equivalent to rational dpower by norm down to Q, since [K:Q]=d−1 coprime to d. For the nontrivial cyclic case every nonidentity element is a derangement on d roots. The named Lemke Oliver–Smith Thm1.9/Prop1.10 at fixed base K and uniform disc cap logBcap=O(L+logZ) with epsilon=M L2/L (large fixed M) gives poly/subpower bad field inventory as in §2 of the higher-height homogeneous note, namely X^o for logZ=o(L²/L2), and X^(C delta+o) at logZ<=delta L²/L2. Every actual f_Z has root at all degree-one primes of K above q<=X avoiding O(logBcap) denominator/discriminant primes, by the literal equation. Higher degree prime ideals of norm<=X are O_K(sqrt X). Derangement Chebotarev forces the specialized cyclic full field itself into that inventory, since its prime order has no nontrivial proper Galois subfield.

Each full cyclic field over K determines its one-dimensional Kummer line in K^*/K^{*d}, hence at most d−1 nontrivial classes of t0. Rational classes inject into this group (norm, coprime degree again). Thus for each such field the positive integer canonical rational d-free representative D of t0 has at most d−1 possible values; include D=1 trivial case. Write t0=D v^d with v signed rational. Log D and height(v) are O(1+logZ) because t0 has rational numerator/denominator bounded by fixed powers of Z and canonical reduced prime exponents contribute at most d times its logarithmic height.

We now extract WHOLE actual Z, including components unramified because their exponents are divisible by d. Put g=d/gcd(d,h) (either d or1) and write

    Z=Z0 W^g

with Z0 canonical g-free positive integer (Z0=1 if g=1). In g=d case every exterior p>X dividing Z0 satisfies d∤h v_p(Z), so v_p(t0)=−h v_p(Z) is not divisible by d (p avoids fixed a,b,c). The cyclic Kummer extension over K ramifies at primes over such p by the local valuation denominator d, since cyclotomic K unramified at p. Thus all these exterior p divide the specialized field discriminant. The small prime part of Z0 has bounded fixed possibilities since actual Z^h|n!+c, as in earlier notes. Hence each bad full field gives at most exp(O(logBcap/L))=X^o choices of Z0 (bounded exponent mod d on at most logBcap/L possible exterior primes). In the D=1 trivial-extension case no such p can occur, so Z0 is from the bounded fixed menu. If g=1 there is nothing to inventory.

Set x=W^(gh/d)>0 integer and y=x v rational. The exact t0 equation becomes

    a x^d + bD y^d=bc/Z0^h !=0.

At rational q outside b Z0, y is integral: if v_q(y)<0, then v_q(D)∈{0,...,d−1} implies v_q(bD y^d)<0, contradicting the integral right side minus a x^d. Thus y is integral outside the fixed primes of b and primes of Z0. In the bounded-degree field K'=Q(ζ_d,omega) with omega^d=−bD/a, factor

    a ∏_(j=0..d−1)(x−omega ζ_d^j y)=bc/Z0^h.

Each factor is integral outside rational primes dividing fixed abc and Z0, because omega integral outside a and y integral outside b Z0; their product is a unit outside that set. Hence every factor is a nonzero S-unit with S precisely that set of rational primes (no primes of D need be added: D integer). Individual heights O(1+logZ) by x,Z, D and y=xv bounds. There are at most O(1+log Z/L) distinct rational primes in S since exterior primes of Z0 exceed X.

Use the same bounded-degree logarithmic S-unit packing as in exact7819b, now variable S support size O(1+logY/L) and height O(1+logY), where Y is uniform cap on Z. The log-vector dimension tS is O(1+logY/L), L1 separation bounded below by fixed-degree non-torsion height floor, hence Euclidean separation ≫1/sqrt(1+tS); ball radius O(1+logY) gives at most

    exp(O((1+logY/L) log(2+logY))) 

possibilities per factor (bounded torsion absorbed). At logY<=delta L²/L2 this is X^(O(delta)+o), and X^o in the little-o regime. Two distinct factors x−omega y and x−omega ζ_d y determine x,y since omega!=0 and ζ_d!=1; then x determines positive W and Z. Thus this counts ALL actual compound Z per (D,Z0), even when many constituents of Z are unramified due to d-divisible depth. Multiply parameter inventories and use the sharp fixed-polynomial factorial fibre bound O(log² X) for Z^h G(y)−c=n! (log coefficients O(logY)=o(X)). This proves the stronger height conclusion for power type gamma!=0 as well.

## 4. Dickson form G(Y)=D_d(Y+alpha,beta)+gamma, beta!=0

Let t=c/Z^h−gamma, Delta=t²−4beta^d, and gamma0=(t+sqrt Delta)/2. The finitely many Delta=0 specializations are handled directly by fixed Z fibre. Else gamma0!=0 and its paired branch beta^d/gamma0 has product beta^d. Put K=Q(ζ_d), K1=K(sqrt Delta); choose δ with δ^d=gamma0. If gamma0 is not a dpower in K1, K1(δ)/K1 is cyclic d. If Delta square in K, splitting field L over K is cyclic d; otherwise L/K is dihedral 2d, since the conjugation of K1/K sending sqrt Delta to minus itself lifts by δ→beta/δ, conjugating rotations to their inverses. The polynomial roots δ ζ_d^j+beta/(δ ζ_d^j) are distinct: equality for two different j would force δ² ζ_d^(j+k)=beta, hence gamma0²=beta^d, contradictory Delta!=0. Rotation and reflection action on them is faithful, so L is exactly their splitting field over K.

If gamma0 IS a dpower in K1, take norm of a dth root down to Kq=Q(sqrt Delta) (or Q when Delta rational square), whose relative degree [K1:Kq] divides d−1, hence coprime to d, and Bezout to obtain δ0∈Kq with δ0^d=gamma0. If Kq quadratic, taking conjugate shows (δ0 δ0')^d=beta^d, hence δ0δ0'=beta since d odd and the norm is rational. If Kq rational no conjugation needed. In both cases x0=δ0+beta/δ0 is rational, and D_d(x0,beta)=t. Its log height is O(1+logZ) by elementary height estimates (h(δ0)=h(gamma0)/d).

This rational-root degeneration is IMPOSSIBLE for an actual row for large n in the stated height ranges, without a field sieve. Write x=y+alpha, so

    D_d(x,beta)−D_d(x0,beta)=n!/Z^h !=0.

At any literal prime q<=n outside fixed coefficient/denominator and d c support, actual Z is a q-unit (since Z^h|n!+c); x,x0 are q-integral (x0 follows from monic D_d with q-integral coefficients and q-integral target). For q not congruent ±1 modulo d, the d-power map on F_(q²)^* is bijective. Any w∈F_q has quadratic branches ξ,beta/ξ in F_(q²)^*, with w=ξ+beta/ξ; D_d(w,beta)=ξ^d+(beta/ξ)^d. The target determines the unordered pair of these powers from its sum and product beta^d; bijective powering thus determines uniquely w. Hence D_d is a permutation of F_q. The root is also simple: if ξ²!=beta, differentiate the defining identity to get nonzero derivative because ξ^(2d)=beta^d would contradict injective powering unless ξ²=beta. If ξ²=beta, compare second derivatives in ξ (both first derivatives vanish) to get D_d'(w,beta)=d² ξ^(d−1)!=0 in the residue field (exclude q|2d beta). Therefore x≡x0 mod q and the exact valuation of the difference equals v_q(n!), by simple-root evaluation/Hensel (Z unit).

Fixed-modulus prime number theorem and Legendre imply that the selected primes have factorial valuation mass (1−2/(d−1)+o(1)) log n!; omitted fixed primes cost only O(n). This is at least (1/2+o) log n! since d≥5. The nonzero rational x−x0 thus has numerator of log size at least this amount. But the actual monic polynomial equation gives log max(1,|x|)≤(1/d)log n!+O(1+logZ) and x0 has height O(1+logZ), so the numerator logarithm is at most (1/d+o)log n!, contradiction. This proves nondegeneracy for ALL actual bases in the stated ranges (indeed any logZ=o(log n!)).

## 5. Dihedral full/relative bad fields and the whole quadratic discriminant

Now every actual Dickson field L/K has group C_d or D_d. It has derangements (nontrivial rotations); the same LOS bad-field inventory at fixed base K, using actual local roots at degree-one rational primes, applies at logZ<=delta L²/L2. In the dihedral case every nontrivial Galois subfield B0 (including L itself) contains K(sqrt Delta): proper normal subgroups of D_d for odd prime d are 1 and rotation C_d (besides full group), since any reflection in a normal subgroup forces all reflections and rotations. Thus every bad field determines at most one such quadratic relative field. In the cyclic case Delta is already square in K (no extraction from its bad full field needed). Each fixed relative quadratic extension K(sqrt Delta) determines the rational squareclass of Delta up to the finite kernel of Q^*/Q^{*2}→K^*/K^{*2}, consisting of finitely many quadratic subfields of fixed K. Therefore the rational signed squarefree class D1 of Delta lies in a menu of size X^(C delta+o), or X^o in the little-o stronger range, including finitely many cases Delta square in K.

Write W=Z^h. Its whole sign-like polynomial is

    W² Delta=P(W)=(gamma²−4beta^d) W²−2c gamma W+c².

Multiply by a fixed rational integer square to clear denominators. The resulting integer polynomial Q(W) has the same squareclass and Q(W)=D1 u² with integer u. If gamma²−4beta^d!=0, Q is quadratic of fixed NONZERO discriminant (before square clearing it equals 16 c² beta^d); complete-square fixed norm as in corrected high-height theorem §3(c) gives O(1+logZ) possible W,Z per D1 uniformly, with no prime-subset assignment loss. If gamma²−4beta^d=0, then gamma!=0, Q is linear in W with constant and coefficient nonzero. For even h it is a fixed quadratic in R=Z^(h/2), so the same fixed-norm extraction works at the stronger heights.

Only if gamma²−4beta^d=0 and h ODD is this last direct norm extraction unavailable. Then h>=3, Q(Z^h) is a fixed squarefree degree-h polynomial with at least3 distinct nonzero roots. At the smaller height logZ<=delta L L2, the uniform two-root height theorem applies to its fixed squareclass D1 with support size O(delta L+o). It gives X^(O(delta)+o) Z; little-o height gives subpower. This proves the stated weaker range in that case without any abc input. Multiply parameter lists by O(log² X) uniform fixed-polynomial factorial fibre bounds, including finite singular cases, to finish Dickson.

## 6. Repeated-root polynomials under the named checked abc consequence

For any fixed G∈Z[Y] with a repeated root, over Q it contains a nonconstant primitive integral polynomial factor P(Y)^2 times fixed rational/integer scalar and other fixed factors. Evaluate actual huge y with T=G(y)=(n!+c)/Z^h and log Z=o(n log n). Monicity gives log|y|=(1/d+o(1))log n!, so log|P(y)|=(deg P/d+o(1))log n!. Clearing fixed constants, N=n!+c is divisible by a square of absolute size exp(const log n!), implying log N−lograd(N)≥log|P(y)|−O(1). The repository's explicitly named checked rational abc factorial radical-deficit estimate (proofs/factorial-radical-deficit-checked-abc.md) gives logN−lograd(N)=o(log n!) pointwise for fixed c, contradiction. This separate observation would eliminate every zero-critical/repeated-root G and thereby remove the Dickson odd-h critical exception and the nonsolvable e0|h restriction under that named input. Without it we retain the proven unconditional scopes above. Neither argument implies generic cofactor image membership.
