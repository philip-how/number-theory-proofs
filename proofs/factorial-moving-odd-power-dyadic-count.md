# Bounded dyadic counts for odd powers near moving multiples of factorials

*AI-assisted proof note, unconditional.* This is a sparsity result for explicitly restricted cofactor shapes. It does not rule out arbitrary square divisors of shifted factorials.

**Theorem.** Fix an odd prime \(\ell\) and \(A>0\). The number of indices \(X\le n\le2X\) for which there exist integers \(Z,U,V\) with
\[
 Z^\ell=U n!+V,\qquad 1\le U\le X^A,\qquad 1\le |V|\le X^A
\]
is \(O_{A,\ell}(1)\). The coefficients may vary independently at every index. Summing dyads (or starting with the height bound \(n^A\), which only changes the fixed exponent on each dyad) gives \(O_{A,\ell}(\log X)\) exceptional indices up to \(X\).

## 1. Only boundedly many residual power classes occur

Write \(V=Dw^\ell\), with \(D>0\) the unique \(\ell\)-power-free representative and \(w\) a nonzero signed integer. Take \(y=X/(\log X)^3\). For every rational prime \(q\le y\),
\[
 v_q(U n!/V)\ge \lfloor n/q\rfloor-\log_2 |V|>2v_q(\ell).
\]
So \(1+(U/V)n!\) is an \(\ell\)-th power in \(\mathbb Q_q\), by Hensel applied at 1. The equation implies the same for \(V\) and \(D\). Thus \(q\nmid D\), since \(D\) is \(\ell\)-power-free.

Let \(K=\mathbb Q(\zeta_\ell)\), \(d=[K:\mathbb Q]\). Fix an embedding of the roots of unity into \(\mathbb C\) and use the Artin Kummer character of \(D\) over \(K\), with trivial class assigned the trivial character. Distinct rational \(D\) give distinct characters: the Kummer correspondence is injective on \(K^\times/K^{\times\ell}\), and rational classes inject by taking norms since \(\gcd(d,\ell)=1\). Every prime ideal above \(q\le y\) splits completely (or belongs to the trivial extension), since \(D\) is a power already over \(\mathbb Q_q\). Its character value is 1. The conductor norm is \(\le Q=X^{C(A,\ell)}\) for sufficiently large \(X\), for example by the conductor-discriminant relation and the discriminant of \(T^\ell-D\). There is no infinite-place factor since \(K\) is totally imaginary.

