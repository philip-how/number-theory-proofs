# Superlogarithmic actual factorial divisor bounds at other split anchors

*AI-assisted proof note. This counts actual prime divisors and therefore individual prime-square owners. It does not control unrestricted ratios \(n/p\).*

Fix a nonzero rational shift \(c\). For each \(B>0\) there is a sufficiently small constant \(\kappa>0\) such that for each reduced anchor
\[
                     a/e\in\{1/8,1/12,5/12,5/24\},
\]
the number of pairs \((p,h)\) with \(X\le p\le2X\) prime, \(p\equiv1\bmod e\), and
\[
 0\le h\le\kappa\frac{(\log X)^{3/2}}{(\log\log X)^{3/2}},
 \qquad p\mid (a(p-1)/e-h)!+c
\]
is \(O_{B,c}(X/(\log X)^B)\). The upper reflected anchors \(7/8,11/12,7/12,19/24\) have the same bounds for forward offsets, by Wilson and the finite shifts \(\pm1/c\). With \(0<\epsilon<1/2\) fixed, the width \((\log X)^{3/2-\epsilon}\) also admits the bound \(X\exp(-(\log X)^{2\epsilon-o(1)})\). Previous full-coordinate counts near these four anchors only reached \(O(\log X/\log\log X)\) in the directions treated here. We use their arithmetic first-power markers and norm-coordinate parameterizations exactly.

Write \(L=\log X,l=\log L,Y=\sqrt X\). Fixed denominators do not affect local divisibility for the primes here.

## 1. The four markers and the only required norm coordinates

The [split-octic and dodecic counts](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-dodecic-full-singleton-counts.md) and the [split 24ths count](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-split-24ths-full-singleton-counts.md) give markers of the following shapes:
\[
\begin{array}{c|c|c}
 a/e & \text{marker } k p & \text{retained coordinates}\\ \hline
1/8 & A b v^2\pm C & p=a_1^2+b^2=u^2+2v^2\\
1/12 & A b^3 v^2\pm C & p=a_1^2+b^2,\ 4p=u^2+3v^2\\
5/12 & A b^3\pm C v^2 & p=a_1^2+b^2\\
5/24 & A b^3 z^6\pm C U^2 & p=a_1^2+b^2=z^2+6w^2.
\end{array}
\]
The coordinate \(v\) in the third row and \(U\) in the fourth row are nonzero and have size \(O(Y)\), but need not be parametrized. The backward factorial transfer is the radix power \(e^h\) divided by \(\prod_{j=0}^{h-1}(-ej-a)\). Clearing the fixed shift denominator puts the factorial product to a fixed power in \(A\), and \(C=C_0 e^{th}\), where \(t=4,6,6,12\) respectively and \(C_0\) is a fixed positive integer (a fixed multiplier can be moved to the coordinate). Consequently, as \(h\to\infty\), \(\log A=t h\log h+O_{c,e}(h+1)\), whereas \(\log C=O_{c,e}(h+1)\).

For \(5/12\) use the single Gaussian norm box, fixing \(b\) and varying \(a_1\), and drop \(b<Y^{1-\delta_0}\) at cost \(O(Y^{2-\delta_0})\). For the other three rows use the real quadratic lattice line parameterizations in the cited proofs: respectively in \(\mathbb Q(\sqrt2),\mathbb Q(\sqrt3),\mathbb Q(\sqrt6)\). Here are details needed for the transfer. Drop any small norm coordinate used there (\(<Y^{1-\delta_0}\)); this costs \(O(Y^{2-\delta_0})\) by the Gaussian or respective other norm box, and ensures the selected difference \(s\) between the two known real trace coordinates has \(|s|\gg Y^{1-\delta_0}\). In the relevant real quadratic field choose one ideal divisor of norm \(N_I\), divisible by \(|s|\), of the indicated coordinate combination \(b+v\sqrt2\), \(2b+v\sqrt3\), or \(b+w\sqrt6\). The inert and ramified factors work as in the cited proofs; there are at most \(\tau(|s|)\) choices. A balanced generator has both embeddings \(\asymp\sqrt{N_I}\). Drop \(N_I>Y^{1+\delta_0}\), losing \(O_{\epsilon_1}(Y^{2-\delta_0+\epsilon_1})\), by the box bound \(O(1+Y^2/N_I)\) summed over \(s,I\). For each remaining ideal the two line coordinates \(r,w_0\) have length \(O(N_0)\), \(N_0=Y/\sqrt{N_I}=Y^{1/2+O(\delta_0)}\). Fixing \(w_0\), the original norm coordinates and \(p\) are polynomials in \(r\) with fixed bounded denominators, indeed the second trace is an integer quadratic after the divisibility \(s\mid N_I\). Restricting \(r\) modulo a fixed multiple of \(2e\) ensures integrality and preserves \(p\equiv1\bmod e\) on the line; then these are integer-coefficient polynomials in the new variable. More generally the allowed classes can be defined by their integral coordinate values and the same polynomial calculation. The sum of all two-dimensional parameter box areas is
\[
                 \ll Y^2\sum_{|s|\ll Y}\tau(|s|)/|s|
                 \ll X L^2 .
\]

