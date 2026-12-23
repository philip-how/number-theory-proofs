# Exact quartic-character screens at nonsplit factorial sixths

*AI-assisted partial arithmetic result, 23 December 2026. The congruences below give genuine pointwise exclusions for individual exterior prime divisors (hence individual square owners) of fixed shifted factorials at nonsplit sixths. They do not give a fixed-shift squarefree-infinitude theorem.*

## 1. Exact formula and consequence

Let \(p>3\) be prime, \(p\equiv5\pmod{24}\), and \(n_0=(p-5)/6=4k\). Thus \(p\not\equiv1\bmod6\): this is a nonsplit sixth, not the split Gross–Koblitz anchor. Write \(\chi=(\cdot/p)\), and let \(\psi\) be either quartic character modulo \(p\). Then
\[
 \boxed{\quad \psi(n_0!)=(-1)^k\psi(6).\quad} \tag{1}
\]
The right-side value is real, and hence (1) is independent of which quartic character was chosen.

Fix an integer offset \(t\) and a nonzero integer shift \(c\), and let \(\gamma_t\in\mathbb Q^\times\) be the signed rational transfer obtained from the consecutive factorial ratio \((n_0+t)!/n_0!\) by substituting \(n_0=-5/6\):
\[
 \gamma_t=\begin{cases}
 \prod_{j=1}^{t}(6j-5)/6,&t\ge0,\\
 \prod_{j=t+1}^{0}\big((6j-5)/6\big)^{-1},&t<0.
 \end{cases}
\]
The empty product is one. For sufficiently large \(p\) these are \(p\)-units, the rows are physical, and the actual ratio equals \(\gamma_t\bmod p\). Since \(p\equiv5\bmod8\), \(\psi(-1)=-1\). Therefore an actual contact at the lower row requires
\[
 \begin{split}
 p\mid (n_0+t)!+c
 &\quad\Longrightarrow\quad
 \psi\!\left(\frac{c}{6\gamma_t}\right)=-(-1)^k . \tag{2}
 \end{split}
\]
At the reflected row \(n_+=p-1-(n_0+t)\), Wilson's formula \((n_0+t)!\,n_+!\equiv(-1)^{n_0+t+1}\bmod p\) gives instead
\[
 p\mid n_+!+c\quad\Longrightarrow\quad
 \psi(6\gamma_t c)=(-1)^{t+k}. \tag{3}
\]
In particular, if either necessary character condition fails, then \(p\) itself does not divide the corresponding fixed shifted factorial; no square divisibility is possible.

For example take \(t=0,c=1\). At the lower sixth, \(p\equiv5\bmod48\) with \(6\) a quartic residue gives \(\psi(n_0!)=1\ne\psi(-1)=-1\), so \(p\nmid n_0!+1\). For \(p\equiv29\bmod48\) with \(6\) a quartic residue, the lower shift \(-1\) and reflected shift \(+1\) are excluded. The opposite quartic-residue sign interchanges them. The character test for **every fixed** \(c,t\), on either side, excludes at least half of the primes \(p\equiv5\bmod24\) in relative natural density; the precise possible test-failure densities are \(1/2,3/4,1\), as proved below.

## 2. Finite character counts from elementary Fourier identities

For a nonprincipal character \(\eta\) modulo \(p\), put \(S_\eta(x)=\sum_{1\le j<px}\eta(j)\) at nonintegral endpoints \(px\). The Fourier series of \(\mathbf1_{(0,x)}\), combined with \(\sum_j\eta(j)e^{2\pi i m j/p}=\bar\eta(m)\tau(\eta)\), gives the ordinary odd/even formulas
\[
 \begin{split}
 S_\eta(x)&=\frac{\tau(\eta)}{\pi i}\sum_{m\ge1}
       \frac{\bar\eta(m)}m(1-\cos(2\pi m x)),&&\eta(-1)=-1,\\
 S_\eta(x)&=\frac{\tau(\eta)}{\pi}\sum_{m\ge1}
       \frac{\bar\eta(m)}m\sin(2\pi m x),&&\eta(-1)=1.
 \end{split}
\]
They follow directly by pairing the positive and negative Fourier coefficients \((1-e^{-2\pi i m x})/(2\pi i m)\); the convergence at each \(j/p\) is ordinary Dirichlet convergence since \(px\notin\mathbb Z\). Splitting the sums by even multiples is also justified by convergence of the resulting periodic-coefficient Dirichlet series, or by taking Abel limits. Reflection gives \(S_\eta(1-x)=-\eta(-1)S_\eta(x)\) from the total character sum zero.

