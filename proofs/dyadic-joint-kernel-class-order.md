# The exact dyadic ideal order in the joint square-kernel field

Assume rational abc. For all sufficiently large \(n\), write
\[
 2^n-1=s_-^2D_-,\qquad 2^n+1=s_+^2D_+
\]
with \(D_-,D_+\) squarefree and positive. In the biquadratic field
\(K=\mathbb Q(\sqrt{-D_-},\sqrt{D_+})\), each prime over 2 has **exact ideal class order**
\[
                           2(n-2)(n-1).
\]
Neither sign is assumed squarefree. The class order therefore cannot by itself distinguish an isolated Wieferich square from a squarefree row.

## Subfields and the possible orders

Abc in \(1+(2^n-1)=2^n\) and \(1+2^n=2^n+1\) gives \(D_\pm=2^{n-o(n)}\). Indeed the loss of logarithmic height in passing from an integer to its squarefree parity kernel is at most twice the loss in passing to its radical. The same estimate gives \(D_-D_+=2^{2n-o(n)}\); the two odd factors are coprime. For large \(n\), \(D_-\equiv7\bmod8\) and \(D_+\equiv1\bmod8\), so 2 splits in each quadratic subfield and in \(K\).

Put \(u=s_-\sqrt{-D_-}\), \(v=s_+\sqrt{D_+}\), and
\[
                  \alpha_1=(1+u)/2,\qquad \alpha_3=(1+uv)/2.
\]
In their respective imaginary quadratic subfields the norms are \(2^{n-2}\) and \(2^{2n-2}\), with odd trace. Each generates the corresponding pure power of one prime above 2. In an imaginary quadratic field \(\mathbb Q(\sqrt{-D})\) of this type, any nonrational algebraic integer has absolute norm at least \(D/4\), from its nonzero imaginary coordinate. A generator of a pure power of one prime above 2 would have to be nonrational. The abc lower bounds on \(D_-\) and \(D_-D_+\) therefore rule out any proper divisor of the two candidate orders. In particular the imaginary subfield orders are exactly \(n-2\) and \(2n-2\).

When \(n\) is even, put \(A=2^{n/2}\), \(m=n/2-1\), and \(\alpha_2=(A+1-v)/2\) in the real subfield. Its dyadic order is \(m\) by the [real dyadic class-order theorem](dyadic-class-order-certificates.md). When \(n\) is odd use \(\alpha_2=(1-v)/2\) of norm \(-2^{n-2}\), which shows that the real order divides \(n-2\).

Fix one prime \(\mathfrak P\) above 2 in \(K\), and align the signs of \(u,v\) so that \(u\equiv-1\) and \(v\equiv1\bmod4\) at this prime. Each \(\alpha_i\) then selects the prime below \(\mathfrak P\) in its subfield: its reduction is zero whereas its conjugate's odd trace makes the other reduction a unit. Let \(L\) be the least common multiple of the three subfield orders. It equals \((n-2)(n-1)\) for even \(n\), and \(2(n-2)(n-1)\) for odd \(n\). The order of \(\mathfrak P\) is a multiple of \(L\) by norms down. It divides \(2L\): the three extended subfield norm ideals have product \((2)\mathfrak P^2\), and each raised to \(L\) is principal in \(K\).

## Distinguishing \(L\) and \(2L\)

A generator of \(\mathfrak P^{2L}\) is the product of the appropriate powers of the \(\alpha_i\) divided by \(2^L\). For a quadratic element \(\alpha\) of positive norm \(w^2\), the identity \((\alpha+w)^2=\alpha(\operatorname{Tr}\alpha+2w)\) determines its square class whenever the displayed factors are nonzero. Thus \(\alpha_3\) is already a square in \(K\), because its trace plus twice the square root of its norm is \(1+2^n=v^2\).

For odd \(n\), the exponents on \(\alpha_1,\alpha_2\) are \(L/(n-2)=2(n-1)\), which is even. The power \(2^L\) is also a square. The generator is therefore square, which forces \(\mathfrak P^L\) to be principal. Its order is \(L=2(n-2)(n-1)\).

For even \(n\), the exponent on \(\alpha_1\) is \(n-1\), odd, and the exponent on \(\alpha_2\) is \(2(n-1)\), even. The square class of the generator is consequently that of \(\alpha_1\), namely \(A+1\) by the same norm identity. This class is not a square even up to a unit of \(K\), as follows.

The only roots of unity in \(K\) are \(\pm1\). Indeed its imaginary quadratic subfields have radicands congruent to 1 modulo 8, so neither contains \(i\) or \(\sqrt{-3}\); the only other possible quartic cyclotomic field without those quadratic subfields would be cyclic, not biquadratic. For any unit \(\epsilon\), \(\epsilon/\bar\epsilon\) is a root of unity by Kronecker, since all of its conjugates have absolute value 1. If this ratio were \(-1\), then \(\epsilon^2\) would be a totally negative real unit. The real subfield has a [fundamental unit of norm \(-1\)](dyadic-squarefree-kernel-class-order.md), so its totally negative units are negative squares of units. This would put \(i\) in \(K\), impossible. Thus all units of \(K\) are real.

If \(A+1\) were a square up to such a unit, an odd power of the real fundamental unit would give mixed signs in the real subfield. But the square of an element of this CM field, if real, is either totally positive or totally negative: the element is fixed or negated by conjugation. Thus the unit's exponent must be even and one of \(\pm(A+1)\) would have to be a square in \(K\). The squarefree core of \(A+1\) is a nontrivial proper divisor of \(D_-\), since \(A-1,A+1\) are coprime nonsquares for large powers of two \(A\). The only square case follows from \((x-1)(x+1)=A\) and gives \(A=8\). The core is not supported on \(D_+\). Neither sign of this rational square class is among the three quadratic subfields of \(K\), so neither is a square there. Hence \(\mathfrak P^L\) is nonprincipal, and the order is \(2L=2(n-2)(n-1)\).

## Several successive dyadic layers

For fixed \(k\), adjoining \(\sqrt{-D_-(n)}\) and all \(\sqrt{D_+(2^j n)}\), \(0\le j\le k\), produces a multiquadratic field: the underlying shifted powers in those radicals are pairwise coprime and each kernel is nontrivial for large \(n\). It contains the joint fields at \(2^j n\), since the minus side at that exponent factors into the initial minus side and the preceding plus sides. By norms, the order of a prime over 2 in the larger field is divisible by the least common multiple of the corresponding joint orders. This is \(\gg_k n^{k+2}\): it is divisible by the least common multiple of \(n-2\) and the \(k+1\) numbers \(2^j n-1\), whose pairwise gcds are bounded by nonzero constants depending only on \(k\). Again, all statements concern the parity kernels and do not presume either sign squarefree.

*AI-assisted proof note. The abc hypothesis is used for the two imaginary subfield norms; the statement does not settle any fixed-shift squarefree-infinitude question.*
