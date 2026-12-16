# Smooth indices of actual dyadic square divisors and a rank-support bound

*AI-assisted proof note, 16 December 2026. The exclusions below do not control the unrestricted high-index Wieferich cover.*

## Short descriptions over a fixed prime set

Fix a finite set \(S\) of rational primes containing \(2\). Suppose \(F_n,H_n\) are rational Laurent polynomials with supports in fixed finite sets, coefficients in \(\mathbb Z[S^{-1}]\) of logarithmic heights \(o(n)\), and arguments that are rational \(S\)-units of height \(O(n)\). A rational \(S\)-unit has numerator and denominator supported on \(S\). Let \(c_n\ne0\) be odd integers of logarithmic height \(o(n)\).

If \(D=F_n/H_n\) is a positive integer (evaluations understood), and
\[
 D^2\mid 2^n+c_n,\qquad
 \sum_{p\notin S}v_p(D)\log p\ge\epsilon n
\]
for fixed \(\epsilon>0\), then these conditions cannot hold for unbounded \(n\). There is also a uniform version with coefficient and shift heights bounded by \(\delta n\), for a sufficiently small fixed \(\delta>0\) depending on the fixed data and \(\epsilon\): otherwise a sequence with ratios tending to zero would contradict the theorem.

For example, for fixed \(s\) and any odd \(r\), an actual primitive square witness
\[
 p=1+2^{s+1}r k,\qquad p^2\mid 2^{2^s r}+1,\qquad \log k\ge\epsilon r
\]
cannot have \(k=k_S B\) with \(k_S\) supported on fixed \(S\) and \(\log B=o(r)\), for unbounded \(r\). Take \(n=2^s r\), \(F_n(T)=1+2^{s+1}rBT\), \(H_n=1\), and \(T=k_S\). The same application works without the special dyadic rank when the large square factor is given by a fixed number of such multiplicative parameters. In particular the exclusion is not just a restriction on binary digits. The application does not exclude subexponential sizes or arbitrary large nonsmooth \(k\).

### Proof

Use [Grieve–Wang's moving gcd theorem](https://arxiv.org/abs/1902.09109), Theorem 1.2. For coprime bounded-degree polynomials with coefficient heights \(o(\max h(x_i))\), at least one with nonzero constant term, a logarithmic gcd bounded below by a fixed positive multiple of \(\max h(x_i)\) forces, on an infinite subsequence, a fixed nontrivial multiplicative relation among the \(S\)-unit arguments with right side of height \(o(\max h(x_i))\). This is their alternative of finitely many proper subgroups translated by small points, after choosing a character annihilating one of the subgroups.

Start with an extra argument \(Y=2^n\) and \(G=Y+c_n\). After any such relation, make its character primitive (which only decreases the right-side height) and use an integral unimodular change of coordinates. Eliminate this coordinate by substituting its actual \(S\)-unit value of height \(o(n)\). Coefficients remain of height \(o(n)\), all argument heights remain \(O(n)\), and \(Y\) is a monomial in the remaining arguments times an \(S\)-unit of height \(o(n)\). Therefore the maximum argument height is still \(\gg n\). After a further fixed character change, normalize the target to the monic polynomial
\[
 g(Z)=Z^j+c_n/A_n
\]
times the \(S\)-unit \(A_n\), where \(j>0\) is fixed on the chosen subsequence and \(h(A_n)=o(n)\). If \(j=0\) then \(h(Y)=o(n)\), impossible. The polynomial \(g\) is squarefree, and its monic factors have coefficients in \(\mathbb Z[S^{-1}]\) and of height \(o(n)\). At every place this follows from the elementary symmetric bounds on the roots of \(Z^j+c_n/A_n\), which have equal absolute value at that place. At places outside \(S\) they are integral.

Cancel all copies of factors of \(g\) common to \(F_n,H_n\), with their common multiplicities. Division by these bounded-degree monic factors preserves the coefficient height bound, by polynomial long division (monomial Laurent denominators may first be cleared). Partition \(g=g_A g_B\) with \(g_A\) the product of all factors shared with the remaining \(F_n\). The pairs \((F_n,g_B)\) and \((H_n,g_A)\) are coprime. At \(p\notin S\) denote the valuations of their four evaluated polynomials by \(f,h,a,b\), taking \(a=v_p(g_A)\), \(b=v_p(g_B)\). They are nonnegative, \(f\ge a\), \(f-h=d=v_p(D)\), and \(a+b\ge2d\). Thus
\[
 \min(f,b)+\min(h,a)\ge d:
\]
if \(b\ge d\) the first term suffices; otherwise \(h\ge a-d\ge d-b\). At least one coprime pair has outside-\(S\) gcd of logarithmic size at least \(\epsilon n/2\) on an infinite subsequence. Its monic target factor has nonzero constant term. Constant or Laurent monomial factors have outside-\(S\) gcd of size \(o(n)\), so they cannot interfere with choosing a pair of nonconstant polynomials with positive degrees fixed on a further subsequence. The moving gcd theorem now lowers the dimension again. At dimension zero \(Y\) cannot have height \(n\log2\). This is the contradiction.

If an odd prime \(\ell\notin S\) satisfies \(v_\ell(c_n)=1\) throughout, the same argument also excludes middle divisors \(D\mid2^n+c_n\) with both \(D\) and its cofactor of outside-\(S\) logarithmic mass at least \(\epsilon n\). The restricted target is Eisenstein at \(\ell\) after making it monic, so is irreducible. After canceling copies common to \(F_n,H_n\), use \((F_n,g)\) if \(g\nmid F_n\) and \((H_n,g)\) otherwise. In the second case the cofactor appears in the evaluated gcd. This is the same descent with just one suitable pair on each restricted coset.

## A quantitative unconditional ceiling on bounded odd-rank support

For every fixed nonnegative integer \(B\),
\[
 \#\{p\le X:\text{the odd part of }\operatorname{ord}_p(2)
                  \text{ has at most }B\text{ distinct prime factors}\}
 \ll_B \frac{X}{\log X}\frac{(\log_3 X)^B}{\log_2 X}.
 \tag{1}
\]
This counts ambient candidates, ordinary or Wieferich. For example, it applies to primes of exact odd rank a prime power. It does not imply a small-height witness bound for the actual Wieferich primes at those ranks.

