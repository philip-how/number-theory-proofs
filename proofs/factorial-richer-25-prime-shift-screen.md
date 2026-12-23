# Exact searches for shifts with 24 and 25 prime factors

AI-assisted finite computation, 23 December 2026. This expands the [previous 20–23-prime shift search](factorial-richer-23-prime-shift-screen.md), with exact integer modular computations. It is not a proof of a squarefree-infinitude or all-good shift.

## A complete finite rich-factor search

Consider effective shifts \(c=dq\), where \(d\) is a product of at least 23 distinct primes from 5 through 139 and \(q\) is one extra prime from 149 through one million. There are 32 permitted base primes, hence exactly
\[
 \sum_{j=23}^{32}\binom{32}{j}=43,081,973
\]
base products. The [lower multiplier generator](../checks/factorial-rich-24-prime-shift-screen.cpp) covers \(q\le200,000\) (17,950 primes); the [upper multiplier generator](../checks/factorial-rich-24-prime-shift-extension.cpp) covers \(200,000<q\le1,000,000\) (60,514 primes). The term "local" below refers to the finite prefix mask at primes through 1009, rows at most 300. The internal-prime condition at every factor prime is exact and permanent, as in the previous construction.

| Multiplier range | Base-factor bank hits | Local prefix passes | All internal-prime checks pass |
|---|---:|---:|---:|
| 149–200,000 | 26 | 2 | 0 |
| 200,001–1,000,000 | 69 | 14 | 7 |

All 43,081,973 bases in each band were enumerated, in deterministic disjoint index segments. Each of the seven positive output candidates was independently verified by the previous [arbitrary-integer exact validator](../checks/factorial-rich-extended-positive-audit.py) with the new base and multiplier bounds; this evaluated 8,166,884 modular recurrences. Six have 24 distinct prime factors, and one has 25. The sorted exact four-column output (columns \(c,d,q,\omega(c)\)) is

~~~text
24427728925219798056602272976150367778098965 34062278445929364827396082231377813785 717149 24
26963365421774829140474478804062473004252365 32850544319885901419822242749430697785 820789 24
27015706389865243261067469337297205927258965 48356055920558247272724370237320995855 558683 24
1555385244696049708399295599185730508354361665 7566612236370335078489852544455511596935 205559 24
4542519168870638930067113022420280919332593317 10425006067639216974769211931206222432849 435733 24
4890936193435732959460252903332825057650771765 5833703517843938295596758206870554808605 838393 24
18025970563662340186294136647474337997644072665 52997452624334708849566301748672821187385 340129 25
~~~

SHA-256: `17cafbe6ad6d69192d8b23b50c2d36828419af46f6785b11e67b2abfd7901707`. These seven are all new relative to the earlier 30 candidates with at most 23 prime factors. No maximality over multiplier bounds outside this exact search or over all possible shifts is asserted.

## Exact exterior prime-square screens and consecutive factorizations

For three of the new shifts, both independent exact recurrences have verified all \(78,498\) primes \(p\le10^6\) and all \(37,550,323,525\) exterior pairs \((p,n)\) with \(1\le n<p\). The shifts have no external square witness in this entire range:

| Fixed effective shift | Distinct factors | Unrestricted consecutive certificate |
|---|---:|---:|
| 4542519168870638930067113022420280919332593317 | 24 | [74 rows](../checks/factorial-c4542519168870638930067113022420280919332593317-rows-74-ecpp.gp) |
| 1555385244696049708399295599185730508354361665 | 24 | [67 rows](../checks/factorial-c1555385244696049708399295599185730508354361665-rows-67-ecpp.gp) |
| 18025970563662340186294136647474337997644072665 | 25 | [69 rows](../checks/factorial-c18025970563662340186294136647474337997644072665-rows-69-ecpp.gp) |

