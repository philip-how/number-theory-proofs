# Small rough-smooth squarefree residues at actual shifted-factorial prime witnesses

*AI-assisted proof note; the large-sieve moment argument, growing parameter range, and actual-row exceptional-set count were independently checked. This is a structural reduction of actual prime witnesses, not an exclusion of them. The analytic input is the classical multiplicative large sieve.*

An important limitation of the earlier [neutral-factor decomposition](factorial-iterated-neutral-descent.md) was that its exceptional set was small among primes in a long interval, but not necessarily among the primes dividing a fixed shifted factorial. Here a different argument gives a sufficiently small **absolute exceptional prime count**, uniform across a whole dyadic block of factorial rows. Furthermore it preserves any prescribed depth of the actual prime-power congruence. It does not control the individual carry of the earlier positive partition.

All logarithms below are natural.

## 1. Statement

Fix \(0<\varepsilon<1/3\). Let \(X\to\infty\) through integers, \(B\ge1\) be real and \(e\ge1\) an integer (both may depend on \(X\)), and write
\[
 D=Be,\qquad D=o(\log X/\log\log X).
\]
Then there are constants depending only on \(\varepsilon\), a number \(m=(\log X)^{C D}\) with \(C\) sufficiently large and fixed, and a single family \(\mathcal A_X\) of squarefree divisors of \(X!\) with these properties:

* Every prime factor of every \(A\in\mathcal A_X\) lies between \(m^{1/2}\) and \(m^{1/2+\varepsilon/(1000D)}\).
* Each \(A\) is at most \(X^{O_\varepsilon(D^2)}\).
* There is an exceptional set \(\mathcal E_X\) of at most \(O(X^\varepsilon)\) primes in \((X,(2X)^B]\) such that for every \(p\) outside that set, **every** unit residue class modulo \(p^e\) contains an \(A\in\mathcal A_X\).

In particular, for any \(n\in[X,2X]\), \(p>n\) in this height range outside \(\mathcal E_X\), there is such a divisor \(A\mid n!\) with
\[
 A\equiv n!\pmod {p^e},\qquad
 n!/A\equiv1\pmod {p^e}.
 \tag{1}
\]
There is no upper bound of the type \(A<p^e\), and the neutral quotient in (1) is not asserted to have small positive carry.

For every fixed nonzero integer \(c\), at most \(O_c(X^{2/3+\varepsilon})\) rows \(n\in[X,2X]\) have an **actual** prime divisor \(p\) of \(n!+c\) with \(n<p\le n^B\) lying in \(\mathcal E_X\). Consequently on a relative density-one set of actual rows, **every** prime witness in this height range admits the reduction (1). In particular for \(e\ge2\) every actual prime-square witness in the range then satisfies
\[
 p^2\mid A+c,\qquad A\text{ squarefree},\quad
 \log A=O_\varepsilon(D^2\log X),\quad
 m^{1/2}<q\le m^{1/2+\varepsilon/(1000D)}\ \ (q\mid A).
 \tag{2}
\]
For fixed \(B,e\), this is a polynomial-height residual made solely of polylogarithmic primes. If \(D\) grows as allowed above, the prime support remains \(X^{o(1)}\) and the logarithmic height remains polylogarithmic. The same exceptional-row conclusion holds simultaneously for any fixed finite menu of shifts.

The reduction (2) does **not** show that the indicated actual witnesses cannot exist; in particular \(A+c\) can be larger than \(p^2\).

## 2. Harmonic prime slices and a high moment

Put \(a=1/2\), \(d=\varepsilon/(1000D)\), \(b=a+d\), \(Q=(2X)^D\), and choose \(m=(\log X)^{C D}\) with \(C\ge10000/\varepsilon\). All prime candidates will lie in \((m^a,m^b]\), an interval below \(X\) for sufficiently large \(X\). The total reciprocal sum of those primes is
\[
 W=\sum_{m^a<q\le m^b}q^{-1}\asymp_\varepsilon D^{-1}.
\]
For example the standard prime reciprocal estimate gives \(W=\log(b/a)+O(1/\log m)\), with an error \(o(d)\) here. This is uniform in the allowed range of \(D\).

