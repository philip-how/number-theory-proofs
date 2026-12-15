# Exact finite check for powerful values of $2^n\pm1$

A positive integer is **powerful** if every prime dividing it occurs to exponent at least two; by convention 1 is powerful. The attached certificates reproduce the finite dyadic classification in [Patrick White’s Erdős #936 working report](https://www.erdosproblemaday.com/report/936).

| Family | Powerful values for $1\le n<1000$ |
|---|---|
| $2^n-1$ | $n=1$: $1$ |
| $2^n+1$ | $n=3$: $9=3^2$ |

For every other row, the [witness table](../code/dyadic-powerful-witnesses.json) gives a prime $p$ with $p\mid 2^n\pm1$ and $p^2\nmid 2^n\pm1$. The [verifier](../code/verify-dyadic-powerful.py) checks row coverage, the two exceptions, both divisibility conditions, and **proved** primality using [FLINT](https://flintlib.org/doc/fmpz/fmpz_is_prime.html), not its probable-prime routine. It verified 1,996 rows using 273 distinct primes under Python 3.12 and python-flint 0.9.0. Witness discovery used a small-prime sieve, Lucas–Lehmer where applicable, and candidates from the [Cunningham Project](https://homes.cerias.purdue.edu/~ssw/cun/) via [Chai Wah Wu’s reformatted tables](https://github.com/postvakje/Reformatted-Cunningham-Project-tables). No factor tables or network access are needed at verification time.

From the repository root:

```sh
python -m pip install python-flint==0.9.0
python code/verify-dyadic-powerful.py
```

**Analytic complement.** [Dave Goel’s preprint, Corollary 3.3](https://hexagonmath.org/pdf/2612.02373v1), states that each of $a^n-1$ and $a^n+1$ has an exponent-one prime for every $a\ge2$ and $n\ge1000$. This cutoff, taken together with the verified finite check, gives exactly $1$ and $9$ in the two dyadic families over all positive exponents. The global conclusion uses Goel’s spectral-height bound; this note does not independently rederive it or claim a new finite classification.

Powerfulness and squarefreeness are different. Finding one prime dividing to exponent one rules out powerfulness, but does not rule out a different prime dividing to exponent two or higher. This does not resolve Erdős #1102 or classify the factorial families in #936.
