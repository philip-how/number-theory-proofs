# Uniform exclusion of normalized exact powers of degree at least three (including variable exponents)

2 January 2027. Elementary literal factorial prime-mass argument. Fixed unnormalized factorial powers may already belong to the classical literature or earlier repository results; the stated scope is uniform over polynomially bounded positive divisors c of n!, both signed normalizations, and UNRESTRICTED exponent r≥3. It does not exclude exact squares or arbitrary squareowners. No priority claim.

## Statement

For each fixed A>0, all sufficiently large n have the following property. For every positive integer c≤n^A with c|n!, put F=n!/c. Neither F+1 nor F−1 is a perfect integer rth power for any integer r≥3. The threshold is uniform in c and r. In particular this is stronger for the exact normalized-power kernel d=1 than a bounded-per-dyad count; it makes no analogous assertion for a general r-free cofactor d>1.

For large n, v_2 F=n+O_A(log n) and log F=n log n+O_A(n), so F is divisible by8 uniformly. Negative even powers are ruled out by F−1≡7 mod8.

## Odd prime exponent exclusion, uniform in the exponent

If an exponent r has any odd prime divisor ℓ, write the claimed power as v^ℓ=F+σ, v≥2, σ=±1. The exact 2-adic LTE for odd ℓ gives

    v_2(v−σ)=v_2(v^ℓ−σ)=v_2(F)=n+O_A(log n).

Since v−σ is nonzero, |v−σ|≥2^(n−O_A(log n)). But log v=(1/ℓ)log(F+σ)=(1+o_A(1))n log n/ℓ. Thus ℓ=O(log n) uniformly. This is a convenient bound before any use of arithmetic progressions.

Factor F. For σ=+1, the cyclotomic factor Φ_ℓ(v) divides v^ℓ−1=F; for σ=−1 use Φ_ℓ(−v), a positive integer dividing v^ℓ+1=F (with ℓ odd). Uniformly v≥2 and ℓ≥3,

    log |Φ_ℓ(σ v)| ≥ (1−1/ℓ)log F−O(1).

Indeed the factor is (v^ℓ−σ)/(v−σ) up to a harmless sign and denominator ≤v+1; the archimedean loss from replacing denominator by v is bounded. Each prime q≠ℓ dividing that factor has the image of σ v of exact order ℓ modulo q, so q≡1 modℓ; if the image were 1 the factor would reduce to ℓ. A prime q|v cannot divide the factor. Consequently the literal prime log-mass of this cyclotomic factor is bounded by

    Σ_(q≡1 modℓ) v_q(n!)log q + v_ℓ(n!)logℓ.

The single ℓ contribution is O(n) uniformly. For q in the progression use v_q(n!)≤n/(q−1). On q≤n^0.1, drop the progression and bound the weighted sum by (.1+o(1))n log n using Mertens partial summation. For q>n^0.1, Siegel–Walfisz is uniform in ℓ≤C_A log n, since throughout the integration range ℓ≤(log q)^2 for sufficiently large n. The fixed reduced residue class 1 gives by partial summation at most (1/(ℓ−1)+o(1)) n log n. More explicitly the PNT progression error O(t exp(−c sqrt(log t))) on t≥n^0.1 integrates against t^−2 to o(1), and replacing q by q−1 costs O(n) from the convergent sum log q/q². Hence the total factor mass is ≤(.1+1/(ℓ−1)+o(1)) log F ≤(.6+o(1))log F. Its lower bound is ≥(2/3−o(1))log F, contradiction. This proves simultaneously that no odd prime exponent can divide r. The constants from fixed c do not enter the progression estimates; uniform c≤n^A follows from the displayed normalization bounds.

## Fourth power exclusion by a second-order signed literal mass

It remains only r a power of2 at least4, σ=+1. Reducing to a fourth power v^4=F+1, with v odd, we have F=(v²−1)(v²+1). Every prime q≡3 mod4 has no root of −1, so its entire F-valuation lies in v²−1. Also v_2(v²+1)=1. Therefore the positive integer

    M = 2^(v_2(F)−1) ∏_(q≡3 mod4) q^v_q(F)

divides v²−1. We show M>sqrt F for large n, contradiction since v²−1<sqrt(v^4−1)=sqrt F.

