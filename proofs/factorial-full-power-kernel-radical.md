# A radical lower bound for power-free kernels of shifted factorials

*AI-assisted proof note, unconditional.* This extends the [cubic and quintic cofactor argument](factorial-cubic-quintic-cofactor-exclusions.md) to arbitrary prime supports of the indicated size. It does not rule out a single square divisor in a general shifted factorial.

Fix an odd prime \(\ell\), a nonzero integer \(c\), and \(d=\ell-1\). Let \(u_\ell>1\) satisfy \(\rho(u_\ell)=1/\ell\), where \(\rho\) is the Dickman function. If \(0<\beta<4u_\ell/d\), then for every sufficiently large \(n\) the radical of the \(\ell\)-power-free part of \(n!+c\) exceeds \(n^\beta\). For \(\ell=3,5,7,11\) the limits on \(\beta\) are about \(3.8954,2.2571,1.6328,1.0765\), respectively. The radical bound concerns a product of distinct primes, not an individual prime.

Put \(N=n!/|c|\), \(s=\operatorname{sgn}(c)\) and \(N+s=D y^\ell\) with \(D\) positive and \(\ell\)-power-free. All primes of \(D\) exceed \(n\), so the normalization does not alter its contribution to the radical of the raw shifted factorial. Let \(M=\operatorname{rad}(D)>1\) and suppose \(M\le n^\beta\). The case \(M=1\) is ruled out for sufficiently large \(n\) by the [normalized higher-perfect-power theorem](factorial-normalized-higher-perfect-powers.md).

## The character restriction in the factorial setting

