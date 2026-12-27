# Signed-digit rigidity for primitive dyadic components and their square-root divisors

AI-assisted unconditional partial proof, 27 December 2026. This extends the [algebraic-block divisor method](dyadic-algebraic-block-divisor-rigidity.md) from prime-rank whole rows and individual native square owners to arbitrary composite actual divisors of primitive cyclotomic components at **all exponents, for both signs**. The sole Aurifeuillian case is handled by two canonical primitive limbs. This is a complexity restriction, not a squarefree-infinitude theorem.

## 1. Components and statements

Let \(n\ge3\), choose \(I=n\) for \(2^n-1\) or \(I=2n\) for \(2^n+1\), and set \(N_0=\Phi_I(2)>0\). The cyclotomic polynomial convention is the usual monic \(\Phi_j\). If \(I\not\equiv4\bmod8\), take \(N=N_0\).

If \(I=4k\) with \(k\) odd, use either canonical primitive limb \(N=N_{k,\epsilon}\), \(\epsilon=\pm1\), defined as follows. Put \(\chi_8(a)=(2/a)\) for odd \(a\), the real primitive quadratic character modulo eight. Let \(P_{k,\epsilon}\in\mathbb Z[X]\) be the primitive irreducible polynomial with positive leading coefficient whose roots are precisely
\[
  \frac{\zeta_{8k}^{a}}{\sqrt2},\qquad (a,8k)=1,\quad \chi_8(a)=\epsilon ,
\]
where \(\zeta_q=\exp(2\pi i/q)\). Set \(N_{k,\epsilon}=|P_{k,\epsilon}(1)|\). The proof below establishes that these are well-defined positive coprime integer factors with product \(N_0\). It is important to choose one limb, not a divisor spanning both limbs.

For any integer \(1<U<N\) dividing \(N\), put
\[
 L=\log_2U,\qquad R=\log_2(N/U),\qquad
 t=w_{\pm,2}(U),\quad K=\lceil2n/R\rceil,\quad
 Z=\left\lceil\frac{5n}{2L}\right\rceil.
\]
The signed weight \(w_{\pm,2}\) is the smallest number of signed nonnegative integer powers of two summing to the integer. Then
\[
 \boxed{ KZ^{t-1}\log_2(3t)> L/16. }\tag{1}
\]
If \(U\le\sqrt N\), regardless of whether \(U^2\mid N\), the stronger bound is
\[
 \boxed{ Z^{t-1}\log_2(3t)> L/16. }\tag{2}
\]
Consequently for bounded \(t\), every below-square-root divisor satisfies \(L=O_t(n^{(t-1)/t})\). For \(L\ge\eta n\), \(\eta>0\) fixed, such a divisor has weight at least \((1-o(1))\log n/\log\lceil5/(2\eta)\rceil\). Section 4 sharpens the leading constant.

In particular, for either sign and every exponent, every product of native square owners whose square divides a single indicated component has this complexity restriction. Primes with order \(I\) have their entire valuation in \(\Phi_I(2)\), by the cyclotomic order and separability criterion (they exceed \(I\)); in the split case the coprime limbs assign the valuation to exactly one limb. No representation or primality of the remaining cofactor is needed. The statement also applies to divisors not satisfying the native criterion. It does not assert that any such owner exists or preclude unrestricted signed weight.

## 2. Primitive limbs and uniform height control

For odd \(k\), \(\Phi_{4k}(2X^2)\) has roots \(\zeta_{8k}^a/\sqrt2\) indexed by reduced residues modulo \(8k\). An automorphism of \(\mathbb Q(\zeta_{8k})\) with exponent \(b\) multiplies \(\sqrt2\) by \(\chi_8(b)\). Thus it sends a root label \(a\) to \(ab\) when \(\chi_8(b)=1\), and to \(ab+4k\) otherwise. In the latter case the added \(4k\equiv4\bmod8\) negates the character; the resulting label has the same character as \(a\). The stabilizer is exactly the identity and the exponent \(1+4k\): fixing \(\zeta^a/\sqrt2\) requires multiplication of \(\zeta^a\) by \(+1\) or \(-1\), and both possibilities indeed work. Each character class is therefore one orbit of size \(J_k=\varphi(4k)\).

