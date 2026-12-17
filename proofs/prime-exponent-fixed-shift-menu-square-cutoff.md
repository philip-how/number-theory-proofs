# A fixed menu of shifts with paired prime-exponent square cutoffs

*Research note, 17 December 2026. AI-assisted derivation. This is a prime-exponent finite-menu extension of the [integer-row lattice cutoff](shifted-powers-primitive-lattice-square-cutoff.md), not a proof of fixed-shift squarefree infinitude.*

For every fixed \(A>0\) and every fixed \(K_0\), there is a fixed finite menu of distinct positive exponents \(j\) such that a positive upper relative density of prime exponents \(r\) has a single fixed \(j\) from the menu with the following property: neither \(2^r+3^j\) nor \(2^r-3^j\) is divisible by \(p^2\) for a prime \(p\le Ar\), except possibly at primes \(p>K_0\) that are Wieferich to both bases 2 and 3. Indeed on each sufficiently large dyadic block one has a positive proportion of good pairs from the product of prime rows and the menu. The menu size may be made arbitrarily large, with the same lower bound for the proportion of good pairs.

Choose a large fixed \(K\ge\max(K_0,5)\), and put \(M=\operatorname{lcm}_{p\le K}p(p-1)\), over primes. Use the \(m\) shifts \(j=M3^s\) for \(1\le s\le m\). After \(K\) and \(A\) are fixed, choose \(m\) large in terms of \(A\), and let \(J\) be the largest selected shift exponent. Every \(j\) is \(K\)-smooth, so \(\gcd(r,j)=1\) for prime \(r>K\).

## Smaller primes

At \(p=2,3\) neither expression has a square factor for large \(r\). For \(5\le p\le K\), \(3^j\equiv1\pmod{p^2}\); the order of 2 modulo \(p^2\) is greater than 2. The residues of \(r\) that could give \(2^r=\pm1\) are zero or half the order, neither a unit. For large prime \(r\) these possibilities are excluded. For \(p>K\) Wieferich to base 2 but not 3, the Fermat quotient of \(3^j\) modulo \(p\) is nonzero because \(p\nmid j\), whereas that of \(2^r\) is zero, ruling out both signs.

For a non-Wieferich \(p\) to base 2, let \(d_p=\operatorname{ord}_p(2)\). At each fixed \(j\) there are at most two residue classes modulo \(p d_p\) of hits for the two signs combined. If \(K<p\le X^{1/4}\), then \(p d_p\le X^{1/2}\), and each nonunit class supplies no prime \(r\in[X,2X]\) for large \(X\). Brun–Titchmarsh on the unit classes bounds the number of small-prime contacts by
\[
 \ll m\,\frac X{\log X}\sum_{p>K}\frac1{\varphi(p d_p)} .
\]
The tail tends to zero: \(d_p\gg\log p\), and the standard totient lower bound gives \(\varphi(p d_p)\gg p\log p/\log\log p\); sum over primes. Fix \(K\) large enough that these contacts cost less than a tenth of the available pair count asymptotically.

## Larger primes and the primitive lattice

For \(X^{1/4}<p\le2AX\) non-Wieferich to base 2, any hit for either sign lies in the same lattice of integer pairs \((r,j)\) satisfying \(2^{2r}3^{-2j}\equiv1\pmod{p^2}\). Its index is at least \(p t_p/2\), where \(t_p=|\langle2,3\bmod p\rangle|\): the unsquared image modulo \(p^2\) has at least \(p\) elements above each element of the image modulo \(p\), since 2 is ordinary, and squaring drops the image size by at most two. Primitive positive lattice points on equal rays coincide. Order the points in \([X,2X]\times[1,J]\) by slope and use the triangles from the origin between consecutive points. Their interiors are disjoint, each has area at least half the lattice determinant, and their total area is at most \(2XJ\). Thus each prime has at most \(1+8XJ/(p t_p)\) contacts even before filtering for prime exponents or the chosen \(j\)'s.

An elementary relation-box bound gives \(t_p\gg(\log p)^2\): among \(\ll t_p\) monomials in a two-dimensional box of side \(\asymp\sqrt{t_p}\), choose more than \(t_p\) to get a repetition, whose nonzero binomial marker is divisible by \(p\). Therefore
\[
 \sum_{X^{1/4}<p\le2AX}\left(1+\frac{8XJ}{p t_p}\right)
 \le \pi(2AX)+O\!\left(\frac{XJ}{\log^2 X}\right).
\]
For fixed \(J\) the error is \(o(X/\log X)\), and taking \(m\) large relative to \(A\) makes the singleton cost \(\pi(2AX)\) a small fraction of the \(m(1+o(1))X/\log X\) pairs. Thus many pairs remain in every large block. Since the menu is fixed, some single \(j\) occurs with at least a fixed relative proportion of good prime rows in infinitely many blocks. Averaging also allows arbitrarily many menu shifts on a positive proportion of the same prime rows by enlarging \(m\). The larger isolated squares and the common-Wieferich tail are not covered.