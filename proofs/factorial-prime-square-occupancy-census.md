# Factorial residue collisions modulo prime squares through one million

*Exact finite computation. It does not establish any asymptotic collision estimate or a square witness at a prescribed fixed translate.*

For each of the 78,497 odd primes \(p\le10^6\), evaluate the unit residues \(n!\bmod p^2\) at every \(1\le n<p\). Also evaluate the late block \((p+1)/2\le n<p\) separately. Count an unordered collision for each pair of **distinct** indices with the same residue.

| Prime range | Primes | Full rows | Full unordered collisions | Late unordered collisions |
|---|---:|---:|---:|---:|
| 3–100 | 24 | 1,034 | 6 | 0 |
| 101–1,000 | 143 | 74,924 | 82 | 14 |
| 1,001–10,000 | 1,061 | 5,659,208 | 498 | 115 |
| 10,001–100,000 | 8,363 | 448,651,778 | 4,197 | 1,082 |
| 100,001–300,000 | 16,405 | 3,255,094,172 | 8,142 | 1,982 |
| 300,001–1,000,000 | 52,501 | 33,840,842,408 | 26,121 | 6,554 |
| **Total** | **78,497** | **37,550,323,524** | **39,046** | **9,747** |

Only one fibre contained three indices: \(23!,42!,72!\) are all congruent to \(6237\bmod 107^2\). There were no larger fibres. The exact full deficit from injectivity is thus 39,045, one less than the pair count. At the late indices there were 18,775,161,762 rows and the deficit is exactly the pair count. The maximal number of full collision pairs at one prime was six, attained at \(202099\) and \(740801\).

For orientation only, if the residue at each index were an independent uniformly random unit modulo \(p^2\), the expected full and late unordered collision counts would be respectively \((p-2)/(2p)\) and \((p-3)/(8p)\). Their sums over these primes are about 39,246.11 and 9,811.23. This is a null comparison, not an independence claim for factorials.

## Data, checks, and a conditional analytic target

The [source](../data/factorial-p2-occupancy.cc) performs exact integer multiplication modulo \(p^2\) and groups equal residues by their full keys. It compares full collision counts, maximum fibres and deficits against independent sorted grouping at every odd prime below 1000 and at every 1001st tested prime in each scan. The checks use the native recurrence, not modular floating point. The two main scan intervals were \([3,300000]\) and \([300001,10^6]\).

The [compact per-prime table](../data/factorial-p2-collision-pairs-through-1m.txt) lists two decimal digits per odd prime in increasing order, the first for full pairs and the second for late pairs. Ignore line breaks. The stripped stream has length 156,994 and SHA-256 `0b491a30248482bb2a7d4a1348003c3398b5e8b82f9705ce20fe7bd73d6be8f0`. The source reproduces the table, for example:

~~~sh
c++ -O3 -Wall -Wextra data/factorial-p2-occupancy.cc -o factorial-occ
./factorial-occ 3 1000000 > occupancy.csv
~~~

Let \(U_p\) be the full unit image size and \(\Delta_p=(p-1)-U_p\). The finite CRT fraction of integer shifts avoiding every **unit-block** square hit from odd primes \(p\le Y\) is \(\prod_{3\le p\le Y}(1-U_p/p^2)\). Relative to the odd-prime Mertens product, the exact factor at \(p\) is
\[
 \frac{1-U_p/p^2}{1-1/p}=1+\frac{1+\Delta_p}{p(p-1)}.
\]
Thus the ratio has a finite positive limit if and only if \(\sum_p\Delta_p/p^2<\infty\). In this case the finite avoidance fraction is asymptotic to a positive constant divided by \(\log Y\). The analogous factor for the late block, relative to the square root of the Mertens product, differs from 1 by \(O((1+\Delta_p^{\rm late})/p^2)\), with the reciprocal-deficit term positive up to the summable \(O(p^{-2})\) correction. This gives the conditional scale \(1/\sqrt{\log Y}\) for late avoidance under summability of the late deficits. The measured finite avoidance fractions at \(Y=10^6\) are about \(0.10695572\) and \(0.33024695\), respectively.

No deficit summability is proved. Even these conditional Haar/finite-CRT statements would not imply that an individual prescribed squarefree integer shift is hit at infinitely many primes. The [unconditional image lower bound](factorial-residues-prime-power-girth.md) and the [growing moving-shift construction](factorial-growing-exact-depth-witnesses.md) address different questions.
