# Small squarefree parts of shifted factorials are rare

*Research note, December 2026. Partial progress related to [Erdős #1102](https://www.erdosproblems.com/1102). AI-assisted derivation; no priority claim.*

For a nonzero integer \(m\), its positive parity kernel is the product of primes occurring to odd exponent in \(|m|\).

**Theorem.** Fix a nonzero \(f\in\mathbb Z[T]\). For every fixed \(C>0\), at most \(O_{f,C}((\log X)^3)\) indices \(n\le X\) with \(n!+f(n)\ne0\) have parity kernel at most \(n^C\). More generally, if \(0<\eta\le1/2\) is fixed, the number of rows whose parity kernel is at most \(\exp(\eta(\log n)^2/\log\log n)\) is at most \(X^{2\eta+o(1)}\), and is \(o(X)\) even at \(\eta=1/2\). Here and below the exponential cutoffs are for \(n\ge3\); omitting finitely many indices does not affect the conclusions.

This controls the size of the squarefree part, not whether the value is squarefree. In particular it does not exclude isolated prime-square divisors of moderate size.

## 1. Few possible small discriminants

Write \(r=\deg f\). Ignore finitely many small \(n\), and for \(X\le n\le 2X\) write
\[
B_n=1+n!/f(n)=D_n z_n^2,
\]
with \(D_n\) a signed squarefree integer and \(z_n\in\mathbb Q_{>0}\). For every prime \(\ell\le X/(2r+3)\), we have \(v_\ell(n!)>v_\ell(f(n))\) for sufficiently large \(X\). For \(\ell\le\sqrt X\) the factorial valuation is at least of order \(\sqrt X\), while that of \(f(n)\) is \(O_f(\log X)\). For \(\sqrt X<\ell\le X/(2r+3)\), they are at least \(2r+3\) and at most \(2r+o(1)\), respectively. At \(\ell=2\) the difference is at least three. Consequently \(D_n\equiv1\pmod 8\) and the quadratic character of \(D_n\) is \(1\) at every prime \(\ell\le X/(2r+3)\). In particular \(D_n\) is an odd fundamental discriminant, or \(1\).

Write \(y=X/(2r+3)\). Let \(\Psi(M,y)\) count the \(y\)-smooth positive integers up to \(M\), and use their indicator as coefficients in the ordinary large sieve for primitive Dirichlet characters. For every admitted discriminant \(D\) the character sum equals \(\Psi(M,y)\), since the character is \(1\) on every prime at most \(y\). With \(M=\lfloor Q^2\rfloor\), the large sieve bounds the number of such \(D\) with \(|D|\le Q\) by
\[
O\!\left(\frac{M+Q^2}{\Psi(M,y)}\right).
\]
The trivial character for \(D=1\) may simply be counted separately. For \(Q=X^A\) with fixed \(A>0\), this is \(O_A(1)\) by the fixed-parameter Dickman asymptotic.

For the growing cutoff use \(Q=X^{r+1}\exp(\eta(\log(2X))^2/\log\log(2X))\). The uniform Dickman estimate and de Bruijn asymptotic (see [Hildebrand and Tenenbaum, *Integers without large prime factors*](https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf), Theorems 1.1 and 2.1 and Lemma 2.2) give
\[
\Psi(M,y)\sim M\rho(u),
\qquad -\log\rho(u)=u(\log u+\log\log u-1+o(1)),
\quad u=\frac{\log M}{\log y}.
\]
Indeed here \(\log M=O((\log X)^2/\log\log X)\) and \(y\asymp_f X\), well inside the uniform range. The number of candidate \(D\) is at most \(X^{2\eta+o(1)}\). At \(\eta=1/2\), more precisely \(u=\log X/\log\log X+O_f(1)\), so the bound is
\[
X\exp\!\left(-(1+o(1))\frac{\log X}{\log\log X}\right).
\]
Multiplication by any fixed power of \(\log X\) still gives \(o(X)\).

## 2. Uniform multiplicity of a fixed discriminant

Fix a candidate \(D\) and a short interval \([N,N+H]\subseteq [X,2X]\), with \(H\le cN/\log N\) for a sufficiently small absolute \(c>0\). The argument below is the local root-label method from the [polynomial–factorial note](../source/factorial-polylog-bound.tex), with losses uniform in \(D\).

For a prime \(p\) write \(e_p=v_p(N!)\), and for a solution index \(i\) write \(f_i=f(n_i)\), \(z_i=z_{n_i}\). If \(e_p>v_p(f_i)\), then \(D,z_i\) are \(p\)-adic units and \(Dz_i^2\equiv1\pmod{p^{e_p-v_p(f_i)}}\). The two roots \(\pm D^{-1/2}\) are in \(\mathbb Q_p\): for odd \(p\) this follows from a simple root modulo \(p\), and for \(p=2\) from \(D\equiv1\pmod8\). Assign \(i\) the nearer root in the \(p\)-adic metric. Its distance valuation is at least \(e_p-v_p(f_i)-1_{p=2}\), since the root separation has valuation \(0\) for odd \(p\) and \(1\) for \(p=2\). If \(e_p\le v_p(f_i)\) we may assign either label arbitrarily; when neither root is needed, use arbitrary binary labels for everyone at that prime.

Define the agreement weight of a pair to be the sum of \(e_p\log p\) over primes where the two labels match. For two distinct indices, the agreement weight is at most
\[
L=\tfrac12\log((N+H)!)+O_f(\log X).
\]
Indeed, \(f_i z_i\) is an integer because its square is \(f_i(n_i!+f_i)/D\), an integer by the definition of \(D\). The nonzero integer \(f_i f_j(z_i-z_j)\) is divisible to the extent of all matching labels, with total lost logarithmic weight at most \(\log|f_i f_j|+\log 2\). This also covers arbitrary labels, as their weight is at most the corresponding \(v_p(f_i)\log p\) or \(v_p(f_j)\log p\). For genuine matching labels the bound follows from the ultrametric inequality. The archimedean size of the integer is \(X^{O_f(1)}\sqrt{(N+H)!}\), uniformly in \(|D|\ge1\). Distinct indices give distinct \(z_i\) for large \(X\) since \(|1+n!/f(n)|\) is eventually strictly increasing.

Keep the larger class of indices with the same label at \(2\), losing at most half. For \(k_0\) retained indices, the total agreement over ordered pairs, including the diagonal, is at least \(k_0^2(W+w_2)/2\), where \(W=\log(N!)\) and \(w_2=v_2(N!)\log 2\). This uses the fact that two classes give at least half of all ordered pairs agreeing at each prime, and all pairs agree at \(2\). The upper bound is \(k_0 W+k_0(k_0-1)L\). Since \((W+w_2)/2-L\gg N\) by the choice of \(H\), this yields \(k_0=O_f(\log X)\). Covering \([X,2X]\) by \(O(\log X)\) short intervals gives \(O_f((\log X)^2)\) rows for each \(D\), **uniformly in \(D\)**.

If the parity kernel of \(n!+f(n)\) is at most \(Y\), then \(|D_n|\le |f(n)|Y\). Both choices of \(Q\) above accommodate this factor (take any \(A>C+r\) for the polynomial cutoff). Multiply the candidate count by the uniform multiplicity bound and sum dyadic intervals. This gives \(O_{f,C}((\log X)^3)\) in the polynomial case, and the asserted estimates for growing cutoffs.

In particular, for almost all \(n\), there is no prime-square divisor \(p^2\mid n!+f(n)\) with
\[
p\ge \sqrt{n!+f(n)}\exp\!\left(-\frac{(\log n)^2}{4\log\log n}\right).
\]
Such a divisor would bound the parity kernel by \((n!+f(n))/p^2\), putting \(n\) in the exceptional set at \(\eta=1/2\). No bound on isolated square divisors of moderate size is implied.
