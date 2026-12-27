# Uniform good prime-exponent rows with both signed dyadic shifts

*AI-assisted proof note, 27 December 2026. This is an unconditional near-linear actual prime-square exclusion, with a uniform positive relative lower density and no squarefree-seed assumption. It leaves the large ordinary first hits and unknown Wieferich primes unresolved, so is not squarefree infinitude or a solution of Erdős #1102.*

**Theorem.** For every fixed odd integer c and every fixed η>0, the relative lower proportion of prime exponents r≤X for which BOTH integers 2^r+c and 2^r−c avoid every odd ordinary prime square p² with p≤X/(log X)^η, as well as the two Wieferich prime squares 1093² and 3511², is greater than 0.167. In fact with the cutoff p≤X/100 (ordinary primes only), the relative lower proportion still exceeds 0.147. The lower bounds are uniform over all odd integers c, even if c varies with X. For fixed c both integers are positive for all sufficiently large r. There is no assumption that the specified Wieferich primes are the only ones.

Equivalently, on these actual good prime rows all ordinary square owners of either fixed sign must exceed the given near-linear cutoff, and any remaining nonordinary owners are outside the two certified exceptions. The result requires no initial entirely squarefree row. In particular, under the additional hypothesis that the unfilled large-prime and unknown-native branches strike o(π(X)) prime rows, it would imply positive relative lower density of simultaneous squarefreeness for fixed c; that additional hypothesis has not been established.

## 1. Prime-unit measures and the square classes

For an odd ordinary prime p let d_p=ord_p(2), L_p=p d_p, and set

    w_p=(1+1_{4|d_p}) / φ(L_p)
        =(1+1_{4|d_p}) / ((p−1)φ(d_p)).

The depth-two cyclic subgroup of 2 modulo p² has order L_p by LTE. Thus for either sign a square contact is either nonexistent or one exponent class modulo L_p. Among prime exponents, a nonreduced exponent class can contain at most a single prime; focus first on the reduced classes. If d_p is odd, −1 is not in this subgroup, so at most one sign contacts. If d_p is even, the two sign classes differ by L_p/2. When v_2(d_p)=1 this is odd, and at most one class is reduced. When 4|d_p both classes may be reduced, giving the factor two in w_p. In all cases where two reduced classes exist, they have the SAME residue modulo p (because L_p/2 is divisible by p), and the SAME residue modulo every odd prime power q^v dividing d_p. This last property is important: regardless of the number of reduced sign classes, the forbidden p-coordinate when the tame condition matches is at most one nonzero residue modulo p.

For any fixed finite collection of period moduli, the prime number theorem in reduced arithmetic progressions identifies asymptotic prime proportions with uniform probability on the unit classes modulo their lcm. Its CRT coordinates at distinct rational primes are independent and each coordinate is uniform on unit residues modulo its indicated prime power. A single reduced class modulo L_p has probability 1/φ(L_p), so w_p upper-bounds the union of the two reduced square events for every c.

For a Wieferich prime, the order modulo p² is instead d_p; the same parity argument gives the raw mass at most (1+1_{4|d_p})/φ(d_p). For 1093, d=364 and φ(d)=144, and for 3511, d=1755 and φ(d)=864. Their total two-sign raw mass is at most

    W=2/144+1/864=13/864.

We will simply subtract this amount, with no favorable-overlap assumption or restriction on unlisted Wieferich primes.

## 2. A universal upper bound for the ordinary raw mass

Write S_j for the sum of 1/((p−1)φ(d_p)) over ordinary p with respectively d_p odd (j=0), v_2(d_p)=1 (j=1), or 4|d_p (j=2). Thus Σ_p w_p=S_0+S_1+2S_2. Exact integer ceiling summation through p≤10^6 in the accompanying checker gives

    (S_0,S_1,S_2) restricted to p≤10^6
       ≤ (105962754429,542477222526,177986371009)/10^12.

Every individual term is rounded upwards to a multiple of 10^(-12), so the restricted two-sign raw sum is <1.004413. This computation uses exact order reduction by the prime factors of p−1, verifies that the obtained order is an order, and tests ord modulo p² by modular exponentiation. The integer sieve for φ and the smallest prime factor is exhaustive. It checks 78,495 ordinary primes (and exactly two Wieferich primes, 1093 and 3511) among the odd primes up to 10^6. No floating-point arithmetic is used in the checker.

