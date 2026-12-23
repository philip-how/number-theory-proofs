# Richer fixed factorial shifts: 20 to 23 distinct prime divisors

AI-assisted finite certificate, 23 December 2026. This extends the [all-row exterior screen](factorial-rich-shifts-allrow-exterior-screen.md) by searching for fixed shifts with substantially more small distinct prime factors. The new shifts have permanent internal-prime clearance. The prime cutoff remains finite; no claim of an all-good or infinitely-often-squarefree fixed shift is made.

## Exact rich-factor search

Write c=d t, with d squarefree and all its primes between 5 and G. The first generator uses G=103, requiring at least 19, 20 or 21 distinct factors of d for one, two or three additional prime factors of t respectively. Additional primes start at 107. The upper cutoffs for these three multiplier families are 5,000,000, 10,000 and 2,000 respectively. The second generator uses G=109 and at least 20 prime factors of d, with one additional prime between 113 and 5,000,000.

For a prime p dividing a squarefree c, internal square clearance at every n≥p is equivalent to absence of c/p modulo p from the factorial image {0!,1!,…, (p−1)!} modulo p, by Wilson's identity (as proved in the earlier finite-sieve note). The bitset construction checks this condition for each prime dividing d simultaneously, then checks the multiplier primes exactly. It also imposes exterior clearance for primes p≤1009 through row min(2p−1,300). All candidate products are computed in explicit 256-bit arithmetic; the finite parameter domains fit this precision. The candidate counts are:

| Base G | Minimum number of base factors | Extra multiplier factors | Output candidates |
|---:|---:|---:|---:|
| 103 | 19 | 1 | 15 |
| 103 | 20 | 2 | 0 |
| 103 | 21 | 3 | 0 |
| 109 | 20 | 1 | 13 |

The two nonempty families overlap in exactly two shifts, giving 26 distinct positive shifts. An independent Python arbitrary-integer audit directly evaluated all internal factorial recurrences modulo p², checked factor products and primality, and verified the stated initial exterior conditions. It completed 81,719,266 and 53,228,310 recurrence steps for the two nonempty families, respectively.

## Exterior cutoff through one million at every row

Every candidate was tested at all rows 1≤n<p for every prime p≤1,000,000, including 37,550,323,525 prime-row pairs in each algorithm. The two independent exact scans, using direct p² recurrence and separate base-p digit arithmetic, gave matching sorted first-witness and surviving-shift records.

Exactly **13 of the 26 distinct shifts survive**. All 13 rejected shifts have an actual exterior square witness with valuation exactly two, independently checked by computing the relevant factorial modulo p³. The survivor set consists of five shifts with 20 distinct prime factors, seven with 21, and one with 23.

The 23-factor survivor is
```
3016302457180156669634249798138452152803765
```
with factorization
```
5 · 11 · 13 · 17 · 23 · 29 · 31 · 43 · 47 · 53 · 59 · 61
· 67 · 71 · 73 · 79 · 83 · 89 · 97 · 101 · 103 · 109 · 1396691.
```
It is permanently free of internal square factors, and every possible exterior square factor has prime greater than one million. A [static ECPP certificate](../checks/factorial-c3016302457180156669634249798138452152803765-rows-69-ecpp.gp) independently verifies every row 1≤n≤69 with 181 stored primality certificates and permanent internal clearance, SHA-256 `5a8511b076dd9ca587926a42085752d1e6fbacc9c136d1173cf8c45bfc2517b6`. Row 70 remains unresolved. This assertion involves every factorial row for the stated prime cutoff, not a fixed prefix. No global maximality or record claim is made.

