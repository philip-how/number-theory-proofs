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
