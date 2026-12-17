# A Kummer–Selberg cutoff for prime-order Fermat rows

*Research note, 17 December 2026. AI-assisted derivation. The analytic input is effective Chebotarev under Dedekind GRH for the displayed fields. The result only screens a bounded part of the divisor range.*

Fix a dyadic color \(a\ge1\), and sample primes \(r\in[X,2X]\). Call \(r\) bad if there is a prime \(p=2^a b r+1\) with \(1\le b\le B\) and \(\operatorname{ord}_p(2)=2^a r\). For \(B\le X^{1/8}\), the number of bad \(r\) satisfies
\[
 \#\{\text{bad }r\}\ll \frac{X(1+\log B)}{\log^2X}+o(X/\log X).
\]
The bound gives density one for the complement for every \(B=X^{o(1)}\), and leaves a positive proportion for \(B=X^\beta\) for some absolute \(\beta>0\). For a fixed finite set of colors, shrink \(\beta\) to screen them simultaneously. More generally, for \(k\) distinct colors \(1\le a\le(\log X)/(8\log 2)\), the first term is multiplied by \(k\) and the summed error is still \(o(X/\log X)\). Thus the complement is density one if \(k(1+\log B)=o(\log X)\).

## Splitting fields and the sieve

For a fixed \(b\) set \(C=2^a b\) and \(K=\mathbf Q(\zeta_C,2^{1/b})\). An exact-order provider splits completely in \(K\): it is \(1\) modulo \(C\), and \(2^{(p-1)/b}=1\bmod p\) means \(2\) is a \(b\)-th power in its residue field. The degree of \(K/\mathbf Q\) is at least \(b\varphi(C)/2\). Indeed \(F=\mathbf Q(\zeta_C)\) contains the \(b\)-th roots of unity, and if the Kummer extension over \(F\) has degree \(t\), its cyclic group fixes \((2^{1/b})^t\). The real field \(\mathbf Q(2^{1/(b/t)})\) is then contained in an abelian field, impossible for \(b/t>2\) by Eisenstein and its nonreal conjugates.

Now start with the completely split primes \(p\) in \([CX+1,2CX+1]\). They have \(p\equiv1\bmod C\). Sift \(r=(p-1)/C\) by all primes \(q\le z=X^{1/16}\) not dividing \(C\); every sought prime \(r\) survives. For squarefree \(d\) from these sieving primes, \(d\mid r\) means \(p\equiv1\bmod d\) and hence complete splitting in \(K\mathbf Q(\zeta_d)\). The fields are linearly disjoint: in the squarefree cyclotomic field the inertia groups at \(q\mid d\) generate the full Galois group, whereas \(K\) is unramified at those primes. The degree of the compositum is \([K:\mathbf Q]\varphi(d)\). Its log root discriminant is \(O(\log(Cbd))\): the field is ramified only at primes dividing \(Cd\); the normalized local discriminant exponent is at most \(1+v_q([K\mathbf Q(\zeta_d):\mathbf Q])\). Summing the local estimates gives at most \(\log(Cd)+\log[K\mathbf Q(\zeta_d):\mathbf Q]\).

The complete-splitting Chebotarev estimate (see [The Square Sieve and the Lang–Trotter Conjecture, Theorem 2.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf)) gives local main terms
\[
 X_0\,g(d),\quad X_0=\frac{\operatorname{li}(2CX+1)-\operatorname{li}(CX+1)}{[K:\mathbf Q]},\quad g(d)=1/\varphi(d),
\]
with individual \(O(\sqrt{CX}\log X)\) errors for \(d\le z^2\) in our parameter range. The hypothesis is exactly Dedekind GRH for the composita used here; see [Sutherland’s independently checked statement and proof report](https://math.mit.edu/~drew/erh/) for context on that input.

Since the sieve excludes primes dividing \(C\), all sieving primes are odd and \(g(q)<1\). The Selberg square majorant uses weights supported on squarefree \(d\le z\), coprime to \(C\), with \(\lambda_1=1\) and \(|\lambda_d|\le1\), obtaining
\[
 \#\{\text{sifted }r\}\le X_0/G(z)+O(z^2\sqrt{CX}\log X),\quad
 G(z)=\sum_{\substack{d\le z\\(d,C)=1}}\mu^2(d)\prod_{q\mid d}\frac1{q-2}.
\]
For example the minimizing weights are \(\mu(d)\prod_{q\mid d}(1-g(q))^{-1}\) times \(G_d(z/d)/G(z)\), with \(G_d\) the sum restricted further to numbers coprime to \(d\). Their bound follows by multiplying each term in \(G_d(z/d)\) by the contributions of the divisors of \(d\) in \(G(z)\). The square expansion uses only moduli \([d,e]\le z^2\).

The denominator is \(\gg \frac{\varphi(C)}{C}\log z\) uniformly here. Replace the product by \(1/d\) for a lower bound and use partial summation on \(\sqrt z\le t\le z\): the count of squarefree integers at most \(t\) coprime to \(C\) is \(t\zeta(2)^{-1}\prod_{q\mid C}q/(q+1)+O(\tau(C)\sqrt t)\) by Möbius inversion. The main density is at least \(\zeta(2)^{-1}\varphi(C)/C\), and \(C\le X^{1/4}\) makes the error uniformly smaller on this interval.

## Sum over residuals and apply to the Fermat row

The main bound at a fixed \(b\) is \(\ll (b/\varphi(b))^2X/(b\log^2X)\), using \(C/\varphi(C)\le2b/\varphi(b)\). The sum of \((b/\varphi(b))^2/b\) for \(b\le B\) is \(O(1+\log B)\): expand the multiplicative factor over squarefree divisors with prime coefficients \(O(1/q)\), and sum over their multiples; the additional Euler product converges. Over all colors at most \((\log X)/(8\log 2)\), the geometric sum of \(2^{a/2}\) is \(O(X^{1/16})\). Thus the total error is \(O(z^2 X^{1/2+1/16} B^{3/2}\log X)=o(X/\log X)\). Choosing small enough \(\beta\) or taking \(\log B=o(\log X)\) now proves the assertions against the prime number theorem.

A prime divisor of \(2^{2^{a-1}r}+1\) has order \(2^a\) or \(2^a r\). The first case is exactly the fixed Fermat seed \(2^{2^{a-1}}+1\), and its valuations are unchanged by LTE unless \(r\) divides that seed. For growing colors, discard prime exponents dividing any seed in the menu: the log product of all those seeds is \(O(X^{1/8})\), so this removes \(O(X^{1/8}/\log X)\) prime exponents in the interval. Thus after division by the seed, on the remaining selected prime rows the quotient has no prime divisor up to \(2^a r B\). For a fixed squarefree seed and large prime \(r\) the original term has no prime-square divisor through that threshold. The larger-residual tail remains unrestricted.