The 20-prime shift 300317111715189037349265434148618365 also survives, and its [static unrestricted ECPP certificate](../checks/factorial-c300317111715189037349265434148618365-rows-79-ecpp.gp) verifies all 1≤n≤79 exactly with 194 stored primality certificates and permanent internal clearance. Its residual at row 80 contains the prime 1,542,289,132,277 and a further unresolved 81-digit composite. The SHA-256 of the static GP certificate is e58c8fed7ac7f5510ba53dd8211f7611e80856b479f763b24e7efef9457112b5. This does not improve the prior 93-row certificate at a different shift; it is a separate high-factor candidate. A further 21-factor survivor, 240537955151424498277660849213402209265, has a [73-row static ECPP certificate](../checks/factorial-c240537955151424498277660849213402209265-rows-73-ecpp.gp) with 162 stored certificates and permanent internal clearance, SHA-256 `b7ba1c6074f0db71ef7c25643c1dbc5ed9f151ad13a6a18d442d04cc787b16f2`. Row 74 remains unresolved.

## Reproduction

[Generator G=103](../checks/factorial-rich-20-prime-shift-screen.cpp), [generator G=109](../checks/factorial-rich-21-prime-shift-screen.cpp), [independent positive candidate audit](../checks/factorial-rich-extended-positive-audit.py), [direct all-row decimal screen](../checks/factorial-rich-allrow-decimal-screen.cpp), [independent base-p decimal screen](../checks/factorial-rich-allrow-decimal-padic.cpp), and [prime-cube witness audit](../checks/factorial-rich-allrow-witness-audit.cpp).

From the checks directory, reproduce the families and the sorted union:
```sh
g++ -O3 -std=c++17 -fopenmp factorial-rich-20-prime-shift-screen.cpp -o g103
g++ -O3 -std=c++17 -fopenmp factorial-rich-21-prime-shift-screen.cpp -o g109
./g103 1 > family103.txt
./g103 2 > family103_two.txt
./g103 3 > family103_three.txt
./g109 1 > family109.txt
python factorial-rich-extended-positive-audit.py family103.txt 103 19 107 5000000 1
python factorial-rich-extended-positive-audit.py family109.txt 109 20 113 5000000 1
python - <<'PY'
from pathlib import Path
C={}
for name in ('family103.txt','family109.txt'):
    for row in Path(name).read_text().splitlines():
        C[row.split()[0]]=row
Path('union.txt').write_text('\n'.join(C[x] for x in sorted(C,key=int))+'\n')
PY
g++ -O3 -std=c++17 factorial-rich-allrow-decimal-screen.cpp -o direct
g++ -O3 -std=c++17 factorial-rich-allrow-decimal-padic.cpp -o padic
g++ -O3 -std=c++17 factorial-rich-allrow-witness-audit.cpp -o audit
./direct union.txt 1000000 > direct.out
./padic union.txt 1000000 > padic.out
cmp <(sort direct.out) <(sort padic.out)
sort direct.out | sha256sum
./audit direct.out
```

The SHA-256 digests are:
- Family G=103: 42098273029b4d7645a36158d2ef2552a44f4a3dceded53164c2a921744abb3d.
- Family G=109: 34bd07d3dd945491ea0a21f078d9eed1d0bb176fe6629b9b1678e842da8ad6f3.
- Sorted union: 03840c37507b5adf817d3f63903ae376642e76fa7a6bb19919cb4c71fe46c5ff.
- Each sorted all-row scan: 06133e630673eb07164376e29444f46f1180e29a36f6ae2b3ae90b2d26cc927e.

There is no restriction here on larger exterior primes; these finite certificates do not settle either remaining fixed-shift question in Erdős #1102.

## Subsequent exact consecutive extensions

The 20-factor shift at 300317111715189037349265434148618365 has now been certified through **82 consecutive rows**. PARI/GP split the remaining row-80 composite into 407407172931730439811728425980427 and 462165930530629522168997483558267114691151606181, both prime. Together with the earlier exact factor 1542289132277 and the remaining known factors this completes row 80; rows 81 and 82 were then fully factored. The [82-row ECPP certificate](../checks/factorial-c300317111715189037349265434148618365-rows-82-ecpp.gp) verifies all 82 rows, 207 stored certificates, exact distinctness and permanent internal clearance. SHA-256: `ca9be69a315afebc60184678761a881506e55d63589d22d0d3d38af238c81001`.

