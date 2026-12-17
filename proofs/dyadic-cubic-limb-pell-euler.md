# Fundamental Pell units and typical kernels in cubic dyadic limbs

*AI-assisted proof note. The class-number argument excludes only square divisors near the greatest possible size. It does not count unrestricted prime-square witnesses.*

**Follow-up:** The [exact cubic class-order proof](cubic-ramified-exact-ideal-orders.md) removes the remaining odd defect and upgrades the individual cubic-limb scale to quartic. The regulator result and the original bounds below are retained for reference.

Put \(x=2^t\), \(\sigma\in\{-1,1\}\), and suppose \(x\equiv\sigma\bmod3\). Thus \(\sigma=-1\) on odd \(t\) and \(\sigma=1\) on even \(t\). Set
\[
 N=x^2+\sigma x+1=D y^2,\qquad
 \beta=2x+\sigma+2y\sqrt D,\qquad
 U=\beta^2/3 .
\]
For all sufficiently large \(t\) of the stated parity, \(U\) is the fundamental unit of the real quadratic field \(\mathbb Q(\sqrt D)\), allowing either norm. Its logarithm is \(2t\log 2+\log(16/3)+O(2^{-t})\). The pointwise bound \(t\,2^{\omega(D)}\ll\sqrt D L(1,\chi_D)\) therefore holds, and the \(D\)'s on each of the two branches are eventually distinct.

Applied to prime ranks, this gives the following new scales for the genus-adjusted parity kernel \(G(N)=\operatorname{sf}(N)/4^{\omega(\operatorname{sf}(N))}\):
\[
 \begin{array}{c|c}
 N & b,\ \text{where }r^b/G(N)\text{ has bounded fixed positive moments}\\\hline
 2^{2r}-2^r+1 &2\\
 2^{3r}+1 &4\\
 2^{\,2^{s+1}r}+2^{\,2^sr}+1,\quad s\ge1&2\\
 2^{\,3\cdot 2^sr}-1,\quad s\ge1&4s+2 .
 \end{array}
\]
Here \(r\) ranges over the primes of \([X,2X]\), and \(s\) is fixed. More precisely the relative fraction with \(r^b/G(N)>v\) is \(O(\exp(-v^a)+X^{-1/2}\log X)\) for some fixed \(a>0\) and all \(v\) above a fixed constant. In particular \(G(N)\ge r^b/f(X)\) on a density-one set for any \(f(X)\to\infty\). The quartic scale in the odd plus rows \(2^{3r}+1\) is stronger than applying a quadratic bound for arbitrary odd exponents.

## The cubic limb regulator

Substitution \(x=\sigma+3m\) gives \(N=3(1+3\sigma m+3m^2)\), so \(3\mid D\) exactly once. Also \(D\equiv1\bmod8\) for large \(t\). The norm of the integral element \(\beta\) is \(-3\). Therefore its ideal is the unique ramified prime above 3, whose square is the ideal (3). This proves that \(U\) is an integral unit of norm one, positive and greater than 1, with the stated log asymptotic.