This proves the rational factorization into exactly two irreducible factors. By Gauss's lemma they can be chosen primitive integral with positive leading coefficients, and their product is \(\Phi_{4k}(2X^2)\), which is primitive because its constant term is 1. Each factor has constant term of absolute value 1. All its roots have modulus \(1/\sqrt2\), so its leading coefficient is exactly \(2^{J_k/2}\). Evaluating at 1 gives the stated product. None of the evaluated factors vanish.

If \(b\mid k\), \(h=k/b\) is odd, and the roots above satisfy
\[
 2^{(h-1)/2}\left(\frac{\zeta_{8k}^a}{\sqrt2}\right)^h
 =\frac{\zeta_{8b}^a}{\sqrt2}.
\]
The character class is preserved. Consequently
\[
 P_{k,\epsilon}(X)\mid P_{b,\epsilon}(2^{(h-1)/2}X^h)
 \quad \text{in }\mathbb Z[X]                                   \tag{3}
\]
by rational divisibility and Gauss's lemma. In particular \(N_{k,\epsilon}\mid |P_{b,\epsilon}(2^{(h-1)/2})|\). Taking \(b=1\), the two evaluated parent factors are \(2^k+1\pm 2^{(k+1)/2}\) (up to which character label is assigned). They are odd and their difference is a power of two. Their gcd is 1, thus the primitive limbs are coprime.

We need error bounds uniform in the cyclotomic degree. For every positive \(D\) and integer \(v\ge2\),
\[
 |\log_2\Phi_D(2^v)-v\varphi(D)|
 \le\frac{2^{-v}}{(1-2^{-v})^2\log 2}<1 .                    \tag{4}
\]
This follows by taking the logarithm of the usual Möbius product and bounding the sum over its divisors by the full geometric series of \(-\log(1-2^{-va})\), \(a\ge1\).

For the limbs let \(b\) be odd, \(v\) odd and at least 16, \(J=\varphi(4b)\), and \(x=2^{(v-1)/2}\). Then
\[
 \left|\log_2|P_{b,\epsilon}(x)|-Jv/2\right|<1.                \tag{5}
\]
Indeed the sum \(S_\ell\) of the \(\ell\)-th powers of the roots after multiplying them by \(\sqrt2\) is half the ordinary Ramanujan sum at modulus \(8b\), plus or minus half its character-twisted analogue. The ordinary sum has absolute value at most \((8b,\ell)\le\ell\). Chinese remaindering the twisted sum into modulus eight and the odd modulus \(b\), the former has absolute value at most 4, the latter is a Ramanujan sum at a unit multiple of \(\ell\), of absolute value at most \((b,\ell)\le\ell\). Thus \(|S_\ell|\le(5/2)\ell\). Expanding the logarithmic root product at \(y=2^{v/2}\), and using the known leading coefficient, the error is at most
\[
 \frac1{\log2}\sum_{\ell\ge1}\frac{|S_\ell|}{\ell} y^{-\ell}
 \le \frac{5}{2(y-1)\log2}<1,
\]
as claimed. This bound is uniform in \(b\).

## 3. Algebraic blocks for arbitrary exponents

Use a shortest signed representation \(U=\sum_{i=1}^t\epsilon_i2^{a_i}\) with distinct exponents \(a_i\ge0\), one equal to zero since \(U\) is odd. The standard reduction in the earlier paper gives \(a_i\le L+1\): a highest exponent beyond \(\lfloor L\rfloor+1\) would require a negative bit at the next lower exponent, which could combine to shorten the sum. In particular \(t\ge2\).

