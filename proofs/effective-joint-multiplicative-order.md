# Effective joint multiplicative-order bounds

*Research note, 17 December 2026. AI-assisted derivation from the independently checked explicit Vojta and rational abc inequalities. This is not a solution to Erdős #1102.*

Let \(a,b\in\mathbf Q^\times\) be fixed multiplicatively independent bases, and let \(D\) be coprime to the primes in their numerators and denominators. Write \(t_D=|\langle a,b\bmod D\rangle|\), and let all iterated logs below be taken for sufficiently large arguments. There are effective positive constants, depending only on \(a,b\), such that
\[
t_D\gg \log D\,\sqrt{\log_4D}\,
       \max\!\left(\log D,\ \log\frac{D}{\operatorname{rad}D}\,\log_4D\right).
\]
The qualitative divergence \(t_D/(\log D)^2\longrightarrow\infty\) follows from the lattice and \(S\)-unit gcd argument recorded in [Varjú’s notes, Section 5](https://www.dpmms.cam.ac.uk/~pv270/diophantine.pdf), using [Corvaja–Zannier](https://arxiv.org/pdf/math/0311030). The point here is the effective rate and the repeated-modulus term.

## Relation lattice and its first minimum

Put \(\Lambda_D=\{(i,j)\in\mathbf Z^2:a^ib^j\equiv1\bmod D\}\). Its determinant is \(t_D\le D\). Write \(\lambda_1,\lambda_2\) for Euclidean successive minima, so \(t_D\asymp\lambda_1\lambda_2\). Use a Gauss-reduced basis \(v_1,v_2\), of respective lengths comparable to those minima; its matrix has least singular value \(\gg\lambda_1\), by the determinant and the upper bound \(O(\lambda_2)\) on the larger singular value.

For any nonzero relation vector, write \(a^ib^j=A/B\) in lowest terms. Then \(D\mid A-B\ne0\), and \(\log|A-B|\ll\|(i,j)\|\). Thus \(\lambda_1\gg\log D\). Also, the radical of \(AB\) contributes only a bounded logarithm, because the bases are fixed. The [verified effective rational abc inequality](https://math.mit.edu/~drew/abc/) applied to the positive signed triple made from \(A,B,A-B\) bounds the repeated logarithmic mass of \(A-B\) by \(O(\lambda_1/\log_3\lambda_1)\) for a shortest vector. To see the scale, the height threshold in its log-radical inequality is a three-fold tower in \(O(1/\epsilon)\); take \(\epsilon=C/\log_3\lambda_1\). The largest absolute member of the triple has logarithm comparable to \(\lambda_1\) by two independent prime valuations of \(a,b\). Since \(\lambda_1\gg\log D\), the repeated mass forced by \(D\) therefore gives \(\lambda_1\gg \log(D/\operatorname{rad}D)\log_4D\).

## Second minimum from the explicit gcd inequality

Let \(U=a^{v_{1,1}}b^{v_{1,2}}\), \(V=a^{v_{2,1}}b^{v_{2,2}}\). They are \(S\)-units for fixed \(S\), with heights \(O(\lambda_2)\). Blow up \((1,1)\) in the torus of \((\mathbf P^1)^2\), with toric boundary, as in the [effective affine gcd note](effective-affine-gcd-on-multiplicative-orbits.md). The truncated boundary count is zero outside \(S\), and the exceptional height is at least \(\log D-O(1)\): at a prime dividing \(D\) both local orders of contact with 1 are at least its valuation in \(D\), and a normalized exceptional height is bounded below at every other place. The divisor pulled back from the sum of the infinity divisors has height \(O(\lambda_2)\).

We verify that the exceptional polynomials of the explicit theorem do not vanish on \((U,V)\). If a polynomial of degree and log coefficient sum \(O(L)\) vanishes, absorb the signs of \(U,V\) into its coefficients. As in the affine gcd note, the two largest terms in absolute value must have unweighted logarithmic sizes within \(O(L)\). Their primitive exponent difference is a vector \(d=(d_1,d_2)\ne0\) with \(\|d\|\ll L\). Let \(x=\log|U|,\ y=\log|V|,\ w=d_1x+d_2y=O(L)\). By the least singular value bound, \(\max(|x|,|y|)\gg\lambda_1\). If \(|x|\) is larger, \(d_2\ne0\) for \(\lambda_1\gg L\), and an off-line exponent offset satisfies
\[
 ix+jy=\frac{i d_2-j d_1}{d_2}x+\frac{j}{d_2}w.
\]
The other projection works when \(|y|\) is larger. The nonzero integer determinant makes the magnitude of this difference at least \(c\lambda_1/L-O(L^2)\). It must be negative for the off-line term relative to the largest, as otherwise its coefficient could not make its absolute value smaller. The entire normalized off-line sum is therefore \(\ll \exp(-c\lambda_1/L+O(L^2))\).

The on-line sum is a monomial times a polynomial of degree and log coefficient sum \(O(L)\) in \(Z=e^w=|U^{d_1}V^{d_2}|\). The root-separation and Matveev argument in the affine gcd note gives a lower bound \(\exp(-O(L^{O(1)}\log(2\lambda_2)))\) unless \(Z\) is itself a root. A rational root of such a polynomial has height \(O(L)\); independent prime valuations would then bound the vector \(d_1v_1+d_2v_2\) by \(O(L)\). That vector is a nonzero lattice relation, so this is impossible for \(\lambda_1\gg L\). Thus the exceptional polynomials are cleared whenever \(\lambda_1>C L^{C'}\log(2\lambda_2)\) for fixed effective constants. The fixed exceptional polynomials also fit, after enlarging \(L\).

If \(\lambda_2\ge(\log D)^2\), the claimed lower bound \(\lambda_2\gg\log D\sqrt{\log_4D}\) already holds. Otherwise \(\log(2\lambda_2)=O(\log_2D)\). In [Goel’s formulation of explicit Vojta, Theorem 2.3](https://hexagonmath.org/pdf/2612.01095v1), over \(\mathbf Q\) the variable exceptional threshold \(L\) is at most a three-fold exponential of \(O((1+1/\epsilon)^2)\), up to fixed constants, and the additive error is \(O(L^2)\). Taking \(\epsilon=C_0/\sqrt{\log_4D}\) with \(C_0\) large enough gives \(L=(\log D)^{o(1)}\). The zero estimate applies, since \(\lambda_1\gg\log D\), and the additive error is \(o(\log D)\). The resulting inequality \(\log D\ll\epsilon\lambda_2\) proves the second-minimum bound. Multiplying the two minima proves the claim.

For \(a=2,b=-3\), every prime divisor of \(2^n+3\) outside 2 and 3 has \(t_p=\operatorname{ord}_p(2)\). If \(p\) is simultaneously Wieferich to bases 2 and 3, the joint subgroup modulo \(p^2\) reduces injectively modulo \(p\), so the stronger bound \(t_p\gg(\log p)^2(\log_4 p)^{3/2}\) applies. This bounds the minimum possible rank, not the first exponent of an isolated ordinary square hit or the presence of a high-rank common Wieferich factor.