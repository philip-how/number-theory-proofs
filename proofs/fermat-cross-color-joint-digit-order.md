# Joint reciprocal-order and Fermat-digit screens across dyadic colors

*AI-assisted proof note. These are constraints at an actual lower square owner on a distinct upper primitive layer. They do not exclude a square factor at a different prime.*

Let \(r\) be an odd prime, let \(p\) be base-2 Wieferich with exact order \(2^{s+1}r\), and fix \(t>s\). For primes \(r<d\le2r\) set \(B_d=\Phi_{2^{t+1}rd}(2)\). Write \(q_p(a)=(a^{p-1}-1)/p\bmod p\) for the Fermat digit of a \(p\)-unit and \(\mu_h\) for the subgroup of order \(h\) in \(\mathbb F_p^\times\) when \(h\mid p-1\).

* For each fixed \(L\), at most \(O_L(r^{4/5})\) residue classes of \(d\bmod r\) can satisfy both \(q_p(B_d)=0\) and \(\operatorname{ord}_p(B_d)\mid Lr\). This holds uniformly for arbitrary size of \(p\).
* For any fixed \(0\le\eta<1/4\), the analogous joint count with quotient order \(\operatorname{ord}_{\mathbb F_p^\times/\mu_r}(B_d\mu_r)\le r^\eta\) saves a fixed power of \(r\). When \(p\le r^A\) with fixed \(A\), it saves a power for every \(\eta<1/2\).
* The conclusions can be intersected over finitely many actual lower owners without losing the relative-density-one conclusion on prime multipliers \(d\). Under the fixed-\(L\) test, failure implies a genuine prime factor of \(B_d\) that fails at least one of the two local tests. Under the growing quotient-order test, the order conclusion concerns the full product, not necessarily one of its factors.

## Exact same-prime identity

Use \(\Gamma\) for the Teichmüller subgroup in \((\mathbb Z/p^2\mathbb Z)^\times\), and set \(x_d=2^{2^t d}\bmod p^2\). The \(x_d\)'s sample the order-\(r\) subgroup of \(\Gamma\) bijectively as \(d\) runs modulo \(r\). Their \(r\)-th powers equal 1 modulo \(p^2\), not merely modulo \(p\), since \(p\) is Wieferich and the lower rank is exact. For
\[
 Q_d=\frac{1+2^{2^t dr}}{1+2^{2^t d}},
 \qquad B_d=Q_d/Q_1
\]
(the second identity for distinct odd primes \(d,r\) by the cyclotomic product formula), we obtain
\[
 B_d\equiv\frac{1+x_1}{1+x_d}\pmod {p^2},\qquad
 q_p(B_d)=q_p(1+x_1)-q_p(1+x_d).
\]
Every denominator is a unit because the \(x_d\)'s have odd order. Moreover every prime factor of \(B_d\) is primitive at \(2^{t+1}rd\): the only possible imprimitive odd primes are \(r,d\); for \(r\) the residual order would contain \(d>r\), and for \(d\) it would be \(2^{t+1}r>d-1\). Thus all prime factors are genuine upper-layer factors. In the fixed-\(L\) assertion the two conditions together are the kernel of a product of homomorphisms, giving the factor assertion.

## An affine finite-logarithm bound

For every digit set \(U\subset\mathbb F_p\) with size \(T\), the number of \(x\in\Gamma\), \(x\ne-1\), with \(q_p(1+x)\in U\) is \(O((pT)^{2/3})\). Put \(f(X)=\sum_{j=1}^{p-1}X^j/j\), and let \(x=\omega(a)\) be the Teichmüller lift of \(a\in\mathbb F_p^\times\). Binomial expansion gives \(1+x=\omega(1+a)+p f(-a)\bmod p^2\), so \(q_p(1+x)=-f(-a)/(1+a)\). The target equations are therefore \(f(X)=u(1-X)\), \(u\in-U\), with \(X\ne0,1\).

