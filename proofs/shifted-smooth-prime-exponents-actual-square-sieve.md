# Shifted-smooth prime exponents with genuine ordinary-square screens

*AI-assisted partial result. This note constructs actual prime exponent rows, rather than intersecting two unrelated density statements. The smoothness exponent below is some fixed absolute number less than \(1/2\), not the optimal published smooth-shifted-prime exponent. The construction uses classical Bombieri–Vinogradov and a uniformly elementary two-linear-form upper sieve. It does not establish fixed-shift squarefree infinitude.*

For either fixed sign \(c=\pm3\), let \(p>3\) be an actual square owner of \(2^n+c\), meaning \(p^2\mid2^n+c\). Put
\[
 d=\operatorname{ord}_p2,\quad b_c=\operatorname{ord}_p(-2c),\quad
 k=(p-1)/d,\quad \ell_c=(p-1)/b_c.
\]
A prime is ordinary if \(\operatorname{ord}_{p^2}2=pd\). Otherwise an actual square owner is common Wieferich for 2 and 3 and its square period equals \(d\).

**Theorem.** There are fixed absolute parameters \(0<\alpha<\beta<1/2\) with \(\alpha\) arbitrarily close to \(1/2\) from below in the construction, for which the following holds. Fix \(0<\delta<(1-\alpha)/2\), \(0<\xi<1-\alpha\), and any finite collection \(\mathcal W_c\) of prescribed supporting-prime families (for either sign) with a convergent anchor reciprocal sum
\[
 \sum_{p\in\mathcal W_c}\frac1{\varphi(b_c)}<\infty .
 \tag{1}
\]
Here one uses the union for each sign, and the primes may be of arbitrarily large height. For example the joint moderate, sparse partial-divisor and entropy menus from [the joint-anchor note](shifted-powers-joint-moderate-index-anchor-screens.md) satisfy this condition.

One may prescribe any finite small-prime screen. There is then a fixed reduced progression \(n\equiv-1\bmod M\) and \(\gg_M X/(\log X)^2\) actual prime exponent rows \(X<n\le2X\) for every sufficiently large \(X\), simultaneously for both signs, with the following properties:

- \(P^+(n+1)\le X^\beta\).
- No prescribed small prime divides either shifted power at square depth; no ordinary square owner exists with \(p\le X/(\log X)^2\) or true square period \(pd\le X^{5/3}/(\log X)^2\).
- No common-Wieferich square owner \(p\in\mathcal W_c\) exists with \(d\le X^\xi\), with no restriction on \(p\) itself.

On the moderate residual-index menu \(1\le k\le\log d/(\log\log d)^B\), for any fixed \(B>1\), the ordinary period horizon can instead reach \(pd\le X^2/(\log X)^3\). Every square owner remaining on these actual rows, of any height or native depth, must satisfy
\[
       \ell_c/k=\gcd(d,n+1)\mid n+1,\qquad
       P^+(\ell_c/k)\le X^\beta<n^{1/2}.
 \tag{2}
\]
For the ratio equal to one interpret its largest prime factor as one.

The construction bears no assertion about ordinary squares beyond the stated horizons, common Wieferich primes outside the summable anchor families, or all square owners on any complete row.

## 1. A uniform two-linear-form sieve

We record an elementary bound to make the constants in the subsequent argument independent of a fixed progression modulus. If \(A\ge1\) is any integer and \(I\) is any interval of length \(L\ge3\) contained in \([1,\infty)\), then the number of integers \(q\in I\) for which \(q\) and \(Aq-1\) are both primes larger than \(L^{1/20}\) is
\[
             \ll \frac{L f(A)}{(\log L)^2},\qquad f(A)=A/\varphi(A).
 \tag{3}
\]
The implied constant is absolute, independent of \(A\). A prime pair with odd \(A\) cannot have both members exceeding 2, since \(q\) is odd and \(Aq-1\) even. Thus suppose \(A\) even.

