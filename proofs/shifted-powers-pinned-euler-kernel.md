# Euler pinning on selected shifted-power rows

Fix a nonzero integer \(c\). There are fixed integers \(b\ge0\) and a fixed nonprincipal quadratic character \(\psi\), depending only on \(c\), with the following property. Set \(M_Z=\operatorname{lcm}(1,\ldots,\lfloor Z\rfloor)\). If \(n>b\), \(n\equiv b\bmod M_Z\), \(Z\) is sufficiently large, and \(D=\operatorname{sf}(2^n+c)\) is the product of primes of odd valuation, then
\[
 n\,2^{\omega(D)}
 \ll_c \sqrt D\,\frac{\log(2D)}{\log Z}.
 \tag{1}
\]
In particular, at \(n=b+M_Z\), or at any sufficiently large selected row with \(\log Z\asymp\log\log n\),
\[
 D\gg_c \frac{n^2(\log\log n)^2}{(\log n)^2}.
\]
There is also a stronger almost-all bound on the selected rows: for any fixed \(0<\theta<1\) and \(\epsilon>0\), take \(Z=\theta\log X\). Among \(n\in[X,2X]\) satisfying the congruence, all but \(O_{c,\theta,\epsilon}(X^\epsilon)\) satisfy
\[
 D\gg_{c,\theta,\epsilon} n^2\,4^{\omega(D)}.
 \tag{2}
\]
There are \(X^{1-\theta+o(1)}\) selected rows, so this is nonvacuous for \(\epsilon<1-\theta\). These are lower bounds on the parity kernel, not squarefree-infinitude results.

## Why the quadratic character is pinned

Use the class-number inequality from [the pointwise shifted-power kernel bound](shifted-powers-pointwise-square-kernel.md). For odd \(c\) the field \(K\) has signed squareclass \(cD\), and its primitive quadratic character \(\chi\) satisfies
\[
 n2^{\omega(D)}\ll_c\sqrt D\,L(1,\chi).
 \tag{3}
\]
Its conductor \(f\) is comparable to \(D\) up to fixed factors, and each such field comes from only boundedly many exponents for fixed \(c\), as shown in the same note. For even \(c\), first extract \(2^{v_2(c)}\) from \(2^n+c\) and replace \(n\) by \(n-v_2(c)\) and \(c\) by its odd part. This changes the kernel by at most a fixed factor and \(\omega(D)\) by at most one.

With \(c\) now odd, choose \(b=0\) unless \(c=-1\), in which case choose \(b=1\). Let \(\psi\) be the primitive quadratic character of the signed squareclass \(c(2^b+c)\). This is nonprincipal: for \(b=0\) the product of the two nonzero consecutive integers \(c,c+1\) is not a square, and for \(c=-1,b=1\) the squareclass is \(-1\). For each odd prime \(p\le Z\) not dividing \(2c(2^b+c)\), the congruence on \(n\) makes \(2^n+c\equiv 2^b+c\bmod p\), since \(p-1\mid M_Z\). Hence \(\chi(p)=\psi(p)\). In the even case restore the original exponent by adding \(v_2(c)\) to the chosen residue. The finitely many excluded Euler factors are bounded above and below, independently of the row. It follows that
\[
 P_Z=\prod_{p\le Z}(1-\chi(p)/p)\asymp_c1
\]
by the Euler product for the fixed nonprincipal character at one.

## Pointwise estimate without a zero-free hypothesis

Let \(P=\prod_{p\le Z}p\) and \(T=f^2\). Inclusion-exclusion, using the trivial periodic tail \(O(f/Y)\) in the Dirichlet series at cutoff \(Y\), gives
\[
 P_Z L(1,\chi)=\sum_{\substack{m\le T\\(m,P)=1}}\frac{\chi(m)}m
              +O\!\left(\frac{f\,2^{\pi(Z)}}{T}\right).
\]
Indeed the term for \(d\mid P\) truncates the inner series at \(T/d\) and carries coefficient \(\mu(d)\chi(d)/d\); the tail costs at most \(O(f/T)\) per divisor. This bound is harmless even for \(T/d<1\). The already-proved \(D\gg_c n^2/(\log n)^2\) gives \(f\gg_c n^2/(\log n)^2\), whereas \(n\equiv b\bmod M_Z\) gives \(Z\ll\log n\) for the large rows at issue. Thus the error is \(o(1)\).

