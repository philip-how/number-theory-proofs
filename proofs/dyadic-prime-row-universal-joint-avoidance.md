# Uniform good dyadic rows with linear and X log X ordinary-prime cutoffs

*AI-assisted proof note, 27 December 2026. This is an unconditional linear-height actual prime-square exclusion, with a uniform positive relative lower density and no squarefree-seed assumption. Section 6 strengthens the cutoffs to p≤X/4 for each sign individually, p≤X/6 jointly, and p≤X/2 for at least one fixed sign along a subsequence of prime-exponent ranges. Section 7 gives an X log X cutoff on actual integer rows: p≤(9/20)X log X jointly, p≤(2/3)X log X individually, p≤(4/3)X log X for at least one fixed sign along a subsequence. It leaves the large ordinary first hits and unknown Wieferich primes unresolved, so is not squarefree infinitude or a solution of Erdős #1102.*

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


## 6. Larger cutoffs and a joint sign-budget improvement

The previous finite conditional bound can be sharpened by also tracking the 2-adic CRT coordinate. In a single-sign problem, a tame exponent fixes one class modulo 2^v where v=v_2(d_p); when v≥2 this has relative mass 2^(1−v) among the odd units. In the joint-sign problem the two potential phases differ by L_p/2, so their union of 2-adic residues is contained in one unit class modulo 2^(v−1) when v≥2. Consequently if v≥3, this larger class has mass 2^(2−v); at smaller v there is no useful restriction on the odd coordinate. If only one sign is actually present, the stated class still contains all its allowed phases.

As before condition on earlier avoidance in a finite bank and on all coordinates other than the 2-coordinate. Let U be the sum of the maximum restricted 2-adic fractions from earlier primes: in a single-sign problem each contributes 2^(1−v) when v≥2, otherwise zero; in a joint problem each contributes 2^(2−v) when v≥3, otherwise zero. An earlier square event with no 2-adic restriction, conditional on other coordinates, either forbids all odd 2-adic coordinates or none, so on a nonempty earlier-safe fiber it removes none. Thus retained mass is at least 1−U whenever U<1. For the current restricted fraction u, the conditional availability upper bound of the current tame 2-coordinate is min(1,u/(1−U)) when 0<u and U<1, and just 1 otherwise. This multiplier may be included in B_p of §3 together with the odd-coordinate bounds, by exactly the same conditional-coordinate argument. For a single sign the raw mass is w_p^(1)=1/φ(L_p) instead of w_p.

It is not necessary to place every small prime in the finite conditional bank. We can choose a fixed subset and simply subtract the raw masses of unselected primes along with the later tail. For an explicit reproducible choice, process the ordinary odd primes p≤100 in increasing order. Start with D=1, M=0, all t_q=0, U=0. At each candidate compute the conditional bound B (including the 2-coordinate multiplier) using only previously SELECTED primes; write w for its raw mass in the indicated single- or joint-sign problem. Select p if w≥DB. If selected, update D←D(1−B), M←M+w, the earlier-constraint counts t_q, and U; otherwise do not change any quantities. This is just a convenient deterministic selection, not a claim of global optimality. [The accompanying exact rational checker](../checks/dyadic-prime-row-universal-linear-cutoff.py) gives the following bank results (the separated signed mass and tail are from §2):

Single sign:
    selected primes = 3,5,7,11,17,23,29,31,43,47,53,59,67,79,83,89;
    D_1=22198031090147138715782863/67893000536334304303644672,
    M_1=5546761667/7167101760.

Joint signs:
    selected primes = 3,5,7,11,13,17,23,29,31,43,47,53,59,67,79,83,89;
    D_2=129454512228144410538836279/504054094890966804678574080,
    M_2=491452723/511935840.

At each selection D lower-bounds the safe proportion of the selected finite bank by multiplying conditional avoidance probabilities. The all-prime raw mass for one sign is less than 0.826427+0.007; for both signs it is less than 1.004413+0.014. The known Wieferich raw masses are at most 7/864 for one sign and 13/864 jointly. Hence after subtracting all unselected ordinary raw masses and the known Wieferich classes, the exact comparisons give

    D_1−(0.826427+0.007−M_1)−7/864 >0.2593,
    D_2−(1.004413+0.014−M_2)−13/864 >0.1833.                 (C)

