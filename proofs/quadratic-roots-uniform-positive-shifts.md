# Uniform short-root exclusion for a subexponential menu of positive quadratic shifts

*AI-assisted proof note. This is a prime-side result, not squarefree infinitude for a fixed exponent sequence.*

Fix \(0<\xi<1/2\), a fixed prime-power depth \(e\ge2\), and \(\epsilon>0\). For every integer \(1\le D\le \exp((\log Y)^\xi)\), prescribe one interval \(I_D\subset[0,1]\) of length at most \(Y^{-\epsilon}\). There is \(\gamma\in(\xi,1/2)\) such that, uniformly over all these prescribed intervals, at most
\[
          O_{\xi,e,\epsilon}\big(Y\exp[-c(\log Y)^\gamma]\big)
\]
primes \(Y<p\le2Y\) admit both a \(D\) from the menu and an integer \(0\le x<p^e\) with \(x/p^e\in I_D\) and \(p^e\mid x^2+D\). Here \(c>0\) can depend on the fixed parameters. In particular the least-root bound \(p^{e-\epsilon}\) holds **simultaneously for every** \(D\) in the menu, off one exceptional prime set with convergent reciprocal sum, by taking the endpoint intervals. The interval centers can be prescribed separately for \(Y,D\), but not adapted to each individual prime. Positivity of \(D\) is used for uniform imaginary quadratic norm representations.

This is a uniform version of the [stretched-exponential fixed-shift proof](quadratic-roots-fixed-prime-power-short-intervals.md). We give the dependence checks, including the geometric and algebraic constants; no uniform character prime number theorem is used.

## Uniform norm representations

Write \(D=d m^2\) with \(d>0\) squarefree, and let \(K=\mathbb Q(\sqrt{-d})\). The potentially relevant primes \(p\) are larger than \(2D\) and split in \(K\). In each inverse ideal class choose an integral ideal of norm \(O(\sqrt d)\) by Minkowski's theorem, and take a generator of its product with a prime ideal over \(p\). Multiplying that generator by \(2m\) puts it in \(\mathbb Z[\sqrt{-D}]\), and gives
\[
             A_0^2+D B_0^2=C_0p,\qquad C_0=4m^2N(I)=D^{O(1)}.
\]
Both original coordinates are \(O(D^{O(1)} \sqrt Y)\). There are \(D^{O(1)}\) possible class representatives (count ideals of norm \(O(\sqrt d)\), using the divisor bound on the number of ideals of a given norm in a quadratic field). Thus the union over all \(D\) and all classes introduces only \(\exp(O((\log Y)^\xi))\) choices. Unlike the real quadratic case, no balancing by a possibly large fundamental unit is needed.

Put \(H=\sqrt Y,\ L=\log H,\ Q=H^\eta,\ W_0=H/Q\), where \(\eta<1\) is sufficiently close to one for the required short interval. Apply Dirichlet approximation, and for the stronger sieve use the two-dimensional reduced basis of Section 7 of the fixed-shift proof. Choose parameters
\[
          \xi<\gamma<\lambda_0<\lambda_1<\beta<\nu<1-\gamma .
\]
The first-minimum cutoff is \(\exp(-L^{\lambda_0})\), the number of offered rotations is \(\lfloor L^\gamma\rfloor\), and the required medium-factor range is \([\exp(L^\beta),\exp(L^\nu)]\). A direction of height \(h\) has \(C=u^2+Dv^2\asymp h^2 D^{O(1)}\) and yields
\[
             a^2+Db^2=C C_0p,\quad a\asymp H\sqrt{C C_0},\quad
             |b|\ll W_0\,\exp(O(L^{\lambda_0})) .
\]
The last inequality absorbs the bound for the larger original coordinate and the finitely many linear combinations of the two basis vectors (here a polynomial number in \(L\)). Indeed \(C\ll DQ^2\exp(O(L^{\lambda_0}))<p\), and \(Db^2=o(C C_0p)\) uniformly. The \(t\)-interval for \(a=\lambda b+Ct\), at fixed \(b\), has length \(O(T)\), with \(T=H\sqrt{C_0/C}\). Relative to \(H/h\) this costs at most \(D^{O(1)}\), and \(C/a\asymp 1/T\). The proofs that \(\gcd(b,C)\mid C_0\) and \(\gcd(a,b)\mid C_0\) use just the determinant congruence, the norm equation and \(C<p\), so remain exact.