Let \(\varepsilon>1\) be the fundamental unit and write \(U=\varepsilon^k\). At a place above 2, put \(Y=y\sqrt D\). The product \((Y-1)(Y+1)=x(x+\sigma)\) has valuation \(t\); the smaller of the two factor valuations is at most 1. Thus \(Y\) is within valuation \(t-1\) of either 1 or \(-1\). It follows that \(\beta\) is within valuation \(t-O(1)\) of \(\sigma+2\) or \(\sigma-2\), and \(U\) of one of the rational local units \(3,1/3\). In particular \(U\) does not equal those rationals for large \(t\). Apply [Yu's \(p\)-adic logarithmic forms bound](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf) to \(\varepsilon^k\theta^{-1}-1\), with \(\theta\in\{3,1/3\}\), as in the [affine Pell-unit argument](affine-pell-fundamental-units.md). The two local units have heights \(h(\varepsilon)=(\log\varepsilon)/2\) and \(O(1)\); the degrees and local ramification stay bounded (adjoin \(\zeta_3\) for the auxiliary condition). This gives \(t\ll (\log\varepsilon)\log(2k)\). Since \(k\log\varepsilon\asymp t\), the possible \(k\) are bounded absolutely. In particular the field \(D=3\) only occurs for bounded \(t\).

If \(k\) is even then \(\beta/\varepsilon^{k/2}=\sqrt3\), impossible for \(D\equiv1\bmod8\). For an odd \(k\), \(\varepsilon\) has norm one, and
\[
 \gamma=\beta\varepsilon^{-(k-1)/2},\qquad
 \mathrm N\gamma=-3,\quad
 \gamma^2/3=\varepsilon,\quad
 \beta=\gamma^k/3^{(k-1)/2}.
\]
Write \(\gamma=a+\sqrt{a^2+3}\) with \(2a\in\mathbb Z\) (the conjugate is negative). The real coordinate of \(\beta\) is the odd polynomial \(F_k(a)\) obtained by averaging the \(k\)-th powers of \(a\pm\sqrt{a^2+3}\) and dividing by \(3^{(k-1)/2}\). The corresponding normalized difference divided by \(2\sqrt{a^2+3}\) is a polynomial \(P_k(a)\), and
\[
 F_k'=kP_k,\qquad F_k^2+3=(a^2+3)P_k^2.
\]
Consequently all roots of \(F_k-\sigma\) are simple. If \(k\ge3\), the equation \(F_k(a)-\sigma=2^{t+1}\) has only finitely many half-integral \(a\): in the fixed splitting field, enlarge the fixed set of primes to include 2 and the coefficient and root denominators; the linear factors \(a-\rho\) at all roots are then units outside that set. For two distinct roots, after also excluding primes of their difference, their normalized difference is a two-term \(S\)-unit equation with only finitely many solutions ([Evertse](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf)). This eliminates all bounded odd powers \(k>1\) for large \(t\). Hence \(k=1\). Its strictly growing fundamental unit distinguishes the fields on a fixed branch. Genus theory gives \(h(D)\gg 2^{\omega(D)}\), up to the index at most two between the narrow and ordinary class groups, and the class number formula now proves the stated pointwise inequality.

## Euler-factor transfer

For the prime average \(t=ar\) with fixed \(a\) giving the specified parity, use the quadratic polynomial \(F(z)=z^2+\sigma z+1\) at \(z=(2^a)^r\). For \(\ell\nmid6\), its Legendre symbol gives the actual \(\chi_D(\ell)\) unless \(\ell\mid N\). The absolute error is at most the hit indicator, which occupies at most two classes modulo \(\operatorname{ord}_\ell(2^a)\). The conditional mean for the symbol on unit exponent classes is still bounded as in the [correlated Euler-product argument](dyadic-correlated-euler-kernels.md), up to a factor 2. Indeed a coset sum expands into sums of \(\rho(z)\chi_\ell(F(z))\) over \(z\ne0\). Using a generator of the multiplicative character group rewrites each as a character of \(z^j F(z)^{(\ell-1)/2}\). The polynomial \(F\) has two distinct nonzero roots over the algebraic closure, with multiplicities in this expression not divisible by \(\ell-1\). The [Weil character-sum bound](https://doi.org/10.1073/pnas.34.5.204), with at most three distinct roots, gives \(O(\sqrt\ell)\). The hit indicator satisfies the simpler conditional bound \(2\varphi(g)/\varphi(t_\ell)\) for the common divisor \(g\). The primes \(2,3\) cost bounded factors.

Thus the conditional-moment and Brun–Titchmarsh argument of the [fixed-shift Euler bounds](shifted-powers-typical-square-divisor-cutoffs.md) applies without change. The analytic exceptional conductors remove only \(O(X^{1/2})\) ranks because the limb discriminants are distinct, and \(t\,2^{\omega(D)}\ll\sqrt D L(1,\chi_D)\) gives the same \(r^2/G\) inverse-kernel tail as there. Finally use the two actual factorizations
\[
 x^3+1=(x+1)(x^2-x+1),\qquad
 x^3-1=(x-1)(x^2+x+1).
\]
In the relevant branches the factors have greatest common divisor 3, so their \(G\)-values multiply up to a fixed factor supported at 3. Combine the limb scale \(r^2\) with the odd plus scale \(r^2\), or the even minus scale \(r^{4s}\), respectively, in the correlated Euler note. A union bound for stretched-exponential tails yields the displayed scales, with no independence assumption.


For any fixed integer \(j\ge1\), this also iterates: the odd plus row \(2^{3^j r}+1\) has scale \(r^{2j+2}\), and \(2^{3^j2^s r}-1\) with fixed \(s\ge1\) has scale \(r^{4s+2j}\). Repeated cubic factorization uses a fixed finite menu of limbs, each with the required parity and quadratic kernel scale. The gcd of each new limb with the product of the previous factors divides 3, so the comparison of \(G\)-values loses only a constant depending on \(j\). No uniformity in a growing number of limb colors is needed for this corollary.


## The dyadic class-order defect is odd

The unit calculation gives a restriction on a separate, unresolved class-order question. The algebraic integer
\[
 E=\frac{x+\sigma+y\sqrt D}{2}=\frac{\beta+\sigma}{4}
\]
has norm \(\sigma2^{t-2}\) and odd trace, so it generates the \((t-2)\)-th power of one prime above 2. If \(d\) is that prime's ideal class order, then \(d\mid t-2\), and \((t-2)/d\) is odd for all sufficiently large \(t\) on these branches.

Indeed, if the defect were even, there would be a generator \(\gamma\) for the prime power with exponent \((t-2)/2\), and \(E=\pm\gamma^2 U^a\) with integer \(a\), using the fundamental-unit identity. For \(\sigma=-1\) its negative norm makes this impossible. For \(\sigma=1\), at the dyadic place where \(E\) is a unit we have \(\beta\equiv3\), \(E\equiv1\), and \(U\equiv3\bmod8\) for large \(t\), by the local calculation above. The local unit \(\gamma^2\) is \(1\bmod8\), so the sign must be plus and \(a\) even. Then \(E=\delta^2\) for an integral \(\delta\). Write \(L=2^{(t-2)/2}\), so \(x=4L^2\). The trace and norm identities require
\[
 (\operatorname{Tr}\delta)^2=4L^2+1\pm2L.
\]
Each alternative lies strictly between consecutive integer squares, an impossibility. This argument does not bound the remaining odd defect, and in particular does not assert a quartic bound for the individual cubic limb.


In particular \(d=t-2\) exactly on the sequence \(t=2^j+2\), and \(d\gg t\) whenever the odd part of \(t-2\) is bounded. The cyclic ideal subgroup and genus quotient then give \(\sqrt{G(N)}L(1,\chi_D)\gg t^2\) on those even rows. Hence \(G(N)\gg t^4/(\log t)^2\) there, by the elementary upper bound for \(L(1,\chi_D)\) (and by trivially discarding \(D>t^5\)). This is a stronger individual-limb bound on those restricted rows only.