Writing \(\eta=1/\log T\), the absolute sifted harmonic sum is at most
\[
 e\,\zeta(1+\eta)\prod_{p\le Z}(1-p^{-1-\eta})\ll\frac{\log T}{\log Z}.
\]
For the last step compare Mertens' product at \(1\), using
\(\sum_{p\le Z}(p^{-1}-p^{-1-\eta})\ll \eta\log Z=O(1)\).
This gives \(L(1,\chi)\ll_c\log(2D)/\log Z\), and (3) proves (1). Inverting the bound on \(\sqrt D/\log(2D)\) gives the simplified pointwise conclusion.

## Exceptional-set estimate on blocks

It is enough to test \(D\le X^{2+\epsilon/2}\), because \(\sqrt D/2^{\omega(D)}\ge D^{1/2-o(1)}\) uniformly for large \(D\) (the product of the first \(k\) primes grows faster than every fixed exponential in \(k\)). When \(D>X^{2+\epsilon/2}\), this already implies (2).

For this polynomial conductor range, [Granville and Soundararajan, Proposition 2.2](https://arxiv.org/pdf/math/0206031#page=7) approximate \(L(1,\chi)\) by the Euler product through \((\log Q)^A\), \(Q=C_cX^{2+\epsilon/2}\), outside at most \(Q^{2/A+o(1)}\) primitive characters. Choose \(A\) fixed sufficiently large in terms of \(\epsilon\). Up to \(Z\) the product is bounded by pinning; from \(Z=\theta\log X\) to \((\log Q)^A\) the sum of prime reciprocals is \(O_{\theta,A}(1)\), so \(L(1,\chi)\ll_{c,\theta,\epsilon}1\) off the exceptional set. Bounded field multiplicity transfers the exceptional character count to rows. Apply (3) to finish.


## Variants: prime bases and polynomial square multipliers

For a fixed odd \(c\ne-1,0\), (1) holds uniformly for every prime base \(q\), using \(n\equiv0\bmod M_Z\) and \(D=\operatorname{sf}(q^n+c)\). For \(q\nmid c\), the class-number inequality (3) is uniform in \(q\) by the same pointwise kernel note. At the small primes the only additional unpinned factor is \(p=q\), which costs a bounded factor. The same almost-all assertion holds for each fixed prime base, with a uniform exceptional count for \(q\nmid c\) by the uniform kernel multiplicity. The finitely many bases \(q\mid c\) are handled by stripping their fixed \(q\)-power, shifting the exponent and replacing the fixed shift before applying the appropriate congruence.

There is also a pointwise version for \(2^n+C\,P(n)^2\), with \(C\) a fixed signed squarefree integer different from zero, and \(P\) a fixed nonzero integer polynomial. Choose a sufficiently large fixed anchor \(b\) with \(P(b)\ne0\) and \(C(2^b+C P(b)^2)\) nonsquare. Such anchors exist: if that expression is square, squarefreeness of \(C\) implies \(C(z^2-P(b)^2)=2^b\), which is impossible if \(C\) has an odd prime factor. For \(C=-1,-2\) the polynomial size of \(P(b)^2\) excludes the equation eventually. For \(C=1,2\), the distinct factors \(z-P(b),z+P(b)\) would be powers of two with difference \(2|P(b)|\), yet distinct powers of two with a product of this exponential size differ by at least a constant times the square root of their product. This also fails eventually.

For \(n\equiv b\bmod M_Z\), the valuation \(v_2(P(n))\) is fixed once \(Z\) is large, so strip the resulting fixed power of 2. The quadratic class-number inequality for growing square multipliers in the pointwise note applies since \(|P(n)|\) is polynomially bounded. For each small odd prime away from the fixed exceptions, the quadratic character is pinned to the squareclass \(C(2^b+C P(b)^2)\), which is unchanged by the stripping. The same sifted harmonic proof gives (1) on these selected rows, with constants depending on \(C,P\).


## Compatibility with previously imposed congruences

For \(2^n+c\) the assertions can be imposed within any fixed initial arithmetic progression \(n\equiv b_0\bmod M_0\). After any fixed stripping, choose a sufficiently large reference exponent \(b\) in the translated progression with \(c(2^b+c)\) nonsquare. Such a reference exists because a square value of this product would force the parity kernel of \(2^b+c\) to be the fixed kernel of \(c\), which is excluded eventually by the prior pointwise kernel lower bound (and is impossible for large \(b\) if \(c<0\)). Take \(n\equiv b\bmod\operatorname{lcm}(M_0,M_Z)\) in the corresponding exponent variable. The pinning and bounded-multiplicity arguments are unchanged, and for \(Z=\theta\log X\) the fixed extra modulus does not change the \(X^{1-\theta+o(1)}\) row count. In particular previously frozen exact prime valuations, or avoidance conditions at a fixed finite set of primes, can be retained. Constants may now depend on the fixed initial progression.
