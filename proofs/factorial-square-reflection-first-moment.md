# A first-moment gain for shifted factorial square divisors under reflection

*AI-assisted proof note, December 2026. No priority claim. This compares actual square incidence with incidence modulo \(p\); it does not bound the square incidence by \(o(N)\) in general.*

Let \(p\) be an odd prime, \(0\le n<p\), and \(n'=p-1-n\). For signs \(c\in\{1,-1\}\) define \(c'=(-1)^{n+1}c\). For primes \(N\le p\le 2N\), count signed triples \((p,n,c)\) in any collection invariant under \((p,n,c)\mapsto(p,n',c')\). Let \(T\) count \(p\mid n!+c\) and \(S\) count \(p^2\mid n!+c\) in the collection. Then
\[
 S\ \le\ \tfrac12 T+O\!\left(\frac{N^{3/2}}{(\log N)^{3/4}}\right).
\]
For example, the collection can use both signs in any mirror-symmetric central band, or the plus sign alone on odd rows. More precisely, every actual square contact except those in the error class below has a distinct reflected contact for which the prime has valuation **exactly one**.

## 1. Reflection modulo \(p^2\)

Write \(W_p=((p-1)!+1)/p\) and \(H_n=\sum_{j=1}^n1/j\) modulo \(p\), with \(H_0=0\). Multiplication of the last \(n\) factors of \((p-1)!\) gives the identity
\[
 n!\,n'!\equiv(-1)^{n+1}\big(1+p(H_n-W_p)\big)\pmod{p^2}.
\]
Also \(H_{n'}=H_n\bmod p\) by reflection of the denominators. Thus the involution preserves divisibility by \(p\). If \(n!+c\equiv0\bmod p^2\) and \(H_n\ne W_p\bmod p\), it sends the square contact to a contact of exact valuation one. Call an actual square contact stationary if \(H_n=W_p\bmod p\). Every tame orbit of size two accounts for at most one square contact unless stationary, and the fixed orbits cost only \(O(N/\log N)\).

This same reflection works for a general fixed nonzero integer \(c\) after excluding primes dividing \(c\). It sends the congruence for \(n!+c\) to that for \(c\,n'!+(-1)^{n+1}\); if the first is a nonstationary square, the reflected value has exact valuation one. The half-incidence bound for general \(c\) applies to the combined reflection-closed collection of the original and reciprocal forms, not to the original form alone.

## 2. Stationary contacts have small average incidence

Fix one prime and one shift \(c\), and order the stationary square-contact rows in a single interval. If two consecutive such rows differ by \(h>0\), put \(P_h(x)=\prod_{j=1}^h(x+j)\). They force
\[
 P_h(n)-1\equiv0\pmod{p^2},
 \qquad
 P_h'(n)/P_h(n) = H_{n+h}-H_n\equiv0\pmod p .
\]
Here \(p\nmid c\) and \(n+h<p\), so all canceled factors are units. Likewise, for the reciprocal forms one fixes the coefficient and the sign while counting; the same reasoning applies. For a given \(h\), each distinct starting row modulo \(p\) with these two properties contributes at least two to \(v_p\operatorname{Disc}(P_h-1)\). Indeed, lift the factorization modulo \(p\) into coprime monic factors over \(\mathbb Z_p\), one per irreducible factor. The local factor for this root reduces, after translation, to \(x^r\), \(r\ge2\). The remaining factors are units at the root, so the constant term of the local factor is divisible by \(p^2\). If \(r=2\) its discriminant is divisible by \(p^2\) since the linear coefficient is divisible by \(p\). If \(r\ge3\), the resultant with its derivative has corank at least \(r-1\ge2\) modulo \(p\) (multiplication by the derivative on the quotient by the monic polynomial), again giving at least two. The pairwise unit resultants make these contributions additive.

The discriminant is nonzero. In fact if \(P_h-1=AB\) nontrivially with monic integral \(A,B\), take \(\deg A\le h/2\). At the \(h\) integers \(-1,\ldots,-h\), both factors take values in \(\{-1,1\}\), with opposite signs. The polynomial \(A^2-1\) therefore has \(h\) roots, forcing both degrees to equal \(h/2\); but then \(A+B\) has \(h\) roots and smaller degree, although it is not zero. This is impossible. The roots of \(P_h-1\) have modulus at most \(h+1\), since otherwise every factor of \(P_h\) has modulus greater than one. It follows that \(\log|\operatorname{Disc}(P_h-1)|\ll h^2\log(2h)\).

Count gaps \(h\le H\) across the primes using the discriminants, at cost \(O(H^3\log(2H)/\log N)\). Long gaps per prime cost \(O(N/H)\) and there is at most one final row per interval and sign. With \(\pi(2N)-\pi(N)\ll N/\log N\), the stationary count is
\[
 O\!\left(N/\log N+N^2/(H\log N)+H^3\log(2H)/\log N\right).
\]
Take \(H=N^{1/2}/(\log N)^{1/4}\) and use the mirror-orbit bound. To handle an arbitrary mirror-closed collection, one may bound its stationary exception by counting the entire interval at each prime.

## 3. Local and sparse versions

For a chosen subfamily of \(M\) primes in \([N,2N]\), one can count stationary contacts in unions of at most \(R\) intervals per prime of total length at most \(L\). Separate the gaps within each interval and fixed sign. The preceding argument gives
\[
 B\ll MR+ML/H+H^3\log(2H)/\log N.
\]
In particular for \(1\le L\le2N\), take \(H\) of order \((ML)^{1/4}\) to get \(B\ll MR+(ML)^{3/4}\). For mirror-invariant nonnegative weights, pair the weights orbit-by-orbit; one may bound the stationary contribution by integrating the same bound over mirror-invariant superlevel sets with the specified interval and length constraints. In particular, if \(M=o(N^{1/3})\) and \(R\) is bounded, stationary square contacts on all these primes affect only \(o(N)\) rows, even allowing an interval of length comparable to \(N\).

The argument leaves nonstationary singleton square divisors open. Its gain comes from an exact transfer of their reflected occurrences to simple prime divisors, not from treating factorial residues as independent.
