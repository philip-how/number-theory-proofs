# An unconditional regulator and discriminant floor for compatible dyadic projections

This result is unconditional (Matveev's logarithmic-form theorem and the Dirichlet class-number formula). In particular it excludes actual small factors from the low-discriminant projection regime, but not from the generic larger discriminants.

Fix a positive odd nonsquare \(c\) and a constant \(0<\eta<1/2\). Let \(F=2^n\), \(2\le x\le F^\eta\) be an actual odd divisor of \(F+c\), \(y=(F+c)/x\), and suppose a sign \(\sigma=\pm1\) satisfies \(c\mid L=y+\sigma x\). Set
\[
\Delta=L^2-4\sigma c=Dw^2,\qquad
\lambda=(L+\sqrt\Delta)/2,\quad K=\mathbb Q(\sqrt D).
\]
For sufficiently large \(n\), \(L\sim F/x\) uniformly and \(\Delta>0\) is nonsquare: if square then the two rational integral roots of \(T^2-LT+\sigma c\) would have fixed product \(\sigma c\) and hence bounded sum, impossible. Writing \(c=s^2c_0\) with \(c_0>1\) squarefree, \(\mu=\lambda/s\) is integral of norm \(\sigma c_0\) and the primes dividing \(c_0\) are ramified since \(v_\ell((L/s)^2-4\sigma c_0)=1\) at them. Thus \(\varepsilon=\lambda^2/c=\mu^2/c_0\) is a totally positive global unit \(>1\). This part requires no ABC. Let \(u>1\) be the fundamental unit, \(R=\log u\) its regulator, and \(\varepsilon=u^k\) with \(k\ge1\).

The following effective bounds hold for all sufficiently large \(n\), with constants depending only on \(c,\eta\):
\[
\begin{aligned}
k&\ll_{c,\eta}(1+\log x)\log(2+\log x),\\
R&\gg_{c,\eta}\frac{n}{(1+\log x)\log(2+\log x)},\\
D&\gg_{c,\eta}\frac{n^2}{(1+\log x)^2\log^2(2+\log x)(1+\log n)^2}. \tag{1}
\end{aligned}
\]
In particular, for any fixed \(A>0\), actual compatible \(x\le n^A\) satisfy \(k\ll \log n\log\log n\), \(R\gg n/(\log n\log\log n)\), and \(D\gg n^2/(\log^4 n(\log\log n)^2)\). For \(c=3\) every actual factor has a compatible sign, namely \((-1)^{n+1}\). This includes both full and nonfull projections of any actual polynomial-height prime-square owner.

## Proof of (1)

Use the original weighted-coefficient version of [Matveev, 2000, Theorem 2.1](https://doi.org/10.1070/IM2000v064n06ABEH000314), with a [public copy](https://www.mathnet.ru/links/ab32fd1d0d7b180d60b3121ec25171f1/im314_eng.pdf#page=1). For three algebraic numbers in a real degree-two field whose real logarithms are linearly independent over \(\mathbb Z\), it gives
\[
-\log|\Lambda|<C_* A_1 A_2 A_3\log(C_*' B),
\quad B=\max\{1,|b_1| A_1/A_3,|b_2|A_2/A_3,|b_3|\},
\]
where \(A_i\ge\max(2h(\alpha_i),|\log\alpha_i|)\), \(b_3\ne0\), and the two constants are absolute. This is the weighted parameter (1.3) with height convention (2.1), not the more common weaker replacement by the maximum unweighted coefficient.

Apply it to \((\alpha_1,\alpha_2,\alpha_3)=(2,cx^2,u)\), with coefficients \((2n,-1,-k)\). The real logarithms are independent: an integral relation would, on taking absolute values of quadratic norms, give \(2^{2a}(cx^2)^{2b}=1\). Since \(cx^2>1\) is odd, \(a=b=0\), and then \(u^d=1\) forces \(d=0\). Take \(A_1=2\log2\), \(A_2=2\log(cx^2)\), \(A_3=R\), since a real quadratic fundamental unit has absolute height \(R/2\).

The exact identity
\[
F=xL-\sigma x^2-c=x\lambda+x\bar\lambda-\sigma x^2-c
\]
with \(|\bar\lambda|=c/\lambda\) shows \(F/(x\lambda)=1+O_c(x^2/F)\), uniformly. Consequently
\[
\Lambda=2\log(F/(x\lambda)),\qquad 0<|\Lambda|\ll_c x^2/F.
\]
Nonzero follows from the logarithm independence, or because \(\lambda\) is not rational. Since \(x\le F^\eta\), \(-\log|\Lambda|\ge (1-2\eta)n\log2-O_c(1)\).

Moreover \(kR=2\log\lambda-\log c\asymp_{c,\eta}n\), so \(B\ll_{c,\eta}k\). The weighted estimate therefore gives
\[
n\ll_{c,\eta}(1+\log x)R\log(2k),
\]
then division by \(R\) and \(kR\asymp n\) yields \(k\ll_{c,\eta}(1+\log x)\log(2k)\). For \(X=1+\log x\ge1\) this implies \(k\ll X\log(1+X)\): for \(k>C X\) set \(v=k/(CX)>1\), and use \(v\le \log(2CX)+\log v\) and \(\log v\le v/2\), giving \(v\le2\log(2CX)\). This proves the first and second bounds.

For the third, write \(d_K\le4D\) for the field discriminant. The [Dirichlet class-number formula](https://link.springer.com/article/10.1007/s00605-026-02202-5), equation (1), gives \(h_K R=\frac12\sqrt{d_K}L(1,\chi_{d_K})\). The elementary bound \(L(1,\chi)\le \log d_K+2\) follows by bounding the initial harmonic sum through \(d_K\) and the tail by summation by parts, since the character has mean zero per period and absolute partial sums at most \(d_K\). Thus \(R\ll\sqrt D(1+\log D)\), because \(h_K\ge1\). If \(D\ge n^2\), the claimed floor is automatic after adjusting constants. Otherwise \(1+\log D\le 1+2\log n\); substituting the regulator bound proves (1).

## A consequence for unconditionally independent low-height projections

Use the exact gcd estimates in the [joint projection theorem, §9](dyadic-plus3-ramified-norm-three-projection.md) (no ABC needed for those estimates). For a fixed number \(m\ge2\) of distinct compatible projections in one row, all \(x_i\le H\le n^{1/(4(m-1))-\delta}\), \(\delta>0\), the product of the \(m-1\) pairwise gcds for any one \(D_i\) is \(O_c(H^{8(m-1)})=O(n^{2-8(m-1)\delta})\). By (1), each \(D_i\gg n^2/(\log^4 n(\log\log n)^2)\), so each exceeds the product of its pairwise gcds. Thus each has a private prime factor among the fields, and their compositum has exact degree \(2^m\), unconditionally for sufficiently large \(n\).

For the two projections of an actual depth-\(h\ge2\) owner \(p\ne2,3\) of \(2^n+3\), take \(x=p,z=p^2\), with sign \(\sigma=(-1)^{n+1}\). Since \(p\mid y=(F+3)/p\), \(\Delta_x\equiv-12\sigma\bmod p\) is a unit; hence \(p\) does not divide the common squarefree discriminant factor. The exact same-sign gcd estimate therefore improves to
\[
\gcd(D_p,D_{p^2})\mid\operatorname{rad}\left(2(p^2-1)
((p+p^2)^2-12\sigma)((p-p^2)^2-12\sigma)\right),
\]
of size \(O(p^{10})\). If \(p\le n^{1/5-\delta}\), this is below the unconditional floor (1) for both projections, so their fields are distinct and the compositum has degree four. No ordinariness assumption is needed for this particular consequence. For larger polynomial heights the method gives a floor but not this unconditional independence conclusion. In particular it does not exclude actual ordinary singleton squares.
