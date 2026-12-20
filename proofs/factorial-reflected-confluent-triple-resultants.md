# A shared resultant for reflected factorial square triples

*AI-assisted proof note. The statements constrain several physical rows sharing one prime power. They do not exclude a singleton square divisor.*

Fix a nonzero integer \(c\), an odd prime \(p\nmid c\), and positive even gaps \(a,b\). A triple of order \((a,b)\) means three physical rows \(x,x+a,x+a+b\) in \([0,p-1]\) at which \(p^d\mid n!+c\), for \(d\ge2\). Define
\[
 P_h(T)=\prod_{j=1}^h(T+j),\quad H=a+b,\qquad
 R=\operatorname{Res}\big(P_a(T)-1,\ P_b(T+a)-1\big).
\]
For \(a\ne b\) let \(m\) be the number of triples of either order \((a,b)\) or \((b,a)\). For \(a=b\) let \(m\) be **twice** the number of physical triples of that order. Then
\[
 v_p(R)\ge (d-\tfrac12)m.
 \tag{1}
\]
For fixed \(|c|\ge2\) and \(p>c^2+1\), the stronger \(v_p(R)\ge dm\) holds. This strengthening also holds if only even starting indices are counted, for any fixed \(c\). These are refinements of the [signed triple-resultant method](factorial-average-residue-multiplicity-resultants.md) and [reflected spacing arguments](factorial-global-mirrored-square-spacing.md).

## Reflection and colliding evaluation nodes

Both transfer polynomials vanish modulo \(p^d\) at the start \(x\) of a physical triple of the first order, by dividing out the invertible factorial values. The even gap lengths make the formal reflection \(T\mapsto-1-H-T\) interchange the two factor blocks of the swapped order without a sign change. Thus a physical start \(y\) of the second order gives the evaluation node \(-1-H-y\) for the **same** resultant. The argument applies both ways even when \(a=b\): then use the physical list and its reflected copy.

The two lists are injective separately modulo \(p\), and a collision between the lists consists of the two different integers \(x,z\), with \(x=p+z\): the physical \(x\) is in \([0,p-1-H]\) and the reflected \(z\) in \([-p,-1-H]\). Give a single residue class its evaluation row; at a double class use evaluation at \(x\) and the divided-difference row
\[
                     f\longmapsto (f(x)-f(z))/p .
\]
On the image of the Sylvester coefficient map \((u,v)\mapsto u(P_a-1)+v(P_b(T+a)-1)\), these rows are divisible by \(p^d\) and \(p^{d-1}\), respectively, since both evaluations of each image polynomial vanish modulo \(p^d\). The row functionals reduce modulo \(p\) to evaluations and first derivatives at distinct residue classes. They are independent by Hermite interpolation over \(\mathbb F_p\). Indeed the total number of specified functionals is at most \(a+b\): each occupied class is a root in both monic reductions, and a double class has both derivatives zero modulo \(p\) by the divided-difference condition and \(d\ge2\). Complete the coordinate rows to an invertible change of basis over \(\mathbb Z_p\). If there are \(D\) double classes, the result is \(v_p(R)\ge dm-D\), proving (1). With variable depths, a double class of depths \(d_1,d_2\) instead costs \(d_1+d_2-1\) by evaluating the deeper node and dividing the difference.

If a double class exists, the physical endpoints \(x\) and \(y+H\) sum to \(p-1\), and both have factorial residue \(-c\). Wilson's congruence gives \(x!(p-1-x)!\equiv(-1)^{x+1}\pmod p\). Hence \(c^2\equiv(-1)^{x+1}\pmod p\), impossible when \(|c|\ge2\) and \(p>c^2+1\). For a unit shift a collision requires both starts odd, since \(H\) is even.

## Explicit spans and the shared budget

The resultant is nonzero. If both gaps are at least three, on either side of the line \(\Re T=-a-1/2\), one of the products has absolute value at least \((1/2)(3/2)(5/2)>1\). If \(a=2\), the two roots are \((-3\pm\sqrt5)/2\). At the larger root every factor in the right block exceeds 1. At the smaller root the right product for \(b=2\) is positive and less than 1; for \(b=3\) it exceeds 1 and it then increases with \(b\). For \(b=2\) use the even-gap reflection. Consequently
\[
                  \log |R|\le ab\log(2H+1)+O(a),
\]
by evaluating the second monic polynomial at the roots of the first, which all have modulus at most \(a+1\). For fixed depth \(d\), if both orders occur, the lower bound \(\log |R|\ge(2d-1)\log p\) from (1) forces
\[
                H\ge (\sqrt{8(2d-1)}-o(1))\sqrt{\log p/\log\log p}.
\]
If the two evaluation residues are distinct, the constant is \(\sqrt{16d}\), in particular \(\sqrt{32}\) for squares. The latter bound also holds for a **single** equal-even-gap triple for any fixed \(c\). Its own reflection could collide only at \(x=(p-1-2a)/2\). Then \(p\) divides the nonzero integer \((2a-1)!!-2^a\) (the first term is odd and the second even), whose log size is \(O(a\log(2a))\). This is impossible on the scale under consideration. The two distinct residues then force \(p^{2d}\mid R\).


There is a separate larger exclusion on the exact midpoint itself. A single equal-even-gap square triple cannot have its middle row at \((p-1)/2\) if \(a\le(1/2-\varepsilon)\log p\), for fixed \(\varepsilon>0\) and sufficiently large \(p\). Indeed its two reflected evaluation nodes differ by \(p\), giving \(P_a'(x)\equiv0\pmod p\). At \(x\equiv-a-\tfrac12\) and \(P_a(x)\equiv1\), logarithmic differentiation gives
\[
          -2\sum_{j=1}^a\frac1{2j-1}\equiv0\pmod p.
\]
The positive rational sum has denominator dividing \(L=\operatorname{lcm}(1,3,\ldots,2a-1)\); its numerator with denominator \(L\) is positive and \(O(L\log(2a))\). The prime number theorem gives \(\log L\le\psi(2a)=(2+o(1))a\), so the numerator is strictly between 0 and \(p\) throughout the stated range. Also \(p\nmid L\). Thus the required derivative congruence is impossible. This uses the derivative condition at the exact midpoint, rather than only the smaller product-size test used for the span bound.

For distinct gaps \(a,b\), summing (1) over primes above \(P\) bounds the pooled triple count by \(\log|R|/((d-\tfrac12)\log P)\), versus \(2\log|R|/(d\log P)\) from charging to two ordered resultants. When collisions are excluded, the bound is \(\log|R|/(d\log P)\). Thus pooling improves this even-gap part of the counting budget by at least a factor \(d/(2d-1)\), or a factor \(1/2\) in the collision-free case. It leaves odd-gap triples and single square owners unrestricted.
