# Near-quadratic prime-owner ceiling for polynomial phases

*AI-assisted proof note.* Bound for actual \(2^r+3\) rows. This is a near-quadratic band result, separate from near-linear Kummer-type support sieves. It applies to first-power divisibility and hence to every square divisor in the specified stratum, ordinary or common Wieferich. It does not control generic square owners.

Fix an irreducible quadratic \(f(T)=aT^2+bT+c\in\mathbb Z[T]\), with \(a>0\). Let \(r\in[X,2X]\) be prime. At an actual prime factor \(p\ge5\) of \(2^r+3\), put \(d=\operatorname{ord}_p(2)\) and \(I=(p-1)/d\). Fix \(0\le A<1\) and \(B>0\). On all but \(o(X/\log X)\) prime rows there is no such factor satisfying
\[
d\mid f(r),\qquad I\le(\log X)^A,\qquad
p\ge X^2/(\log X)^B.
\]
This is unconditional. Under Dirichlet GRH (suffices to use quadratic fields), for \(0<\nu<1-A\) the lower end can be replaced by \(p\ge X^2\exp(-(\log X)^\nu)\). The implicit upper end is \(p\ll_f X^2(\log X)^A\) by \(d\mid f(r)\). The argument actually excludes any prime with these order and size conditions on the retained rows, whether or not it divides \(2^r+3\).

## Transform the actual order into a pair of prime polynomial values

At a candidate put \(s=f(r)/d\), a positive integer for large \(X\). Necessarily
\[
p=(I f(r)+s)/s.
\]
In the unconditional case \(s\le S\ll_f(\log X)^{A+B}\), and in the GRH case \(s\le S\ll_f(\log X)^A\exp((\log X)^\nu)\). In both cases \(S=X^{o(1)}\). For a fixed pair \((I,s)\) let \(r_0\) run over the \(\rho_f(s)\) roots of \(f(T)\bmod s\). Putting \(r=r_0+s t\), both
\[
r_0+s t,\qquad 1+I f(r_0+s t)/s
\]
are prime, the latter being an integer polynomial in \(t\). The interval for \(t\) has length at most \(X/s+1\). We use only this necessary condition and can overcount candidate factors freely.

Write \(G_{I,s}(T)=I f(T)+s\) and \(\Delta_{I,s}=I^2(b^2-4ac)-4Ias\). If \(G_{I,s}(0)=0\), the pair contributes no such rows: for large \(r>s\) prime, \(r\nmid s\), and \(sp=I r(ar+b)\) would imply \(r\mid p>r\). Otherwise omit a fixed finite list of small sieve primes and the primes dividing \(2aIsG_{I,s}(0)\Delta_{I,s}\), leaving the last factor out when its value is zero. For an unomitted prime \(\ell\), the change of variable to \(r\) is invertible mod \(\ell\). Exactly \(1+\rho_{G_{I,s}}(\ell)\) distinct classes of \(t\) are forbidden by prime divisibility; the first root is \(r=0\), disjoint from the roots of \(G\). Neither prime can equal a sieve prime for a cutoff \(z=X^\kappa\) with fixed small \(\kappa>0\). If the discriminant is zero, \(\rho_G(\ell)=1\) at every remaining prime. If it is a nonzero square, the same root count is 2. Otherwise \(\rho_G(\ell)=1+\chi_{\Delta_{I,s}}(\ell)\), for a nonprincipal real primitive character after passing to the fundamental discriminant and on the stated good primes.

## Uniform Mertens estimate inside each sieve

The loss from all omitted primes is only \(O_f(\log\log\log X)\) in the reciprocal sum, uniformly over \((I,s)\). To see this, their product divides a nonzero integer \(M\) with \(\log(2|M|)=O_f(\log X)\). Use Mertens below \(\log X\) and \(\sum_{\ell\mid M,\ \ell>\log X}1/\ell\ll \omega(M)/\log X\ll1\) above it. Fixed small primes are immaterial.

