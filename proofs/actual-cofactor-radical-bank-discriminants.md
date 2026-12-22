# Uniform discriminants of arbitrary rational radical banks, and actual cofactor disjointness

22 December 2026. The local/global discriminant formula is unconditional, using tame Kummer theory, local Artin reciprocity and the conductor-discriminant formula. It strengthens the [pure factorial moving-degree discriminant law](factorial-radical-tower-uniform-discriminants.md) from one radical to an arbitrary finite bank with no bound on the bank's cardinality. The cofactor applications use the separately named checked abc and Vojta inputs specified below. They do not exclude arbitrary actual square owners.

Let \(d\ge2\) and let \(\alpha_1,\ldots,\alpha_k\in\mathbb Q^\times\), with \(k\) any positive integer. Put
\[
 L=\mathbb Q(\zeta_d),\qquad
 E=L(\alpha_1^{1/d},\ldots,\alpha_k^{1/d}).
\]
These data may vary without restriction. For each rational prime \(p\) define
\[
 g_p=\gcd(d,v_p(\alpha_1),\ldots,v_p(\alpha_k)),
\]
with gcd of zero valuations interpreted in the usual way. Then
\[
 \boxed{\quad
 \log\operatorname{rd}(E)
 =\sum_{p\nmid d}\left(1-\frac{g_p}{d}\right)\log p+O(\log d).
 \quad} \tag{1}
\]
The constant is absolute, independent of the number, heights, signs, exponents, and dependencies of the rational radicals. In particular, if \(S\) is the set of rational primes appearing in numerators or denominators of the \(\alpha_i\), then
\[
                  \log\operatorname{rd}(E)
                  \le \sum_{p\in S}\log p+4\log d. \tag{2}
\]
The displayed absolute constant is not optimized.

## 1. Good primes

The extension \(E/L\) is abelian of exponent dividing \(d\), because an automorphism sends each chosen root to that root multiplied by a \(d\)-th root of unity, and \(L\) already contains all those roots of unity. For \(p\nmid d\) the extension \(L/\mathbb Q\) is unramified there. Over the maximal unramified extension of each completion \(L_{\mathfrak p}\), every unit has a \(d\)-th root (by the separability of the corresponding residue polynomial and Hensel lifting). The radical extension over that unramified field is thus obtained by adjoining powers \(\pi^{v_p(\alpha_i)/d}\) of a local uniformizer. Its ramification index is the least common multiple of \(d/\gcd(d,v_p(\alpha_i))\), namely \(d/g_p\). The extension is tame, giving the normalized relative discriminant coefficient \(1-g_p/d\). All base places over \(p\) have that same index; since \(L/\mathbb Q\) is unramified, summing their normalized weights gives exactly the summand in (1).

## 2. A bad-prime bound independent of the bank size

A bound using only the raw extension degree would introduce an unnecessary dependence on \(k\). Instead fix \(p\mid d\) and a place \(\mathfrak p\mid p\) in \(L\); put \(e_0=e(L_{\mathfrak p}/\mathbb Q_p)\). Write \(U^s=1+\mathfrak p^s\) for the principal-unit filtration. The \(p\)-adic logarithm and exponential identify \(U^s\) with the additive ideal \(\mathfrak p^s\) for integers \(s>e_0/(p-1)\). Choose \(s=\lfloor e_0/(p-1)\rfloor+1\). Therefore
\[
                (U^s)^d=U^{s+v_{\mathfrak p}(d)}.
\]
Under local Artin reciprocity every character of the local abelian Kummer extension has order dividing \(d\), so it is trivial on all \(d\)-th powers in \(L_{\mathfrak p}^{\times}\), in particular on this last unit subgroup. Its conductor exponent is at most \(s+v_{\mathfrak p}(d)\). The local conductor-discriminant formula says the relative discriminant exponent normalized by the local extension degree is the average of these conductor exponents. Hence the normalized relative discriminant contribution at the base place is at most
\[
 s+v_{\mathfrak p}(d)
 \le e_0/(p-1)+1+e_0 v_p(d).
\]
Multiply by the weights \(\log N\mathfrak p/[L:\mathbb Q]\) and sum over all base places above \(p\). Because \(\sum_{\mathfrak p\mid p}e_0 f_{\mathfrak p}=[L:\mathbb Q]\) and \(\sum f_{\mathfrak p}\le[L:\mathbb Q]\), the resulting bound is
\[
                 (1/(p-1)+1+v_p(d))\log p.
\]
Summed over \(p\mid d\), this is at most \(3\log d\). The cyclotomic base has \(\log\operatorname{rd}(L)\le\log d\). These nonnegative extra terms prove (1)–(2), regardless of the number of radicals.