Every row in each indicated prefix was completely factored into distinct primes; PARI/GP 2.17.2 executed each static ECPP checker, including its permanent internal-prime clearance check. The first, second and third files respectively contain 193, 154 and 185 stored primality certificates, with file digests
- `ecc15dfad97acc22f2fcbc6bedb1af5befd5ecb817b5ec3432d20001ea81e088`,
- `b6b66d948c42c11e8e863b8575d2e6f1ff54f25f842dc683b07afcf629f20397`,
- `752c1174d9e975af3fbba1bc04992d510d7fa0d8b71800603a2c543def726d1a`.

In particular the 25-factor shift has the exact factorization
\[
 5\cdot7\cdot11\cdot13\cdot29\cdot31\cdot37\cdot41\cdot43\cdot47\cdot53
 \cdot61\cdot67\cdot73\cdot79\cdot97\cdot101\cdot103\cdot107\cdot109
 \cdot113\cdot127\cdot131\cdot139\cdot340129.
\]
Its two exterior-check outputs are byte-identical, with sorted SHA-256 `35991794bab8b1a68ccfbefd62c1771f074db1340a6f232ac5273221597e37a2`. The first two shifts also independently survived the extension to prime cutoff 1,500,000 at every exterior row. Other generated candidates have additional screens in progress; no survivor status is asserted until those finish.

Two positive rejected-shift witnesses already verified by a separate integer recurrence modulo the prime cube are listed as \((c,p,n,(n!+c)/p^2\bmod p)\):

~~~text
4890936193435732959460252903332825057650771765 40189 38184 3519
27015706389865243261067469337297205927258965 17159 8341 2026
~~~

Both have exact valuation two, so those two shifts are not all-good. A further exact prefix improvement at the earlier 21-factor shift 240537955151424498277660849213402209265 reaches [83 consecutive rows](../checks/factorial-c240537955151424498277660849213402209265-rows-83-ecpp.gp), 194 stored ECPP certificates, SHA-256 `858fa68a612bd3dbae354a81cfbf647c828bb4ad619d6324fbcb45814023ddc1`. Its former blocked row-80 remaining composite splits into primes 49635545777218349276277481969 and 1153911113203305409310736159363471619302899024861578061; the earlier factor 37386361 and known factors complete the row.

## An exact vectorized residue recurrence with independent base-p verification

The new [wrapped-product AVX-512 direct checker](../checks/factorial-rich-avx512-wrapped-screen.cpp) evaluates eight prime lanes in parallel, with a supported upper prime cutoff 20,000,000. For each lane let \(M=p^2\), \(0\le f<M\) and \(1\le n<p\). The quantities \(M,f,n\) are exactly representable as binary64 numbers at this cutoff. The floating reciprocal estimate of \(fn/M\), using round-to-nearest binary64 multiplications and reciprocal, has absolute error strictly less than one: the relative error is bounded by a fixed small multiple of \(2^{-53}\) and the quotient is less than \(p\le20\,000\,000\). Truncating the approximate nonnegative quotient therefore differs from the exact integer floor by at most one. Write it \(q_0\). The true signed remainder \(fn-q_0 M\) lies in \([-M,2M)\), within the signed 64-bit range. The integer lane multiplies compute only the low 64 bits of each product; their subtraction modulo \(2^{64}\), interpreted as signed, nonetheless equals this true remainder even when the individual products overflow 64 bits. Add \(M\) if negative and subtract \(M\) if at least \(M\). This yields the exact value \(fn\bmod p^2\). Floating point is used only to estimate a quotient; the final residue and comparison are exact integer operations.

The independent [base-p digit AVX-512 checker](../checks/factorial-rich-avx512-padic-screen.cpp) maintains \(f=a+pb\). At multiplication by \(n\), it divides \(an\) by \(p\) to obtain quotient \(q\) and new digit \(a\), then replaces \(b\) by \((bn+q)\bmod p\). Each estimated quotient is corrected by the same exact one-step integer rule. Neither of these products can overflow 64 bits at the supported cutoff. These are two different recurrences, one for the entire residue and one for its two digits. The prime lists are produced by the same exact sieve. Both checkers preserve ordering of the first witness by ascending prime and then ascending row, even within an eight-lane batch.

