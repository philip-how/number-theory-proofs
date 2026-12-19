# Signed factorial occupancy after removing the forced lag-four collisions

*AI-assisted diagnostic for isolated prime-square witnesses of shifted factorials. The finite census is exact; no extrapolation from it is used as a proof.*

For an odd prime \(p\), group the rows \(1\le n<p\) by \(n!\) in the signed unit quotient \((\mathbb Z/p^2\mathbb Z)^\times/\{\pm1\}\). Let \(\Delta_p\) be the number of rows minus the number of classes occupied. This counts consecutive repetitions within each class, rather than all unordered pairs. The unit class contains \(1!\); let \(t_p\) count the other rows in this class. These are the actual square witnesses for \(n!+1\) or \(n!-1\) at the prime \(p\).

## Removing deterministic edges

The existing [gap analysis](factorial-gap-root-average.md) uses
\[
       \prod_{i=1}^4(n+i)+1=(n^2+5n+5)^2.
\]
For \(p>5\) split in \(\mathbb Q(\sqrt5)\), the two roots of the quadratic modulo \(p\) give two forced opposite-sign edges \(n\longleftrightarrow n+4\). Both starts are physical: the excluded residues \(0,-1,-2,-3,-4\) give respectively \(5,1,-1,-1,1\), none zero modulo \(p>5\). The edges are disjoint for \(p>11\), since a root difference of four would force \(16\equiv5\bmod p\). No edge meets the anchor \(1!\) for \(p>11\), since the marker at \(n=1\) is 11. These forced edges are successive within their signed classes: a putative intermediate row would be within two positions of one endpoint, whereas gaps one and two cannot give a signed collision modulo \(p^2\) (the positive consecutive product is too small).

Write \(e_p=2\) at the split primes \(p>5\), zero at the others, and set \(\Delta_p^\ast=\Delta_p-e_p\). The two edges at 11 form a chain; contracting them also removes exactly two rows. For \(p>11\) write \(a_p\) for the number of forced edges in the signed unit class. Contracting all forced edges leaves the unit class with exactly \(1+t_p-a_p\) vertices. Since those edges are disjoint and do not meet the anchor, \(2a_p\le t_p\). Hence
\[
           t_p-a_p\le\Delta_p^\ast,\qquad
           t_p\le\Delta_p^\ast+\min(2,\Delta_p^\ast).
\]
A forced edge can itself be in the target class; one example is \(p=11\) and rows 5 and 9. Only an **isolated** square witness with no other target row at its prime is automatically off these edges. The inequality shows that mean adjusted deficit \(o(\log X)\) over \(X<p\le2X\) would force \(o(X)\) total actual target incidences there. By a fixed finite collection of adjacent prime dyads, this would give density-zero affected rows in each fixed linear prime range \(n<p\le A n\). No such mean bound is yet proved.

There is a deterministic localization of the forced vertices. For fixed integers \(a,b\) with \(b>0\), if \(n\) is a start, then \(D=b(2n+5)-2ap\) satisfies \(D^2-5b^2\equiv0\bmod p\). For an endpoint use \(D=b(2n-3)-2ap\). The integer is nonzero and, if \(p>5b^2\), cannot be a negative multiple of \(p\). Thus \(|D|\ge\sqrt{p+5b^2}\). This excludes forced vertices from the corresponding shifted square-root neighborhoods of \(ap/b\); it does not exclude other actual witnesses there.

## Exact census

The [reproducible JavaScript census](../computations/signed-factorial-occupancy.js) covers all 5,132 odd primes through 50,000 and all 121,008,174 physical rows. The products in its modular recurrence are integers below \(p^3<2^{53}\), so it uses exact integer arithmetic.

| Quantity | Exact count |
| --- | ---: |
| Signed occupancy deficit | 10,274 |
| Forced lag-four edges | 5,106 |
| Adjusted signed deficit | 5,168 |
| Successive pairs with gap at most \(\lfloor\log p\rfloor\) | 5,103 |
| Of the preceding pairs, at gap four | 5,096 |
| Target rows other than \(1!\) | 13 |

The seven remaining short repeats have gaps \(3,3,5,6,7,7,7\). The last target in this range occurs at \(p=4931,n=4929\). The prime-average adjusted deficit here is \(5168/5132\simeq1.007\). The unadjusted figure of about two repeats per prime therefore includes approximately one deterministic repeat per prime; it should not be compared directly to an independent uniform occupancy model. The data do not provide an asymptotic bound and do not rule out further isolated hits.
