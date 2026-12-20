# Exact square-divisor census for short factorial prefixes

*Finite computational certificate, December 2026. The prime cutoff is not a claim that the remaining shifted factorials are squarefree.*

An exact GMP batch sieve checked all signs \(c\in\{1,-1\}\), all \(2\le n\le12{,}000\), and every prime \(p\le100{,}000{,}000\) for \(p^2\mid n!+c\). The complete [CSV of the 13 hits](../data/factorial-prefix12000-prime100m.csv) is in \((n,p,c)\) order. There are no new square hits in the rectangle beyond the known small ones.

| Prime band | Primes | Row/prime/sign triples covered | \(+1\) square hits | \(-1\) square hits |
|---|---:|---:|---:|---:|
| \(p\le7{,}000{,}000\) | 476,648 | 11,438,598,704 | 7 | 6 |
| \(7{,}000{,}000<p\le100{,}000{,}000\) | 5,284,807 | 126,824,798,386 | 0 | 0 |
| Full rectangle | 5,761,455 | 138,263,397,090 | 7 | 6 |

The [earlier census](factorial-square-census.md) tested all physical indices below each prime through seven million for the positive shift menu; at larger primes its canonical midpoint/endpoint scan covered particular indices only. The present certificate complements those results, covering the full short prefix and both signs through the larger prime bound. The two-dimensional data should not be read as a scan of **all** \(n<p\) through a hundred million.

## Batch certificate

Fix the sign, let \(Q\) be the squarefree product of the tested primes, and let \(B=\prod_{n=2}^{12{,}000}(n!+c)\). Compute
\[
           H=\gcd(Q,B),\qquad
           R=\gcd\bigl(H,(B\bmod H^2)/H\bigr).
\]
The integer remainder is divisible by \(H\). Precisely the primes occurring at least twice in \(B\) divide \(R\); in particular a prime-square hit in one shifted factorial must lie in \(R\). This same gcd operation on an individual row gives its exact square-owner list. If \(R=1\), the entire rectangle for that sign is already certified without scanning any individual residue pair. More generally a product tree could descend with the candidate primes for repetition in each node's subproduct; the reference implementation simply revisits the rows for which there are candidate primes.

The product certificate at the root can be formed in quasi-linear bit complexity in the sum of the log sizes of the row entries and prime product, up to logarithmic factors, using balanced multiplication and fast gcd. Thus in a square-free aggregate band the root computation uses \(\widetilde O(P+N^2)\) bit operations for a prefix through \(N\) and prime cutoff \(P\), rather than \(N\pi(P)\) modular steps. This is a complexity claim about the root certificate, not a worst-case bound on the reference program's optional direct profiling.

For **each** sign in the high prime band the repeated-prime product \(R\) was exactly 1. The tame product \(H\) had 1,895 prime factors at shift \(+1\) and 1,812 at shift \(-1\). An independent direct modular scan at every prime in \(H\) confirmed those counts, found exactly one tame contact per such prime for that sign, and confirmed that none of their lift digits was zero. The lower prime band had 9,759 tame pairs at \(+1\) and 9,642 at \(-1\); scanning the extracted tame support verified all 13 reported square hits. The gcd certificate accounts for every other tested prime, including primes that never occur even to first power. Separate exact multiplication modulo \(p^3\) at the 13 listed pairs verified that all have valuation exactly two.

## Reproduction

Use the [C++/GMP batch verifier](../checks/factorial_square_prefix_batch.cpp). The direct verification path uses 128-bit integers for modular multiplication.

    g++ -O3 -std=c++17 checks/factorial_square_prefix_batch.cpp -lgmpxx -lgmp -o factorial-prefix
    ./factorial-prefix --test
    ./factorial-prefix 12000 1 7000000 --profile > low.csv
    ./factorial-prefix 12000 7000000 100000000 --profile > high.csv
    cmp low.csv data/factorial-prefix12000-prime100m.csv
    test ! -s high.csv

The prime range is open at its lower bound and closed at its upper bound. The self-test compared the gcd approach to direct enumeration on 70 overlapping small rectangles, agreeing on all 205 hit records with repeats between tests counted. The optional profile compares the candidate-square result to full modular recurrence on the tame support. The published CSV SHA-256 is `7ab30a34acaf5176fe2fa55a096cb26c7eea9200b2a94d1712910d3d86688957`. The full verification took approximately 91 seconds for the low band and 150 seconds for the high band on the run used here.

No part of this computation excludes an owner prime greater than the stated cutoff, or tests factorial indices beyond the stated prefix.
