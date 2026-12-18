# Early prime-square census for \(2^n+3\) and \(2^n-3\)

*Exact finite computation. These data do not bound the asymptotic count of early square hits.*

An early hit is a pair \((p,n)\) with \(p\) prime, \(1\le n<p\), and \(p^2\mid 2^n+c\) for the specified shift \(c\). The exhaustive bound here is \(p\le \mathtt{10000000000}\). The scan checked \(\mathtt{455052509}\) primes \(p\ge5\); the primes \(2,3\) cannot give hits.

| Shift \(c\) | Prime \(p\) | Exponent \(n\) | \((2^n+c)/p^2\bmod p\) |
|---:|---:|---:|---:|
| +3 | 937 | 395 | 434 |
| −3 | 71 | 16 | 13 |
| −3 | 11,213 | 1,463 | 10,261 |
| −3 | 434,977 | 48,364 | 308,290 |

Thus all four valuations are exactly two. Base-2 Wieferich primes in the range were 1,093 and 3,511; the base-3 list was 11 and 1,006,003. In particular there were no common-Wieferich primes in this range. The two individual lists are sanity checks, not new Wieferich bounds.

## Why the search is exhaustive

For \(a\) coprime to \(p\), denote the Fermat quotient by \(Q_p(a)=(a^{p-1}-1)/p\bmod p\). Raising \(2^n\equiv -c\bmod p^2\) to the \((p-1)\)-st power yields \(nQ_p(2)=Q_p(3)\bmod p\) for either sign. If \(Q_p(2)=0\) and \(Q_p(3)\ne0\), neither sign can hit. If both are zero, the criterion does not determine \(n\); the scan separately checks if there is any such prime, and found none. Otherwise there is exactly one candidate in \(0\le n<p\). Ignore \(n=0\) and test each sign by exact exponentiation modulo \(p^2\). There is no discrete-log search or equality test based on floating-point rounding.

The [segmented-sieve and modular-arithmetic source](../data/early-dyadic-square-census.c) reproduces the scan. Run:

~~~sh
cc -O3 -Wall -Wextra data/early-dyadic-square-census.c -o census
./census 5 10000000000
~~~

Independent checks: Montgomery modular multiplication scanned the range through \(2^{32}-1\); the two-digit evaluator was checked against ordinary integer modular division at sampled primes, including in the larger range. Each candidate that passed was independently evaluated modulo \(p^3\) for the last column. The three subranges contained 50,847,532, 152,432,687, and 251,772,290 primes respectively. Their sum equals the independent evaluation of π(10¹⁰) minus the excluded primes 2 and 3. The two evaluators also agreed on an overlapping high interval with 450,686 primes.

## Maximal-length blocks for the finite and ordinary screens

Modulo \(25\) the base-2 order is \(20\). The +3 square hits exactly at \(n\equiv17\pmod{20}\), and the −3 square hits at \(n\equiv7\pmod{20}\). Thus neither sign can have a squarefree run of length \(20\), and no length-\(10\) run can be squarefree for both signs simultaneously.

Combining the early census with direct modular checks at the remaining primes \(p\le n\) gives:

| Scope | Maximum possible length | First block with no \(p^2\) for \(p\le\mathtt{10000000000}\) |
|---|---:|---|
| +3 only | 19 | \(418\) through \(436\) |
| −3 only, positive values | 19 | \(28\) through \(46\) |
| Both signs, positive values | 9 | \(18\) through \(26\) |

Minimality is short: for +3, the conditions modulo 25 and 49 force the start into the classes 18 and 418 modulo 420, since the phase modulo 49 is 17 of period 21. The earlier start 18 fails at exponent 33 by `11²`. For −3 and for both signs, the only earlier start left by `5²` is 8, which fails at exponent 16 by `71²`. The second and third blocks are genuinely squarefree because the square roots of all terms there are below the prime cutoff. The first block has only been screened through the displayed prime cutoff; it is **not** asserted to be squarefree.

For a small independent check of the block starts, use the finite early table and the following integer-only code.

~~~python
from math import isqrt
ps = [p for p in range(2, 437)
      if all(p % q for q in range(2, isqrt(p) + 1))]
early = {3: {395}, -3: {16, 1463, 48364}}
for signs, length in [((3,), 19), ((-3,), 19), ((3, -3), 9)]:
    first = next(a for a in range(2, 419)
                 if all(n not in early[c] and
                        all((pow(2, n, p*p) + c) % (p*p) for p in ps if p <= n)
                        for n in range(a, a + length) for c in signs))
    print(first)
~~~

There is also an unconditional growing-cutoff statement at all three maximum lengths. Apply the [triangular ordinary-prime sieve](ordinary-square-triangular-positive-density.md#polynomials-finite-menus-and-variable-depths) to the corresponding family of consecutive offsets (19 terms for one sign, or 18 terms for the paired-sign block). The displayed starts certify feasibility at all primes through \(D+1\), where \(D\) is the number of terms in the family; no squarefree anchor at all primes is required. Hence the ordinary finite-sieve limit is positive. The transfer to actual starts \(n\le X\) incurs at most \(D X\sum_{p>Y}1/(p\,\operatorname{ord}_p(2))+D\pi(Z)\), for fixed finite screen cutoff \(Y\) and final cutoff \(Z\). Thus the limit is attained when \(Z\to\infty\) and \(Z=o(X\log X)\), and a positive proportion of starts survives up through \(Z=cX\log X\) for sufficiently small fixed \(c>0\). This last assertion excludes only ordinary squares.

For comparison, if there are no supporting common-Wieferich primes, the [early-hit transfer](plus-three-valuation-averaged-squarefree-density.md#exact-local-limit-density-even-without-residual-positivity) makes the same profinite limits the actual squarefree-block densities provided the relevant ordinary early-hit counts are \(o((\log H)L_4(H))\). For a finite family, use the sum of its early-hit counts and the same floor-error bound with the fixed number of offsets. In that conditional statement the 19-term +3 block occurs with positive natural density without requiring a known fully squarefree 19-term anchor. Neither of these asymptotic assumptions follows from this finite census.
