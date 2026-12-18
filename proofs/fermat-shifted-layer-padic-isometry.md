# If a Fermat color fails, inherited Wieferich primes synchronize a shifted cyclotomic layer

*AI-assisted research note. Every conclusion assumes the stated failure in one fixed color; it neither rules out that failure nor proves squarefree infinitude.*

Fix \(A=2^{2^s}\) with \(A+1\) squarefree. Suppose \(A^u+1\) is squarefree for only finitely many odd \(u\). For every sufficiently large odd prime \(r\), the failure at \(u=r\) gives a repeated prime \(p\) not dividing \(A+1\): the finite seed primes have unchanged valuation once \(r\) is outside their support. Then with \(a=-A\) we have \(\operatorname{ord}_p(a)=r\), \(p>r\), and \(h=v_p(a^r-1)\ge2\). In particular \(p\) is a true base-2 Wieferich prime of exact base-2 order \(2^{s+1}r\).

Under this hypothesis one can choose any number \(k\ge2\) of increasing prime ranks \(r_1,\ldots,r_k\) and true witnesses \(p_i\), and fix \(u_0=\prod_i r_i\), with the following properties. For final primes \(T\) sufficiently large and \(T\equiv1\bmod u_0\), define
\[
 C(T)=\Phi_{u_0T}(a)=\Phi_{2u_0T}(A).
\]
The witnesses \(p_i\) divide \(A^{u_0T}+1\) with unchanged exact valuation \(h_i\) and do not divide \(C(T)\). They do give the simultaneous identities
\[
 v_{p_i}(C(T)-1)=h_i+v_{p_i}(T-1),\qquad
 v_{p_i}\big(C(T)-C(T')\big)=h_i+v_{p_i}(T-T').
\]
Thus the **shifted** actual primitive layer stores arbitrarily many independently chosen additional depths. This is different from an extra depth in \(A^{u_0T}+1\) or a prime divisor of the unshifted cyclotomic layer.

## Choice of ranks and derivative

Inductively choose \(r_j\) above all earlier witnesses and auxiliary constants, with
\[
 r_j\equiv1\bmod r_i,\qquad r_j\equiv2\bmod p_i\qquad(i<j).
\]
These are compatible reduced classes, so Dirichlet allows \(r_j\) arbitrarily large. Each next \(p_j>r_j\), so all primes involved remain distinct. Fix an index \(i\), and abbreviate \(r=r_i\), \(p=p_i\), \(h=h_i\). Write \(w\) for the product of earlier ranks and \(v\) for the product of later ranks in \(u_0\), empty products being one. Let \(\omega\) be the Teichmüller lift of \(a\) of order \(r\) at \(p\), and set \(z=\log(a/\omega)\), of valuation \(h\) since \(r\) is prime to \(p\).

The exact cyclotomic identity \(\Phi_{u_0T}(a)=\Phi_{u_0}(a^T)/\Phi_{u_0}(a)\) yields the interpolation on \(\mathbb Z_p\)
\[
 R_p(t)=\frac{\Phi_{u_0}(\omega\exp(tz))}{\Phi_{u_0}(a)} .
\]
It agrees with \(C(T)\) at the permitted final primes because \(\omega^T=\omega\). The denominator is a \(p\)-unit by the order \(r<u_0\), coprimality of \(p,u_0\), and the simple roots of \(X^{u_0}-1\bmod p\).

Its critical logarithmic derivative at \(\omega\) is
\[
 \frac{\omega\Phi'_{u_0}(\omega)}{\Phi_{u_0}(\omega)}
   =\varphi(v)\left(\frac{r\varphi(w)}2
             -\frac{\omega\Phi'_w(\omega)}{\Phi_w(\omega)}\right).
\]
Indeed write \(\Phi_{r w v}(X)=\Phi_{wv}(X^r)/\Phi_{wv}(X)\); here \(wv>1\), and reciprocity gives \(\Phi'_{wv}(1)/\Phi_{wv}(1)=\varphi(wv)/2\). This denominator at 1 is a \(p\)-unit, since a cyclotomic value at 1 is either 1 or the corresponding prime for a prime power. For the second term use \(\Phi_{wv}(X)=\prod_{d\mid v}\Phi_w(X^d)^{\mu(v/d)}\). Every such \(d\) is 1 modulo \(r\), so at \(\omega\) logarithmic derivatives factor by \(\sum_{d\mid v}d\mu(v/d)=\varphi(v)\). This works also with \(w=1\), since \(\Phi_1(\omega)=\omega-1\) is a \(p\)-unit; with \(v=1\) it has no later factors.

The factor \(\varphi(v)\) is a \(p\)-unit by the CRT choices. At the moment \(r_i\) is chosen, \(w\) is already fixed. Reducing the bracket modulo \(p\) replaces \(\omega\) by \(a\). Clearing fixed denominators turns it into \(a_0r-b_0\) with positive fixed integers \(a_0,b_0\). Positivity of the second term over \(\mathbb Q\) follows by summing \(a/(a-\zeta)\) over cyclotomic roots \(|\zeta|=1\), whose real parts are \((a^2-a\Re\zeta)/|a-\zeta|^2>0\). For sufficiently large \(r\), if \(p=br+1\) divides \(a_0r-b_0\), the size bound gives \(b\le a_0\); combining the two congruences then gives \(p\mid a_0+b b_0\), impossible as \(p>r\) exceeds this fixed positive bound. Choose \(r_i\) large enough to avoid this and the fixed denominators. Thus the derivative is a unit.

## Isometry and actual prime choices

The Taylor expansion of \(R_p(t)\) about 1 has constant value 1, linear coefficient of valuation exactly \(h\) (the derivative above modulo \(p\), times \(z\) and a unit), and higher coefficients divisible by \(p^{h+1}\). The last fact follows immediately from the exponential coefficients \(z^j/j!\) for \(j\ge2\), since \(h\ge2\), and from composition with an integral polynomial and division by a \(p\)-unit. Therefore \((R_p(t)-1)/p^h\) is a unit linear function of \(t-1\) plus a strict contraction on \(\mathbb Z_p\). It is a bijective isometry by the contraction principle, proving both equalities. LTE gives \(v_p(A^{u_0T}+1)=h\) for all permitted \(T\), because \(p\nmid u_0T\).

Any finitely precise targets in the images of \(\mathbb Z_{p_i}^\times\) can be met independently by CRT on \(T\) and then Dirichlet; a target in \(1+p_i^{h_i+1}\mathbb Z_{p_i}\) always has unit preimage. The prime number theorem in fixed progressions gives product-uniform digits over these unit images. In particular the relative frequency for extra depth zero is \((p_i-2)/(p_i-1)\), and for each extra depth \(E\ge1\) is \(p_i^{-E}\). These frequencies refer to actual prime final ranks after the fixed rank chain is selected.

## Bounded clusters with exact pairwise precisions

Fix a desired cluster size \(m\ge2\); choose \(l\) sufficiently large to apply [Maynard's fixed admissible linear-forms theorem](https://doi.org/10.1112/S0010437X16007296), and choose the preceding rank chain with every \(p_i>l\). Choose one allowed progression \(b\bmod M\) for the final primes, with specified exponents \(v_{p_i}(M)=B_i\) sufficient for the desired local targets (one may take \(B_i\ge1\)). Put \(D=\prod_{\ell\le l}\ell\), the product over primes, and use the fixed forms \(Mn+b+jMD\), \(0\le j<l\). They are admissible: at primes dividing \(M\) they are all the nonzero constant \(b\); at other primes \(\le l\) their shifts agree; a larger prime cannot be covered by only \(l\) forms. Maynard gives infinitely many clusters of at least \(m\) prime final ranks at bounded diameter. Any pair of their distinct final ranks has exact difference valuation \(B_i\) at every \(p_i\), as \(p_i\nmid D(j-j')\). The corresponding exponents \(u_0T\) lie in bounded-length intervals and their distinct actual primitive layer values have exact pairwise difference valuations \(h_i+B_i\) simultaneously. The diameter depends on the chosen precision and ranks.

The same proof works for any fixed finite palette of squarefree colors, if each of them fails: choose each \(r_j\) with the prescribed residues at all earlier witnesses of all colors, and choose it beyond all of their finite derivative cutoffs. Different colors' witnesses at a fixed rank have different exact base-2 orders, hence are distinct. None of these congruences rules out the failure hypothesis.
