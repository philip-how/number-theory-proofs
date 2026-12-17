# Correlated Euler products and near-root square divisors on dyadic prime ranks

*AI-assisted proof note. This is an unconditional estimate for the largest possible square-divisor roots. It does not rule out unrestricted intermediate square divisors or settle fixed-shift squarefree infinitude.*

For an integer \(N\ne0\) let \(D(N)\) be its positive squarefree parity kernel and \(G(N)=D(N)/4^{\omega(D(N))}\). Fix a finite set of nonnegative integers \(s\), and let \(r\) range over the primes in \([X,2X]\). The following scales hold simultaneously outside a proportion as small as desired, on changing a fixed multiplicative constant on the right:
\[
\begin{array}{c|c}
 N & \text{lower scale for }G(N)\\ \hline
 2^r+1,\;2^r-1&r^2\\
 2^{2^s r}+1,\ s\ge1&r^4\\
 2^{2^s r}-1,\ s\ge1&r^{4s}.
\end{array}
\tag{1}
\]
More precisely, with \(V=r^b/G(N)\) at the scale \(r^b\) in the table, for any fixed \(0<\eta<1\) the relative fraction with \(V>v\) satisfies \(\ll\exp(-v^c)+X^{\eta-1}\log X\), uniformly in \(v\) above a fixed constant. The constants may depend on the finite menu and \(\eta\). Consequently every fixed positive moment of \(V\) is uniformly bounded. For any function \(f(X)\to\infty\), the lower bounds with right side \(r^b/f(X)\) hold on a density-one set of prime ranks. The bounds do not require a growing arithmetic progression of prime ranks. For \(Z^2\mid N\), they imply, for example, \(Z\ll_\epsilon\sqrt{N}/(2^{\omega(D(N))}r^2)\) on a proportion at least \(1-\epsilon\) of each even plus color. They apply to actual squares, not only ordinary primes.

The analytic input is a correlated, rather than independent, probabilistic model for small Euler factors on these prime ranks. Each local variable uses the same Haar-uniform profinite unit. The logarithms of the actual products through \((\log X)^A\), for any fixed \(A>0\), converge jointly in law to this model, with convergence of each fixed mixed moment. The logarithmic limiting variables have all \(m\)-norms \(O(\log(m+2))\).

## The local model

For a fixed \(s\) and sign \(\sigma\in\{1,-1\}\), write \(A_0=2^{2^s}\), \(N=A_0^r+\sigma\), \(D=D(N)\). For minus use the fundamental discriminant \(-D\); for even plus use \(D\); for odd plus use \(8D\). These statements hold for large \(r\): \(D\equiv7\bmod8\) for minus and \(D\equiv1\bmod8\) for plus. In the odd plus case the real field is \(\mathbb Q(\sqrt{2D})\).

For an odd prime \(\ell\nmid A_0+\sigma\), put \(t_\ell=\operatorname{ord}_\ell(A_0)\). For a Haar-uniform unit \(R\) on \(\widehat{\mathbb Z}^{\times}\), let \(X_\ell(R)\) be the Legendre symbol of \(A_0^R+\sigma\) times the fixed twist \((-1/\ell)\) for minus, \((2/\ell)\) for odd plus, or \(1\) for even plus. Here \(R\) is read modulo \(t_\ell\). At primes in the seed \(A_0+\sigma\), write \(v=v_\ell(A_0+\sigma)\); use zero if \(v\) is odd, and otherwise use the fixed twist times \(((A_0+\sigma)/\ell^v\mid\ell)(R\mid\ell)\), with Legendre symbols in the latter notation. At \(2\), use zero for odd plus and one for the other cases.

For prime \(r>\max(\ell,2)\) these are exactly the factors \(\chi_\Delta(\ell)\). Off the seed, a power of \(A_0\) with exponent coprime to \(t_\ell\) stays a primitive \(t_\ell\)-th root, and cannot equal \(-\sigma\) unless the seed already vanishes. On the seed the polynomial quotient \((A_0^r+\sigma)/(A_0+\sigma)\) is \(r\bmod\ell\). Its being a unit gives the asserted valuation and twist. In particular even seed valuations are treated by the seed formula, not by a possibly zero symbol of the original integer.

## Conditional Jacobi bound

For fixed \(\ell\), a divisor \(g\mid t=t_\ell\), and a unit \(a\bmod g\), condition on \(R=a\bmod g\). Expanding the indicator \((R,t)=1\) by Möbius inversion introduces at most \(2^{\omega(t)}\) congruences \(d\mid R\), with \(d\mid t,(d,g)=1\). Along each progression \(R=R_0\bmod dg\), the powers of \(A_0\) form a coset of the subgroup of order \(t/(dg)\). The sum of the Legendre symbol of \(x+\sigma\) over any multiplicative coset has absolute value at most \(\sqrt\ell\): expand the coset indicator in multiplicative characters and use the Jacobi-sum bound (the trivial-character or inverse-character cases have magnitude at most one). Division by the exact class size \(\varphi(t)/\varphi(g)\) gives
\[
 |\mathbb E[X_\ell(R)\mid R=a\bmod g]|
 \ll \min\left(1,\frac{g\,2^{\omega(t)}\sqrt\ell\,\log\log(3t)}{t}\right).
 \tag{2}
\]
Unit classes modulo \(t\) conditioned on any other moduli are uniform on the fiber over their common divisor; this follows prime power by prime power from CRT. This is the only conditional independence property used.

