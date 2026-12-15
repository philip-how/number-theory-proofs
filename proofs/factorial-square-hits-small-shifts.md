# Prime-square census for small signed factorial shifts

*Numerical note related to [Erdős #1102](https://www.erdosproblems.com/1102) and [#1073](https://www.erdosproblems.com/1073), December 2026. AI-assisted computation; no priority claim.*

For every prime \(1000<p\le2{,}500{,}000\), the [data](../data/factorial-square-hits-small-shifts.csv) list all triples \((p,n,c)\) with
\[
0<|c|\le1000,\qquad n!+c\ne0,\qquad p^2\mid n!+c.
\]
For these primes \(n\ge p\) is impossible because \(p\mid n!\) but \(0<|c|<p\). Values with \(n<7\) are too small in absolute value unless zero, so it suffices to check \(7\le n<p\).

The scan covered 182,904 primes and 219,696,351,740 factorial steps, initialized at \(6!=720\) for each prime. There are **1,480** triples, with 1,302 distinct primes, 1,047 distinct shifts and 1,480 distinct \((n,c)\) pairs. Of the hits, 754 have \(c>0\) and 726 have \(c<0\). The complete subset with \(|c|\le2\) in this prime window is:

| \(p\) | \(n\) | \(c\) |
| ---: | ---: | ---: |
| 4,931 | 4,929 | −1 |
| 245,183 | 145,814 | −2 |
| 1,086,251 | 97,661 | −2 |

There are no \(+1\) or \(+2\) hits in this prime window. The [separate \(+1\) check](factorial-square-prime-support-transfer.md) covers the primes below the lower cutoff as well.

| Prime window | Events | Uniform-residue baseline |
| --- | ---: | ---: |
| \(1{,}000<p\le100{,}000\) | 984 | 1,012.62 |
| \(100{,}000<p\le1{,}000{,}000\) | 370 | 364.10 |
| \(1{,}000{,}000<p\le2{,}500{,}000\) | 126 | 128.41 |

The baseline is just \(\sum_p2000(p-7)/p^2\), treating each inspected residue as uniform among the \(p^2\) residues. It is not a probability theorem or an estimate of the unobserved tail.

## Reproduction

Compile the [integer scan](../code/factorial-square-hits-small-shifts.cpp) with a GNU-compatible C++17 compiler with unsigned 128-bit integers and OpenMP:
~~~sh
g++ -O3 -std=c++17 -fopenmp factorial-square-hits-small-shifts.cpp -o scan
OMP_NUM_THREADS=4 ./scan 2500000 > hits.csv
~~~

The integer scan sets \(m=p^2\) and \(\mu=\lfloor2^{64}/m\rfloor\). Its product \(x=n((n-1)!\bmod m)\) is formed before reduction, so \(0\le x<p^3<2^{64}\) before reduction. Then \(\lfloor x\mu/2^{64}\rfloor\) differs from \(\lfloor x/m\rfloor\) by at most one and is never larger. A single correction therefore gives the exact modulus. Each nonzero residue within 1,000 of either 0 or \(p^2\) gives its unique signed shift.

An independent complete scan used a binary64 quotient estimate followed by exact integer correction. The magnitude bound on quotient error is less than one because the integer inputs are exactly representable and the true quotient is less than \(p\), and only three rounded operations are needed. Outputs matched byte for byte (integer scan: 2m51s; second scan: 5m29s, four threads each). The published CSV, with the column named `index`, has SHA-256 `b3c23bc344b9c642d872e15f416bfa01c92bce7b009c5e09c4639ee2baf1b358`. A separate direct modular recurrence verified every reported hit and performed an exhaustive reference scan through \(p=3{,}000\) in the same prime window.

## An endpoint and midpoint refinement of the support criterion

For any fixed finite menu of nonzero shifts, the [factorial square-prime support criterion](factorial-square-prime-support-transfer.md) can omit witnesses with \(n\) within \(o(\sqrt n)\) of either \(p-1\) or \((p-1)/2\), without changing its density conclusion. This is a deterministic statement about rows, not an extrapolation from the scan.

Indeed, on a block \(N\le n<2N\), both strips have \(p\asymp N\). Let the width be \(H=o(\sqrt N)\). At the endpoint \(n=p-1-h\), ordinary divisibility alone gives
\[
p\mid c\,h! -(-1)^h
\]
by Wilson's theorem. The integer vanishes only at \((h,c)=(0,1),(1,-1)\).

For the midpoint \(m=(p-1)/2\), put \(A_h=1\cdot3\cdots(2h-1)\) with \(A_0=1\), and \(\chi=(-1)^{m+1}\). Wilson gives \((m!)^2\equiv\chi\bmod p\). At \(n=m+h\) the condition \(p\mid n!+c\) implies \(p\mid 2^{2h}c^2-\chi A_h^2\); at \(n=m-h\) it implies \(p\mid c^2A_h^2-\chi 2^{2h}\). The zero markers have \(\chi=1\) and are confined to \(n=m,c=\pm1\) or \(n=m-1,c=\pm2\), by parity and the odd factors of \(A_h\).

Each exact degenerate line contributes at most \(O(N/\log N)\) possible rows. Taking both fixed choices of \(\chi\) for the midpoint markers, the nonzero integer markers have total logarithmic size \(O(H^2\log(H+2)+1)\) for the fixed menu. Each eligible prime divisor costs \(\gg\log N\) of that size, hence the remaining strips contribute \(o(N)\) rows. Removing these rows and using the existing support proof on the remaining witnesses gives the same threshold. The generic witnesses outside the strips, and fixed-shift squarefree infinitude, remain uncontrolled.
