# A uniform Kummer sieve for prime divisors of fixed shifted powers

*AI-assisted proof note. These bounds count possible prime divisors and give an ordinary-square cutoff on a growing progression. They do not settle squarefreeness of an individual fixed translate.*

Fix integers \(b>1\) and \(c\ne0\) for which \(b,|c|\) are multiplicatively independent; in particular \(b=2,c=3\) is allowed. Let \(S\) be **any** nonempty set of positive exponents, finite or infinite. Write \(s_\ell=|S\bmod\ell|\). There is an effective constant \(\eta>0\) such that, putting \(z=(\log Y)^\eta\),
\[
 \#\{Y<p\le2Y:\ p\mid b^n+c\text{ for some }n\in S\}
 \ \ll_{b,c}\ \frac{Y}{\log Y\,\log z}
 \exp\!\left(\sum_{\substack{\ell\le z\\\ell\ {\rm prime}}}
                    \frac{s_\ell-1}{\ell^2}\right).
 \tag{1}
\]
The right side may always be capped by \(O(Y/\log Y)\). The [checked Dedekind ERH](https://math.mit.edu/~drew/erh/) permits \(z=Y^\eta\). The estimates are uniform in the exponent set and its magnitudes. For a finite menu of size \(m\), (1) gives the factor \(\log(2m)/\log\log Y\) unconditionally, and \(\log(2m)/\log Y\) with the Dedekind ERH input. This improves a union bound over the \(m\) separate exponent rows. The same bound covers the union of both signs \(b^n\pm c\) with the same exponent set, since \(-1\) is an \(\ell\)-th power for odd \(\ell\).

This extends the [conditional Kummer sieve for exponent sets](polynomial-exponents-sparse-prime-support.md) to an effective unconditional saving, records the dependence on growing finite menus, and uses the full bad-prime set including the zero base character. The effective Chebotarev input below is [Lagarias and Odlyzko, Theorems 1.1, 1.3 and 1.4](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf).

## Kummer density and uniform error

Avoid a fixed finite set of auxiliary primes: 2, 3, primes dividing \(bc\), and primes dividing one fixed nonzero two-by-two minor of the rational-prime valuation vectors of \(b,c\). Take a squarefree product \(d\) of allowed auxiliary primes, and use
\[
           K_d=\mathbb Q(\zeta_d,b^{1/\ell},(-c)^{1/\ell}:\ell\mid d).
\]
The two radicands are independent modulo \(\ell\)-th powers over \(\mathbb Q(\zeta_d)\): the two rational primes used in the valuation minor are unramified there, and reduction of that minor modulo \(\ell\) is invertible. Kummer theory gives relative degree \(\ell^2\) for that layer, and distinct auxiliary primes give relatively prime layer degrees, hence linear disjointness over the cyclotomic base. Thus \([K_d:\mathbb Q]=d^2\phi(d)\). Its root discriminant is at most \(C_{b,c}d^3\): the cyclotomic root discriminant is at most \(d\), at each auxiliary \(\ell\) the two degree-\(\ell\) unit radical layers cost at most \(\ell^2\) in root discriminant using their polynomial discriminants, other auxiliary radical layers are unramified there, and primes dividing \(bc\) are tame in the relative extension.

At \(p\equiv1\bmod\ell\), let \((u,v)\in\mathbb F_\ell^2\) be the Kummer character values of \(b,-c\) in additive notation. A hit requires \(v=nu\) for some \(n\in S\). Of the \(\ell^2\) pairs, \(1+(\ell-1)s_\ell\) are compatible: when \(u=0\) only \(v=0\) is allowed. Define a bad prime at \(\ell\) by \(p\equiv1\bmod\ell\) and incompatibility. Its density is
\[
        g(\ell)=\frac{\ell^2-1-(\ell-1)s_\ell}{(\ell-1)\ell^2}
                =\frac{\ell+1-s_\ell}{\ell^2}.
\]
Intersections of the bad conditions have density \(g(d)=\prod_{\ell\mid d}g(\ell)\) by the Kummer direct product over the identity in the cyclotomic part. These are Frobenius unions of conjugacy classes, since the cyclotomic group acts by scaling each Kummer pair. Primes \(p\in(Y,2Y]\) exceed every modulus used below, so no ramification at \(p\mid d\) affects the sieve; primes dividing \(bc\) can also be ignored for large \(Y\).

Uniformly for \(d\le(\log Y)^{1/12}\), effective Chebotarev gives these counts as \(g(d)(\operatorname{Li}(2Y)-\operatorname{Li}(Y))+O_A(Y/(\log Y)^A)\), for any fixed \(A>0\). In the stated range, writing \(n_d=[K_d:\mathbb Q]\), one has \(n_d(\log|\Delta_{K_d}|)^2\ll_{b,c} d^9\log^2(2d)=o(\log Y)\), and summing the standard exponential error over the Frobenius classes is harmless. The possible exceptional term is negligible as well: Lagarias–Odlyzko's stated Stark bound for a normal field bounds \(1/(1-\beta)\) by a constant times \(\max(\log|\Delta_{K_d}|,|\Delta_{K_d}|^{1/n_d})\), which here is \(O_{b,c}(d^3\log(2d))\). Under Dedekind ERH the effective error for the whole union is at most \(O_{b,c}(\sqrt Y\,d^7\log(2Yd))\); this is a conservative polynomial bound obtained also by summing the class estimates.

## Actual prime-support upper bound

Use the Selberg upper-bound sieve with \(R=(\log Y)^{1/24}\) unconditionally or \(R=Y^{1/100}\) under Dedekind ERH. The main term for primes surviving all allowed bad events through \(R\) is bounded by the total prime mass divided by
\[
 G(R)=\sum_{d\le R}\mu^2(d)\prod_{\ell\mid d}\frac{g(\ell)}{1-g(\ell)} .
\]
Only allowed primes are used. The weights are supported on \(e\le R\), with \(|\lambda_e|\le\prod_{\ell\mid e}(1-g(\ell))^{-1}\le e\). For example, diagonalize the main quadratic form using \(y_r=\sum_{r\mid e}\lambda_e g(e)\) and take \(y_r=\mu(r)\prod_{\ell\mid r}(g(\ell)/(1-g(\ell)))/G(R)\); inversion gives the stated bound. Pair terms require \(d=[e,f]\le R^2\), and the summed error is bounded by \(R^4\) times the largest individual error, negligible in both ranges.

Put \(z=R^{1/10}\). In the Euler product over \(\ell\le z\), regard a prime as included with independent probability \(g(\ell)\). Its log product has expected value at most \(\sum_{\ell\le z}(\log\ell)/\ell=(1+o(1))\log z\), since \(g(\ell)\le1/\ell\). Markov leaves a positive proportion of the Euler-product mass at products at most \(R\). Hence
\[
 G(R)\gg\prod_{\ell\le z}(1-g(\ell))^{-1}
         \asymp_{b,c}\log z\cdot
              \exp\!\left(-\sum_{\ell\le z}\frac{s_\ell-1}{\ell^2}\right),
\]
with the fixed omitted primes changing only constants. This proves (1). If \(|S|=m\), bound \(s_\ell-1\le\min(m-1,\ell-1)\) and sum separately below and above \(m\); the exponential factor is \(O(\log(2m))\).

## Ordinary square exclusion on a growing progression for \(+3\)

Take \(L=(\log J)^{1/10}\), \(M=\operatorname{lcm}(1,\ldots,\lfloor L\rfloor)\), and \(n=1+Mj,\ 1\le j\le J\). All primes \(p\le L\) are square-clear since the order of 2 modulo \(p^2\) divides \(p(p-1)\) for odd \(p\), both coprime factors divide \(M\), and the anchor \(2^1+3=5\) is squarefree. At \(p=2\) the values are odd. For an ordinary prime \(p>L\) (meaning \(2^{p-1}\not\equiv1\bmod p^2\)), \(p\nmid M\). A possible tame hit requires \(-3/2\in\langle 2^M\bmod p\rangle\), so \(t_p=\operatorname{ord}_p(2^M)\ge \operatorname{ord}_p(-3/2)\gg\log p\), independently of \(M\). The last inequality follows because \(p\) divides the nonzero integer \((-3)^e-2^e\) at the latter order \(e\). Lifting the order gives at most one square-owner class of \(j\) modulo \(p t_p\).

For all auxiliary primes \(\ell\le z\le L\) in the sieve, this whole progression has \(s_\ell=1\). On the dyadic prime intervals of size at least \(\sqrt Y\), with \(Y\asymp J\log J\log\log J\), (1) bounds the total number of prime candidates by \(O(Y/(\log Y\log\log Y))\); the smaller primes add only \(O(\sqrt Y)\). The aggregate period loss is at most
\[
    \sum_{\substack{L<p\le Y\\p\ {\rm candidate}}}
               \left(1+\frac{J}{p t_p}\right)
      \ll\frac{Y}{\log Y\,\log\log Y}
                +J\sum_{p>L}\frac1{p\log p}
      \ll\frac{Y}{\log Y\,\log\log Y}+\frac{J}{\log L}.
\]
Therefore for a sufficiently small absolute \(a>0\), a positive absolute proportion of these actual rows have no **ordinary** square prime through \(aJ\log J\log\log J\). The cutoff is in the progression index \(J\), not in the original exponent \(n\), and no Wieferich-tail bound is asserted.

One can additionally restrict the original exponent to be prime. Use \(L=c_0\log\log J\) with a small fixed \(c_0>0\), so \(M\) is polylogarithmic in \(J\). Siegel–Walfisz gives \(N_J\sim MJ/(\phi(M)\log J)\asymp J\log L/\log J\) prime exponents. The same sieve, using \(s_\ell=1\) only for \(\ell\le L\) and ignoring other prime exclusions, bounds the candidate prime count on a dyadic interval of size \(V\ge J^{1/3}/2\) by \(O(V/(\log V\log L))\). For \(L<p\le J^{1/3}\), Brun–Titchmarsh applied in the modulus \(Mpt_p\) bounds the prime rows lost by \(O(N_J/\phi(pt_p))\); a nonreduced progression contributes at most one prime, and all such exceptions total \(o(N_J)\). Since \(\phi(t_p)\gg\sqrt{\log p}\), the sum of these proportions is \(o(1)\). For bigger \(p\), count all integer rows per period and use the restricted support bound on dyadic intervals. The weighted period loss is \(O(J/(\log J\log L))=o(N_J)\), and the number of candidate primes up to \(aJ(\log L)^2\) is \(O(aN_J)\). Hence a positive proportion of the genuine prime rows in this growing progression avoid all ordinary squares through that cutoff, again in \(J\), with the same limitations.
