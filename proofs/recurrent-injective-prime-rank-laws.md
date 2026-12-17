# Recurrent injective laws for prime-rank paths

Suppose an increasing sequence of primes obeys
\[
 p_{n+1}=1+Q_n p_n m_n,\qquad Q_n=2^{s_n+1}.
\]
This is a necessary equation for a prime-rank owner path of the sort arising from Fermat layers; the arguments here require only the displayed equation and primality. They exclude some unbounded, ancestor-dependent \(m_n\)'s, not arbitrary rank covers or isolated Wieferich squares.

## Finite-state obstruction

Fix a memory length \(h\ge1\). Suppose the updates of \((p_{n-h},\ldots,p_n)\) eventually use a finite list of templates selected by a recurrent word: every finite prefix of the tail occurs at arbitrarily late positions. This property passes to each suffix, by considering a longer prefix of the original word.

Choose a sufficiently late anchor \(P=p_j\). Reduce the tuples from \((p_j,\ldots,p_{j+h})\) onward modulo \(P\). The initial tuple has first coordinate zero and all newer coordinates nonzero. Every later tuple has all coordinates nonzero. Suppose each reduced template is injective on the states where that template is used, including the initial state if relevant. Extend each partial injection to a permutation of the finite state space. The real path follows these permutations.

For a finite group of permutations and a recurrent word, let \(R\) consist of the prefix products achieved at arbitrarily late returns with arbitrarily long matches of the initial word. It is nonempty by finiteness. Given \(g,h'\in R\) and a desired agreement length \(L\), take an \(h'\)-return at \(n\) matching at least \(L\) letters, then a \(g\)-return at arbitrarily large \(m\) matching at least \(n+L\) letters. At \(m+n\) the initial \(L\) letters match and the product is \(h'g\). Thus \(R\) is a finite subsemigroup of a group, and contains the identity. A positive identity return would repeat the initial zero-coordinate state at a later all-unit state, a contradiction.

A convenient injectivity test is that for a fixed tuple of newer coordinates, the appended value be injective as a function of the oldest coordinate. Equality of output tuples already forces equality of the newer coordinates.

## Unbounded rules covered by the test

* **Affine oldest coordinate.** The rule \(m=\alpha x+\beta\) works when \(\alpha\) is a unit at the relevant newer tuples, since \(Q_n p_n\) is a unit at the anchor. Both coefficients may depend on the newer primes and be unbounded. This covers \(m=C\prod_{i=0}^h p_{n-i}^{e_i}\) with \(e_h=1\) and a fixed nonzero scalar \(C\) per template.
* **Fractional-linear oldest coordinate.** For \(m=(\alpha x+\beta)/(\gamma x+\delta)\), suppose that all coefficients are integral at the anchor and \(\alpha\delta-\beta\gamma\) is a unit at the relevant newer tuples. Then the reduced map is injective wherever defined. A pole on the actual path is impossible: a denominator divisible by \(P\) gives a unit numerator by the determinant condition, while \(Q_n p_n m=p_{n+1}-1\) is integral and \(Q_n p_n\) is a unit. The same test applies to more general rational maps with a well-defined inverse at actual states.
* **Odd powers in monomial rules.** Consider a recurrent finite list of monomial templates \(m=C\prod_{i=0}^h p_{n-i}^{e_i}\), with positive integer oldest exponents \(e_h\). Let \(E\) be the least common multiple of their oldest exponents. If at least one recurring template has \(\gcd(Q_n C,E)=1\), there is no infinite path. Indeed choose a late anchor \(P\) immediately after an occurrence of that template. For sufficiently late states, every prime variable is a unit at every prime \(\ell\mid E\), so \(P-1=Q_n p_n m_n\) is coprime to \(E\). The suffix starting at this anchor is recurrent. Every oldest exponent is therefore coprime to \(P-1\) and every oldest power permutes \(\mathbb F_P\). Choose the anchor late enough to avoid the finitely many scalar divisors. The injectivity test applies. In particular, arbitrary finite lists of odd oldest exponents are allowed when all their prime factors are coprime to the scalar of at least one recurring template. For a single rule this condition is simply \(\gcd(C,e_h)=1\) with \(e_h\) odd.

A different example uses \(D_5(x)=x^5-5x^3+5x\). For \(P\equiv\pm2\bmod5\), the map \(D_5\) permutes \(\mathbb F_P\). To see this, write \(x=y+y^{-1}\) with \(y\in\mathbb F_{P^2}^\times\); then \(D_5(x)=y^5+y^{-5}\). The fifth-power map is a permutation on \(\mathbb F_{P^2}^\times\), so equal values force \(y\)'s equal or inverse, hence equal \(x\)'s. For templates \(m=C D_5(p_{n-h})\prod_{i<h}p_{n-i}^{e_i}\) with \(Q_n C\equiv\pm1\bmod5\), an infinite path would therefore have every sufficiently late prime \(\pm1\bmod5\), since an anchor in either other class is impossible. But \(D_5(x)\equiv x\bmod5\), and substituting all \(\pm1\) values in the update gives 0 or 2 modulo 5, a contradiction.

These rules genuinely allow multipliers that grow with several previous primes. General residual cofactors need not come from any recurrent reversible rule, so this obstruction does not resolve the rank-cover problem.