The exceptional primes at which \(t_\ell\le \sqrt\ell\exp(\sqrt{\log\ell})\) have convergent reciprocal sum. A direct proof uses the product \(\prod_{j\le T}(A_0^j-1)\), with logarithm \(O_{A_0}(T^2)\), for \(t_\ell\le\sqrt Y/(\log Y)^2\) on \([Y,2Y]\). The resulting count is \(O_{A_0}(Y/(\log Y)^5)\). For the remaining range, \(\ell-1\) has a divisor in
\[
 \left[\frac{\sqrt Y}{2(\log Y)^2},\;2\sqrt Y\exp(\sqrt{\log(2Y)})\right].
\]
[Ford, Theorem 1(v) and Theorem 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf) give \(O(Y/(\log Y)^{1+c_0})\) such primes for an absolute \(c_0>0\): the log-ratio parameter of Theorem 1(v) is \(O((\log Y)^{-1/2})\). This argument for order exceptions also occurs in [Pineda Montoya, Lemma 10.3](https://hexagonmath.org/pdf/2612.01618v1). The further exception \(2^{\omega(t_\ell)}>(\log\ell)^4\) has convergent reciprocal sum by \(2^{\omega(t_\ell)}\le \tau(\ell-1)\) and \(\sum_{n\le 2Y}\tau(n)\ll Y\log Y\). Removing both sets and the finite seed changes any logarithmic Euler product by a uniformly bounded absolute amount. We also keep their actual factors when defining the limiting model; their series converges uniformly.

## The moment calculation

For a fixed even integer \(m\ge2\), expand the \(m\)-th moment of \(\sum X_\ell(R)/\ell\) over the remaining primes. Sort a tuple by the largest prime \(\ell\in[2^j,2^{j+1})\). Declare a tuple exceptional if the order of the largest prime shares a divisor greater than \(\exp(c_1\sqrt j/m)\) with any of the other orders, with a sufficiently small absolute \(c_1>0\). For a nonexceptional tuple the greatest common divisor of the largest order with the least common multiple of all prior orders is at most \(\exp(c_1\sqrt j)\). Applying (2) conditionally to the largest factor gives an expectation \(O(\exp(-c_2\sqrt j))\) for sufficiently large \(j\). If the largest prime is repeated it falls in the exceptional case.

For the exceptional tuples use integer counting on the pair of primes sharing a large divisor. With the other block at size \(U\le 2^j=V\), the weighted pair count is bounded by
\[
 \frac{1}{UV}
 \sum_{\exp(c_1\sqrt j/m)<d\le 2U}
       O\!\left(\frac{U}{d}\frac{V}{d}\right)
 \ll \exp(-c_1\sqrt j/m).
\]
Indeed each prime of the pair is \(1\bmod d\) and the estimate counts all integers of the classes. There are \(O(j)\) choices of the second dyadic block, and the remaining \(m-2\) factors have total reciprocal weight at most \((C\log(j+2))^{m-2}\) by Mertens' theorem. This bound also includes repeated primes. The reciprocal weight of the tuples in the nonexceptional case is at most \((C\log(j+2))^m\). Including choices of the largest index and of its partner bounds the total absolute contribution in block \(j\) by
\[
 C m^2(j+1)(C\log(j+2))^m \exp(-c_3\sqrt j/m).
 \tag{3}
\]
For fixed \(m\) this is summable. Choosing \(j_0=C_0(m+2)^6\) with absolute \(C_0\) sufficiently large bounds the sum for \(j\ge j_0\) by a constant uniformly in \(m\): the factor \(\exp(-c_3\sqrt j/(2m))\) absorbs the displayed polynomial and log powers, and its remaining tail is \(O(m^2\exp(-c_4m^2))\). Below \(j_0\) the reciprocal prime sum is \(O(\log(m+2))\). This proves the claimed \(m\)-norm. The Taylor correction for the logarithm of the Euler product is \(O(\sum_\ell\ell^{-2})\) absolutely and uniformly, including the fixed factor at 2.

In particular, letting the lower cutoff of the sum tend to infinity makes every fixed even moment of that tail tend to zero, by (3) and the summable exceptional reciprocal weights. Thus the logarithmic model converges in every fixed \(L^m\). Markov's inequality, choosing an even \(m\) of order \(\exp(c_5u)\), gives the double-exponential upper bound for either tail of the limiting logarithm. No independence of the individual Euler factors has been assumed.

## Transfer to prime ranks and to actual kernels

For a fixed moment, each tuple of primes up to \(w\le(\log X)^B\) involves only the least common multiple of its local moduli. This modulus is at most \((\log X)^{Bm}\), up to the finite seed constants, regardless of how large the least common multiple for the entire product would be. Siegel–Walfisz applied term by term gives the Haar expectation with an aggregate \(o(1)\) error after normalizing by the number of prime ranks. Indeed, take the log saving for each residue class larger than \(Bm\) plus any fixed margin; the sum of reciprocal weights is polylogarithmic in \(\log X\). The same argument applies to the tails above a fixed cutoff, and the Taylor correction is uniformly close to its finite-prime version. Finite-prime joint distributions follow by the ordinary prime number theorem in progressions. The second-moment tail and this finite-cutoff comparison yield joint convergence in law, and the higher moments yield convergence of each fixed mixed moment. The uniformly bounded \(m\)-norms pass to limiting prime-rank tail bounds, with \(m\) chosen **after** the fixed tail threshold and before \(X\to\infty\). This does not assert prime-rank errors uniform in a growing moment order.

To apply this to actual \(L(1,\chi_\Delta)\) for unusually small kernels, use [Granville and Soundararajan, Proposition 2.2](https://arxiv.org/pdf/math/0206031), first statement, with a polynomial conductor cutoff \(Q=X^{10}\), a sufficiently large fixed parameter \(A\), and \(w=(\log Q)^{8A}\). It bounds the relative approximation by \(O_A(1/\log Q)\) except for \(Q^{2/A}\) primitive characters, of either parity. Within a fixed color the discriminants at different ranks are distinct, by the regulator and class-order identities below; across a fixed finite menu the exception count is still \(O(X^\eta)\) for any prescribed \(\eta>0\) on choosing \(A\). The approximation is needed only for \(G(N)\le r^4\), which lies in this conductor range by \(4^{\omega(D)}\le D^{o(1)}\). It is not a distribution theorem for the full \(L\)-values at arbitrarily large conductors.

For completeness, the class number formula and the [exact class-order and regulator identities](dyadic-kernels-golden-layer-certificates.md) give
\[
 \sqrt{G(N)}\,L(1,\chi_\Delta)\gg r^\kappa,\qquad
 \kappa=2\text{ for even plus},\quad \kappa=1\text{ otherwise}.
 \tag{4}
\]
For even plus use the [exact dyadic ideal order](dyadic-class-order-certificates.md) \(2^{s-1}r-1\) and fundamental-unit regulator \(\asymp_s r\). For minus the exact order is \(2^s r-2\) in the imaginary quadratic field, whose class formula has no regulator; this exact Mersenne order was previously proved by [de Weger](negative-shift-dyadic-class-orders.md). For odd plus \(r=2a+1\), the fundamental positive norm-one unit is \((y\sqrt D+2^a\sqrt2)^2\), where \(N=Dy^2\), giving regulator \(\asymp r\). Distinctness follows from the exact order in the minus case and strict growth of the actual fundamental units in the plus cases. Genus theory gives a quotient by squares of size \(\gg 2^{\omega(D)}\), with only a bounded correction for the ordinary real class group. The image of one cyclic subgroup in that quotient has order at most two, so its exact order can be multiplied by the genus factor up to an absolute constant. This is why the bound uses \(G\), not just \(D\).

For minus at \(s\ge1\), use
\[
 2^{2^s r}-1=(2^r-1)\prod_{j=0}^{s-1}(2^{2^j r}+1).
\]
The factors are pairwise coprime, so their \(G\)-values multiply. Applying (4) to the two odd base rows and to the remaining even plus colors gives the exponent \(4s\). Taking a union bound over the fixed finite menu, with a proportionally rescaled logarithmic threshold for products, proves all the stated tails. The genus-adjusted bounds also apply to a primitive layer at prime rank when its fixed seed is divided out: the quotient is coprime to the seed once \(r\) exceeds its prime factors, and passage to the layer changes \(G\) by a fixed factor only.


## Uniform finite-block tails

The distribution transfer above suffices for limiting tails. To make the upper bound uniform in the tail threshold, shorten the product in the analytic approximation to \(w_0=(\log X)^{1/3}\). The log error from this shortening is \(O_A(1)\) by Mertens' theorem; no character cancellation is needed. All local moduli through \(w_0\) divide the least common multiple of the integers through \(\lfloor w_0\rfloor\), times a fixed seed constant, so the combined modulus is \(M=\exp(O(w_0))\). The Brun–Titchmarsh inequality on \([X,2X]\) gives at most \(2X/(\varphi(M)\log(X/M))\) prime ranks in a reduced class. Thus the prime-rank average of an arbitrary nonnegative function of these shortened Euler factors is bounded by a fixed constant times its Haar average, uniformly in the function and \(X\). The model moment bound and Markov apply to finite truncations with the same constants as to the limit. Together with (4), and after discarding the \(O(X^\eta)\) exceptional small discriminants, this bounds the prime-rank proportion with \(V>v\) by \(O(\exp(-v^c)+X^{\eta-1}\log X)\). For a product row, use the same bound on its finitely many coprime factors and the implication that one of their normalized inverses exceeds \(v^{1/(s+1)}\). Finally \(V\ll(\log X)^{O_s(1)}\) even on the exceptional ranks, by applying the elementary \(L(1,\chi_\Delta)\ll\log(2|\Delta|)\) in (4) on each small-kernel factor. Integration of the tail proves the stated positive-moment bound.
