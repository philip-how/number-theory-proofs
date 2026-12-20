# Exact square-divisor census for 200 signed factorial shifts

*AI-assisted computational note. Finite exact computation, not an asymptotic statement.*

For each prime \(7{,}000{,}001\le p\le10{,}000{,}000\), each physical factorial index \(2\le n<p\), and each signed shift \(0<|c|\le100\), the scan tested \(p^2\mid n!+c\), excluding \(n!+c=0\). There were exactly four hits:

| \(p\) | \(n\) | \(c\) | \((n!+c)/p^2\bmod p\) |
|---:|---:|---:|---:|
| 7,401,143 | 1,421,887 | −76 | 3,416,677 |
| 7,607,759 | 6,598,545 | −26 | 2,578,786 |
| 8,817,329 | 1,294,101 | −44 | 6,278,943 |
| 9,317,843 | 71,233 | 93 | 8,625,945 |

All four valuations are exactly two, independently checked by trial-division primality and direct arbitrary-precision multiplication modulo \(p^3\). The scan covered 187,931 primes and 1,596,263,193,323 factorial indices across them. The rectangle comprises 319,252,638,664,600 shift/row/prime slots, of which 563,793 are excluded zeros (\(n=2,3,4\), one shift each per prime). No claim is made about primes outside this interval.

## Exact computation

The two hits tests on the least residue \(f=n!\bmod p^2\) are \(1\le f\le S\) and \(1\le p^2-f\le S\), for shift bound \(S=100\). They give shifts \(-f\) and \(p^2-f\), respectively. The code skips the prefix \(n!\le S\) because \(0<|n!+c|\le 2S<p^2\) on that prefix, but advances the same factorial recurrence through it. There is a standalone scalar implementation. The main run compared entire scalar and vector fibres at 37 primes, including all four witnesses and a reproducible hash sample.

The AVX512 path computes the same residues, not just a first-digit screen. With \(B=2^{52}\), write \(x=fn=x_0+B x_1\) and put \(\mu=\lfloor 2^{76}/p^2\rfloor<B\) for \(p\ge4096\). The code uses \(q=\lfloor(\lfloor x_0\mu/B\rfloor+x_1\mu)/2^{24}\rfloor\), exactly \(\lfloor x\mu/2^{76}\rfloor\). Since \(p<40{,}000{,}000\) and \(x<p^3<2^{76}\), the quotient is either the true quotient or one less. The unsigned low-word subtraction recovers \(x-qp^2\) exactly because it is nonnegative and less than \(2p^2<2^{52}\). One correction yields the least residue. The instructions and intermediate bounds can be inspected directly in the source.

[Source](../checks/factorial-wide-shift-square-census.cpp) · [CSV](../data/factorial-signed-shifts-100-prime7-10m.csv)

Build and run (OpenMP is optional):

    g++ -O3 -std=c++17 -fopenmp factorial-wide-shift-square-census.cpp -o wide
    ./wide 7000001 10000000 100 wide7-10m.csv

Use an additional final argument of --audit to compare complete scalar and vector fibres at every prime. On platforms without the advertised x86-64 vector features the program runs its scalar path. SHA-256: source 0448172b35e8ba75d978df97beb3e2f14d5a44ae4812effd45963a0d81f9a181; CSV cf8fa73702f32b5795a7c2fc650f548f1f9d9a57752c65c00c9d34c28f35e061.
