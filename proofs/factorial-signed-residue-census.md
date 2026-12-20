# Signed factorial collisions modulo prime squares

*AI-assisted proof and computation. A collision compares two factorial residues, not two prescribed fixed translates. Neither the finite data nor the randomized model gives an asymptotic collision law for the true residues.*

For a prime \(p\), a signed collision is a triple \((n,m,\sigma)\), \(2\le n<m<p\), \(\sigma\in\{1,-1\}\), with \(m!\equiv \sigma n!\pmod{p^2}\). The census includes every prime \(11\le p\le400000\) and all such indices.

| Prime interval | Primes | Factorial rows | Same sign | Opposite sign | Opposite sign at gap four |
| --- | ---: | ---: | ---: | ---: | ---: |
| 11–40,000 | 4,199 | 79,162,251 | 2,028 | 6,334 | 4,177 |
| 40,001–100,000 | 5,389 | 375,215,093 | 2,749 | 8,105 | 5,376 |
| 100,001–200,000 | 8,392 | 1,255,187,492 | 4,172 | 12,605 | 8,370 |
| 200,001–300,000 | 8,013 | 1,999,890,275 | 3,970 | 11,974 | 8,006 |
| 300,001–400,000 | 7,863 | 2,749,378,691 | 3,886 | 11,867 | 7,866 |
| **Total** | **33,856** | **6,458,833,802** | **16,805** | **50,885** | **33,795** |

The same-sign deficit (number of rows minus number of distinct unsigned values \(n!\bmod p^2\), summed over primes, without identifying \(a\) and \(-a\)) is 16,804; the difference from the pair count is one triple fiber. Removing the prescribed opposite-sign gap-four collisions leaves a combined count per prime with sample mean 1.001152 and sample variance 1.008506: the numbers of primes with \(0,\ldots,7\) remaining pairs are \(12522,12333,6249,2083,551,99,17,2\). All row hits are exact integer calculations. Among the other pairs, only \((p,n,m,\sigma)=(17,5,11,1),(63541,556,62984,-1)\) have a mirror also in the census; each is its own mirror.

The [C++ checker](../checks/factorial_signed_residue_census.cpp) lists all pairs and a per-prime summary. Compile with `g++ -O3 -std=c++17 census.cpp -o census` (using the downloaded source as `census.cpp`), and call `./census 11 400000 pairs.csv summary.csv`. The arithmetic loop never multiplies numbers whose product exceeds \(p^3\), and uses full residues as table keys. For 502 sample primes the full list was cross-checked against a sorted-vector computation using a separate 128-bit recurrence. The `--first 11 400000` mode counts the corresponding collisions modulo \(p\); dividing per prime by \(p\), the same- and opposite-sign mean counts in each of the last four bands are both between 0.49995 and 0.50001.

## Exact mirror restrictions