Each executable's self-test reproduced 1,600,000 randomized arithmetic steps against an independent 128-bit integer remainder, including near the 20-million prime cutoff. Direct and digit implementations matched the previous scalar screen on 100,000 and a nonzero range 2,000,000–2,010,000. They agreed on a 2,700,000–2,710,000 range above the old direct product limit, and reproduced the two known exact-square witnesses at primes 1408417 and 1861897 in narrow subranges matching the scalar checker.

## Reproduce

The following commands build the two multiplier domains, run disjoint base-index segments, then independently audit the output. The last segment stops at the total number of bases even if its requested endpoint is larger.

~~~sh
g++ -O3 -std=c++17 -fopenmp factorial-rich-24-prime-shift-screen.cpp -o g139low
g++ -O3 -std=c++17 -fopenmp factorial-rich-24-prime-shift-extension.cpp -o g139high
for a in 0 8000000 16000000 24000000 32000000 40000000; do
  b=$((a+8000000))
  ./g139low 1 $a $b > low-$a.txt
  ./g139high 1 $a $b > high-$a.txt
done
cat high-*.txt | sort -n > family139.txt
python factorial-rich-extended-positive-audit.py family139.txt 139 23 200001 1000000 1
g++ -O3 -std=c++17 -mavx512f -mavx512dq -mavx512vl factorial-rich-avx512-wrapped-screen.cpp -o vd
g++ -O3 -std=c++17 -mavx512f -mavx512dq -mavx512vl factorial-rich-avx512-padic-screen.cpp -o vp
./vd test
./vp test
./vd family139.txt 0 1000000 > direct139.txt
./vp family139.txt 0 1000000 > padic139.txt
cmp <(sort direct139.txt) <(sort padic139.txt)
~~~

The final two commands reproduce the entire seven-candidate screen once run to completion; only completed, matched segments are claimed in this note. Compilation uses hardware AVX-512 intrinsics and standard floating round-to-nearest, not fast-math assumptions. Every certificate and congruence screen is finite. Neither unrestricted prime-square exclusion nor a global fixed-shift solution is claimed.


**Additional exact replay.** The candidate `24427728925219798056602272976150367778098965` (24 factors) now passes the independent direct and base-p full all-row screen through one million together with the matching rejection of `27015706389865243261067469337297205927258965`. Their sorted combined output digest is `0a0a1fea2d3d7c881cb4d23597730a93a00843123a765c4672047563b0e3f529`. The remaining candidate `26963365421774829140474478804062473004252365` passes the exact direct all-row screen through one million (sorted digest `995a7b74bfbbdbb3f7d0a06bce48de9e34be01f9317938246c936fa7b6940879`), with independent replay pending. Thus four of the seven new candidates are confirmed by both independent scans, including the 25-factor shift, two have independently verified exact square witnesses, and one passes the direct scan. The two earlier 24-factor survivors' independent tail subranges 1,000,000–1,250,000 and 1,250,000–1,500,000 have matching output digests `9cc1c55a81fe3e897e4f4c11c1fa7690f83f050d3396193ac0b1577ee1430e7e` and `a2170b31055ac8cb3bd2c7443bac8d57b0ca56930dd1d2d4bd9d7f182f7015` respectively, with no hits. No claim beyond the given complete cutoffs.


**Completed independent full replay.** All seven candidate screens are now complete. The final candidate `26963365421774829140474478804062473004252365` independently passes all exterior rows through one million, completing the result: **five survivors of seven**, both exact recurrence methods agree on the two exact-square witnesses, and the five survivors include the 25-factor shift and four 24-factor shifts. The combined sorted output digest (same hit and survivor records and overall coverage line in both methods) is `33673320fbdb8c4c0df4dd71c54f4bbbde8d62562764db05fe2a6aaeb5d7b458`. The 37 distinct candidates from this and the three earlier richer families therefore have 19 all-row survivors at one million, including the one 25-factor shift, four 24-factor shifts and two 23-factor shifts. The two earlier 24-factor survivors also both pass the additional independently replicated segment 1,500,000–1,750,000 at every possible exterior row (sorted output digest `5b7778634f0955c8033f57222b3e81aa50d49046bdb874a3c88ad8aeb0b41d41`). The full latter two-million replay is not claimed here.


