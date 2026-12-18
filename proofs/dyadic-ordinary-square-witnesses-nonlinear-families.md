# Ordinary square witnesses for nonlinear rational shift families

*AI-assisted proof note. The parameter \(u\) varies. This does not settle squarefree infinitude at any particular fixed shift.*

Let \(P,Q\in\mathbb Z[T]\) be coprime nonzero polynomials, with \(P/Q\) nonconstant. Suppose the nonzero zero and pole multiplicities of \(P/Q\) over \(\overline{\mathbb Q}\) have gcd one. This holds, for example, if either \(P\) or \(Q\) has a simple root, and covers every squarefree polynomial shift.

There exist absolute \(a,c>0\) such that, outside \(X^{3/4+o(1)}\) parameters \(u\) in any interval of \(X\) consecutive integers, the following holds: for every \(1\le m\le\exp(\exp((\log X)^a))\) and any \(b\bmod m\), at least \(X^{1/4-o(1)}\) distinct base-2 non-Wieferich primes \(p\le\sqrt X\) each give infinitely many \(j\equiv b\bmod m\) with
\[
                     p^2\mid Q(u)2^j+P(u).
\]
Every one is an actual square witness with \(p\nmid P(u)Q(u)\), and the first positive \(j\) for it is at most \(mX\). The same statement holds simultaneously for finitely many such rational functions, and for either sign of any of them.

## The nonlinear local estimate

Discard the finitely many primes of bad reduction for the root and pole multiplicities. For a valid prime \(p\), let \(H\subset\mathbb F_p^\times\) be a multiplicative subgroup and \(vH\) a coset. Uniformly in \(H,v\),
\[
 \#\{u\bmod p:Q(u)P(u)\ne0,\ -P(u)/Q(u)\in vH\}
                          = |H|+O_{P,Q}(\sqrt p).
 \tag{1}
\]
Indeed if the subgroup has index \(k\), express membership by the average of the \(k\) characters trivial on \(H\). The trivial character gives \(p/k+O_{P,Q}(1)\). Each other character of order \(l\) has a complete sum \(O_{P,Q}(\sqrt p)\) by the [multiplicative Weil bound](https://fanchung.ucsd.edu/wp/sum.pdf#page=2). To use its polynomial form, write the character of \(P/Q\) as a character of \(P Q^{l-1}\) and count distinct roots, not degree, in the bound. Some root or pole multiplicity is not divisible by \(l\), by the gcd hypothesis and good reduction, so the exceptional perfect-power case does not occur. The sign and coset just multiply by scalars of absolute value one, and the trivial main term differs from \(|H|\) by \(O_{P,Q}(1)\).

## Apply the uniform progression sieve

Use the [partition and weighted large sieve](dyadic-ordinary-square-witnesses-uniform-progressions.md) with prime height \(Y=\sqrt X\). Keep \(\gg Y/\log Y\) ordinary primes \(p\asymp Y\) of order
\(r_p\ge\sqrt p\exp((\log p)^\delta)\) for some \(\delta>0\), by [the typical-order theorem of Erdős–Murty and Pappalardi](https://www.impan.pl/shop/en/publication/transaction/download/product/83856#page=1) and the unconditional non-Wieferich density. Choose fixed \(0<a<a_1<a_2<\delta\), put \(z=\exp((\log X)^{a_1})\), \(D=\exp((\log X)^{a_2})\), and \(K=\operatorname{lcm}(1,\ldots,\lfloor z\rfloor)\). Discarding \(d_p=\gcd(r_p,K)>D\) costs \(o(Y/\log Y)\) by the same mean-log bound \(O((Y/\log Y)\log z)\) and Markov. The remaining cosets in the sieve have \(H=\langle2^K\rangle\), of size \(r_p/d_p\gg\sqrt p\exp(c(\log p)^\delta)\). Thus their preimage indicators in (1) have mean \(\rho_{p,b_0}=(1+o(1))r_p/(p d_p)\), bounded below by \(Y^{-1/2-o(1)}\), uniformly over the cosets. The mean may depend on the residue parameter \(b_0\bmod d_p\); normalize each indicator by its own exact mean. Parseval still gives \(1/\rho_{p,b_0}-1\) as the total nonzero Fourier mass.

The large-sieve sum over all cells, residues, and high prime-power loss tests is now \(X^{7/4+o(1)}\). Take the square-root error threshold \(X^{1/2}\exp(-(\log X)^\xi)\) with \(a_2<\xi<1\). The exceptional count is \(X^{3/4+o(1)}\). For every chosen \(m,b\), the number of high prime-power loss tests is at most \(\log m/\log z\); summing the selected errors by Cauchy–Schwarz, including the \(D\) cells, costs \(o(Y/\log Y)\). Indeed \(D\) and the number of selected tests have logarithms \(O((\log X)^{a_2})\). The mean high-power losses are \(o(Y/\log Y)\) as before because \(\log m/z=o(1)\); also \(p\mid m\) remove negligible weight. With \(p\) outside these losses, \(\gcd(pr_p,m)\mid d_p\) and the coset test gives a compatible exponent class modulo \(r_p\). The actual unit \(-P(u)/Q(u)\bmod p^2\) lifts by the full \(p\)-factor in \(\operatorname{ord}_{p^2}(2)=p r_p\); CRT gives a square-hit class compatible with \(b\bmod m\). The surviving witness weight is \(\gg Y/\log Y\); each prime has normalized weight at most \(Y^{1/2+o(1)}\). This gives the stated \(X^{1/4-o(1)}\) distinct primes and the bound on the first representative.

For fixed degree bounds, the argument is also uniform in polynomials of coefficients of size \(X^{O(1)}\) if \(P,Q\) are separately squarefree and coprime. In that case only \(O(1)\) large primes \(p\asymp Y\) can divide their nonzero leading coefficients, discriminants or resultant, since these integers have height \(X^{O(1)}\). Consequently a simultaneous union over \(X^{o(1)}\) such rational functions retains the \(X^{3/4+o(1)}\) exception bound.
