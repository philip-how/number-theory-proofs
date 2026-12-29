# Exact collapse of low-degree wild phase at a true native square contact

29 December 2026. AI-assisted arithmetic profile theorem; no priority claim. This exploits the actual base 2, not an arbitrary Teichmüller-lifted base. It is not a generic square-owner exclusion.

Let r>3 be an odd integer (not necessarily prime) and p with ord_p(2)=2r, p²|2^r+1. Set η=2^(-2) modulo p² of order r and W(z)=Q_p(1−η^z) for integer representatives 1≤z≤r−1, where Q_p(u)=(u^(p−1)−1)/p mod p. Assume W equals one polynomial P(z)∈F_p[Z] of degree at most 3 on all these representatives. Then W is identically zero, the same holds on the full multiplicative order-2r group, and
    p≫r³/(log(2r))^(3/2).
The lower bound is absolute, using the affine finite log / energy bound, or the classical finite-log zero-fiber estimate. In particular for prime r this polynomial-profile hypothesis forces the local rank-one signature at level one, and it is impossible below the cubic-log cutoff. An arbitrary actual square owner need not satisfy it.

Proof. The true square depth implies Q_p(2)=0 and 2^r=−1 modulo p². Reflection W(r−z)=W(z) is exact by multiplicativity of Q_p and its vanishing on ±η. Since r−1>3, the polynomial identity P(r−Z)=P(Z) follows from equality at r−1 distinct representatives in F_p. Hence P has only even degrees in Z−r/2, so P(z)=a+b(z−r/2)^2. At z=1 we have 1−η=3/4, and at z=(r−1)/2 we have η^z=−2 modulo p²; the two values W equal Q_p(3). Subtracting polynomial evaluations gives
    b[(r−2)²−1]/4=b(r−1)(r−3)/4=0.
Both factors nonzero in F_p because p≥2r+1 and r>3. So b=0. At z=(r−3)/2, η^z=−8 exactly modulo p², hence W(z)=Q_p(9)=2Q_p(3)=2W((r−1)/2). As P is constant this forces a=0. The same identities cover all odd r>3, even r=5 with anchor coincidence by reflection. For all h in the genuine Teich group H0=<η>, Q_p(1−h)=0 when h≠1. As h²≠1 for h≠1, Q_p(1+h)=Q_p((1−h²)/(1−h))=0; and h=1 gives Q_p(2)=0 directly. Thus every nontrivial group element in H=<2> modulo p² has Q_p(1−h)=0.

