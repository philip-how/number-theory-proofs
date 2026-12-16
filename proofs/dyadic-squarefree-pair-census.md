# Certified simultaneous squarefreeness of \(2^n-1\) and \(2^n+1\) through \(n=1500\)

Of the 1,500 positive exponents tested, **765** are certified to have both signs squarefree, **641** are ruled out by an explicit prime square, and **94** remain unclassified by this audit. The largest certified exponent is **1498**. There are 407 odd and 358 even certified exponents. Through \(n=1061\), the certified positive exponents reproduce all 608 entries in [OEIS A262978's table](https://oeis.org/A262978); there are another 157 certified exponents above that range. We do not use the OEIS classification as a premise.

The [program](../code/certify_dyadic_squarefree_pairs.py) and [three outcome lists](../data/dyadic-squarefree-pairs-1500.txt) are included. An unclassified exponent may still have both signs squarefree. This is finite evidence, not an infinitude theorem or a solution of a remaining case of Erdős #1102.

## Positive certificates

Write \(n=2^a u\) with \(u\) odd. The factors of \(2^n+1\) at layer level are \(\Phi_{2^{a+1}d}(2)\) for \(d\mid u\), where \(\Phi_j\) is the \(j\)-th cyclotomic polynomial. The minus sign follows from \(X^2-1=(X-1)(X+1)\): its layers are \(\Phi_d(2)\) for \(d\mid u\), together with the plus-side layers for the exponents \(u,2u,\ldots,n/2\). The program computes the layer integers by exact division. For \(n=2u\), \(u\) odd, it additionally splits the plus layer using the identity
\[
  2^{2u}+1=\big(2^u-2^{(u+1)/2}+1\big)
                 \big(2^u+2^{(u+1)/2}+1\big).
\]
It takes the GCD of the layer with the first factor and uses the complementary quotient, allowing the two large residual factors to be certified separately.

Within each layer the program takes explicit integers from the [November 29, 2026 Cunningham main tables](https://homes.cerias.purdue.edu/~ssw/cun/pmain1126a.txt) as **untrusted divisor hints**. It accepts a hint only when it divides the remaining integer exactly. It does not trust the tables' primality or cofactor labels. Each resulting part, including every nontrivial remainder, must pass FLINT's [proved primality test](https://flintlib.org/doc/fmpz/fmpz_is_prime.html), not a probable-prime test. Finally the complete prime lists must multiply to the original signed integers exactly and have no repeats within either list. These final checks make a positive certificate independent of the completeness of the Cunningham data or any exhaustive Wieferich-prime search.

## Negative witnesses

For each \(n\) the program tries every odd prime divisor of \(n\) and the two candidates 1093 and 3511. It records `n:p:sign` only after verifying \(2^n+\mathrm{sign}\equiv0\bmod p^2\) by direct modular exponentiation. The check certifies exactly the rejections reported; it does not assume this is a complete list of possible witnesses.

## Reproduction

Install `python-flint==0.9.0` (the run used FLINT 3.6.0). Give the downloaded [Cunningham release](https://homes.cerias.purdue.edu/~ssw/cun/pmain1126a.txt) to `python code/certify_dyadic_squarefree_pairs.py pmain1126a.txt` as its single argument. The release input SHA-256 was `5a917968983744c9eaba595a553b4867952e06ee1ad78eb5dc30c8cb3d278670`. The three-line text output has SHA-256 `0e057abd22b806623e5d4f1092f6a1bce87d1472d8fb416ce22397373f43659e`.

*AI-assisted computation and write-up. The factoring data are due to the [Cunningham Project](https://homes.cerias.purdue.edu/~ssw/cun/index).*