Here is the finite-character large sieve in the form needed. For complex coefficients in an integral-basis cube of side \(O(H)\),
\[
 \sum_{\mathfrak f:\,N\mathfrak f\le Q}\ \sum_{\chi\bmod\mathfrak f}^{*}
 \left|\sum_\alpha a_\alpha\chi(\alpha)\right|^2
 \ll_K (H^d+Q^2)\sum_\alpha|a_\alpha|^2.
\]
The star is over primitive finite residue characters. This follows from the multidimensional additive large sieve (cf. [Huxley, 1968](https://doi.org/10.1112/S0025579300002540)). For clarity, expand primitive multiplicative characters by Gauss sums with squared magnitude \(N\mathfrak f\), then sum over characters using orthogonality on \((\mathcal O_K/\mathfrak f)^\times\). The contribution for this modulus is bounded by the sum of squared additive sums over primitive additive frequencies (the factor \(\varphi(\mathfrak f)/N\mathfrak f\le1\) is harmless). These frequencies, in integral-basis torus coordinates, have separation \(\gg_K Q^{-2/d}\). Indeed, two distinct frequencies represented under the trace pairing differ, after subtracting a trace-dual lattice element, by a nonzero element of \(\mathfrak D_K^{-1}(\mathfrak f_1\mathfrak f_2)^{-1}\). Its absolute field norm is at least \((|{\rm disc}(K)|Q^2)^{-1}\); the norm is bounded above by a constant times the \(d\)-th power of its coordinate distance. The additive inequality gives \(\ll_K(H+Q^{2/d})^d\) as claimed.

Restrict a primitive ray character of conductor \(\mathfrak f\) to principal ideals. This gives a primitive finite residue character of the same conductor: by the ray-class exact sequence, the kernel of lowering the modulus lies in the image of residues, so lowering the conductor there would also lower the ray conductor. There are at most \(h_K\) lifts of each residue character, since two lifts differ by an ideal class character. Include the trivial modulus under the same bound.

Choose a fixed integer \(k>2C(A,\ell)+1\) and take \(H\asymp_K y^{k/d}\). There are \(\gg_{K,k} y^k\) smooth principal ideals of norm up to \(y^k\), with every prime-ideal factor of norm at most \(y\). This is the positive fixed-parameter \(\rho(k)\) count in the principal class (see the [smooth-ideal count here](factorial-full-power-kernel-radical.md)). For each ideal choose one generator with balanced archimedean coordinates by using a compact fundamental region for the logarithmic unit lattice. All these distinct generators then lie in one coefficient box of side \(O_K(H)\). They are coprime to every candidate conductor, and every candidate character takes value 1 on them because each ideal factor lies above a rational prime at most \(y\). Use their indicator as \(a_\alpha\). Each distinct finite residue character contributes the square of the support size, while \(Q^2=o(H^d)\) and the support size is \(\gg_{K,k}H^d\). The sieve and the bounded lift multiplicity show that only \(O_{A,\ell}(1)\) different \(D\) occur.

## 2. Each residual class supports only boundedly many rows

Write \(x=Z/w\), so \(x^\ell-D=(U/w^\ell)n!\). Fix a short proportional window \(M\le n\le(1+\eta)M\) within the dyad, with \(1+\eta<\ell(\ell-2)/(\ell-1)\). Suppose two such rows with the same \(D\) give different rationals \(x_i=Z_i/w_i\). At every prime \(q\le y\) with \(q\ne\ell,\ q\not\equiv1\bmod\ell\), each \(x_i\) is a \(q\)-unit by the positive valuation of the right-hand side and \(q\nmid D\). The map \(t\mapsto t^\ell\) on \(\mathbb F_q^\times\) is bijective and its unique root over the residue of \(D\) is simple. Hence
\[
 v_q(x_1-x_2)\ \ge\ v_q(M!)-\ell(v_q(w_1)+v_q(w_2)).
\]
The same bound holds for the numerator after clearing denominators. The denominator loss weighted by \(\log q\) is \(O_A(\log X)\). By the prime number theorem in the fixed residue classes modulo \(\ell\) and Legendre's formula, the factorial mass on these primes is
\[
 \sum_{\substack{q\le y\\q\ne\ell,\ q\not\equiv1\bmod\ell}}v_q(M!)\log q
 =\left(\frac{\ell-2}{\ell-1}+o(1)\right)M\log M.
\]
For example, \(v_q(M!)=M/(q-1)+O(\log M/\log q)\), giving aggregate error \(O(\pi(y)\log M)=o(M\log M)\), and \(\log y\sim\log M\). But the logarithm of the absolute nonzero integer \(Z_1w_2-Z_2w_1\) is at most \(((1+\eta)/\ell+o(1))M\log M\), from the original equations and polynomial coefficient heights. This contradicts the divisor mass. There is at most one value of \(x\) per class per window.

If that value occurs on different rows, the corresponding factorials have ratio equal to the ratio of two multipliers \(U/w^\ell\). This is bounded by a fixed power of \(X\). Successive factorials in the dyad grow by a factor at least \(X\), so only boundedly many indices can share that value. A bounded number of proportional windows covers the dyad.

## Consequence for square owners

Fix \(c\ne0\), \(B>0\) and odd prime \(\ell\). Outside \(O_{B,c,\ell}(\log X)\) rows up to \(X\), no actual prime-square divisor \(n<p\le n^B\) of \(n!+c\) has cofactor of the form \(aY^\ell+b\), where \(1\le a\le n^B\), \(|b|\le n^B\), and \(Y\) is integral. Indeed, put \(m=ap^2\) and multiply \(mY^\ell=n!+c-p^2 b\) by \(m^{\ell-1}\). The theorem applies to \(Z=mY\), \(U=m^{\ell-1}\), \(V=m^{\ell-1}(c-p^2 b)\), of polynomial height. For large \(n\), \(c-p^2 b\ne0\) since \(p^2>|c|\). The finite initial rows only change the implied constant. This excludes every polynomially bounded offset and scale simultaneously for this shape, not arbitrary cofactors.
