# Ring-class kernels record square depths in \(2^n+1\)

*AI-assisted proof note. The formulas concern the nonmaximal order and its map to the maximal-order class group. They do not obstruct isolated Wieferich square divisors.*

Write \(2^n+1=b^2 D\) with \(D>0\) squarefree. For even \(n\ge4\) set \(x=2^{n/2}\), \(K=\mathbb Q(\sqrt D)\) and \(\epsilon=x+b\sqrt D\). For odd \(n\ne3\) set \(x=2^{(n+1)/2}\), \(K=\mathbb Q(\sqrt{2D})\), and \(\epsilon=(x+b\sqrt{2D})^2/2=x^2+1+xb\sqrt{2D}\). In both cases \(\epsilon>1\) generates \(\mathcal O_K^\times\) modulo sign.

For even \(n\) this recovers the fundamental-unit calculation in the [quadratic class-order note](dyadic-class-order-certificates.md). Here \(D\equiv1\bmod8\) and a unit of norm \(-1\) has integral coefficients in the basis \(1,\sqrt D\): odd coefficients in the denominator-two representation would require \(u^2-Dv^2\equiv-4\bmod8\). If \(\epsilon=\delta^k\) in a fundamental unit \(\delta>1\), then \(\delta\) has norm \(-1\) and \(k\) is odd. Its trace \(T\) is positive and even. The recurrence \(L_j=TL_{j-1}+L_{j-2}\), \(L_0=2,L_1=T\) shows that \(L_k/T\) is odd for odd \(k\); it exceeds one when \(k>1\). But \(L_k=2x\) is a power of two, so \(k=1\).

For odd \(n\ne3\), \(D>1\): a square \(2^n+1\) would give two consecutive even factors differing by two whose product is \(2^n\), requiring \(n=3\). The element \(\alpha=x+b\sqrt{2D}\) has norm \(-2\), so \(\epsilon=\alpha^2/2\) has norm one and is not a square in \(K\), since \(\sqrt2\notin K\). Write \(\epsilon=\delta^k\) with \(\delta\) the least norm-one unit \(>1\); then \(k\) is odd. For odd \(k\),
\[
 \epsilon+\epsilon^{-1}-2=(\delta+\delta^{-1}-2)
 \left(1+\sum_{j=1}^{(k-1)/2}(\delta^j+\delta^{-j})\right)^2.
\]
All traces in the bracket are even since \(\mathcal O_K=\mathbb Z[\sqrt{2D}]\). The bracket would be an odd integer \(>1\) if \(k>1\), whereas the left side is \(2x^2\), a power of two. Thus \(k=1\). A norm-\(-1\) unit would make the least positive norm-one unit square, already excluded. The corresponding unit square classes were considered in the [linked-kernel note](linked-kernel-kuroda-unit-indices.md); the needed conclusion here is the full fundamental generator, not just its class modulo squares.

## The exact local class kernel

For the quadratic order \(\mathcal O_f=\mathbb Z+f\mathcal O_K\), the standard order-class exact sequence identifies the kernel of \(\operatorname{Pic}(\mathcal O_f)\to\operatorname{Pic}(\mathcal O_K)\) with the quotient of
\[
                 (\mathcal O_K/f\mathcal O_K)^\times /(\mathbb Z/f\mathbb Z)^\times
\]
by the image of the maximal-order units. In particular only the projective image of \(\epsilon\) matters.

Take an odd prime \(p\mid b\), put \(a=v_p(b)\), and let \(\chi_K(p)\in\{-1,0,1\}\) record whether \(p\) is inert, ramified or split. At conductor \(p^e\) the projective group before dividing by the units has size \(p^{e-1}(p-\chi_K(p))\): reduction modulo \(p\) is a quotient of the unit group of the split, nonsplit, or dual-number algebra over \(\mathbb F_p\); each further principal step has size \(p\). Write \(K=\mathbb Q(\sqrt d)\) in the appropriate case. In the neighborhood of the scalar class, use the coordinate \(t\) given by the \(\sqrt d\) coefficient divided by the rational coefficient. The multiplication law is \((t+u)/(1+dtu)\). For \(\epsilon\) the denominator is a \(p\)-unit in either parity, and \(v_p(t)=a\). Binomial expansion of \((1+t\sqrt d)^p\) gives \(v_p([p]t)=v_p(t)+1\) for \(v_p(t)\ge1\); a power prime to \(p\) preserves that valuation. Hence the unit image modulo \(p^e\) has order \(p^{\max(0,e-a)}\). The Picard kernel at conductor \(p^e\) has size
\[
                      p^{\min(e,a)-1}(p-\chi_K(p)).
\]
For \(p\ge5\) it is cyclic. In the unramified case the residual quotient is cyclic of order \(p-\chi_K(p)\), prime to \(p\), and the principal projective group is cyclic by the valuation test. In the ramified case all projective units have the \(t\)-coordinate and a unit \(t\) already has \([p]t\) of valuation 1: the terms other than \(pt\) in the square-root coefficient have valuation at least 2, including the final term \(t^p d^{(p-1)/2}\). This yields a generator of order \(p^e\) before quotienting.

For odd \(n\ne3\) there is also a ramified 2-adic formula. All projective units have the \(t\)-coordinate and doubling gives \(2t/(1+2Dt^2)\), raising its valuation by exactly one. Thus the scalar-class group at \(2^e\) is cyclic of order \(2^e\). The fundamental unit has \(v_2(t)=(n+1)/2\), and the Picard kernel is cyclic of order \(2^{\min(e,(n+1)/2)}\). At any conductor supported on the eligible primes above, the local unit images have pairwise coprime orders (each a power of its own conductor prime). By taking powers of \(\epsilon\), its global cyclic image therefore separates into these local images. The entire Picard kernel is the direct product of the local kernels.

## Consequence for an actual primitive Wieferich layer

Fix \(s\ge0\) with \(2^{2^s}+1\) squarefree. For \(n=2^s r\) with \(r\) an odd prime not dividing this initial value, every \(p\mid b\) is a primitive Wieferich prime of order \(2^{s+1}r\). Indeed a prime divisor has order \(2^{s+1}\) or \(2^{s+1}r\); in the first case the initial valuation is 1 and lifting by \(r\ne p\) leaves it unchanged. A square at the second order forces the Wieferich condition by lifting the order. Since \(p\equiv1\bmod2^{s+1}r\), the bound \(\omega(b)=O_s(r/\log r)\) and spacing of the candidate primes give \(\sum_{p\mid b}1/p=O_s(\log r/r)\). The formula at conductor \(b\) thus reads
\[
                    \frac{h(\mathcal O_b)}{h(\mathcal O_K)}
                        = b\bigl(1+O_s(\log r/r)\bigr).
\]
In particular the local leading factor stabilizes at exactly the true depth \(v_p(b)\). A split primitive square prime yields \(r\)-torsion in the conductor kernel, not necessarily in the maximal-order group. Inert and ramified primes need not yield such torsion. The kernel description recovers the depth information without supplying a bound on how often such primes occur.
