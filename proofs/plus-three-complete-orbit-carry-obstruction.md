# The complete tame orbit and the missing lift for fixed +3

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). The exact identities isolate the actual lift problem. The analytic conditions below are sufficient tests only; none is proved for unrestricted primes.*

Let \(p>3\) be ordinary, \(d=\operatorname{ord}_p(2)\), \(I=(p-1)/d\), \(s=-3\), and suppose \(s\in\langle2\bmod p\rangle\). Let \(0\le\lambda<d\) be the tame discrete log of \(s\), and \(0\le\alpha<p\) the residue \(q_p(3)/q_p(2)\), where \(q_p\) is the Fermat quotient. A true ordinary witness \(p^2\mid2^n+3\) requires \(n\equiv\lambda\bmod d\) and \(n\equiv\alpha\bmod p\). In particular at \(I\le J\) and \(p>2JX\), an actual hit with \(1\le n\le X\) needs the **integer equality** \(\lambda=\alpha=n\).

## The actual orbit polynomial retains the lift

Over \(\mathbb Z/p^2\) one has
\[
 \prod_{j=0}^{d-1}(x-2^j)
    \equiv x^d-1-(2^d-1) B_d(x),\qquad
 B_d(x)=\frac{d-1}{2}+\sum_{k=1}^{d-1}\frac{x^{d-k}}{2^k-1}\pmod p .
\]
The interior coefficients follow from the finite \(q\)-binomial theorem at \(q=2\), isolating the factor \(2^d-1\); use \((2^{d-i}-1)/(2^i-1)\equiv-2^{-i}\bmod p\) on the other factors. For the constant coefficient expand \(2^{d(d-1)/2}(-1)^d\) at \(2^d=1\); for even \(d\), \(2^{d/2}\equiv-1-(2^d-1)/2\bmod p^2\). For \(x=2^\lambda\bmod p\), \(0\le\lambda<d\), evaluate the product at \(2^\lambda\) and divide by \(2^d-1\) to get \(B_d(x)=\lambda\bmod p\). The polynomial representation of finite-field logs is classical; see [Mullen and White](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4735.pdf).

Put \(Q=(2^d-1)/p\bmod p\). For any unit \(x\) with tame log \(\lambda(x)\) in this orbit, write its lifted log modulo \(pd\) as \(\lambda(x)+d b(x)\). Thus the complete product divided by \(pdQ\), interpreted by first dividing by \(p\) and then inverting \(dQ\bmod p\), is \(b(x)\bmod p\). Any \(p\)-integral polynomial representing a nonzero scalar multiple of the carry after division by \(p\) on the full inverse image of the tame orbit must have degree at least \(d\): its mod-\(p\) reduction vanishes at all \(d\) tame values; below degree \(d\) all coefficients would then be divisible by \(p\), and the represented function could not change under \(x\mapsto x+pt\). The true carry does change there bijectively. At the fixed \(s=-3\), the product is squared at \(p\) exactly when \(\alpha=\lambda\); all other orbit factors are units. Thus a full-orbit product does not automatically remove the missing alignment.

## Short rational compression need not retain square depth

Suppose \(2^n\equiv s\bmod p^h\) at an actual ordinary hit, \(h\ge2\), and compress \(an=b+kp\), putting \(c=b+k\). Then
\[
             2^c s^{-a}\equiv 2^{-k(p-1)}\pmod {p^h}.
\]
For \(k\ne0\) and \(1+v_p(k)<h\), the compressed marker has valuation exactly \(1+v_p(k)\), by lifting the exponent. In particular every nonzero winding prime to \(p\) yields a **first-power** marker, with quotient \(-kq_p(2)\bmod p\). Retaining a square with \(k\ne0\) forces \(p\mid k\), so if \(|b|\le p/2\) then \(|a|\ge(p^2-p/2)/n\).

Even removing a common denominator does not recover the missing depth. For \(g\mid\gcd(a,p-1)\), set \(R=2^{c/g}s^{-a/g}\). Its exact tame order is \(e=g/\gcd(g,kI)\). Under the same nonzero winding and depth hypotheses, \(R^e-1\) has valuation \(1+v_p(k)\), because its comparison exponent is a multiple of \(d\) and its other multipliers and denominators are prime to \(p\). As all proper cyclotomic factors are units modulo \(p\), the exact tame layer \(\Phi_e(R)\) has that same valuation. This explains why simply applying a square-divisor estimate to the compressed marker cannot account for the original true square.

## Sufficient bounds strictly weaker than exact alignment

In a dyadic band \(P<p\le2P\) with \(P>2JX\), the integer equality needed by an owner implies the corner
\(\lambda/d\le 2JX/P,\ \alpha/p\le X/P\). Any power saving over a single marginal in counting this corner would be useful, even without estimating exact equality. For example a bound of \(O_J((P/\log P)(X/P)^{1+\eta}+E(P))\) for fixed \(\eta>0\) has main terms summing from \(P_0\) upwards to \(O_J((X/\log X)(X/P_0)^\eta)\); the separate errors \(E(P)\) would have to be controlled.

For integer rows there is a still softer sufficient condition near the current \(X\log X\) boundary. Suppose either normalized marginal \(\lambda/d\) or \(\alpha/p\), restricted to \(I\le J\), has no asymptotic atom at zero, in the sense that the limsup of its fraction in \([0,\delta]\) on dyadic prime bands tends to zero as \(\delta\downarrow0\). Then for every fixed \(C\) the bounded-index ordinary owners with \(p>2X,\ p\le C X\log X\) hit only \(o(X)\) rows. Indeed primes through \(\epsilon X\log X\) cost \(O(\epsilon X)\), since an ordinary \(p>2X\) has at most one hit. Above that height only \(O_{\epsilon,C}(1)\) dyads remain, and the marginal cutoff tends to zero, so these cost \(o(X)\). Take \(X\to\infty\) and then \(\epsilon\downarrow0\). A diagonal choice of \(C\) would give some arbitrarily slowly growing multiplier beyond the \(X\log X\) scale. No such marginal no-atom theorem for the actual pair of rational bases is established here.