Choose
\[
 k=\left\lceil\frac{(D+2)\log(2X)}{d\log m}\right\rceil .
\]
Split the sorted primes into \(k\) disjoint consecutive sets \(\mathcal P_1,\ldots,\mathcal P_k\), with reciprocal masses \(W_i\) differing from \(W/k\) by at most \(2m^{-a}\). This is done by taking cumulative-weight cuts at successive multiples of \(W/k\). Since \(D=o(\log X/\log\log X)\), one has \(k=O_\varepsilon(D\log X/\log\log X)\); by our large choice of \(C\), \(m^{-a}=o(W/k)\). In particular all sets are nonempty and \(W_i\asymp W/k\). We will use the uniform bounds
\[
 \log k=O(\log\log X),\qquad
 \log(1/W_i)=O(\log\log X).
 \tag{3}
\]

For a primitive Dirichlet character \(\chi\) of conductor at most \(Q\), define \(S_i(\chi)=\sum_{q\in\mathcal P_i}\chi(q)/q\). We require an absolute count of those primitive characters for which this short prime sum is unusually large. Set
\[
 K=\left\lceil\frac{2\log Q}{b\log m}\right\rceil,\qquad M=\lceil m^{bK}\rceil .
\]
Then \(M\ge Q^2\) and \(K\log m\le5D\log X\) eventually.

The classical multiplicative large sieve (e.g. [Pascadi, *Smooth numbers in arithmetic progressions to large moduli*, Lemma 3.4](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A), citing Iwaniec–Kowalski) is
\[
 \sum_{r\le Q}\frac r{\varphi(r)}
 \sum_{\chi\bmod r}^{*}\left|\sum_{\ell\le M} b_\ell\chi(\ell)\right|^2
 \le (M+Q^2)\sum_{\ell\le M}|b_\ell|^2 ,
 \tag{3a}
\]
where the star restricts to primitive characters. Expand \(S_i(\chi)^K=\sum_\ell b_\ell\chi(\ell)\) in ordered tuples of \(K\) primes. Unique factorization shows a given product has at most \(K!\) ordered representations, so
\[
 \sum |b_\ell|^2\le K!\left(\sum_{q\in\mathcal P_i}q^{-2}\right)^K
 \le K!(m^{-a}W_i)^K.
\]
Apply (3a), omit the factors \(r/\varphi(r)\ge1\), and count primitive characters for which \(|S_i(\chi)|>m^{-d}W_i\). Their number is at most
\[
 O\left(m^{(b-a+2d)K} K! W_i^{-K}\right).
 \tag{4}
\]
The logarithm of this bound is at most
\[
 K\log m\left(3d+\frac{\log K+\log(1/W_i)}{\log m}\right)+O(1).
\]
Since \(k\) and \(K\) are at most powers of \(\log X\), one may bound the numerator in the displayed fraction by \(6\log\log X\) for all sufficiently large \(X\). The denominator is \(CD\log\log X\). By the choices of \(d,C\) and \(K\log m\le5D\log X\), (4) is at most \(X^{\varepsilon/4}\) eventually (with ample slack). Union over \(k\) cells, a polylogarithmic number, results in at most \(X^{\varepsilon/2+o(1)}\) bad primitive characters.