Suppose (1) fails. Simultaneously approximate the \(t-1\) nonconstant coordinates using the standard \(Z^{t-1}\) box argument: some \(1\le q\le Z^{t-1}\) gives integers \(j_i\) with
\[
 m=Kq,\qquad |ma_i/n-j_i|\le 1/Z .
\]
For the constant coordinate use \(j_i=0\). As \(U<N\le 2^n+1\), \(L<n+1\). Hence \(m\log_2(3t)\le L/16\), \(m/n<1/16\), and on putting \(g=(m,n)\), \(n'=n/g\), \(m'=m/g\), we have \(n'>16\). Define \(D=I/n'\), an integer equal to \(g\) or \(2g\), and \(J=\varphi(D)\le g\). Put
\[
 \theta=2^{1/m'},\quad B=\theta^{n'},\quad
 \Delta_i=m'a_i-n'j_i,\quad s_0=-\min_i\Delta_i,\quad
 f(T)=\sum_i\epsilon_i\theta^{s_0+\Delta_i}T^{j_i},
 \quad F(T)=\Phi_D(T^{m'}).
\]
All \(j_i\ge0\); the omitted coordinate gives \(s_0\ge0\), and all residual exponents are between 0 and \(2n'/Z\). Thus \(f\in\mathcal O_{\mathbb Q(\theta)}[T]\) and \(f(B)=\theta^{s_0}U\ne0\). Also \(\Phi_I(X)\mid\Phi_D(X^{n'})\), since every primitive \(I\)-th root raised to \(n'\) has order \(D\). In particular \(N\mid F(B)\).

By (4), \(L\le Jn'+1-R\). The complementary-height condition \(mR/n\ge2\) implies
\[
 j_i\le Jm'-mR/n+2m/n+1/Z<Jm'=\deg F.                       \tag{6}
\]
When \(D\equiv4\bmod8\) and \(n'\) is odd, \(I\equiv4\bmod8\); then the chosen limb divides \(P_{D/4,\epsilon}(2^{(n'-1)/2})\) by (3). Using (5) instead gives \(L\le Jn'/2+1-R\), so (6) sharpens to \(j_i<Jm'/2\).

