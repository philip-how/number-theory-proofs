# Uniform root discriminants of pure factorial fields and moving radical-tower disjointness

22 December 2026. The discriminant calculation is unconditional. Its final specialization consequence uses the named checked bounded-degree Vojta input through the [factorial cofactor discriminant dichotomy](factorial-cofactor-discriminant-dichotomy.md).

Let \(d=d(n)\ge2\) be any integer, let \(a=a_n\in\mathbb Q^\times\), and assume
\[
                         \log d+h(a)=o(n),
\]
with \(h(a)=\log\max(|\mathrm{num}(a)|,\mathrm{den}(a))\) in lowest terms. Put
\[
 L=\mathbb Q(\zeta_d),\qquad
 E=L((n!/a)^{1/d}),\qquad F=\mathbb Q((n!/a)^{1/d})
\]
for any chosen root. For all sufficiently large \(n\), \(T^d-n!/a\) is irreducible even over \(L\). Uniformly over these varying degrees and heights,
\[
 \boxed{\ 
 \log\operatorname{rd}(E)=nC_d+o(n),\qquad
 \log\operatorname{rd}(F)=nC_d+o(n),\qquad
 C_d=\sum_{j\ge1}\frac{1-\gcd(d,j)/d}{j(j+1)}. \ }
 \tag{1}
\]
The error can be taken as \(O(\log d+h(a))+o(n)\), where the last \(o(n)\) depends only on ordinary prime distribution, not on \(d\) or \(a\). Thus if \(d\to\infty\), both normalized log root discriminants are \((1+o(1))n\), even when \(d\) grows subexponentially on the stated scale.

This extends the fixed-degree Kummer exception coefficient in the earlier cofactor discriminant dichotomy. No abc estimate is needed for (1).

## 1. Irreducibility

The rational primes dividing \(d\) or the numerator or denominator of \(a\) have total logarithmic prime weight at most \(\log d+2h(a)=o(n)\). By the prime number theorem there is a prime \(q\in(n/2,n]\) outside this support for all large \(n\). It is unramified in \(L\), because \(q\nmid d\). At any place of \(L\) over \(q\), \(n!/a\) has valuation exactly one. Hence the polynomial is Eisenstein over that discrete valuation ring and irreducible over \(L\), as claimed. Since \(L\) contains all \(d\)-th roots of unity, \(E/L\) is cyclic of degree \(d\).

## 2. Good and bad local contributions

At a rational prime \(p\nmid d\) outside the support of \(a\), the base \(L/\mathbb Q\) is unramified. At every prime of \(L\) above \(p\), the valuation of \(n!/a\) is \(v_p(n!)\). Tame Kummer theory gives the ramification index
\[
                         e_p=d/\gcd(d,v_p(n!)).
\]
For example this follows from adjoining the root of the unit part in an unramified extension, where residue characteristic is prime to \(d\); the uniformizer valuation then gives exactly the displayed index. The normalized contribution to the log root discriminant of \(E/L\) is therefore
\((1-1/e_p)\log p\) by the tame different formula.

There is a uniform bound at primes dividing \(d\), even as \(d\) changes. At a local place \(\mathfrak p\) of \(L\) above \(p\), take an extension place of \(E\) of ramification index \(e\mid d\). Its maximal unramified part has trivial different. The remaining totally ramified extension of degree \(e\) has different exponent at most \(e-1+e\,v_{\mathfrak p}(e)\) when measured in the normalized extension-prime valuation: a uniformizer generates the totally ramified extension with an Eisenstein minimal polynomial, and differentiating it gives this upper bound. Indeed the potentially nonzero derivative terms have distinct residue classes of their valuations modulo \(e\), so cannot cancel the leading term of valuation \(e-1+e\,v_{\mathfrak p}(e)\). It follows that the normalized local contribution after dividing by extension degree is at most \(1+v_{\mathfrak p}(e)\le1+v_{\mathfrak p}(d)\), times the base prime weight.

When summed over \(\mathfrak p\mid p\) and divided by \([L:\mathbb Q]\), this is at most \((1+v_p(d))\log p\): use \(\sum e(\mathfrak p/p)f(\mathfrak p/p)=[L:\mathbb Q]\) and \(v_{\mathfrak p}(d)=e(\mathfrak p/p)v_p(d)\). Hence all primes dividing \(d\) contribute \(O(\log d)\). The other primes in the support of \(a\) are tame, with normalized contribution at most \(\log p\) each, so their total is \(O(h(a))\). Removing the formal good-prime formula at these bad primes costs no more than the same bound.

Finally \(\log\operatorname{rd}(L)\le\log d\) by the cyclotomic discriminant formula. We obtain
\[
 \log\operatorname{rd}(E)
   =\sum_p \left(1-\frac{\gcd(d,v_p(n!))}{d}\right)\log p
        +O(\log d+h(a)).
\]
The standard tower and compositum discriminant inequalities give
\(\operatorname{rd}(F)\le\operatorname{rd}(E)\le
\operatorname{rd}(F)\operatorname{rd}(L)\); hence replacing \(E\) by \(F\) costs \(O(\log d)\).

## 3. Uniform factorial-bin evaluation