Here is a fully explicit upper bound for the infinite ordinary tail, not a numerical estimate. Let P≥10^6 and consider p∈(P,2P]. For t≥1 the number A_P(t) with d_p≤t is at most

    log(∏_{1≤j≤floor(t)} (2^j−1)) / log P
        ≤ log(2) t(t+1)/(2 log P) ≤ 0.7 t²/log P,

since each such p divides that product. Also A_P(t)≤1.4 P/log P by [Rosser and Schoenfeld, 1962, inequality (3.9)](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf). Now integrate A_P(t)/t² over t≥0 (A_P(t)=0 for t<1), bounding it by the minimum of these two upper bounds. The crossing is at sqrt(2P), giving

    Σ_{P<p≤2P} 1/d_p ≤ 1.4 sqrt(2P)/log P.

This argument does not need to exclude the Wieferich primes. Also d_p≥log_2(p+1)>19 in these shells. The Rosser--Schoenfeld bound (3.42), d/φ(d)<e^γ loglog d+2.50637/loglog d for d≥3, yields d_p/φ(d_p)≤5 loglog(6P), since loglog d_p>1 and d_p≤2P. Consequently

    Σ_{P<p≤2P} 1/((p−1)φ(d_p))
       ≤ (5 loglog(6P)/(P−1)) · 1.4 sqrt(2P)/log P
       < 10.001 loglog(6P)/(sqrt(P) log P).

For P≥10^6, loglog(6P)/log P is decreasing and is <1/5 at the lower endpoint. This follows by differentiating log(t+log 6)/t for t=log P and noting log(6·10^6)<15.7<10^(6/5). Summing dyadic shells from P=10^6 therefore bounds the tail by

    10.001/(5·1000) Σ_{j≥0} 2^(−j/2) < 0.007.

The tail of the two-sign sum is at most twice this, and therefore

    Σ_{p ordinary} w_p < 1.004413+0.014=1.018413.               (A)

This alone is slightly larger than 1. The next section extracts a uniform improvement from the unavoidable dependence structure at genuinely small primes. The same estimates give the asymptotic tail O(loglog P/(sqrt P log P)) as the cutoff P→∞.

## 3. Uniform finite-prime safe mass, using CRT conditioning

Use every ordinary p≤59, in increasing order (all these primes are ordinary). Work on the finite prime-unit CRT measure modulo the lcm of their periods. For every odd q|d_p put v=v_q(d_p), and let t_{p,q} count the previous ordinary primes p'<p in this fixed list whose periods L_{p'} contain q. Given any values of all coordinates other than the q-coordinate, each earlier forbidden event removes from the q-unit coordinate either nothing, or at most one residue class modulo q^k for some k≥1. Indeed both sign phases have the same residue at each odd primary component, including the wild coordinate of their own prime. Each such class has proportion at most 1/(q−1). Thus if t_{p,q}<q−1, conditional on earlier avoidance and the other coordinates, the proportion of the q-coordinate occupied by any specified residue modulo q^v is at most

    1 / [ q^(v−1)(q−1−t_{p,q}) ],

or just the trivial bound 1 if this is larger or if t_{p,q}≥q−1. This follows by dividing its original mass 1/φ(q^v) by the retained proportion ≥1−t_{p,q}/(q−1); if a conditioning fiber has no surviving coordinate, it has zero probability and is omitted. The bound is uniform over other coordinates, so by conditioning successively on the required residues at distinct odd q, it multiplies across them. Formally, the full-coordinate bound remains valid when averaging over any condition depending only on other coordinates, and chain rule applies. We ignore the possible additional 2-adic condition, which only decreases the event probability.

