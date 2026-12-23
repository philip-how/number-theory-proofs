# Rough squarefree successors at the critical ordinary period screen

*AI-assisted partial proof. Not an unrestricted fixed-shift squarefree-infinitude theorem. This is a rough/squarefree extension of the independently audited critical smooth-successor proof in [the main note, §11.4](shifted-smooth-prime-exponents-actual-square-sieve.md). All quoted inputs are unconditional unless stated otherwise.*

Fix either signed value \(2^n\pm3\). Write \(d=\operatorname{ord}_p(2)\) and \(b=\operatorname{ord}_p(\mp6)\) at each actual square owner \(p>3\). For ordinary primes the true square period is \(T=pd\). Take
\[
 (\rho,A)=(3/5,5/2),\qquad
 L=\log X,\quad y=(eA)^{-A}L^A
                  \exp(-\eta/(\log L)^2),\quad \eta<A/2,
\]
or instead take \((\rho,A)=(9/16,16/7)\) **conditional on the named two-generator Dedekind GRH** in the main note. The same proof works for \(y=C L^A\) with fixed \(C>(eA)^{-A}\). Fix any
\[
              0<\nu<A/2,\qquad y'=L^\nu.
\]
Put \(P_0=\lfloor(\log L)/32\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)\), \(x=X/M,\ S_r=\Psi(x,[y',y])\).

**Theorem.** There are \(\gg S_r\) actual distinct \(n=Mm-1\in[X,2X]\) with \(m\) squarefree, every prime factor of \(m\) in \([y',y]\), all small squares \(p\le P_0\) screened, and simultaneously for the two signs no ordinary square owner in the three ranges (24) of the main note, with \(S_r\) in place of \(S\). In particular the complete period horizon can be taken as \(o((S_r\log S_r)^{1/\rho})\), becoming superlinear in \(X\); the unconditional Ford gain also holds.

For \(y\) as above we retain the precise count
\[
 \log S_r=\rho L+
       (A^2/2-\eta A+o(1))\,\frac{L}{(\log y)^3}.
\]
For the alternative fixed \(C>(eA)^{-A}\), the count instead has the positive \(L/\log y\) surplus (25) of the main note.

Every possible remaining actual square owner at arbitrary prime height and native depth necessarily satisfies
\[
       e=d/b=\gcd(d,n+1)=e_0 e_1,\qquad
       e_0\mid M,\quad e_1\mid m .
\]
Here \(e_1\) is squarefree and supported only on \([L^\nu,y]\). In particular no prime factor of \(e\) lies in \((P_0,L^\nu)\), and small valuations in \(e\) are bounded by those in \(M\). If \(\nu>1/32\), the actual value of \(e\) itself cannot lie strictly between \(M=L^{1/32+o(1)}\) and \(L^\nu\).

This reaches a growing internal prime gap at the critical smoothness exponent itself, rather than increasing the smoothness exponent to satisfy a large-modulus rough-number mean-value theorem.

## 1. Rough counts and typical factors

We use precisely Lemmas 3.3 and 3.4(i),(ii) of Matthiesen–Wang, [Smooth numbers are orthogonal to nilsequences](https://arxiv.org/abs/2211.16892). For \(\alpha=\alpha(x,y)\), the usual smooth saddle point, these give
\[
 S_r=(1+o(1))S\prod_{\ell<y'}(1-\ell^{-\alpha}),\qquad
 \Psi(x/h,[y',y])\ll S_r h^{-\alpha}\quad(1\le h\le x/y).
\tag{1}
\]
Indeed \(\nu<A/2\) and \(A>2\), so the strict requirements \(y>\max((y')^2,(\log x)^2)\) hold; the fixed-exponent lower and upper bounds in Lemma 3.3 can be taken with arbitrarily small fixed slack. Lemma 3.4(ii), applied at \(2x\) with divisor 2, gives the doubling ratio \(2^\rho+o(1)\). Equation (1) and this doubling relation also provide the upper \(\Psi(2x/h,[y',y])\ll S_r h^{-\alpha}\) for \(1\le h\le x/y\). The log of the omitted Euler product is of absolute value \(O(L^{\nu/A+o(1)})\), since \(\alpha=\rho+O(1/\log L)\), by summing \(\ell^{-\alpha}\) even over all integers below \(y'\). This is \(o(L/(\log y)^3)\), so the precise full-smooth count from the main note is unchanged at its stated scale.

In the typicality argument of §11.4 replace the tilted Euler product by the product restricted to the prime alphabet \([y',y]\). By (1) and the HT formula, its tilted total mass converts to an upper count with a normalizing factor only \(O(\sqrt{L\log y})S_r\), exactly as in the original proof. The high-prime condition in §11.4, with \(\varepsilon_X=10\log\log y/\log y\) in the exact critical window, is unaffected. Choose a fixed exponent \(\omega\) with \(\max(\nu,A/4)<\omega<A/2\) and the dyadic-bin reservoir starting at the smallest power of two \(z_0\ge L^\omega\), with \(R=\lfloor L^{1/8}\rfloor\) retained factors per bin. Its lower-tail bound is still exponentially small in a positive power of \(L\). Thus both conditions fail on only \(o(S_r)\) rough-smooth integers.

We impose a third, broad high-prime typicality condition: fix any sufficiently large constant \(J>2\), so \([y/J,y]\subset[y',y]\) eventually, and require at least \(c_J u\) distinct prime factors there, where \(u=L/\log y\) and \(0<c_J<1-J^{-1/A}\). The mean of the sum of the independent prime-presence variables on this interval is \((1-J^{-1/A}+o(1))u\) by the prime-sum saddle calculation. The same Bernoulli concentration proof deletes \(o(S_r)\) candidates. In the proof of the ordinary screens \(J=2\) and any \(c_J<(1-2^{-1/A})\) suffice, or take \(J>2\) for the optional extension below. We may take the intersection of the three typicality sets.

## 2. A uniform small reduced-modulus bound for the rough family

For a compatible square phase write \(T'=T/\gcd(T,M),\ g=(a,T'),\ q=T'/g\), with \(a\) the residue of \(m\bmod T'\). If \(g\) is not in the rough-smooth alphabet no candidate is possible. Otherwise \(m'=m/g\) belongs to one reduced class modulo \(q\). For now suppose \(T\le T_0=\exp(c_0(\log L)^2)\), where \(c_0>0\) is as in §11.4. Dividing by \(g\) removes only \(O(\log L)\) primes in \([y/J,y]\), so \(m'\) still has \(\gg u\) distinct factors \(\ell\) there.

For **every** \(q\le y^{3/4}\), count the decompositions \(m'=\ell w\), with such a factor \(\ell\). For each \(w\le 2Jx/(gy)\), rough-smooth and invertible modulo \(q\), the prime \(\ell\) belongs to the single reduced residue \((a/g)w^{-1}\bmod q\). Brun–Titchmarsh on an interval of length \(y\), with \(\log(y/q)\ge\frac14\log y\), bounds the possibilities by \(O(y/(\varphi(q)\log y))\), including \(q=1\) by the ordinary prime count. Each \(m\) was counted \(\gg u\) times. By (1), applicable since \(gy/(2J)\ll T_0 y\ll x/y\), the compatible count is at most
\[
 \ll \frac{\Psi(2Jx/(gy),[y',y])\,y}{\varphi(q)\log y\ u}
 \ll \frac{S_r\,g^{-\alpha}}{\varphi(q)} .
\tag{2}
\]
Here the saddle equation gives \(y^{1-\alpha}\asymp L=u\log y\); the fixed factor \(2J\) is harmless. This is an elementary one-prime-divisor bound, not a use of a rough-smooth distribution theorem beyond its range.

For an ordinary \(p>P_0\), the exact relations \(q\in\{b,pb\}\), \(T'\ge pb\) from §11.1 still hold. Thus (2) costs at most \(O(S_r p^{-a_0}b^{-1}\log\log(3p))\) for any fixed \(1/2<a_0<\rho\), and the total tends to zero by the same reciprocal-anchor estimate (21). No separate estimate on nonreduced rough classes was needed.

For all remaining \(q>y^{3/4}\) with \(T\le T_0\), the dyadic divisor reservoir gives at least \(R-O(\log L)\) distinct divisors \(v\in[q,4q]\) of \(m/g\). If the initial target is already \(\le y/4\), use the terminal bin directly (it starts above \(z_0\), since \(q>y^{3/4}\gg z_0\)). Otherwise multiply distinct factors from the first bin until the remaining target first falls below \(y/4\); its value is \(>y/(8z_0)>2z_0\), because \(\omega<A/2\). As before, use the next full dyadic terminal bin. Neither division by \(g\) nor the greedy step removes more than \(O(\log L)\) factors from any bin.

Equation (28) applies unchanged with the numerator count restricted to rough-smooth \(w\), so the compatible count is \(O(S_r R^{-1}(T')^{-\alpha})\) by (1). All supporting periods in this range are summed using (27); in the summation starting from \(T\ge1\) the harmless harmonic dyad factor is still \(O(1+\log\log T_0)\). Hence the same bound
\[
 O\!\left(S_r R^{-1}M^\alpha T_0^{(\rho-\alpha)_+}
                       (1+\log\log T_0)\right)=o(S_r)
\]
holds. Together with (2) this replaces the entire small-period and first-intermediate-period proof, even though a rough-smooth equidistribution theorem with arbitrary polylogarithmic special-modulus exponent is not being assumed.

## 3. Larger periods and squarefreeness of the successor part

For \(T>T_0\) we have \(T>y^2\), so for ordinary \(p\) the exact reduced modulus still satisfies \(q\ge p\ge\sqrt T,\ g\le\sqrt T\). All the large-prime entropy-divisor counts of §11.4 therefore hold without change. For \(t=\log T/L<\delta\), use (1) in (28), which is valid since \(T'\le X^\delta\ll x/y\); the resulting entire sparse range costs \(o(S_r)\).

For fixed central \(t\in[\delta,1-\delta_2]\), we may bound the numerator of (28) by the corresponding unrestricted smooth count instead. The precise entropy saving there is \(\exp(-c u)\) for some \(c>0\) (including at the exact critical constant), whereas \(S/S_r=\exp(O(L^{\nu/A+o(1)}))=\exp(o(u))\). The resulting bound is still \(o(S_r)\). In the near-end critical window \(a_{\min}\le1-t\le\delta_2,\ a_{\min}=c_2/(\log y)^3\), the complementary entropy-divisor bound (35)–(36) likewise continues to imply \(o(S_r)\): even at the smallest allowed \(a=1-t\), the entropy saving has exponent \(\gg a u\gg L/(\log y)^4\), much larger than the rough loss. For the alternative fixed \(C>(eA)^{-A}\), the near-end Rankin estimate instead has a fixed positive \(u\)-scale saving, so the same comparison is immediate.

For higher \(T\), raw recurrence and endpoint counts apply with \(S_r\): the proof of (33) shows that the rough loss is negligible compared to the positive surplus \(L/(\log y)^3\), and the prescribed endpoint counts are \(o(S_r)\) by definition of their horizons. This completes the ordinary deletions for both signs.

Finally, each nonsquarefree \(m\) has \(\ell^2\mid m\) for some \(\ell\in[y',y]\). Equation (1) at \(2x\) applies to \(\ell^2\le y^2\) and gives total exceptional count
\[
               \ll S_r \sum_{\ell\ge y'}\ell^{-2a_0}=o(S_r).
\]
The surviving count is \(\gg S_r\). Because \(M\) and \(m\) are coprime and the latter is squarefree, the claimed exact restrictions on \(e=\gcd(d,Mm)\) follow. The smoothness and order-drop condition holds at actual owners whether ordinary or common-Wieferich, and does not rely on their screened upper heights.

## 4. Optional common-Wieferich anchor family in a power rank range

For a prescribed fixed common-Wieferich family (either sign) with \(\sum_p1/\varphi(b)<\infty\), one may additionally require absence of every actual square owner in that family with
\[
                  d\le X^\xi,\qquad b\le y^{3/4},
                       \qquad 0<\xi<1\ \hbox{fixed}.
\]
Choose the broad-bin constant \(J\) above sufficiently large and \(c_J\) with \(\xi<c_J<1-J^{-1/A}\). In the nonordinary case the true square period is \(T=d\) and after compression the reduced \(q=b\). Though \(g\) may now be much larger than \(T_0\), its log-size is at most \(\xi L\), so it removes at most \((\xi+o(1))u\) prime factors from the broad bin \([y/J,y]\). The remaining count is still \(\gg u\). Thus the same one-prime-divisor argument gives (2) for \(q=b\), with \(gy/(2J)\le X^\xi y/(2J)\ll x/y\) (all constants fixed). It bounds the compatible count by \(O(S_r/\varphi(b))\). Summation over \(p>P_0\) in the specified family costs \(o(S_r)\) by the assumed anchor tail. This extension has no prime-height restriction but imposes both the stated rank/anchor cutoffs and family summability, and is not a result about all common-Wieferich primes.