For completeness let \(z=L^{1/20}\) (enlarging constants for bounded \(L\)), and let \(\rho(r)\) count roots of \(q(Aq-1)\equiv0\bmod r\) on squarefree \(r\). For a prime \(r\), \(\rho(r)=1\) if \(r\mid A\), and 2 otherwise; at 2 it is one. Write \(g(r)=\rho(r)/r\) and extend \(g\) multiplicatively on squarefree integers. The count of roots in \(I\) is \(Lg(r)+O(\rho(r))\). Let \(h(r)=g(r)/(1-g(r))\) at each prime, extended multiplicatively, and \(G(z)=\sum_{s\le z,\ s\text{ squarefree}}h(s)\). The Selberg quadratic weight with support on squarefree \(s\le z\), \(\lambda_1=1\), has main quadratic form \(1/G(z)\). To verify it, use \(g([r,s])=g(r)g(s)\sum_{u\mid(r,s)}1/h(u)\), and set
\[
 Z_u=\sum_{u\mid r}\lambda_r g(r)=\mu(u)h(u)/G(z).
\]
Möbius inversion gives \(\lambda_1=1\) and
\[
 |\lambda_r|\le h(r)/g(r)=\prod_{q\mid r}(1-g(q))^{-1}\le3^{\omega(r)}\le r^2.
\]
The quadratic remainder is bounded by \(O((\sum_{r\le z}r^2\rho(r))^2)=O(z^8)\) since \(\rho(r)\le r\). Thus sifted integers number at most \(L/G(z)+O(z^8)\).

For a uniform lower bound on \(G(z)\), choose a sufficiently small fixed \(\eta_0>0\), and form the product \(\prod_{q\le z^{\eta_0}}(1+h(q))\). Interpret it as the total weight of squarefree products of these primes, with each prime independently selected at weighted probability \(h(q)/(1+h(q))=\rho(q)/q\). The expected log product is at most \(2\sum_{q\le z^{\eta_0}}\log q/q\le (1/2)\log z\) for large \(z\), by the prime reciprocal logarithmic estimate and the fixed small \(\eta_0\). Markov shows at least half the weight lies on \(s\le z\). For primes \(q\nmid A\), \(q>2\), the factor \(1+h(q)=q/(q-2)\ge(1-1/q)^{-2}\). For \(q\mid A\) it is \((1-1/q)^{-1}\), and the factors omitted relative to the full square product cost at most \(f(A)\). Mertens therefore gives \(G(z)\gg (\log z)^2/f(A)\). Since \(z^8=L^{2/5}\), the error is negligible; this proves (3).

We also use the elementary identity \(f(m)=\sum_{s\mid m}\mu^2(s)/\varphi(s)\). It gives \(\sum_{m\le y}f(m)\ll y\) and consequently \(\sum_{Y<m\le2Y}f(m)/m\ll1\) uniformly for \(Y\ge1/2\), and \(\sum_{m\le y}f(m)/m\ll1+\log(2y)\). These bounds have absolute constants because \(\sum_s\mu^2(s)/(s\varphi(s))<\infty\). Also \(f(uv)\le f(u)f(v)\).

## 2. Many smooth shifted-prime tuples, uniformly relative to a fixed progression