The 23-factor shift at 3016302457180156669634249798138452152803765 also has a [77-row consecutive ECPP certificate](../checks/factorial-c3016302457180156669634249798138452152803765-rows-77-ecpp.gp), with 202 stored certificates. The previously blocked row-70 composite splits into primes 2262789441114575503296786042465266051 and 1272218009769018168121214804685609180499421. Complete factorizations of rows 71–77 extend the prefix. SHA-256: `bf4705c3daef397eb5b11a72bbfb7da09ad7870bbe85680d6ed5169dd2558998`. Both static verifiers passed PARI/GP 2.17.2 and independent exact row-product and distinctness tests. These are finite prefixes, not proofs of all-good shifts.

**Further certified extensions.** The same 20-factor shift is now certified through [86 consecutive rows](../checks/factorial-c300317111715189037349265434148618365-rows-86-ecpp.gp) (218 ECPP certificates, SHA-256 `f14e9e2b1e3344e0c36d97c4f7d8f455ef0c1463f4c212be5605cf44167f10b6`), and the 23-factor shift through [78 consecutive rows](../checks/factorial-c3016302457180156669634249798138452152803765-rows-78-ecpp.gp) (205 ECPP certificates, SHA-256 `0e28e86ff20dfcfd5749640a17b7a0488401ed7981e3a5ae2660bda88fed5681`). Both static GP checkers passed exact product, distinctness, ECPP and all internal-prime checks. The consecutive bounds at this cutoff are 86 and 78, respectively; later rows remain unconfirmed. The prior 93-row certificate at a different fixed shift remains our longer prefix.


## Further high-richness family and exterior tail (23 December, later pass)

The [G=127 generator](../checks/factorial-rich-23-prime-shift-screen.cpp) searches base products of at least 22 primes from 5 through 127, multiplied by one extra prime from 131 through 5,000,000. Of 2,182,396 bases and 348,482 multiplier primes, 50 base-factor grid hits pass the internal bank, 10 pass the finite prefix screen, and five pass all internal-prime tests. Each has exactly 23 distinct prime factors. The independent arbitrary-integer [positive candidate audit](../checks/factorial-rich-extended-positive-audit.py) checked all five, including 26,258,100 explicit modular recurrences. Their sorted output SHA-256 is `7bf61abdbf56f928d0f71ad2583f040bd225342b94c346c28fcbdef947fe263f`. One overlaps the previous 26 distinct candidates; four are new. The independent exact exterior screens through one million match on all four new candidates (sorted SHA-256 `2dee2b442e8a144b2cef20fd5b20bd9913bdf14c23878c202cc70101d01e50e4`). Three have witnesses with exact valuation two, listed as $(c,p,n,(n!+c)/p^2\bmod p)$:

```
2806651636839826850456582310637205688990365 36587 607 30362
20768406271788360630823524721428758504332733 55987 26396 22517
1715449420586947490433303639235022970723865 694271 557000 583256
```

The fourth is the fixed shift `686217333099781537987111329723686751025765`, whose exact factorization is
```
5 · 13 · 19 · 23 · 29 · 31 · 37 · 41 · 43 · 47 · 59 · 61 · 67
· 73 · 79 · 89 · 97 · 101 · 107 · 109 · 113 · 127 · 43189.
```
It has permanent internal clearance and no exterior square owner with prime at most one million, at any row. A [75-row ECPP certificate](../checks/factorial-c686217333099781537987111329723686751025765-rows-75-ecpp.gp) verifies complete exact products and factor distinctness for every row through 75, with 193 stored primality certificates and the internal-clearance check, SHA-256 `8387917c125c749449a5abe8f5fdfb68bd32ccbbc98b124f5d5df66386a2917a`. Together with the earlier 26 candidates, 14 of the resulting 30 distinct shifts pass the all-exterior screen through one million, two of them with 23 distinct prime factors.

The earlier 21-factor shift `240537955151424498277660849213402209265` now has a [79-row consecutive static ECPP checker](../checks/factorial-c240537955151424498277660849213402209265-rows-79-ecpp.gp), 177 stored certificates, SHA-256 `bf8ab8fc591ae93e25c0fd9a353a907487a887d357a53a58e3f9d6be4cc64588`. The previous blocked row 74 splits into the prime factors `28721091372395418716990497` and `234743671810951691371755799211440077487649804534725640329`; rows 75 through 79 were then completely factored. Both static checkers passed PARI/GP 2.17.2 and independent exact product and distinctness checks.

