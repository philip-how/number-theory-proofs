# Ordinary square factors in the first carry bands of \(2^n\pm3\)

*Exact finite computation, December 2026. This supplements the [early fixed \(+3\) census through \(10^9\)](plus-three-early-square-hits.md): here there are two signs and three bands, not just \(0<n<p\).*

Through every prime \(p\le400{,}000{,}000\), the maximum ratio \(p/r\) among prime exponents \(r\) with \(p^2\mid2^r+3\) is
\[
 \frac{301724069}{691760087}=0.43616865828\ldots .
\]
This pair is an ordinary square contact, of exact depth two, with \(\operatorname{ord}_{301724069}(2)=301724068\). There is no assertion about primes beyond the stated range.

## Exact arithmetic and cutoff

For \(p\ge5\) write \(q_p(u)=(u^{p-1}-1)/p\bmod p\). At an ordinary hit \(n\equiv w=q_p(3)/q_p(2)\bmod p\), since the quotient is additive on products and accepts either sign of 3. For \(n=w+jp\) with \(0\le w<p\), its tame test is \(2^{w+j}\equiv\mp3\bmod p\). The tame residue and the Fermat quotient together identify a unit modulo \(p^2\), since \((1+up)^{p-1}\equiv1-up\bmod p^2\). Thus these two tests are necessary and sufficient, and the code confirms each emitted hit with a direct power modulo \(p^2\). The primes 2 and 3 cannot contribute, and the only base-2 Wieferich primes in the enumeration, 1093 and 3511, are not Wieferich to base 3 and hence cannot contribute either.

The [standalone exact checker](../code/plus-minus-three-first-carry-census.js) uses an integral prime sieve and exact BigInt arithmetic for the lift and power tests. It is run with `node plus-minus-three-first-carry-census.js`. The count of processed primes is \(21{,}336{,}324\), excluding 2 and 3. For \(j=0,1,2\) the complete triples \((j,n,p)\) are:

| Value | \((j,n,p)\) |
|---|---|
| \(2^n+3\) | \((0,395,937),(2,17,7),(2,195,83),(2,344,163),(2,691760087,301724069)\) |
| \(2^n-3\) | \((0,16,71),(0,1463,11213),(0,48364,434977),(1,7,5),(1,272,227),(2,20140,8209),(2,87654,40763)\) |

For the plus sign, the only prime exponents in this table are 17 and 691760087. Any higher band has \(n\ge3p\) and therefore ratio at most \(1/3\); this proves completeness of the finite record.

At the record pair, factor
\[
 r-1=2\cdot2003\cdot172681,\qquad p-1=2^2\cdot79\cdot821\cdot1163.
\]
The factors on the right are prime by trial division. Base 5 at \(r\) and base 2 at \(p\) pass the full Fermat powers, and for the distinct prime factors listed in order, respectively, the powers at divided exponents have residues
\[
 (691760086,\ 212900690,\ 43385528),\qquad
 (301724068,\ 170342921,\ 176619357,\ 107296172).
\]
Thus they certify the primalities and the full base-2 order at \(p\). Direct modular powering gives \(2^r\equiv p^2-3\bmod p^2\) and \((2^r+3)/p^2\equiv209486957\bmod p\), certifying exact depth two.
