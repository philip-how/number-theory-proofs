# The exact dyadic ideal order in the joint square-kernel field

For every \(n\ge4\), write
\[
 2^n-1=s_-^2D_-,\qquad 2^n+1=s_+^2D_+
\]
with \(D_-,D_+\) squarefree and positive. In the biquadratic field
\(K=\mathbb Q(\sqrt{-D_-},\sqrt{D_+})\), each prime over 2 has **exact ideal class order**
\[
                           2(n-2)(n-1).
\]
The sole exception is \(n=6\), when the exact order is 20. The result is unconditional. Neither sign is assumed squarefree. The class order therefore cannot by itself distinguish an isolated Wieferich square from a squarefree row.

## Subfields and the possible orders

The two odd factors \(2^n-1\) and \(2^n+1\) are coprime. We have \(D_-\equiv7\bmod8\) and \(D_+\equiv1\bmod8\), so 2 splits in each quadratic subfield and in \(K\). Both kernels exceed one for \(n\ge4\).

Put \(u=s_-\sqrt{-D_-}\), \(v=s_+\sqrt{D_+}\), and
\[
                  \alpha_1=(1+u)/2,\qquad \alpha_3=(1+uv)/2.
\]
The two imaginary subfields have exactly the parity kernels of \(2^n-1\) and \(2^{2n}-1\), respectively. The [unconditional imaginary dyadic order theorem](dyadic-kernels-golden-layer-certificates.md#exact-imaginary-dyadic-order-for-the-minus-rows) gives their orders \(n-2\) and \(2n-2\), except that the first is 1 at \(n=6\). The displayed elements generate the selected subfield prime to the candidate exponents by their norms and odd traces. We treat \(n=6\) separately below.

When \(n\) is even, put \(A=2^{n/2}\), \(m=n/2-1\), and \(\alpha_2=(A+1-v)/2\) in the real subfield. Its norm is \(2^m\), so the real dyadic order divides \(m\). The [exact real order](dyadic-class-order-certificates.md) is not needed here. When \(n\) is odd use \(\alpha_2=(1-v)/2\) of norm \(-2^{n-2}\), which shows that the real order divides \(n-2\).

Fix one prime \(\mathfrak P\) above 2 in \(K\), and align the signs of \(u,v\) so that \(u\equiv-1\) and \(v\equiv1\bmod4\) at this prime. Each \(\alpha_i\) then selects the prime below \(\mathfrak P\) in its subfield: its reduction is zero whereas its conjugate's odd trace makes the other reduction a unit. Let \(L\) be the least common multiple of the three subfield orders. It equals \((n-2)(n-1)\) for even \(n\), and \(2(n-2)(n-1)\) for odd \(n\). The order of \(\mathfrak P\) is a multiple of \(L\) by norms down. It divides \(2L\): the three extended subfield norm ideals have product \((2)\mathfrak P^2\), and each raised to \(L\) is principal in \(K\).

## Distinguishing \(L\) and \(2L\)

A generator of \(\mathfrak P^{2L}\) is the product of the appropriate powers of the \(\alpha_i\) divided by \(2^L\). For a quadratic element \(\alpha\) of positive norm \(w^2\), the identity \((\alpha+w)^2=\alpha(\operatorname{Tr}\alpha+2w)\) determines its square class whenever the displayed factors are nonzero. Thus \(\alpha_3\) is already a square in \(K\), because its trace plus twice the square root of its norm is \(1+2^n=v^2\).

For odd \(n\), the exponents on \(\alpha_1,\alpha_2\) are \(L/(n-2)=2(n-1)\), which is even. The denominator \(2^L\) is also a square. The generator is therefore square, which forces \(\mathfrak P^L\) to be principal. Its order is \(L=2(n-2)(n-1)\).

For even \(n\), the exponent on \(\alpha_1\) is \(n-1\), odd, and the exponent on \(\alpha_2\) is \(2(n-1)\), even. The square class of the generator is consequently that of \(\alpha_1\), namely \(A+1\) by the same norm identity. This class is not a square even up to a unit of \(K\), as follows.

The only roots of unity in \(K\) are \(\pm1\). Indeed its imaginary quadratic subfields have radicands congruent to 1 modulo 8, so neither contains \(i\) or \(\sqrt{-3}\); the only other possible quartic cyclotomic field without those quadratic subfields would be cyclic, not biquadratic. For any unit \(\epsilon\), \(\epsilon/\bar\epsilon\) is a root of unity by Kronecker, since all of its conjugates have absolute value 1. If this ratio were \(-1\), then \(\epsilon^2\) would be a totally negative real unit. The real subfield has a [fundamental unit of norm \(-1\)](dyadic-squarefree-kernel-class-order.md), so its totally negative units are negative squares of units. This would put \(i\) in \(K\), impossible. Thus all units of \(K\) are real.

If \(A+1\) were a square up to such a unit, an odd power of the real fundamental unit would give mixed signs in the real subfield. But the square of an element of this CM field, if real, is either totally positive or totally negative: the element is fixed or negated by conjugation. Thus the unit's exponent must be even and one of \(\pm(A+1)\) would have to be a square in \(K\). The squarefree core of \(A+1\) is a nontrivial proper divisor of \(D_-\), since \(A-1,A+1\) are coprime nonsquares for powers of two \(A\ge4\) other than \(A=8\). The only square case follows from \((x-1)(x+1)=A\) and gives \(A=8\). The core is not supported on \(D_+\). Neither sign of this rational square class is among the three quadratic subfields of \(K\), so neither is a square there. Hence \(\mathfrak P^L\) is nonprincipal, and the order is \(2L=2(n-2)(n-1)\).

## The small exception

At \(n=6\), the squarefree kernels are \(7,65\), and the subfield ideal orders are \(1,2,10\). Thus \(L=10\). For the first subfield choose the sign of \((1+\sqrt{-7})/2\) that selects the given prime; its exponent in the product generator is 10, hence even. The \(\alpha_3\) factor is a square as before. The middle element is \(\alpha_2=(9-\sqrt{65})/2\) with norm \(4\). Its exponent is 5, and its rational square class is \(\operatorname{Tr}\alpha_2+4=13\). The same real-unit argument applies, using the real unit \(8+\sqrt{65}\) of norm \(-1\); neither \(13\) nor \(-13\) is a square in \(\mathbb Q(\sqrt{-7},\sqrt{65})\). The order is therefore \(2L=20\).

## Several successive dyadic layers

For fixed \(k\), adjoining \(\sqrt{-D_-(n)}\) and all \(\sqrt{D_+(2^j n)}\), \(0\le j\le k\), produces a multiquadratic field: the underlying shifted powers in those radicals are pairwise coprime and each kernel is nontrivial for large \(n\). It contains the joint fields at \(2^j n\), since the minus side at that exponent factors into the initial minus side and the preceding plus sides. By norms, the order of a prime over 2 in the larger field is divisible by the least common multiple of the corresponding joint orders. This is \(\gg_k n^{k+2}\): it is divisible by the least common multiple of \(n-2\) and the \(k+1\) numbers \(2^j n-1\), whose pairwise gcds are bounded by nonzero constants depending only on \(k\). Again, all statements concern the parity kernels and do not presume either sign squarefree.

*AI-assisted proof note. The earlier abc hypothesis is removed by the exact imaginary orders. This does not settle any fixed-shift squarefree-infinitude question.*

### Order of the subgroup generated by all primes over 2

In the same multiquadratic field the subgroup generated by all dyadic prime classes has size $\gg_k n^{2k+3}$ for even $n$, and $\gg_k n^{2k+2}$ for odd $n$. Take norms to all $k+2$ imaginary quadratic subfields with minus kernels at $2^j n$, $0\le j\le k+1$, and to the real plus subfields with even exponents $2^j n$, $0\le j\le k$. All these subfields are distinct, and their dyadic orders grow linearly with $n$ by the exact real and imaginary results. Index the primes over 2 by the elements of the multiquadratic Galois group $G$. In each norm coordinate the images of those prime classes are the generator times the signs of the corresponding distinct quadratic character of $G$. By orthogonality, the integer span of the sign columns contains $|G|$ times every coordinate vector (sum the columns weighted by the desired character). After reduction modulo the subfield orders, the image thus has index at most $|G|$ to the power of the number of coordinates in their direct product. The product's size gives the claimed lower bounds.