Let \(P_h(x)=\prod_{j=1}^h(x+j)\), \(h=m-n\). The reflected start is \(n'=p-1-h-n\). If both pairs have eligible rows, direct expansion gives
\[
 P_h(n')\equiv(-1)^h\big(P_h(n)-pP_h'(n)\big)\pmod{p^2}.
\]
Thus if a signed collision at \(n\) lifts, its reflected signed collision, with sign \((-1)^h\sigma\), lifts exactly when \(P_h'(n)\equiv0\bmod p\). See also the [even-gap reflection and stationary discriminant budget](factorial-average-residue-multiplicity-resultants.md). Here the sign is unrestricted.

The only nonseparable polynomial \(P_h-\sigma\) over \(\mathbb Q\) for \(h\ge1\) is
\[
 P_4+1=(x^2+5x+5)^2 .
\]
Here is a quick separability check for the other degrees. Center \(P_h\) at \(-(h+1)/2\). Each gap between consecutive real roots contains exactly one critical point by Rolle's theorem and the degree of the derivative. Shifting an interior test point \(t\ge0\) one step outward multiplies its absolute polynomial value by \((t+(h+1)/2)/|t-(h-1)/2|>1\). For even \(h\ge6\), the central extremal magnitude is \(((h-1)!!/2^{h/2})^2>1\), which therefore bounds the magnitude below in each other gap. For odd \(h\ge5\), the magnitude at \(t=1/2\) in the central-adjacent gap is at least \(45/32>1\) (the \(h=5\) value, increasing as outer factors are added), and the same outward comparison works. The remaining critical values are immediate: the \(h=2\) value is \(-1/4\), \(h=3\) has \(\pm2/(3\sqrt3)\), and \(h=4\) has \(-1\) and \(9/16\).

For even gap four and opposite sign there are exactly two starts for \(p>11\) when \(5\) is a quadratic residue and none otherwise. The two quadratic roots are exchanged by reflection and both are eligible: excluded endpoint residues substitute into \(x^2+5x+5\) with values having no prime factor above 11. They never both lift to \(p^3\). Indeed, with \(G(x)=x^2+5x+5\),
\[
 G(p-5-n)\equiv G(n)-p(2n+5)\pmod{p^2}.
\]
At a root and \(p>5\), \(2n+5\not\equiv0\bmod p\), so at most one of the two \(G\)-values can be divisible by \(p^2\), as required for a lift to \(p^3\) in \(G^2\).

For any other \(h,\sigma\), a double mirror lift forces \(p^2\mid\operatorname{disc}(P_h-\sigma)\). In fact, if \(F=P_h-\sigma\), translate by \(n\). Its constant coefficient vanishes modulo \(p^2\), and its linear coefficient vanishes modulo \(p\); the discriminant of \(xB(x)\) is \(\operatorname{disc}(B)B(0)^2\). Moreover the exponent in the discriminant is at least twice the number of distinct lifted stationary roots mod \(p\): Hensel-factor \(F\) over \(\mathbb Z_p\) into the coprime blocks for the distinct roots and the remaining factor. Each selected root block inherits the two divisibilities by evaluating the product and its derivative; cross-resultants are units. Each residue class has at most one physical starting index. Because the derivative roots lie between the real roots of \(P_h\), the critical-value formula for the discriminant gives \(\log|\operatorname{disc}F|=O(h^2\log(2h))\). Summing over \(h\le H\) shows that the count of actual nonexceptional starts with both mirrors lifting, across primes \(p\in[X,2X]\), is \(O(H^3\log(2H)/\log X)\). Hence for \(H^3\log(2H)=o(X)\), the gap-four resonance is the sole double-mirror phenomenon in the specified gap range on a density-one set of primes. At depth three or higher it too disappears. The assertion is about two related lifts, not singleton lifts.

A self-mirror can be counted more sharply. Then \(h=2k\) and \(2n+h+1=p\), and the symmetric factor pairs give the nonzero marker
\[
 p^2\ \big|\ (-1)^k((h-1)!!)^2-\sigma 2^h .
\]
Its log size is \(O(h\log(2h))\). Thus the count of self-mirror starts is \(O(H^2\log(2H)/\log X)\), giving density-one exclusion for \(H^2\log(2H)=o(X)\). If \(\sigma=(-1)^k\), the marker splits into coprime odd factors \((h-1)!!\pm2^k\); this rules out this sign for \(h\le(4-\varepsilon)\log p/\log\log p\) at large \(p\). For the other sign an odd divisor must be \(1\bmod4\).

## A comparison law, not a law for the true lifts

Keeping the first factorial trajectory modulo \(p\), replace the multipliers \(i\) by \(i+pU_i\) modulo \(p^2\), with independent uniform \(U_i\in\mathbb F_p\) for \(2\le i<p\). The lift digit relative to \(n!\) is \(\sum_{i=2}^{n} U_i/i\); triangular inversion makes these digits independent and uniform. Group rows by \(\{n!\bmod p,-n!\bmod p\}\), and let \(M_f\) be the size of fiber \(f\). With consistent sign representatives the signed collision count is exactly a sum of birthday equalities, of mean \(\lambda=\sum_f\binom{M_f}{2}/p\). Indicators on disjoint row pairs are independent, and two indicators sharing a row have joint probability \(p^{-2}\). The [Arratia–Goldstein–Gordon local-dependence bound](https://dornsife.usc.edu/larry-goldstein/wp-content/uploads/sites/221/2023/06/AGG-1.pdf) gives total variation \(O(\max_f M_f/p)\) from \({\rm Poisson}(\lambda)\). In fact \(\max_f M_f=O(p^{2/3})\): at least half the successive gaps of a large fiber are at most \(2p/(M_f-1)\), and at each gap \(h\) there are at most \(2h\) starts solving \(P_h=\pm1\bmod p\). The comparison intentionally randomizes the second digits; in particular it does not force the actual gap-four resonance. The finite census, this law, and the short reflected exclusions give no estimate of divergent support mass over all primes or fixed-shift squarefreeness.