**Complete targeted two-million tail replication.** Both 24-factor shifts 4542519168870638930067113022420280919332593317 and 1555385244696049708399295599185730508354361665 also pass the entire all-row exterior tail (10^6<p\le2\cdot10^6) in both independent AVX-512 recurrences: 70,435 primes, 105,363,356,464 prime-row pairs, zero hits for these two shifts. All four successive segments matched. Their combined sorted output digest is `3ff71c5ba29daaec82bee2136228a00f9b19a3ea2d1fc0f33900b2f7119a1d7c`. This establishes the complete two-million-prime cutoff for these two shifts, not for the other three new survivors.

**Further exact prefix certificates (23 December).** The 21-factor internally clear shift `240537955151424498277660849213402209265` now has [85 unrestricted consecutive rows](../checks/factorial-c240537955151424498277660849213402209265-rows-85-ecpp.gp): 201 stored ECPP certificates, exact SHA-256 `6c6a3752c5f9fdec3f6d177c854aacddfd3f0800ba080ddbc5c8a6742d4d060f`. The blocked row 84 residual of 78 digits splits into the two primes `3290155777307454064318200295410719` and `71467441750207564121402508979469886284099053`. The 24-factor shift `1555385244696049708399295599185730508354361665` independently reaches [68 consecutive rows](../checks/factorial-c1555385244696049708399295599185730508354361665-rows-68-ecpp.gp), 156 certificates, SHA-256 `84cbd1503cd76b8b9446756f2510502f7b08aeabbbb59a8b09f0a107362b3dee`. These static ECPP files include permanent internal-prime checks; no assertion on rows beyond each prefix.

### Base bank through 149, completed

With 33 base primes from 5 through 149, the mode-1 bank scans the 58,115,146 distinct products of at least 24 base primes, each multiplied by one extra prime in the specified range. The [lower AVX-512 generator](../checks/factorial-rich-149-bank-avx-lower.cpp) covers 17,949 primes from 151 through 200,000 (seven bank hits, zero local passes, zero valid; first 23 million bases were covered by the scalar recurrence). The [upper generator](../checks/factorial-rich-149-bank-avx-upper.cpp) covers 60,514 primes from 200,001 through one million (44 bank hits, 15 local passes, six internally clear). The two lower runs overlap one boundary basis, which had zero bank hits and is counted once. No maximum outside these finite searches is asserted.

The six upper candidates (one already known) are:

```
6992475992507539276801441997404044626143930651493 24077198780064456102394960375884651576322247 290419 26
237651986366920515981591604889941464068965898765 950467276310788067292407143302557077828345 250037 25
52487524905594049984739708937197586176574678065 74900964390887666065993742409583874308535 700759 25
1018740455614375379052813303701078146134722435065 1250554491069423308286590252152297354427615 814631 25
18025970563662340186294136647474337997644072665 52997452624334708849566301748672821187385 340129 25
110663255686053124360074415161105540837088566365 118640526014759541147276113775238824132965 932761 25
```

The first four have exterior witnesses `(p,n)=(20173,18605),(64333,60405),(51767,45609),(29803,11762)` respectively, all exact valuation two, checked with both full direct and base-p recurrences and a separate modular p³ computation. The last is a new 25-factor survivor through **one million** at every exterior row, independently confirmed by both AVX-512 recurrences. It and all other positive new candidates also pass an independent exact Python internal-prime and local-mask verification. Thus 20 of the 42 distinct candidates from the expanded richer searches now survive the one-million cutoff, including two 25-factor shifts; the 26-factor candidate has a known square. No higher-prime clearance follows.

