# Critical-height exclusion for fixed one-variable Gaussian half-word templates

AI-assisted proof note, 30 December 2026. This is a density-one necessary-profile exclusion for actual native Fermat square owners, using the prime rank congruence at the critical \(p\le C r^2\) scale. It permits any fixed finite palette of surrounding half-words and one unbounded digit, not all half-words of a fixed length with several unbounded digits. No claim of generic squarefree infinitude.

## 1. A quadratic prime-pair lemma at the rank boundary

**Lemma.** Fix a quadratic \(P\in\mathbb Z[k]\) of positive leading coefficient and a constant \(C>0\). Among prime ranks \(r\le T\), the number for which there is some integer \(1\le k\le C r\) satisfying
\[
 r\mid P(k)-1,\qquad P(k)\ \text{prime},\qquad P(k)>r
\]
is \(o(\pi(T))\).

If P is reducible over \(\mathbb Q\), its prime values at positive integers are finite by factoring into two integer linear factors after extracting content; a nonunit constant content similarly precludes sufficiently large prime values. Thus assume P primitive and irreducible. Put \(F=P-1\).

### Irreducible F: equidistribution with a fixed finite sieve

We use the classical prime-modulus quadratic-root equidistribution theorem of Duke–Friedlander–Iwaniec (negative discriminant) and Tóth (positive nonsquare discriminant). Precisely, for any fixed primitive irreducible quadratic polynomial \(f\in\mathbb Z[z]\) and fixed \(0\le\alpha<\beta\le1\),
\[
 \#\{(r,z): r\le T\text{ prime},\ 0\le z<r,\ f(z)\equiv0\bmod r,\ \alpha\le z/r<\beta\}
   =(\beta-\alpha+o(1))\pi(T).
\]
The normalization follows from equidistribution and the total average of one root per prime, by the quadratic character prime number theorem (finitely many exceptional primes omitted). Primary references: W. Duke, J. Friedlander and H. Iwaniec, [Equidistribution of roots of a quadratic congruence to prime moduli](https://annals.math.princeton.edu/1995/141-2/p08), Annals of Mathematics 141 (1995), 423–441, DOI 10.2307/2118527; Á. Tóth, [Roots of quadratic congruences](https://doi.org/10.1155/S1073792800000404), International Mathematics Research Notices 2000, 719–739 (positive discriminants).

Enlarge C to a positive integer. Let M be a fixed squarefree product of primes, \(M>C\). Every sufficiently large candidate \(P(k)>r\) prime has \(\gcd(P(k),M)=1\). For each allowed residue \(c\in[0,M)\) with \(\gcd(P(c),M)=1\), write \(k=Mj+c\) with \(j\ge0\). Then \(j\le C r/M<r\). For primes \(r>M\) the endpoint \(Cr/M\) is not an integer because \(0<C<M\); hence \(j/r<C/M\). The fixed polynomial \(F(Mz+c)\) is still irreducible over the rationals; divide its content out, which only changes roots at finitely many prime moduli. Apply the preceding prime-modulus theorem to this polynomial and interval \([0,C/M)\). The number of possible pairs (r,j) in this class is at most
\[
 (C/M+o(1))\pi(T).
\]
No equidistribution in arithmetic progressions of r is required: the change of variable is in the root, and the polynomial is fixed for each c and M. Summing over the finitely many admissible c, the upper relative density of affected r is at most
\[
 C\,\frac{\#\{c\bmod M:\gcd(P(c),M)=1\}}{M}
   =C\prod_{\ell\mid M}(1-\nu_P(\ell)/\ell),
\]
where \(\nu_P(\ell)\) counts roots of P modulo \(\ell\). The product can be made arbitrarily small by choosing M over sufficiently many primes: an irreducible quadratic has two roots at all but finitely many primes splitting in its quadratic discriminant field, a congruence set of prime density one-half with divergent reciprocal sum. If any fixed prime divides every value the claim is already trivial. Since M is fixed before taking \(T\to\infty\), this proves upper relative density zero and hence the lemma in this case.

### Reducible F: finitely many affine substitutions

Factor \(F(k)\) over the integers into its nonzero content times two integer linear factors (possibly proportional or coincident). For all sufficiently large r, \(r\mid F(k)\) implies \(r\mid a k+b\) for one of the finitely many fixed factors, \(a\ne0\). Thus \(a k+b=j r\) with \(|j|\) bounded by a constant depending on the factor and C, since \(k\le Cr\). The choice \(j=0\) fixes k and cannot give \(P(k)>r\) for large r.

For each nonzero j, impose the necessary integrality congruence \(j r\equiv b\bmod |a|\). Split into finitely many r residue classes modulo \(|a|\); write \(r=r_0+|a|t\) and \(k=k_0+j(|a|/a)t\) with integer coefficients. The condition is simultaneous primality of this nonconstant linear polynomial in t and \(P(k_0+j(|a|/a)t)\), an irreducible quadratic. A standard upper-bound Selberg sieve gives \(O(T/(\log T)^2)\) such t in an interval of length \(O(T)\), or finitely many if there is a fixed divisor obstruction. For clarity, away from finitely many primes dividing leading coefficients, discriminants and the resultant, the root counts of the product polynomial are \(1+(1+\chi(\ell))\), where \(\chi\) is a nonprincipal quadratic Dirichlet character. Thus the sieve dimension is two by Mertens in fixed progressions, the relevant residue-count errors for squarefree moduli are bounded by \(3^{\omega(d)}\), and any sufficiently small fixed polynomial sieve level gives the asserted upper bound. Values equal to sieving primes at a level \(T^\delta\) occur only in \(O(T^\delta)\) small parameters (both polynomials grow in magnitude), negligible compared with \(T/(\log T)^2\) for fixed sufficiently small \(\delta>0\). The two polynomials have no common rational root because the second is irreducible quadratic. This establishes the required density zero for each affine family; their finite union gives the lemma, including repeated roots of F.

## 2. Application to fixed one-variable half-word templates

Use the same actual native setting as in the [companion arbitrary-period proof](plus-one-native-logarithmic-period-density.md): fixed dyadic color \(s_0\ge1,\ U=2^{2^{s_0-1}}, X=U^r\) for odd prime rank r, actual odd prime owner \(p^2\mid X^2+1,\ \operatorname{ord}_p(2)=2^{s_0+1}r\). Its cofactor \(R=(X^2+1)/p^2\) has odd least negative-Pell period \(2t+1\), and with the positive half-word \((a_1,\ldots,a_t)\) one has \(p=u^2+v^2\), where \((u,v)\) is the first row of the product of digit matrices
\(V(d)=\begin{pmatrix}d&1\\1&0\end{pmatrix}\).

Fix arbitrary finite digit words A and B, either possibly empty. Require the half-word to have the template \((A,k,B)\), with one arbitrary positive digit k. Writing the half matrix as \(M_A V(k)M_B\) makes its first row affine integral:
\[
 (u,v)=(a k+b,c k+d),\quad a,b,c,d\in\mathbb Z_{\ge0},\quad a^2+c^2>0.
\]
Indeed the leading vector is the positive first coordinate of the first row of \(M_A\) times the nonzero first row of \(M_B\). Hence \(p=P(k)=(a k+b)^2+(c k+d)^2\) is a quadratic of positive leading coefficient. The native rank order forces \(r\mid p-1\) and \(p>r\).

Fix any constant \(C_0>0\). Under \(p\le C_0 r^2\) we have \(k\le C r\) for a fixed constant C (even \(p\ge(a^2+c^2)k^2\) by nonnegative entries). The lemma therefore shows that the rank primes possessing any such actual owner in this critical height corridor form a relative-density-zero set. The same holds for any fixed finite family of templates and colors by taking a finite union.

In particular the whole half-period length one profile is covered at this height, since its only digit can vary. For half-period length two this covers cases where one of the two digits is bounded by any fixed constant, but makes no assertion when both grow. More generally surrounding words may have arbitrary fixed lengths and digits. The gain over the product-word theorem is the critical height \(p\le C_0 r^2\) for these particular templates, and it uses the rank congruence, rather than merely counting short words.

No assertion is made at unrestricted height or for all period-two-digit profiles, and no generic isolated owner or fixed-shift squarefree recurrence is eliminated.
