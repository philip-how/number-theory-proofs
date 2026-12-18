# Effective sparse-cofactor restrictions at all square-divisor heights

*AI-assisted proof note. The restrictions apply to actual individual divisors, ordinary or Wieferich. They exclude sparse cofactor representations, not all cofactors.*

Fix nonzero \(c\) and a finite set \(S\) of primes. Consider either \(A_n=a^n+c\) with fixed \(a>1\), or \(A_n=n!+c\). At any actual witness \(p^2\mid A_n\) with \(p\nmid c\) and \(p\notin S\), write \(Q=A_n/p^2\). If
\[
                         Q=\sum_{i=1}^w \epsilon_i z_i,\qquad
                 \epsilon_i\in\{-1,1\},\quad z_i>0
\]
with rational \(S\)-units \(z_i\), then, effectively for large \(n\),
\[
                              w\gg_{S,a,c}\frac{\log_5 n}{\log_6 n}.
\]
In particular no bounded number of summands suffices for **any** actual prime square witness once \(n\) is large enough. The same growing complexity is allowed for moving \(S\) provided \(\sum_{\ell\in S}\log\ell=O(L/\log_3 L)\), where \(L=n\log a\) or \(L=\log(n!)\), respectively. The prime \(p\notin S\) condition is essential: adding \(p\), and the supports of the original terms, can put the two terms of \(Q\) themselves in the allowed group.

## Why the bound is uniform in the witness prime

Discard any zero proper subsum from the signed representation. The relation between \(A_n-c\), \(c\), and the terms \(p^2\epsilon_i z_i\) is nondegenerate. A zero subsum using exactly one of the first two terms is impossible modulo \(p\). Indeed for the factorial case \(p\nmid c\) forces \(p>n\), while for the exponential case the witness forces \(p\nmid a\). The terms \(p^2 z_i\) vanish modulo \(p\) because \(p\notin S\). A zero subsum using both of the first two terms would have a zero digit subsum as its complement, also impossible. Thus the [all-ratio effective S-unit bound](effective-gcd-many-generators.md) compares the original monomial with the constant 1 to give
\[
 L\ \ll\ \exp(\exp(O((w+2)\log(w+2))))
                \left(1+B_n+\log(2|c|)+\log p\right),
\]
where \(B_n\) is the joint prime-support log mass of the monomials, not including the coefficients \(p^2\). For fixed \(S\), \(B_n=O(1)\) for the exponential case and \(B_n=O(n)\) for the factorial case by Chebyshev.

The [independently checked effective abc theorem](https://math.mit.edu/~drew/abc/) yields
\(\log(A_n/\operatorname{rad}(A_n))=O(L/\log_3 L)\)
for these fixed shifts at large \(n\). This follows by taking the exponent increment a sufficiently large constant times \(1/\log_3 L\) in the checked height threshold; the primitive gcd removed divides the fixed shift, and \(\log\operatorname{rad}(A_n-c)\) is \(O(n)\) for factorials or \(O_a(1)\) for powers. Every square witness contributes at least \(\log p\) to that deficit. Consequently
\[
              \exp(\exp(O((w+2)\log(w+2))))\gg \log_3 L,
\]
which gives the claimed growing lower bound. Apart from the effectiveness inputs, no statistical independence, density assumption or big-prime asymptotic is used. For any fixed radix supported in \(S\), the theorem applies to the number of nonzero digits even when the radix has no multiplicative relation to the exponential base.

## A second effective bound when both the divisor and quotient are sparse

There is also a height bound independent of the exponent when both \(p\) **and** \(Q\) are sparse in fixed rational \(S\)-units. This makes the bounded-complexity torus obstruction effective beyond binary representations. Let \(F\in\mathbb Q[X]\) be nonconstant and squarefree, fix a nonzero rational \(a\) of height \(>0\), and suppose \(p^eQ=F(a^n)\), \(e\ge2\), with \(p\) prime outside the fixed support, which contains the primes of \(a\) and \(F\)'s coefficients. Suppose \(p\) and \(Q\) have signed \(S\)-unit representations with \(u\) and \(v\) terms. Put \(M=u^e v+\deg F+1\) and \(d=u+v+1\). Then
\[
        \log p\ \le\
       \exp(O_e(d+\log M))\,\exp(\exp(O(M\log(M+2))))
                        (1+B_S+T_F),
\]
after increasing absolute constants, with \(B_S=\sum_{\ell\in S}\log\ell\) and \(T_F\) a bound on the coefficient log heights. No GRH or separate effective abc estimate is needed for this second assertion.

To see this, expand the equality into signed monomials in the \(u+v\) summands and one more variable \(a^n\), with fixed rational coefficients. Partition the specialized relation into minimal nonempty zero-sum blocks. Within each block, the all-ratio bound places every ratio of monomial values (separate from the fixed coefficients) at log height at most
\[
                      L_0=\exp(\exp(O(M\log(M+2))))(1+B_S+T_F).
\]
All these rational ratios are \(S\)-units. For each \(\ell\in S\), keep their exact valuations fixed. This is an integer linear system on the \(\ell\)-valuation vector of the \(d\) variables, with bounded row norm \(O_e(1)\), right sides bounded by \(L_0/\log\ell\), and a known integer solution. It has an integer anchor of sup norm \(\exp(O_e(d))(1+L_0/\log\ell)\): choose a maximal invertible square minor, reduce the free coordinates of the known solution modulo its nonzero determinant, and recover the pivot coordinates by the adjugate. The recovery is integral and the omitted equations follow by consistency. Hadamard's inequality gives the displayed bound. Zero rank needs only anchor zero.

Varying over the corresponding homogeneous integer kernels leaves all block ratios fixed. Introduce independent Laurent variables along bases of those kernels, one separate set for each prime of \(S\). Each input \(S\)-unit is then an anchor times a Laurent monomial, and the original rational values are recovered by specializing each variable to an integral power of its prime. Regard the expression as a Laurent algebra identity: within each minimal block all terms scale by the same Laurent monomial, so the block vanishes identically. In particular
\[
                 P^e R=F(A\,\mathbf T^{\boldsymbol m})
\]
as Laurent polynomials, where \(P,R\) are the sums for the divisor and quotient. The anchor height of each summand is \(O(\exp(O_e(d))(1+B_S)L_0)\); more explicitly the sum over primes adds at most \(O((1+B_S)L_0)\) before the common exponential factor. Such polynomial factors can be absorbed into the displayed double-exponential bound, or kept separately. Here one can retain an extra factor \(1+B_S\) in the displayed height bound if tracking a moving set \(S\) without absorbing it into the constant.

If \(\boldsymbol m\ne0\), then \(F(A\mathbf T^{\boldsymbol m})\) is squarefree in the Laurent ring: a primitive lattice change yields \(F(A T_1^k)\), whose nonzero roots are simple in characteristic zero. Roots at zero contribute only Laurent units. Therefore \(P\) is a Laurent unit, a nonzero rational scalar times a monomial. At the original specialization that monomial is an \(S\)-unit, so \(p\notin S\) divides the numerator of the scalar. Its height is bounded by the sum of the anchor heights, plus \(O(\log u)\): clear denominators using valuations at each \(\ell\) and use the triangle inequality at infinity. If \(\boldsymbol m=0\), the height of \(a^n\) itself is bounded by the anchor, and \(p^e\mid F(a^n)\) gives the same type of bound using the height of a polynomial evaluation (any rational denominator is supported on \(S\)). This proves the claimed effective obstruction. None of these arguments says unrestricted cofactors admit a sparse representation.