Further complete factorization certificates: first 88 rows for `240537955151424498277660849213402209265` ([ECPP](../checks/factorial-c240537955151424498277660849213402209265-rows-88-ecpp.gp), 209 primality certificates, SHA-256 `88229e5cb28d10ac15ed2e89afb8b3bbb3b672044a6d9a7f14066373bb7fcb75`); first 76 rows for `4542519168870638930067113022420280919332593317` ([ECPP](../checks/factorial-c4542519168870638930067113022420280919332593317-rows-76-ecpp.gp), 199 certificates, SHA-256 `4599d5fdfc0f84effbe91ee3d337bc33b7f6086aea17a2d40b92e02d38bf2780`). Both exact static programs executed successfully and their committed bytes match. Finite certificates only.

The newly found second 25-factor survivor `110663255686053124360074415161105540837088566365` also has [75 consecutive exact squarefree factorial rows](../checks/factorial-c110663255686053124360074415161105540837088566365-rows-75-ecpp.gp), with 206 stored ECPP primality certificates and SHA-256 `d2d011092d391a18886f6e8566a0fc5193f8f8fa34e3021758098e5b103a3c7e`. Its exact certificate ran successfully and committed bytes matched. The next row remains outside this published prefix.

### Base bank through 151, completed

The [lower 151-bank generator](../checks/factorial-rich-151-bank-avx-lower.cpp) with 34 base primes, at least 25 selected, scans 77,663,192 bases times 17,948 single extra primes in 157 through 200,000. It gives two bank hits, zero local passes, zero valid candidates. The [upper generator](../checks/factorial-rich-151-bank-avx-upper.cpp) scans the same bases with 60,514 single primes from 200,001 through one million: 22 bank hits, two local passes, two valid including the earlier rejected 26-factor shift. The one new candidate is

```
606064281781320388172222035930304998814537823865 2222596501363562774988620617824745212626155 272683 26
```

The exact Python audit verified every internal-prime recurrence and local filter; both independent AVX-512 direct and base-p all-row tests confirm survival through one million exterior primes. This is the first 26-factor survivor in these expanded finite searches (21 of 43 distinct candidates survive through one million). The [64-row ECPP certificate](../checks/factorial-c606064281781320388172222035930304998814537823865-rows-64-ecpp.gp) contains 154 primality certificates; SHA-256 `25751e433570782612047f691597fefd733323e49acb32049b49eeb45a5abb8d`. The earlier new 25-factor survivor `110663255686053124360074415161105540837088566365` independently passes the whole tail from one million through two million in both algorithms (70,435 primes and 105,363,356,464 prime-row pairs, zero hits). None of these finite bounds excludes larger square owners.

The 26-factor survivor's unrestricted exact prefix now extends to [77 consecutive squarefree rows](../checks/factorial-c606064281781320388172222035930304998814537823865-rows-77-ecpp.gp), with 197 stored primality certificates, verified in PARI/GP 2.17.2. SHA-256 `59e19dd458bd7e364e6ebe103f03fd3a7baa34babb58746f615f9c083cfb7a0c`. No row beyond 77 is claimed in this certificate.

The new 26-factor survivor's latest [79-row ECPP certificate](../checks/factorial-c606064281781320388172222035930304998814537823865-rows-79-ecpp.gp) verifies every row and all 202 stored primality certificates, SHA-256 `773db5a6a74f52287def568785d1614a8ec563730c889a0a8fc5ebc3fd65151f`. This supersedes its 77-row certificate, without an unrestricted assertion past row 79.