Let χ=χ_4 be the nonprincipal real character modulo4 (zero on even integers), and put

    S = Σ_(q odd prime) χ(q) log q/(q−1).

This series converges conditionally; PNT in the fixed progression gives the standard absolute convergence of the partial-summation integral with signed prime-weight sum θ_χ(t)≪t exp(−c sqrt(log t)). We need the stronger asymptotic

    (1/n) Σ_q χ(q) v_q(n!) log q → S.                       (1)

For each fixed prime q, v_q(n!)/n→1/(q−1). The k≥2 terms in Legendre's formula are absolutely dominated after division by n by Σ_q log q/(q(q−1)), finite. For the first-power tail q>Y, exchange the floor sum:

    Σ_(q>Y) χ(q)log q floor(n/q)
      = Σ_(m≤n/Y)(θ_χ(n/m)−θ_χ(Y)).

Divide by n. In absolute value this is bounded by a constant times

    Σ_(m≤n/Y) (1/m) exp(−c sqrt(log(n/m))) + |θ_χ(Y)|/Y.

For Y large, the summand as a function of m is decreasing (logarithmic derivative ≤0 when sqrt(log Y)≥c/2). Comparison with its integral after t=n/m shows the first sum is at most a vanishing endpoint term plus ∫_Y^∞ exp(−c sqrt(log t))dt/t. This tends to zero as Y→∞, uniformly in sufficiently large n. Thus tails vanish and (1) holds. Removing the normalization c changes the signed mass by at most log c=O_A(log n), so the same asymptotic holds for v_q(F) uniformly.

Now let β(s)=L(s,χ_4), the Dirichlet beta function. The Euler logarithmic derivative at s=1, obtained by Abel limit or the same PNT convergence, yields

    −β'(1)/β(1) = Σ_(q odd) χ(q)log q/(q−χ(q)).

For χ(q)=−1 the difference between our summand χ(q)log q/(q−1) and this Euler summand is −2 log q/(q²−1), while for χ(q)=1 it is zero. Therefore

    S = −β'(1)/β(1) − 2 Σ_(q≡3 mod4) log q/(q²−1) < 0.

For clarity β(1)=π/4>0 and β'(1)>0 directly from the alternating derivative series: after the zero term at1 the terms are +log3/3, −log5/5, +log7/7, … with strictly decreasing magnitudes for odd integers≥3, so the sum is positive. Termwise differentiation at s=1 is justified by uniform Dirichlet convergence in a neighborhood of1 (the alternating log x/x^s magnitudes are decreasing to zero uniformly after a fixed start for s in a compact positive interval).

Finally, combining (1), v_2(F)=n+O_A(log n), and log F as the total prime mass,

    log M − (1/2)log F
      = (1/2)v_2(F)log 2
          −(1/2) Σ_q χ(q)v_q(F)log q −log 2
      = (n/2)(log2−S)+o_A(n)>0.

This proves the desired contradiction, uniformly over the normalized divisor c. It is the sign of a second-order linear-in-n mass, not a heuristic equal split of prime classes.

## Scope

The odd-prime part uses only the literal Euler-factor prime support and ordinary fixed/progression PNT, with a 2-adic bound on ℓ. The fourth-power boundary requires the signed mass constant, and all even exponents ≥4 reduce to it. No inference about unrelated non-exact power divisors or arbitrary squareowners is justified. The classical unnormalized problem or particular fixed c cases may be known; the scope here is the uniform polynomial normalization and variable exponent, both signs.

The same proof is uniform on any specified normalization range log c=o(n), c|n!, not merely polynomial c: deletion changes the signed fourth-power mass by o(n), still leaving its strictly positive linear coefficient, and the odd-prime 2-adic bound and total logF asymptotics are unchanged. No such extension to log c=o(n log n) is claimed for the fourth-power boundary, because its decisive gap is only of order n.

## Uniform exponential normalization c≤e^n

In fact the exact-power theorem extends uniformly to all positive divisors c|n! with log c≤n, with the following small changes (the earlier polynomial statement needs none).