The weights \(1-\gcd(d,j)/d\) lie in \([0,1]\) for all \(d,j\). Primes below \(\sqrt n\) contribute \(O(\sqrt n)\). For each fixed \(j\ge1\), above that threshold the corresponding valuation-\(j\) prime bin has endpoints \(n/(j+1),n/j\), and its logarithmic mass is \(n/(j(j+1))+o_j(n)\) by the prime number theorem. For any fixed \(J\), the errors in the first \(J\) bins are \(o_J(n)\) independently of \(d\); the omitted prime mass is \(O(n/J)\), and the omitted coefficient-series tail is also \(O(1/J)\). Taking \(J\) arbitrarily large proves uniform convergence to \(C_d\), establishing (1).

For each fixed \(j\), \(\gcd(d,j)/d\le j/d\to0\) as \(d\to\infty\). Dominated convergence in the summable series gives \(C_d\to1\). In the fixed quadratic case \(C_2=(\log 2)/2\).

## 4. Fixed cofactor covers are disjoint from explicit moving radical towers

Fix a regular finite Galois cover of the rational line over a fixed base field \(K_0\), and consider its specializations at actual shifted-factorial cofactors \(R=(n!+c)/B\) for fixed \(c\ne0\), \(B\to\infty\), \(R\ge(n!+c)^\delta\) for some fixed \(\delta>0\). By the checked-Vojta discriminant dichotomy applied to all proper subgroup quotient covers, its specialization has full generic group for all large rows, and there is a common \(\eta>0\) such that every nontrivial subextension over \(K_0\) has root discriminant at least \((n!)^\eta\). A proper nontrivial subgroup quotient has degree at least two and so cannot have a low-discriminant point; that also ensures the full specialization group.

For every moving \(d=d(n)\) and \(a_n\) allowed in (1), the full radical extension \(K_0E\) has root discriminant at most \(\operatorname{rd}(K_0)\exp(O(n))\). Hence the specialization field is linearly disjoint over \(K_0\) from \(K_0E\): a nontrivial intersection would be one of the stipulated high-discriminant subextensions but would have root discriminant at most that of \(K_0E\), contrary to \(\log(n!)\sim n\log n\).

For a concrete simultaneous choice take \(a_n=1\) and \(d=\operatorname{lcm}(1,2,\dots,M)\) where \(M=M(n)=o(n)\) tends to infinity. The prime number theorem gives \(\log d=O(M)=o(n)\). The field \(E\) contains the roots of unity and all \(j\)-th roots of \(n!\) for every \(1\le j\le M\), yet its normalized log root discriminant is \((1+o(1))n\). Thus the specialization is disjoint from this entire growing factorial radical tower. The same reasoning handles the compositum of \(o(\log n)\) such towers at factorial arguments comparable to \(n\), provided their respective \(\log d+h(a)\) budgets are uniformly \(o(n)\); use submultiplicativity, giving total log root discriminant \(o(n\log n)\).

This disjointness conclusion does not assert existence of genuine actual square owners, nor imply exclusion of unrestricted isolated owners.


## 5. Simultaneous formula for every subfield of the growing tower

In fact (1) has a subfield form. The extension \(E/\mathbb Q\) is the splitting field of \(T^d-n!/a\), hence Galois. Write \(G=\operatorname{Gal}(E/\mathbb Q)\) and \(U=\operatorname{Gal}(E/L)\cong C_d\), a normal cyclic subgroup. For **any** subfield \(M=E^H\), with no degree restriction, put
\[
                   m=[ML:L]=[M:M\cap L]=d/|H\cap U|.
\]
The formula is uniform over all such subfields:
\[
 \boxed{\qquad
 \log\operatorname{rd}(M)=nC_m+O(\log d+h(a))+o(n),
 \qquad C_1=0.
 \qquad} \tag{2}
\]
In particular the cyclotomic subfields \(M\subseteq L\) have log root discriminants \(o(n)\). Every other subfield has log root discriminant at least \(((\log 2)/2-o(1))n\). If \(m\to\infty\), its log root discriminant is \((1+o(1))n\).

To verify (2), at a good rational prime \(p\) the absolute inertia subgroup of \(E/\mathbb Q\) lies in \(U\) because \(L/\mathbb Q\) is unramified at \(p\). Writing \(j=v_p(n!)\), its order is \(d/\gcd(d,j)\), so it is exactly the subgroup generated by \(\tau^j\) for any generator \(\tau\) of the cyclic \(U\). The subgroup \(H\cap U\) is characteristic in \(U\) and consequently normal in \(G\). For every coset \(gH\) of \(G/H\), the inertia stabilizer is \(I_p\cap gHg^{-1}=I_p\cap(H\cap U)\). Thus all inertia orbits on the embeddings of \(M\) have the same size, namely the order of \(\tau^j\) in \(U/(H\cap U)\), or \(m/\gcd(m,j)\). The tame discriminant formula for a possibly non-Galois subfield gives the normalized contribution \(1-\gcd(m,j)/m\) times \(\log p\). At bad primes, relative discriminants in the tower \(E/M/\mathbb Q\) bound the individual normalized contribution of \(M\) by that of \(E\). The estimate in Section 2 bounds their combined weight by \(O(\log d+h(a))\). The same uniform factorial-bin argument now gives (2).

If \(m=2\), \(C_2=(\log2)/2\); if \(m=3\), just the first two bins contribute \(4/9>(\log2)/2\); and if \(m\ge4\), the first bin alone contributes at least \(3/8>(\log2)/2\). This gives the stated uniform dichotomy. In particular the smallest asymptotic noncyclotomic root-discriminant coefficient in a pure factorial tower occurs in the quadratic radical layer, whenever that layer is present. The proof of \(C_m\to1\) is the same dominated-convergence argument as before.
