# Shifted-smooth prime exponents with genuine ordinary-square screens

*AI-assisted partial result. This note constructs actual prime exponent rows, rather than intersecting two unrelated density statements. The smoothness exponent below is some fixed absolute number less than \(1/2\), not the optimal published smooth-shifted-prime exponent. The baseline construction uses classical Bombieri–Vinogradov and an elementary two-linear-form upper sieve. Later sections strengthen the smoothness for prime rows and, for integer rows, reach explicit polylogarithmic smoothness and a squarefree large-prime part of the successor. None establishes fixed-shift squarefree infinitude.*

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



## 6. Positive relative density by taking a prime tuple divisor in a broad exponent range

The preceding construction can be strengthened to positive relative prime density without changing the smoothness exponent's qualitative property \(\beta<1/2\). Choose fixed \(2/5<\alpha_1<\gamma<\beta_1<1/2\), all sufficiently close to \(1/2\); for example take \(\alpha_1=1/2-3\eta_1,\ \gamma=1/2-2\eta_1,\ \beta_1=1/2-\eta_1\) with a sufficiently small fixed absolute \(\eta_1>0\). Use (4) with \(m\) now restricted to primes
\[
                         X^{\alpha_1}<m\le X^\gamma .
\]
Set \(L_0=\log(\gamma/\alpha_1)>0\), a fixed number. By Bombieri–Vinogradov on \(M m\) and the prime reciprocal asymptotic, for fixed \(M\),
\[
 \sum_{\substack{X^{\alpha_1}<m\le X^\gamma\\m\ {\rm prime}}}
      \frac1{\varphi(Mm)}
 =(1+o(1))\frac{f(M)}M L_0,\qquad
 N=(1+o(1))\frac{f(M)}M L_0\frac{X}{\log X}.
 \tag{15}
\]
Indeed all large \(m\) are coprime to fixed \(M\) and \(f(m)/m=1/(m-1)\). These moduli lie in the Bombieri–Vinogradov range because \(\gamma<1/2\).

If \(n+1\) is not \(X^{\beta_1}\)-smooth, write its residual factor \(w=qv\) with a prime \(q>X^{\beta_1}\), as before, and \(v\le3X^{1-\alpha_1-\beta_1}/M\). The same uniform two-linear-form sieve (3), now summing \(m\) **only over these primes**, bounds the bad pairs by
\[
 C_4 \frac{f(M)}M L_0\frac{X}{\log X}
          \left(1-\alpha_1-\beta_1+o(1)\right)
\]
with an absolute \(C_4\) for these parameters in \((2/5,1/2)\). In particular the small fixed \(L_0\) factor appears also in the upper bound: the sum of \(f(m)/m\) over the prime interval is \((1+o(1))L_0\), not merely \(O(1)\). Choose \(\eta_1\) small enough that \(4C_4\eta_1<1/4\). The smooth pairs have a fixed positive margin relative to (15).

Each actual prime exponent \(n\le2X\) has only \(O_{\alpha_1}(1)\) distinct prime factors \(m>X^{\alpha_1}\) in \(n+1\). Thus this tuple construction has bounded multiplicity, rather than the second-moment loss of the dyadic integer-divisor construction.

For any fixed \(0<\delta<(1-\gamma)/2,\ 0<\xi<1-\gamma\), repeat the actual square sieve of section 3. The combined moduli are still in the Brun–Titchmarsh range since \(Q\le MX^\gamma\). The first average in (8) is uniformly bounded by \(O(f(M)/M)\) by (15), and its second now costs at most \(O(f(M)/(Mp))\), because \(p\nmid M\) and the prime \(m\) divisible by \(p\) must equal \(p\). The same two convergent tails (9)–(10) therefore apply with constants independent of \(M\). Choose \(P_0\) so that their combined bound is smaller than a fixed fraction of the **\(L_0\)** margin (this parameter is fixed before selecting \(P_0\)). Then fix \(M\) and take \(X\) large. The surviving \(X^{\beta_1}\)-smooth pairs still number \(\gg_M X/\log X\), hence the surviving distinct prime exponents also number \(\gg_M X/\log X\). All actual small squares, ordinary owners at \(p\le X^\delta\), and specified summable anchor-common-Wieferich owners at \(d\le X^\xi\) are avoided in the same progression.

The larger-period ordinary deletion of section 4 now needs only \(o(X/\log X)\) distinct rows, so it gives on this stronger family the horizons
\[
            p\le o(X),\qquad pd\le o(X^{5/3}),
\]
and \(pd\le o(X^2)\) on the moderate residual-index menu. In fact any proved ordinary endpoint count \(o(X/\log X)\) can be substituted directly here, using the power-saving recurrence tail (11) above \(X^\delta\). For instance the [Ford-improved ordinary period count](shifted-powers-rank-two-lifted-order-cutoffs.md) permits the unconditional \(pd=o(X^{5/3}(\log X)^\kappa(\log\log X)^{3/2-\kappa})\), where \(\kappa=1-(1+\log\log2)/\log2\); its fixed named Dedekind-ERH extension permits \(pd=o(X^{16/9})\). The latter is conditional, unlike the construction and unconditional endpoints. Every remaining square owner still has the exact anchor quotient restriction \(P^+(\ell_c/k)\le X^{\beta_1}<n^{1/2}\), regardless of height.

There are two corresponding improvements of section 5. For fixed \(M\), the added rank-tail family \(\mathcal U_c\) now needs only \(\sum_{p\in\mathcal U_c}1/\varphi(d)<\infty\), rather than (12). Indeed with \(d_0=d/\gcd(d,M)\), if \(m\nmid d_0\) the compressed rank is \(d_0\). If \(m\mid d_0\), the factor gained in \(1/\varphi(d_0/m)\le m/\varphi(d_0)\) is canceled by the prime tuple weight \(1/\varphi(Mm)\ll f(M)/(Mm)\). There are at most \(\xi/\alpha_1\) distinct such primes \(m>X^{\alpha_1}\) dividing \(d_0\le X^\xi\). The total tuple weight with inverse compressed period is therefore \(O_{\alpha_1,\xi}((f(M)/M)/\varphi(d_0))\), at most a fixed \(M\)-dependent constant times \((f(M)/M)/\varphi(d)\). Choose the extra fixed rank cutoff \(D_0\) after fixing \(M\), exactly as in section 5; the finite intervening ranks are not automatically screened. The rank-power-saving horizon (13) is unchanged.

Secondly for an original summable anchor family \(\mathcal W_c\) satisfying the weighted log-power block bound (14), **any \(\Delta>0\)** now suffices. The same Brun–Titchmarsh sum for \(X^\xi<d\le X/2\) is \(o(X/\log X)\) for every \(\Delta>0\), and an endpoint \(Y_2=o(X(\log X)^\Delta)\) has prime count \(O(Y_2/(\log Y_2)^{1+\Delta})=o(X/\log X)\). Thus the genuine common-Wieferich tame horizon reaches \(d=o(X(\log X)^\Delta)\) on these positive-density smooth-prime rows. All remain strictly menu-specific statements, not fixed-shift squarefree closure.

One more direct restriction requires no anchor-tail assumption. For either sign and any actual square owner, if \(e=d/b_c\ge X^{\alpha_1}\) and \(d\le X^\zeta\), then \(b_c\le B_0=X^{\zeta-\alpha_1}\) (if \(\zeta<\alpha_1\) the case is empty). For each exact \(b_c=j\), the underlying primes divide the nonzero integer \((-2c)^j-1\), so their number is \(O(j)\), even without a height cap. Each owner's true square period is at least \(d\ge X^{\alpha_1}j\); it causes at most \(1+X/(X^{\alpha_1}j)\) rows in \((X,2X]\). Summing over \(j\le B_0\) gives the absolute bound
\[
       O\!\left(X^{2\zeta-2\alpha_1}
                     +X^{1+\zeta-2\alpha_1}\right)
 \tag{16}
\]
for affected integer rows. Hence for every \(\zeta<2\alpha_1<1\) these are power-negligible and can be removed from the same positive-density smooth prime family. Every remaining row has the property that any square owner of rank \(d\le X^\zeta\) satisfies \(\gcd(d,n+1)<X^{\alpha_1}\). In particular **every** prime \(m\ge X^{\alpha_1}\) dividing \(n+1\), including the tuple divisor, is absent from such an owner's tame rank. This applies equally to ordinary and common-Wieferich owners and does not assume their prime heights are bounded.

If in addition \(p\ge\exp(X^\vartheta)\) for fixed \(\vartheta>0\), the number of distinct primes in each exact marker is \(O(j/X^\vartheta)\) (take logs), so (16) improves by the factor \(X^{-\vartheta}\). Consequently for these high primes the same exclusion holds whenever
\[
      \zeta<\min\bigl(\alpha_1+(1+\vartheta)/2,\ 2\alpha_1+\vartheta\bigr).
\]
For ordinary high primes the true period exceeds the row horizon, so only the first term of (16) is needed and the first inequality on \(\zeta\) suffices. These are additional actual rank/anchor-ratio restrictions on the smooth prime rows, not exclusions of small anchor quotients or all isolated square owners.



## 7. Smaller smoothness exponents via triply well-factorable prime slots