No earlier event involves the new p-coordinate: all prime factors of d_{p'} are smaller than p'<p, and its wild prime is p' itself. The p-coordinate thus remains uniform independent of the other coordinates under earlier avoidance. The current event removes at most one nonzero p-residue if its tame condition matches. Consequently the conditional probability of a square at either sign for new prime p, given avoidance of all smaller primes in the list, is at most

    B_p = (1/(p−1)) ∏_{q^v||d_p, q odd} f_{p,q},
    f_{p,q} = min(1, 1/[q^(v−1)(q−1−t_{p,q})]) if t_{p,q}<q−1,
             1 otherwise.

These bounds require no information about the actual phase c at any prime. In particular the p=3 and p=5 bounds are 1/2 and 1/4, and their square events are on independent coordinates after taking the two-sign union: the p=3 event depends only on its mod-3 residue on odd prime exponents, and p=5 either selects at most one mod-5 residue independently of the previous event (its two potential tame phases mod 4 are simply bounded by 1). The general sequential proof incorporates their overlap correctly without pretending independent events at arbitrary primes.

By multiplying conditional avoidance probabilities, the finite-prime safe mass is at least D=∏_{p≤59, p odd}(1−B_p). The accompanying exact rational checker gives

    D=791054107123879685 / 3537052712224948224 > 0.2236478,
    M=Σ_{p≤59, p odd} w_p=11186987 / 11445720 > 0.9773947.

For clarity the B_p values in prime order are

    1/2, 1/4, 1/6, 1/30, 1/12, 1/16, 1/18, 1/198,
    1/140, 1/60, 1/36, 1/40, 1/168, 1/966, 1/572, 1/1566

for p=3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59.

If all larger ordinary square classes were finite, subtracting their raw masses and the known Wieferich classes would leave a probability lower bound

    D − (1.018413−M) − 13/864 > 0.1675.                       (B)

This is a bound for every finite prime bank containing the first 16 ordinary primes, with no dependence on c. The next section is required to turn it into an actual increasing cutoff rather than a claim about an infinite abstract union.

## 4. Transfer to actual prime exponents and the stated cutoff

Fix a sufficiently large constant Y≥10^6, before sending X to infinity. PNT in fixed reduced classes and (B) give the lower bound 0.1675 for avoidance of the finitely many ordinary square owners p≤Y and the two known Wieferich primes. Nonreduced classes at these finitely many primes affect only O_Y(1) prime exponents. All errors are uniform in c since the periods form one fixed finite modulus and the possible phase classes are finite.

Let P(X) be either X/(log X)^η with fixed η>0 or X/100. For ordinary p>Y and p≤P(X), split according to L_p=p d_p≤sqrt X or larger. In the first set, every reduced class contains at most

    2X/(φ(L_p) log(X/L_p)) ≤ 4X/(φ(L_p) log X)

prime exponents by Brun--Titchmarsh. Consequently the proportion removed by all these reduced classes (both signs together) has upper bound (4+o(1)) Σ_{p>Y} w_p. The nonreduced classes cost at most one prime exponent per class, at most two per p; since p≤sqrt X their total is o(π(X)).

In the second set L_p>sqrt X implies p>X^(1/4) because d_p≤p−1. Here simply count all integer exponents in each sign class, at most X/L_p+1. Across both signs the total count is bounded by

    2X Σ_{p>X^(1/4)} 1/(p d_p) + 2 π(P(X)).

The first term is o(π(X)) by the tail estimate in §2, since 1/(p d_p)≤1/φ(L_p). For P(X)=X/(log X)^η, the second term is also o(π(X)); for P(X)=X/100, its ratio to π(X) is at most 0.02+o(1). This counts all actual first hits in the stated prime range as well as repeated hits, and makes no assumption on where their phases lie.

After X tends to infinity, send the fixed Y to infinity. The raw tail Σ_{p>Y}w_p tends to zero by §2. The resulting actual relative lower proportion is at least the right side of (B) (strictly above 0.1675 using the displayed constants) for the first cutoff, and at least that amount minus 0.02 for the second. This proves the claimed 0.167 and 0.147 thresholds. Because c was arbitrary in every bound, the result is uniform. Neither count controls an ordinary first hit at p≫X; nor does the tail argument extend to the unknown Wieferich primes, which have no p factor in the order period at square depth. Thus the full squarefreeness question remains open.

## 5. Reproducibility

[The exact integer and rational checker](../checks/dyadic-prime-row-universal-ordinary-mass.py) constructs all orders through 10^6, the ceiling mass bounds and the finite conditional product. The analytic tail uses the explicit Rosser--Schoenfeld constants and the prime-counting estimate stated in §2. The integer checker alone does not certify the analytic tail; the proof supplies it separately.