Write D=(1−Hbar)\{0} in F_p for the reduction Hbar. Every ratio of nonzero differences 1−a and 1−b for a,b∈H has a unit lift with zero Q_p, and its nonzero complement also has zero Q_p since (a−b)/(1−b) factors via 1−a/b. Hence D/D lies in finite-log zero set, including ratio 1 separately. Macourt–Shkredov–Shparlinski, Canadian J. Math. 70 (2018), Cor.4.1, [DOI](https://doi.org/10.4153/CJM-2017-044-2), gives shifted energy E^×(D)≪|H|⁴/p+|H|²log(2|H|), and Cauchy–Schwarz yields |D/D|≫min(p,r²/log(2r)). HBK, Q. J. Math. 51 (2000), Lemma7, [DOI](https://doi.org/10.1093/qjmath/51.2.221), gives at most O(p^(2/3)) zeros. Thus either p is absolutely bounded or p≫r³/log^(3/2)(2r); the first case can be absorbed into the implied constant since p≥2r+1. For prime r all nonaligned primitive Q_p signatures vanish by the same binomial identity (the rank-one theorem).

A higher-degree anchor refinement: if deg P≤5, r−1>5 (r≥7), reflection writes P(z)=A+B x+C x² with x=(z−r/2)². The same two exact anchors force
    B=−C[((r−2)²+1)/4],
    A=(7/4)B+(79/16)C.
This leaves only one free coefficient C. In addition the actual small base Fermat quotients and the derivative product over roots give exact tests:
    Q_p(3)=−C(r−5)(r+1)/2,
    Q_p(5)=−C(r−3)²(r−5)/4,
    Q_p(r)=−C(r−1)(r+1)(r−5)(r²−5r+66)/120.
The first follows by evaluating P((r−1)/2), and the second by Q_p(5)=W(2)−W(1), since 1−η²=15/16. For the third use ∏_(z=1)^(r−1)(1−η^z)=r modulo p², hence Q_p(r)=Σ P(z), and central sums
    Σ(z−r/2)²=r(r−1)(r−2)/12,
    Σ(z−r/2)^4=r(r−1)(r−2)(3r²−6r−4)/240.
Insert A,B to obtain the factored coefficient. All denominators are units since p≥2r+1≥15. In particular a quartic/quintic profile collapses to W=0 if Q_p(3)=0 or Q_p(5)=0. Otherwise
    Q_p(5)= [(r−3)²/(2(r+1))]Q_p(3),
    Q_p(r)= [(r−1)(r²−5r+66)/60]Q_p(3).
The actual index satisfies Q_p(t)+Q_p(r)=1 since p−1=2rt and Q_p(2)=0. These identities provide exact low-degree shape rejection using the actual base's quotients rather than a fitted arbitrary polynomial; they do not imply any one quotient is zero or force W=0 for arbitrary quartic/quintic shape. These are stronger than simply placing a degree bound on a polynomial fitted to W. They do not force arbitrary W to be low-degree.

## Composite-rank collapse from the exact subgroup norm

If d>1 divides r, put m=r/d. For every integer 1≤z≤m−1 the genuine root-of-unity identity modulo p² is
    ∏_(j=0)^(d−1)(1−η^(z+jm))=1−η^(dz),
so ∑_(j=0)^(d−1) W(z+jm)=W(dz). All arguments are in the physical interval 1,…,r−1. If the profile equals a polynomial P of degree D with m−1>D, the two sides coincide as polynomials in F_p[Z]. Comparing leading coefficients of a nonconstant P gives d^D=d modp, hence p|d^(D−1)−1 (for D=1 this relation is tautological; reflection rules out degree1 when r−1>D). In particular a nonconstant even-degree P with p>d^(D−1)−1 is impossible.

For the actual square contact, the recurrence proof in [wild harmonic recurrence](fermat-wild-harmonic-recurrence.md) gives r−2<(2D+3)(n+1) with n=(p−1)/r. Its proof uses only the exact order r and CRT with p, so it applies unchanged to arbitrary composite r (the consecutive block proof does not require r prime). Thus for fixed D≥2 and sufficiently large r, p≫_D r². If d is a prime divisor of r with d^(D−1)=o(r²), the leading-coefficient condition fails. The same holds for smaller positive actual degrees. A constant profile then vanishes by the base-2 anchor argument.

**Consequence.** On every sufficiently large odd composite r, a true native square contact whose physical wild profile is polynomial of degree at most5 is forced to have W=0 and satisfies p≫r³/log^(3/2)r. Indeed reflection makes its actual degree at most4 and its least prime factor d≤√r; thus d³≤r^(3/2)=o(r²), m≥√r, and descent through the possible degrees gives a constant. More generally for any fixed degree bound D≥2 this collapse holds whenever the least prime factor d satisfies d^(D−1)=o(r²) on a sequence of such contacts. This is an exact composite-rank constraint, not a generic polynomial fit assertion.

For prime r≥7 in a quartic/quintic profile, if Q_p(r)=0 then the factored quotient identity above also forces W=0. Indeed, if under Q_p(r)=0 we suppose C≠0, then p|(r²−5r+66). If r>132, the positive quotient k=(r²−5r+66)/p has k<r/2 (since p≥2r+1), and k≡66 modr as p≡1 modr. Hence k=66 and n=(r−5)/66. But D≤4 by reflection and the exact recurrence would force r−2<11(n+1)=(r+61)/6, impossible for r>132. For 7≤r≤131 odd the potential primes can be checked with the finite integer loop: for r=7,9,…,131 and p=2r+1,4r+1,…≤r²−5r+66, keep only divisors of r²−5r+66 that are prime; the list is empty (ordinary trial division suffices). Thus Q_p(r)=0, equivalently Q_p(t)=1, is another sufficient additional condition for collapse. All these are conditional profile obstructions, not proof of the absence of such p.