For the stronger statement (2), suppose its opposite and instead take \(m=q\), omitting \(K\). Since \(U\le\sqrt N\), \(L\le(n+1)/2\), hence \(Z\ge4\). The other construction and \(n'>16\) are unchanged. Now \(L\le(Jn'+1)/2\) directly, and
\[
 j_i\le Jm'/2+1.5m/n+1/Z<Jm'.
\]
In the limb exception \(L\le(Jn'/2+1)/2\), giving \(j_i\le Jm'/4+1.5m/n+1/Z<Jm'/2\), since \(Jm'\ge2\). Thus the same degree bounds hold, without any condition on \(R\).

### Coprimality

Let \(E=\mathbb Q(\zeta_{Dm'})\), containing the roots of \(F\) and all \(m'\)-th roots of unity (one primitive \(Dm'\)-th root is a root of \(F\)). The cyclic Kummer extension \(E(\theta)/E\) has degree \(\delta\mid m'\) with \(\theta^\delta\in E\). A positive pure radical \(2^{1/a}\) belongs to an abelian number field only if \(a\le2\): for \(a>2\), the real field it generates has degree \(a\) by Eisenstein and nonreal conjugates, hence is not normal. Therefore \(\delta=m'\) or \(m'/2\).

Write \(A_j=\sum_{i:j_i=j}\epsilon_i2^{a_i}\in\mathbb Z\). Some \(A_j\ne0\), because \(\sum A_j=U\). For a root \(\zeta\) of \(F\), group
\[
 \theta^{-s_0}f(\zeta)=\sum_j A_j\theta^{-n'j}\zeta^j
\]
by \(j\bmod\delta\). As \((n',m')=1\), the groups lie on distinct basis powers of \(\theta\) over \(E\); each contains a rational polynomial evaluated at \(\gamma=\zeta^\delta/\theta^{n'\delta}\in E\), up to a nonzero scalar in \(E\). The group polynomials have degrees strictly less than \(Jm'/\delta\), and at least one is nonzero.

If \(\delta=m'\), \(\gamma\) is a rational multiple of a primitive \(D\)-th root of unity. Its degree \(J\) suffices.

If \(\delta=m'/2\), \(n'\) is odd, and \(\gamma\) is a rational multiple of \(\rho/\sqrt2\) where \(\rho^2\) is primitive of order \(D\).
* If \(D\) is odd, \(\rho\) has order \(D\) or \(2D\), and \(\mathbb Q(\rho)\) has odd conductor and degree \(J\). Adjoining \(\sqrt2\) doubles its degree (the quadratic field has conductor 8). An automorphism fixing \(\rho/\sqrt2\) must send \(\rho\) to itself or its negative. Negation changes its order, so the stabilizer in the compositum is trivial. The degree is \(2J\).
* If \(D\equiv2\bmod4\), \(\rho\) is primitive of order \(2D\), \(\mathbb Q(\rho)\) has degree \(2J\) and does not contain \(\sqrt2\). The compositum has degree \(4J\). At most two automorphisms can fix \(\rho/\sqrt2\), as the image of \(\rho\) must be \(\pm\rho\) and the sign of \(\sqrt2\) is then forced. The degree is at least \(2J\).
* If \(8\mid D\), the field \(\mathbb Q(\rho)\) of degree \(2J\) contains \(\sqrt2\). The only possible nonidentity stabilizer sends \(\rho\) to \(-\rho\), by exponent \(1+D\bmod2D\), but this fixes \(\sqrt2\) since \(D\) is divisible by 8. Hence the degree is \(2J\).
* If \(D\equiv4\bmod8\), the same negation automorphism negates \(\sqrt2\). The degree is \(J\), not \(2J\). This is precisely the limb exception, since \(n'\) is odd. The sharper degree gap \(j_i<Jm'/2\) gives group degree \(<J\), still sufficient.

No nonzero group polynomial can vanish at \(\gamma\). Independence over \(E\) proves \(f(\zeta)\ne0\) for every root of \(F\).

### Resultant norm

The integral resultant \(\mathcal R=\operatorname{Res}(F,f)\ne0\). Its integral Bezout identity evaluated at \(B\) gives \(\mathcal R\in U\mathcal O_{\mathbb Q(\theta)}\). Hence \(|N_{\mathbb Q(\theta)/\mathbb Q}(\mathcal R)|\ge U^{m'}\), the field degree being \(m'\) by Eisenstein. Because \(F\) is monic and all roots have absolute value 1, each conjugate of the resultant is bounded by
\[
 (t\,2^{2n'/(m'Z)})^{Jm'} .
\]
Average logarithms across embeddings, obtaining
\[
 L\le Jm'\log_2 t+2Jn'/Z
 \le m\log_2(3t)+2n/Z
 \le L/16+4L/5<L.
\]
This contradiction proves (1) and (2). Taking logarithms gives the stated asymptotic consequences of (2), using \(Z\ll n/L\). For (1) the same logarithmic conclusion holds when both \(L\) and \(R\) are bounded below by fixed positive multiples of \(n\). No whole-row reciprocal digit-run estimate has been assumed for the primitive component; the omitted old factors need not have bounded signed weight.

## 4. Oscillation-norm sharpening

For below-square-root divisors, choose \(0<\alpha<1/8\), let \(\rho=(1-\alpha)L/n\), and for sufficiently large \(n\) use the oscillation Minkowski body from the [general-base refinement](general-base-algebraic-divisor-rigidity.md). With one coordinate omitted, the lattice of vectors \((m,ma_i/n-j_i)\) has determinant one. The region with \(|m|\le (2/t)(2/\rho)^{t-1}\) and oscillation of the error coordinates including 0 at most \(\rho\) has volume \(2^{t+1}\), giving a nonzero point with \(m>0\) because \(\rho<1\). Consequently
\[
 \boxed{ \frac2t(2/\rho)^{t-1}\log_2(3t)>\alpha L/2. }\tag{7}
\]
For if not, the resulting \(m\log_2(3t)\le\alpha L/2\); \(m/n<1/16\) and \(n'>16\) still hold. The integer \(j_i\) are nonnegative since \(\rho<1\). The ordinary degree gap now gives \(j_i\le Jm'/2+1.5m/n+\rho<Jm'\) for \(Jm'\ge2\); if \(Jm'=1\), then \(m'=J=1\), \(D=1\) or 2, \(g=m\le2\), and \(L\le(n'+1)/2\). Thus \(j_i\le(L+1)/n'+\rho\le1-\alpha/2+O(1/n)<1\). In the exceptional half-field branch \(D\equiv4\bmod8,\ m'\ge2,\ Jm'\ge4\), and \(j_i\le Jm'/4+1.5m/n+\rho<Jm'/2\). This proves the required degree bounds for all sufficiently large \(n\).

The residual exponent interval has length at most \(n'\rho\). The identical resultant proof gives \(L\le Jn'\rho+Jm'\log_2 t\le n\rho+\alpha L/2<L\), proving (7). If \(L\ge\eta n\), take logarithms then let the fixed \(\alpha\downarrow0\) after the asymptotic limit. Thus
\[
 \liminf \frac{t}{\log n}\ \ge\ \frac1{\log(2/\eta)}.
\]
At \(L=n/2-o(n)\) this yields \(t\ge(1-o(1))\log_4 n\), now also for composite divisors and either sign. The result is structural; it does not force actual repeated prime factors, or their product, to have low signed weight. The fixed positive translating integer cases of Erdős #1102 remain open.