The same actual square sieve can be combined with a stronger mean-value theorem, avoiding any need for the technical smooth-shifted-prime construction. In particular, the positive-density conclusion of section 6 holds with any fixed smoothness exponent
\[
                            \beta_2> \frac{41}{107}=0.383177\ldots ,
 \tag{17}
\]
and also with some fixed absolute \(\beta_2<41/107\) by a small-margin upper sieve. The modulus exponent in the construction is now \(\Theta_+<66/107\), chosen close to \(66/107\), so the small ordinary height cutoff requires \(\delta<(1-\Theta_+)/2\), and the summable common-Wieferich rank cutoff requires \(\xi<1-\Theta_+\). The larger ordinary endpoints and additional common-Wieferich transfers of sections 5–6 still apply. This section uses the established [Lichtman triply well-factorable prime mean-value theorem, Corollary 1.5](https://arxiv.org/pdf/2309.08522#page=3), for a fixed nonzero residue, not the separate quadrilinear smooth-shifted-prime argument.

### Prime-slot construction and exact factorability

Fix a level \(\Theta<66/107\) and a small positive number \(\eta_2\). Choose a fixed finite list of disjoint exponent intervals
\[
           I_i=(a_i,b_i),\quad 0<a_i<b_i<\eta_2,\quad 1\le i\le r,
\]
with
\[
       \Theta_-=\sum_i a_i,\quad \Theta_+=\sum_i b_i,\qquad
                        \Theta_+ + 3\eta_2 <\Theta .
\]
One can take \(\Theta_-\) arbitrarily close to \(66/107\) from below, by taking \(\Theta\) close to that limit, \(\eta_2\) small, and many fixed short disjoint intervals with centers adding to the desired total. For clarity these intervals and \(r\) are fixed before the limit \(X\to\infty\), however small their lengths.

Fix \(M\) as in the anchor construction. The slot primes \(m_i\) range over \(X^{a_i}<m_i\le X^{b_i}\); in particular they are distinct and outside the support of \(M\) for sufficiently large \(X\). Put \(Q=M m_1\cdots m_r\). Define \(\lambda_Q\) to be one if \(Q\) has this form and zero otherwise. Each representation is unique by disjointness of the prime slots. Its support lies below \(X^{\Theta_++o(1)}\).

We verify directly that \(\lambda\) is triply well-factorable at level \(X^\Theta\) in the exact one-bounded sense of Definition 1.4 in the cited theorem. Consider an arbitrary factorization \(X^\Theta=D_1D_2D_3\) with \(D_i\ge1\). Regard the three capacities as \(\log_X D_i\), and the fixed slots as items with respective sizes \(b_i\), together with the fixed item \(\log_X M\) (omit it if \(M=1\)). Each item is at most \(\eta_2\) for large \(X\); their total is \(\Theta_++o(1)<\Theta-3\eta_2+o(1)\). Fill the first bin with items in a fixed order until the next would exceed its capacity; then fill the second in the same way, and put the remainder in the third. If items remain at both switches the unused capacities are each less than \(\eta_2\); thus the third capacity certainly suffices by the total slack. If items are exhausted sooner, there is no issue. This partition depends on the capacity split, not on any actual prime choices.

For each bin, take the indicator of products of its assigned prime slots and of \(M\) if assigned. These are one-bounded sequences supported on the required intervals \(1\le q_i\le D_i\), by disjointness and unique prime factorization. Their Dirichlet convolution is exactly \(\lambda\); no divisor-bounded relaxation of triply well-factorable weights is being used. The same argument works at level \((2X)^\Theta\) for the other endpoint. The named Corollary 1.5 therefore gives, for every fixed \(A>0\),
\[
 \sum_Q\lambda_Q\left(\pi(2X;Q,-1)-\pi(X;Q,-1)
                    -\frac{\pi(2X)-\pi(X)}{\varphi(Q)}\right)
       \ll_A X/(\log X)^A .
\]
All supports are coprime to the fixed residue \(-1\). Define \(H_i=\log(b_i/a_i)>0,\ H_*=\prod_i H_i>0\). The main weight factors exactly:
\[
 \sum_Q\frac{\lambda_Q}{\varphi(Q)}
 =\frac1{\varphi(M)}\prod_i
     \sum_{\substack{X^{a_i}<m_i\le X^{b_i}\\m_i\ {\rm prime}}}\frac1{m_i-1}
 =(1+o_M(1))\frac{f(M)}M H_* .
\]
Hence the prime-exponent tuples \(X<n\le2X,\ Q\mid n+1\) number
\[
                 (1+o_M(1))\frac{f(M)}M H_*\frac{X}{\log X}.
 \tag{18}
\]
Each exponent appears with multiplicity \(O_{a_i,r}(1)\): \(n+1\le2X+1\) has at most \(O(1/\min_i a_i)\) distinct prime factors above \(X^{\min_i a_i}\), and choosing one for each fixed slot gives a bounded number of tuples. The factorization theorem is used only on the weighted total (18).

### Smoothness, including a fixed exponent below \(41/107\)

All prime slots have size at most \(X^{\eta_2}\), and the remaining factor \(w=(n+1)/Q\) has size at most \(3X^{1-\Theta_-}/M\). Thus if \(\beta_2>41/107\), choose the parameters with \(\eta_2<\beta_2\) and \(\Theta_->1-\beta_2\). For every large \(X\), all of (18) is already \(X^{\beta_2}\)-smooth. This yields (17) without a separate smoothness sieve.

For the small strict improvement below this threshold, fix \(\beta_2=41/107-\epsilon_2\) with sufficiently small absolute \(\epsilon_2>0\), so \(\beta_2>1/3\). Choose \(\Theta_-\) arbitrarily close to \(66/107\) below, small enough \(\eta_2<\beta_2\), and let \(\eta_3=1-\Theta_--\beta_2>0\) be as small as needed. If \(n+1\) fails the smoothness condition, write \(w=qv\) with \(q>X^{\beta_2}\) prime and \(v\le3X^{\eta_3}/M\). The same elementary two-linear-form sieve (3), for \(q\) and \(Qvq-1\), gives the number of bad tuples at most
\[
 \ll \frac X{(\log X)^2}
       \sum_Q\frac{\lambda_Q f(Q)}Q
       \sum_{v\le3X^{\eta_3}/M}\frac{f(v)}v
 \ll \frac{f(M)}M H_*\frac X{\log X}(\eta_3+O(1/\log X)).
\]
The implied constant here is absolute (use \(\beta_2>1/3\)): the main weight sum is exactly the same as in (18), so this constant does not deteriorate when the number of prime slots is increased or their intervals narrowed. Choose \(\Theta_-\) and \(\epsilon_2\) so close to the limiting values that the bound consumes less than one quarter of the main count. The smooth tuples thus retain a fixed positive margin even for some absolute \(\beta_2<41/107\). No claim of an optimized numerical \(\epsilon_2\) is made.

### Actual square avoidance on the same tuples

For \(p>P_0\) and \(p\nmid M\), the first tuple average is \(O(H_*f(M)/M)\), while the average over \(p\mid Q\) is zero unless \(p\) lies in one of the disjoint slots. If it lies in slot \(i\), that slot must be assigned exactly \(p\), so
\[
        \sum_{\substack{Q:p\mid Q}}\frac{\lambda_Q}{\varphi(Q)}
        \ll \frac{f(M)}{Mp}\prod_{j\ne i} H_j .
\]
These bounds are uniform in fixed \(M\) and in \(p\); constants may depend on the previously fixed slots. All anchor and compressed-period steps of section 3 therefore apply with these tuple averages, rather than (8). Choose the small-prime cutoff \(P_0\) (and then \(M\)) large enough that the ordinary tail (9) and any prescribed summable anchor-family tails (10) together consume less than one quarter of the \(H_*\)-weighted main count. This is possible because the slot parameters are already fixed and each of these tails tends to zero. The combined moduli satisfy the BT size test whenever \(p\le X^\delta\) is ordinary, \(\Theta_++2\delta<1\), or when a common-Wieferich owner from a prescribed family has \(d\le X^\xi\), \(\Theta_++\xi<1\). The surviving distinct **smooth prime exponents** still number \(\gg_M X/\log X\) by bounded slot multiplicity.

The larger ordinary deletion and the weighted log-power common-Wieferich deletion from section 6 apply to this unchanged scale, as does the added fixed-\(M\) rank-summable family transfer. For the latter, write \(R=Q/M\), a squarefree product of the distinct slot primes. With \(d_0=d/\gcd(d,M)\), the gain in \(1/\varphi(d_0/\gcd(d_0,R))\) is at most \(\gcd(d_0,R)\). A selected prime dividing \(d_0\) loses its reciprocal \(1/(m_i-1)\) but gains at most a factor \(m_i\), so its slot sum is bounded by a constant: for \(d\le X^\xi\) at most \(\xi/a_i\) possible primes of slot \(i\) divide \(d_0\). Sum over which of the finitely many slots divide \(d_0\); the remaining slot sums have their usual bounded harmonic weights. The result is \(O_{\{a_i,b_i\},\xi}((f(M)/M)/\varphi(d_0))\), just as in section 6. Thus any added family with summable reciprocal rank totient can be cleared above a fixed extra lower rank cutoff chosen after \(M\), with its power-saving superlinear endpoint as before. The common-Wieferich families satisfying (1) and their weighted log-power large-rank improvements have no such extra lower cutoff.

Every remaining actual square owner on these constructed prime exponents has \(\ell_c/k=\gcd(d,n+1)\) and \(P^+(\ell_c/k)\le X^{\beta_2}\). In particular (16) can also be applied for any fixed lower-\(e\) threshold \(e\ge X^a\), \(a>0\), whether or not a selected slot prime divides \(d\); the raw estimate only uses the size of \(e\) and exact anchor order. As before, the theorem is a simultaneous smoothness and square-screen statement about specified actual owner families, not an unrestricted squarefree-infinitude theorem.



## 8. An explicit increasing small-prime screen

The triply well-factorable construction is also uniform enough to let the small-prime cutoff grow. Fix \(\kappa>0\), set \(P_0=\lfloor\kappa\log\log X\rfloor\) and now take
\[
                  M_X=\operatorname{lcm}(1,2,\ldots,P_0).
\]
Every prime \(p\le P_0\) satisfies \(p(p-1)\mid M_X\), since its two coprime factors each divide \(M_X\). The prime number theorem gives \(\log M_X=\psi(P_0)=(1+o(1))P_0\), hence \(M_X=(\log X)^{\kappa+o(1)}\). The construction of section 7 therefore works with this variable modulus: its additional item has log size \(o(1)\) in the factorability packing, all prime slots are greater than \(M_X\), and the signed AP error of the named triply well-factorable theorem is uniform over such weights. Taking its logarithmic error exponent sufficiently large beats the main count
\[
        \frac{Xf(M_X)}{M_X\log X} H_*=
                     X/(\log X)^{1+\kappa+o(1)} .
\]
The smoothness upper sieve, exact tuple factorization, and bounded multiplicity remain unchanged. Also the ordinary tails and summable-anchor common-Wieferich tails in the weighted actual square sieve now tend to zero as \(P_0\to\infty\), with constants uniform in \(M_X\); the BT modulus slack is still fixed since \(M_X=X^{o(1)}\).

Consequently, for either smoothness threshold of section 7 and every fixed \(\epsilon>0\), there are at least \(X/(\log X)^{1+\kappa+\epsilon}\) prime exponent rows \(X<n\le2X\) for sufficiently large \(X\) on which \(n+1\) is \(X^{\beta_2}\)-smooth, **every prime \(p\le\kappa\log\log X\)** is screened at square depth for both signs, and the following actual owner screens hold simultaneously:
\[
 \begin{array}{ll}
 p\le X/(\log X)^{\kappa+\epsilon} & \text{ordinary},\\
 pd\le X^{5/3}/(\log X)^{5\kappa/3+\epsilon} & \text{ordinary},\\
 pd\le X^2/(\log X)^{2\kappa+\epsilon} &
      \text{ordinary in the moderate-index menu}.
 \end{array}
\]
To verify the larger endpoints, the same recurrence tail (11) is still power-negligible, and each displayed endpoint prime count is \(o(X/(\log X)^{1+\kappa+o(1)})\) by the respective prime, rank-two and moderate Kummer bounds. All prescribed common-Wieferich families satisfying the anchor-tail condition (1) are still screened for \(d\le X^\xi\), \(\xi<1-\Theta_+\), without a separate height bound. If a family also satisfies (14) with \(\Delta>\kappa\), the high-rank BT sum is \(o(X/(\log X)^{1+\kappa+o(1)})\) and the horizon extends to \(d\le X(\log X)^{\Delta-\kappa-\epsilon}\) when \(0<\epsilon<\Delta-\kappa\). The shrinking progression in this section does not have fixed positive density, so the resulting explicit count is logarithmically smaller than the fixed-progression result.

For an additional common-Wieferich family with power-saving supporting rank count (13), the fixed-modulus rank-compression calculation of section 7 loses at most the factor \(M_X\) relative to its tuple weight. The tail \(\sum_{d>D_0}1/\varphi(d)\ll D_0^{\rho-1+o(1)}\) compensates that loss if \(D_0=(\log X)^A\) for any fixed \(A>\kappa/(1-\rho)\). Thus these same rows can also clear the additional family above the growing rank cutoff \(D_0<d\le X^{1/\rho-\epsilon}\), by the small-rank weighted bound and the power-saving raw large-rank deletion. This does not screen that family at all ranks below \(D_0\), except the universal explicitly small-prime screen and any other menu already covered.

No growing modulus beyond this polylogarithmic range is claimed: the signed mean-value error used in the construction supplies arbitrary logarithmic savings, not arbitrary power savings relative to a much sparser progression.



## 9. Integer exponent rows: arbitrarily small smoothness and a logarithmic small-prime screen

On integer exponent rows one can dispense with prime mean-value theorems entirely, allowing an even stronger explicit smoothness and local screen. Fix any \(0<\beta_3<1\) and \(0<\kappa_3<\min(\beta_3/3,1/4)\). Choose a fixed slack \(\sigma\) with \(3\kappa_3<\sigma<\min(\beta_3,1-\kappa_3)\). Put
\[
   P_0=\lfloor\kappa_3\log X\rfloor,\qquad
   M_X=\operatorname{lcm}(1,\ldots,P_0)=X^{\kappa_3+o(1)} .
\]
Use finitely many fixed disjoint prime exponent slots as in section 7, all with \(0<a_i<b_i<\beta_3\), but now arrange
\[
 \Theta_+=\sum b_i=1-\kappa_3-\sigma,\qquad
 \max(0,1-\kappa_3-\beta_3)<\Theta_-=\sum a_i<\Theta_+ .
\]
This is possible by taking sufficiently many narrow slots. The prime slots are automatically coprime to \(M_X\) for large \(X\): the primes dividing \(M_X\) are at most \(P_0\), whereas every slot prime is at least \(X^{a_i}\). No stronger bound on the size of \(M_X\) relative to an individual slot prime is needed.

Write \(Q=M_X\prod m_i\), with the same unique representations and bounded number of such divisors per integer \(n+1\). Consider integer rows \(X<n\le2X\) with \(Q\mid n+1\). Automatically \(P^+(n+1)\le X^{\beta_3}\) for large \(X\): \(M_X\) is supported below \(P_0\), the slots are below \(X^{\beta_3}\), and \((n+1)/Q\le X^{1-\kappa_3-\Theta_-+o(1)}<X^{\beta_3}\). The tuple count is
\[
 \sum_Q \bigl(X/Q+O(1)\bigr)
   =(1+o(1))\frac{X}{M_X}
                 \prod_i\log(b_i/a_i)
   =X^{1-\kappa_3+o(1)} .
\]
The endpoint sum is negligible, since the number of slot products is at most \(X^{\Theta_+}\) and \(\Theta_+<1-\kappa_3\). This argument needs no well-factorability or prime distribution in arithmetic progressions.

Choose a fixed \(\delta_3\) and \(\xi_3\) with
\[
           3\kappa_3/2<\delta_3<\sigma/2,\qquad
           0<\xi_3<\sigma .
\]
As above the small-prime screen \(n\equiv-1\bmod M_X\) excludes every actual square owner \(p\le P_0\) of either sign. For an ordinary \(P_0<p\le X^{\delta_3}\), \(T=pd\), the combined modulus is at most \(QT\le X^{1-\sigma+2\delta_3+o(1)}<X\). Thus each compatible integer pair count is bounded by \(X/\operatorname{lcm}(Q,T)+1\le2X/\operatorname{lcm}(Q,T)\), with no Brun–Titchmarsh or prime-row restriction. Since \(b_c\mid d/\gcd(d,Q)\), this costs \(O(X/(Q p b_c))\) for \(p\nmid Q\) and \(O(X/(Qb_c))\) for \(p\mid Q\). The latter loses the factor \(p\), but exactly as before the reciprocal tuple weight of \(p\mid Q\) is \(O(1/(M_Xp))\): for \(p>P_0\) it must equal one slot prime. Summing the total count over both signs and \(p>P_0\) costs
\[
           O(X/M_X)\sum_{c=\pm3}\sum_{p>P_0}1/(p b_c)
                         =o(X/M_X).
\]
The prime tail converges since \(b_c\gg\log p\). For any prescribed common-Wieferich anchor family with \(\sum_p1/b_c<\infty\) (a slightly weaker requirement here than (1)), the same integer argument costs \(o(X/M_X)\) for \(d\le X^{\xi_3}\), using \(T=d\), \(Qd<X\) and the compressed period divisible by \(b_c\); the prime height is unrestricted. All constants are uniform in \(M_X\), which is already growing.

After selecting surviving tuples, bounded multiplicity gives \(\gg X/M_X=X^{1-\kappa_3+o(1)}\) distinct actual integer exponent rows. For larger ordinary primes \(p>X^{\delta_3}\), recurrence costs \(O(X^{1-2\delta_3/3})=o(X/M_X)\) by (11) and the strict lower bound on \(\delta_3\). Endpoint prime counts then allow deletion of all actual ordinary owners in each of the following additional ranges, for every fixed \(\epsilon>0\):
\[
 \begin{array}{ll}
 p\le X^{1-\kappa_3-\epsilon} , & \\
 pd\le X^{(5/3)(1-\kappa_3)-\epsilon}, &\\
 pd\le X^{2(1-\kappa_3)-\epsilon},&
             \text{on the moderate residual-index menu.}
 \end{array}
\]
The respective endpoint counts are \(o(X/M_X)\) by the prime upper bound, the rank-two period count, and the moderate-index Kummer period count.

Hence for any fixed \(\beta_3>0\) any \(\kappa_3\) in the stated range yields \(X^{1-\kappa_3+o(1)}\) actual integer rows in \((X,2X]\) whose successor is \(X^{\beta_3}\)-smooth, with **every prime \(p\le\kappa_3\log X\)** screened at square depth simultaneously for both signs, the displayed ordinary-owner horizons, and the summable-anchor common-Wieferich rank screens. In particular every remaining actual owner of either sign satisfies \(P^+(\ell_c/k)\le X^{\beta_3}\) at all heights. This is an explicit sparse-row result rather than positive natural density, and no assertion is made about the unrestricted high owner tail or nonsummable common-Wieferich families.


For comparison one may keep the small-prime screen \(M\) fixed instead, chosen after the convergent ordinary and specified common-Wieferich tails are small, just as in section 3. Take any fixed \(0<\beta_3<1\), choose \(0<\sigma<\beta_3\), and prime slots with \(1-\beta_3<\Theta_-<\Theta_+=1-\sigma\) (all \(b_i<\beta_3\)). The identical integer tuple count is then \(\asymp_M X\), with bounded multiplicity, residual factor automatically \(X^{\beta_3}\)-smooth. Choose \(0<\delta_3<\sigma/2\), \(0<\xi_3<\sigma\); modulus compression and the uniformly summable tails consume less than a fixed fraction of the tuple count when \(M\) is chosen after the small-prime cutoff. The power-saving ordinary recurrence tail above \(X^{\delta_3}\) and the endpoint bounds now delete \(o(X)\) rows for horizons
\[
 p\le o(X\log X),\qquad
 pd\le o(X^{5/3}(\log X)^{5/3}),\qquad
 pd\le o(X^2(\log X)^2)\quad\text{(moderate residual indices)}.
\]
Thus there is a fixed positive lower relative density of actual integer exponents with arbitrarily small fixed smoothness exponent \(\beta_3>0\) for \(n+1\), arbitrary fixed small-prime screens for both signs, the indicated ordinary owner screens, and the summable-anchor common-Wieferich screen \(d\le X^{\xi_3}\). This variant keeps the density but gives only a fixed small-prime screen, whereas the preceding logarithmically growing screen gives a smaller, explicit count. Neither controls the full high owner tail.


## 10. Subpower-smooth successors with moving small-prime clearance (unconditional)

Put \(L=\log X\), and choose a positive function \(Y=Y(X)\) such that
\[
\sqrt{L\log L}=o(Y),\qquad Y=o(L).
\]
For example \(Y=L^{2/3}\) works. Fix \(0<\kappa<1/3\), and let \(\epsilon>0\) be fixed. There are at least
\[
X\exp(-(\kappa+o(1))Y)
\]
distinct integers \(n\in[X,2X]\) simultaneously satisfying:

* \(P^+(n+1)\le \exp(Y)\), and neither \(2^n+3\) nor \(2^n-3\) has a square owner \(p\le\kappa Y\).
* Neither has an **ordinary** square owner (i.e., base-two non-Wieferich) in any of the following three ranges:
\[
p\le X e^{-(\kappa+\epsilon)Y},\quad
pd\le X^{5/3}e^{-(5/3)(\kappa+\epsilon)Y},\quad
pd\le X^2e^{-2(\kappa+\epsilon)Y}\ \text{if } k\le(\log d)/(\log\log d)^B
\]
where \(d=\operatorname{ord}_p(2)\), \(k=(p-1)/d\), and any fixed \(B>1\) as in the previously established moderate-index estimate (bounded \(d\) excluded from this last condition).
* For any prescribed fixed family of common Wieferich supporting primes with \(\sum 1/b<\infty\), \(b=\operatorname{ord}_p(\mp6)\) for the corresponding sign, neither has a square owner from that family with \(d\le e^{\xi Y}\), where \(\xi\) is any fixed number less than \(1\). The family may be different for the two signs.
* Every remaining actual square owner has \(P^+(d/b)\le e^Y\).

In the third assertion we may choose a common auxiliary \(\lambda\) with \(\max(3\kappa,\xi)<\lambda<1\); hence the construction works for each prescribed \(\xi<1\). These are restricted actual-row statements, not full squarefreeness.

**Growing slot construction.** Set \(P_0=\lfloor\kappa Y\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)\); the prime number theorem gives \(\log M=(\kappa+o(1))Y\). Pick an auxiliary constant \(\lambda\) as above, and write
\[
A=L-\log M-\lambda Y,\qquad
r=\left\lceil \frac{A}{Y-\log2}\right\rceil,\qquad
\log z=A/r.
\]
For sufficiently large \(X\), \(A>0\), \(r\sim L/Y\), \(\log z=(1-o(1))Y\), \(2z\le e^Y\), \(r=o(Y)\), and \(r\log L=o(Y)\). Take an unordered product of \(r\) distinct primes \(m_i\in(z,2z]\) and put \(Q=M\prod_i m_i\). These encode distinct \(Q\)'s, since the slots are above \(P_0\). Uniformly,
\[
\log Q=L-\lambda Y+O(r),\qquad Q\le X e^{-\lambda Y+o(Y)}.
\]
If \(n\in[X,2X]\), \(Q\mid n+1\), then \((n+1)/Q\le 3e^{\lambda Y}<e^Y\); hence \(n+1\) is \(e^Y\)-smooth.