For the even quadratic \(\chi\), doubling gives \(S_\chi(x/2)+S_\chi((x+1)/2)=\chi(2)S_\chi(x)\). Here \(\chi(2)=-1\), so at \(x=1/3\) reflection yields
\[
 S_\chi(1/6)-S_\chi(1/3)=-S_\chi(1/3),
\qquad S_\chi(1/6)=0.
\]
Also \(S_\chi(1/2)=0\) by reflection.

For the odd quartic \(\psi\) set \(H=\tau(\psi)L(1,\bar\psi)/(\pi i)\) and \(x_2=\bar\psi(2)\), \(x_3=\bar\psi(3)\). Its half and third sums, obtained by evaluating the cosine at integers and thirds, are
\[
 S_\psi(1/2)=(2-x_2)H,\qquad
 S_\psi(1/3)=(3-x_3)H/2 .
\]
The doubling identity is
\(S_\psi(z/2)+S_\psi((z+1)/2)=(2-x_2)H+x_2 S_\psi(z)\), by retaining the even modes in the two cosines. At \(z=1/3\), reflection gives
\[
 S_\psi(1/6)=\tfrac12(1+x_2+x_3-x_2x_3)H. \tag{4}
\]
For \(p\equiv5\bmod24\), quadratic reciprocity gives \(\chi(2)=\chi(3)=-1\). Thus both \(x_2,x_3\) equal \(i\) or \(-i\).

Count the occurrences of \(\psi=1,i,-1,-i\) in the first \(n_0=4k\) positive integers as \(A,B,C,D\), respectively. The quadratic sum zero gives \(A+C=B+D=2k\). Write \(R+iI=S_\psi(1/6)\), so \(R=A-C,\ I=B-D\) are even integers. Then the exact exponent of their product modulo four is
\[
 B+2C+3D\equiv2k-R-I\pmod4,
\qquad
 \psi(n_0!)=(-1)^{k-(R+I)/2}. \tag{5}
\]
If \(x_2\ne x_3\) then \(x_2+x_3=0,\ x_2x_3=1\), and (4) is zero. Formula (5) gives \((-1)^k\) in this case; also \(\psi(6)=1\).

If \(x_2=x_3\), (4) gives \(S_\psi(1/6)=(1+x_2)H\), and \(\psi(6)=-1\). Write \(a+bi=S_\psi(1/2)\). Both \(a,b\) are odd integers, because the half contains \((p-1)/2=12k+2\) terms and its quadratic sum is zero: the numbers of even and odd quartic exponents are each \(6k+1\). Now
\[
 S_\psi(1/6)=\frac{1+x_2}{2-x_2}(a+bi).
\]
For \(x_2=i\), \((R+I)/2=(2a-b)/5\); for \(x_2=-i\), \((R+I)/2=(-a+2b)/5\). In both cases this is an integer by the first quadratic count, and is odd because its numerator and denominator are odd. Formula (5) gives \(-(-1)^k\), completing the proof of (1).

An exact modular check over all 157 primes \(p\equiv5\bmod24\) below 10,000 found no mismatch: compute \(n_0!\bmod p\), then compare \((n_0!)^{(p-1)/4}\bmod p\) to \((-1)^k6^{(p-1)/4}\bmod p\). The computation is supplementary, not needed for the proof.

## 3. Density of failure for every fixed rational test

For a fixed nonzero rational \(r\), consider a test \(\psi_p(r)=\epsilon(-1)^k\) with fixed \(\epsilon=\pm1\) and \(p=24k+5\). This includes (2) and (3). We compute its failure density among such primes, omitting the finitely many primes dividing denominators and numerators of \(r\).

