# Exact square-divisor census for 200 signed factorial shifts

*AI-assisted computational note. Finite exact computation, not an asymptotic statement.*

For each prime \(7{,}000{,}001\le p\le30{,}000{,}000\), each physical factorial index \(2\le n<p\), and each signed shift \(0<|c|\le100\), the scan tested \(p^2\mid n!+c\), excluding \(n!+c=0\). There were exactly fourteen hits:

| \(p\) | \(n\) | \(c\) | \((n!+c)/p^2\bmod p\) |
|---:|---:|---:|---:|
| 7,401,143 | 1,421,887 | −76 | 3,416,677 |
| 7,607,759 | 6,598,545 | −26 | 2,578,786 |
| 8,817,329 | 1,294,101 | −44 | 6,278,943 |
| 9,317,843 | 71,233 | 93 | 8,625,945 |
| 10,037,549 | 2,045,191 | 98 | 8,994,648 |
| 11,458,519 | 4,828,562 | −85 | 10,285,671 |
| 12,846,377 | 739,476 | 47 | 1,194,519 |
| 14,650,397 | 8,343,802 | −55 | 826,299 |
| 17,607,119 | 12,679,857 | 46 | 1,217,838 |
| 18,098,519 | 16,272,072 | 69 | 12,270,382 |
| 21,691,517 | 3,748,970 | −44 | 14,110,974 |
| 23,947,969 | 9,835,099 | −6 | 18,186,483 |
| 27,400,357 | 16,819,093 | −85 | 19,683,181 |
| 29,191,583 | 17,753,411 | 40 | 25,492,004 |

All fourteen valuations are exactly two, independently checked by trial-division primality and direct arbitrary-precision multiplication modulo \(p^3\). The scan covered 1,381,211 primes and 25,335,741,732,373 factorial indices across them. The rectangle comprises 5,067,148,346,474,600 shift/row/prime slots, of which 4,143,633 are excluded zeros (\(n=2,3,4\), one shift each per prime). These prime and row totals were also checked by a separate sieve. No claim is made about primes outside this interval.

## Exact computation

The two hit tests on the least residue \(f=n!\bmod p^2\) are \(1\le f\le S\) and \(1\le p^2-f\le S\), for shift bound \(S=100\). They give shifts \(-f\) and \(p^2-f\), respectively. The code skips the prefix \(n!\le S\) because \(0<|n!+c|\le 2S<p^2\) on that prefix, but advances the same factorial recurrence through it. There is a standalone scalar implementation. The runs compared entire scalar and vector fibres at 342 primes, including all fourteen witnesses and reproducible hash samples. The calibration interval 5,003–7,000 compared all 231 prime fibres and found the same 14 hits by both paths.

The AVX512 path computes the same residues, not just a first-digit screen. With \(B=2^{52}\), write \(x=fn=x_0+B x_1\) and put \(\mu=\lfloor 2^{76}/p^2\rfloor<B\) for \(p\ge4096\). The code uses \(q=\lfloor(\lfloor x_0\mu/B\rfloor+x_1\mu)/2^{24}\rfloor\), exactly \(\lfloor x\mu/2^{76}\rfloor\). Since \(p<40{,}000{,}000\) and \(x<p^3<2^{76}\), the quotient is either the true quotient or one less. The unsigned low-word subtraction recovers \(x-qp^2\) exactly because it is nonnegative and less than \(2p^2<2^{52}\). One correction yields the least residue. The instructions and intermediate bounds can be inspected directly in the source.

[Source](../checks/factorial-wide-shift-square-census.cpp) · [CSV, 7–10 million](../data/factorial-signed-shifts-100-prime7-10m.csv) · [CSV, 10–15 million](../data/factorial-signed-shifts-100-prime10-15m.csv) · [CSV, 15–18 million](../data/factorial-signed-shifts-100-prime15-18m.csv) · [CSV, 18–21 million](../data/factorial-signed-shifts-100-prime18-21m.csv) · [CSV, 21–24 million](../data/factorial-signed-shifts-100-prime21-24m.csv) · [CSV, 24–28 million](../data/factorial-signed-shifts-100-prime24-28m.csv) · [CSV, 28–30 million](../data/factorial-signed-shifts-100-prime28-30m.csv)

Build and run (OpenMP is optional):

    g++ -O3 -std=c++17 -fopenmp factorial-wide-shift-square-census.cpp -o wide
    ./wide 7000001 10000000 100 wide7-10m.csv
    ./wide 10000001 15000000 100 wide10-15m.csv
    ./wide 15000001 18000000 100 wide15-18m.csv
    ./wide 18000001 21000000 100 wide18-21m.csv
    ./wide 21000001 24000000 100 wide21-24m.csv
    ./wide 24000001 28000000 100 wide24-28m.csv
    ./wide 28000001 30000000 100 wide28-30m.csv

Use an additional final argument of --audit to compare complete scalar and vector fibres at every prime. On platforms without the advertised x86-64 vector features the program runs its scalar path. SHA-256: source 0448172b35e8ba75d978df97beb3e2f14d5a44ae4812effd45963a0d81f9a181; first CSV cf8fa73702f32b5795a7c2fc650f548f1f9d9a57752c65c00c9d34c28f35e061; second CSV 8dfb7f229081739bab1ab7a1090c850479175213d5251c13d384cef711a7b4ce; third CSV cd39b97429e505c58cc4826746c00c1dca72549782e1a3691669959ee96273b6; fourth CSV 3e7420b63d2731b11bea5e5753a9b0dde5884f529b2916a9edc6669ab2a69283; fifth CSV 4e20661fc1b24b131f194000053da72e3d717e20b86c151b4d6a8025e040b85e; sixth CSV d63892212616bcc35178bf08ee9e6cdecbbed20e9cf5a6788466ef38c401d43d; sixth CSV 4c1aaf1c925511d05bc948582640e3e0a24dfaa830fa2449bd7fe412f7abaccd.