Let \(H=\sum_{z<q\le2z,\ q\ \mathrm{prime}}1/q\sim\log2/\log z\), and let \(E_r\) be the \(r\)-th elementary symmetric sum of these reciprocals. In the ordered sum \(H^r\), the fraction of weight having any repeated slot prime is at most
\[
\binom r2 \frac{\sum_{z<q\le2z}q^{-2}}{H^2}\ll\frac{r^2}{zH}=o(1).
\]
Thus \(E_r=(1+o(1))H^r/r!\), and \(\log E_r=-O(r\log L)=o(Y)\). Summing the exact progression counts gives
\[
S:=\sum_Q \#\{X\le n\le2X:Q\mid n+1\}
=(1+o(1))(X/M)E_r=X e^{-(\kappa+o(1))Y}.
\]
Indeed the total \(O(1)\) endpoint error per \(Q\) is bounded by \(O(Q_{\max}\sum_Q1/Q)=o(S)\). Each individual \(n\) has at most \(\log(2X+1)/\log z=O(r)\) distinct slot prime divisors, so occurs in at most \(2^{O(r)}=e^{o(Y)}\) of these pairs.

The congruence \(n\equiv-1\pmod M\) clears all \(p\le P_0\) from both signs: for odd \(p\le P_0\), \(\varphi(p^2)=p(p-1)\mid M\), and doubling the two residues gives respectively \(7,-5\), neither divisible by an odd prime square. The prime two never divides either odd value, and three cannot be a supporting prime.

**Actual square deletion.** For any surviving odd supporting prime \(p\), reduction modulo \(p\) gives \(2^{n+1}\equiv\mp6\), hence
\[
b=d/\gcd(d,n+1),\quad b\mid d/\gcd(d,Q).
\]
In particular \(P^+(d/b)\le e^Y\). In the ordinary case the square phase is one residue modulo \(T=pd\), when it exists. Choose \(3\kappa/2<\delta<\lambda/2\). For \(P_0<p\le e^{\delta Y}\), one has \(p\nmid Q\): it is above \(P_0\) and below the smallest slot prime \(z\). Thus \(T/\gcd(T,Q)\ge pb\) and \(QT\le X e^{-(\lambda-2\delta+o(1))Y}<X\). Compatibility or lack thereof gives at most \(2X/(Qpb)\) pairs per \(Q,p\). Summing over all \(Q,p\), the fraction lost is at most a constant times \(\sum_{p>P_0}1/(pb)=o(1)\), since \(b\gg\log p\) and \(\sum_p1/(p\log p)\) converges. This is a pair count, so no multiplication by a slot multiplicity is necessary.