First, if \(r=\pm u^2\) for fixed rational \(u\ne0\), then \(\psi_p(r)=\pm\chi_p(u)\), since \(\psi_p(-1)=-1\). The primitive quadratic conductor of \(u\) has 2-adic part dividing 8, so the value of this quadratic character is unchanged on the two lifts from each compatible residue class modulo \(\operatorname{lcm}(24,\operatorname{cond}(\chi_u))\) to the modulus with 48 replacing 24. These lifts flip \(k\bmod2\). The prime number theorem in fixed progressions therefore gives failure density exactly \(1/2\).

Otherwise let \(\alpha^4=r\), \(M=\mathbb Q(\zeta_{48},\sqrt r)\), and \(K=M(\alpha)\). The base \(M/\mathbb Q\) is abelian. The polynomial \(X^4-r\) is irreducible over \(\mathbb Q\): a linear root makes \(r\) a fourth power; a factorization into monic quadratics \((X^2+aX+b)(X^2-aX+d)\) has \(a(d-b)=0\), and either \(a=0,b=-d\) forces \(r=b^2\), or \(b=d=a^2/2\) forces \(r=-b^2\). These are excluded. If \(\alpha\) belonged to an abelian extension, its degree-four field would be normal and contain \(i\) as well as \(\sqrt r\). Since \(r\) is neither a square nor a negative square, \(\mathbb Q(i,\sqrt r)\) has degree four, so it would equal \(\mathbb Q(\alpha)\). Writing \(\alpha=a+b\sqrt r\) with \(a,b\in\mathbb Q(i)\) and squaring gives \(2ab=1,\ a^2+b^2r=0\), impossible: a rational number which is a square in \(\mathbb Q(i)\) must be a rational square or its negative (the imaginary part of \((u+vi)^2\) vanishes only when \(uv=0\)). This proves \(\alpha\notin M\). Thus \(K/M\) is quadratic, and \(K/\mathbb Q\) is Galois as it contains all four roots and the abelian base.

When \(p\equiv5\bmod24\) and \(\chi_p(r)=-1\), the quartic value is imaginary and cannot pass the test. Otherwise fix a compatible Frobenius element of the abelian base \(M\), including the class \(p=5\) or \(29\bmod48\) and \(\chi_p(r)=1\). It fixes both \(i\) and \(\sqrt r\), and its two lifts to \(K\) send \(\alpha\) to \(\alpha\) and \(-\alpha\) respectively. Exactly one lift passes the stated test: at an unramified prime the multiplier of \(\alpha\) reduces to \(r^{(p-1)/4}\), which for real quartic values equals \(\psi_p(r)\) irrespective of the choice of quartic embedding. Whether a lift fixes or negates \(\alpha\) is invariant under conjugation among those lifts, because every automorphism sends \(\alpha\) to a fourth-root-of-unity multiple and these Frobenius elements fix \(i\). Chebotarev gives equal density to the two lifts. The relative density \(d_-\) of \(\chi_p(r)=-1\) among the progression \(p\equiv5\bmod24\) is \(0,1/2,\) or \(1\), by the quadratic character on the compatible residue classes modulo its conductor. Hence the test-failure density is
\[
 d_-+(1-d_-)/2=(1+d_-)/2\ \in\ \{1/2,3/4,1\}.
\]
This computes the density of the necessary-condition exclusions; it makes no claim that all surviving primes are contacts.

For instance, with no offset, the lower \(c=2\) and \(c=3\) tests use \(r=1/3,1/2\) respectively, quadratic nonresidues on all \(p\equiv5\bmod24\), so every such prime is excluded. For \(c=\pm1\) the exact test-failure density is half, and for \(c\) with an odd prime to odd exponent away from \(2,3\) it is \(3/4\), since the quadratic symbol splits evenly on that progression. Similar statements apply to the reflected shifts using (3).

This is a new exact character restriction at individual nonsplit sixth rows. It excludes actual square divisibility at the indicated primes and offsets; primes at unrelated positions remain outside its scope.

## 4. Simultaneous three-quarter exclusion in a growing short nonsplit window

