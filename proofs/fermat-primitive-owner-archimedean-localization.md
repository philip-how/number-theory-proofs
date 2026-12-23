# Archimedean localization of actual primitive prime ideals in dyadic cyclotomic towers

*AI-assisted partial proof, 23 December 2026. This estimates the archimedean cost of products of actual conjugate principal divisors, including those containing a genuine primitive square owner. At sufficiently small archimedean size the estimate also applies to every generator of the same fractional ideal, not merely to the displayed conjugate product. It does not rule out arbitrary isolated Wieferich primes.*

## 1. A localization theorem

Fix \(s\ge0\), an odd prime \(r\ge5\), an integer \(j\ge1\) and an integral base \(A\ge2\). Put
\[
 B=2^{s+1},\qquad M=r^j,\qquad D=BM,\qquad
 H_j=((\mathbb Z/B\mathbb Z)^\times\times(\mathbb Z/M\mathbb Z)^\times)/\langle(-1,-1)\rangle,
\]
and \(N=|H_j|=\varphi(B)\varphi(M)/2\). Choose primitive roots of unity \(\eta_B,\xi_M\) of the indicated orders and set \(\zeta_D=\eta_B\xi_M\). For \(a=(b,c)\in H_j\), let \(\zeta^a=\eta_B^b\xi_M^c\) with either simultaneous sign choice, and in the maximal real subfield \(F_j=\mathbb Q(\zeta_D)^+\) put
\[
 Q_a(A)=(A-\zeta^a)(A-\zeta^{-a})>0
\]
at the chosen complex embedding (indeed it is totally positive). For an integral vector \(v=(v_a)_{a\in H_j}\), consider the normalized principal element
\[
 V(A,v)=A^{-2\sum_a v_a}\prod_{a\in H_j}Q_a(A)^{v_a}.
\]
Write
\[
 \mathcal L(V)=\frac1N\sum_{\sigma:F_j\hookrightarrow\mathbb R}
                     |\log|\sigma V||.
\]
This is **archimedean mean absolute logarithm**, not the full Weil height. For example, rational normalization by a power of \(A\) intentionally removes the common archimedean constant.

Let \(\pi:H_j\to H_{j-1}\) be reduction of the \(r^j\) coordinate (at \(j=1\), \(H_0=(\mathbb Z/B\mathbb Z)^\times/\langle-1\rangle\)). Let \(P_jv\) be the deviation of \(v\) from its average on each \(\pi\)-fiber:
\[
 (P_jv)_a=v_a-\frac1{|\pi^{-1}(\pi a)|}
                  \sum_{\pi a'=\pi a}v_{a'} .
\]
Then
\[
 \boxed{\displaystyle
 \mathcal L(V)\ \ge\
 \frac{8(1-\log2)}{5\varphi(B)} A^{-2^s}\|P_jv\|_\infty .}\tag{1}
\]
In particular if the integral exponents vary within even one fiber, the right side is at least \(4(1-\log2) A^{-2^s}/(5\varphi(B))\). The constant is fully uniform in \(r,j,A\).

This includes actual primitive square owners. Suppose \(p\) has \(\operatorname{ord}_p(A)=D\); then \(p\nmid A D\), and \(p\) splits completely in \(\mathbb Q(\zeta_D)\) and \(F_j\). Orient the prime of the full cyclotomic field where \(\zeta_D\equiv A\pmod p\), and put \(h=v_p(\Phi_D(A))\). The reductions of the distinct primitive \(D\)-th roots are distinct. One of \(A-\zeta^a,A-\zeta^{-a}\) has valuation \(h\) and the other zero at the corresponding prime, and both have valuation zero at every other pair of primes over \(p\). Thus in \(F_j\) the valuations of \(Q_a(A)\) over \(p\) are exactly \(h\) at one prime and zero at all the others. The actual \(p\)-valuation vector of \(V\), apart from the orientation/permutation of primes, is \(h v\). No assumption is made about other factors of \(\Phi_D(A)\). At \(A=2\), \(h\ge2\) is precisely a genuine new primitive prime-square owner of the fixed plus value \(2^{2^s r^j}+1\).