Unconditionally, if a nonprincipal character modulo \(p^e\) is induced from a primitive character, its conductor is \(p^j\) for some \(1\le j\le e\), so it is in the above range \(p^j\le Q\). Exclude each prime \(p>X\) up to \((2X)^B\) that appears as the prime base of a bad prime-power conductor. This gives \(\#\mathcal E_X\ll X^\varepsilon\), an **absolute** count, not just a relative density saving. For every nonexcluded such \(p\) all the primes in the cells are coprime to \(p\), so the inducing character and its induced version have equal sums in each cell and
\[
 |S_i(\chi)|\le m^{-d}W_i
 \quad\text{for every nonprincipal }\chi\bmod p^e
 \quad\text{and every }i.
 \tag{5}
\]

## 3. Exact representation of all reduced residue classes

Let \(\mathcal A_X\) consist of products \(\prod_i q_i\) with one prime \(q_i\in\mathcal P_i\). Slots are disjoint so these products are squarefree and uniquely represented; every one divides \(X!\). Their total harmonic mass is \(H=\prod_i W_i>0\). By character orthogonality, for any unit residue \(r\bmod p^e\) at a good prime,
\[
 \begin{split}
 \sum_{A\in\mathcal A_X\atop A\equiv r\ (p^e)}\frac1A
 &=\frac{1}{\varphi(p^e)}\left(H+
 \sum_{\chi\ne\chi_0}\overline{\chi(r)}
 \prod_i S_i(\chi)\right)\\
 &=\frac{H}{\varphi(p^e)}(1+O(Qm^{-dk}))\\
 &=\frac{H}{\varphi(p^e)}(1+O(X^{-2})).
 \end{split}
 \tag{6}
\]
This holds simultaneously for all residues; no residue-by-residue union bound is necessary. Each such class has positive mass and therefore has an actual representative. The height bound follows from
\[
 \log A\le bk\log m\le b\left(\frac{(D+2)\log(2X)}d+\log m\right)
 =O_\varepsilon(D^2\log X).
\]
This proves the family assertion and, by choosing \(r=n!\bmod p^e\), (1). Notice that there is no factorial-independent bound on the packet multiplier needed here, because the residue may be chosen arbitrarily.

## 4. Transferring the exceptional-prime count to **actual** rows

We give the short elementary contact bound needed for this step, including the restriction \(n<p\).

Fix \(c\ne0\), a prime \(p>X\) sufficiently large that \(p\nmid c\), and let \(n_1<\cdots<n_t\) in \([X,2X]\), all \(<p\), satisfy \(p\mid n_i!+c\). Then \(n_i!\equiv-c\bmod p\) is a nonzero residue. For consecutive indices with gap \(s=n_{i+1}-n_i\),
\[
 \prod_{j=1}^s(n_i+j)-1\equiv0\bmod p.
 \tag{7}
\]
If \(t\ge2\), at least a fixed positive fraction of the consecutive gaps are at most \(2X/(t-1)\). For any fixed such integer \(s\), the polynomial
\[
 \prod_{j=1}^s(Z+j)-1
\]
is monic of degree \(s\), nonzero modulo \(p\), and has at most \(s\) roots in \(\mathbb F_p\). The starts \(n_i<p\) are distinct modulo \(p\), so at most \(s\) consecutive gaps have that value. Summing over the small gaps gives \(t\ll 1+(X/t)^2\), hence \(t=O(X^{2/3})\), uniformly in \(p\). This uses ordinary divisibility only and therefore also bounds square-divisor contacts.

The family and exceptional set constructed in §§2–3 depend on \(X,B,e\), **not** on the particular row \(n\). Multiplying the contact bound by \(\#\mathcal E_X\ll X^\varepsilon\), the number of affected rows is \(O(X^{2/3+\varepsilon})=o(X)\). Thus every actual owner \(p>n\) in the specified prime-height range at every other row is in the good set, and applying (1) transfers its divisibility by \(p^e\) exactly to \(A+c\). For a fixed squarefree \(c>0\), once \(n\) is large all possible squared prime divisors of \(n!+c\) exceed \(n\): for \(p\le n/2\) the factorial is divisible by \(p^2\), and for \(n/2<p\le n\), \(p>c\) and \(p\mid n!\) but \(p\nmid c\). In that case the statement applies to **all** actual squared-prime divisors within the chosen upper height range except at the stated exceptional rows.

One may also use multiple disjoint bands or several interleaved prime sets, carrying out the same large-sieve estimates for each, to choose different coprime residues \(A\) with the same congruence. This is not needed in the theorem.

## 5. Sharper direct representative height \(p^{4e+o(1)}\)

For just the existence of a squarefree representative (as opposed to independent prescribed prime slots), the full high moment, rather than its maximum-character bound, gives a considerably shorter product. This also uses the classical large sieve and the same absolute exceptional-set transfer.

Split \((X,(2X)^B]\) into dyadic prime intervals \((P,2P]\), allowing the first and last to be truncated. There are \(X^{o(1)}\) intervals in the allowed growing-\(D\) range. Put
\[
 y=(\log X)^{C D},\quad
 Q=(2P)^e,\quad
 r=\left\lceil\frac{2\log Q}{\log(2y)}\right\rceil .
\]
The prime pool is \(y<q\le2y<X\). Give each such prime probability \(w_q=(1/q)/W\) with \(W=\sum_{y<q\le2y}1/q\asymp1/\log y\). Write \(S(\chi)=\sum w_q\chi(q)\). The same ordered-product coefficient bound and the large sieve at moment \(2r\) show
\[
 \sum_{s\le Q}\sum_{\chi\bmod s}^{\rm primitive}|S(\chi)|^{2r}
 \ll ((2y)^r+Q^2)\,r!\left(\sum w_q^2\right)^r
 \ll r!(C_0\log y)^r.
\]
Here \((2y)^r\ge Q^2\), and \(\sum w_q^2\ll(\log y)/y\) by the prime number theorem. Its logarithm is at most \(r(\log r+\log\log y+O(1))\). Since \(r\le (2D+o(D))\log X/\log(2y)+1\), choosing \(C\) sufficiently large makes the bound at most \(X^{\varepsilon/8}\) uniformly; a larger constant \(C\) than in §2 is harmless.

For a nonprincipal character modulo \(p^e\) its primitive conductor is \(p^j\) for some \(1\le j\le e\). All characters in that sum induce uniquely to the given modulus, and all donor primes are coprime to \(p\). Consequently the sum over the primes in this interval of \(\sum_{\chi\ne\chi_0\bmod p^e}|S(\chi)|^{2r}\) satisfies the same bound. By Markov, except for \(O(X^{\varepsilon/4})\) primes in that interval this latter sum is at most \(X^{-\varepsilon/8}\). Union over the dyadic intervals gives another common exceptional set of size \(O(X^\varepsilon)\), to which the same actual-row contact argument of §4 applies.

Let \(k=2r+2\). For a good \(p\), character orthogonality and \(|S(\chi)|\le1\) show that the product of \(k\) independent draws with weights \(w_q\) is in any prescribed unit class modulo \(p^e\) with probability \((1+O(X^{-\varepsilon/8}))/\varphi(p^e)\). The same is true with \(k-2=2r\) draws. To require squarefreeness, take a union bound on pairs of draws that coincide: the probability of a prescribed class and a repeated prime is at most
\[
 {k\choose 2}\sum_q w_q^2 \,\frac{1+O(X^{-\varepsilon/8})}{\varphi(p^e)}
 = o\bigl(1/\varphi(p^e)\bigr),
\]
because \(y\) dominates \(k^2\log y\). The equality follows by fixing the two coincident draws and using the \(2r\)-draw equidistribution for the remaining target class. Thus each unit class has a representation by \(k\) **distinct** donor primes. Its size satisfies
\[
 A\le(2y)^{2r+2}\le Q^4(2y)^4\le p^{4e+o(1)}. \tag{8}
\]
The final \(o(1)\) is uniform in the growing range: \(e=o(\log X/\log\log X)\) and \(\log y=o(\log X)\). All donor primes are below \(X\), so \(A\) is a divisor of every \(n!\) for \(n\in[X,2X]\).

In particular the actual-witness consequence (2) has the stronger height \(A\le p^{8+o(1)}\) for \(e=2\), with support \((\log n)^{O(B)}<q<2(\log n)^{O(B)}\), and the same \(O(X^{2/3+\varepsilon})\) exceptional-row estimate. More generally the same conclusion at depth \(e\) has height (8). This direct height improvement does not give \(A<p^2\) or a small integer carry.


## Scope and remaining gap

The previous positive neutral construction provides a small integer carry but a density-one set of candidate primes and a quasipolynomial residual. This elementary high-moment argument instead provides polynomial residuals for fixed \(B,e\), exact \(p^e\)-congruence, and a genuinely sparse exceptional **row** set. It does not provide small positive carry, or a residual small enough to contradict \(p^2\mid A+c\). Products in the residual family are allowed to be much larger than \(p^e\), so the structure in (2) is not a solution to the isolated-square-witness problem or the remaining Erdős #1102 fixed cases.