## 3. Moving banks built from the actual repeated prime factors

For a fixed shift in factorials let \(N=n!+c\), \(T=\log(n!)\). For a fixed shifted power let \(N=A^n+c\), \(T=n\log A\). In either case the named [checked rational abc inequality](https://math.mit.edu/~drew/abc/) implies \(\log(N/\operatorname{rad}N)=o(T)\): the base term has log radical \(O(n)\) in the factorial case and \(O(1)\) in the power case; the fixed shift and bounded gcd cost \(O_c(1)\).

Consequently the actual set \(S_{\rm rep}=\{p:p^2\mid N\}\) of all repeated prime factors has
\[
 \sum_{p\in S_{\rm rep}}\log p\le\log(N/\operatorname{rad}N)=o(T).
\]
Let \(S\) be their union with the prime support of the backbone \(n!\) or \(A^n\), and of \(c\). One may also add any moving prime set whose total logarithmic prime weight is \(o(T)\). We still have \(\sum_{p\in S}\log p=o(T)\).

At any choice of moving positive degree \(d\ge2\) with \(\log d=o(T)\), form the full radical bank
\[
 \mathcal E_n=\mathbb Q\big(\zeta_d,(-1)^{1/d},p^{1/d}:p\in S\big).
\]
It contains every \(d\)-th root of every rational number supported on \(S\). In particular it contains \(d\)-th roots of the **actual square-owner primes**, as well as every base-factor radical. The bound (2) gives \(\log\operatorname{rd}(\mathcal E_n)=o(T)\), with no additional restriction on the number of primes or on the total degree of this extension.

Take any fixed regular finite Galois cover over a fixed number field \(K_0\). At a genuine unbounded powerful divisor \(B\mid N\), let it specialize at the true cofactor \(R=N/B\). The checked bounded-degree Vojta deductions in the [factorial discriminant dichotomy](factorial-cofactor-discriminant-dichotomy.md) and [shifted-power discriminant gap](shifted-power-cofactor-discriminant-gap.md) show, by applying them to its finitely many proper subgroup quotient covers, that the specialization has full generic group and every nontrivial specialization subextension has absolute root discriminant at least \(\exp(\eta T)\) for a common \(\eta>0\). In the factorial case \(R\ge N^\delta\) eventually by checked abc; in the power case \(B\) is subexponential by that same input.

It follows that the entire specialization field is linearly disjoint, over \(K_0\), from \(K_0\mathcal E_n\). A nontrivial intersection would be such a high-root-discriminant specialization subextension but would have root discriminant at most \(\operatorname{rd}(K_0\mathcal E_n)=\exp(o(T))\). Full generic specialization is also disjoint from any chosen subbank. For example the same one bank can include all \(j\)-th roots for \(1\le j\le M\) by taking \(d=\operatorname{lcm}(1,\ldots,M)\) with \(M=o(T)\).

Thus genuine cofactor specializations cannot be explained by this extremely large moving radical bank of all repeated prime factors and all backbone primes. This is a structural independence result at actual square owners. It does not imply that ordinary cofactors themselves must admit such a radical explanation, and it is not a proof of fixed-shift squarefree infinitude.
