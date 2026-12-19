# Valuation-stabilizer descent for factorial orbit corridors

*AI-assisted partial proof, December 2026. The main theorem concerns simultaneous factorial divisibilities in specified rational windows.*

The field degree in the earlier [nonsplit orbit bound](factorial-superlogarithmic-rational-orbit-corridors.md#8-a-stronger-resultant-count-for-all-the-nondegenerate-trace-markers) can be reduced from the degree of the decomposition field to the degree cut out by the actual valuation profile. For example, at denominator 20 and \(p\equiv9\bmod20\) this reduces the degree from four to two. The count for fixed offsets improves from \(X^{3/4}\) to \(X^{1/2}\), and the two independently moving offsets may be as large as any fixed power \(X^\eta\) with \(\eta<1/6\), rather than \(\eta<1/12\). At these particular anchors the [exact phase calculation](factorial-twentieth-and-twenty-fourth-orbit-phases.md) gives still stronger fixed-offset results.

## Stabilizer and descent

Fix \(d\ge3\), a unit \(r\bmod d\), and \(1\le j<d\). Let \(f=\operatorname{ord}_d(r)\), let \(L=\mathbb Q(\zeta_d)\), and write
\[
 A(u)=\sum_{i=0}^{f-1}[u j r^i]_d,\qquad
 S=\{s\in(\mathbb Z/d\mathbb Z)^\times:A(su)=A(u)\ \forall u\},\quad
 K=L^S,\quad D=[K:\mathbb Q].
\]
The brackets are least positive residues and repeated orbit entries are retained in this sum. The subgroup \(S\) contains \(r\). If \(A\) is not constant, \(A(-u)=fd-A(u)\) implies that \(-1\notin S\), so \(K\) is CM.

For \(p\equiv r\bmod d\), take \(q=p^f\) and the Gauss sum \(G\) for the character \(\bar\omega^{j(q-1)/d}\) over \(\mathbb F_q\). Put \(M=G^d/p^{A(1)}\). The \(d\)-th power kills the additive cyclotomic action, so \(M\in L\). Its only finite valuations are over \(p\), with values \(A(u)-A(1)\) at the places labeled by \(u\). These assertions follow from the [Gross–Koblitz formula](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) and the Gauss norm identity; here \(p\) is unramified in \(L\). Its complex absolute value at every embedding is \(p^{fd/2-A(1)}\).

For \(s\in S\), the ratio \(\sigma_s(M)/M\) has trivial ideal and all complex magnitudes one. It is a root of unity. Thus \(M^w\in K\) for \(w=|\mu(L)|\). Its valuation stabilizer is exactly \(S\). In \(K\), \(p\) splits completely, since \(r\in S\); the normalized exponents \(e_\sigma=w(A(u)-A(1))\) have \(e_1=0\) and constant conjugate-pair sum. The labels may be inverted if embeddings are used to index conjugate prime ideals.

## Counting actual contacts

For each distinct \(a=[jr^i]_d\), take \(b\in[1,d-1]\) with \(bp+a\equiv0\bmod d\), and put \(N_a=(bp+a)/d-1\). Prescribe a fixed nonzero integer shift \(c_a\) and an integer offset \(t_a=o(X)\), and require
\[
                  p\mid (N_a+t_a)!+c_a
                  \qquad(X\le p\le2X)
\]
at every entry. A unit contact transfers to a nonzero rational residue for \(\Gamma_p(a/d)\), up to sign, by multiplying or dividing the local factors \(a/d-1+\ell\). Since \(w\) is even the signs disappear in the congruence for \(M^w\). The rational coefficient height is \(O_{d,\mathbf c}(\sum_a(1+|t_a|)\log(2+|t_a|))\); repeated entries have bounded multiplicity.

Choose an integral ideal \(I\) from a fixed list of inverse ideal-class representatives in \(K\), so that \(\mathfrak p I=(\pi)\) at the distinguished prime. Discard the fixed primes dividing the representative norms. Balance the generator by units so that all embedding magnitudes and all integral-basis coordinates are \(O(X^{1/D})\). The ideal of \(M^w/\prod_{\sigma\ne1}\sigma(\pi)^{e_\sigma}\) depends only on \(I\) and the profile. Its complex magnitudes also depend only on \(I\) and the profile: the conjugate-pair sums of \(e_\sigma\) are constant and \(N(\pi)=p\,N(I)\). Comparing this quotient with any one example for the same \(I\) therefore leaves just a root of unity. This gives a finite list of exact monomial normalizations, including when \(K\) does not have class number one.

Use an integral basis with first element 1, write \(\pi=z+\beta\), and eliminate \(z\) at the distinguished prime by \(\sigma(\pi)\equiv\sigma(\beta)-\beta\bmod\mathfrak p\). All the conjugates in the monomial with nonzero exponent are units there. On clearing denominators the contact congruences imply \(\mathfrak p\mid F(\beta)\), for one of finitely many coefficient choices. The polynomial \(F\) is a difference of two distinct monomials in the independent linear forms \(\sigma(\beta)-\beta\), \(\sigma\ne1\). In embedding coordinates these forms are independent on the space modulo the diagonal. The exponent vector is nonzero, so \(F\) is nonzero even if its two terms have equal total degree. For example, the equal-degree nonconstant case occurs at \((d,r,j)=(26,3,5)\), where \(A(1)=39\) and the values of \(A\) are \(13,39,65\).

When \(F(\beta)\ne0\), a prime \(p\) must divide the integer norm of \(F(\beta)\). In a dyad this gives \(O(1+L_{\mathbf t}/\log X)\) candidate primes for each \(\beta\), where \(L_{\mathbf t}\) bounds the offset coefficient log heights. A candidate prime allows at most \(D\) values of \(z\bmod p\), by the monic norm polynomial, and hence that many integer values in its coordinate interval. When \(F(\beta)=0\), bounded-degree polynomial zero counting on the \(D-1\) coordinate box gives \(O(X^{(D-2)/D})\) possibilities for \(\beta\); use all \(O(X^{1/D})\) values of \(z\) in this case. The nonzero norm of the resulting generator has only \(O(1)\) prime divisors in the dyad. The total is therefore
\[
                    O\!\left(X^{1-1/D}(1+L_{\mathbf t}/\log X)\right).
\]
If \(\ell\) distinct offsets vary independently up to \(H=o(X)\), this is \(O(X^{1-1/D}(H+1)^{\ell+1})\) after summation. In particular this is \(o(X)\) for \(H=o(X^{1/(D(\ell+1))})\); any strictly smaller fixed power also gives \(o(X/\log X)\). If \(A\) is constant, \(M\) itself is a root of unity, giving only the earlier rational identity test: a rational combined target different from \(\pm1\) contributes a fixed nonzero numerator after taking an even power.

## Examples and a restricted single contact

| \((d,r,j)\) | Frobenius order | Decomposition-field degree | Stabilizer-field degree |
| --- | ---: | ---: | ---: |
| \((20,9,1)\) | 2 | 4 | 2 |
| \((21,4,1)\) | 3 | 4 | 2 |
| \((24,11,1)\) | 2 | 4 | 2 |
| \((28,9,1)\) | 3 | 4 | 2 |
| \((33,4,1)\) | 5 | 4 | 2 |

For one actual contact at a chosen orbit anchor, the other gamma factors need not themselves have factorial contacts. If their remaining product, raised to the powers entering \(M\), has a rational representative of numerator and denominator at most \(U\), enumerate those \(O(U^2)\) possibilities as in the [earlier restricted single-contact argument](factorial-superlogarithmic-rational-orbit-corridors.md#8-a-stronger-resultant-count-for-all-the-nondegenerate-trace-markers). Replace the old field degree in that bound by \(D\). For \(H\le X^\alpha\) and \(U\le X^\beta\), this gives a power saving if \(\alpha+\beta<1/(2D)\), for example \(1/4\) instead of \(1/8\) in the first row. No bound is proved on how often an arbitrary remaining gamma product lies in this subclass.

For several independent markers, one may similarly use the fixed field of their joint stabilizer in the earlier [rank bound](factorial-superlogarithmic-rational-orbit-corridors.md#10-multiple-independent-congruences-geometric-lemma-and-bound). Passing to the joint quotient preserves all linear relations among their valuation vectors. None of these changes rules out an unrestricted isolated prime-square owner of a fixed shifted factorial.
