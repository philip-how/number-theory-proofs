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


## Polynomial shift menus and a power-saving exceptional count

For fixed \(e\ge2,\epsilon>0\), there exist \(\delta_0,\delta_1>0\) such that the theorem holds simultaneously for every signed \(D\) with \(1\le |D|\le Y^{\delta_0}\) and \(-D\) nonsquare, with exceptional count
\[
                             O_{e,\epsilon}(Y^{1-\delta_1}).
\]
The window at each \(D\) is still prescribed independently of the individual prime. The improvement comes from using just two-prime sieve moments, so we can offer a polynomial number of rotations.

**A box estimate for many lines.** For an integer box \(\mathcal B\) with shortest side \(S_{\min}\), let \(k\ge1,\ z=E^2,\ E>2k\). For each prime \(E\le\ell\le z\), let the event be that \(\ell\) divides at least one of \(b_2+i b_1,\ 1\le i\le k\). Its local density is \(g_\ell=(k\ell-k+1)/\ell^2\). For a modulus \(m\) each residue pair in the box has relative counting error \(O(m/S_{\min}+m^2/S_{\min}^2)\) against uniformity. This is also the relative error for any union of residue pairs. For two distinct primes, the event intersection has exact local density \(g_\ell g_{\ell'}\) by CRT, with box relative error \(O(z^2/S_{\min}+z^4/S_{\min}^2)\). If \(J\) counts the events and \(\mu=\sum g_\ell\asymp k\), then
\[
 \mathbb E_{\mathcal B}[(J-\mu)^2]\ll
       \mu+\mu^2(z^2/S_{\min}+z^4/S_{\min}^2).
\]
The estimate follows by expanding the square and using the one-event and intersection counts. Also \(\mu\asymp k\) by the prime reciprocal sum on \([E,E^2]\), uniformly in \(k\) under \(E>2k\). Thus the fraction of pairs failing every medium-factor condition is \(O(1/k+z^2/S_{\min})\) when \(z^2\le S_{\min}\). No primality condition on the norm form was used.

**Parameter choice.** Write \(H=\sqrt Y\), \(L=\log H\), choose fixed \(\eta<1\) satisfying \((2e-3)(1-\eta)<\epsilon\), and fix a differencing order \(j\) with \((2e+1)\eta-3-j(1-\eta)<-1\). We allow \(|D|\le H^\rho\) for a sufficiently small fixed \(\rho>0\), chosen **last**. By the Minkowski construction, the number of \(D,C_0\) to sum over and every coordinate or norm-comparability loss from them is \(H^{O_e(\rho)}\).

Choose the first-minimum cutoff \(H^{-B\rho}\) with \(B\) large enough to beat this menu cost. Its bad-lattice count is \(H^{2-2B\rho+O_e(\rho)}+H^{1+\eta+O_e(\rho)}\). Good reduced bases now have heights \(O(Q H^{B\rho})\) and give second-coordinate boxes with side scale \(W_0 H^{O(B\rho+\rho)}\). By the determinant count there are \(O(Q^2 H^{2B\rho})\) such bases, so their total box area including all \(D,C_0\) is at most \(H^{2+C_B\rho}\) for a fixed \(C_B\). Their boxes can be enlarged to actual rectangles with shortest side at least \(H^{1-\eta-B'\rho}\) for a fixed \(B'\); the enlargement still costs only a factor \(H^{O_e(B\rho)}\). Take \(k=\lfloor H^{K\rho}\rfloor\) with \(K>C_B+10\), increasing \(C_B\) first to account for that box enlargement. The unsuccessful fraction \(1/k\) then beats the summed area. The other Chebyshev error is \(z^2/S_{\min}\); with \(E=H^{E_0\rho},z=E^2\), it is a fixed power saving for sufficiently small \(\rho\).

Each offered direction \(\beta_2+i\beta_1\) is primitive. Its height and second coordinate enlarge by at most a factor \(H^{K\rho}\). The total singly-counted box area for these directions is \(H^{2+C_K\rho}\) with \(C_K\) fixed. A short-\(b\) deletion at \(W_0 H^{-B_1\rho}\) with \(B_1\) large gives a power saving by the same one-coordinate count as before. The length of the \(t\) interval is between \(H^{1-\eta-O(K\rho+B\rho)}\) and a fixed \(H^{O(K\rho+B\rho)}\) multiple of its former scale, with derivative estimates in terms of \(a/C\) as before. In the real case the gap to the norm cone is \(|D|^{-O(1)}\); the second-coordinate bound and smallness of \(\rho\) keep every offered direction strictly inside that cone.

Choose a power discrepancy target \(H^{-F\rho}\) with \(F>C_K+10\). Next take \(E_0\) so large, in terms of these constants and the fixed \(j\), that the squarefull and large-\(\omega\) thresholds \(E^{.01}\), the factor \(1/r\) in square-modulus completion, and the \(2^j\)-th-root differencing loss all beat \(H^{-F\rho}\) and the geometry losses. The Möbius/inclusion–exclusion factor is bounded by the same large-\(\omega\) pruning; the fixed-degree bad supports contribute \(H^{O_e(\rho)}\). Choose the differencing length \(R=E^{c_j}\) with \(c_j>0\) sufficiently small that the loss from coinciding-shift differences is \(E^{o_j(1)}\), or at most \(E^{.1}\). Then take \(\rho\) sufficiently small that \(z^2\ll S_{\min}\), the total shift lengths remain power-small compared with \(T\), and the changes \(H^{O_e(E_0\rho+K\rho)}\) in the real-phase derivative margin are smaller than the fixed margin in the choice of \(j\). The signed norm argument, Bézout, and modular stationarity are otherwise identical.

With these choices the arithmetic phase estimate discards \(O(H^{2-c_1\rho})\) pairs for some \(c_1>0\), as do the bad-basis, Chebyshev, and factor-pruning counts. The original interval image has length at most \(H^{-2\epsilon+(2e-3)(1-\eta)+O_e(E_0\rho+K\rho)}\), so it fits inside the discrepancy window after making \(\rho\) small. This proves the polynomial-menu assertion.


As a consequence one may prescribe separate intervals for **all** irreducible integral quadratics \(Ax^2+Bx+C\) with \(\max(|A|,|B|,|C|)\le Y^\kappa\), for a sufficiently small fixed \(\kappa=\kappa(e,\epsilon)>0\), retaining a power-saving exceptional count. The substitution \(x\mapsto2Ax+B\) gives \(D=4AC-B^2\), so \(|D|\le5Y^{2\kappa}\) and \(-D\) is nonsquare. The normalized image of the specified interval, after enlarging it for the varying translation \(B/p^e\), is covered by at most two fixed circular arcs of length \(O(Y^{\kappa-\epsilon}+Y^{\kappa-e})\). Use the polynomial-menu theorem with a smaller fixed window exponent, and choose \(\kappa\) small enough that the \(O(Y^{3\kappa})\) coefficient triples do not spend the power saving.
