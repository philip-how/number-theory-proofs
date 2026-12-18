# Uniform short-root exclusion for a subexponential menu of quadratic shifts

*AI-assisted proof note. This is a prime-side result, not squarefree infinitude for a fixed exponent sequence.*

Fix \(0<\xi<1/2\), a fixed prime-power depth \(e\ge2\), and \(\epsilon>0\). For every integer \(D\) with \(1\le |D|\le \exp((\log Y)^\xi)\) and \(-D\) nonsquare, prescribe one interval \(I_D\subset[0,1]\) of length at most \(Y^{-\epsilon}\). There is \(\gamma\in(\xi,1/2)\) such that, uniformly over all these prescribed intervals, at most
\[
          O_{\xi,e,\epsilon}\big(Y\exp[-c(\log Y)^\gamma]\big)
\]
primes \(Y<p\le2Y\) admit both a \(D\) from the menu and an integer \(0\le x<p^e\) with \(x/p^e\in I_D\) and \(p^e\mid x^2+D\). Here \(c>0\) can depend on the fixed parameters. In particular the least-root bound \(p^{e-\epsilon}\) holds **simultaneously for every** \(D\) in the menu, off one exceptional prime set with convergent reciprocal sum, by taking the endpoint intervals. The interval centers can be prescribed separately for \(Y,D\), but not adapted to each individual prime. Both imaginary and real quadratic fields are allowed.

This is a uniform version of the [stretched-exponential fixed-shift proof](quadratic-roots-fixed-prime-power-short-intervals.md). We give the dependence checks, including the geometric and algebraic constants; no uniform character prime number theorem is used.

## Uniform norm representations

Write \(|D|=d m^2\) with \(d>0\) squarefree, and let \(K=\mathbb Q(\sqrt{-D})\). The potentially relevant primes \(p\) are larger than \(2|D|\) and split in \(K\). Apply Minkowski's convex body theorem directly to the lattice of a prime ideal over \(p\) in its real or complex embedding space. Its covolume is a fixed conventional factor times \(p\sqrt{|\Delta_K|}\), so there is a nonzero ideal element with all embeddings \(O(d^{1/4}\sqrt p)\). Its norm is a nonzero integer multiple of \(p\) of absolute size \(O(\sqrt d\,p)\). In the real case, if its norm is negative, multiply by \(\sqrt d\), of negative norm; in either case multiply by \(2m\) to put the element in \(\mathbb Z[\sqrt{-D}]\). We obtain
\[
           A_0^2+D B_0^2=C_0p,\qquad 1\le C_0\ll |D|^{O(1)}.
\]
In the real case choose the sign so both embeddings are positive. Their upper bounds and their product \(C_0p\) bound each below by \(\sqrt Y/|D|^{O(1)}\). This yields
\(|B_0/A_0|\le |D|^{-1/2}-|D|^{-O(1)}\), with an absolute implied constant in the gap, and we always take the slope with \(A_0\) in the denominator. In either sign both coordinates are \(O(|D|^{O(1)}\sqrt Y)\), and the possible norm multipliers and the union over all \(D\) introduce only \(\exp(O((\log Y)^\xi))\) choices. This direct ideal-lattice argument requires neither class representatives nor real-unit balancing.

Put \(H=\sqrt Y,\ L=\log H,\ Q=H^\eta,\ W_0=H/Q\), where \(\eta<1\) is sufficiently close to one for the required short interval. Apply Dirichlet approximation, and for the stronger sieve use the two-dimensional reduced basis of Section 7 of the fixed-shift proof. Choose parameters
\[
          \xi<\gamma<\lambda_0<\lambda_1<\beta<\nu<1-\gamma .
\]
The first-minimum cutoff is \(\exp(-L^{\lambda_0})\), the number of offered rotations is \(\lfloor L^\gamma\rfloor\), and the required medium-factor range is \([\exp(L^\beta),\exp(L^\nu)]\). A direction of height \(h\) has \(C=u^2+Dv^2\asymp h^2 D^{O(1)}\) and yields
\[
             a^2+Db^2=C C_0p,\quad a\asymp H\sqrt{C C_0},\quad
             |b|\ll W_0\,\exp(O(L^{\lambda_0})) .
\]
In the real case \(|v-\tau u|\ll Q^{-1}\exp(O(L^{\lambda_0}))\) with \(\tau=B_0/A_0\); a nonzero offered vector has \(u\ne0\), and the error is much smaller than the just-established cone margin. Thus \(C>0\), and \(h^2/|D|^{O(1)}\ll C\ll |D|^{O(1)}h^2\) uniformly in both signs. The last inequality on \(b\) absorbs the bound for the larger original coordinate and the finitely many linear combinations of the two basis vectors (here a polynomial number in \(L\)). Indeed \(C\ll DQ^2\exp(O(L^{\lambda_0}))<p\), and \(Db^2=o(C C_0p)\) uniformly. The \(t\)-interval for \(a=\lambda b+Ct\), at fixed \(b\), has length \(O(T)\), with \(T=H\sqrt{C_0/C}\). Relative to \(H/h\) this costs at most \(D^{O(1)}\), and \(C/a\asymp 1/T\). The proofs that \(\gcd(b,C)\mid C_0\) and \(\gcd(a,b)\mid C_0\) use just the determinant congruence, the norm equation and \(C<p\), so remain exact.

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