In the unconditional case fix \(0<\eta<1-A\) and set \(W=\exp((\log X)^\eta)\). The quadratic conductor is at most a fixed power of \(\log X\), uniformly in the pair, hence at most \((\log W)^D\) for a fixed \(D\) depending on \(f,A,B,\eta\). For the nonprincipal case, the [Siegel–Walfisz prime number theorem in progressions](https://link.springer.com/book/10.1007/978-1-4757-5927-3) applied from \(W\) onward gives \(\sum_{W<\ell\le z}\chi_{\Delta_{I,s}}(\ell)/\ell=O(1)\) uniformly, by partial summation. The square and zero discriminants only increase the corresponding lower bound. Thus the second set of exclusions supplies at least \((1-\eta)\log\log X-O_f(\log\log\log X)\) harmonic mass, even ignoring its roots below \(W\); the first supplies \(\log\log X-O_f(\log\log\log X)\). The sieve product is bounded above by
\[
O_{f,A,B,\eta}\bigl((\log X)^{-2+\eta}(\log\log X)^{O_f(1)}\bigr).
\]

Under Dirichlet GRH, take \(W=(\log X)^6\). The usual prime character-sum bound \(\sum_{\ell\le t}\chi(\ell)\ll \sqrt t\log^2(qt)\), \(q\) the conductor, now gives \(\sum_{W<\ell\le z}\chi(\ell)/\ell=o(1)\) uniformly by partial summation, since \(\log q=O_f(\log X)\). The two harmonic masses total \(2\log\log X-O_f(\log\log\log X)\). Therefore the above sieve product has \(\eta=0\) in this case.

For clarity, the dimension-two upper Selberg bound is uniform here. For a squarefree sieve modulus \(m\), the number of deleted CRT classes is the product of the local counts \(\nu_\ell=1+\rho_G(\ell)\le3\); the integer interval count has exact main density \(\prod_{\ell\mid m}\nu_\ell/\ell\) and error at most \(3^{\omega(m)}\). Use Selberg weights supported on \(d\le z^{B_0}\), with \(B_0\) a sufficiently large fixed constant. The denominator is at least half the complete product \(\prod_{\ell\le z}(1-\nu_\ell/\ell)^{-1}\), as the expected log of its random squarefree index is \(\sum(\nu_\ell/\ell)\log\ell=O(\log z)\) and Markov gives the truncation. The absolute weights are at most \(\prod_{\ell\mid d}(1-\nu_\ell/\ell)^{-1}\le d\) after omitting primes \(\le3\), so the total remainder is \(O(z^{6B_0})\). Choose \(\kappa>0\) sufficiently small to make this \(O(X^{1/4})\) uniformly per residue-class sieve.

## Harmonic root sum and total

For the fixed irreducible quadratic \(f\), its discriminant \(\Delta_f=b^2-4ac\) is nonzero and nonsquare. At primes \(\ell\nmid 2a\Delta_f\), the root count \(1+\chi_{\Delta_f}(\ell)\) is constant at all positive \(\ell\)-power levels by Hensel. At each of the finitely many other primes the higher-level root counts are bounded in terms of \(f\): the identity
\[
(2aT+b)^2-\Delta_f=4a f(T)
\]
reduces to the roots of a square congruence with fixed nonzero right-hand side. For \(k>v_\ell(\Delta_f)\) its roots have fixed \(\ell\)-adic valuation and there are \(O_f(1)\) such residues modulo \(\ell^k\); the map \(T\mapsto2aT+b\bmod\ell^k\) has bounded fibers. Multiplicativity by CRT and the Euler product therefore give
\[
\sum_{s\le S}\frac{\rho_f(s)}s\ll_f
\prod_{\ell\le S}\left(1+\frac{1+\chi_{\Delta_f}(\ell)}{\ell}+O_f(\ell^{-2})\right)
\ll_f\log(2S).
\]
Finite bad factors are absorbed, and the last step uses the fixed nonprincipal character's bounded Mertens sum.

Summing the main sieve bounds over \(I\le(\log X)^A\) and \(s\le S\) gives
\[
\ll_f X(\log X)^{A-2+\eta}(\log\log X)^{O_f(1)}\log(2S).
\]
All remainders together are \(O(X^{1/4+o(1)})\), since \(S=X^{o(1)}\) and even \(\sum_{s\le S}\rho_f(s)\le S^2\) suffices here. Unconditionally \(\log(2S)=O(\log\log X)\) and \(\eta<1-A\), proving \(o(X/\log X)\); with GRH take \(\eta=0\) and \(\log(2S)=O((\log X)^\nu)\) with \(A+\nu<1\). No square-lift equidistribution assumption is used.

