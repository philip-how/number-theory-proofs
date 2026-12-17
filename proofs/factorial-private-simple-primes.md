# Large exact-once primes private to a shifted factorial

Write \(A_n=n!+f(n)\) for a fixed nonzero integer polynomial \(f\). Using the [rational abc statement and its independently checked Lean proof](https://math.mit.edu/~drew/abc/), the following holds:

* Given any \(\varepsilon>0\), for every sufficiently large \(m\) and any one specified earlier row \(n<m\) with \(A_n\ne0\), some prime \(p>(1/2-\varepsilon)m\log m\) divides \(A_m\) exactly once and does not divide \(A_n\). In particular, sufficiently large rows have pairwise distinct squarefree kernels. Any two sufficiently large rows have independent classes modulo \(k\)-th powers for every \(k\ge2\).
* In a block of \(H\le\alpha\sqrt{X/J}\) consecutive indices beginning at \(X\), where \(\alpha<\sqrt2\), take any fixed list of \(J\) distinct nonzero constant shifts. For each entry, there is a prime dividing it exactly once and no other entry, with \(p>(1-\alpha^2/2-\varepsilon)X\log X\) for all sufficiently large \(X\). The same holds for a single polynomial (\(J=1\)). Consequently the whole block has independent classes modulo every \(k\)-th power.

These are statements about simple prime divisors, not about the absence of a separate squared prime. Neither fixed-shift squarefree-infinitude question in Erdős #1102 follows. The proof below uses the cited abc input; it is not a separate Lean formalization.

## Proof

For an entry \(A_{i,n}=n!+f_i(n)\) write \(L_n=\log(n!)\) and \(E_{i,n}=\prod_{v_p(A_{i,n})=1}p\). The shifts range over a fixed finite family. For sufficiently large \(n\), \(A_{i,n}\) is positive and \(f_i(n)\ne0\). Divide the positive abc triple formed by \(n!\), \(|f_i(n)|\), and \(A_{i,n}\) by their common divisor. It loses \(O(\log n)\) from the logarithm of its largest term because the divisor is at most \(|f_i(n)|\). The radical contribution from \(n!\) is \(O(n)\) in logarithmic mass, and that from \(f_i(n)\) is \(O(\log n)\). Thus \(\log\operatorname{rad}(A_{i,n})\ge (1-o(1))L_n\), uniformly in the fixed family. Since a prime outside \(E_{i,n}\) that divides \(A_{i,n}\) has valuation at least two,
\[
\log\operatorname{rad}(A_{i,n})\le
 \tfrac12(\log A_{i,n}+\log E_{i,n}),
 \qquad \log E_{i,n}\ge(1-o(1))L_n.
\]

For distinct entries at \(n\le m\), the gcd divides both \(A_{i,n}\) and
\((m!/n!)f_i(n)-f_j(m)\). Provided the latter is nonzero and \(A_{i,n}\ne0\), this gives
\[
\log\gcd(A_{i,n},A_{j,m})\le
    \min(L_n,L_m-L_n)+O(\log m).                 \tag{1}
\]
For a single polynomial or distinct constants, the latter difference is nonzero for all such pairs with \(m\) large. For a single polynomial this follows for bounded positive \(m-n\) from \(f(m)/f(n)\to1\); for larger gaps, take \(D\ge\deg f\) and use \(m!/n!\ge(m-D)^{D+1}\) when \(m-n>D\), and \(|f(n)|\ge1\) if nonzero. If \(f(n)=0\), the difference is \(-f(m)\ne0\). Distinct constants in the same row differ by a nonzero integer. The same argument extends to finite families of distinct nonzero polynomials if no exact proportional pair is forced by a polynomial identity \(f_j(T)=T(T-1)\cdots(T-h+1)f_i(T-h)\) for \(h\ge1\): for each bounded gap the difference is then a nonzero polynomial, whose finitely many roots are harmless.

For a single specified earlier row, the total logarithmic mass subtracted from \(\log E_{i,m}\) by common primes is at most the right side of (1), which is at most \(L_m/2+O(\log m)\). Hence surviving simple primes have logarithmic mass at least \((1/2-o(1))L_m\). The prime number theorem (\(\sum_{p\le x}\log p\sim x\)) forces one above the claimed cutoff. Its valuation in the larger row is one, and zero in the earlier row, proving distinctness of the squarefree kernels. If both rows are sufficiently large, the smaller has a simple prime as well; the private prime of the larger first forces its exponent in any multiplicative relation to vanish modulo \(k\), then the smaller's simple prime does the same for the other exponent.

In the block, for a fixed entry at \(n\), each competing row index \(m\) contributes at most \(|m-n|\log(X+H)+O(\log(X+H))\) to the upper bound in (1) (with the rows ordered for that bound). Multiply by the \(J\) shifts and sum the distances, which are largest at a block endpoint. The total common-prime log mass per entry is at most
\[
 \frac{JH(H-1)}2\log(X+H)+O(JH\log(X+H)).
\]
This leaves at least \((1-\alpha^2/2-o(1))X\log X\) of logarithmic mass of private simple primes per entry. The prime number theorem again supplies the claimed prime. Looking at that prime in a multiplicative relation forces the corresponding exponent to be zero modulo \(k\), independently for each entry.

The \(n\log n\) scale for the maximum prime factor of \(n!+1\) assuming abc is due to Murty–Wong (see [Erdős #977 and its references](https://www.erdosproblems.com/977)). [Convariance's distinct-prime matching theorem](https://hexagonmath.org/pdf/2612.01395v1) proves an unconditional assignment of distinct divisors on density-one many polynomially shifted rows, without the privacy or exact-once property. The present observation uses a gcd budget to obtain these latter properties on all the stated short blocks.