These improvements require no fixed seed and are uniform in c. They hold initially as finite-bank bounds, and transfer to actual increasing ordinary cutoffs by the same count as §4.

There is also a useful refinement of the high-period first-hit budget. If L_p>2X, then for BOTH signs taken together, there is at most one integer r in 1≤r≤X at which p² hits. Indeed if both sign classes exist, their separation on the cyclic period L_p is L_p/2>X. If only one exists the assertion is immediate. For the intermediate periods sqrt X<L_p≤2X, necessarily p≤2X/log_2(p+1), because d_p≥log_2(p+1). Uniformly this implies p=O(X/log X) in this range (split off p≤sqrt X); thus the +1 counting errors from these intermediate periods over all p are o(π(X)) by PNT. Their X/L_p terms are also o(π(X)), from the tail of §2 since p>X^(1/4). All shorter ordinary periods are treated by BT as before, with the finitely many small primes incorporated in (C).

Consequently, at an ordinary prime cutoff P(X)=CX with any fixed C>0, the high-period error across BOTH signs is bounded by (C+o(1))π(X), rather than 2Cπ(X). For P(X)=X/(log X)^η it is again negligible. In particular, simultaneously clearing known Wieferich primes throughout, we have the following stronger actual good-row statements for every fixed odd c:

* Each sign individually has relative lower good-row density at least 0.2593−C for p≤CX. In particular p≤X/4 has proportion >0.0093 in the limiting lower-bound sense (the exact margin in (C) is strict).
* Both signs at once have relative lower good-row density at least 0.1833−C. In particular at p≤X/6 this exceeds 0.0166.
* Let G_+(X) and G_−(X) count prime exponents up to X good for the corresponding sign at cutoff p≤CX and both known Wieferich primes. Applying the individual-sign finite and short-period lower bounds to each sign, and charging the high-period first hits only once across the two signs, gives
      liminf_{X→∞} (G_+(X)+G_−(X))/π(X) ≥0.5186−C.
  Thus at C=1/2 at least one fixed sign for every fixed c has upper relative good-row density at least 0.0093, with a strictly larger bound from the exact comparisons.

All ordinary prime cutoffs and proportions here refer to actual prime exponents, not a formal infinite union of residue classes. The unfilled branches remain ordinary owners above the stated linear cutoff and unknown Wieferich owners. The improved cutoff p≤X/2 for one sign does not imply infinitely many wholly squarefree terms.


## 7. Direct integer-row result: a full X log X prime-height cutoff

The same ordinary raw-mass and finite CRT ideas are stronger when the exponent itself ranges over all positive integers instead of the primes. **For every fixed odd c, the relative lower proportion of actual integer exponents n≤X at which BOTH 2^n±c avoid every ordinary odd prime square p² with p≤(9/20)X log X, and also 1093² and 3511², exceeds 0.0218. For each sign separately the analogous cutoff (2/3)X log X leaves relative lower proportion exceeding 0.0141. At cutoff (4/3)X log X, at least one fixed sign has relative upper good-row proportion exceeding 0.0141.** As in the earlier theorem, these bounds are uniform in the fixed target (even for c varying with X), without an entirely squarefree seed. In particular replacing the global cutoff X log X by each actual row's n log n gives a positive lower natural density of simultaneous good rows at the stated joint height scale.

This extends the preceding constant-linear prime-exponent bounds to the X log X scale on actual integer rows. Unknown Wieferich square owners and still larger ordinary first hits are not excluded.

### Integer raw masses

