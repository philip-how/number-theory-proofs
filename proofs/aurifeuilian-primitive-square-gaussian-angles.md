# Gaussian angle restrictions on actual Aurifeuilian square divisors

*AI-assisted proof note. These are constraints on primes that genuinely divide an Aurifeuilian limb to a given power. They do not exclude arbitrary-angle primitive Wieferich primes.*

Let \(z=2^h\), \(\sigma\in\{-1,1\}\), and
\[
                     F_\sigma=z^2+(z+\sigma)^2 .
\]
These are the two coprime factors of \(2^{2r}+1\) for \(r=2h+1\). If \(p^e\mid F_\sigma\), \(e\ge2\) fixed, choose a Gaussian prime \(\pi\) of norm \(p\) with \(\pi^e\mid(1+i)z+\sigma i\). For a nonzero Gaussian integer \(\lambda\), write \(A+iE=\pi\bar\lambda\). Suppose \(0<|E|\le|A|\). Then, effectively for all sufficiently large \(h\),
\[
 \begin{array}{ll}
 p\ll_e\displaystyle\max\left\{
      |\lambda|^{4e-2},
      \bigl(|E|^{e+1}|\lambda|^{e-2}z\bigr)^{2/(e+2)}
                      \right\}, & e\ {\rm even},\\[5pt]
 p\ll_e\displaystyle\max\left\{
      |\lambda|^{4e-2},
      \bigl(|E|^e|\lambda|^{e-1}z\bigr)^{2/(e+1)}
                      \right\}, & e\ {\rm odd}.
 \end{array}
\]
In particular \(p^2\mid F_\sigma\) and \(|\Im\pi|\le Cp^\theta\), with fixed \(\theta<1/4\) and \(|\Re\pi|\ge|\Im\pi|\), force \(p\ll_C z^{1/(2-3\theta)}\). This is a genuine restriction on an individual square owner independent of effective abc.

## Congruence and exactness

Put \(\gamma=(1+i)z+\sigma i\). Its real and imaginary parts are coprime. An odd prime dividing its norm is split, with exactly one of the conjugate prime ideals dividing \(\gamma\); hence prime-power divisibility of the norm gives \(\gamma=\pi^e\delta\) in \(\mathbb Z[i]\). Put
\[
 U+iV=(A+iE)^e,\qquad J+iI=(1-i)\lambda^e\delta.
\]
Multiplying \((1-i)\gamma=(2z+\sigma)+\sigma i\) by \(|\lambda|^{2e}\) gives the exact identities
\[
 C= U I+V J,\qquad D= U J-V I,\qquad
 C=\sigma|\lambda|^{2e},\quad D=(2z+\sigma)|\lambda|^{2e}.
\]

For even \(e\), reduce the first identity modulo \(A\) to obtain \(C\equiv sE^e I\bmod A\), with \(s=(-1)^{e/2}\). Solving the identities for \(J+iI\), and using \(|E|\le|A|\), gives
\[
 |I|\ll_e\frac{|\lambda|^e}{|\pi|^e}
       +\frac{|E|\,|\lambda|^{e-1}z}{|\pi|^{e+1}} .
\]
For example the imaginary part of \((A+iE)^{-e}\) is \(O_e(|E|/(|\pi||\lambda|)^{e+1})\), and its real part is bounded by its modulus. Also \(|A|\gg|\pi||\lambda|\). Thus unless one of the bounds asserted in the theorem already holds, \(|C-sE^e I|<|A|\), turning the congruence into equality. For odd \(e\), reduction gives \(C\equiv sE^e J\bmod A\), with \(s=(-1)^{(e-1)/2}\). Here \(|J|\ll_e|\lambda|^e z/|\pi|^e\) is enough, and the corresponding bounds again force equality if violated.

## An elementary obstruction for depth at least three

Put \(T=A/E\), and let \(U_e(T),V_e(T)\) be the real and imaginary integer polynomials in \((T+i)^e\). Substituting the exact equality into the two identities gives
\[
 2z+\sigma=
 \begin{cases}
 \displaystyle\sigma\,\frac{U_e(T)-s(T^2+1)^e}{V_e(T)},& e\ {\rm even},\\[6pt]
 \displaystyle\sigma\,\frac{s(T^2+1)^e-V_e(T)}{U_e(T)},& e\ {\rm odd}.
 \end{cases}
\]
The relevant denominator cannot vanish: in that case the identity for \(C\) forces the other polynomial to be \(s\), whereas its absolute value would be \((T^2+1)^{e/2}>1\) as \(T\ne0\). Clearing the denominator yields a polynomial equation monic up to sign with integer coefficients, so \(T\), initially rational, is integral.

For even \(e\ge4\), \(V_e\) has a nonzero real root; for odd \(e\ge3\), \(U_e\) has one. At such a root the other polynomial has absolute value \((T^2+1)^{e/2}\), different from \((T^2+1)^e\). Thus in either case the rational function is not a polynomial. Divide its numerator by its denominator over \(\mathbb Q\). The nonzero remainder ratio tends to zero as \(|T|\to\infty\), whereas the quotient at integer \(T\) has a bounded denominator. It follows that the original rational function is integral only for effectively bounded \(T\), so \(z\) is effectively bounded.

For \(e=2\) the rational function is the cubic, and the exact identity gives \(T^3+3T-2=\sigma 2^{h+2}\). According to the parity of \(h\), the right side is \(by^2\) with \(b\in\{1,2,-1,-2\}\). The separable cubic has effectively bounded solutions in each case by [Bérczes, Evertse and Győry, Theorem 2.2](https://arxiv.org/abs/1301.7168). Thus exactness likewise fails for all sufficiently large \(h\).

## A proven infinite small-angle family

[Harman and Lewis's Gaussian narrow-sector theorem](https://doi.org/10.1112/S0025579300014388) gives unbounded split rational primes \(p\) with a representation \(p=b_1^2+b_2^2\), \(0<b_2\ll p^{0.119}\). Indeed use a sector just above the real axis of width \(X^{-0.381}\), for norms at most \(X\); its lower bound tends to infinity, while the angle for any norm \(p\le X\) is \(O(p^{-0.381})\). Changing a Gaussian factor of \(\gamma\) by a unit or using the conjugate changes only the choice of representation, so it can always be oriented with \(|\Im\pi|=b_2\), \(|\Re\pi|=b_1\). Take \(\lambda=1\). On this infinite family, actual depth-two or depth-three owners satisfy
\[
                         p\ll 2^{(500/1643)r},
\]
and at depth four they satisfy \(p\ll 2^{(100/481)r}\). The statement uses a sector theorem for actual primes and makes no conjecture about fixed-coordinate quadratic prime values. It concerns a restricted set of primes and, as an argument independent of effective abc, does not improve the eventual all-prime height bound supplied by that theorem.
