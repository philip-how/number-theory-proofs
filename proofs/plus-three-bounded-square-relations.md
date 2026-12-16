# No bounded-length square relations in dyadic blocks of \(2^n+3\)

*Research note, December 2026. AI-assisted derivation; no priority claim. The argument uses the classical \(S\)-adic Subspace Theorem and does not assert squarefree values.*

For every fixed \(k\ge1\) and \(\Lambda>1\), for sufficiently large \(N\), no product of \(k\) distinct numbers \(2^n+3\) with \(N\le n\le\Lambda N\) is a square. In contrast to the [elementary short-block bound](plus-three-squareclass-independent-blocks.md), the block has length proportional to its starting index, but the length of the proposed relation is fixed and the threshold is ineffective.

Suppose there are infinitely many such tuples \(\mathbf n=(n_1,\ldots,n_k)\) with \(N_0=\min n_i\to\infty\). Write \(E=\sum n_i\) and \(Y^2=\prod_i(2^{n_i}+3)\), with \(Y>0\). Modulo 3, \(2^E\) is a square, so \(E\) is even. Put
\[
 y=Y2^{-E/2},\qquad x_i=2^{-n_i}.
\]
The integer \(Y\) is odd. Thus \(y\) is a rational \(\{2\}\)-integer with \(|y|_2=2^{E/2}\), and
\[
 y=\prod_{i=1}^k(1+3x_i)^{1/2}.
\]
The Taylor truncation follows the method of [Corvaja and Zannier, p. 328](https://doi.org/10.1023/A:1015594913393), in a multivariable setting. Pick a fixed integer \(L>k\Lambda\). Truncate the real Taylor series in the \(x_i\)'s at total degree \(L\). Its coefficients are rational, and the error is \(O_{k,L}(2^{-(L+1)N_0})\).

On an affine lattice of tuples (initially all of \(\mathbb Z^k\)), combine Taylor monomials proportional on that lattice; their proportionality factors are fixed powers of 2. Retain one original dyadic monomial \(M_\alpha=2^{-\alpha\cdot\mathbf n}\) for each distinct type, keeping the constant monomial even if its combined coefficient vanishes. Let \(\mathbf z=(y,(M_\alpha)_\alpha)\). Apply the [\(S\)-adic Subspace Theorem of Schlickewei](https://www.sciencedirect.com/science/article/pii/0022314X77900737) with the places \(2,\infty\). At infinity, replace the \(y\)-coordinate by the Taylor error as a linear form; all the other forms are coordinate forms. At 2, use only the coordinate forms. By the product formula the factors for the dyadic monomials cancel. The product of these form values is therefore bounded by
\[
 O(2^{E/2-(L+1)N_0}).
\]
The projective height is at most \(O(2^{L\Lambda N_0})\), since one coordinate is 1 and at all other finite places the coordinates are integral. In particular the product is at most a fixed negative power of that height for all large \(N_0\). If the Taylor error happens to vanish, its exact linear relation already suffices. Otherwise the Subspace Theorem gives finitely many rational linear relations on the \(\mathbf z\)'s; one holds for an infinite subsequence.

Here is the finite descent on the affine lattice of exponents. For a fixed nonzero exponential sum
\(\sum_\nu a_\nu 2^{\ell_\nu(\mathbf n)}=0\), with rational nonzero \(a_\nu\) and pairwise distinct exponent types on the current lattice, the two largest exponents must differ by a bounded integer: otherwise even the largest possible sum of the other terms is smaller than the leading term. Thus, along an infinite subsequence, a fixed pair differs by a fixed integer. This imposes an additional independent affine equation on the lattice. Use this immediately if the subspace relation does not involve \(y\). If the relation does involve \(y\), solve it as a rational linear combination of dyadic monomials and square it. Comparing with \(y^2=\prod(1+3x_i)\) gives another fixed exponential sum. Unless that relation vanishes identically on the current lattice, the same descent applies.

It remains to rule out the polynomial identity in the final case. Parametrize the current affine lattice as \(\mathbf n=\mathbf n_0+A\mathbf u\), with integer basis columns. The factors of \(\prod(1+3x_i)\) now have the Laurent-polynomial form \(1+3\,2^{-n_{0,i}}\mathbf T^{v_i}\). Each \(v_i\ne0\), because a constant coordinate \(n_i\) cannot grow to infinity. Each such binomial is squarefree in the Laurent ring in characteristic zero. Two could have a common factor only if their exponent vectors were proportional: otherwise their vanishing loci meet in codimension two on the torus. For proportional vectors, write \(v_i=e_i v\) and \(v_j=e_j v\) with a common primitive vector \(v\) and signed nonzero integers \(e_i,e_j\). A common root in the coordinate \(\mathbf T^v\) requires the corresponding rational constants, raised to the exponents \(e_i/\gcd(e_i,e_j)\) and \(e_j/\gcd(e_i,e_j)\), to agree up to sign. Their 3-adic valuations force \(e_i=e_j\), and their 2-adic valuations then force \(n_{0,i}=n_{0,j}\). This would give \(n_i=n_j\) identically on the lattice, contrary to the tuple's distinctness. Hence the Laurent product is a nonunit squarefree polynomial and cannot be the square of the linear combination of monomials. The descent must lower dimension each time, which cannot continue for a sequence with growing \(N_0\). This proves the theorem.

### A statistical corollary, only for random prime signs

Assign independent random signs \(f(p)=\pm1\) to primes and extend completely multiplicatively. Then
\[
 \frac1{\sqrt H}\sum_{N<n\le N+H} f(2^n+3)
\]
converges in distribution to a standard real Gaussian as \(H\to\infty\), provided \(N\to\infty\) and \(H\le C N\) for a fixed \(C\). For every fixed moment, the expectation of a product of sign values vanishes unless the product of their arguments is a square. After cancelling even repetitions among the exponents, the theorem rules out any nonempty relation. The remaining even-moment contributions are the usual pairings, and odd moments vanish. The method of moments applies to the Gaussian. This is not a claim about deterministic Möbius or Liouville values, nor about the absence of even-valuation square divisors.

### Every fixed power

The same argument works modulo any fixed integer power \(r\ge2\): with \(1\le e_i<r\), no product \(\prod_i(2^{n_i}+3)^{e_i}\) at a fixed bounded length and exponent ratio is eventually an \(r\)-th power. Indeed let \(Y^r\) be this product, put \(E=\sum_i e_i n_i\), and pass to a fixed residue \(j=E\bmod r\). Take \(y=Y2^{-\lfloor E/r\rfloor}\). The real approximating form uses \(2^{j/r}\) times the Taylor polynomial for \(\prod_i(1+3x_i)^{e_i/r}\); algebraic coefficients at infinity are allowed in the rational \(S\)-adic Subspace Theorem. The numerator \(Y\) is odd and the height comparison is unchanged after taking \(L\) sufficiently large. The same descent gives a Laurent polynomial identity \(P^r=2^j\prod_i(1+3\,2^{-n_{0,i}}\mathbf T^{v_i})^{e_i}\). Each factor is squarefree, distinct factors are relatively prime as above, and their nonzero multiplicities \(e_i<r\) contradict an \(r\)-th power.
