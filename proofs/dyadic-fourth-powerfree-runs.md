# Exact fourth-powerfree maxima for the −3 sequence and the simultaneous ±3 pair

AI-assisted finite theorem, 21 December 2026. This proves untruncated runs, not infinite squarefree rows. No priority claim.

At fourth power depth the order of 2 modulo 625 is 500: its order modulo 5 is 4 and 5-adic valuation of 2^4−1 is 1, so ordinary lifting gives 4·5³. Direct modular computation gives 2^107 ≡ 3 mod625 and 2^357≡−3 mod625. Thus:
- In the fixed negative sequence 2^n−3, exactly those n≡107 mod500 have a fourth power divisor 625; the maximal fourth-powerfree run is at most 499.
- In the paired family (2^n+3,2^n−3), at least one of the terms has fourth power divisor 625 precisely at n≡107,357 mod500, two bad residues spaced 250 apart; the maximal simultaneously fourth-powerfree run is at most 249.

Attainment: 2^n−3 is fourth-powerfree for **every** n=108,…,606 (499 rows), and **both signs** are fourth-powerfree for n=108,…,356 (249 rows). These are the first possible maximal runs because the interval before the first bad n=107 is shorter than either upper bound. The entire negative set and entire positive paired subset were read as full factor lists from FactorDB's public Solinas tables:
https://factordb.com/?query=2%5En-2%5Ek-1&start=108&count=50&use=n&k=1&format=2
https://factordb.com/?query=2%5En%2B2%5Ek%2B1&start=108&count=50&use=n&k=1&format=2
We varied only the start/count to recover all requested rows. Each listed factor was then independently proven prime by rigorous PARI/GP 2.17.2 isprime, every product checked exactly, and no repeated list factor or multiplicity beyond 3 allowed. The following standalone GP scripts include all the factor data and verify those requirements from scratch; run separately using gp -fq -s 128M < filename, with no errors. Each was actually run, and printed:

[Verifier](../checks/fourth-free-minus-108-356.gp)
VERIFIED sign -1 rows 108 through 356: 249 rows, 1054 factor occurrences, 846 distinct proven primes

[Verifier](../checks/fourth-free-minus-357-606.gp)
VERIFIED sign -1 rows 357 through 606: 250 rows, 1261 factor occurrences, 1040 distinct proven primes

[Verifier](../checks/fourth-free-plus-108-356.gp)
VERIFIED sign 1 rows 108 through 356: 249 rows, 1093 factor occurrences, 827 distinct proven primes

An initial combined run on all 499 negative rows reported 2315 distinct-factor occurrences, 1828 distinct proven primes. Separately:

if(znorder(Mod(2,625))!=500||Mod(2,625)^107!=Mod(3,625)||Mod(2,625)^357!=Mod(-3,625),error("wrong bound"));

The verified full factor lists establish the exact maxima. This note does not claim a fourth-powerfree maximum for the separate positive-sign sequence (whose first full candidate 358–856 fails at n416 because 7⁴ divides 2^416+3). Nor does it claim anything about asymptotic densities. 

## The four-branch simultaneous family: exact maximum 213

The same pass verified the untruncated fourth-powerfree maximum in B=(2^n+3,2^n−3,3·2^n+1,3·2^n−1). Because log_2(3) modulo625 is 107 and the order of 2 is 500, the four bad residue classes where a specified member is divisible by 5^4 are 107,143,357,393 modulo500, respectively associated to −3,+1,+3,−1 (here ±1 refers to 3·2^n±1). The consecutive circular gaps are 36,214,36,214, so a simultaneously fourth-powerfree run has length at most 213. The first possible full-length run is n=144,…,356. The first two members pass there by the paired proof above. The other two members also independently pass throughout that full run: FactorDB source tables https://factordb.com/?query=3%2A2%5En%2B1&start=144&count=50&use=n&format=2 and https://factordb.com/?query=3%2A2%5En-1&start=144&count=50&use=n&format=2 provided factor lists, and Every factor was proved prime via PARI isprime and checked exact products and multiplicity≤3. Standalone GP scripts with full factor data were both actually run successfully:

[Verifier](../checks/fourth-free-triple-minus-144-356.gp)
VERIFIED 3*2^n sign -1 rows 144 through 356: 213 rows, 885 factor occurrences, 708 distinct proven primes

[Verifier](../checks/fourth-free-triple-plus-144-356.gp)
VERIFIED 3*2^n sign 1 rows 144 through 356: 213 rows, 984 factor occurrences, 765 distinct proven primes

This proves exact global (and first) maximum 213 at depth4 for all four branches. The two additional standalone GP scripts and the earlier paired scripts verify attainment. No priority claim.

Final independent GP modular upper-bound run printed "fourth power residue bounds verified" using:
if(znorder(Mod(2,625))!=500,error("order")); if(Mod(2,625)^107!=Mod(3,625)||Mod(2,625)^357!=Mod(-3,625)||3*Mod(2,625)^143!=Mod(-1,625)||3*Mod(2,625)^393!=Mod(1,625),error("residues")); print("fourth power residue bounds verified")

The separate positive single-sequence candidate 858…1356 passes fourth-power screening through p≤20000 but is not fully certifiable from available factorizations: source table gives 1489 distinct listed integers, 441 of which fail GP ispseudoprime and are truly composite unresolved residues. Therefore **no claim of exact fourth-powerfree maximum for single +3** can be made from this candidate. The earlier candidate 358…856 fails because of 7^4 at n416.

As a separate exact lower bound, [a further GP verifier](../checks/fourth-free-plus-1-107.gp) checks all positive-sign rows 1–107 by full factorization and rigorous primality testing. Combined with the certified +3 rows 108–356, this shows the single +3 fourth-powerfree maximal run length lies in [356,499], rather than proving attainment of 499.