For odd \(\ell\) use the detectable event \(E_\ell\): \(p\equiv1\bmod\ell\) and 2 is not an \(\ell\)-th power mod \(p\). This suffices for \(\ell\mid\operatorname{ord}_p(2)\). For odd squarefree \(d\), let \(K_d=\mathbb Q(\zeta_d,2^{1/d})\), a Galois field of degree \(d\varphi(d)\) since 2 is unramified in the cyclotomic field and the radical has valuation denominator \(d\) there. The intersection \(E_d=\bigcap_{\ell\mid d}E_\ell\) is the Frobenius set in the cyclic kernel whose components modulo all \(\ell\mid d\) are nonzero. It has cardinality \(\varphi(d)\) and density \(1/d\). The root discriminant is at most \(2d^2\) by the cyclotomic and relative discriminant formulas.

For \(d\le(\log X)^c\), any fixed \(c<1/6\), these counts have an error \(O_A(X(\log X)^{-A})\) for each fixed \(A\), uniformly. Indeed [Lagarias–Odlyzko, Theorems 1.3–1.4](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf) apply because
\(n_{K_d}(\log|\Delta_{K_d}|)^2\ll d^6(\log(2d))^2=o(\log X)\).
The normal-field effective bound for an exceptional zero uses \(\max(4\log|\Delta_{K_d}|,C|\Delta_{K_d}|^{1/n_{K_d}})\), making its contribution negligible here. The ordinary exponential error is negligible as well, even after summing the at most \(d\varphi(d)\) individual conjugacy classes.

Now sieve the events \(E_\ell\) for odd \(\ell\le z=(\log X)^\delta\). Choose the constant \(\delta>0\) sufficiently small in terms of fixed \(B,c\), and take a dimension-one upper sieve level \(D_0=(\log X)^{c/2}\), so \(z^B D_0\le(\log X)^c\) and the ratio of the sieve-level logarithm to \(\log z\) is a sufficiently large fixed constant. For each possible set of at most \(B\) hit primes with product \(w\), impose \(E_w\) and sieve out the remaining events. The intersection counts have multiplicative density \(1/(w d)\) for \((w,d)=1\), with the uniform errors just proved. The [dimension-one upper-bound sieve](https://doi.org/10.1017/9781108872201.004) then gives the main bound
\[
 \ll \frac{\operatorname{Li}(X)}{w\log z}
             \prod_{\ell\mid w}(1-1/\ell)^{-1}.
\]
All sieve weight and subset sums cost fixed powers of \(\log X\), absorbed by taking \(A\) large. Sum over the \(w\)'s: \(\sum_w1/\varphi(w)\ll_B(1+\log\log z)^B\) by the harmonic prime sum and the at-most-\(B\) restriction. This gives (1), since the number of detected primes in the odd order is at most the actual number. Partial summation also gives an upper bound \(O_B((1+\log_3 X)^{B+1})\) for the reciprocal sum of these primes through \(X\).

The support bound cannot rule out one very sparse Wieferich witness for each prime rank at exponentially large height. Both the unrestricted Wieferich cover and the unrestricted ordinary singleton problem remain open.
