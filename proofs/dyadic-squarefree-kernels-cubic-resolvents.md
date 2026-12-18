# Cubic discriminants and class groups attached to dyadic kernels

*AI-assisted proof note. The underlying construction of an unramified cubic from a cubic field and its quadratic resolvent is classical. These are necessary conditions on squarefree kernels, not exclusions of arbitrary square divisors.*

Write \(z=2^h\), let \(m\) mean the squarefree parity kernel of the relevant integer, and put \(A_\sigma=z^2+(z+\sigma)^2\), \(\sigma=\pm1\).

- For \(z^2+1\) with \(h\ge2\), the cubic \(T^3+3T-2z\) defines a field of discriminant \(-3m\) for \(h\equiv1\bmod3\), and \(-27m\) otherwise. Its quadratic resolvent has discriminant \(-3m\). In particular \(3\) divides the class number of \(\mathbb Q(\sqrt{-3m})\) when \(h\equiv1\bmod3\).
- For \(A_\sigma\) and sufficiently large \(h\), the cubic \(T^3+3T-(4\sigma z+2)\) defines a field of discriminant \(-24m\) for \(h\equiv2\bmod3\), and \(-216m\) otherwise. Its quadratic resolvent has discriminant \(-24m\). In particular \(3\) divides the class number of \(\mathbb Q(\sqrt{-6m})\) when \(h\equiv2\bmod3\), for both limbs.

If \(p^2\) is an actual divisor of any row, \(m\) is equally the parity kernel of the cofactor after removing \(p^2\), so the same class-field restriction applies to that cofactor. The exact criterion does not use residual-order or Fermat quotient distribution.

## Irreducibility and polynomial discriminants

Write \(F(T)=T^3+3T-\kappa\). In the first case a rational root would be integral and satisfy \(T(T^2+3)=2^{h+1}\). Positivity and the power of two force \(T\) to be a power of two; an even \(T\) gives an odd factor greater than one, and \(T=1\) forces \(h=1\). In the second case a rational root gives
\[
                   T^3+3T-2=4\sigma z,
\]
hence an integral point on one of the fixed equations \(T^3+3T-2=bY^2\), \(b\in\{1,2,-1,-2\}\). These curves have effectively finitely many integral points by [Bérczes, Evertse and Győry, Theorem 2.2](https://arxiv.org/abs/1301.7168), since the cubic is separable. This gives effective irreducibility beyond a finite threshold.

The polynomial discriminant is \(-27(4+\kappa^2)\). It is \(-108(z^2+1)\) in the first case, and \(-216 A_\sigma\) in the second case. The quadratic fields have precisely the fundamental discriminants stated above: \(m\equiv1\bmod4\) in the first case, \(m\) is odd in the second, and neither contains a factor of 3, since \(z^2+1\not\equiv0\bmod3\) and \(A_\sigma\equiv2\sigma z\not\equiv0\bmod3\).

## The exact local indices

At an odd prime \(\ell\ge5\) dividing the polynomial discriminant, put \(a_0=\kappa/2\bmod\ell\). Then \(a_0^2=-1\bmod\ell\) and
\[
                    F(T)=(T-a_0)^2(T+2a_0)\bmod\ell.
\]
The simple root lifts. Thus the local cubic algebra is a linear factor times a quadratic algebra, whose discriminant square class is the polynomial discriminant square class (the resultant contributes a square). At such primes the maximal discriminant exponent is one exactly when the parity kernel contains \(\ell\), as in the quadratic resolvent. Away from primes of the polynomial discriminant there is no ramification. At 2, both cubics reduce to \(T(T+1)^2\) and have a simple root, so the same argument applies: the cubic algebra's maximal discriminant has exactly the local quadratic discriminant exponent, zero in the first case and three in the second.

At 3 the polynomial discriminant has valuation exactly three in both cases. Take \(a_0\in\{1,-1\}\) congruent to \(\kappa\bmod3\); the shifted cubic is
\[
                 F(T+a_0)=T^3+3a_0T^2+3(a_0^2+1)T+F(a_0).
\]
The repeated-root form of Dedekind's index criterion says that 3 divides the index precisely when \(F(a_0)\equiv0\bmod9\). If it divides, its index valuation is one, since the original discriminant has valuation three. Since \(F(a_0)=4a_0-\kappa\), the condition is \(\kappa\equiv4\) or \(5\bmod9\). For \(\kappa=2z\) this is \(h\equiv1\bmod3\). For \(\kappa=4\sigma z+2\) it is \(h\equiv2\bmod3\) for either sign. Thus the maximal cubic discriminant has 3-adic valuation one in the indicated classes and three otherwise, proving the exact formulas.

## Class field consequence

The irreducible cubic has negative nonsquare discriminant, so its normal closure \(M\) has group \(S_3\), with the cubic field \(L\) and quadratic resolvent \(K\). The discriminant identity
\[
     |D_M|=|D_K|\,|D_L|^2
     \quad\Longrightarrow\quad
     N_{K/\mathbb Q}\mathfrak d_{M/K}=|D_L/D_K|^2
\]
follows from the permutation representations and the conductor-discriminant formula. Hence \(M/K\) is cyclic cubic unramified exactly in the indicated classes. In the other classes the only ramification is above 3, where the relative cyclic conductor has exponent two by conductor-discriminant. This is the usual cubic construction of class number divisibility; compare the general parametrization of [Kishi and Miyake](https://doi.org/10.1006/jnth.1999.2455). In the two-limb unramified class the two quadratic resolvents, when distinct, give distinct unramified cubic extensions after base change to their biquadratic compositum: the descent actions on the cyclic kernels are given by distinct quadratic characters. Its class group therefore has 3-rank at least two. None of these conditions bounds a generic primitive prime square witness.
