# Power classes and distinct primes in short shifted-factorial windows

All results here use actual shifted factorials. The primes in the matchings have valuation nonzero modulo a specified prime \(\ell\), not necessarily valuation one. They do not settle fixed-shift squarefreeness. The [earlier short-block note](factorial-short-block-squareclass-independence.md) gives the squareclass truncation method, the paired-sign matching, and the matching via smooth factorial increments at the original square-root cutoff. Here the extensions are prime valuation moduli, the distance-based constant with bounded extra loss, and the uniform bounded moving-shift result for powers. The abc and Ridout methods in the [actual valuation basis note](factorial-actual-valuation-bases.md) give different results; neither input is used here.

## 1. Fixed shifts: a valuation rank bound

Fix a prime \(\ell\), a positive integer \(k\), nonzero fixed integers \(c_1,\ldots,c_k\) distinct as integers, and \(0<\varepsilon<1\). Let \(X,H\) be integers with \(1\le H\le(1-\varepsilon)\sqrt{2\ell X/(k(\ell-1))}\), and take \(Z\ge X+H\). Put
\[
T=\#\{X<j\le X+H:P^+(j)>H\}.
\]
For all sufficiently large \(X\), among the \(kH\) pairs \((n,i)\) with \(X<n\le X+H\), all but at most
\[
T+\pi(H)+\pi(Z)-\pi(X)+O_{\boldsymbol c,\ell,\varepsilon}(1)
\tag{1}
\]
can be assigned distinct primes \(p>Z\) with \(v_p(n!+c_i)\not\equiv0\bmod\ell\).