**Further exact verification (23 December, 04:00 UTC pass).** The 26-factor survivor `606064281781320388172222035930304998814537823865` also passes the entire exterior tail from one million through two million in both independent direct and base-p AVX-512 recurrences: 70,435 primes, 105,363,356,464 prime-row pairs, zero hits. Its [81-row static ECPP certificate](../checks/factorial-c606064281781320388172222035930304998814537823865-rows-81-ecpp.gp) checks 205 primality certificates and every row, including permanent internal clearance, SHA-256 `44ae40d18518c142c5694f60f7c0b579d2a8abb6be823fe0c014f237c56a3e26`. The earlier 24-factor shift `4542519168870638930067113022420280919332593317` has an [80-row static ECPP certificate](../checks/factorial-c4542519168870638930067113022420280919332593317-rows-80-ecpp.gp), 215 stored certificates, SHA-256 `c5da4befd5a3a7a44e68a4218c8530075227823a0e43241db41d1b6a152ffb4a`. Its prior row-77 79-digit residual split into primes `4963569775536151886909209593971831` and `1250276679042331285300385608173402497899835569`. Both static programs executed successfully and committed bytes matched. These are exact finite advances, not a fixed-shift infinitude result.

### Base bank through 157, completed

With 35 base prime factors and at least 26 selected, the [lower AVX-512 generator](../checks/factorial-rich-157-bank-avx-lower.cpp) exhausts 102,875,128 distinct base products with 17,947 multiplier primes in 163 through 200,000, producing three bank hits and one internally clear/local-filter candidate. The [upper generator](../checks/factorial-rich-157-bank-avx-upper.cpp) uses the same base sets and 60,514 multiplier primes from 200,001 through one million, with eleven bank hits and no local-filter pass. The sole new positive internal candidate is

```
146034480156653761850318230796233414243761541890587713 1954501387323551023867636960748335910753396708789 74717 27
```

Its internal-prime checks were independently verified by exact Python arithmetic. Both exterior all-row algorithms find the same square witness at `p=8191,n=8093`; a separate exact reduction modulo p³ gives residue 75009393758, nonzero but divisible by p². Thus this 27-factor candidate is not all-good. The expanded rich search now has 44 distinct candidates, 21 of which survive the full one-million exterior cutoff; the largest surviving factor count remains 26 within this search. No maximality outside these finite ranges is claimed.

### Further exact certificates and first 163-bank candidate

The new 25-factor survivor and the earlier 24-factor survivor now have separate unrestricted [81-row ECPP certificates](../checks/factorial-c110663255686053124360074415161105540837088566365-rows-81-ecpp.gp) and [81-row ECPP certificates](../checks/factorial-c4542519168870638930067113022420280919332593317-rows-81-ecpp.gp), respectively. They store 224 and 218 primality certificates; SHA-256 values are `3ac818f3bd72570d03a0239805cc91f08f8f455d752619b6f4cc38a2c121e684` and `872ca2d61a53d4c5abe75dd860113002173a0015e1e2f7f011a1700832ea0fcd`. Both were verified by executing the static GP program and checking committed bytes.

The first valid internal candidate from the upper 163-bank search (36 base primes, at least 27 selected, single multiplier above 200,000) has 28 distinct prime factors:

```
11618706606310410911672333625395163110109431839260207313 12309216737641909085650044152201193459613362643471 943903 28
```

Exact Python verification checked 1,936,873 internal recurrences. Both independent exterior algorithms reject it at `p=34679,n=9134`; the residue modulo p³ is 18388259196890, which has exact valuation two. This is an additional rejected candidate, not a completed census of the upper 163 bank.

The [lower 163-bank generator](../checks/factorial-rich-163-bank-avx-lower.cpp) completed all 135,142,796 bases with 17,946 extra primes, one bank hit, zero local passes and zero valid new candidates. The [upper generator](../checks/factorial-rich-163-bank-avx-upper.cpp) has 60,514 multipliers. In its first 70,000,000 bases there were four bank hits, one local pass and the single valid candidate displayed above, independently rejected. The remaining 65,142,796 upper-bank bases were outside this completed checkpoint.

**Completed 163-bank upper scan (23 December, 04:30 UTC pass).** All 135,142,796 base products with 60,514 multiplier primes are now covered, verified from disjoint completed ten-million-base segments and the final 5,142,796-base segment. There were exactly four bank hits, one local pass and one valid internal candidate (the 28-factor value above), which fails at the explicitly checked exterior square witness. No additional candidate occurs after the first 70 million bases. The earlier bounded upper result is therefore now a complete census in this specified finite bank. There are 45 distinct rich candidates in the completed expanded searches, of which 21 survived the full one-million cutoff, with 26 the largest surviving factor count in these searches. No global maximality or infinite claim.