The exact formula gives a simultaneous improvement from the quadratic half-screen to a quartic three-quarter screen. Fix \(c\ne0\), and take \(T=T(P)\to\infty\) with
\[
 T\le c_0\log P/(\log\log P)^2
\]
for a sufficiently small fixed \(c_0>0\). For all but \(o(P/\log P)\) primes \(P\le p\le2P,\ p\equiv5\bmod24\), at least \((3/4-o(1))T\) of the physical offsets \(1\le t\le T\) are excluded as **individual first-power and hence square-owner contacts** at \(n_0+t\) by (2). The same simultaneous assertion holds for the reflected positions and (3). No distribution of the actual second digit or the full ordinary residue is asserted.

We use the short-window Hecke-character mean-square method in the [previous higher-character note](factorial-character-distribution-over-primes.md), but for the composite order four. The following verifies the relevant nonreal and exceptional-character details, which differ from the prime-order applications there.

For \(t>0\) put \(r_t=c/(6\gamma_t)\) for the lower test, or \(r_t=6c\gamma_t\) for the reflected test. In either case the ratio of two \(r_t\)'s is \(\gamma_j/\gamma_i\) or its inverse. Its height is at most \(\exp(O(T\log(T+2)))\), and all its prime factors are below \(p\) for these windows. The fixed denominator or numerator of \(c\) introduces no difficulty for large \(P\).

For any fixed \(\epsilon>0\), if \(1\le i<j\le T\), \(j-i\ge\epsilon T\), then \(\gamma_j/\gamma_i\) is not a rational square. Indeed the interval
\[
 \max(6i-5,3j)<q\le6j-5
\]
has length \(\gg_\epsilon T\), and its endpoints are \(O(T)\). The prime number theorem in the progression \(1\bmod6\) gives a prime \(q\equiv1\bmod6\) in this interval for all sufficiently large \(T\), uniformly in these indices (apply the asymptotic at the endpoints, whose upper endpoint is \(\gg_\epsilon T\)). This prime occurs among the numerator factors \(6u-5\) for \(i<u\le j\), occurs exactly once because \(2q>6j-5\), and does not divide the power of 6 in the denominator. As a consequence every fixed rational square class contains \(o(T)\) of the \(\gamma_t\), uniformly in the class: two members of one class cannot have gap \(\ge\epsilon T\) for any fixed \(\epsilon>0\) once \(T\) is sufficiently large.

Let \(L=\mathbb Q(i)\). For each degree-one prime ideal \(\mathfrak p\) above a relevant rational prime let \(\psi_{\mathfrak p}\) be the quartic residue character. For \(s=1,2,3\) form
\[
 Z_s(\mathfrak p)=T^{-1}\sum_{t=1}^T\psi_{\mathfrak p}(r_t)^s.
\]
The absolute value is unchanged if one takes the conjugate ideal, so we may average over prime ideals. The mean square expands into the Hecke-character sums of the cross-radicands \(\gamma_j/\gamma_i\) or their inverses to powers \(s\). Restricting the norm to \(5\bmod24\) uses the eight Dirichlet characters modulo 24 (all real, since the unit group has exponent two), composed with the norm. Fixed nonnegative smooth weights majorizing the sharp dyad and the von Mangoldt weights are used exactly as in the linked short-window proof; higher-degree prime ideals have negligible contribution \(O(\sqrt P\log^2P)\).

For a rational radicand \(u\ne0\) with height \(\exp(O(T\log(T+2)))\), the finite-order Hecke character of \(L(u^{1/4})/L\) has conductor norm at most \(\exp(O(T\log(T+2)))\). This follows by clearing denominators to an integral radicand (multiplication by a fourth power), then using the polynomial discriminant and conductor–discriminant formula. The same bound applies to its powers and fixed norm twists. All conductors are thus at most \(Q=\exp(O(c_0\log P/\log\log P))\). The classical fixed-field zero-free region, Landau–Page theorem, and smoothed explicit formula in the linked proof give \(o(P)\) for every nonprincipal and nonexceptional weighted prime sum uniformly at this conductor bound, on taking \(c_0\) sufficiently small. In detail one may take height \(U=(\log P)^B\) with a fixed large \(B\); the zero-free margin is \(\gg1/\log(Q(U+2))\), so \(P^{-\delta}\) overwhelms the logarithmic factors in the smoothed explicit formula for sufficiently small \(c_0\). There is at most one exceptional inducing real Hecke character in this family.