First the literal factorial weights at 2 and 3 are respectively n log2+O(log n) and (n/2)log3+O(log n), whose sum exceeds 1.24n. Removing c of log height≤n leaves at least a positive constant times n at one of these primes. Thus q=2 or3 has v_q(F)≫n. For an odd prime exponent ℓ of a normalized power, v^ℓ≡σ at that q implies v≡σ modq (the multiplicative group has order 1 or2, ℓ odd). LTE gives v_q(v−σ)=v_q(F)−v_q(ℓ)≫n. This recovers ℓ=O(log n) uniformly, regardless of how much 2-adic depth c removed. The subsequent cyclotomic mass comparison remains unchanged, because log F=n log n+O(n) and v_qF≤v_q(n!).

For the positive fourth-power boundary define M=2^max(v_2F−1,0) times the same product over primes q≡3 mod4. It divides v²−1 also when F is odd (then v is even and the 2-factor is just 1). Relative to the unnormalized signed weight, deletion of c can decrease log M−(1/2)logF by at most (1/2)log c+O(1), because each prime weight has coefficient ±1/2, and the special 2 correction is bounded. The unnormalized positive linear coefficient is larger than 1/2: indeed

    log 2 − S > log2 + (4/π)(log3/3−log5/5) + (2 log3)/(3²−1) > 1.02.

Here the derivative lower bound follows from the first alternating pair and the q=3 term alone from the convergent correction. Thus deletion of log c≤n still leaves strictly positive linear mass, proving M>sqrt F. For the negative even-power branch F−1=v^4 would give F=v^4+1; every odd q|F then has order 8 for v modq, so q≡1 mod8. But the literal mass at q≡3 mod4 is (1/2+o(1))nlog n, and c can remove only O(n), so such primes necessarily remain in F. This is a contradiction. Every higher even exponent not already covered by an odd factor reduces to a fourth power. Hence BOTH signs and all r≥3 are excluded for c≤e^n, without assuming F divisible by8 after normalization.

## Rational normalizations, without requiring c|n! in advance

The exponential-range conclusion in fact excludes all exact RATIONAL rth powers of n!/c+σ for EVERY positive integer c≤e^n, r≥3, not just integral normalized powers. Reduce r to an odd prime ℓ dividing it or to 4, call that degree k, and write the positive rational base as a/b in lowest terms. The equation b^k(n!+σ c)=c a^k shows b^k|c. Set c'=c/b^k; then c'|n!, and the exact difference/sum of powers equation is

    F'=n!/c' = a^k−σ b^k,     gcd(a,b)=1,     b^k≤c≤e^n.

Thus log c'≤n and F' has the same literal factorial mass bounds; a^k=F'+σ b^k is asymptotic to F' uniformly because b^k≤e^n≪F'. For odd k=ℓ, the retained large valuation at 2 or3, as in the exponential proof, has q∤ab (otherwise q would divide both). Odd ℓ implies a/b≡σ modq (groups at 2 and3 have order1 or2); LTE gives v_q(a−σ b)=v_q(F')−v_q(ℓ)≫n. Hence ℓ=O(log n) using |a−σ b|≤a+b and log(a+b)=(1/ℓ)log F'+O(1). The homogeneous cyclotomic factor F'/(a−σ b) has log magnitude ≥(1−1/ℓ)log F'−O(1); each prime q≠ℓ in it has (σ a/b) of exact order ℓ modq, because gcd(a,b)=1 and evaluation at the root 1 gives ℓ. The same uniform SW mass contradiction follows.

For k=4, positive σ gives F'=(a²−b²)(a²+b²). Every odd q≡3 mod4 divides only the first factor by coprimality, and v_2(a²+b²) is 0 or1 because a,b are coprime. Thus the same M as in the exponential mass proof divides a²−b², while (a²−b²)²=a^4+b^4−2a²b²<a^4−b^4=F' (a>b follows from positive F'). Contradiction to M>sqrt F'. Negative σ gives F'=a^4+b^4, where any odd q dividing F' has order 8 for a/b modq, so again literal q≡3 mod4 mass is impossible. Therefore no rational exact rth power exists for any integer c≤e^n, uniformly. This removes the need for the earlier assumption c|n! and retains both signs.

For the negative sign the same rational normalization argument excludes exact squares too: if n!/c−1=(a/b)^2 in lowest terms, then c'=c/b²|n!, and F'=n!/c'=a²+b² with gcd(a,b)=1. No q≡3 mod4 can divide F', while their literal factorial log-mass is (1/2+o(1))nlog n and log c'≤n. Thus the negative signed conclusion holds for all r≥2 (if r even reduce to a square; odd r≥3 as above).
