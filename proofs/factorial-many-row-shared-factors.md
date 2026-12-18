# Shared factors across many shifted-factorial rows

*AI-assisted proof note, December 2026. The shared-factor bounds are unconditional. They do not exclude isolated square divisors.*

Fix \(U>1\) and a finite set of nonzero integer shifts. Suppose \(k\ge2\) distinct indices \(n_i\in[X,UX]\) have shifts \(c_i\) in that menu, and let \(G\) be the part of their common gcd \(\gcd_i(n_i!+c_i)\) supported on primes exceeding \(\max n_i\). For fixed shifts, the factors excluded from \(G\) are bounded uniformly: if \(p\le\max n_i\) divides the common gcd, use the row at the largest index, where a fixed \(p\mid c_i\) eventually occurs to exactly its valuation in \(c_i\). In particular, this statement controls the full common gcd up to a bounded factor for fixed shifts.

For fixed \(k\), we prove
\[
 \log G\ll_{k,U,c} X(\log X)^{1/k}.
\tag{1}
\]
Uniformly, if \(k\ge 2+\lceil\log_2\log X\rceil\), then
\[
 \log G\ll_{U,c} X\log\log X.
\tag{2}
\]
For each fixed \(m\ge1\) there is a constant \(C_m\) such that, if \(k\ge C_m(\log X)^{1/m}\), then
\[
 \log G\ll_{m,U,c}X .
\tag{3}
\]
The same high-prime conclusions apply to \(n_i!+f(n_i)\) for a fixed nonzero integer polynomial \(f\). More generally the proof allows nonzero polynomially bounded shifts with absolute ratios bounded above and below by fixed positive constants. For repeated equal indices with different fixed shifts the common gcd is already bounded by a nonzero difference of shifts.

## Proof