For actual nonzero dyadic values \(2^n+c\) with signed \(c\), the substitution \(x=2^{\lceil n/2\rceil}\), \(D=c\) or \(2c\) applies. If \(-D=s^2\) is a square, the arbitrary-interval assertion is false (the bounded root \(s\) persists); for the dyadic endpoint consequence, however, \(p>|D|\) implies \(p^e\) divides one linear factor \(x\pm s\), so \(|x|\ge p^e-|s|\) at nonzero rows. In particular outside such prime packets it restricts high prime-power divisors simultaneously over a subexponential menu of shifts. The theorem does not constrain square owners whose modulus is far below the near-height cutoff or how the exceptional primes cover exponent rows.


## The square-root endpoint for fixed depth

For fixed \(e,\epsilon\), there are constants \(a_0,a_1>0\) depending only on them such that the same assertion holds simultaneously for \(1\le |D|\le\exp(a_0\sqrt{\log Y})\), with exceptional count \(O_{e,\epsilon}(Y\exp(-a_1\sqrt{\log Y}))\). The constants need not be effective here. The fixed-window exponent and fixed depth are important; this argument does not claim the endpoint simultaneously at growing depth.

Here are the parameter changes. Put \(L=\log H\), take \(D\) up to \(\exp(\theta\sqrt L)\), and choose constants in the order described before taking \(\theta\) sufficiently small. The imaginary or real ideal-lattice factors and the union over all \(D,C_0\) cost at most \(\exp(C_e\theta\sqrt L)\). Set the first-minimum cutoff to \(\exp(-B_0\theta\sqrt L)\) with \(B_0\) large compared with that cost. On the dyadic reduced-basis buckets, the **summed** area, using the asymmetric first and second vector bounds, costs only \(O(\theta\sqrt L)\) times \(H^2\exp(C'_e\theta\sqrt L)\); the factor \(B_0\) does not enter its exponential constant. The individual-direction boxes for the phase estimate may be larger, by \(\exp(O(B_0\theta\sqrt L))\). Choose larger constants for the small-\(b\) pruning threshold and the required discrepancy to beat that enlargement.

Offer \(k=\lfloor K_0\theta\sqrt L\rfloor\) lines, \(K_0\) large enough to beat \(C'_e\) and the menu union. Let \(E=\exp(E_0\theta\sqrt L)\), \(z=E^2\), where \(E_0\) is much larger than the pruning constants and the fixed differencing loss. Then the expected forbidden-line count in the Bonferroni calculation is \((\log 2+o(1))k\). Truncate at an even order \(O(k)\). The error moduli and number of terms have log size \(O(K_0 E_0\theta^2 L)+o(L)\), and the same is true after including the factors \((k+1)^{\omega(d)}\) of the box remainders. Choosing \(\theta\) small now makes this exponent smaller than a fixed fraction of \(\log W_0=(1-\eta)L\), so the remainders are power-small. The main sieve bound is \(\exp(-(\log 2+o(1))k)\), sufficient for the entire menu.

All bad prime supports have log size \(O_e(\theta\sqrt L)\). At fixed \(j\) and sufficiently large \(E_0\), the completion saving \(\exp(-c_j E_0\theta\sqrt L)\) beats the individual box enlargement and the chosen discrepancy scale. The real finite differences still have the same negative linear exponent in \(L\): the medium upper limit, the squarefull part, the union factors and the bad-prime corrections now contribute only \(O_{e,\eta,E_0,B_0}(\sqrt L)\) to that exponent. The power-window inequality \((2e-3)(1-\eta)<2\epsilon\) still leaves a fixed power margin after these subpower losses. All pruning errors and the final prime union are therefore exponentially small in \(\sqrt L\), as claimed.