Consequently a product from this bank below the threshold in (1) **cannot separate the valuations of two \(p\)-prime places in a single rank-reduction fiber**: its exponent vector, and therefore its \(p\)-valuation vector, must be pulled back from the lower rank. This is an actual local restriction at such \(p\), not a model in which factors are replaced by candidate congruence classes.

## 2. Proof by explicit Fourier inversion

On the finite group \(H_j\) set \(f(a)=\log|A-\zeta^a|\). We use the unnormalized transform \(\widehat g(\psi)=\sum_{a\in H_j}g(a)\overline{\psi(a)}\) and convolution \((g*w)(a)=\sum_b g(ab^{-1})w(b)\). A character \(\psi\) of \(H_j\) consists of a pair \((\lambda,\chi)\) on the two unit groups, satisfying \(\lambda(-1)\chi(-1)=1\). The projector \(P_j\) retains exactly the characters for which \(\chi\) is primitive modulo \(M\): a character factors through \(H_{j-1}\) exactly when its \(r\)-part does. At \(j=1\), this simply excludes the principal \(r\)-character.

For clarity choose the roots as \(\eta_B=\exp(2\pi i/B)\), \(\xi_M=\exp(2\pi i/M)\); any other choice permutes the labels and adjoints the same formulas. In the chosen embedding,
\[
 f(b,c)=\log A-\sum_{m\ge1}\frac{A^{-m}}m
                  \cos(2\pi b m/B+2\pi c m/M).
\]
If \(\chi\) is primitive modulo \(M\), Gauss sums and the parity condition give
\[
 \widehat f(\lambda,\chi)
    =-\frac12\tau_M(\overline\chi)\,E_\lambda(\chi),\qquad
 E_\lambda(\chi)=\sum_{m\ge1}\frac{A^{-m}}m T_\lambda(m)\chi(m),\tag{2}
\]
where \(T_\lambda(m)=\sum_{b\in(\mathbb Z/B\mathbb Z)^\times}
 \overline{\lambda(b)}e(bm/B)\), \(e(x)=\exp(2\pi i x)\).
Indeed the constant term disappears, the transform on \(H_j\) is half that on the product group, and the two complex exponentials in the cosine give the same sum because \(\lambda(-1)\chi(-1)=1\). The primitive Gauss identity is \(\sum_c\overline{\chi(c)}e(cm/M)=\tau_M(\overline\chi)\chi(m)\), including zero when \(r\mid m\).

If \(\lambda\) is nonprincipal, its primitive conductor is \(2^t\) with \(t\ge2\). Put \(m_0=B/2^t\). Splitting \(b\) into classes modulo \(2^t\) gives \(T_\lambda(m)=0\) unless \(m=m_0u\) with \(u\) odd; in that case \(T_\lambda(m_0u)=m_0\tau_{2^t}(\overline\lambda^{\,*})\lambda^*(u)\), where \(\lambda^*\) is the primitive inducing character. If \(\lambda\) is principal, put \(m_0=B/2\); the dyadic Ramanujan sum is zero unless \(m_0\mid m\), and \(T_\lambda(m_0u)=m_0(-1)^u\). In either case \(m_0\le2^s\), and the first nonzero term of \(E_\lambda\) is \(d_\lambda\chi(m_0)\) with \(|d_\lambda|\ge A^{-2^s}\). The sum of the absolute values of the later coefficients divided by \(|d_\lambda|\) is at most
\[
 \sum_{u\ge2} A^{-m_0(u-1)}/u
     \le \sum_{u\ge2}2^{-(u-1)}/u=2\log2-1<1.
\]
Since \(m_0\) is prime to \(r\), this both proves that \(E_\lambda(\chi)\ne0\) and allows its reciprocal to be expanded as a convergent geometric series in Dirichlet monomials. Namely
\[
 E_\lambda(\chi)^{-1}
   =\chi(m_0)^{-1}\sum_{n\ge1}c_{\lambda,n}\chi(n),\qquad
 \sum_n|c_{\lambda,n}|\le
 L=\frac{A^{2^s}}{2(1-\log2)}.                              \tag{3}
\]
The coefficients depend on \(A,B,\lambda\), not on \(\chi\). Terms at \(r\mid n\) are zero and may be omitted. The estimate on coefficient mass follows by multiplying absolutely convergent series: the mass of the inverse is bounded by the reciprocal of the leading coefficient times the reciprocal of one minus the normalized tail mass.

