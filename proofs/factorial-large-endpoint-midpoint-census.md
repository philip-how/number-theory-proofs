# Exact noncanonical factorial-square census at endpoints and midpoints

*AI-assisted computational note. This checks two finite prime bands, not all possible prime squares of any row.*

For every prime \(1{,}200{,}001\le p\le100{,}000{,}000\), let \(m=(p-1)/2\). The census covers both shifts \(c=\pm1\) in the following noncanonical windows:

| Window | Factorial rows at each prime | Signed row-prime tests | Tame contacts | Square contacts |
| --- | --- | ---: | ---: | ---: |
| Endpoint | \(n=p-1-h,\ 2\le h\le12000\) | 136,033,070,966 | 6,487 | 0 |
| Midpoint | \(n=m\pm h,\ 1\le h\le10000\) | 226,740,680,000 | 11,034 | 0 |

There are 5,668,517 primes. The endpoint counts are 3,234 for \(c=-1\) and 3,253 for \(c=+1\). At the midpoint the lower side gives 2,697 and 2,820, respectively; the upper side gives 2,784 and 2,733. The midpoint counts comprise 5,517 pairs of tame positions. There were 8,217 midpoint marker incidences before filtering on \(p\bmod4\), across 8,191 distinct primes. All center offsets and the two canonical endpoint offsets were deliberately excluded.

## Completeness of the tests

At the endpoint, Wilson's theorem makes the union of the two first-power tests exactly \(p\mid (h!)^2-1\). The actual shift is recovered by checking \(c h!\equiv(-1)^h\bmod p\). At the midpoint put \(A_h=(2h-1)!!\) and \(\sigma=(-1)^{m+1}\). The factorial value at either reflected position is a signed unit mod \(p\) precisely when \(p\mid A_h^2-\sigma4^h\). This follows from \((m!)^2=\sigma\bmod p\), with forward and backward ratios \(A_h/2^h\) and \((-1)^h2^h/A_h\). Thus a single marker \(A_h^4-16^h\), followed by the parity test, identifies the candidates for both reflected positions.

The [GMP checker](../checks/factorial-endpoint-midpoint-census.cpp) forms exact product trees of the markers and of the primes, then prunes branches by gcd. It does not assume that a prime occurs in only one leaf. For the lift, requests for arbitrary factorial prefixes are written as unions of exact product-tree blocks, with the incomplete tail multiplied directly. The endpoint lift uses \((p-1)!\) and its short complement; the midpoint lift uses \(m!\) and its two transfer products. Every actual candidate is then verified again using its **own** \(n!\bmod p^2\), with a different block length. There were 6,487 and 11,034 of these alternate-prefix checks, respectively. Direct modular loops separately checked a deterministic sample of 65 endpoint base prefixes and 79 midpoint base prefixes, plus 545 absent-candidate spot checks in each run. The `--audit` mode additionally compares the entire answer to direct modular factorial recurrences on small prime bands. It was used both below a single product block and across product block boundaries.

    g++ -O3 -std=c++17 -fopenmp factorial-endpoint-midpoint-census.cpp -lgmpxx -lgmp -o factorial-census
    OMP_NUM_THREADS=6 ./factorial-census 1200001 100000000 12000 endpoints.csv
    OMP_NUM_THREADS=6 ./factorial-census 1200001 100000000 10000 midpoint.csv --midpoint

The [endpoint candidate CSV](../data/factorial-endpoint-nondegenerate-12000-prime100m.csv) has SHA-256 `d927749ed7669e1bcaca6087c96bdb4dbef7d900215ff64a5d99dcfe48e6d84d`. The [midpoint candidate CSV](../data/factorial-midpoint-offsets-10000-prime100m.csv) has SHA-256 `78dbf3618f802d9aac0b76057607f0abb3d3602239bacc644a595f0f799fbdee`. The arithmetic extends the numerical test in the [earlier endpoint note](factorial-endpoint-batch-census.md); the midpoint marker is also used in the [physical midpoint proof](factorial-physical-midpoint-square-witnesses.md). Neither rectangle is an exhaustive set of potential square owners for its factorial rows.