The cancellation at close indices and nonvanishing using a prime between separated indices have precedents in [Lai, Lemma 2.4](https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/on-the-largest-prime-divisor-of-n-1/2919EE40454E1FFF2D9C4C18CA028EA0). The case \(k=2\) of (1) is the [previous separation bound](factorial-exact-once-matchings.md#1-separating-common-prime-factors). Here the simultaneous approximation is in all \(k\) coordinates.

If two consecutive indices \(n_i<n_{i+1}\) have gap at most \(X^{3/4}\), \(G\) divides the nonzero integer
\[
 c_i\prod_{n_i<j\le n_{i+1}}j-c_{i+1}.
\]
It is nonzero for large \(X\) even for the comparable moving shifts. Its logarithmic height is \(O(X^{3/4}\log X)\), sufficient for all three claims. Otherwise every gap exceeds \(X^{3/4}\). By [Baker–Harman–Pintz](https://doi.org/10.1112/plms/83.3.532) each such gap contains \(\gg_U X^{3/4-0.525}\) primes, by partition into intervals of length a sufficiently large constant times \(X^{0.525}\). We will use only fixed, \(O(\log\log X)\), or bounded-support selections of the rows. In each case there is a prime in each relevant gap not dividing any of the chosen shifts: a polynomially bounded shift has only \(O(1)\) prime divisors exceeding \(X\). This includes any intervening gap used when some row coefficients vanish.

For a nonzero integer vector \(a=(a_i)\), write the reduced positive fraction \(\prod_i(n_i!)^{a_i}\) as \(A/B\), and put \(b=\sum_i |a_i|\), \(\ell=\sum_i a_i n_i\). Legendre's formula and the weighted prime count give
\[
 \log A+\log B
 \ll_U |\ell|\log X+bX.
\tag{4}
\]
Indeed \(v_q(n_i!)=n_i/(q-1)+O(1+\log X/\log q)\), and the sums of the errors weighted by \(\log q\) over \(q\le UX\) are \(O_U(X)\), using \(\pi(UX)\ll_U X/\log X\). The main term uses \(\sum_{q\le UX}\log q/(q-1)\ll_U\log X\).

Every factorial is a unit modulo \(G\), as is every shift \(c_i\) when \(G>1\); hence \(A/B\equiv\prod_i(-c_i)^{a_i}\bmod G\). Clearing denominators gives a marker of logarithmic height \(O_U(|\ell|\log X+bX)\), also absorbing the polynomial height of the shifts. It is nonzero: at the largest supported index choose a prime between it and the preceding supported index, avoiding the shifts. It divides that largest factorial and none of the earlier supported factorials. If only one index is supported, choose a prime in \((n_i/2,n_i]\) avoiding the shifts. The two rational numbers in the marker have distinct valuations at the chosen prime. Consequently
\[
 \log G\ll_{U,D} |\ell|\log X+bX.
\tag{5}
\]

For fixed \(k\), order the \((Q+1)^k\) values \(\sum_i u_i n_i\), \(u_i\in\{0,\ldots,Q\}\). Two have a difference of size \(O_U(k X/Q^{k-1})\) (equal values are permitted). Their difference vector has \(b\le kQ\), and \(Q\asymp(\log X)^{1/k}\) in (5) proves (1). For (2) retain only \(k_0=2+\lceil\log_2\log X\rceil\) rows, take \(Q=1\), and use the more precise average gap \(O_U(k_0 X/(2^{k_0}-1))\), so both terms in (5) are \(O_U(X\log\log X)\). For (3), order instead the \(\binom{k}{m}\) sums of \(m\) distinct indices. Two give a difference vector supported on at most \(2m\) rows with \(|\ell|\ll_{m,U}X/\binom{k}{m}\) and \(b\le2m\). When \(k\ge C_m(\log X)^{1/m}\), this makes (5) \(O_{m,U}(X)\). Only the at most \(2m\) nonzero coefficients matter in finding a prime to prove nonvanishing.

For example, fixing \(0<\epsilon<1\), a prime with \(\log p\ge X(\log X)^\epsilon\) can divide at most a constant number of the rows, for all sufficiently large \(X\): choose fixed \(k>1/\epsilon\) in (1). If such primes cover a positive fraction of fixed-shift square-divisor rows in a block, there are \(\gg X\) distinct square owners in that range. This does not put most owners there.

## An unconditional density criterion for one factorial shift

Fix a nonzero squarefree integer \(c\), and let \(\mathcal S_c\) be the primes that square-divide \(n!+c\) for some \(n<p\). Negative shifts are read for sufficiently large \(n\), when \(n!+c>0\). For large \(n\), no \(p\le n\) can square-divide the term: if \(p\nmid c\) it cannot even divide it, while for the finitely many \(p\mid c\) the valuation in the term is eventually one. The following implication is unconditional:
\[
 \sum_{p\in\mathcal S_c}
       \frac{\log\log(3p)}{\log p}<\infty
 \quad\Longrightarrow\quad
 n!+c\text{ is squarefree for a density-one set of }n .
\tag{6}
\]
To see this, put \(L_p(X)=\#\{X<n\le2X:p^2\mid n!+c\}\). At consecutive hits \(n,n+h\), the prime square divides \(P_h(n)-1\), where \(P_h(T)=\prod_{i=1}^h(T+i)\). All hits are below \(p\). For gaps \(h\le H\), the polynomial modulo \(p\) gives at most \(h\) possible starting rows for each \(h\); there are \(O(X/H)\) larger gaps. Optimizing \(H\asymp X^{1/3}\) gives \(L_p(X)\ll X^{2/3}\). Alternatively every gap costs \(\gg\log p/\log X\) by the size of \(P_h(n)-1\), so \(L_p(X)\ll1+X\log X/\log p\). Since an actual witness has \(\log p\ll X\log X\), the endpoint \(1\) is absorbed. If \(X\ge(\log p)^3\), the first bound divided by \(X\) is \(\ll1/\log p\); otherwise the second divided by \(X\) is \(\ll\log\log(3p)/\log p\). Summing over \(p>X\), convergence makes the proportion of covered rows tend to zero in every dyadic block, which implies density one of squarefree values.

If the squarefree values have density zero, the proof conversely forces at least a constant amount of this weight in every shell \(X<p\le\exp(CX\log X)\); iteration over disjoint shells gives cumulative weight \(\gg\log^*Y\) through \(p\le Y\). It also forces \(\gg X^{1/3}\) distinct actual owners per block, by \(L_p(X)\ll X^{2/3}\). The [checked effective abc estimate](factorial-radical-deficit-checked-abc.md#exact-valuation-mass-and-the-high-tail) improves the shell's upper bound to \(\exp(CX\log X/L_3(X))\), giving, with that checked input, the count consequence
\[
 \#\{p\in\mathcal S_c:p\le Y\}
 \gg\left(\frac{\log Y\,L_4(Y)}{\log\log Y}\right)^{1/3}
\]
under density-zero squarefreeness. Neither the convergence in (6) nor a contradictory upper bound on the forced mass is established here.


## Dominant valuations and unbounded-exponent independence on sparse comparable rows

The pair bound also gives an unconditional conclusion for multiplicative relations, with no bound on the exponents in the relation. Let \(F_i=n_i!+c_i>0\) run over \(t=o(\sqrt{\log X})\) distinct labels from a fixed shift menu on \([X,UX]\); equal indices with distinct shifts are permitted. For each row,
\[
 \sum_p\left(v_p(F_i)-\sum_{j\ne i}v_p(F_j)\right)_+\log p
 =\log F_i-\log\gcd\!\left(F_i,\prod_{j\ne i}F_j\right)
 \ge \log F_i-O_{U,C}(tX\sqrt{\log X}).
\]
The inequality follows from the pair bound and \(\gcd(F_i,\prod_{j\ne i}F_j)\mid\prod_{j\ne i}\gcd(F_i,F_j)\). For equal indices use the fixed nonzero shift difference instead. Thus every row has almost its entire logarithmic mass at prime valuations that dominate the combined valuations of all the other rows, in the weighted sense displayed above.

In any proposed relation \(\prod F_i^{u_i}=1\) with nonzero integer exponents, select \(i\) with \(|u_i|\) maximal. At a dominating prime for that row its contribution cannot cancel the others, a contradiction. This proves multiplicative independence over the integers throughout these sparse, comparable selections, regardless of their spacing.

Using the [checked effective-abc exact-once mass estimate](shifted-rows-local-private-exact-once-primes.md#exact-once-mass) as an additional input, the same selections have \((1-o(1))\log F_i\) logarithmic mass at **private primes of valuation one** in each row. Indeed all repeated-prime mass costs only \(o(\log F_i)\), and all nonprivate exact-once primes cost at most the pair-gcd budget. This extends the private-factor conclusion to sparse selections across a whole fixed multiplicative block. It says nothing about a second, isolated prime square in a selected row.