For example, for one fixed shift, if \(H=\lfloor X^\theta\rfloor\), \(0<\theta\le1/2\), then almost every start admits such a matching of \((\rho(1/\theta)-o(1))H\) rows at \(Z=X+H\). At \(\theta=1/2\) choose any fixed \(\varepsilon<1-1/\sqrt2\); the coefficient \(\rho(2)\) is \(1-\log2\). This uses [Matomäki–Radziwiłł, Corollary 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf), as in the [ordinary prime matching note](factorial-short-interval-prime-matchings.md#two-consequences-for-a-fixed-menu); the primes in the short threshold window cost \(o(H)\) on almost all starts by double counting, without a pointwise short-interval prime number theorem.

### Simultaneous power exclusion

Set \(Q_{ni}=(n!+c_i)/|c_i|\), \(F_{ni}=n!/|c_i|\). The former is an integer whose prime divisors all exceed \(n\) once the fixed menu is cleared. We show there is no nonzero vector of exponents in \(\mathbb F_\ell\) of support size \(s\) with \(sH\le2(1-\delta)X\), for any fixed \(\delta>0\), for which both \(\prod Q_{ni}^{e_{ni}}\) and \(\prod F_{ni}^{e_{ni}}\) are \(\ell\)-th powers. If there is a relation, multiply its exponent vector by a nonzero scalar and use representatives \(e_{ni}\in\{0,\ldots,\ell-1\}\) with sum \(A\le\ell s/2\), where \(s\) is the support size. Indeed, the representatives of each nonzero entry average \(\ell/2\) over the scalars.

Both products are integer powers, so
\[
P(1)=\prod_{n,i}(1+c_i/n!)^{e_{ni}/\ell}
\]
is rational with denominator dividing \(((X+H)!)^{\lceil A/\ell\rceil}\): the denominator before taking the root is the integer \(\prod F_{ni}^{e_{ni}}\), itself an \(\ell\)-th power dividing \(((X+H)!)^A\). Define \(P(z)\) by inserting \(z\) in the linear terms of the factors, and truncate its series at \(d=\max(d_0,\lceil A/\ell\rceil)\), where \(d_0\) is a menu-dependent constant chosen below; we may increase \(d\) by one for the prescribed parity of \(d+1\). The truncation, and hence its difference from \(P(1)\), has denominator dividing
\[
D_d=\ell^d d!\,((X+H)!)^d .
\]
For a coefficient of order \(j\le d\) the product of the individual series-order factorials divides \(j!\), and the binomial numerator after clearing the corresponding power of \(\ell\) is integral. Using \(|\binom{\beta}{j}|\le1\) for \(0\le\beta<1\), the coefficient of order \(j\) is bounded in absolute value by \((\sum |c_i/n!|)^j\), summing over active labels. This sum is at most \(C/((X+1)!)\) with \(C\) fixed. The tail after multiplication by \(D_d\) thus has logarithm at most
\[
-\log((X+1)!)+dH\log(X+H)+O_{\boldsymbol c,\ell}(d\log(d+2)).
\]
Since \(dH\le sH/2+O_{\boldsymbol c,\ell}(H)\le(1-\delta/2)X\) for large \(X\), this is negative. The tail must be zero, by its denominator.

It is not zero. Let \(n_0\) be the earliest active row and \(L\) the greatest absolute value of an active shift there. Rescale by \(x_0=L/n_0!\); the normalized first-row series \(A_0(u)\) has factors with arguments \(c_i u/L\). The factors with \(|c_i|<L\) give a series \(G(u)\) with geometrically decaying coefficients and \(G(1),G(-1)>0\). There are at most two remaining factors.

If only one remaining factor is active, write it as \((1+\sigma u)^\beta\) with \(\sigma=\pm1\), \(0<\beta<1\). Its convolution with \(G\) has coefficients asymptotic to \(G(-\sigma)\binom\beta m\sigma^m\). If both remaining factors are active with unequal exponents, use \((1+\sigma u)^\beta\) for the smaller exponent and include the other factor in \(G\). Now the coefficients of \(G\) are \(O(m^{-1-\beta'})\) for the larger exponent \(\beta'>\beta\), and the same asymptotic holds with \(G(-\sigma)>0\). In both cases, for a fixed \(j\) the ratio of coefficients at \(m-j,m\) in the first factor tends to \((-\sigma)^j\). For \(j\le m/2\) the ratios are uniformly bounded, and for \(j>m/2\) absolute summability of the first factor and the bound on \(G\) give \(o(m^{-1-\beta})\). If the two exponents are equal to \(\beta\), their product is \((1-u^2)^\beta\). On even orders \(m\), the same convolution argument gives coefficients asymptotic to \(\tfrac12(G(1)+G(-1))(-1)^{m/2}\binom{\beta}{m/2}\), and we choose \(d\) so \(d+1\) is even. These estimates use \(|\binom\beta m|\asymp_\beta m^{-1-\beta}\). There are finitely many first-row patterns, so the coefficient lower bounds \(\gg_{\boldsymbol c,\ell}m^{-1-\beta}\) hold for all the indicated orders once \(m\ge d_0\).

The sum of absolute coefficients of \(A_0\) is at most \(2^k\). For the later-row factors, the absolute normalized arguments sum to \(O_{\boldsymbol c}(1/X)\), so their convolution changes a coefficient by \(O_{\boldsymbol c}(1/X)\). At \(m=d+1=O(\sqrt X)\), this is \(o(m^{-1-\beta})\) because \(\beta\le1-1/\ell\). The first omitted term is therefore of size at least a constant times \(x_0^m m^{-1-\beta}\). All subsequent terms at \(z=1\) are \(O((C' x_0)^{m+1})\) for fixed \(C'\), by the same geometric majorant; their ratio to the first omitted term tends to zero. This contradicts the zero tail.

### From rank to a matching

On any subset of \(s\) pairs, let the kernel of the joint valuation map \((v(Q_{ni}),v(F_{ni}))\bmod\ell\) have \(M\) vectors. By the support exclusion, distinct kernel vectors differ in more than \(2(1-\delta)X/H\) positions. Choose \(\delta>0\) small relative to \(\varepsilon\); the hypothesis on \(H\) makes this distance greater than \((1-1/\ell)s\) by a fixed relative margin, uniformly over all subsets. The elementary Plotkin bound gives \(M=O_{\ell,\varepsilon}(1)\): sum distances over ordered pairs of vectors, at least \(M(M-1)\) times the minimum distance, and at most \(M^2(1-1/\ell)s\), since in each coordinate the sum of the squares of the symbol counts is at least \(M^2/\ell\). Thus the joint valuation rank is at least \(s-O_{\ell,\varepsilon}(1)\) (if there is no nonzero kernel vector the same conclusion is immediate). The span of the \(F\) vectors has dimension at most \(1+\pi(H)+T+O_{\boldsymbol c}(1)\). Indeed use the common vector for \(X!\), the primes at most \(H\) as coordinate directions, one vector for each non-\(H\)-smooth increment above \(X\), and the finitely many fixed normalizing primes dividing some \(c_i\). The \(Q\) coordinates below the requested threshold have dimension at most \(\pi(Z)-\pi(X)\), since they vanish for \(p\le X\). After these vectors and coordinates are discarded, the remaining \(Q\) rank is at least \(s\) minus the bound in (1). In particular the real-prime neighborhood of the subset has at least this size. Hall's theorem with that many dummy neighbors proves (1).

## 2. Products of opposite shifts: exact squareclass matching

There is also an exact result without a Dickman deficiency. Fix an integer \(b\ge2\), an integer \(C\ge1\), and \(\varepsilon>0\). Assign each row a possibly different integer \(1\le c_n\le C\). If
\[
H\le(\sqrt{2/b}-\varepsilon)\sqrt X,
\]
the numbers \(M_n=(n!)^b-c_n^b\), \(X<n\le X+H\), are independent modulo rational \(b\)-th powers. If \(b\) is prime they can therefore be assigned distinct primes, each exceeding its row and having valuation not divisible by \(b\). For \(b=2\) this assigns to every row a distinct odd-valuation prime in one of \(n!-c_n,n!+c_n\).

Suppose a nonzero relation has exponents \(e_n\in\{0,\ldots,b-1\}\); replace the vector by its negative if necessary so \(A=\sum e_n\le b s/2\), where \(s\) is its support size. Write \(x_n=(c_n/n!)^b\). The assumption that the product of the \(M_n^{e_n}\) is a \(b\)-th power makes \(P(1)=\prod (1-x_n)^{e_n/b}\) rational with denominator dividing \(\prod (n!)^{e_n}\). Let \(d=\lfloor A/b\rfloor\). The degree-\(d\) truncation of \(P(z)=\prod (1-x_n z)^{e_n/b}\) has denominator dividing \(b^d d!((X+H)!)^{bd}\). A common denominator with \(P(1)\) therefore divides \(b^d d!((X+H)!)^A\). After clearing this denominator the tail has log magnitude at most
\[
-(b(d+1)-A)\log((X+1)!)+A H\log(X+H)+O_{b,C}(d\log(d+2)).
\]
As \(b(d+1)-A\ge1\) and \(AH\le (b/2)H^2\), it is negative for sufficiently large \(X\). The tail would vanish. But with \(n_0\) the first active row the leading omitted coefficient has magnitude \(\gg_b (d+1)^{-1-e_{n_0}/b} x_{n_0}^{d+1}\): all later arguments relative to \(x_{n_0}\) sum to \(O_{b,C}(X^{-b})\), so the same convolution estimate gives that lower bound, and higher terms are negligible. This is a contradiction.

For \(p\le n\), the valuation of \(M_n\) is either 0 or \(b v_p(c_n)\) for sufficiently large \(n\), uniformly for bounded \(c_n\). If \(b\) is prime, independence over \(\mathbb F_b\) now gives the prime matching by Hall with no dummies. When \(b=2\), no prime \(p>n\) divides both signs once \(n>2C\), since their difference is \(2c_n\).


For prime \(b\), the same proof excludes any nonzero relation of support size \(s\) whenever \(b s H/2\le(1-\delta)X\). The preceding ordered-pair distance argument therefore shows that for \(H\le(1-\varepsilon)\sqrt{2X/(b-1)}\) the kernel has bounded dimension, and all but \(O_{b,C,\varepsilon}(1)\) rows still admit the distinct-prime assignment. The smaller bound above gives zero deficiency.
