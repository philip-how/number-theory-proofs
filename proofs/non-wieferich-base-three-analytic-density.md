# Base-3 non-Wieferich primes have lower density above 3.0867%

*AI-assisted proof note. A 2-adic divisibility argument for a block of the truncated determinant improves the separate [2.6754% bound](non-wieferich-base-three-truncated-density.md). It does not resolve Erdős #1102.*

We retain the same matrix \(K\) from the asymmetric base-3 argument with endpoints \(z=1/2,3/4\). Use all class-zero indices through \(n\) and truncate the nonzero classes at \(\alpha n\), now with \(\alpha=18/25\). Put \(m=(1+\alpha)/3=43/75\). The same real Schur argument gives a nonzero determinant of dimension \(mn+O(1)\) and logarithmic real height \(O(n\log n)\). We first give a 2-adic credit which does not require the matrix to be invertible modulo any auxiliary prime.

## Analytic class-zero kernel in \(\mathbb Z_2\)

For \(a=3b\) and a fixed endpoint \(z\), the class-zero boundary sum \(F_{a,1}(z)\) is
\[
 \sum_{j=1}^{b}\frac1{3j-z}+\sum_{j=0}^{b-1}\frac1{3j+z}
 =\sum_{k\ge0}z^{-k-1}3^k
   \left((-1)^k\sum_{j=0}^{b-1}j^k-\sum_{j=1}^b j^k\right).
\]
The series on the right gives an even analytic function of \(b\) on \(\mathbb Z_2\). For even \(k\ge2\) the bracket is \(-b^k\) (the \(k=0\) bracket is zero). For odd \(k\), Faulhaber's formula gives the negative of the even power-sum polynomial \(2\sum_{j=0}^{b-1}j^k+b^k\); the \(B_1\) term cancels. If \(d=-v_2(z)>0\), the coefficient of \(b^{2j}\) from \(k=2j-1\) has valuation \(2dj+1-v_2(2j)\). In every higher odd degree \(k\) its valuation is at least \(d(k+1)-v_2(2j)\): the coefficient contains \(2B_{k+1-2j}\binom{k}{2j-1}/(2j)\) up to sign. The denominator bound \(v_2(B_i)\ge-1\) follows directly by induction from \(B(2t)(1+e^t)=2B(t)\) for \(B(t)=t/(e^t-1)\). The even term, if present, also has larger valuation. These estimates justify convergence and differentiation on the closed unit disk, and give the exact leading valuation above.

Changing from \(b\) to \(a=3b\) uses a 2-adic unit. In the endpoint difference, \(d=1\) for \(z=1/2\) dominates \(d=2\) for \(z=3/4\). Therefore the zero-class function has
\[
 J_1(a)=\sum_{j\ge1}c_j a^{2j},\qquad v_2(c_j)=2j-v_2(j).
\]
Also \(J_1'(a)=-J_2(a)\) on the actual zero-class indices: differentiate
\(F_{a+3,1}(z)-F_{a,1}(z)=(a+3-z)^{-1}+(a+z)^{-1}\) in its analytic extension and compare with the \(F_2\) recurrence. Both sides have the corresponding initial value zero for the derivative, by evenness and \(F_{0,2}=0\). Consequently the class-zero block, **including its diagonal**, has the divided-difference expansion
\[
 K_{ab}=-2a\sum_{i,j\ge0}c_{i+j+1}(a^2)^i(b^2)^j .
\]

## Minor valuation and determinant credit

In a \(k\times k\) minor of this zero block apply Cauchy–Binet twice to finite truncations of the convergent kernel. A coefficient minor on distinct exponent lists \(i_1,\dots,i_k\) and \(j_1,\dots,j_k\) has valuation at least \(2k^2-O(k\log k)\), uniformly in the lists. Indeed \(2t-\log_2t\ge(2-1/k)t-O(\log k)\) for \(t\ge1\), and the two exponent sums are each at least \(k(k-1)/2\). Each of the two evaluation determinants also contains the Vandermonde factor in the corresponding squared row or column indices, because the exponent polynomials are alternating with integer coefficients.

Let \(N_\ell\) be the number of square classes modulo \(2^\ell\). For any \(k\) squared integers the number of colliding pairs modulo \(2^\ell\) is at least \(k^2/(2N_\ell)-k/2\). Thus the two Vandermondes add at least \(k^2\sum_{\ell=1}^{12}1/N_\ell-12k\). We use \(N_0=1,N_1=N_2=2\), and \(N_\ell=2^{\ell-3}+N_{\ell-2}\) for \(\ell\ge3\) by separating odd and even squares. The limits of the truncated determinants keep this uniform divisibility.

Every term in a block Laplace expansion of the whole determinant contains a zero-class minor of order at least \((1-\alpha)n/3-O(1)\): at most \(\alpha n/3+O(1)\) zero-class rows can use nonzero columns. All other factors can be made integral at 2 at total cost \(O(n\log n)\), since the endpoint sums have odd denominators and off-diagonal gaps have valuations \(O(\log n)\). Odd-prime scalers are 2-adic units. Hence, in the global integer height budget, one may count the additional valuation
\[
 v_2(\det)\ \ge\
 \left(2+\sum_{\ell=1}^{12}\frac1{N_\ell}\right)
 \frac{(1-\alpha)^2}{9}\, n^2-o(n^2).
\]
Numerically the coefficient of \(n^2\) here is \(0.0339508150\ldots\). Multiplication by \(\log2\) converts it to the prime-log budget.

## Remaining budget and exact extraction

Recompute the [truncation profile and local clearing certificate](non-wieferich-base-three-truncated-density.md) at \(\alpha=18/25\). The same pivot cancellation applies: an unaliased high zero-class index occurs only for \(p/n>2\alpha\), so \(p/2<a\le n<3p/4\) and lies in the support window. The high-prime deficiency profile is \(u/2-1/3\) on \((1,4/3)\), \(u/4\) on \([4/3,1+\alpha)\), \(m-u/12\) on \([1+\alpha,12m)\), and zero otherwise. Its integral is \(1.3403111111\ldots\), and the scaler cost is \(0.3439555555\ldots\). The low-prime cost on \([1/32,1]\) is at most \(0.9157259897\ldots\) using 270 breakpoints and 352 exact rational rank templates; below \(1/32\) take the uniform budget \(2m/32\). The 2-adic credit raises the net surplus to above \(0.06832914\).

The [exact certificate](../checks/base_three_analytic_density.js) recomputes these integrals with rational arithmetic and uses fifteen dilation scales with the same capacity-excess and tail bound as the previous truncated proof. It verifies a lower relative natural density above \(0.030867\). This is a one-sided unconditional bound for base 3, not a stated exact density or an implication about individual fixed-shift squarefree rows.