Similarly a common Wieferich supporting prime has square period \(d\), when the phase exists. For the fixed family in the third assertion and \(d\le e^{\xi Y}\), \(Qd<X\) and \(d/\gcd(d,Q)\ge b\). The lost pair fraction is \(O(\sum_{p>P_0}1/b)=o(1)\). This treats both signs by a union bound. The remaining distinct rows still number \(X e^{-(\kappa+o(1))Y}\).

For larger ordinary primes we use the earlier rank-two supporting-prime reciprocal estimate \(\sum_{p>Z}1/(pd)\ll Z^{-2/3}/\log Z\). The recurrence terms from all \(p>e^{\delta Y}\) delete at most \(O(Xe^{-2\delta Y/3})=o(Xe^{-(\kappa+o(1))Y})\) distinct rows. To the recurrence terms add the first-phase endpoint counts: at most one per supporting prime, at most \(\pi(P)\) for \(p\le P\); the earlier rank-two count for periods \(pd\le W\) is \(O(W^{3/5}/\log W)\); the earlier moderate-index count for periods \(pd\le W\) is \(O(\sqrt{W}/\log W)\) for the stated \(B>1\). Inserting the three displayed horizons makes each endpoint cost \(O(Xe^{-(\kappa+\epsilon)Y})\), negligible compared with the surviving distinct count. This completes the proof.

The construction uses only the PNT, the extremal slot weight, and the prior actual-phase/support-prime bounds in this note and its linked proofs. It neither relies on primes in progressions at a growing level nor asserts that the selected \(n\) itself is prime. It gives one family of near-full power cardinality with a subpower-smooth successor and simultaneous actual-owner restrictions. Unrestricted early singleton ordinary owners and common Wieferich owners remain.


## 11. Polylogarithmically smooth successors: a different analytic mechanism (unconditional)

The square-root-scale smoothness limitation of §10 is not intrinsic to the actual-row sieve. We can instead use two complementary smooth-number progression estimates.

Write \(L=\log X\), let \(A>0\) be a sufficiently large absolute constant, and take
\[
L^A\le y\le \exp(L^{1/2}).
\]
Put \(P_0=\lfloor\log L\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)\), \(x=X/M\), and \(S=\Psi(x,y)\), the number of \(y\)-smooth positive integers up to \(x\). Uniformly \(M=L^{1+o(1)}\). In the fixed \(y=L^A\) case,
\[
S=X^{1-1/A+o(1)};
\]
if \(\log y/\log L\to\infty\), then \(S=X^{1-o(1)}\). There are \(\gg S\) distinct integers \(n\in[X,2X]\) such that \(P^+(n+1)\le y\), both fixed values \(2^n\pm3\) have no square owner \(p\le P_0\), and neither has an ordinary square owner in any of the ranges
\[
p\le P,\qquad pd\le W,\qquad pd\le W_2\ \text{ if }k\le(\log d)/(\log\log d)^B,
\]
where the fixed \(B>1\) is as in the earlier moderate-index count, and one may prescribe
\[
P=o(S\log S),\quad W=o((S\log S)^{5/3}),\quad
W_2=o((S\log S)^2).
\]
In particular \(y=L^A\) permits every fixed power horizon strictly below \(1-1/A,\ (5/3)(1-1/A),\ 2(1-1/A)\), respectively. The family with \(y=L^{A(X)}\), \(A(X)\to\infty\) arbitrarily slowly within the range, permits \(X^{1-o(1)}\) rows with polylog-exponent smoothness and every fixed power horizon strictly below \(1,5/3,2\), respectively. Every remaining actual square owner obeys \(P^+(d/b)\le y\), with \(b=\operatorname{ord}_p(\mp6)\) for the chosen sign.

More generally, one can simultaneously delete a prescribed fixed common-Wieferich supporting-prime family for either sign if its counting function by order has
\[
N_{\cal C}(D):=\#\{p\in{\cal C}:d\le D\}\ll D^\rho\quad(0<\rho<1),
\qquad
\sum_{p\in{\cal C}}b^{-\beta}<\infty\quad(0<\beta<1).
\]
Here \(A\) may be increased depending on \(\rho,\beta\). The additional horizon is \(d=o(S^{1/\rho})\), i.e., delete every member of this family with \(d\le D_*(X)\) where \(D_*(X)=o(S^{1/\rho})\). The hypotheses are restrictions on the family, not known for the whole common-Wieferich set.