In these coordinates the real phase \(F=A\cdot(\text{large monomial})/p\), on setting \(x=r/N_0\), is a scalar times a nonpolynomial rational \(P(x)/D(x)\) of bounded degrees: for \(1/8\) it has the scalar scale \(A Y\), for \(1/12\) \(A Y^3\), for \(5/12\) \(A Y\), and for \(5/24\) \(A Y^7\). Powers of the line parameter \(\sigma=s/Y\) in the scalar are \(Y^{O(\delta_0)}\) above or below those scales. The denominator has degree \(b_0\le4\) and leading coefficient bounded away from zero, and on the physical norm sector \(D(x)\gg Y^{-O(\delta_0)}\). The numerator and denominator coefficients are in a fixed compact set. The cited articles prove nonpolynomiality of each lattice phase whenever \(\sigma\ne0\) and the required linear forms are not identically zero. In the single Gaussian box \(P=(b/Y)^3\) and \(D=x^2+(b/Y)^2\), immediate. The sum of endpoint losses for the one-norm box is \(O(Y^2)\) rather than \(O(XL^2)\).

## 2. Uniform high-order coefficients on rational lines

Here are the growing-order details not supplied by a separate fixed-degree derivative estimate. At a retained base point let \(c_i\) be the coefficients of \(P(x+z)/D(x+z)\). For a fixed \(i_0>\deg P\), the vector \((c_{i_0},\ldots,c_{i_0+b_0-1})\) is nonzero: if zero, the denominator recurrence gives all later zeros, making the rational function polynomial. Quantitatively its maximum is at least \(Y^{-O(\delta_0)}\), uniformly. To see this, clear the powers of \(D(x)\) in this fixed finite block to get polynomial functions of the bounded line parameters and \(x\). Their common real zero set lies in the union where \(D(x)=0\), \(\sigma=0\), or one of the relevant linear forms is identically zero, by the nonpolynomiality just stated. Apply the compact semialgebraic Łojasiewicz inequality (as in the cited norm estimates) to the product of squared factors \(D(x)^2\sigma^2\) and squared coefficient norms of the required forms. Take the compact semialgebraic parameter set with the exact normalized norm and generator identities imposed, not a free coefficient box. The indicated product is \(\gg Y^{-O(\delta_0)}\) on each retained admissible line, using an actual point in its retained sector. For the simple Gaussian phase just omit \(\sigma\) and use the nonzero \(b/Y\). Since \(D(x)\) is bounded above, clearing denominators gives the asserted lower bound for some \(c_i\).

The fixed leading coefficient \(D_{b_0}\ne0\) allows the recurrence
\[
 D_{b_0}c_{i-b_0}=-\sum_{j=0}^{b_0-1}D_j c_{i-j}\qquad(i>\deg P)
\]
to be run backwards at cost at most \(K_0^i\), with \(K_0\) absolute. Here \(D_j\) are the Taylor coefficients of \(D(x+z)\), uniformly bounded, and \(D_{b_0}\) is bounded away from zero. Thus in **every** block of \(b_0\) consecutive large orders up to \(d\), at least one coefficient has magnitude \(\gg Y^{-O(\delta_0)}K_0^{-d}\). On the other hand Cauchy's estimate on a circle of radius \(r_0=Y^{-C_1\delta_0}\), chosen so \(D(x+z)\) stays within half of \(D(x)\), bounds \(|c_i|\ll Y^{C_2\delta_0(i+1)}\), and controls Taylor tails by a geometric series. The constants depend only on the fixed lattices.

## 3. Modular polynomial subtraction and discrepancy