Fix \(M\) for the moment. Take \(Y=X^\alpha\) and consider pairs \((n,m)\) with \(n\in(X,2X]\) prime, \(Y<m\le2Y\), and
\[
                  n+1=M m w
 \tag{4}
\]
for a positive integer \(w\). Classical [Bombieri–Vinogradov](https://doi.org/10.1112/S0025579300005313) in its prime-counting form yields, for each fixed \(M\), as \(X\to\infty\),
\[
 N=(1+o_M(1))\frac{X}{\log X}
                  \sum_{Y<m\le2Y}\frac1{\varphi(Mm)}
   \ge(c_0+o_M(1))\,\frac{f(M)}M\frac{X}{\log X},
 \tag{5}
\]
where \(c_0>0\) is absolute, for example any fixed number less than \(\log2\). Indeed the moduli \(M m\) are distinct and bounded by \(2M X^\alpha\), within the Bombieri–Vinogradov range for fixed \(\alpha<1/2,M\). The lower bound uses \(f(Mm)\ge f(M)\), and the reciprocal harmonic sum on the dyad.

Choose \(\alpha<\beta<1/2\), both at least \(2/5\), tending to \(1/2\) below as necessary. For large \(X\), all prime factors of \(M m\) are at most \(X^\beta\). If \(n+1\) in (4) is not \(X^\beta\)-smooth, then \(w=qv\) with a prime \(q>X^\beta\) and
\[
 v\le (2X+1)/(M Y X^\beta)\le 3X^{1-\alpha-\beta}/M.
\]
For each \((m,v)\) count \(q\) with \(q\) and \(Mmvq-1=n\) prime, and \(X<n\le2X\). Their interval has length \(L\asymp X/(Mmv)\gg X^\beta\) in this range. The two primes exceed \(L^{1/20}\) for large \(X\), since \(L\ll X\) and \(\beta\ge2/5\). Equation (3), with logarithms comparable to \(\log X\) uniformly, bounds this count by
\[
                  \ll \frac{X f(Mmv)}{Mmv(\log X)^2}.
\]
Sum over integers \(v\) and the dyadic \(m\), using \(f(Mmv)\le f(M)f(m)f(v)\) and the elementary mean bounds. The number of nonsmooth pairs is at most
\[
              C_1\,\frac{f(M)}M\,\frac{X}{\log X}
                 \left(1-\alpha-\beta+O(1/\log X)\right),
 \tag{6}
\]
with an **absolute** constant \(C_1\). In particular set \(\alpha=1/2-2\eta,\ \beta=1/2-\eta\) for a sufficiently small fixed absolute \(\eta>0\), so \(3C_1\eta<c_0/4\). Then for every fixed \(M\) there remain at least \((c_0/2)f(M)X/(M\log X)\) pairs (4) with \(n+1\) smooth. This is a weighted construction of the smooth shifted primes; no lower density of the distinct primes is needed.

## 3. Remove actual square owners inside the weighted construction

Take a fixed large \(P_0\) encompassing the prescribed finite screen, and let \(M\) be any fixed multiple of \(p(p-1)\) for every odd prime \(p\le P_0\); also take \(M\) even. At every \(n\) in (4), \(n\equiv-1\bmod M\). Since \(2^{-1}\pm3\) have squarefree numerators \(7,-5\), no small prime square divides either sign. This includes \(p=3\), where neither value is even divisible by 3, and \(p=2\) is irrelevant.

Now \(p>P_0\) can be assumed not to divide \(M\), by taking \(M\) to be the least common multiple of the specified periods and 2 (every prime factor is at most \(P_0\)). For a fixed \(m\) in (4), write \(Q=M m\). If a shifted-power square contact at \(p\) is possible in this progression, its residue mod the true square period \(T\) combines to one class mod \(\operatorname{lcm}(Q,T)\). At the tame level \(2^{n+1}\equiv-2c\bmod p\), so \(b_c\mid d/\gcd(d,Q)\).

For an ordinary prime \(T=pd\) with \(\log(QT)\le(1-\epsilon_0)\log X\) for fixed \(\epsilon_0>0\), Brun–Titchmarsh bounds the contribution for this \(m,p\) to the number of prime-exponent pairs by
\[
 \ll_{\epsilon_0}\frac{X}{\log X\,\varphi(Q)}
       \begin{cases}
       1/((p-1)\varphi(b_c)),&p\nmid Q,\\
       1/\varphi(b_c),&p\mid Q .
       \end{cases}
 \tag{7}
\]
This uses \(\varphi(\operatorname{lcm}(Q,T))/\varphi(Q)
\ge\varphi(T/\gcd(T,Q))\) and the anchor order divisibility just proved. A nonreduced combined class gives no prime \(n>X\) since the modulus is less than \(X\). The modulus bound holds uniformly for \(p\le X^\delta\) by \(T\le p^2\), \(\alpha+2\delta<1\) and fixed \(M\).

The key weighted averaging step recovers the apparently lost factor \(p\). Since \(p\nmid M\), \(p\mid Q\) precisely when \(p\mid m\), and uniformly for every prime \(p>P_0\),
\[
 \sum_{Y<m\le2Y}\frac1{\varphi(Mm)}
 \ll f(M)/M,\qquad
 \sum_{\substack{Y<m\le2Y\\p\mid m}}\frac1{\varphi(Mm)}
 \le\frac{f(M)}M\frac{f(p)}p
                 \sum_{Y/p<v\le2Y/p}\frac{f(v)}v
 \ll\frac{f(M)}{Mp}.
 \tag{8}
\]
If \(p>2Y\), the second sum is empty. Combine (7)-(8) and sum over both signs. The total offending pairs from ordinary owners \(P_0<p\le X^\delta\) is at most
\[
 C_2\frac{f(M)}M\frac{X}{\log X}\,
           \sum_{c=\pm3}\sum_{p>P_0}\frac1{p\varphi(b_c)} .
 \tag{9}
\]
These two prime tails tend to zero. Indeed \(p\mid(-2c)^{b_c}-1\) implies \(b_c\gg\log p\), \(b_c\le p-1\), and the standard lower bound \(\varphi(b_c)\gg b_c/\log\log(3b_c)\) gives a summable majorant \(O(\log\log p/(p\log p))\) over primes. All constants in (9) are independent of the eventual \(M\).

For common-Wieferich actual square owners in the prescribed families \(\mathcal W_c\), the true period is \(T=d\). For \(d\le X^\xi\) and \(\alpha+\xi<1\), the same BT calculation gives contribution at most \(O(X/(\log X\,\varphi(Q)\varphi(b_c)))\) for each \(m,p\); no wild factor is assumed. Sum (8)'s first bound over \(m\), then sum the tails (1). This costs
\[
 C_3\frac{f(M)}M\frac{X}{\log X}\,
       \sum_{c=\pm3}\sum_{\substack{p>P_0\\p\in\mathcal W_c}}\frac1{\varphi(b_c)} .
 \tag{10}
\]
The cutoff here is on the actual tame rank, not the height of \(p\).

Choose \(P_0\) large enough that the tail factors in (9)-(10), multiplied by their constants, are together less than \(c_0/4\). Then fix \(M\) as above and let \(X\) grow. At least \(c_0f(M)X/(4M\log X)\) smooth pairs survive all these actual square screens. For a stronger distinct count, write \(w(n)=\#\{Y<m\le2Y:Mm\mid n+1\}\). Since \(\operatorname{lcm}(Mm_1,Mm_2)=M\operatorname{lcm}(m_1,m_2)\le4MY^2<X^{1-\epsilon_1}\) for fixed \(\epsilon_1>0\), Brun–Titchmarsh gives
\[
 \sum_{\substack{X<n\le2X\\n\ {\rm prime}}}w(n)^2
 \ll_\alpha \frac{X f(M)}{M\log X}
 \sum_{m_1,m_2\sim Y}\frac{f(\operatorname{lcm}(m_1,m_2))}
                              {\operatorname{lcm}(m_1,m_2)} .
\]
Put \(m_1=ga,\ m_2=gb,\ (a,b)=1\). The lcm is \(gab\); even dropping the coprimality constraint, the two inner dyadic reciprocal sums of \(f(a),f(b)\) are \(O(1)\), and \(\sum_{g\le2Y} f(g)/g\ll\log X\). Thus the second moment is \(O_\alpha(Xf(M)/M)\). Cauchy–Schwarz with the surviving pair count yields \(\gg_M X/(\log X)^2\) distinct primes. These two weight estimates, rather than an intersection of density statements, ensure simultaneously smooth shifted prime successors and genuine square avoidance.

## 4. Remove larger ordinary owners with power or logarithmic savings

For \(p>X^\delta\) ordinary, the actual square period \(T=pd\) is larger than \(X^\delta\), and each such prime hits at most \(1+X/T\) rows. We recall the elementary rank-two support bound: since any actual owner has \(-c\in\langle2\bmod p\rangle\), the subgroup generated by 2 and \(-c\) has order \(d\). Two independent rational bases yield a nonzero relation of exponents \(O(\sqrt D)\) for every \(d\le D\); multiplying the nonzero relation numerators in that box gives log mass \(O(D^{3/2})\), so for \(p\asymp P\),
\[
             \#\{p\text{ supporting}:d\le D\}\ll
                     \min(P,D^{3/2})/\log P .
\]
This standard estimate is detailed in [the actual rank-two lifted-period note](shifted-powers-rank-two-lifted-order-cutoffs.md). It implies
\[
           \sum_{p>L\ {\rm supporting}}\frac1{pd}
                      \ll L^{-2/3}/\log L .
 \tag{11}
\]
Indeed for each \(p\asymp P\), the dyads \(d\le P^{2/3}\) cost \(O(D^{1/2}/(P\log P))\), summed geometrically, and the larger ranks cost \(O(P^{-2/3}/\log P)\) by the ordinary prime upper bound. Sum over \(P\).

Thus every union of ordinary owners \(p>X^\delta\) with a sufficiently small endpoint prime count costs at most \(O(X^{1-2\delta/3})\) recurrent rows plus that count. In particular \(p\le X/(\log X)^2\) gives only \(O(X/(\log X)^3)\) endpoint primes. Further, the number of supporting primes \(pd\le Y_1\) is \(O(Y_1^{3/5}/\log Y_1)\), by splitting at \(p=Y_1^{3/5}\) and using \(d\le Y_1/p\) for larger primes in the same rank-two bound. Taking \(Y_1=X^{5/3}/(\log X)^2\) gives \(o(X/(\log X)^2)\). The moderate-index bound (4) with \(V=1\) in [the weighted Kummer period note](shifted-powers-moderate-index-actual-phase-cutoffs.md) gives \(O(\sqrt {Y_1}/\log Y_1)\) endpoint primes; \(Y_1=X^2/(\log X)^3\) again costs \(o(X/(\log X)^2)\). Delete all these rows from the surviving distinct prime exponents of section 3. The stated lower bound remains true.

Finally \(-2c\equiv2^{n+1}\pmod p\) identically at any actual prime contact. Its order is \(d/\gcd(d,n+1)\), so \(\ell_c/k=d/b_c=\gcd(d,n+1)\). The surviving rows have \(n+1\) smooth by construction, proving (2) at all remaining possible owners, regardless of the prime height and whether the square hits are ordinary or common Wieferich. No unrestricted high-prime exclusion follows.



## 5. A fixed-modulus rank-weight refinement for common-Wieferich menus

There is an additional transfer using only a summable rank tail at specified common-Wieferich primes, rather than the anchor reciprocal tail (1). It has a different order of cutoffs: fix \(M\) first as in the theorem, to screen the small primes and any families already satisfying (1). Then choose a sufficiently large fixed rank cutoff \(D_0\), allowed to depend on \(M\). The new conclusion excludes the added menu only for \(d>D_0\); it does not screen the intervening finite set of square owners unless already covered by the original theorem.

For each additional common-Wieferich supporting prime \(p\) and sign put \(e=d/b_c\), a positive integer. Suppose an added family \(\mathcal U_c\) satisfies
\[
                  \sum_{p\in\mathcal U_c}\frac{\tau(e)}{\varphi(d)}<\infty.
 \tag{12}
\]
Then the same smooth prime rows, with the same lower bound \(\gg_M X/(\log X)^2\), can also avoid all actual owners in this family with \(D_0<d\le X^\xi\).

Indeed in a compatible tuple (4), \(Q=M m\mid n+1\) and \(e=\gcd(d,n+1)\), so \(\gcd(d,Q)\mid e\). Put \(g_0=\gcd(d,M)\), \(d_0=d/g_0\). If \(g_0\nmid e\), no compatible tuple exists. Otherwise \(e_0=e/g_0\) is integral, and
\[
 \gcd(d,Q)=g_0\gcd(d_0,m),\qquad g=\gcd(d_0,m)\mid e_0 .
\]
The compressed tame period is \(d_0/g\). Since \(\varphi(d_0)\le g\varphi(d_0/g)\), the tuple weight after the Brun–Titchmarsh step is bounded by
\[
\begin{aligned}
 \sum_{\substack{m\sim Y\\\text{compatible}}}
       \frac1{\varphi(Mm)\varphi(d_0/g)}
 &\le \frac{f(M)}{M\varphi(d_0)}
          \sum_{m\sim Y}\frac{f(m)}m
                  \sum_{\substack{h\mid e_0\\h\mid m}}\varphi(h)\\
 &\ll\frac{f(M)}M\frac{\tau(e_0)}{\varphi(d_0)}
 \le \frac{f(M)}M\, M\frac{\tau(e)}{\varphi(d)} .
\end{aligned}
\]
The first line expands the gcd by \(\sum_{h\mid g}\varphi(h)=g\). The second uses the uniform multiple average \(\sum_{m\sim Y,h\mid m} f(m)/m\ll f(h)/h=1/\varphi(h)\), proved exactly as (8) for arbitrary \(h\), not just primes. Because \(d\le X^\xi\) with \(\alpha+\xi<1\), the combined modulus is within the BT range used above. Choose \(D_0\) after \(M\) so that the tail of (12), multiplied by the now fixed constant \(M\), consumes less than half the surviving weighted margin. This proves the assertion. It does not require the reciprocal anchor order to converge on the added family.

One useful specialization is a common-Wieferich menu with an actual supporting-prime count
\[
       \#\{p\in\mathcal U_c : d\le Z\}\ll Z^{\rho+o(1)},
                    \qquad 0<\rho<1.
 \tag{13}
\]
It may contain primes of unbounded height. By \(\tau(e)\le d^{o(1)}\), \(\varphi(d)\ge d^{1-o(1)}\), condition (12) follows. The larger tame ranks \(d>X^\xi\) can now be deleted up to the genuine superlinear horizon \(d\le X^{1/\rho-\epsilon}\), for any fixed \(\epsilon>0\) (when this exceeds the lower horizon). Indeed a prime with square period \(d\) hits at most \(1+X/d\) integer rows, and (13) gives
\[
 X\sum_{d>X^\xi}\frac1d\ll X^{1-\xi(1-\rho)+o(1)},\qquad
 \#\{p:d\le X^{1/\rho-\epsilon}\}\ll X^{1-\rho\epsilon+o(1)} .
\]
Both are \(o(X/(\log X)^2)\), so the distinct smooth prime-row lower bound survives. For example this applies to the all-height supporting-prime rank menus of section 6 of [the high-complexity owner note](shifted-powers-unconditional-high-complexity-owners.md). The extra \(D_0\) lower cutoff is essential to the stated proof; the argument does not claim all ranks of an arbitrary rank-summable family are screened.

There is also a logarithmic specialization of the original anchor-tail case (1). Suppose its common-Wieferich family in addition has weighted rank-dyad bound
\[
       \sum_{\substack{Z<d\le2Z\\p\in\mathcal W_c}}
               \frac{1}{\varphi(d)} \ll(\log Z)^{-1-\Delta},
                           \qquad \Delta>1 .
 \tag{14}
\]
This is available, for example, from the stronger sparse joint-index menus in [the joint-anchor note](shifted-powers-joint-moderate-index-anchor-screens.md) when the positive decay exponent \(\Delta\) exceeds one, since \(b_c\mid d\). The original weighted construction has already excluded \(d\le X^\xi\), and we now delete actual large-rank rows up to \(Y_2=X(\log X)^{\Delta-1-\epsilon}\), \(0<\epsilon<\Delta-1\). For reduced residues with \(X^\xi<d\le X/2\), Brun–Titchmarsh and (14) on dyads \(X/2^{i+1}<d\le X/2^i\) bound the total by
\[
             O\!\left(\frac{X\log\log X}{(\log X)^{1+\Delta}}\right)
                     =o(X/(\log X)^2).
\]
Nonreduced residue classes contain at most one prime each, and \(d>X/2\) permits at most three rows per prime. Summing (14) gives the endpoint count \(O(Y_2/(\log Y_2)^{1+\Delta})=o(X/(\log X)^2)\), including all nonreduced classes. Thus the original fixed-anchor menu is excluded through the genuinely superlinear horizon \(d\le X(\log X)^{\Delta-1-\epsilon}\) on the same sparse smooth prime family. This is not an inference from an unconditioned relative density-one estimate, but a quantitatively negligible deletion compared with the proven \(X/(\log X)^2\) distinct-row count.
