# Subexponential-size families of distinct factorials forming perfect powers

**Result.** Let \(N_{\rm aff}(m)\) be the least number of distinct affine functions \(a_i(t)=\alpha_i t+\beta_i\) with positive integer slopes and nonnegative integer intercepts such that, for every sufficiently large integer \(t\), the arguments are distinct and the product of their factorials is a perfect \(m\)-th power. For \(m\ge2\) this number is finite by [Yudin, Theorem A.1](https://arxiv.org/abs/2610.01899v1). We prove
\[
\begin{aligned}
\limsup_{\substack{m\to\infty\\m\ \mathrm{prime\ power}}}
 \frac{\log N_{\rm aff}(m)}{m/\log m}&<3.746,\\
\limsup_{m\to\infty}
 \frac{\log N_{\rm aff}(m)}{m/\log m}&<11.784.
\end{aligned}
\]
Moreover, for every fixed \(\varepsilon>0\), all but \(M^{o(1)}\) exponents \(m\le M\) satisfy \(\log N_{\rm aff}(m)\le(3.745416+\varepsilon)m/\log m\).

In all cases one can arrange \(m\mid N\). These improve Yudin's exponential prime-power and \(\exp(O(m\log m))\) general bounds. The slope sizes are unrestricted. The new construction is a multiplicative slope bank with a small-expansion property; the zero-sum framework is Yudin's. For the second bound we reproduce the relevant probabilistic group-algebra argument from [Wang, arXiv:2609.29878v5, §6](https://arxiv.org/abs/2609.29878v5), in a form optimized asymptotically using the prime number theorem. This is a complete proof of a quantitative strengthening, not a new existence theorem or a solution to the fixed-shift cases of Erdős #1102. Independent AI audits passed; no human peer review or priority claim.

## 1. The slope-bank reduction (after Yudin)

Fix an integer \(J\ge2\). Let \(S\) be a finite nonempty set of positive integers all of whose prime factors are at most \(J\), and let \(S'\) contain every \(\ell k\) with \(\ell\in S,\ 1\le k\le J\). Write \(A=|S|\), \(A'=|S'|\), and \(d=\pi(J)\). Set \(L=\operatorname{lcm}(S)\). Consider the \(A(J+1)\) distinct affine factorials
\[
 F_{\ell,j}(t)=(Lt/\ell+j)!,\qquad \ell\in S,\quad 0\le j\le J .
\]
Their arguments are positive integers for positive integer \(t\); different slopes have different arguments for all \(t>J\), and the same slope has distinct intercepts. Each factorial has an expression
\[
 F_{\ell,j}(t)=\Phi_{\ell}(t)\ell^{-j}
          \prod_{k=1}^{j}(Lt+\ell k),\qquad
 \Phi_{\ell}(t)=(Lt/\ell)!.
\]
Thus the formal exponent vectors can be placed in \(C_m^R\), \(R=A+A'+d\): one generator for each base \(\Phi_\ell\), each possible offset factor \(Lt+v\) with \(v\in S'\), and each prime at most \(J\) (to account for the denominator \(\ell^j\)). No algebraic independence of these formal generators is needed. A nonempty zero-sum subsequence gives a product whose exponents on all these generators are divisible by \(m\). This product is the \(m\)-th power of a positive rational number for every sufficiently large integer \(t\); because the product is an integer, that rational number is an integer. Its number of factors is divisible by \(m\), because each base generator occurs once per chosen factor in its row. It is enough to have
\[
 A(J+1)\ge \mathsf D(C_m^R),
\]
where \(\mathsf D\) is the Davenport constant. The zero-sum subfamily can be taken of size at most \(A(J+1)\) (or at most \(\mathsf D\) by first truncating the list).

## 2. Small-expansion smooth banks

Fix a real \(\alpha>0\) independently of \(J\), and take \(J\to\infty\). Divide the primes at most \(J\) into small primes \(p\le\sqrt J\) and large primes \(\sqrt J<p\le J\). The latter number is \(D=\pi(J)-\pi(\sqrt J)\sim J/\log J\). Put \(B=J\), \(E=\lfloor\alpha D\rfloor\), and \(v_p=\lfloor\log J/\log p\rfloor\) for small primes. Define \(S\) by allowing
\[
 0\le e_p\le Bv_p \quad(p\le\sqrt J),\qquad
 \sum_{\sqrt J<p\le J}e_p\le E,\quad e_p\ge0
\]
as the prime exponents of \(\ell\). Define \(S'\) by replacing \(B\) by \(B+1\) in the small box and \(E\) by \(E+1\) in the large simplex. Every integer \(1\le k\le J\) has small-prime exponents at most \(v_p\) and at most one large prime factor counted with multiplicity, so indeed \(S'\supset S\{1,\ldots,J\}\).

Counting by stars and bars,
\[
 A=\prod_{p\le\sqrt J}(Bv_p+1)\binom{D+E}{E},\qquad
 \frac{A'}A=\prod_{p\le\sqrt J}\frac{(B+1)v_p+1}{Bv_p+1}
               \frac{D+E+1}{E+1}.
\]
The product in the ratio is between 1 and \(\exp(\pi(\sqrt J)/J)=1+o(1)\), while the last ratio tends to \(1+1/\alpha\). The small-box logarithm is \(O(\sqrt J\log J)=o(D)\). By Stirling,
\[
 \log A=(f(\alpha)+o(1))\,\frac J{\log J},\quad
 f(\alpha)=(1+\alpha)\log(1+\alpha)-\alpha\log\alpha.
\]
In particular \(d/A=o(1)\), so \(R/A=2+1/\alpha+o(1)\). This is the new bank construction: almost all primes up to \(J\) can enter a multiplier \(k\le J\) at most once in total, making the simplex expansion constant instead of growing with dimension.

Suppose we have \(\mathsf D(C_m^R)\le C mR+O(1)\) uniformly in the rank for all large \(m\) under consideration. For any fixed \(\eta>0\), take
\[
 J=\left\lceil \big[C(2+1/\alpha)+\eta\big]m\right\rceil .
\]
For large \(m\) the required inequality in §1 holds. Therefore
\[
 \limsup\frac{\log N_{\rm aff}(m)}{m/\log m}
 \le C(2+1/\alpha)f(\alpha),
 \tag{1}
\]
by first letting \(m\to\infty\) with fixed \(\eta\) and then \(\eta\downarrow0\). Here \(\log(J+1)=o(J/\log J)\). For prime powers, Olson's classical exact bound \(\mathsf D(C_m^R)=1+R(m-1)\) gives \(C=1\). Taking \(\alpha=3/10\) gives \((2+1/\alpha)f(\alpha)=3.7454153872\ldots\), proving the first assertion.

Even using only the classical van Emde Boas–Kruyswijk bound \(\mathsf D(C_m^R)\le m(1+(R-1)\log m)\), choosing \(J\) a sufficiently large constant times \(m\log m\) gives \(\log N_{\rm aff}(m)=O(m)\) for arbitrary \(m\). The next section improves it further.

## 3. Uniform Davenport bound: Wang's argument and asymptotic optimization

We include the short argument for the required group-theoretic estimate, adapted from [Guoqing Wang, *Disproving Conjectures on the Davenport and Narkiewicz Constants*, v5, §6](https://arxiv.org/abs/2609.29878v5). Independent recent work of Han and Zhang [arXiv:2610.15102](https://arxiv.org/abs/2610.15102) also gives a uniform rank–exponent bound; no assumption about either preprint's peer review is needed for the argument below.

Let \(P\) be the largest exact prime-power factor of \(m\), say \(P=p^a\), and \(Q=m/P\). Then \(C_m^R\cong H\times U\), \(H=C_P^R,\ U=C_Q^R\). Work over an algebraically closed field \(K\) of characteristic \(p\), so \(Q\)-th roots of unity form a group of order \(Q\) and Fourier evaluation on the characters of \(U\) gives an injective decomposition of \(K[H\times U]\). Consider any sequence \(g_i=(h_i,u_i)\), \(1\le i\le T\), and choose independently uniform \(Q\)-th roots of unity \(\xi_i\). If the sequence were zero-sum-free, the coefficient of the identity basis element in
\[
 Z=\prod_{i=1}^T(X^{g_i}-\xi_i)
\]
would be the nonzero quantity \(\prod_i(-\xi_i)\), because only the empty subset could contribute. Thus \(Z\ne0\).

For each character \(\chi\) of \(U\), its Fourier component is
\[
 Z_\chi=\prod_i(\chi(u_i)X^{h_i}-\xi_i)\in K[H].
\]
Whenever \(\chi(u_i)=\xi_i\) the factor is a unit scalar times an augmentation-ideal element. The augmentation ideal has zero \(R(P-1)+1\)-st power, directly from \(K[H]\cong K[y_1,\ldots,y_R]/(y_1^P,\ldots,y_R^P)\) with \(y_j=X^{e_j}-1\). Thus \(RP\) matches suffice for \(Z_\chi=0\). For each fixed \(\chi\) the match count \(M_\chi\) is binomial \((T,1/Q)\). For \(C>1\) and \(T\ge C mR\),
\[
 \Pr(M_\chi< RP)
 \le C^{RP}\left(1-\frac{1-1/C}{Q}\right)^T
 \le \exp[-RP(C-1-\log C)].
\]
The union bound over \(Q^R\) characters is strictly below 1 if
\[
 C-1-\log C>\frac{\log Q}{P}.
 \tag{2}
\]
In that case some choice of the roots makes every Fourier component vanish, contradicting zero-sum-freeness. This proves \(\mathsf D(C_m^R)\le\lceil CmR\rceil\) under (2); the prime-power case also follows directly from the nilpotent ideal argument with \(Q=1\).

Since \(m\mid\operatorname{lcm}(1,\ldots,P)\), we have \(\log Q\le\psi(P)-\log P\), where \(\psi\) is the Chebyshev function. As \(m\to\infty\), necessarily \(P\to\infty\), and the prime number theorem gives \(\psi(P)/P=1+o(1)\). Hence every fixed \(C>c_*\), with \(c_*=3.1461932206\ldots\) the unique root greater than 1 of \(C-1-\log C=1\), is permitted in (1) for all sufficiently large \(m\), uniformly in \(R\). Let \(C\downarrow c_*\) and use \(\alpha=3/10\). This gives \(c_*(2+1/\alpha)f(\alpha)=11.7838004997\ldots\), proving the second assertion. For a sequence of exponents with \(\log Q=o(P)\), the same argument permits every fixed \(C>1\); the prime-power numerical bound in fact applies to those exponents too.

The stated asymptotic numerical upper bounds can equivalently be kept in their exact expressions (1) with \(\alpha=3/10\) and \(C=1\) or \(c_*\); for example \(3.146194-1-\log(3.146194)>1\), and using this upper value still gives a coefficient below 11.784.

## 4. Near-prime-power constant for almost every exponent

The stronger numerical coefficient holds with a particularly small exceptional set. On a dyad \(M/2\le m\le M\), put \(Y=\log M\,\log\log M\). If the largest exact prime power \(P>Y\), then \(\log Q/P\le 1/\log\log M\), so by (2) any fixed \(C>1\) works uniformly for sufficiently large \(M\). Otherwise every prime divisor of \(m\) is at most \(Y\). The number of such integers up to \(M\) is \(M^{o(1)}\): with \(\sigma=(\log\log M)^{-1/2}\), Rankin's elementary bound is
\[
 \Psi(M,Y)\le M^\sigma\prod_{p\le Y}(1-p^{-\sigma})^{-1}.
\]
The logarithm of the product over \(p\le e^{1/\sigma}\) is \(O(e^{1/\sigma}\log(1/\sigma))=o(\log M)\). For the larger primes the logarithm is bounded by a constant times \(\sum_{k\le Y}k^{-\sigma}=O(Y^{1-\sigma})=o(\log M)\). Also \(\sigma\log M=o(\log M)\). This proves the claimed bound on a dyad, and summing dyadically preserves \(M^{o(1)}\). For each fixed numerical tolerance in the coefficient above 3.745416, choose \(C>1\) and the slack in \(J\) sufficiently small; the finitely many small exponents contribute only a constant to the exception count.

## 5. Small explicit example: fifteen factorials making a cube

For \(m=3\), there is a direct construction unrelated to the size estimates. Let \(L=72\) and take the five pairs \((\ell,x)\) given by
\[
 (12,0),\ (8,0),\ (4,8),\ (9,0),\ (3,9).
\]
For each set \(a=(Lt+x)/\ell\) and include the three factorials \((a-1)!,a!,(a+1)!\). The slopes \(6,9,18,8,24\) are distinct, and the fifteen arguments are distinct for sufficiently large \(t\). Replacing \(t\) by \(t+1\) ensures nonnegative intercepts. The product of the three factors is
\[
 ((a-1)!)^3 a^2(a+1)
 = \big((a-1)!/\ell\big)^3 (Lt+x)^2(Lt+x+\ell).
\]
The directed intervals \(0\to12,\ 0\to8\to12,\ 0\to9\to12\) make the exponent at \(0\) equal to 6, at each of \(8,9,12\) equal to 3, and give no other linear factors. The whole product is thus a rational cube, and being a positive integer is an integer cube. The companion [sharp affine lower-bound theorem](factorial-affine-sharp-cubes.md) now proves that this example is minimal, and more generally that the affine minimum grows at least as \((\log 2-o(1))m^3/(\log m\,\log\log m)\).

## References

- P. Erdős and R. L. Graham, *On products of factorials* (1976), [original paper](https://www.renyi.hu/~p_erdos/1976-25.pdf), p. 354.
- F. Yudin, *Square products of factorials and a conjecture of Erdős and Graham*, [arXiv:2610.01899v1](https://arxiv.org/abs/2610.01899v1), Appendix A.
- G. Wang, *Disproving Conjectures on the Davenport and Narkiewicz Constants*, [arXiv:2609.29878v5](https://arxiv.org/abs/2609.29878v5), §6 (probabilistic group-algebra method).
- D. Han and H. Zhang, *Davenport Constants of Finite Abelian Groups*, [arXiv:2610.15102v1](https://arxiv.org/abs/2610.15102v1).