For the first two rows choose a power \(R\) of \(e\) dividing \(C\), between \(\max(1,C L^{B_1}/X)\) and \(e\) times this quantity, with \(B_1\) a large fixed number. The last two rows take \(R=e^{th}\), so \(C/R=C_0\) is fixed. Split the line variable only modulo \(S=\min(R,e^{\lfloor c_1 \log Y/\log e\rfloor})\) for a small fixed \(c_1>0\), and let \(J_0\) be the least integer with \(R\mid S^{J_0}\); when \(R=1\) use \(J_0=1\) and no subtraction. On each progression the polynomial denominator \(p\) is a unit modulo \(R\) on the relevant fixed residue classes because \(p\equiv1\bmod e\). Expanding the inverse of its constant term plus the higher-degree terms as a geometric series modulo \(R\), every degree-\(i\) coefficient is divisible by \(S^i\), including after multiplication by the polynomial numerator. Thus \(F\) agrees modulo \(R\) with an integer polynomial \(K\) of degree \(<J_0\). The phase is
\[
                                f=(F-K)/R
\]
on these progressions. Subtracting \(K\) alters only Taylor degrees \(<J_0\). The running length \(N\asymp N_0/S\) is a fixed positive power of \(Y\). The estimates below also hold on further progressions of modulus \(Y^{o(1)}\), replacing \(N\) by the correspondingly shortened line length and taking the Taylor variable in that progression.

Use frequency \(j\) up to a sufficiently small fixed power of \(Y\), and let \(\mathcal A\) denote the scalar amplitude of \(jF/R\) in the normalized line coordinates (including the indicated powers of \(\sigma\)). Write \(\rho=\log|\mathcal A|/\log N\). Its upper bound is \(O(1+(h\log(2+h))/L)\). Where \(R>S\), we necessarily have \(h\gg L\) and \(\rho\gg h\log h/L\), whereas \(J_0=O(1+h/L)\); hence \(J_0=o(\rho)\). Where \(R\le S\), \(J_0=1\); for bounded \(\rho\) the amplitude is still a fixed positive power of \(N\). In the last two rows this follows also directly from \(A/R\gg1\) for large \(h\), and in the first two rows from \(R=1\) at small \(h\) and \(A/R\gg1\) at large \(h\).