Define the inverse kernel only on top \(r\)-frequency modes,
\[
 K(a)=\frac1N\sum_{\lambda,\chi\ {\rm top}}
          \frac{(\lambda\chi)(a)}{\widehat f(\lambda,\chi)},
 \qquad (K*f)*w=P_jw\quad\text{for every vector }w.
\]
In view of (2), \(1/\widehat f=-2\overline{\tau_M(\overline\chi)}E_\lambda(\chi)^{-1}/M\), since \(|\tau_M(\overline\chi)|^2=M\). The following cancellation is important for the uniform bound. For each \(\epsilon=\pm1\) and each \(r\)-unit \(z\),
\[
 \left|\sum_{\substack{\chi\bmod M\ {\rm primitive}\\\chi(-1)=\epsilon}}
    \overline{\tau_M(\overline\chi)}\chi(z)\right|\le \varphi(M)+1. \tag{4}
\]
At \(j\ge2\), every imprimitive character modulo \(M\) has zero Gauss sum: group the sum in the fibers modulo \(r^{j-1}\), where the character is constant and the \(r\) exponentials cancel. Thus extend the sum in (4) to all characters of the specified parity. Expanding the Gauss sum and using full parity character orthogonality gives exactly \(\frac{\varphi(M)}2(e(-z^{-1}/M)+\epsilon e(z^{-1}/M))\). Its modulus is at most \(\varphi(M)\). At \(j=1\), the only omitted character is principal, whose Gauss sum has modulus one, giving the extra one in (4).

Insert (3) in the kernel and use (4) for each \(\lambda\). Since \(\varphi(M)\ge4\), the bound becomes
\[
 \|K\|_\infty
 \le\frac{2}{MN}\varphi(B)L(\varphi(M)+1)
 \le\frac{5L}{M}.                                           \tag{5}
\]
Let \(w_a=v_{a^{-1}}\). Then the archimedean logarithms of \(V\) constitute twice
\[
 g=f*w-\log A\sum_a v_a.
\]
The projector annihilates constants, hence \(K*g=P_jw\). Its infinity norm equals \(\|P_jv\|_\infty\), because inversion permutes the reduction fibers. Inequality (5) yields
\[
 \|P_jv\|_\infty\le(5L/M)\|g\|_1
                      =(5LN/(2M))\mathcal L(V).
\]
As \(N=\varphi(B)\varphi(M)/2\le\varphi(B)M/2\), substitution of \(L\) gives (1). If an integral fiber is nonconstant then two entries differ by at least one, so at least one differs from their common fiber average by at least \(1/2\). This establishes the advertised absolute threshold.

## 3. Exact descending products and sharp exponential scale