For an ordinary prime p and d=d_p, the single-sign square event is at most one residue class modulo p d. For both signs jointly it is at most one class modulo p d/gcd(2,d): if d is even and one sign contacts, the other also does, with phase differing by p d/2, so their union is exactly a class modulo that half-period. If d is odd, at most one sign contacts, and there is no halving. These assertions use actual cyclic subgroup membership, and do not depend on prime exponent parity. For brevity put d'=d for single sign and d'=d/gcd(2,d) for both signs. The raw probability in uniform integer residue measure is at most 1/(p d').

An exact integer ceiling census up to 10^6 gives the base mass Σ 1/(p d_p), separated by odd and even d_p, bounded above by

    (65316384362,252017421974)/10^12.

The resulting single-sign raw sum up to 10^6 is <0.317334, and the joint raw sum is <0.569352. For the infinite tail, the order product argument in §2 without any totient factor gives

    Σ_{P<p≤2P} 1/(p d_p) ≤ 1.4√2/(√P log P).

Summing over P=10^6·2^j and using log(10^6)>13.8 yields a single-sign tail <0.0005, and a joint tail <0.001. (For example 1.4√2<1.98 and 1/(1−1/√2)<3.415 suffice for these numerical inequalities.) Thus full ordinary raw masses are respectively less than 0.317834 and 0.570352. The two known Wieferich roots contribute raw masses at most 1/364+1/1755 in the single-sign problem, and at most 2/364+1/1755 in the joint problem; their periods are d, not p d.

### Sharper finite integer CRT banks

We can improve the raw union lower avoidance bounds by exactly the same conditioning idea as §3, but now in all integer residue classes, not only the units. Each ordinary prime's event (for the chosen sign problem) is contained in a single class modulo p d'. For any previously selected finite primes, in the CRT q-coordinate a previous event with q-primary component q^v removes, conditional on all other coordinates, at most one class modulo q^v, of proportion at most 1/q. This also holds at q=2 now; there is no prime-parity restriction. Let t_q count previous selected periods containing q. Given previous avoidance, the conditional probability of any specified q^v class is at most

    min(1, 1/[q^(v−1)(q−t_q)]) if t_q<q, and 1 otherwise.

The proof is as before: divide the original class mass 1/q^v by the retained proportion ≥1−t_q/q, and ignore empty conditioning fibers. Uniformity over the other CRT coordinates permits successive multiplication of these bounds. At the new p-coordinate, earlier periods contain no p, since all their prime factors are smaller than p. The square class prescribes one residue mod p, independently with probability 1/p. Hence the conditional event probability is at most

    B_p=(1/p) ∏_{q^v||d'} min(1, 1/[q^(v−1)(q−t_q)]),

where a factor is interpreted as 1 when t_q≥q. The formula applies to any chosen subset of ordinary primes in increasing order.

To specify an exact finite subset, use the same greedy selection D=1, M=0, all t_q=0, and process ordinary p≤100 in increasing order. Select p if its raw mass w=1/(p d') is at least D B_p, and update D←D(1−B_p), M←M+w, and t_q at all prime divisors of its period when selected. The choice is entirely independent of c. The exact rational and integer [companion checker](../checks/dyadic-integer-row-universal-log-cutoff.py) gives:

    Single sign selected primes:
      3,23,31,47,89.
      D_1=134995539/164036345
      M_1=176192129/984218070

    Joint sign selected primes:
      3,5,7,11,23,31,43,47,59,83,89.
      D_2=48653141841720/91358063926789
      M_2=16173052474890173/31362241813148442.

Here D is a lower bound for avoidance of the selected bank, by multiplying conditional avoidance probabilities, and M is its full raw mass to be removed from the later union bound. All finite-bank actual integer counts equal their periodic probabilities times X+O(1) with a fixed period-dependent additive error uniform in c. The checker verifies the exact comparisons

    D_1+M_1−0.317834−(1/364+1/1755)>0.6808,
    D_2+M_2−0.570352−(2/364+1/1755)>0.4718.                    (F)

These are the preliminary safe margins, incorporating the full ordinary raw union bound outside the selected finite bank and the two known Wieferich classes.

### From periodic margins to actual X log X cutoffs

For ordinary primes not in a selected bank with true order period L_p=p d_p≤2X, a square class modulo p d' removes at most X/(p d')+1 actual integer exponents. Because d_p≥log_2(p+1), the period condition implies p=O(X/log X) (split off p≤sqrt X); thus the sum of all +1 errors over these primes is O(π(O(X/log X)))=o(X). More precisely, the count of such p is bounded by π(4 log(2) X/log X) plus sqrt X for large X, by treating p>sqrt X, and PNT makes the stated error. The raw sums in (F) consequently control all ordinary prime-square hits with period at most 2X, not just finitely many recurring phases. The two known Wieferich classes are fixed, with only O(1) counting errors. This proves actual preliminary safe row counts ≥(0.6808+o(1))X for either sign, and ≥(0.4718+o(1))X for both signs (using the strictly larger margins in (F)).

When L_p>2X there is at most one hit in 1≤n≤X EVEN ACROSS BOTH SIGNS, as explained in §6. For height cutoff P=κ X log X, the number of these remaining ordinary primes is at most π(P)=(κ+o(1))X by PNT. Therefore subtract at most (κ+o(1))X actual rows from the joint preliminary safe count, or the same amount from either individual count. In particular κ=9/20 jointly and κ=2/3 individually give the claimed lower proportions. For the two separate individual counts combined, charge each high-period prime at most once across both signs, yielding

    liminf_X (G_+(X)+G_−(X))/X ≥ 1.3616−κ

where each G counts actual integer rows good for its corresponding sign at height cutoff κX log X and both known Wieferich primes. At κ=4/3 the right side exceeds 0.0282, so at least one fixed sign has upper proportion exceeding 0.0141. More precisely all these strict decimal margins follow using the strict inequalities (F). Because every n≤X has n log n≤X log X, the positive joint relative lower proportion also gives positive lower natural density of rows clearing their own individual height cutoff (9/20)n log n.

These counting estimates are uniform in c; no prime r parameter or initial seed is used. This argument charges at most one actual high-period first hit per prime and thus bypasses the earlier prime-row sparsity cost. The additive +1 error for short periods is harmless at scale X because the corresponding primes necessarily lie below O(X/log X).

The X log X height order is also a genuine barrier for estimates uniform over moving c without a size bound, conditional on the claimed positive lower ordinary-prime density in [Ogarko, Theorem 1.1](https://arxiv.org/abs/2612.36233), take C sufficiently large that there are at least X distinct odd ordinary primes ≤C X log X. Assign one p_n to each n≤X, and choose an odd integer c by CRT with c≡−2^n mod p_n². Then every positive shift row in this entire block already has an ordinary square owner below that height. The constructed c depends on the growing block; this does not rule out extending the cutoff for each FIXED c beyond the scale. Our bounds at fixed shifts still do not exclude isolated high ordinary first hits or unknown Wieferich owners, and do not establish complete squarefreeness infinitely often.


## 8. Fixed-target improvement by a finite Chebotarev support obstruction

The preceding high-period budget counts every prime in the cutoff, a necessary precaution for arbitrary moving shifts. For a FIXED positive odd c>1 we can save a positive proportion of these primes unconditionally by excluding primes that cannot have even a tame contact with either target sign. In particular suppose that c is neither a square nor a cube. Then every prime-height cutoff below can be taken with the following constants, still ignoring unknown Wieferich owners but including the two known ones:

* For either sign individually, a positive lower proportion exceeding 0.0141 of actual integer exponents n≤X avoid all ordinary prime squares p² with p≤X log X.
* For both signs jointly, a positive lower proportion exceeding 0.0051 does so at p≤(3/5)X log X.
* At cutoff p≤(17/10)X log X at least one fixed sign has upper good-row proportion exceeding 0.0196.

These are fixed-target coefficient improvements. They use only ordinary Chebotarev for specific fixed finite fields; no GRH or two-variable Artin density hypothesis is needed. They are still partial ordinary-prime exclusions, not complete squarefreeness.

### A fixed odd Kummer obstruction

For any fixed odd c>1, choose an odd prime ℓ such that c is not an ℓ-th power (for the stated stronger constants take ℓ=3). Consider

    E_ℓ=Q(ζ_ℓ, 2^(1/ℓ), c^(1/ℓ)).

The two Kummer classes of 2 and c over Q(ζ_ℓ) are independent. Indeed, if 2^u c^v is an ℓ-th power there with 0≤u,v<ℓ, valuation at a prime above 2 gives ℓ|u because 2 is unramified in the base and c is odd. Then take a prime q|c whose valuation in c is not divisible by ℓ; the ramification index above q in the base is 1 for q≠ℓ or ℓ−1 for q=ℓ, prime to ℓ. Its valuation gives ℓ|v. Thus [E_ℓ:Q]=ℓ²(ℓ−1). Away from the finitely many ramified and coefficient primes, the primes p that are 1 mod ℓ, for which 2 is an ℓ-th power modulo p but c is not, have natural relative density 1/ℓ². This follows from Chebotarev: among the ℓ² translations over Q(ζ_ℓ), take zero first coordinate and the ℓ−1 nonzero second coordinates. This subset is conjugacy-stable. Since −1 is an ℓ-th power for odd ℓ, neither c nor −c then belongs to the subgroup generated by 2 modulo p.

Consequently the upper density of possible tame-contact primes for either sign or for the joint menu is at most 1−1/ℓ². This alone gives a strict fixed-target improvement over the uniform high-period coefficients in §7 for every independent odd c>1: the high-period cutoff loss at p≤κ X log X becomes at most (1−1/ℓ²)κ X+o(X), for the joint as well as the single-sign problem. All short-period counts remain bounded as before.

### Additional quadratic exclusion and the constant for nonsquare noncube c

Suppose now c is nonsquare and not a cube, and write L=Q(ζ_8, sqrt c). Its degree is eight because an odd positive nonsquare c has squareclass outside those of −1,2,−2. The event p≡1 mod8 and (c/p)=−1 excludes both signs (2 and −1 are squares modulo p), and has relative density 1/8 by Chebotarev. In the single-sign problem, also use the p≡7 mod8 class: 2 is square, and the relevant target −εc is nonsquare at exactly half the primes of this class. Therefore the quadratic exclusion for each fixed sign has relative density 1/4.

The cubic obstruction from E_3 has density 1/9. For intersections, the maximal abelian subfield of E_3 is Q(ζ_3): its commutator contains the full pair of Kummer translations, since conjugation by a cyclotomic lift with multiplier −1 acts by −1, so the commutator with a translation is multiplication by −2, invertible modulo 3. Hence E_3∩L is either Q or Q(ζ_3). If trivial, the quadratic and cubic events are independent by finite Chebotarev in the compositum. This gives overlap 1/72 in the joint problem and 1/36 for either sign individually.

If the intersection is Q(ζ_3), then the squareclass of c is 3. Indeed the quadratic subfields of L have squareclasses generated by −1,2,c, and c is positive odd; containing the quadratic field Q(sqrt(−3)) forces its positive squarefree part to be 3. On the cubic obstruction p≡1 mod3. Quadratic reciprocity gives (c/p)=+1 when also p≡1 mod8, but (c/p)=−1 when p≡7 mod8. Thus the joint quadratic exclusion has no overlap with the cubic event. For either sign individually the overlap occurs in at most the p≡7 mod8 class, and has density at most (1/4)(1/9)=1/36: E_3 and Q(ζ_8) are linearly disjoint by the same maximal abelian intersection argument. This proves in both cases that the union of excluded prime events has density at least

    joint: 1/8+1/9−1/72=2/9,
    either sign: 1/4+1/9−1/36=1/3.

The upper relative density of all possible contact primes is therefore at most 7/9 jointly and 2/3 for each sign separately. This upper bound ignores any further restrictions of the actual cyclic subgroups or Wieferich status and hence is valid for the ordinary primes we need to count.

### Transfer to actual rows at larger coefficients

The short-period preliminary good proportions of §7 were >0.4718 jointly and >0.6808 for either sign. When true period p d_p>2X, each ordinary p contributes at most one integer hit across both signs. At prime-height cutoff P=κX log X, Chebotarev upper contact densities as above and PNT give the total high-period budgets at most ((7/9)κ+o(1))X for the joint sign menu, and ((2/3)κ+o(1))X for one sign. These are upper bounds on actual usable primes, not expected numbers of hits. Accordingly the margins are at least 0.4718−(7/9)κ jointly, and 0.6808−(2/3)κ individually, both strictly improved by using the exact comparisons in §7. At κ=3/5 and κ=1 these yield the first two stated positive lower proportions. For the sum of good counts of the separate signs, use the original individual preliminary lower bounds twice and charge each high-period prime at most once across the two signs, hence lower sum proportion at least 1.3616−(7/9)κ. At κ=17/10 this exceeds 0.0393, so at least one fixed sign has upper relative good proportion exceeding 0.0196.

All these constants are at the same X log X order of height, but are larger than the universal constants because c is fixed. They exploit an actual multiplicative obstruction at each excluded prime. Nothing here controls the high ordinary first hits above the improved constant times X log X, or unknown Wieferich owners, so none gives complete squarefreeness for fixed independent c.