Apply the same [explicit Ford and Korobov double-shift bounds](https://arxiv.org/pdf/1812.08837), Lemmas 2.2–2.4, as in the [three-eighths argument](factorial-superlogarithmic-octic-divisor-corridors.md). For large \(\rho\), take shift parameter \(M=N^{1/8+o(1)}\) and degree \(d=\lceil\frac75(\rho+1)\rceil\). Choose \(\delta_0\) sufficiently small that the Cauchy radius \(Y^{-C_1\delta_0}\ge N^{-.005}\), uniformly. Taylor expansion in shifts \(yz\le M^2\) then has power-small remainder: \(|\mathcal A| (Y^{C_1\delta_0}M^2/N)^{d+1}Y^{O(\delta_0)}\ll N^{-\eta_0}\) for some fixed \(\eta_0>0\). The subtraction polynomial is expanded exactly. In the degree interval \(10\rho/9\le i\le6\rho/5\), at least one degree from each block of \(b_0\le4\) has Taylor coefficient of magnitude between
\[
 |\mathcal A|N^{-i}Y^{-O(\delta_0)}K_0^{-d}
      \quad\text{and}\quad
 |\mathcal A|N^{-i}Y^{C_2\delta_0(i+1)}.
\]
These degrees exceed \(J_0\). The interval buffers give approximant denominator between \(M^{i/2}\) and \(M^{3i/2}\) by taking the floor of the reciprocal of the absolute coefficient, since \(\delta_0\) is small and \(d=o(\log N)\). There are enough such degrees: their sum, for large \(\rho\), is at least \(.012d^2\), by the interval sum \((.1027\ldots)\rho^2\), \(d^2\sim1.96\rho^2\), and the at-worst factor four. They save slightly more than \(.003d^2\) in the power of \(M\), beating \(.001d^2+d/2\) from the Ford mean-value and trivial product. The bound after the \(2r^2\)-th root (\(2d^2\le r\le4d^2\)) is \(\exp(-\eta_1\log N/d^2)\), uniformly for \(d\log d=o(\log N)\). All polynomial-log prefactors and Taylor boundary errors may be absorbed.

For bounded \(\rho\), select a derivative from any block of \(b_0\) orders starting at \(\lceil\rho\rceil+2\) by the same coefficient lower bound (no modular subtraction touches it). The derivative magnitude is a fixed negative power of \(N\) times harmless \(Y^{O(\delta_0)}\) factors, but its product with the line length to that derivative order is a fixed positive power; thus the fixed-order explicit Arias de Reyna estimate gives a power saving. Subdivide according to the chosen order, sign, and dyadic derivative magnitudes: for bounded orders these are bounded-degree real polynomial inequalities on the line, costing \(O(\log Y)\) intervals, the short ones counted trivially. The same power saving remains for all truncated portions of any progression. This proves, in both regimes, that the discrepancy counts on the lines have absolute error bounded by the progression length scale times
\[
 \mathcal E=\exp(-\eta_2 L/(1+\rho)^2)
\]
up to power-small terms and logarithmic losses. The power-small discarded domains and double-shift boundary terms remain negligible. Progression lines of length shorter than the maximal scale are handled by the same absolute exponential estimate with ends error \(O(M^2)\); no assumption that the retained interval fills its length scale is made.

## 4. Concluding the two types of bounds

For \(1/8,1/12\) the contact imposes distance \(O(L^{-B_1})\) to an integer for \(f\). Erdős–Turán with cutoff a small fixed power of \(Y\) gives the main arc size plus the preceding error. Through \(\kappa L^{3/2}/l^{3/2}\) we have \(\rho=O(1+\kappa\sqrt{L/l})\) and hence \(\mathcal E\ll L^{-c_2/\kappa^2}\) for large \(X\). Taking \(B_1\) large and \(\kappa\) small beats arbitrary log powers after summing the norm lines/ideals and offsets.

For \(5/12,5/24\) write \(k=K+Rj_0\), where \(j_0=\lfloor f\rfloor+t\) with \(t\) in a fixed finite menu (since the omitted norm-square coordinate is at most \(O(p)\) and \(C/R=C_0\)). Then an actual contact forces
\[
 Z=\pm C_0\left[(A\cdot(\text{large monomial})-K p)/R
                         -(\lfloor f\rfloor+t)p\right]
\]
to be a nonzero square of magnitude \(O(X)\). Run the elementary square sieve with primes \(\ell\asymp L^D\), \(D\) sufficiently large in terms of \(B\), omitting the finitely many prime factors of \(e C_0\). A selected nonzero square has symbol \(+1\) except at \(O(L/\log L)\) divisors, negligible among these sieve primes. Use the mask \(1_{\ell\nmid p}(\frac Z\ell)\), which does not hurt true contacts. The diagonal contribution is bounded by the total norm count divided by the number of sieve primes. For an off-diagonal pair \(q=\ell_1\ell_2\), split each line further modulo \(q\); in a good class \(p\) is a unit and \(R\) can be inverted mod \(q\). Thus the symbol as a function of \(k=\lfloor f\rfloor\bmod q\) is the Jacobi symbol of a fixed affine expression with nonzero slope modulo each prime. Its sum over \(k\bmod q\) is zero. Apply the discrepancy bound to \(f/q\) on each input class, separately for the \(q\) output intervals \(k/q\le\{f/q\}<(k+1)/q\). The real frequency scaling \(1/q\) and the extra input step \(q\) change \(\rho,\log N\) only within the stated uniform polylogarithmic range; subtracting \(K/q\) still affects only the low Taylor degrees. The mean cancels, so the total off-diagonal bound is at most \(q\) times the discrepancy error (summed across classes). This polylogarithmic factor is beaten by choosing \(\kappa\) sufficiently small after \(D\). The total number of offsets and norm line summation give only further powers of \(L\).

Finally in the strict subcritical width \(h\le L^{3/2-\epsilon}\), the discrepancy exponent is \(\gg L^{2\epsilon}/l^2\). For the first two rows replace \(L^{B_1}\) by a small fixed power of \(X\) when selecting \(R\), to make the arc power-small. For the square-sieved rows one may take sieve primes \(\ell\asymp\exp(c_3 L^{2\epsilon}/l^2)\) with \(c_3\) sufficiently small; this gives a matching exponential diagonal saving and keeps the extra modulus \(q=Y^{o(1)}\) harmless in the discrepancy estimate. All polynomial-log factors are absorbed. Wilson reflection transfers genuine tame hits at the complementary rows, so every claim also bounds the corresponding true individual square witnesses. The argument does not show any fixed-shift asymptotic away from these specified bands.


## 5. The other side at three-eighths

The square-sieve mechanism also covers the *forward* \(3/8\) and hence the *backward* \(5/8\) cases, completing both directions at those two anchors together with the separate near-integer proof. For \(n=3(p-1)/8+h\) write \(U=8^h\), \(V=\prod_{j=1}^h(8j-3)\). The [three-eighths marker](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-three-eighths-anchor.md#actual-prime-divisor-exclusions) for the shift \(u/v\) is
\[
                       kp= v^4 V^4 b \ \pm\ 2u^4 U^4 C^2
\]
after allowing signs of \(k,b\), where \(p=a^2+b^2=C^2+2D^2\). Here we retain only the Gaussian box: omit \(b<Y^{1-\delta_0}\), fix \(b\), and let \(a\) vary. Put \(R=U^4\) so the coefficient of \(C^2\) divided by \(R\) is the fixed \(2u^4\). On the same short progression classes subtract \(K\) for the phase \(F=v^4 V^4 b/p\) modulo \(R\). The square sieve from Section 4 applies unchanged to
\[
 \pm(2u^4)\left[(v^4 V^4 b-Kp)/R-(\lfloor(F-K)/R\rfloor+t)p\right],
\]
with \(t\) from a fixed bounded menu. The real phase after division by \(R\) has scalar size \(v^4 V^4/(R Y)\), and normalized rational part \((b/Y)/[(a/Y)^2+(b/Y)^2]\), with nonzero numerator and a quadratic denominator. The small forward offsets \(0\le h\le (3/16)L/l\) are covered by the earlier power-saving bound for any fixed coefficient below \(1/4\) in the [octic singleton note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-octic-singleton-owner-counts.md). Beyond that range the amplitude is at least a fixed positive power of \(X\), since \(\log(V^4)\ge(3/4-o(1))L\) and \(\log R=O(h)\). Uniformly when \(h\gg L\), \(J_0=o(\rho)\) as before, since the factorial coefficient wins a factor \(\log h\) in the logarithm. The same Ford/Korobov and square-sieve calculation therefore gives all the stated near-endpoint and strict subcritical superlogarithmic bounds. This is not a forward argument for the \(1/8,1/12,5/12,5/24\) anchors: their complementary terms need not be norm-square variables of size \(O(Y)\).


## 6. Fixed polynomial shifts

The superlogarithmic bounds here and at the other octic sides hold also for \(n!+F(n)\) with any fixed nonzero integer polynomial \(F\). On the anchor \(n=a(p-1)/e+s\), replace the constant shift by the rational value \(F(s-a/e)\); this gives the same first-power congruence, and a zero value cannot give a hit. Its numerator and denominator have height \((1+|s|)^{O_F(1)}\), including after signed reciprocal under Wilson reflection. Hence all fixed coefficient factors in \(A,C\) acquire at most powers of \(L\), changing logarithmic amplitudes by \(O_F(l)\). In the square sieve, the residual \(C/R\) and hence the floor offset menu are at worst bounded powers of \(L\), while the square marker size is \(X L^{O_F(1)}\); all these factors are absorbed by the arbitrary log-power savings after shrinking \(\kappa\). The near-integer version similarly chooses the radix modulus using the enlarged constant factor. Where the forward \(3/8\) proof invokes the earlier shorter-window bound, the extra powers of \(L\) in the short transfer coefficients leave its strict power-saving exponents unchanged (the same count in the earlier proof only uses their uniform powers of \(X\)). Thus the polynomial extension does not require a new Jacobi identity.


## Fixed polynomial times exponential shifts

The same bands apply when the fixed shift \(c\) is replaced by \(P(n)a^n\), for any fixed nonzero rational polynomial \(P\) and positive integer \(a\), at primes outside its fixed denominator support and the support of \(a\). This includes polynomial shifts by taking \(a=1\). At an anchor \(n=j(p-1)/e+s\), reduce \(P(n)\) to the rational number \(P(s-j/e)\) modulo \(p\); its numerator and denominator are bounded by a fixed power of \(2+|s|\). A zero coefficient cannot give a hit since \(n<p\). Factor \(a^n=a^s\zeta_p\) with \(\zeta_p^e=1\bmod p\). The four markers and the three-eighths marker use the shift to power \(e/2\), so \(\zeta_p\) only changes a permitted sign.

For a backward offset \(s=-h\), the \(a^s\) factor adds \(a^h\) to the denominator of the radix-powered small coefficient; for the forward three-eighths case it adds \(a^h\) to the corresponding numerator. Use radix \(ea\) and restrict the line classes to \(p\) invertible at its prime factors, a fixed local condition. All second-stage modular geometric expansions are unchanged. The remaining coefficients, and the floor-menu size when one of them multiplies an isolated norm square, are at most polylogarithmic in \(X\); omit their prime divisors from the auxiliary square sieve. The estimates in the proof permit arbitrarily large log-power savings, so these costs are harmless. The small-\(h\) preliminary bounds remain power-saving, since the extra exponential coefficient is \(X^{o(1)}\) when \(h=O(L/l)\). Under Wilson reflection with \(m=p-1-n\), the new shift is \(a^m\) times a signed reciprocal of \(P(-1-m)\) modulo \(p\); the same local height and nonzero checks apply at the reflected anchor.