Let \(0\le \ell<j\). If \(v\) descends \(\ell\) rank levels to a vector \(w\) on \(H_{j-\ell}\), let \(t=r^\ell\) and \(A'=A^t\). Choose lower roots compatibly by raising the original roots to the appropriate powers (this only permutes the lower labels). The fiber product identity
\[
 \prod_{\pi^\ell a=b}Q_a(A)=Q_b(A')
\]
is exact: the \(t\) lifts of a root \(\zeta_{D/t}^b\) are the roots of \(X^t-\zeta_{D/t}^b\), and evaluation at \(A\), then multiplication with the conjugate identity, gives the paired norm. The normalization descends as well because \(\sum v_a=t\sum w_b\). Thus \(V(A,v)=V(A',w)\) in the real subfield of rank \(D/t\), with identical normalized archimedean logarithm mean.

The elementary upper bound for any normalized vector is
\[
 \mathcal L(V(A',w))\le 2\|w\|_1[-\log(1-A'^{-1})]
                        \le4\|w\|_1 A'^{-1}.               \tag{6}
\]
It follows by the power series for \(\log(1-z)\) and the triangle inequality. If \(w\) does not descend further, (1) at \(A'\) gives a lower bound \(\gg_s A'^{-2^s}\). This establishes the hierarchy: coefficient compression with archimedean cost very small at the original base requires exact replication of the actual \(p\)-valuation vector in full \(r\)-fibers. At each compressed level there is a further nonconstant-fiber threshold in the new, much larger base.

The exponential power \(2^s\) in that lower bound is **sharp** for fixed \(s\), even with bounded integral support. Choose \(w\) independent of the dyadic coordinate and equal to \(+1,-1\) on two distinct sign-classes of \(r\)-units, zero elsewhere, nonconstant in a reduction fiber. At rank \(j'=1\) this is possible because \(r\ge5\); at \(j'>1\) choose the two distinct classes from a single fiber. Multiplying all dyadic factors gives
\[
 \prod_{b\in(\mathbb Z/B\mathbb Z)^\times}Q_{(b,c)}(A')
    =(A'^{\,2^s}+\xi^{c2^s})(A'^{\,2^s}+\xi^{-c2^s}),
\]
by \(\Phi_B(X)=X^{2^s}+1\). In the quotient group each sign-class of \(c\) indeed has \(\varphi(B)\) distinct such pairs. Apply (6) with effective base \(A'^{\,2^s}\) and the two opposite exponents, noting that the same absolute estimate works for the plus sign inside the two factors. This gives \(\mathcal L(V)\le8A'^{-2^s}\), while (1) gives \(\mathcal L(V)\gg_s A'^{-2^s}\). Thus the upper and lower exponential scales agree.

For an actual primitive owner at \(A=2\), the descended base \(A'=2^{r^\ell}\) still has exact order \(D/r^\ell\) modulo \(p\), and the valuation of the corresponding norm factor is unchanged: \(\Phi_{D/r^\ell}(A')=\Phi_D(2)\) for \(j-\ell\ge1\). The local valuation replication is therefore exact through every indicated descent; no square owner disappears by moving to the smaller field.

## 4. No arbitrary-unit cancellation in the small-height regime

There is an elementary absolute gap for the archimedean mean of a nontrivial unit in any totally real field. If \(u\in\mathcal O_F^\times\), \(u\ne\pm1\), put \(t_\sigma=|\log|\sigma u||\). No \(t_\sigma\) is zero (an embedding taking \(u\) to \(1\) or \(-1\) would imply \(u=\pm1\)). The nonzero integer norm \(N(u^2-1)\), together with \(|N u|=1\), gives
\[
 \prod_\sigma 2\sinh t_\sigma
     =\prod_\sigma|\sigma u-(\sigma u)^{-1}|
     =|N(u^2-1)|\ge1.
\]
The function \(\log(2\sinh t)\) is concave for \(t>0\). Jensen's inequality therefore gives
\[
 \mathcal L(u)\ge\operatorname{arsinh}(1/2)
            =\log\frac{1+\sqrt5}{2}=:\gamma>0.              \tag{7}
\]
Consequently whenever a normalized \(V\) from (6) satisfies \(\mathcal L(V)<\gamma/2\), it is, up to sign, the **unique minimum-archimedean-mean generator of its principal fractional ideal** in \(F_j\), or in any totally real extension of \(F_j\). Indeed any generator differs from \(V\) by a unit, and the triangle inequality gives for \(u\ne\pm1\)
\[
 \mathcal L(Vu)\ge\mathcal L(u)-\mathcal L(V)
                     >\mathcal L(V).
\]
Normalized means are unchanged by passage to an extension. The condition holds, for example, if \(A'>8\|w\|_1/\gamma\). Thus arbitrary global units cannot erase the archimedean localization cost of these actual fractional ideals in this small-height regime. This includes an exponent vector supported at a single pair with coefficient one. For that vector the normalized archimedean cost has order \(1/A'\), uniformly in the rank: expansion gives
\[
 \mathcal L(V(A',\mathbf1_a))=
 \frac2{A'}\frac1N\sum_{x\in H_j}|\Re\zeta_D^x|+O(A'^{-2}).
\]
Indeed the discarded series in each single log is bounded by \(A'^{-2}\) for \(A'\ge2\), hence by \(2A'^{-2}\) in the paired normalized log. The mean of \(|\Re\zeta_D^x|\) is at least the mean of its square, which is \(\frac12(1+c_D(2)/\varphi(D))\) for the Ramanujan sum \(c_D\). At \(j\ge2\), \(c_M(2)=0\); at \(j=1\), \(c_M(2)=-1\) and \(|c_B(2)|\le\varphi(B)\). Multiplicativity of Ramanujan sums over coprime moduli therefore makes this mean at least \(3/8\) for \(r\ge5\). In particular \(\mathcal L\ge(1/2)A'^{-1}\) once \(A'\ge8\), and (6) gives \(\mathcal L\le4/A'\). The \(p\)-valuation is genuinely supported at only one prime of the descended real field, repeated across all rank fibers above it. Other supporting rational primes of the original conjugate divisor are not removed by this argument.

The theorem is about a specific bank of conjugate principal divisors, and, in §4, all generators of their same full fractional ideals. It is not a restriction on arbitrary elements supported only at a single \(p\)-prime with other ideal factors removed. In particular an isolated primitive prime-square factor of \(2^n+1\) of high rank is still possible under these estimates. No fixed-shift squarefree infinitude is claimed.

## 5. Full spectral profile and the anti-invariant exception in the complex field

The preceding top-rank estimate is uniform in the conductor. There is also a complete spectral description, including lower-rank frequencies, which explains exactly when a normalized conjugate product can have identically zero archimedean logarithms.

Let \(f_0(a)=\log|1-\zeta^a/A|\) on \(H_j\). For a character \(\psi=(\lambda,\chi)\) of \(H_j\), define
\[
 \begin{array}{c|cc}
 &m_B&t_B\\ \hline
 \lambda\text{ nonprincipal, conductor }b_0 &B/b_0&\sqrt{b_0}\\
 \lambda\text{ principal}&B/2&1
 \end{array}
 \quad
 \begin{array}{c|cc}
 &m_M&t_M\\ \hline
 \chi\text{ nonprincipal, conductor }r^k &M/r^k&r^{k/2}\\
 \chi\text{ principal}&M/r&1 .
 \end{array}
\]
Put \(m_\psi=m_Bm_M\). For **every** character of \(H_j\), including the principal one, the following bounds hold:
\[
 \frac14t_Bt_M A^{-m_\psi}\ \le\
        |\widehat f_0(\psi)|\ \le\
                   \frac34t_Bt_M A^{-m_\psi}.                \tag{8}
\]
To prove them, expand the series as before, now using both potentially imprimitive Gauss sums. The resulting transform is
\[
 \widehat f_0(\lambda,\chi)
   =-\frac12\sum_{m\ge1}\frac{A^{-m}}m
     T_\lambda(m)T_\chi(m),\qquad
 T_\chi(m)=\sum_{c\in G_M}\overline{\chi(c)}e(cm/M).
\]
As in §2, \(T_\lambda\) vanishes unless \(m_B\mid m\); in the nonprincipal case it also requires \(m/m_B\) odd. In the nonprincipal case \(T_\chi\) vanishes unless \(m_M\mid m\) and \(r\nmid m/m_M\), and its modulus at nonzero entries is \(m_Mt_M\). This follows by grouping residue classes modulo the primitive conductor \(r^k\) and using the primitive Gauss identity. In the principal case it is the Ramanujan sum, zero unless \(m=m_M u\), then \(-m_M\) for \(r\nmid u\) and \(m_M(r-1)\) otherwise. Thus all nonzero summands occur at multiples of \(m_\psi\). At \(m=m_\psi\), the first nonzero term has absolute value \(\frac12 t_Bt_M A^{-m_\psi}\), because the dyadic and odd multiplier integers \(m_B,m_M\) are coprime. Apart from a factor of \(r-1\) when \(r\mid m/m_\psi\) and \(\chi\) is principal, all later Gauss-sum magnitude ratios to their first term are at most one, before the factors \(A^{-(m-m_\psi)}/(m/m_\psi)\). Hence the relative tail is bounded by
\[
 \sum_{u\ge2}\frac{2^{-(u-1)}}u
 +(r-2)\sum_{r\mid u}\frac{2^{-(u-1)}}u
 \le 2\log2-1+\frac{2^{-(r-1)}}{1-2^{-r}}
 \le 2\log2-1+\frac2{31}<\frac12 .
\]
The second sum is needed only for the principal odd character. This proves (8) by the triangle inequality.

It follows that \(f_0\) is invertible under convolution on the full real character group, and that for each fixed conductor and fixed nonzero vector of integral exponents the exact exponential decay rate, as the base \(A\) grows, is
\[
 \mathcal L(V(A,v))\asymp_{D,v}
 A^{-\min\{m_\psi:\widehat v(\psi)\ne0\}}.                    \tag{9}
\]
Indeed the transform of \(g=f_0*w\) is the product of the two transforms; the mean logarithm absolute value is \(2\|g\|_1/N\), bounded below by \(2|\widehat g(\psi)|/N\) at any active frequency and bounded above by \(2\sum_\psi|\widehat g(\psi)|/N\) by Fourier inversion. Inversion of \(v\) to \(w\) merely conjugates the labels and preserves \(m_\psi\). In (9) constants may depend on the fixed data; (1) is the separate uniform estimate over arbitrary ranks.

For arbitrary integral exponents \(e_a\) on the **full complex Galois group**, the normalized product \(W=A^{-\sum e_a}\prod_a(A-\zeta^a)^{e_a}\) has archimedean logarithms obtained from \(f_0\) by using the real sign-class vector \(e_a+e_{-a}\). By (8), every such logarithm is zero if and only if \(e_a+e_{-a}=0\) for all sign-classes. This exception is genuine: \((A-\zeta^a)/(A-\zeta^{-a})\) has complex absolute value one at every embedding, while an actual primitive prime with depth \(h\) sees opposite valuations \(+h,-h\) at its corresponding conjugate places. Thus the paired theorem controls the symmetric valuation pattern, not all anti-invariant divisors. An archimedean-zero product in this bank cannot have only a single positive primitive valuation with no opposite pole.

An analogous arbitrary-unit gap holds in the CM field: if \(u\) is a unit not a root of unity then \(u\bar u\) is a nontrivial totally real unit (if \(u\bar u=1\), all complex embeddings have absolute value one, so Kronecker's theorem applies). By (7), \(\mathcal L(u)=\mathcal L(u\bar u)/2\ge\gamma/2\), where the complex mean is taken over all embeddings with their usual multiplicity. Hence any such complex product with \(\mathcal L(W)<\gamma/4\) likewise uniquely minimizes the archimedean mean among all generators of its full principal fractional ideal up to roots of unity. This does not remove the anti-invariant exception or any of the other supporting primes.