### Base bank through 167 and exact subtree skipping

The [lower generator](../checks/factorial-rich-167-bank-avx-lower.cpp) uses 37 base primes from 5 through 167, at least 28 selected, and 17,945 possible multiplier primes from 173 through 200,000. All `176,142,312 = sum_{j=28}^{37} binom(37,j)` base products were enumerated in disjoint completed index intervals. There were zero bank hits, zero local passes and zero valid new candidates. The associated [upper generator](../checks/factorial-rich-167-bank-avx-upper.cpp) uses 60,514 multipliers above 200,000; its full result is not yet asserted.

The optimized code is exact. Along a recursive base-selection branch it maintains, for each prime p_j, the product of selected primes excluding p_j reduced modulo p_j; multiplication by a newly selected p_i changes this residue modulo p_j unless i=j. This is the same bank index as (d/p_j) mod p_j for every selected p_j. The full 37-prime product fits 217 bits (all products with the scanned multiplier fit 256 bits), so the tree has no overflow-pruned leaves. At vertex (i,k) the exact remaining leaf count is `ways[i][k]=ways[i+1][k]+ways[i+1][k+1]`, with terminal value one exactly when k≥28. A requested index interval may skip a subtree only if its entire leaf interval precedes the start; traversal order is unchanged. AVX-512 ternary logic immediate 0x80 is bitwise AND of its three operands, so grouped intersections produce precisely the same candidate bitset as individual intersections and early zero termination. The optimized implementation matched the original 163-bank implementation byte-for-byte on both a disjoint high-index million-base segment and the million-base segment containing the known 28-factor candidate. CPU time in the former benchmark fell from 9.33 to 3.54 seconds (including skipped traversal). These are finite computational results only.

### Seventeen fixed shifts screened from two million to three million

The [17-shift exact input](../checks/factorial-rich-tail-2m-to-3m-input.txt) combines the 13 previously screened survivors, two 24-factor shifts, the new 25-factor shift, and the 26-factor shift. Each had independently cleared the full two-million exterior cutoff prior to this extension. The [wrapped-residue filter checker](../checks/factorial-rich-avx512-wrapped-filter-screen.cpp) and the [independent base-p-digit filter checker](../checks/factorial-rich-avx512-padic-filter-screen.cpp) completed all ten 100,000-prime-cutoff segments in `(2,000,000,3,000,000]`. Their outputs were byte-identical for each segment. Independently enumerating primes and summing p−1 verified the [segment counts](../checks/factorial-rich-tail-2m-to-3m-segments.txt): 67,883 primes and 169,557,175,460 prime-row pairs, shared by the 17 candidates. Sixteen survive every exterior prime-square test through three million, including the main 101-row shift and the 26-factor survivor. The new 25-factor shift fails:

```
c = 110663255686053124360074415161105540837088566365
p = 2393161, n = 1382040
(n!+c) mod p^3 = 4613951177091852178 = 805618*p^2
```

The exact depth-two witness was independently confirmed by an ordinary arbitrary-integer factorial recurrence modulo p³ and primality testing p. Thus the 25-factor shift is not all-good, despite its 81 completely squarefree initial rows and its prior two-million exterior clearance. This rejection does not contradict later squarefree values.

The new per-lane lossless filter uses three 64-bit masks. For each exact target residue mark its six-bit chunks at bit offsets 0, 6 and 12 in the respective masks. An exact match necessarily sets all three bits, so a failed mask test excludes all targets with no false negatives. A passing test only triggers the existing exact integer residue comparisons, preserving first-witness ordering. No probabilistic hypothesis is used. Both earlier 1.6-million-step residue selftests passed and both implementations matched their original unfiltered versions on a sample tail range and two known rejection witnesses. On one 17-shift sample the measured user CPU times were 0.702→0.446 seconds (wrapped) and 1.050→0.504 seconds (base-p). The full scans use the same exact recurrence as previously; all results are finite cutoff statements only.

