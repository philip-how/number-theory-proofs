# A pointwise parity-kernel bound for odd composite exponents

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

For every odd composite \(n\), in either sign,
\[
 \operatorname{sf}(2^n\pm1)\gg n^3,
\]
with an absolute constant; here \(\operatorname{sf}\) is the product of the primes with **odd valuation**. In particular every square divisor \(b^2\) leaves a cofactor at least as large as this parity kernel. The bound does not exclude a prime square of intermediate size.

We use the [quadratic parity-kernel bound for individual prime-power layers](dyadic-layer-jacobi-kernel-height.md), [Granville's primitive odd-valuation theorem](https://arxiv.org/pdf/1212.6306#page=2), and the elementary LTE transfer between a layer and the whole term. Write \(C_d=\Phi_d(2)\) in the minus case and \(C_d=\Phi_{2d}(2)\) in the plus case, for odd \(d\).

## A top-layer character calculation for semiprimes

Let \(n=rt\), with odd primes \(r<t\) both sufficiently large. We need the estimate \(\operatorname{sf}(C_{rt})\gg (rt)^2\) when either \(t/r\) exceeds a sufficiently large absolute constant, or \(t=kr+1\) with \(k\) restricted to a fixed finite set. Here is a proof also covering the exact affine relation.

Use the [Jacobi correlations and completion for individual layers](dyadic-layer-jacobi-kernel-height.md). At \(N=rt\) with \(s=0\), in either sign the correlation for a fixed odd test multiplier \(m\) is, as \(y\) runs over units modulo \(N\),
\[
 f_m(y/N)f_m(r y/N)f_m(t y/N),
 \qquad f_m(z)=(-1)^{\operatorname{round}(m\langle z\rangle)}.
\]
Here \(\langle z\rangle\) is the centered fractional part, and the single-factor seed has constant correlation one. In the plus sign the odd representative of the testing exponent gives exactly one representative of each unit modulo \(N\). The omitted nonunits have proportion \(O(1/r)\).

For \(t/r\) sufficiently large, approximate \(f_3\) in \(L^1(\mathbb R/\mathbb Z)\) by a bounded Fejér polynomial of fixed degree \(K\), as in the layer proof. Each projected grid has at least \(r\) points, so the approximation error on the grid is also small for large \(r\). With \(t>2Kr\) and \(r>2K\) there is no nonzero relation \(a+br+ct=0\) for \(|a|,|b|,|c|\le K\), and a bounded such frequency cannot be a nonzero multiple of \(rt\). The mean therefore tends close to the cube of the nonzero mean of \(f_3\) and is bounded away from zero.

For fixed \(k\), \(t=kr+1\) instead gives the limiting correlation
\[
 I_{m,k}=\int_0^1\int_0^1 f_m(x) f_m(z) f_m(x+kz)\,dx\,dz .
\]
Indeed the same approximation reduces this to bounded Fourier frequencies \(a+br+ct=(a+c)+(b+kc)r\), which vanish for large \(r\) exactly when both coefficients vanish. The same equations specify the constant Fourier term of the two-variable product. The finitely many discontinuities give convergent grid means of the approximation error.

As \(r,t\) are odd, \(k\) is even. For \(m=3\), the centered interval where \(f_3=1\) has length \(1/3\); its autocorrelation is \(C(z)=-1/3+4(1/3-\|z\|)_+\), where \(\|z\|\) is distance to an integer. It has mean \(1/9\), and \(I_{3,k}=4k^{-1}\int_0^{k/6}C(z)\,dz-1/9\). Integrating gives
\[
 I_{3,k}=
 \begin{cases}
  -1/27,&k\equiv0\bmod6,\\
  (8-k)/(27k),&k\equiv2\bmod6,\\
  -(k+8)/(27k),&k\equiv4\bmod6 .
 \end{cases}
\]
The only zero is \(k=8\); here \(I_{7,8}=-1/49\). For an exact check let \(f_j\), \(0\le j<14\), be the constant cell values
\((1,-1,-1,1,1,-1,-1,-1,-1,1,1,-1,-1,1)\).
Put \(A_i=\sum_{j=0}^{13}f_j f_{j+i\bmod14}\). The continuous autocorrelation interpolates linearly between \(A_i/14\) at \(i/14\). The numerator \(\sum_{j=0}^{111}f_{\lfloor j/8\rfloor}(A_{j\bmod14}+A_{(j+1)\bmod14})=-64\) over denominator \(2\cdot14^2\cdot 8\) gives the stated value. Constants can be fixed uniformly for any finite set of \(k\)'s.

In both cases the raw correlation has magnitude \(\gg rt\). If the layer has two primitive odd-valuation primes then its quadratic bound is immediate from their sizes. Otherwise, Granville gives one primitive odd-valuation prime, and LTE permits at most one imprimitive prime (at this index it can only be \(t\)). Completing the character sum over the parity kernel as in the cited layer proof costs \(O_m(\sqrt{\operatorname{sf}(C_{rt})})\), proving the quadratic estimate. The bounded test multipliers are coprime to the large \(r,t\); no growing Weil loss appears.

## Transfer to the whole term

For \(n=rt\), the prime layer at \(t\) supplies \(\gg t^2\), all of which transfers, since primitive primes there exceed \(t\); any exceptional imprimitive factor at a small prime layer costs at most a fixed factor. The layer at \(r\) supplies \(\gg r^2\), and the only nonconstant loss can occur when its odd-valuation prime \(t\) is canceled in the whole term. If there is no such loss, Granville's primitive top coordinate supplies another factor \(>n\), giving \(\gg n^3\).

If \(r\) is bounded, the \(t\)-layer and the top primitive coordinate alone give \(\gg n^3\) with a constant uniform over that bounded range. Otherwise the loss of \(t\) implies its order is \(r\) or \(2r\) as appropriate, so \(t=kr+1\). When \(t/r\) is large use the separated correlation above; when bounded use the affine correlation over the resulting finite set of \(k\)'s. Both give raw correlation \(\gg n\).

In this loss case one needs a **primitive** kernel bound, not just the whole top-layer kernel bound, because its imprimitive \(t\) cancels. If there are two primitive odd-valuation primes, their product is already \(>n^2\). Otherwise the top parity kernel is \(tq\), where \(q\) is the unique primitive odd-valuation prime. Write the testing exponents as \(a=1+2i\), \(i\bmod n\), including in the minus sign since \(n\) is odd. On this progression the \(t\)-character
\[
 i\longmapsto \chi_t\!\left(P_m(2^{1+2i})\right)
\]
has period \(r\), because \(2^2\) has order \(r\) modulo \(t\) in either sign. Expand it on \(\mathbb Z/r\mathbb Z\) with normalized Fourier coefficients. Their absolute sum is at most \(\sqrt r\) by Parseval and Cauchy–Schwarz, since the function has modulus at most one. Each Fourier mode defines a multiplicative twist on the order-\(n\) orbit of \(2^2\bmod q\). Removing nonunits of \(a\bmod n\) by inclusion–exclusion divides the sums into at most four subgroup cosets; on each, complete the twist to the multiplicative characters modulo \(q\) as in the layer proof. Weil's bound is \(O_m(\sqrt q)\) for each completed sum. Consequently the raw correlation is \(O_m(\sqrt{rq})\), and \(q\gg n^2/r\).

The \(t\) layer contributes \(\gg t^2\), and the surviving part of the \(r\) layer contributes \(\gg r^2/t\), whether or not this lower bound is less than one. The distinct remaining primitive ranks transfer unchanged. Their product is
\[
 \gg (n^2/r)\,t^2\,(r^2/t)=n^3.
\]

For \(n=r^j\), \(j\ge2\), use the largest two prime-power layers. Remove any imprimitive \(3\) in the plus sign at a fixed cost per layer; primitive primes there cannot divide \(n\). The product is \(\gg n^2(n/r)^2\ge n^3\).

For \(n=p^2q\), with distinct odd primes \(p,q\), if \(q=O(p)\) the \(p^2\) layer's quadratic estimate and the primitive \(pq,n\) layers already contribute \(\gg p^7q^2\gg n^3\). In that range a sufficiently large \(p\) makes \(q<p^2\), so \(q\) cannot be a primitive prime of the \(p^2\) layer. If \(q/p\) exceeds the required separation constant, apply the separated estimate to \(pq\). When \(p\) is bounded, the \(q\) layer and primitive \(pq,n\) coordinates instead give \(\gg p^3q^4\gg n^3\) outside a bounded range. For unbounded \(p\), if the \(pq\) layer has no imprimitive \(q\), the \(pq,q,n\) layers supply \(\gg p^4q^5\ge n^3\). If it does have this imprimitive factor, the order of \(q\) is \(p\) or \(2p\), so \(q\) cannot be a primitive prime of \(C_{p^2}\). Use the clean \(p^2\) layer as well, and remove the one imprimitive \(q\) from \(C_{pq}\). This gives \(\gg p^4\cdot (pq)^2/q\cdot q^2\cdot n=\gg p^8q^4\ge n^3\).

All remaining odd composite \(n\) have at least eight divisors. The four largest divisors \(d\) are at least \(\sqrt n\); each provides a primitive odd-valuation prime \(p_d>d\) with \(p_d d>n\), so all transfer. Their product is \(n^4\) divided by the product of the four smallest divisors. The latter product is at most \(n\): for at least three prime factors use \(1,p,q,r\) with distinct primes; for two prime factors, use \(1,p,p^2,q\) when the exponent of \(p\) is at least three, or \(1,p,q,pq\) when both exponents are at least two (interchange \(p,q\) as needed). Thus these four factors contribute at least \(n^3\). The finite low-rank exceptions in Granville's theorem or the comparisons above are absorbed by the absolute implied constant.

## The same cubic bound for a class of signed binary powers

The argument also gives
\[
 \operatorname{sf}(A^n\pm B^n)\gg_{A,B} n^3 \qquad(n\text{ odd composite})
\]
for fixed coprime positive integers \(A>B\) with \(A\equiv2\bmod4\) and \(B\) an odd square. In particular it applies to every fixed base \(A\equiv2\bmod4\) when \(B=1\).

To verify the character step, put \(R_j=(A^j-B^j)/(A-B)\). For \(j>1\), \(R_j\equiv3\bmod4\). If \(m=qn+r\), then \(R_m\equiv B^{qn}R_r\bmod R_n\), and the multiplier is a unit square. Jacobi reciprocity therefore gives the same Euclidean-sign formula for \((R_a/R_j)\), \((a,j)=1\), as for the binary Mersenne numbers. Dividing the identity at \(2a\) by that at \(a\) gives the same centered-inverse parity formula for \(((A^a+B^a)/R_j)\) with \(j\) odd. For the plus correlations use \(B^a-A^a=-(A-B)R_a\). For odd \(N>1\), the denominator \(A^N+B^N\) is \(1\bmod4\), and the extra Jacobi symbol of \(A-B\) equals \((2/(A-B))\) by reducing \(A^N+B^N\equiv2B^N\bmod A-B\). It is independent of \(a\), so cancels from the correlation. The seed correlation is constant one because \(A\equiv-B\bmod A+B\) and \(a\) is odd. Thus all the odd-index correlation means used above are identical. The Weil completion now uses the orbit of \(A/B\bmod p\); the factors \(B^a\) in the tests are squares and do not change any symbol.

For primitive odd-valuation primes, apply [Granville's Theorem 3](https://arxiv.org/pdf/1212.6306#page=3) to the recurrence with parameters \(A+B,-AB\) and discriminant \((A-B)^2>0\). All large ranks used above have such a prime, with exact order for \(A/B\). The few bounded ranks can be omitted at a fixed cost. The transfer rules for homogeneous cyclotomic factors follow from the same LTE calculation. Any imprimitive prime coming from the seed (order one or two) divides the fixed integer \(A-B\) or \(A+B\), respectively, so removing it from a prime-power layer costs at most a fixed factor. All nonseed rank transfers and the short-period Fourier completion then apply unchanged. A primitive prime of the minus layers never divides the fixed multiplier \(A-B\).