For the small-minimum deletion and for the boxes on dyadic successive-minimum scales, the only additional size factors in the previous proof are \(D^{O(1)}\) from the bound for \(A_0,B_0\) and the \(t\)-length; there is no small denominator from field units. In the pair-of-rotations coordinates the transformation of \((A_0,B_0)\) is integral and unimodular. The stretched-exponential sieve there uses only the determinant lines \(b_2+i b_1=0\bmod\ell\) to count simultaneous absence of a medium factor; it does not sieve the norm polynomial for a prime, and its line densities are unchanged. The same even-order inclusion–exclusion, with order \(O(L^\gamma\log L)\), gives the \(\exp(-cL^\gamma\log L)\) main saving and negligible remainder, because its divisor moduli have logarithm \(O(L^{\gamma+\nu}\log L)=o(\log W_0)\). The extra geometric factors and the later union over \(D\) and classes are absorbed by \(\exp(-c L^\gamma)\).

## Uniformity of the inverse phase and its estimates

Use \(U+\theta b W=(a+b\theta)^e\), \(\theta^2=-D\), and the Bézout identity from Section 2 of the fixed-shift proof. Sylvester determinant bounds give positive-size bounds on the absolute coefficients of \(U,W,P,S,K\) in the form
\[
       \log(2+\|U,W,P,S,K\|_\infty)
            \ll e^2(1+\log(2D)+\log(2e)).
\]
Here the degree-\(e\) polynomials have coefficients at most \(\exp(O(e(1+\log(2D))))\), and the linear system has size \(O(e)\). The leading coefficient \(P_0\ne0\) by the same interpolation proof. Remove primes dividing \(2D C_0 eK P_0\) when defining \(b_*\), with the same squarefull threshold \(\exp(.01 L^\beta)\). Their aggregate log size is \(O_{e}(L^\xi)=o(L^\beta)\), so the chosen medium prime is not among them and this deletion changes \(|b|/b_*\) by at most \(\exp((.01+o(1))L^\beta)\).

The modular identities and the integer phase multiplier \(\Lambda_b\) are identical. Use a \(b\)-lower cutoff \(W_0\exp(-L^{b'})\); the cost of this deletion after union over classes and \(D\) is still negligible. The roots of \(W\), viewed as a polynomial in \(a\) for fixed \(b\), have magnitude \(O(e\sqrt D\,|b|)\) and are far from a fixed proportional disk about the active \(a\). Bounding on that disk and taking derivatives introduces only \(\exp(O_e(L^\xi))\) beyond the fixed-shift bounds. The smooth real correction has size \(H^{(2e+1)\eta-3+o(1)}\) before differencing and each differentiation costs \(O_e(1/T)\), as before; factors \(\exp(O_e(L^\xi+L^{\lambda_0}))\) are \(H^{o(1)}\). With fixed \(j\) sufficiently large, the real finite difference has bounded variation. The upper medium factor has \(\log r\le L^\nu=o(L)\), so the shift-length condition remains true. The square-modulus stationary-phase proof only uses units modulo its prime factors, now ensured by the enlarged exclusion product. Bounds for \(\omega(b)\), for the squarefull part, and for shift collisions are unchanged. In completion the extra \(s/T\) loss has worst size \(\exp(O_e(L^\xi+L^{\lambda_0}))/r\), swallowed by the medium lower cutoff \(\exp(L^\beta)\).

The same van der Corput gain \(\exp(-c' L^\beta)\) beats a discrepancy cap and target scale \(\exp(-L^{b'})\) and the geometric union factors. The window magnification is at most \(H^{(2e-3)(1-\eta)}\exp(O_e(L^\beta+L^{\lambda_0}))\); choose \((2e-3)(1-\eta)<2\epsilon\). Its image and the negligible real remainder fit inside the phase window. This establishes the stated bound after summing over \(D\) and classes.

For actual dyadic values \(2^n+c\) with positive \(c\), the substitution \(x=2^{\lceil n/2\rceil}\), \(D=c\) or \(2c\) applies. In particular outside such prime packets it restricts high prime-power divisors simultaneously over a subexponential menu of shifts. The theorem does not constrain square owners whose modulus is far below the near-height cutoff or how the exceptional primes cover exponent rows.