For \(s=1,3\), all pairs of gap at least \(\epsilon T\) give nonreal Kummer characters of order four before and after the norm twist. Their positive rational radicand is nonsquare in \(\mathbb Q\) by the private prime above, hence also nonsquare in \(L\) (a rational square in \(L\) is a rational square or its negative). Since \(L\) contains \(i\), its Kummer character has order four. A twist of order at most two cannot change its square, so cannot make it real or principal. The short-gap pairs cost \(O(\epsilon T^2)\), and all other pairs have uniform cancellation.

For \(s=2\), two rational radicands yield the same quadratic Kummer character on \(L\) exactly when their ratio is a square in \(L\), i.e. a positive or negative rational square. Upon fixing one offset \(i\), any specified character thus prescribes at most one rational square class of possible partner values \(\gamma_j\), because \(\gamma_j>0\). This class contains \(o(T)\) partners uniformly as above. For each fixed norm twist there is only one possible principal inducing character and at most one exceptional inducing character, so all these pairs cost \(o(T^2)\) in total. Every other pair has the claimed uniform cancellation.

Dividing the smooth mean-square estimates by \(P\), and then sending \(\epsilon\) to zero in the two odd powers, shows \(\mathbb E|Z_s|^2=o(1)\) in the weighted prime-ideal mean, for all three exponents. Chebyshev's inequality and the fixed two ideals per relevant rational prime give a single relative density-one set of rational primes with all three means \(o(1)\). Orthogonality gives asymptotic frequency \(1/4\) for each of the four character values \(\psi_p(r_t)\) in the window. For (2) the target sign \(-(-1)^k\) is fixed throughout the offsets at each prime, proving the three-quarter exclusion.

For (3) the target has an additional \((-1)^t\). Apply the same mean-square argument separately to the even and odd offsets, whose size is \(T/2+O(1)\). The private-prime class argument remains valid on each parity subsequence, and its short-gap pair count is still \(O(\epsilon T^2)\). Each subsequence has asymptotic frequency \(1/4\) at every character value, so the total number passing (3) is again \((1/4+o(1))T\).

For comparison, the corresponding fixed-prime quadratic character test by itself gives only a half-screen. The quartic sign formula permits this stronger simultaneous local screen, with exact singleton exclusions and no assumption about factorial residue behavior on the surviving offsets. As throughout the note, unrelated potential owners of the same factorial remain open.

## 5. Exact independent fixed-menu exclusions from private prime factors

There are also large explicit fixed sets of offsets whose tests are statistically independent across the relevant rational primes. Fix a large integer \(T\) (fixed when taking the prime-density limit), and take all primes
\[
 3T<q\le6T-5,\qquad q\equiv1\bmod6,\qquad q\nmid6c .
\]
Use the ordered offsets \(t=(q+5)/6\le T\), of which there are \(m\gg T/\log T\) by the prime number theorem in this progression. Then on either side separately, the set of passing tests (2) or (3) has precisely the same limiting distribution among primes \(p\equiv5\bmod24\) as \(m\) independent trials with success probability \(1/4\). In particular, for any specified subset \(S\) of those offsets, the density that exactly this subset passes the necessary test is
\[
 (1/4)^{|S|}(3/4)^{m-|S|}.
\]
The density that every selected actual factorial could meet its necessary quartic test is \(4^{-m}\); it is an upper bound, not an existence or divisibility assertion.

To see this, put \(M=\mathbb Q(\zeta_{48})\), and for the chosen side let \(r_i=c/(6\gamma_{t_i})\) or \(r_i=6c\gamma_{t_i}\). The prime \(q_i=6t_i-5\) occurs exactly once in \(\gamma_{t_i}\) and in every later selected prefix, and not at all in any earlier prefix: all factors are positive and at most \(6T-5<2q_i\), and no such prime divides 6. Thus valuations at a prime ideal over each \(q_i\) in \(M\) form a triangular matrix on the \(r_i\), with diagonal \(-1\) on the lower side or \(1\) on the reflected side. Indeed the \(q_i>3T\) are unramified in the fixed cyclotomic field and do not divide \(6c\), so their ideal valuations of rational numbers equal ordinary rational valuations. Reducing this triangular matrix modulo 4 shows that the radicands generate a subgroup \((\mathbb Z/4\mathbb Z)^m\) of \(M^\times/(M^\times)^4\).