**Completed 167-bank upper scan.** The upper generator has now completed all 176,142,312 base products against 60,514 multipliers, in the same disjoint deterministic index segments. There were precisely two bank hits, zero local passes and zero valid new candidates. Hence neither multiplier range of the fully specified 167-prime base bank produces a new 29-or-more-factor internally clear candidate. No statement is made beyond these finite bounds.

### Sixteen surviving shifts extended to four million

In the 05:00 UTC continuation the [16 shifts surviving through three million](../checks/factorial-rich-tail-3m-to-4m-input.txt) were tested with the two exact filtered recurrences over all primes and every possible row in `(3,000,000,4,000,000]`. The ten segment outputs matched byte-for-byte; independent prime enumeration verified the [segment counts](../checks/factorial-rich-tail-3m-to-4m-segments.txt), 66,330 primes and 232,030,505,666 prime-row pairs. One additional actual square witness is found at the earlier 23-factor shift:

```
c = 3016302457180156669634249798138452152803765
p = 3203359, n = 1501367
(n!+c) mod p^3 = 8909565349070311131 = 868251*p^2
```

An independent arbitrary-integer factorial recurrence modulo p³ and exact prime check agree, so this too has valuation exactly two. Fifteen candidates remain clear through four million, including the main 102-row shift and the 26-factor candidate. Again this is only a finite exterior cutoff.

The [interleaved wrapped checker](../checks/factorial-rich-avx512-wrapped-interleaved-screen.cpp) and [interleaved independent digit checker](../checks/factorial-rich-avx512-padic-interleaved-screen.cpp) perform two independent groups of eight prime lanes. Each group preserves its own factorial recurrence and exact hit masks. For every `n < min(all batch primes)` all valid lanes are active; the remaining iterations apply exact active-lane masks. Candidate rejections are applied after the full batch in increasing prime order, and each lane stores its first row, so the same first-witness ordering holds even when a candidate hits in multiple groups. Neither interleaving nor the all-active optimization changes the integer residues or any exact comparison. Both pass all 1.6-million elementary residue checks, and matched the original filters on known rejection witnesses, a full small-prime screen, partially filled groups and empty prime intervals. In one sample interval containing the witness above, CPU times for wrapped and digit checks changed from 0.695s and 0.757s to 0.390s and 0.580s, respectively. These optimized versions are used for subsequent exterior cutoff extensions.


### Fifteen surviving shifts extended to five million

The [15-shift input](../checks/factorial-rich-tail-4m-to-5m-input.txt) was independently screened by both interleaved exact recurrences through every possible exterior row over the ten consecutive prime cutoff segments in `(4,000,000,5,000,000]`. The outputs matched byte for byte in every segment. Independent prime enumeration and exact summation of p−1 confirm the [segment counts](../checks/factorial-rich-tail-4m-to-5m-segments.txt): 65,367 primes and 294,094,983,480 prime-row pairs per shift. All fifteen remain clear, including the main 102-row shift and the 26-factor survivor. No claims about primes above the cutoff or fixed-shift squarefree infinitude follow.


### Fifteen surviving shifts extended to six million

The same [15 fixed shifts](../checks/factorial-rich-tail-5m-to-6m-input.txt) passed the complete exterior tail `(5,000,000,6,000,000]` at every possible row. Both exact interleaved modular recurrences produced byte-identical outputs on every one of the ten consecutive segments. Independent prime enumeration and summation of p−1 verify the [segment counts](../checks/factorial-rich-tail-5m-to-6m-segments.txt): 64,336 primes and 353,794,209,810 prime-row pairs per shift. All 15 candidates survive, including the 102-row shift and 26-factor survivor. Primes above the cutoff remain uncontrolled.
