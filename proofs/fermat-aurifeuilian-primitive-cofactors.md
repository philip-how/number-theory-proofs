# Perfect powers and actual squares in the split \(2^{2r}+1\) layers

*AI-assisted proof note. This rules out a one-prime obstruction in a specified split layer; a square accompanied by another primitive factor remains possible.*

For \(z=2^h\) with \(h\ge3\), neither integer
\[
                    A_\pm=z^2+(z\pm1)^2
\]
is a perfect power of exponent at least two.

For an odd exponent \(k\ge3\), the Gaussian integers \(z+i(z\pm1)\) and its conjugate are coprime: a common factor divides \(2z\) and \(2(z\pm1)\), and their norm is odd. If the norm \(A_\pm\) were a \(k\)-th power, unique factorization in \(\mathbb Z[i]\) would give \(z+i(z\pm1)=(a+ib)^k\), absorbing the unit because \(k\) is odd. Reduction modulo 2 forces \(a\) even, \(b\) odd. The real part divided by \(a\) is an odd integer, since its last binomial term is \(\pm k b^{k-1}\) and all other terms contain an even power of \(a\). Also \(a\ne0\). Thus \(|a|=z\), because the real part is a power of two. This contradicts \(|a+ib|^k\ge z^k>\sqrt{A_\pm}\). If the norm were a square, the primitive Pythagorean triple would give \(z=2uv\), \(z\pm1=|u^2-v^2|\) with coprime positive \(u,v\). Then \(\{u,v\}=\{z/2,1\}\), impossible for \(z\ge8\). Together these exclude every perfect power.

For prime \(r\ge7\), take \(h=(r-1)/2\), so \(A_+A_-=2^{2r}+1\). The two limbs are coprime, since they are odd and their difference is \(4z\). There is one seed factor 5, of valuation one and in just one limb, by LTE. Every other prime factor of either limb has order exactly \(4r\) on base 2: its order divides \(4r\) but not \(2r\), and order four forces the prime 5. Thus any genuine square owner in the seed-free limb must be accompanied by another distinct primitive prime. Otherwise the entire limb would be a perfect power. This is an unconditional pointwise statement for all these prime ranks.

The same conclusion holds for the seed-bearing limb for all sufficiently large \(r\). A single primitive square owner would give \(A_\pm=5p^k\) with \(k\ge2\), and reduction modulo 8 forces \(k\) odd, \(p\equiv5\bmod8\). Then
\[
                    (2z\pm1)^2+1=10p^k
\]
with \(k\ge3\). The effective superelliptic exponent and height bounds of [Bérczes, Evertse and Győry](https://real.mtak.hu/195575/1/1301.7168v1.pdf) give finiteness: they bound the exponent for this fixed polynomial and right-hand constant, and for each remaining odd exponent give a height bound, since the polynomial is separable. No claim of a small cutoff is made. For either limb a bounded square cofactor is likewise effectively finite: write \(z=a t^2\) with \(a\in\{1,2\}\); fixing \(A_\pm/p^2\) then gives a fixed separable quartic with a square value up to a fixed nonzero scalar. The fixed quartic case of the effective height bound applies. The unchecked range is a genuine squared primitive prime with a growing cofactor, not excluded by the perfect-power argument.