The Kummer extension \(K=M(r_1^{1/4},\ldots,r_m^{1/4})\) consequently has degree \(4^m\) over \(M\), with Galois automorphisms given by all independent fourth-root-of-unity multipliers on these roots. It is Galois over \(\mathbb Q\) as \(M\) contains \(i\) and all the radicands are rational. For either base Frobenius class \(p\equiv5\) or \(29\bmod48\), its \(4^m\) lifts give all \(4^m\) vectors of these multipliers exactly once. These Frobenius elements fix \(i\), and at an unramified prime the multiplier at \(r_j^{1/4}\) reduces to \(r_j^{(p-1)/4}\). The condition of being a particular real multiplier \(1\) or \(-1\) is invariant under conjugation in the full Galois group; conjugation can invert an imaginary multiplier, but those values both fail any real-sign test. Thus the pass/fail patterns are unions of conjugacy classes. For each passing coordinate precisely one multiplier is required, while a failing coordinate allows the other three. Chebotarev yields the displayed densities conditional on each base class, and hence also on their union \(5\bmod24\). The parity-dependent sign on the reflected side still requires exactly one multiplier at each fixed offset, so does not change the conclusion.

For example the fraction of actual contacts among these selected positions is at most the fraction passing the test, whose distribution concentrates about \(m/4\) as one sends the fixed \(T\), and therefore \(m\), to infinity *after* the prime-density limit. This fixed-menu result uses exact independent private-prime valuations, rather than an independence hypothesis on factorial values.

There is an exact paired variant for two different fixed shifts \(c_-\) and \(c_+\) at the lower and reflected positions of each offset. Omit also the primes dividing \(c_-c_+\), and first adjoin \((c_-c_+)^{1/4}\) to \(M\). The selected \(q_i\)'s are still unramified there, because the extra fourth-root extension has discriminant supported only at primes dividing \(2c_-c_+\). The same triangular valuation argument makes the lower radicands independent over this enlarged base. Given any base Frobenius class (fixing \(i\)) with \(\psi(c_-c_+)=w\in\mu_4\), the lower and reflected radicands at each offset multiply to \(c_-c_+\). The two required signs multiply to \(-(-1)^t\), by (2)–(3). If \(w=-(-1)^t\), both tests pass together with probability \(1/4\) and both fail with probability \(3/4\). Otherwise the two passing conditions are disjoint, with probability \(1/4\) for each side alone and \(1/2\) for neither. These distributions are independent across the selected offsets conditional on the base class, by the same Kummer lift count. If \(w\) is imaginary, interpret conditional probabilities on a chosen prime-ideal orientation or on the conjugacy-invariant union of the two imaginary values; the pass/fail distributions just computed agree on those two values, so the asserted rational-prime densities are well-defined.

All exclusions here are genuinely individual character failures, although the independence theorem describes their simultaneous statistics. This does not cover unrelated prime-square owners.

## 6. Nonempty-density completely clear fixed bilateral corridors

For every fixed nonzero integer \(c\) and every fixed integer \(T\ge0\) there is a positive-density set of primes \(p\equiv5\bmod24\) at which **every** one of the \(2T+1\) physical rows \(n_0+t,\ |t|\le T\), is excluded even as an ordinary \(p\)-divisor of its shifted factorial. This is a simultaneous direct singleton exclusion in a prescribed bilateral corridor, not merely an estimate of the average count. All constants here are fixed before taking the prime-density limit.