Let \(K=\mathbb Q(\zeta_\ell)\). At each rational prime \(q\le n\), \(D\) is an \(\ell\)-th power in the residue field, as \(D y^\ell\equiv s\) with \(s=\pm1\). At \(\ell\), the same congruence modulo \(\ell^2\) makes \(D\) an \(\ell\)-th power in \(\mathbb Q_\ell\). As in the earlier cofactor proof, the [Hilbert product formula](https://www.jmilne.org/math/CourseNotes/CFT310.pdf#page=218) implies
\[
 \Psi(\alpha):=\prod_{p\mid M}\prod_{\mathfrak P\mid p}
       \chi_{\mathfrak P}(\alpha)^{v_p(D)}=1
\]
for every integral \(\alpha\) whose ideal factors all have norm at most \(n\). Each component at a prime above \(M\) has exact order \(\ell\), and smooth \(\alpha\) are units at these primes. For an integral element nonunit in at least one component put \(\Psi(\alpha)=0\).

## Why the factorial counting boxes do not need a large distinguished prime

The bound \(4u_\ell/d<4\) follows from \(\rho(d)<1/\ell\): for \(\ell=3\) use \(\rho(2)=1-\log 2\), and for \(d\ge4\) iterate \(u\rho(u)\le\rho(u-1)\) to get \(\rho(d)\le1/d!\). Choose a fixed small \(\xi>0\), with \(d\beta(1/4+\xi)<u_\ell\) and \(\beta(1/4+\xi)<1\), and put \(H_0=M^{1/4+\xi}\). The norm region used below is bounded by \(O_K(H_0)\) in every integral-basis coordinate. Its cubes of any sufficiently small fixed relative side length also have their centers at distance \(O_K(H_0)\) from zero. In this specific region, a product of two elements has all coefficients bounded by \(O_K(H_0^2)=o(M)\). Equality of such products in the full residue tuple modulo \(M\) therefore implies **exact equality in the number field**.

This observation replaces the prime-field energy input in the earlier factorial argument. In a cube of side comparable to \(H_0\), or in the smaller auxiliary cube centered at zero, write \(L\) for the scale of the coefficients. The number of solutions of \(\alpha\beta=\gamma\delta\ne0\) with all four in that cube is \(L^{2d+o(1)}\). For a fixed product \(\gamma\delta\), any first factor generates an ideal dividing the product ideal. Its norm is polynomially bounded in \(L\), so the ideal divisor bound gives \(L^{o(1)}\) options. Two generators of the same ideal differ by a unit. For a nonzero bounded-coefficient integral factor, each embedding is bounded above and below by fixed powers of \(L\), using its nonzero integral norm for the lower bound. The logarithmic unit lattice therefore gives only polylogarithmically many candidate generators inside the cube. Each determines the second factor, and there are at most \(O(L^{2d})\) original pairs \((\gamma,\delta)\). The same energy bound holds for residue products, by exact lifting just proved.

Apply the elementary shift and complete-moment argument from the earlier note (the same amplification as in [Chu, §3.3](https://arxiv.org/pdf/2501.12325#page=21)). Take the shift length \(T_0=M^{d/(2r)}\) with fixed large \(r\), and the auxiliary cube length \(K_0\asymp M^{1/4+\xi/2}/T_0\), rounding harmlessly. The boxes are \(o(n)\), so discarding any zero residue components has relative cost \(O(1/H_0+1/K_0)\), as there are only boundedly many primes dividing \(M\). The complete \(2r\)-th moment is \(O(T_0^{2r}M^{d/2}+T_0^rM^d)\), since \(T_0<n<p\) for every \(p\mid M\) after choosing \(r\) large; a singleton shift gives the Weil bound in every component. Cauchy–Schwarz between the two exact energies bounds the collision sum, and Hölder gives relative main term
\[
 \ll (H_0K_0)^{-d/(2r)}M^{d/(4r)+o(1)}=o(1).
\]
The shift boundary is \(O(T_0K_0/H_0)=o(1)\). All the nontrivial powers of \(\Psi\) obey the same bound. Thus \(\Psi=1\) has proportion \(1/\ell+o(1)\) in the bounded unit strip by cube approximation. This use of exact box collisions is for the centered coefficient boxes in this proof, not for arbitrary translated residue boxes.

On the other hand, the [ideal-class smooth count](factorial-cubic-quintic-cofactor-exclusions.md#analytic-enlargement-using-an-existing-box-estimate) gives fraction
\[
 \rho\!\left(\frac{d(1/4+\xi)\log M}{\log n}\right)+o(1)
\]
of generators in this region with all ideal factors of norm at most \(n\). When the argument of \(\rho\) is below one, all ideals are smooth. The fraction exceeds \(1/\ell\) by a fixed positive amount under the strict bound on \(\beta,\xi\), contradicting the Hilbert condition. No condition on balance of the primes of \(M\) was used.


## Moving rational shifts and near-cubic cofactors

Fix \(C>0\). Let \(U>0\) and \(V\ne0\) be rational of height at most \(n^C\) (height here is the maximum of the absolute reduced numerator and positive denominator). Set \(W=(U n!+V)/V\). The same radical lower bound \(n^\beta\), for every fixed \(\beta<4u_\ell/(\ell-1)\), holds for the \(\ell\)-power-free representative of this **relative** rational number. To define it, use the exponent in \(\{0,\dots,\ell-1\}\) congruent to \(v_p(W)\) for each prime; the sign does not matter for odd \(\ell\).

In fact for each rational \(q\le y=n/(\log n)^3\) prime, \(v_q((U/V)n!)\ge2\) for all sufficiently large \(n\), by the factorial lower bound and polynomial height. Thus \(W=1+(U/V)n!\) is an \(\ell\)-th power locally at every such \(q\), including at \(\ell\). All primes of its \(\ell\)-power-free representative exceed \(y\), and the reciprocity, centered-box and friable ideal arguments apply with \(y\) replacing the smoothness cutoff \(n\). The strict exponent condition ensures the box sides and moment shifts are \(o(y)\), and \(\log y\sim\log n\), so the same Dickman comparison works.

The principal case cannot occur either. If \(W=(a/b)^\ell\) with coprime integers \(a,b\), \(b>0\), the denominator \(b^\ell\) divides the reduced denominator of \(U/V\), since adding \(1\) to \((U/V)n!\) cannot enlarge its denominator. Thus \(a^\ell-b^\ell=\mu n!\) for a rational \(\mu=(U/V)b^\ell\) of polynomial height, and \(\log |a|=(1/\ell+o(1))\log(n!)\). The cyclotomic quotient \((a^\ell-b^\ell)/(a-b)\) has log magnitude \(((\ell-1)/\ell+o(1))\log(n!)\). Every prime factor other than \(\ell\) is \(1\bmod\ell\), because \(a,b\) are coprime and its ratio has exact order \(\ell\) modulo that prime. But these primes carry only \((1/(\ell-1)+o(1))\log(n!)\) of the full factorial valuation mass, by Legendre's formula and the prime number theorem in fixed progressions. The prime \(\ell\) costs \(O(n)\), and the multiplier's numerator contributes \(O_C(\log n)\). This contradicts the required size.

For an actual owner \(p^r\mid n!+c\), suppose its cofactor is \(aY^\ell+B\) with positive integral \(a,Y\) and integer \(B\), and \(V=c-p^rB\) nonzero of polynomial height. Then \(W=(n!+V)/V=p^r aY^\ell/V\), whose \(\ell\)-power-free radical is at most \(p\,\operatorname{rad}(|aV|)\). (For rational \(a\), use both numerator and denominator.) Thus this proposed cofactor is impossible if that upper bound is \(\le n^\beta\).

In particular, for fixed \(c\ne0\) and \(C_0>1\), no actual square owner \(n<p\le C_0 n\) for large \(n\) can have its cofactor within
\[
                      n^{\,2e^{2/3}-3-\epsilon}
\]
of an integer cube, for any fixed \(0<\epsilon<2e^{2/3}-3\). Indeed at \(r=2,a=1,\ell=3\) the upper bound is \(p|c-p^2B|\ll n^3(1+|B|)\), strictly below the exponent \(2e^{2/3}\). The residual \(V\) cannot be zero for the actual equation, since otherwise \(n!=p^r aY^\ell\) with \(p>n\). This is a near-cube exclusion at an actual individual square divisor, not a density or matching-window assertion. A general cofactor may be much farther from a cube.