This is the affine-site version of the argument of [Heath-Brown and Konyagin, Lemma 7](https://doi.org/10.1093/qjmath/51.2.221). Take an auxiliary polynomial \(\Psi(X,Y,Z)\) of separate degrees \(<A,B,C\); by [Heath-Brown, Lemma 3](https://ora.ox.ac.uk/objects/uuid%3A455db511-6d3c-433c-b391-7b7dc22b723c), \(\Psi(X,f(X),X^p)\) is nonzero when \(\Psi\ne0\) and \(AB\le p\). For the three-variable statement, take the first nonzero \(Z\)-coefficient and reduce modulo \(X^p\) after removing its power of \(X^p\). The operator \((X^2-X)\partial_X+(Z-X)\partial_Y\) specializes to \((X^2-X)d/dX\). Its \(j\)-th iterate raises total degree by at most \(j\); specializing \(Y=u(1-X), Z=X\) therefore imposes \(O(DT(A+B+C+D))\) homogeneous linear conditions over all \(j<D\) and targets. For \(1\le T<\sqrt p\), choose \(A\) of order \(p^{2/3}T^{-1/3}\), \(B=C\) of order \(p^{1/3}T^{1/3}\) with a small common factor, and then \(D\) a sufficiently small fixed fraction of \(A\). This has \(AB<p\) and fewer conditions than \(ABC\). The specialized polynomial has multiplicity at least \(D<p\) at each solution and degree \(O(A+p(B+C))\). The root bound gives the claim. For \(T\ge\sqrt p\) the trivial bound suffices.

## Combining the two tests

For the fixed-\(L\) assertion, put \(h=\gcd(Lr,p-1)\), so \(r\le h\le Lr\). The tame test is \(1+x_d\in(1+x_1)\mu_h\). If \(p\le r^{6/5}\) the digit bound alone gives \(O(r^{4/5})\). For \(r^{6/5}<p\le r^{8/5}\), enlarge the sampling subgroup to \(\mu_h\). The elementary character expansion of \(\#\{x\in\mu_h:1+x\in c\mu_h\}\) gives \(h^2/p+O(\sqrt p)\), using the Jacobi-sum bound on each nontrivial pair; this is \(O_L(r^{4/5})\). For \(p>r^{8/5}\) the shifted-subgroup bound of Heath-Brown and Konyagin gives \(O(h^{2/3})\), since \(h^4<p^3\).

For the growing test let \(K=r^\eta\). In the quotient group the number of elements of order \(\le K\) is at most \(\sum_{j\le K}\varphi(j)\ll K^2\). Thus \(1+x_d\) lies in a union of \(T\ll K^2\) cosets of \(\mu_r\). The shifted-subgroup bound is \(O((rT)^{2/3})\) once \(r^4T<p^3\). This is the same proof as [Heath-Brown and Konyagin, Lemma 5](https://doi.org/10.1093/qjmath/51.2.221): the derivative vanishing constraints there specialize \(X^r\) and \((X-1)^r\) to a menu of \(T\) pairs of constants; the argument uses only the number of pairs, not equality of the two constants. (Use \(X=-x_d\) to put the shift in this form.) For smaller \(p\), use the digit bound \(O(p^{2/3})\). Up to absolute constant factors the exponent bounds are \(2(1+2\eta)/3\) and \((8+4\eta)/9\), both less than 1 for \(\eta<1/4\). If \(p\le r^A\), only divisors of \((p-1)/r\) may be orders, so \(T\le K\tau((p-1)/r)=r^{\eta+o(1)}\). The same two exponents, with \(\eta\) in place of \(2\eta\), give the strengthened range \(\eta<1/2\). A power saving is \(o(r/\log r)\), which permits the stated passage to prime \(d\).

The bounds concern the upper layer **as a unit at the lower owner**. They allow distinct upper Wieferich primes to occur as squares.