Let \(\mathcal Q\) be the finite set of primes \(q>3\) dividing \(|c|\) or any integer numerator \(6j-5\) in the displayed factors defining \(\gamma_t\) for \(|t|\le T\). Impose the real quartic conditions
\[
 \psi_p(6)=1,\qquad
 \psi_p(q)=(-3/q)=
 \begin{cases}1&q\equiv1\bmod6,\\-1&q\equiv5\bmod6,\end{cases}
 \quad q\in\mathcal Q . \tag{6}
\]
For positive-index transfer factors \(6j-5\), \(j\ge1\), the positive integer is \(1\bmod6\), so its prescribed quartic symbol equals 1 by multiplicativity. For \(j\le0\) consider the magnitude \(5-6j\equiv5\bmod6\), whose prescribed symbol equals \(-1\). The negative sign of \(6j-5\) then contributes the second \(-1\), since \(\psi_p(-1)=-1\). All these numerator factors are prime to 6. The denominator 6 has symbol1 by (6). Thus \(\psi_p(\gamma_t)=1\) on the **entire bilateral** corridor, including negative offsets.

Under these same conditions write \(a=v_2(c)\), \(b=v_3(c)\). We have \(\psi_p(3)=\psi_p(2)^{-1}\) and \(\psi_p(2)\in\{i,-i\}\), so
\[
 \psi_p(c)=(-1)^{\mathbf1_{c<0}}\psi_p(2)^{a-b}
           \prod_{\substack{q\mid c\\ q>3}}(-3/q)^{v_q(c)} .
\]
If \(a-b\) is odd this is imaginary; no offset can pass the real target sign in (2). If \(a-b\) is even this is a fixed real sign \(\eta\), independent of the choice between \(i\) and \(-i\). Choose one of \(p\equiv5,29\bmod48\) so that \((-1)^k=\eta\). Since \(\psi_p(6\gamma_t)=1\), condition (2) then requires the opposite sign, and fails at every offset. In the imaginary case choose either class modulo48.

The specified prime set has relative density \(1/(2\cdot4^{|\mathcal Q|})\) among the chosen class modulo48. Indeed first put \(M=\mathbb Q(\zeta_{48},6^{1/4})\). As in Section 3 this is quadratic over \(\mathbb Q(\zeta_{48})\), and for both base classes the square root of 6 and \(i\) are fixed. Exactly one of the two Frobenius lifts fixes \(6^{1/4}\), the condition \(\psi_p(6)=1\). Each \(q\in\mathcal Q\) is unramified in \(M\): the cyclotomic field is ramified only at 2 and 3, and the discriminant of \(X^4-6\) is supported there too. Their Kummer classes in \(M^\times/(M^\times)^4\) are independent by ordinary prime valuations at these distinct unramified primes. Adjoin their fourth roots. The degree over \(M\) is \(4^{|\mathcal Q|}\), and every prescribed lift gives exactly one multiplier vector (6). All the specified signs are real and hence this condition is conjugacy invariant on the base-class lifts, as before. Chebotarev gives the claimed positive density.

Thus for every such prime \(p\) and every fixed \(|t|\le T\) the actual integer \((n_0+t)!+c\) is prime to \(p\), and in particular not divisible by \(p^2\). The rows are physical for sufficiently large \(p\). This result does not require the offsets to be random, nor claim anything about prime-square owners at other primes for those rows.

The same completely clear corridor statement holds on the reflected side \(p-1-(n_0+t)\) for any fixed integer \(c\). Use instead \(\psi_p(6)=-1\), while prescribing the same quartic signs \(\psi_p(q)=(-3/q)\) for every \(q\in\mathcal Q\). Each signed numerator \(6j-5\) still has symbol one, but division by 6 now gives symbol \(-1\). Thus \(\psi_p(\gamma_t)=(-1)^t\) for both signs of \(t\). Also \(\psi_p(3)=\psi_p(2)\) since their product is \(-1\) and both are imaginary units. Consequently \(\psi_p(c)\) is imaginary when \(v_2(c)+v_3(c)\) is odd, and otherwise is a fixed real sign. Choose \((-1)^k=\psi_p(c)\) in the real case. Then the left-hand side of (3) is \(-(-1)^t\psi_p(c)\), which fails the required sign \((-1)^{t+k}\) at every offset (and fails automatically in the imaginary case). The density remains \(1/(2\cdot4^{|\mathcal Q|})\) in the selected class modulo48, using the other lift on \(6^{1/4}\) and the same independent prime radical conditions.