Separately, the 13 original rich survivors at one million, together with the two earlier shifts with certified prefixes 93 and 85, were tested directly at all possible exterior rows for all primes in the range (10^6<p\le2\cdot10^6). Exactly 70,435 primes and 105,363,356,464 pairs ((p,n)) were evaluated, with 13 of the 15 shifts surviving. The primary all-row output sorted SHA-256 is `e93ac4235079f4c46d56579856bf7f4eb37b524e02f60aee431620bd60b4fc95`. The two actual new exterior hits are:
```
9669477610035410263212802099596704427829 1408417 381304 159710
24876786024893786790419948819665 1861897 1739425 1488563
```
Both witness valuations are exactly two by independent direct arithmetic modulo (p^3). In particular the second shift, despite its unrestricted 85-row prefix, cannot be all-good. The 93-row shift remains free of exterior squares at every row through the new two-million prime cutoff. Of the original 13 rich survivors at one million, 12 survive the new cutoff. The newest 23-factor shift was separately screened through one million only. The independent two-digit recurrence repeated the tail up through 1,500,000 (35,657 primes, 44,524,005,576 pairs, one matching witness and 14 survivors); sorted SHA-256 `d2960c4e322aeb9555b38c3b5b870a8bb67c53ce21211eb05455b331ca6fb508`. The independent base-p replay subsequently finished the entire tail through two million, using subranges 1.5–1.65, 1.65–1.8, 1.8–1.9 and 1.9–2 million. Both exact witnesses matched; combining first-hit records, summing prime and row counts, and intersecting survivor lists reproduced the direct output exactly, including the sorted SHA-256 `e93ac4235079f4c46d56579856bf7f4eb37b524e02f60aee431620bd60b4fc95`. Thus the 105,363,356,464-pair tail result is independently replicated by two exact recurrences.

The extended [direct reciprocal checker](../checks/factorial-rich-allrow-reciprocal-screen.cpp) and [independent base-p reciprocal checker](../checks/factorial-rich-allrow-reciprocal-padic.cpp) accept a lower and upper prime cutoff (strict lower endpoint). They avoid costly division using the integer reciprocal (\mu=\lfloor2^{64}/m\rfloor): for (0\le x<2^{64}), the quotient estimate (\lfloor x\mu/2^{64}\rfloor) lies at most one below the true quotient (\lfloor x/m\rfloor). The single conditional subtraction restores the exact remainder. The stated cutoff (p\le2,600,000) ensures all direct factorial recurrence products fit 64 bits; the reciprocal products use 128 bits. Both algorithms also matched the earlier division-based screen through 100,000, and the segmented nonzero lower-cutoff test agreed. The latest exact positive-witness checks used integer arithmetic modulo the prime cube, separately from these screen loops.

Reproduce the new family using:
```sh
g++ -O3 -std=c++17 -fopenmp factorial-rich-23-prime-shift-screen.cpp -o g127
./g127 1 > family127.txt
python factorial-rich-extended-positive-audit.py family127.txt 127 22 131 5000000 1
grep -v '^3016302457180156669634249798138452152803765 ' family127.txt > family127-new.txt
g++ -O3 -std=c++17 factorial-rich-allrow-reciprocal-screen.cpp -o rdirect
g++ -O3 -std=c++17 factorial-rich-allrow-reciprocal-padic.cpp -o rpadic
./rdirect family127-new.txt 0 1000000 > new.direct
./rpadic family127-new.txt 0 1000000 > new.padic
cmp <(sort new.direct) <(sort new.padic)
```
For the tail use the 13 `survivor` decimal c values from the earlier union output plus shifts `138639817875610655890691436317` and `24876786024893786790419948819665`, with dummy remaining columns `1 1 0`. Run the two programs on that list with bounds `1000000 2000000` or the independently repeated subrange. No prime cutoff gives an infinite or global all-good result.