**Analytic inputs.** We use Adam J. Harper, [Bombieri–Vinogradov and Barban–Davenport–Halberstam type theorems for smooth numbers](https://arxiv.org/abs/1208.5992), Theorem 1, in the effective form
\[
\sum_{q\le Q}\max_{(a,q)=1}
\left|\Psi(z,y;q,a)-\frac{\Psi_q(z,y)}{\varphi(q)}\right|
\ll
\Psi(z,y)\left(e^{-c u_z/\log^2(u_z+1)}+y^{-c}\right)
 +\sqrt{\Psi(z,y)}Q(\log z)^{7/2},
\quad u_z=\frac{\log z}{\log y},
\]
for an absolute \(c>0\), \(y\ge(\log z)^K\) with an absolute sufficiently large \(K\), and \(Q\le\sqrt{\Psi(z,y)}\). Here \(\Psi_q\) counts the smooth integers coprime to \(q\).

We also use Harper, [Minor arcs, mean values, and restriction theory for exponential sums over smooth numbers](https://arxiv.org/abs/1408.1662), §2.1, Smooth Numbers Results 1–3 and equation (2.1) (including the Hildebrand–Tenenbaum and La Bretèche–Tenenbaum inputs cited there). Specifically, for the saddle point \(\alpha=\alpha(x,y)\),
\[
\alpha=1-\frac{\log(u\log(u+1))+O(1)}{\log y},\quad u=\log x/\log y,\qquad
\Psi(x/h,y)\ll h^{-\alpha}\Psi(x,y)\quad(h\ge1).
\]
The asymptotic for \(S\) at \(y=L^A\) is the standard polylogarithmic specialization of the Hildebrand–Tenenbaum estimate; monotonicity gives the \(X^{1-o(1)}\) version. The saddle-point expression also yields \(\Psi(2x,y)/\Psi(x,y)=2^\alpha(1+o(1))\) in the present range: the saddle logarithm has derivative \(\alpha\) with respect to \(\log x\), \(\alpha\) changes by \(o(1)\) under doubling, and the prefactor changes by \(1+o(1)\). For example, the bound on that derivative of \(\alpha\) used in the proof of Smooth Numbers Result 2 of Harper's first paper suffices here. The range has \(y\gg\log x\) and \(u\to\infty\), so the relative error of the saddle expression is \(o(1)\).

Most importantly, Smooth Numbers Result 3 of Harper's second paper gives the following general **upper bound, valid also for nonreduced residue classes**:
\[
\#\{x\le m\le2x: P^+(m)\le y,\ m\equiv a\bmod q\}
\ll S(\log x)q^{-\alpha},\qquad qy\le x.
\tag{17}
\]
This is the dyadic-interval specialization \(Z=x\) of that result. The logarithmic loss in (17) is harmless for large enough moduli in the present application.

**Candidate rows and compression.** Use \(n=Mm-1\) for \(y\)-smooth \(m\in[x,2x]\), dropping at most two endpoints to stay in \([X,2X]\). There are \(\gg S\) such candidates. All primes dividing \(M\) are at most \(P_0<y\), so the successor is \(y\)-smooth. Exactly as in §10, small prime squares are screened by \(n\equiv-1\bmod M\). If \(p>P_0\) is an actual square owner, then \(2^{n+1}\equiv\mp6\bmod p\), so
\[
b=d/\gcd(d,n+1),\qquad b\mid d/\gcd(d,M).
\]
In particular the final asserted smoothness of \(d/b\) holds. A square phase when it exists has one residue modulo \(T=pd\) for ordinary primes and \(T=d\) for common Wieferich primes. Restricting \(n+1=Mm\) gives at most one residue \(a\bmod T'\), where \(T'=T/\gcd(T,M)\). In the ordinary case \(p\nmid M\) and \(T'\) is divisible by \(pb\), and in the common Wieferich case \(T'\ge b\).

**Reciprocal weight of anchor orders.** Fix \(a_0\in(2/3,1)\). For either fixed sign,
\[
\sum_{p>Z}(pb)^{-a_0}\ll_{a_0} Z^{1-3a_0/2}.
\tag{18}
\]
Indeed in a prime dyad \(P<p\le2P\), the number of primes with \(b\le D\) is \(O(D^2/\log P)\): each divides one of \((\mp6)^j-1\) for \(j\le D\), a product of nonzero integers of logarithmic absolute size \(O(D^2)\). For \(b\le\sqrt P\), sum over dyads of \(b\), using this bound; for \(b>\sqrt P\), use the prime-count upper bound \(O(P/\log P)\). Both yield \(O(P^{1-3a_0/2}/\log P)\), whose dyadic sum proves (18). Logarithmic factors \(\log\log(3p)\) can be included at the cost of, e.g., an arbitrarily small loss in the exponent.

**Small and intermediate ordinary owners.** Choose \(a_0=9/10\) and a fixed \(C=12\), enlarging \(C,a_0\) below when adding the specified common-Wieferich family. Increase \(A\) so that \(\alpha\ge a_0\) for large \(X\). For \(L^C<p\le X^{1/3}\), \(T'y\le p^2 y\le X^{2/3+o(1)}<x\). By (17) and (18), all such actual square owners delete at most
\[
\ll S L\sum_{p>L^C}(pb)^{-a_0}
\ll S L^{1-C(3a_0/2-1)}=o(S)
\]
rows.

For \(P_0<p\le L^C\) we use the first, averaged estimate instead, treating nonreduced classes exactly. Put \(g=\gcd(a,T')\), \(q=T'/g\). If \(g\) is not \(y\)-smooth, there is no candidate in that residue. Otherwise write \(m=g w\) and count \(w\le2x/g\), \(w\equiv a/g\bmod q\), now reduced. Both \(g,q\le L^{2C}\); the case \(q=1\) is allowed. At fixed \(g\), each \(q\) corresponds to at most one \(p\) not dividing \(g\) (then \(p\) is the largest prime factor of \(q\)), and at most \(\omega(g)\) further primes (if \(p\mid g\)). Apply the averaged estimate at \(z=2x/g\) and \(Q=L^{2C}\) separately for each \(g\), using at most this multiplicity. All \(z=X^{1-o(1)}\), the hypothesis on \(Q\) holds with a power margin, and \(u_z\gg L^{1/2}\). Moreover \(\Psi(z,y)\ll S\) uniformly. Consequently the total error is
\[
\ll S L^{2C+O(1)}\big(e^{-c' L^{1/2}/(\log L)^2}+y^{-c}\big)
 + S^{1/2}L^{4C+O(1)}=o(S)
\]
if \(A\) is large enough. This uses only the effective form of Harper's theorem; no exceptional-zero hypothesis is needed.

The main terms are each
\[
\ll S\frac{g^{-\alpha'}}{\varphi(q)}
\ll S(T')^{-a_0}\log\log(3T'),
\]
using the local scaling bound at \(2x\) (with \(\alpha'=\alpha(2x,y)\ge a_0\)), the bounded doubling ratio, \(gq=T'\), and \(q/\varphi(q)\ll\log\log(3q)\). Since \(T'\ge pb\) and \(T'\le p^2\), their sum is \(o(S)\) by (18) and \(P_0\to\infty\). This clears every ordinary \(p\le X^{1/3}\), for both signs.

**Large ordinary owners.** As in §10, the recurrence terms for all \(p>X^{1/3}\) sum to \(O(X^{7/9})=o(S)\) when \(A\) is sufficiently large. The three prescribed endpoint counts are \(O(P/\log P)\), \(O(W^{3/5}/\log W)\), and \(O(\sqrt{W_2}/\log W_2)\), using the earlier ordinary-prime and period counts, with bounded parameters treated trivially. Each is \(o(S)\) for its displayed horizon. Hence deleting the union of these ranges still leaves \(\gg S\) distinct actual rows.

**Restricted common-Wieferich families.** Now suppose the stated two hypotheses hold for the additional family (take the union for both signs). Choose \(a_0\in(\max(9/10,\rho,\beta),1)\), and increase \(C\) so \(C(a_0-\rho)>3\), \(C\ge12\). Again \(A\) may be increased. For \(d\le L^C\), use the same gcd reduction and Harper averaged estimate with \(g,q\le L^{2C}\). For a given pair \((g,q)\), there are at most \(O(L^{2C})\) possible primes, since every possible \(d\le L^C\) supplies only \(O(d)\) primes dividing \(2^d-1\). Thus a further polynomial logarithmic error multiplier is harmless by increasing \(A\). The same main-term upper bound is \(O(S(T')^{-a_0}\log\log(3T'))\ll S b^{-\beta}\), using \(T'\ge b\) and \(a_0>\beta\). Summing over \(p>P_0\) gives \(o(S)\) by the assumed convergence.

For \(L^C<d\le X^{1/3}\), \(T'y<x\), \(T'\ge d/M\). The upper bound (17) and dyadic summation using \(N_{\cal C}(D)\ll D^\rho\) delete at most
\[
\ll S L M^{a_0}\sum_{p\in{\cal C},\,d>L^C}d^{-a_0}
\ll S L^{1+a_0+C(\rho-a_0)+o(1)}=o(S).
\]
For \(d>X^{1/3}\), the recurrence contribution over the family is \(O(X^{1-(1-\rho)/3})=o(S)\) if \(1/A<(1-\rho)/3\). Its first-phase endpoint contribution up to \(D_*=o(S^{1/\rho})\) is \(O(D_*^\rho)=o(S)\), as required. This proves the simultaneous restricted common-Wieferich assertion.

The result controls actual lifted phases on a family of substantially smoother successors than §10, with no growing prime-slot construction and no restriction that the row exponent itself be prime. It does not bound isolated high ordinary first phases or unrestricted common Wieferich owners.


### 11.1. Explicit smoothness exponent and a summable-anchor extension

For the ordinary-prime assertions of §11, it suffices to take any fixed
\[
 A>5/2,\qquad y=(\log X)^A.
\]
Consequently the cardinality \(S=X^{1-1/A+o(1)}\), and the stated raw endpoint horizons in terms of \(S\), hold already on this explicit polylogarithmically smooth family.

We use the individual upper bound implicit in Soundararajan, [The distribution of smooth numbers in arithmetic progressions](https://arxiv.org/abs/0707.0299), Theorem 2. For every fixed \(J>0\), its bounded-index subgroup equidistribution within cosets gives
\[
 \Psi(z,y;q,a)\ll_J \Psi_q(z,y)/\varphi(q)\le \Psi(z,y)/\varphi(q)
\tag{19}
\]
for reduced classes, \(q\le y^J\), and \(y^{(\log\log y)^4}\le z\le\exp(y^{1-\eta})\) with fixed \(\eta>0\), with \(y,q\) large. Indeed averaging its formula over the coset containing \(a\) bounds the main term by the total \(\Psi_q\) divided by the subgroup cardinality; the subgroup index is \(O_J(1)\). Bounded \(q\) can simply use the crude count by \(\Psi(z,y)\). This is an unconditional upper bound, not an equidistribution claim for arbitrary \(J\).

Choose \(3/5<a_0<1-1/A\) and \(C\) sufficiently large that \(C(a_0-3/5)>1+a_0\). Choose a fixed \(\tau<1\) with \(2\tau/5>1/A\). This time split ordinary primes by their true square period \(T=pd\), rather than by their height. The previous supporting-period estimate gives
\[
N(W)=\#\{p:\ p\text{ supports the chosen sign},\ T\le W\}
 \ll W^{3/5}/\log W.
\]
The estimate counts a larger set if it includes primes with no actual lifted square phase, which is harmless. Dyadic summation gives \(\sum_{T>Z}T^{-s}\ll_s Z^{3/5-s}\) for every fixed \(s>3/5\).

Take \(n=Mm-1\) and \(m\) smooth as before, removing \(p\le P_0\) by congruence. For \(T\le L^C\), set \(d_M=d/\gcd(d,M)\) and \(T'=pd_M\). If compatible, the residue \(a\bmod T'\) for \(m\) has
\[
  b=d_M/\gcd(d_M,a),\qquad
  g=\gcd(a,T'),\qquad q=T'/g\in\{b,pb\}.
\]
Indeed \(\gcd(d,Mm)=\gcd(d,M)\gcd(d_M,m)\) and \(p\nmid d_M M\). This exact denominator identity saves more than the inequality \(T'\ge pb\) alone. If \(g\) is not smooth there is no contact. Otherwise reduce to \(m/g\le z=2x/g\) in a reduced class modulo \(q\). We have \(q,g\le L^C\), \(z=X^{1-o(1)}\), and (19) applies with fixed \(J>C/A\) and small enough fixed \(\eta>0\). For \(q=1\) its upper bound is also trivial. The contact count is
\[
 \ll S\,g^{-a_0}/\varphi(q)
 \ll S(T')^{-a_0}q^{a_0-1}\log\log(3q)
 \ll S p^{-a_0} b^{-1}\log\log(3p).
\]
Here we used local smooth scaling at \(2x\), \(q\ge b\), \(T'\ge pb\), and \(q\le p^2\). The sum is \(o(S)\), now using
\[
 \sum_{p>Z}p^{-a_0}/b\ll_{a_0} Z^{1/2-a_0}\qquad (a_0>1/2).
\tag{21}
\]
This follows by exactly the marker-count proof of (18): for \(p\in[P,2P]\), split \(b\) at \(\sqrt P\); a dyad \(b\sim D\le\sqrt P\) contributes \(O(P^{-a_0}D/\log P)\), and larger \(b\) contributes \(O(P^{1/2-a_0}/\log P)\) using the prime upper bound. The extra factor \(\log\log(3p)\) is harmless.

For \(L^C<T\le X^\tau\), \(T'\ge T/M\), \(T'y\le X^{\tau+o(1)}<x\); thus (17) bounds the total by
\[
 \ll SL M^{a_0}\sum_{T>L^C}T^{-a_0}
 \ll S L^{1+a_0+C(3/5-a_0)+o(1)}=o(S).
\]
For \(T>X^\tau\), the recurrence term is \(O(X^{1-2\tau/5})=o(S)\); the same three endpoint counts as in §11 finish the argument. This proves the explicit \(A>5/2\) refinement, with no rank-index restriction other than that used for the optional moderate-index endpoint horizon.

In addition, for the near-full power cardinality version of §11 one can remove the power-rank hypothesis on the common-Wieferich family in a restricted rank range. Write \(Y=\log y\) with
\[
 Y/\log L\longrightarrow\infty,\qquad Y\le L^{1/2}.
\]
For either sign, given any fixed family satisfying merely \(\sum_p1/b<\infty\) and any fixed \(C_0>0\), every common-Wieferich square owner from that family with
\[
 d\le \exp(C_0Y/\log L)
\]
can be deleted while retaining \(\gg S\) actual rows with all the ordinary screens of §11. Prime heights are unrestricted for this extra rank condition.

To see this, use the uniform asymptotic for reduced classes stated by Matthiesen and Wang, [Smooth numbers are orthogonal to nilsequences](https://arxiv.org/abs/2211.16892), in the discussion of the W-trick preceding §3, from Soundararajan, Harper and de la Bretèche–Tenenbaum:
\[
\Psi(z,y;q,a)\sim
 \frac{\Psi(z,y)}{q}
 \prod_{\ell\mid q,\ \ell\ {\rm prime}}
 \frac{1-\ell^{-\alpha(z,y)}}{1-\ell^{-1}}
 \qquad ((\log z)^2<y\le z,\ 2\le q\le y^2,\ (a,q)=1,\ \log z/\log q\to\infty).
\tag{20}
\]
The product is at most one. Reduce a compatible phase as before with \(T'=d/\gcd(d,M)\), \(g=\gcd(a,T')\), \(q=T'/g\). Unless \(g\) is smooth there is no contact; otherwise \(z=2x/g\) satisfies the hypotheses of (20), with \(q=1\) handled trivially. We have \(\alpha(2x,y)=1-O(\log L/Y)\); since \(g\le d\le\exp(C_0Y/\log L)\), the factor \(g^{1-\alpha(2x,y)}\) is bounded by a constant depending only on \(C_0\). The contact count is therefore
\[
 \ll_{C_0} S g^{-\alpha(2x,y)}/q
 =O_{C_0}(S/T')\ll_{C_0} S/b.
\]
The sum over \(p>P_0\) is \(o(S)\) by the assumed anchor convergence. This argument does not require any counting estimate by rank. When \(Y/(\log L)^2\to\infty\), the additional rank horizon grows faster than every fixed power of \(\log X\).

As a separate immediate observation about the original power-family extension in §11, its two hypotheses are redundant for a weaker endpoint exponent: \(\sum_p b^{-\beta}<\infty\) by itself implies \(\sum_p d^{-\beta}<\infty\) (as \(b\le d\)), hence \(N_{\cal C}(D)=o(D^\beta)\). One can use \(\rho=\beta\) there. A sharper independent rank-counting exponent can of course improve that endpoint.


### 11.2. A squarefree large-prime part of the successor, with an internal prime gap

One can strengthen the arithmetic shape of the selected successors. Given any fixed \(K_0>0\), choose sufficiently large fixed constants \(K'>K_0\) and \(A>2K'\) (specified further below). Use \(L=\log X\), \(P_0=\lfloor\log L\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)\), \(x=X/M\), \(y'=L^{K'}\) and \(y=L^A\). There are
\[
 \gg S_r,\qquad S_r:=\Psi(x,[y',y])=X^{1-1/A+o(1)}
\]
actual distinct rows \(n\in[X,2X]\), simultaneously for both signs, with all the ordinary screens of §11 using \(S_r\) in place of \(S\), and with
\[
 n+1=M m,\qquad m\ \text{squarefree},\qquad
 p\mid m\Longrightarrow y'\le p\le y.
\tag{22}
\]
For any prescribed fixed common-Wieferich family with \(\sum 1/\varphi(b)<\infty\), its contacts with \(d\le L^C\) can also be deleted for any prescribed fixed \(C>0\), by increasing \(K',A\) as needed. There is no rank-power-count hypothesis in this last, polylogarithmic rank screen.

In particular, every remaining actual square owner, without a height restriction, must have
\[
 e=d/b=\gcd(d,n+1)=e_0 e_1,\quad e_0\mid M,\quad e_1\mid m,
\]
where \(e_1\) is squarefree and all its prime factors lie in \([L^{K'},L^A]\). This excludes **every** prime factor of \(e\) in the gap \((P_0,L^{K'})\), and fixes an upper bound \(v_\ell(e)\le v_\ell(M)\) for every small prime \(\ell\le P_0\). It is a restriction on the anchor-order drop, not a full square-owner exclusion.

**Proof.** Here \(\Psi(x,[y',y])\) counts integers whose prime factors all lie in \([y',y]\). We use Matthiesen–Wang, [Smooth numbers are orthogonal to nilsequences](https://arxiv.org/abs/2211.16892), Lemmas 3.3, 3.4(i), Theorem 5.1 and Lemma 5.7. Fix \(a_0=9/10\), choose \(C\ge12\) large enough that \(C(a_0-3/5)>1+a_0\) and that it exceeds any requested common-Wieferich rank exponent. Increase \(K'>\max(C+1,K_0)\); increase \(A\) so the quoted results hold with their constants \(K''>C\) (e.g. \(K''=C+1\)), an upper exponent for \(y'\) slightly above \(K'\), and a lower exponent for \(y\) slightly below \(A\). This harmless slack accommodates \(x=X/M\) instead of \(X\). In particular choose \(A>2K'\), \(\alpha(x,y)\ge a_0\) and \(A>10\).

Lemma 3.3 gives
\[
S_r=(1+o(1))\Psi(x,y)\prod_{\ell<y',\ \ell\ {\rm prime}}
             (1-\ell^{-\alpha(x,y)}).
\]
The product has logarithm of absolute value at most \(L^{K'/A+o(1)}=o(L)\), by \(\alpha(x,y)=1-1/A+o(1)\) and the elementary sum over integers \(\ell<y'\). This proves the stated \(S_r\) exponent. Moreover \(\Psi(2x,[y',y])=(2^{\alpha(x,y)}+o(1))S_r\): the ordinary saddle-point count has this doubling ratio, and the displayed Euler product changes by \(1+o(1)\) under doubling. For the latter, the derivative of \(\alpha\) with respect to \(\log x\) is
\[
 -\left(\sum_{\ell\le y}\frac{\ell^\alpha(\log\ell)^2}{(\ell^\alpha-1)^2}\right)^{-1},
\]
whose absolute value is \(O(1/\log x)\) by the saddle equation; the logarithmic derivative of the small-prime product is at most \(L^{K'/A+o(1)}=o(L)\). Thus the candidates \(n=Mm-1\) with \(m\in[x,2x]\) have number \(\gg S_r\), up to harmless endpoints. The small prime congruence screen is unchanged.

For ordinary \(T=pd\le L^C\), the compressed modulus \(T'=T/\gcd(T,M)\) is \(<y'\). Thus \(m\) is automatically coprime to \(T'\), and a nonreduced contact residue is impossible. For a reduced residue Theorem 5.1, applied at \(2x\), gives a count \(\ll S_r/\varphi(T')\). Since \(T'\ge pb\) and \(T'\le p^2\), summing this over \(p>P_0\) is \(o(S_r)\) using (18). Precisely the same argument for a common-Wieferich family in the stated small-rank range bounds the contribution by \(O(S_r\sum_{p>P_0}1/\varphi(b))=o(S_r)\), since \(b\mid T'\).

For intermediate true periods \(L^C<T\le X^{2/3}\), Lemma 5.7 bounds the count in the compatible progression by \(O(S_r L(T')^{-\alpha})\): its length is \(O(x/T')\), and \(T'\le X^{2/3}\). The same middle-period estimate as in §11.1 gives \(o(S_r)\). For \(T>X^{2/3}\), the recurrence contribution is \(O(X^{1-4/15})=o(S_r)\); the three endpoint counts of §11 have not changed, so are \(o(S_r)\) up to the stated horizons. Both signs are treated by a union bound.

Finally, delete the nonsquarefree values of \(m\). For any prime \(\ell\in[y',y]\) with \(\ell^2\mid m\), the cofactor \(m/\ell^2\) still lies in the same smooth alphabet. Lemma 3.4(i) at \(2x\) applies since \(\ell^2\le y^2\ll x/y\); it bounds this count by \(O(S_r\ell^{-2a_0})\). The total over \(\ell\ge y'\) is \(o(S_r)\), as \(2a_0>1\). This proves (22), and the exact order-drop assertion follows from \(b=d/\gcd(d,n+1)\).

For a fixed-screen variant, instead choose \(P_0\) sufficiently large but fixed (and \(M\) fixed), after choosing the preceding constants and the specified anchor family. The small-period tail sums are then smaller than an arbitrarily prescribed fixed fraction of \(S_r\), with constants independent of the fixed \(M\) for large enough \(X\); the candidate count is \(\gg S_r\) uniformly in that choice because its doubling ratio is \(2^\alpha+o(1)\). All other deletions are still \(o(S_r)\). In this variant the possible order drop \(e=d/b\) of **every** remaining actual owner is either a divisor of the single fixed \(M\), or at least \(y'=L^{K'}\). Thus no actual owner of either sign, regardless of prime height or native depth, can have \(M<e<L^{K'}\) on these rows. With the growing screen the analogous gap is \(M=L^{1+o(1)}<e<L^{K'}\).

There is no claim that the prescribed prime gap forces the unrestricted high square-owner tail to be empty.


### 11.3. Conditional refinement under named Dedekind GRH

Assume Dedekind GRH for the two-generator Kummer fields used in the conditional period count (in particular \(\mathbb Q(\zeta_h,2^{1/h},(\mp3)^{1/h})\), both signs and all \(h\)). The [previous lifted-order count](shifted-powers-rank-two-lifted-order-cutoffs.md), final logarithmic refinement of the remaining index branch, gives \(N(U)\ll U^{9/16}/\log U\) for ordinary square periods in a dyad \(T\asymp U\), with no further residual-index restriction. The same proof as §11.1 now gives the entire ordinary-prime assertion for every fixed
\[
 A>16/7,\qquad y=L^A,\qquad S=X^{1-1/A+o(1)}.
\]
In fact replace \(3/5\) by \(9/16\) in the intermediate period sum and choose \(a_0\in(9/16,1-1/A)\), \(C(a_0-9/16)>1+a_0\). The small-period argument (21) still works since \(a_0>1/2\). Choose \(\tau<1\) with \(7\tau/16>1/A\); the raw recurrence cost above \(X^\tau\) is \(O(X^{1-7\tau/16})=o(S)\). The true ordinary period endpoint can now be \(W=o((S\log S)^{16/9})\), since its count is \(O(W^{9/16}/\log W)=o(S)\); the height and moderate-index endpoints are as before. This is a conditional refinement of the smooth-family result, not an unconditional assertion at \(A\le5/2\) or a claim of any full squarefree row.

### 11.4. Critical polylogarithmic smoothness, including the critical constant scale

The strict lower bound on the smoothness exponent in §§11.1 and 11.3 can be replaced by an endpoint theorem. In fact, write
\[
 \rho=\frac35,\qquad A=\frac1{1-\rho}=\frac52
\]
unconditionally. Under exactly the named two-generator Dedekind GRH of §11.3, one can instead take \(\rho=9/16,\ A=16/7\). In either case take any fixed constant
\[
 \boxed{\quad C>(eA)^{-A},\qquad y=C(\log X)^A.\quad} \tag{23}
\]
Here \(e=\exp(1)\). Put \(L=\log X\), \(u=L/\log y\), \(B=1+\log A+\log C/A>0\), \(P_0=\lfloor(\log L)/32\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)\), \(x=X/M\), and \(S=\Psi(x,y)\). There are \(\gg S\) actual distinct \(n=Mm-1\in[X,2X]\) such that \(P^+(n+1)\le y\), the small squares at \(p\le P_0\) are screened, and both signs have no ordinary square owner in any of the ranges
\[
 p\le o(S\log S),\qquad pd\le o((S\log S)^{1/\rho}),\qquad
 pd\le o((S\log S)^2)\quad
  \text{on the moderate-index menu of §11}.
\tag{24}
\]
As usual, each little-oh bound means any prescribed positive horizon with that growth rate. In particular the complete ordinary period horizon exceeds \(X\) by a factor growing as a positive stretched exponential in \(L/\log L\). The count has the more precise form
\[
                  \log S=\rho L+B u+o(u).
\tag{25}
\]
The unconditional Ford improvement from §6 also applies to (24), multiplying its period horizon by \((\log S)^\kappa(\log\log S)^{3/2-\kappa}\), with \(\kappa\) as there. Every remaining owner at every height and native depth still has \(P^+(d/b)\le y\). There is no assertion about the unrestricted singleton tail. The constant bound (23) is sufficient for this proof, not claimed optimal among all possible methods.

The new input is an elementary divisor-multiplicity count **inside typical actual smooth integers**, rather than an arbitrary-modulus equidistribution claim. It allows us to pass through the critical range even when the saddle point lies slightly *below* \(\rho\).

**Saddle estimates and typical prime factors.** Let \(\alpha=\alpha(x,y)\) be the Hildebrand–Tenenbaum saddle point. The same HT formula and local scaling quoted in §11 will be used. Uniformly for \(z\) with \(\log z=aL\), where \(a\) belongs to any fixed compact subinterval of \((0,1]\), the prime number theorem, the saddle equation and the HT prefactor give
\[
\begin{aligned}
 \alpha(z,y)&=\rho+\frac{B-1-\log a+o(1)}{\log y},\\
 \log\Psi(z,y)&=\rho aL+a(B-\log a)u+o(u).
\end{aligned} \tag{26}
\]
Indeed \(\alpha(z,y)\to\rho>1/2\) by the usual saddle estimate; uniformly in such a compact neighborhood of \(\rho\), the saddle prime sum is asymptotic to \(y^{1-\alpha}/(1-\alpha)\) by the prime number theorem and partial summation (the correction from \((p^\alpha-1)^{-1}-p^{-\alpha}\) is bounded). As \(y^{1-\rho}=C^{1/A}L\), solving the saddle equation gives \((\alpha-\rho)\log y=\log(A C^{1/A})-\log a+o(1)\). Similarly
\(\log\zeta(\alpha,y)\sim \sum_{\ell\le y}\ell^{-\alpha}\sim aL/\log y=a u\); the higher prime powers contribute a bounded error. The HT logarithmic prefactor is \(O(\log L)\). This proves (26) and (25), since \(\log M=O(\log L)\). We also have \(\Psi(2x,y)=(2^\rho+o(1))S\) by local saddle differentiation as in §11, and \(\Psi(2x/h,y)\ll S h^{-\alpha}\) for \(h\ge1\) by local smooth scaling (apply it at \(x\) with divisor \(h/2\) for \(h\ge2\); the bounded smaller values follow from doubling).

Here are two simultaneous typicality conditions for the candidates \(m\). Set \(z_0\) to be the smallest power of two at least \(L^{A/4}\), and put \(R=\lfloor L^{1/8}\rfloor\). In every full dyadic interval \([z,2z)\subseteq[z_0,y]\), \(z\) a power of two, require at least \(R\) distinct prime factors of \(m\). Independently, for any fixed sufficiently small \(\varepsilon>0\), require at least \((1-\varepsilon)u\) distinct prime factors of \(m\) in \([y^{1-\varepsilon},y]\).

These conditions delete only \(o(S)\) smooth integers in \([x,2x]\). To see this, on all \(y\)-smooth integers put the probability measure with weights \(m^{-\alpha}/\zeta(\alpha,y)\). Its prime valuations are independent geometric variables, and the probabilities of a prime being present are \(\ell^{-\alpha}\). For each specified dyadic bin their sum is \(\gg z^{1-\alpha}/\log z\), uniformly at the least bin at least \(L^{1/4+o(1)}/O(\log L)\). The high-prime interval has sum \((1+o(1))u\), by the same prime-sum asymptotics as (26); the omitted part below \(y^{1-\varepsilon}\) is \(o(u)\). Elementary exponential Markov bounds for independent Bernoulli variables (the usual Chernoff lower-tail bound) give probabilities \(\exp(-L^{1/4+o(1)})\) and \(\exp(-c_\varepsilon u)\) respectively. The number of bins is \(O(\log L)\). Converting the total exceptional probability to an upper count for \(m\le2x\) multiplies by \((2x)^\alpha\zeta(\alpha,y)\), which is only \(O(\sqrt{L\log y})S\) by HT. Hence the exceptional count is \(o(S)\). We may fix all constants in the subsequent proof and then use both conditions. In particular their intersection has cardinality \((2^\rho-1+o(1))S\) on the dyad.

**Small square periods.** Select the preceding typical candidates. The congruence \(n\equiv-1\bmod M\) screens \(p\le P_0\), since the numerators of \(2^{-1}\pm3\) are 7 and \(-5\). For ordinary supporting \(p>P_0\) put \(T=pd,\ T'=T/\gcd(T,M)\). A possible actual square phase gives at most one compatible residue \(a\bmod T'\) for \(m\); write \(g=\gcd(a,T')\) and \(q=T'/g\). As in §11.1, \(q\in\{b,pb\}\), \(T'\ge pb\). If \(g\) is not smooth there is no compatible smooth candidate. Otherwise \(m/g\) is in one reduced class mod \(q\).

For \(T\le y^2\), Soundararajan's fixed-\(J\) estimate (19) with \(J=2\) applies to \(m/g\le2x/g\), because \(A>2\) and \(g\le y^2=X^{o(1)}\); the \(q=1\) case is trivial. Fix \(1/2<a_0<\rho\). By (19) and local scaling as in §11.1, each count is
\[
 O\!\left(Sg^{-a_0}/\varphi(q)\right)
 =O\!\left(S p^{-a_0} b^{-1}\log\log(3p)\right).
\]
The tail sum tends to zero by (21) since \(P_0\to\infty\). Thus these small periods cost \(o(S)\), uniformly without any growing-modulus version of Soundararajan.

For the rest of the proof \(T>y^2\); then \(p>y\). Since \(m\) is smooth, \(g\) is prime to \(p\); consequently \(q\ge p\ge\sqrt T\), and \(g\le\sqrt T\). The assumed (or unconditional) supporting-period count is
\[
       N(U)=\#\{p\text{ supporting the sign}: T\le U\}
                       \ll U^\rho/\log U.
\tag{27}
\]
For \(T\le x\), all relevant \(m/g\) are at least \(q=T'/g\). A central counting observation is this: if every compatible typical \(m\) supplies at least \(D\) distinct divisors \(v\mid m/g\) in \([q,Hq]\), with \(H\ge1\), the number of these \(m\) in the compatible progression is at most
\[
    O\!\left(\frac{(H+1)\Psi(2x/T',y)}{D}\right).
\tag{28}
\]
Indeed write \(m/g=v w\). Then \(w\le2x/T'\) is smooth and invertible mod \(q\), and \(v\) is in the reduced residue class \((a/g)w^{-1}\bmod q\). Each \(w\) allows \(O(H+1)\) choices of \(v\), and each \(m\) is counted at least \(D\) times. This is a divisor count, not an approximation to the true square phase.

**First intermediate range.** Choose fixed \(h_0>|\!B-1\!|/A+1\), so \((\rho-\alpha)_+\le h_0/\log L\) for large \(X\). Put \(T_0=\exp(c_0(\log L)^2)\) for a fixed \(0<c_0<1/(128h_0)\). For \(y^2<T\le T_0\) (and \(T\le x\)), use the dyadic-bin condition. Dividing by \(g\) removes at most \(O(\log L)\) distinct primes from each such bin, since \(g\le T_0\) and all its counted primes are \(\ge z_0\). To find many divisors near \(q\), first multiply distinct primes in \([z_0,2z_0)\) until the remaining target \(r=q/\text{(product)}\) first becomes at most \(y/4\). This takes \(O(\log L)\) primes; since initially \(q>y\) and each multiplier is \(<2z_0\), the last \(r\) is larger than \(y/(8z_0)>2z_0\). Take the next dyadic boundary \(z\in[r,2r)\); its whole bin \([z,2z)\) lies below \(y\). At least \(R-O(\log L)\) prime factors in that bin of \(m/g\) remain unused. Multiplying the first product by any one of these primes gives distinct divisors \(q\le v\le4q\). Thus (28) holds with \(D\gg R,\ H=4\).

Local scaling bounds the small-range compatible count by \(O(S R^{-1} (T')^{-\alpha})\). Since \(M=L^{1/32+o(1)}\) and \(T'\ge T/M\), summing by dyads with (27) costs
\[
 O\!\left(S R^{-1} M^\alpha T_0^{(\rho-\alpha)_+}
                         (1+\log\log T_0)\right)=o(S).
\]
For example \(M^\alpha\le L^{1/16}\), \(T_0^{(\rho-\alpha)_+}\le L^{1/128}\), and \(R=L^{1/8+o(1)}\). This harmless polynomial saving is why the endpoint proof needs a distinct divisor reservoir.

**Entropy divisors for all larger central periods.** Write \(t=\log T/L,\ s=\log g/L\); we have \(0\le s\le t/2\), and \(\log q=(t-s)L+O(\log L)\). Fix small positive constants \(\delta,\delta_2\) as chosen below. For \(t\le1-\delta_2\), \(m/g\) still has at least
\[
                  (1-s-3\varepsilon)u
\]
distinct prime factors in \([y^{1-\varepsilon},y]\), provided \(\varepsilon<1/10\). Indeed \(m\) had \((1-\varepsilon)u\) such prime factors and at most \(\log g/((1-\varepsilon)\log y)=s u/(1-\varepsilon)\) can be fully removed. Let \(k=\lfloor\log q/\log y\rfloor=(t-s)u+O(1)\); the last error is uniform because \(\log M=O(\log L)\). Choose every \(k\)-element subset of the retained large-prime factors. Its product is at most \(q\). Extend each by additional unused large-prime factors until the product is at least \(q\), of size at most \(yq\). This succeeds for all subsets if \(\varepsilon<\delta_2/10\), because the total log product of all the retained factors is at least \((1-s-3\varepsilon)(1-\varepsilon)L\), above \(\log q\). At most \(2\varepsilon k+O(1)\) new factors are needed: the initial product has logarithm at least \(k(1-\varepsilon)\log y\), and each additional factor supplies at least \((1-\varepsilon)\log y\). For a fixed final divisor \(v\), different initial subsets must be different \(k\)-subsets of its at most \(k+2\varepsilon k+O(1)\) prime factors. Thus there are at least
\[
 D\ \ge\
 \frac{\binom{\lfloor(1-s-3\varepsilon)u\rfloor}{k}}
      {\binom{k+\lceil2\varepsilon k+O(1)\rceil}{k}}
\tag{29}
\]
distinct divisors of the required size. Equation (28) now applies with \(H=y\).

First consider \(T>T_0\) but \(t<\delta\), for a sufficiently small fixed \(\delta>0\). Here \(k\gg\log L\), the top of the numerator binomial in (29) is at least \(u/2\), and the denominator is at most \(4^k\). Thus \(D\ge(u/(8k))^k\), using \(\binom Nk\ge(N/k)^k\). Since \(k\le2\delta u\) and \(k\ge\log T/(3A\log L)\) for sufficiently large \(X\), choose the fixed \(\delta\) so small that
\[
 \log(1/(16\delta))>3A\bigl(h_0+(A+4)/c_0\bigr).
\]
Then \(D\ge \exp((h_0+(A+4)/c_0)\log T/\log L)\). By (28) and local scaling, summing over any single dyadic \(T\)-band in this range costs
\[
 \ll S y M^\alpha
   \exp\!\left(-\frac{A+4}{c_0}\frac{\log T}{\log L}\right)
 \ll S L^{-3+o(1)},
\]
where (27) and \((\rho-\alpha)_+\le h_0/\log L\) have been used; within a band use its lower endpoint, changing bounds by constants at most. There are \(O(L)\) bands, so this is \(o(S)\). The very small fixed \(\delta\) is harmless, since \(X\to\infty\).

For the central interval \(\delta\le t\le1-\delta_2\), define \(H_2(v)=-v\log v-(1-v)\log(1-v)\). Stirling's formula in (29) gives, uniformly in \(s\le t/2\),
\[
 \log D\ge u\left((1-s)H_2\!\left(\frac{t-s}{1-s}\right)
       -O_{\delta,\delta_2}(\varepsilon|\log\varepsilon|)-o(1)\right).
\tag{30}
\]
Both arguments of the numerator entropy stay in a compact subinterval of \((0,1)\), since \(t-s\ge\delta/2\) and \(1-t\ge\delta_2\); the denominator binomial has logarithm \(O(\varepsilon|\log\varepsilon|u)+o(u)\). On the other hand (26) yields
\[
 \log\!\left(T^\rho\Psi(2x/T',y)/S\right)
             =u\big(-Bt-(1-t)\log(1-t)+o(1)\big)
\]
uniformly on this central interval. The entropy compensates the entire second term:
\[
\begin{aligned}
 &-Bt-(1-t)\log(1-t)
      -(1-s)H_2((t-s)/(1-s))\\
 &\hspace{12mm}
   =-Bt+(t-s)\log(t-s)-(1-s)\log(1-s)
     \le -Bt .
\end{aligned}
\tag{31}
\]
Indeed the difference after \(-Bt\) increases as \(s\) increases to \(t/2\), because its derivative is \(\log((1-s)/(t-s))\). At \(s=t/2\), the remaining expression is \(v\log v-(1-v)\log(1-v)\le0\) for \(v=t/2\le1/2\) (for instance by concavity on \(0<v<1/2\) of the negative of this expression, with zero boundary values). Choose \(\varepsilon>0\) sufficiently small that the error in (30) is less than \(B\delta/4\). By (28), (30)–(31), and \(\log(y+1)=o(u)\), each compatible count is \(O(S T^{-\rho}\exp(-B\delta u/2))\). Equation (27) and dyadic summation give \(o(S)\) in total.

**Large-period end of the middle range.** We specify \(\delta_2\) independently of \(\delta,\varepsilon\). Fix \(h>0\) so large that \(e^{B-1-h}<B/8\), and choose \(0<\delta_2<\min(1/4,B/(8h))\). For \(t\ge1-\delta_2\), \(T\le x\), we may discard both typicality conditions in bounding a compatible progression: every \(m/g\ge q\) has some divisor \(v\in[q,yq]\), by successively multiplying its prime factors. Thus (28) holds with \(D=1,\ H=y\).

Let \(\sigma=\rho+h/\log y\). By elementary Rankin counting \(\Psi(z,y)\le z^\sigma\zeta(\sigma,y)\) for all \(z\ge1\), and the prime-sum estimate used in (26) gives \(\log\zeta(\sigma,y)=(e^{B-1-h}+o(1))u\). Here \(z=2x/T'\le2X/T\), so \(T^\rho z^\rho\le(2X)^\rho\) and \(\log z\le\delta_2 L+O(1)\). It follows that \(T^\rho\Psi(z,y)\le X^\rho\exp((B/4+o(1))u)\). By (25) the resulting (28) bound is \(O(S T^{-\rho}\exp(-Bu/2))\), even after the factor \(y+1\). Thus (27) again gives \(o(S)\). The parameter choices can be made in order \(h_0,c_0,h,\delta_2,\delta,\varepsilon\); the typicality argument works for the final fixed \(\varepsilon\).

Finally, for \(T>x=X/M\), each ordinary phase can hit at most \(O(1+X/T)\) rows regardless of the smooth restriction. The sum of \(X/T\) terms over all such supporting primes is \(O(X x^{\rho-1})=O(X^\rho L^{O(1)})=o(S)\) by (25). The remaining endpoint terms up to the prescribed horizons in (24) number \(o(S)\) by the ordinary prime count, (27), and the previous moderate-index endpoint count. The optional Ford improvement follows from the stronger unconditional bound (3) of the rank-two lifted-order note. Combining all deletions for both signs gives \((2^\rho-1-o(1))S\) surviving candidate rows, up to the harmless fixed dyad endpoints. This proves (23)–(25). No common-Wieferich exclusion is assumed in the proof and no large unrestricted ordinary owner is claimed impossible.

A squarefree \(m\) may simultaneously be required, even at the critical constant (23). More generally fix any finite set \(E\) of primes which should not divide \(m\). By Möbius inversion, local smooth scaling and \(\alpha\to\rho>1/2\), the number of \(y\)-smooth squarefree \(m\) coprime to \(\prod_{\ell\in E}\ell\) in the dyad is
\[
 (2^\rho-1+o(1)) S\,
 \prod_{\ell\in E}(1-\ell^{-\rho})
 \prod_{\ell\notin E}(1-\ell^{-2\rho}).
\]
To justify the limit, impose the finite prime exclusions by finite inclusion-exclusion, expand squarefreeness by \(\sum_{d^2\mid m}\mu(d)\) with \((d,\prod_{\ell\in E}\ell)=1\), and use the uniform bound \(O_E(S d^{-2a_0})\) for the tail with \(a_0\in(1/2,\rho)\). For each fixed divisor, the saddle differentiation gives the fixed-factor ratio \(\Psi(x/h,y)/S\to h^{-\rho}\), and the doubled count has the analogous factor \(2^\rho\). Dominated convergence proves the product. Since this is a fixed positive multiple of \(S\), every \(o(S)\) deletion above is still negligible. On such rows the exact order drop \(d/b=\gcd(d,n+1)\) has squarefree part outside \(M\), and every prime not dividing \(M\) occurs in it to exponent at most one, irrespective of the square-owner's height.

#### The exact critical constant and a smaller second-order window

The constant endpoint \(C=(eA)^{-A}\) itself can also be reached, and one may make the following slightly smaller choice:
\[
 \boxed{\displaystyle y=(eA)^{-A}L^A
           \exp\!\left(-\frac{\eta}{(\log L)^2}\right),
                \qquad \eta<A/2\ \hbox{any fixed real number}.}       \tag{32}
\]
Here \(A,\rho,P_0,M,x,S\) are as above. With \(Y=\log y\), all the conclusions (24), including the growing small-prime screen and squarefree \(m\) option, still hold. The count satisfies
\[
 \log S=\rho L+\left(A^2/2-\eta A+o(1)\right)\frac{L}{Y^3}.
\tag{33}
\]
In particular, for \(\eta=0\), the exact critical constant has a positive surplus, of the smaller order \(L/(\log L)^3\), rather than \(L/\log L\). The threshold on \(\eta\) is sufficient for this argument, and no optimality claim is made.

**Saddle expansion.** Write \(\lambda=1-\alpha,\ \lambda_0=1-\rho=1/A,\ w=(\lambda-\lambda_0)Y\). With \(y\) as in (32), partial summation and the classical prime number theorem with its zero-free-region error give, uniformly for \(\alpha\) in a sufficiently small fixed neighborhood of \(\rho>1/2\),
\[
 \sum_{\ell\le y}\frac{\log\ell}{\ell^\alpha-1}
       =\frac{y^\lambda}{\lambda}(1+o(Y^{-K}))
\]
for every fixed \(K\). The higher prime-power correction is \(O(1)\); the small-\(\ell\) range \(\ell\le\sqrt y\) is exponentially smaller than the main term, and on the remaining range the PNT error is smaller than any fixed inverse power of \(Y\). The saddle equation for \(x=X/M\) thus gives
\[
 w=1+\frac{\eta}{A(\log L)^2}
              +\log(1+A w/Y)+o(Y^{-3}).
\]
Here \(\log x=L-O(\log L)\) changes the equation by a negligible error. We know \(\lambda\to1/A\), so first the displayed equation gives \(w=1+o(1)\); expanding it and using \(\log L=Y/A+O(1)\) gives
\[
                  w=1+\frac A Y+
                       \frac{A^2/2+\eta A}{Y^2}+o(Y^{-2}).
\]
For the Euler product, partial summation with the same PNT input and repeated integration by parts yield
\[
\begin{aligned}
 \log\zeta(\alpha,y)
 &= \frac{y^\lambda}{\lambda Y}
       \left(1+\frac{1}{\lambda Y}
                   +\frac{2}{(\lambda Y)^2}+O(Y^{-3})\right)+O(1)\\
 &= \frac L Y\left(1+\frac A Y+\frac{A^2}{Y^2}
                                             +o(Y^{-2})\right).
\end{aligned}
\]
For clarity the first expansion is the standard integration-by-parts expansion of \(\int_2^y v^{-\alpha}/\log v\,dv\); the sum of all prime powers of order at least two is bounded uniformly. The saddle contribution \(\alpha\log x\) equals \(\rho L-wL/Y+O(\log L)\), and the HT prefactor again contributes \(O(\log L)\). Subtracting the two expansions proves (33).

Set \(K_\eta=A^2/2-\eta A>0\). The preceding proof of (24) needs adjustment only near \(t=1\), since there is no longer a fixed positive \(B\). We give the details, including how the interval estimates remain uniform. Continue to write \(u=L/Y\), and strengthen the typical large-prime requirement to at least \((1-\varepsilon_X)u\) distinct primes in \([y^{1-\varepsilon_X},y]\), for example with \(\varepsilon_X=10(\log Y)/Y\). The omitted prime-sum contribution below \(y^{1-\varepsilon_X}\) is \(O(Y^{-10\lambda+o(1)}u)=o(u/Y)\); the total prime-presence mean is \(u(1+O(1/Y))\). Thus the Bernoulli lower-tail probability is now at most \(\exp(-c\varepsilon_X^2 u)\), still \(o((L\log y)^{-1/2})\). This proves the stronger typicality condition with \(o(S)\) exceptional integers by the same tilted-measure argument. The dyadic-bin condition is unchanged.

For the small period range \(T\le y^2\), the dyadic-reservoir range \(y^2<T\le T_0\), and the entropy range \(T>T_0,\ t<\delta\), all the estimates above still apply, since \(\alpha=\rho-1/Y+O(Y^{-2})\). In particular one may use any \(h_0>1/A+1\), the same choices of \(c_0\) and sufficiently small fixed \(\delta\), and the now stronger large-prime typicality condition in place of any fixed small \(\varepsilon\). In the fixed central interval \(\delta\le t\le1-\delta_2\), formula (26) holds with \(B=o(1)\) for the moving \(y\), and (30) has an \(o(u)\) error. In (31) the expression after \(-Bt\) is strictly negative uniformly for \(\delta\le t\le1-\delta_2\): its maximum over \(s\le t/2\) is \((t/2)\log(t/2)-(1-t/2)\log(1-t/2)<0\). It follows that this central range also costs \(o(S)\), with no assumption of a positive fixed \(B\).

For the remaining near-end intervals, choose a sufficiently small fixed \(c_2>0\) with \((1-\rho)c_2<K_\eta/2\) and put \(a_{\min}=c_2/Y^3\). For \(T\ge X\exp(-a_{\min} L)\), the raw recurrence terms sum to
\[
 O\!\left(X^\rho\exp((1-\rho)a_{\min}L)\right)=o(S)
\]
by (33). The raw endpoint count is still as in (24). It remains to consider \(t=1-a\) with
\[
                          a_{\min}\le a\le\delta_2,
\tag{34}
\]
where \(\delta_2>0\) is a sufficiently small fixed constant. Such \(T\) are below \(x\) for large \(X\). Recall \(s\le t/2\). Even after division by \(g\), every typical \(m/g\) has at least \((1/2-3\varepsilon_X)u\) distinct prime factors in \([y^{1-\varepsilon_X},y]\). We count small **complementary divisors** \(w\), rather than selecting a near-full subset to form \(v\). Write \(r=m/T'\); then \(\log r=aL+O(\log L)\). Set \(j=\lfloor\log r/\log y\rfloor=a u+O(1)\), which tends to infinity uniformly in (34). Each \(j\)-element subset of the retained high prime factors has product at most \(r\). Extend it if necessary by unused retained high primes until its product is at least \(r/y\); the resulting \(w\in[r/y,r]\), since each new multiplier is at most \(y\). At most \(2\varepsilon_X j+O(1)\) added factors are needed. There are enough available primes because \(\delta_2\) is small and the retained count is at least \((1/2-o(1))u\). Its complementary divisor \(v=m/(gw)\) then lies in \([q,yq]\).

As in (29), a fixed final \(w\) can arise from at most \(\binom{j+\lceil2\varepsilon_X j+O(1)\rceil}{j}\) initial subsets. Thus the number \(D\) of distinct choices of \(w\), equivalently of \(v\), is at least the corresponding binomial quotient with numerator \(\binom{\lfloor(1/2-3\varepsilon_X)u\rfloor}{j}\). Uniformly for \(j/u\le\delta_2+o(1)\), Stirling's formula gives
\[
 \log\binom Nj=j\big(\log(N/j)+1+O(j/N)\big)+O(\log N).
\]
The denominator contributes \(o(j)\), and \(j\gg L/Y^4\) by (34), so all the \(O(\log L)\) errors are negligible even after multiplying the \(O(1)\) error in \(j=a u+O(1)\) by \(\log(1/a)\). Choose \(\delta_2\) sufficiently small that the loss \(O(j/N)\) is less than \((1-\log2)/4\). As \(N=(1/2-o(1))u\), we obtain uniformly
\[
       \log D\ \ge\ a u\left(\log(1/a)+\frac{1-\log2}{2}\right).
\tag{35}
\]
This complement argument is what avoids the fixed-proportion entropy error when \(a\) tends to zero.

For the upper count in (28), set \(z=2x/T'\) with \(\log z=aL+O(\log L)\). The same saddle equation as above, now with right-hand side \(\log z\), implies
\[
        \alpha(z,y)=\rho-\frac{1+\log a+o(1)}{Y},
                  \qquad \log\zeta(\alpha(z,y),y)=(1+o(1))a u,
\]
uniformly for (34). Indeed \(|\log a|=O(\log Y)\), the usual saddle estimate first gives \(1-\alpha(z,y)=1/A+O(\log Y/Y)\), and the PNT partial summation formula then solves for the correction as indicated. Here \(z\) grows much faster than \(y\) uniformly and the higher prime-power and HT logarithmic errors are \(o(a u)\). Rankin or HT therefore yields
\[
          T^\rho\Psi(z,y)
                  \le X^\rho \exp\!\big(a u(-\log a+o(1))\big)
\tag{36}
\]
uniformly in (34); fixed \(O(\log L)\) logarithmic factors are absorbed into the \(o(a u)\). Equations (28), (35), and (36) imply a compatible count at most
\[
 O\!\left(X^\rho T^{-\rho}
                  \exp\!\left[-\tfrac14(1-\log2)a u\right]\right).
\]
The polynomial factor \(y+1\) has been absorbed since \(a u\gg L/Y^4\). Summing (27) over these dyads costs \(o(X^\rho)\), hence \(o(S)\). This completes the proof of (32)–(33) with the same endpoint horizons. The squarefree-\(m\) and finite prime-exclusion conclusion uses only the limit \(\alpha\to\rho>1/2\) and total deletion \(o(S)\), so remains unchanged.

The [rough critical successor extension](shifted-rough-critical-successor-screens.md) imposes any internal prime gap up to a cutoff \((\log X)^\nu\), \(0<\nu<A/2\), and squarefree large-prime successor parts at the exact critical window (32), with the same ordinary horizons and additional summable-anchor screens.
