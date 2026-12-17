# Full factorial divisor bounds at the fifth and nineteenth split twenty-fourths

*AI-assisted proof note. This is a count of actual prime-divisor pairs, not an assertion that the fixed factorial translate is squarefree.*

Fix an integer \(c\ne0\) and an integer offset \(t\). For \(p=24m+1\) prime, count the pairs \(X\le n<2X\) with \(p\mid n!+c\) and \(n=5m+t\) or \(19m+t\). There is an absolute \(\kappa>0\) for which the count is \(O_{c,t}(X^{1-\kappa})\), with no clipping of the norm coordinates. This also bounds the actual square owners. A smaller positive power saving is uniform in logarithmic offset windows, with the one-sided widths specified below.

The calculation uses three quadratic factors, not the omission of one of them from the multiplicative identity. The useful extra ingredient is that the Eisenstein trace occurs to exponent two and its phase can be resolved. We apply a square sieve to that trace after parameterizing the other two coordinates.

## The three traces and the unit phase

Let \(\chi\) be the order-24 character reducing to \(x^m\) at the chosen place over \(p\), and \(\phi=\chi^{12}\). Write \(G_j=g(\chi^{-j})\) for \(j\in(\mathbb Z/24)^\times\). Let \(\chi_3,\chi_4,\chi_{24}\) be the quadratic characters of discriminants \(-3,-4,-24\) on that group. Their kernels respectively are \(\{1,7,13,19\}\), \(\{1,5,13,17\}\), and \(\{1,5,7,11\}\). Checking the eight values at \(j=1\), then permuting by \(j\), gives
\[
 \langle uj\rangle=12-2\chi_3(u)\chi_3(j)-3\chi_4(u)\chi_4(j)-6\chi_{24}(u)\chi_{24}(j).
\]
Here \(\langle\cdot\rangle\) is the least positive representative. By [Gross–Koblitz](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf), in the selected embedding
\[
                \Gamma_p(j/24)^{12}=\xi G_j^{12}/g(\phi)^j,\qquad \xi\in\mu_4 .
\]
The Gauss factors on the right have matching additive cyclotomic action because \(j\) is odd, so the right side lies in \(\mathbb Q(\zeta_{24})\). The normalization follows by canceling equal powers of the Gross–Koblitz uniformizer, using \(\Gamma_p(1/2)^2=-1\). In particular \(\xi^2=-1\).

Choose \(\alpha_3=\overline{J(\chi^8,\chi^8)}\), \(\alpha_4=\overline{J(\chi^6,\chi^6)}\), and a unit-at-the-selected-place prime generator \(\alpha_{24}\) of norm \(p\) in \(\mathbb Q(\sqrt{-6})\). The last generator exists since the reduced forms of discriminant \(-24\) are \(x^2+6y^2\) and \(2x^2+3y^2\), and the second cannot represent a prime \(1\bmod3\). These generators vanish at the \(p\)-places where their respective characters take value \(-1\). The ratio of Gauss sums has valuation \((\langle uj\rangle-j)/2\) at place \(u\), and no other finite valuation. Comparing these valuations and the complex absolute values gives, by Kronecker's theorem,
\[
 \Gamma_p(j/24)^{12}
      =\epsilon\,\alpha_3^{2\chi_3(j)}
                    \alpha_4^{3\chi_4(j)}\alpha_{24}^{6\chi_{24}(j)},
       \qquad \epsilon\in\mu_{24}.
\]
All Gauss factors used as denominators are units at primes over 2 and 3.

Modulo a prime over 2, the character \(\chi^{-j}\) reduces to \(\psi=(\chi^8)^j\), \(g(\phi)\) reduces to \(-1=1\), and \(\xi\) reduces to 1. Since \(g(\psi)^3=pJ(\psi,\psi)\), the left side reduces to \(J(\psi,\psi)^4=\alpha_3^{2\chi_3(j)}\) in the residue field of the cubic quadratic factor: the two choices of \(J\) are conjugate, their product is \(p\), and its residue multiplicative group has order 3. Both other quadratic factors reduce to 1. Hence the \(\mu_3\) component of \(\epsilon\) is trivial.

Modulo a prime over 3, write \(\psi_8=\chi^3\), \(k=\langle3j\rangle\bmod8\), so \(\chi^{-j}\) reduces to \(\psi_8^{-k}\). The exact octic normalization is
\[
 g(\psi_8^{-k})^8=p^k \alpha_4^{2\chi_4(k)}\alpha_8^{4\chi_8(k)},\qquad
 \alpha_8=\overline{J(\psi_8,\phi)},\quad \chi_8=\chi_{-8}.
\]
For clarity, the octic valuation profile gives this comparison up to an eighth root. At the selected place, the eighth root is 1 by the tame [octic Jacobi calculation](factorial-octic-singleton-owner-counts.md): for \(p=8M+1\), \(p=a^2+b^2=u^2+2v^2\), its identities give \((M)!^8\equiv-[(2a)^2(2u)^4]^{-1}\) and \((3M)!^8\equiv-(2a)^2/(2u)^4\). These fix the root for \(k=7,5\), since \(g^8/p^k\equiv-\Gamma_p(k/8)^8\). Gauss reflection fixes \(k=1,3\), and reduction of eighth roots at \(p\) is injective.

Thus \(G_j^{24}\equiv\alpha_4^2\bmod3\): the inert residue of \(\alpha_4\) has norm 1 in \(\mathbb F_9\), hence order dividing four, while the split residue of \(\alpha_8\) is \(\pm1\). Also \(g(\phi)^{2j}=p^j\). Squaring the Gross–Koblitz comparison gives \(\Gamma_p(j/24)^{24}\equiv-\alpha_4^2\bmod3\). On squaring the monomial expression the other factors reduce to 1 (their quadratic primes over 3 are ramified), so \(\epsilon^2\equiv-1\bmod3\). We already know \(\epsilon\in\mu_8\), and reduction modulo 3 is injective on that group, giving \(\epsilon=\pm i\).

At the chosen place the three unit generators reduce to their traces, say \(U,2a,2z\), with
\[
                4p=U^2+3v^2,\qquad p=a^2+b_1^2=z^2+6w^2 .
\]
Since \(ia\equiv\pm b_1\bmod p\), the phase \(\pm i\) changes a Gaussian odd cube or inverse cube into the same signed power of \(2b_1\). Thus
\[
 \Gamma_p(j/24)^{12}\equiv
    \pm U^{2\chi_3(j)}(2b_1)^{3\chi_4(j)}(2z)^{6\chi_{24}(j)}\pmod p.
\]
For \(j=5\) the sign pattern is \((-,+,+)\), and for \(j=19\) it is the opposite. The gamma anchor reduces up to sign to \(((24-j)m)!\), since \(j/24\equiv(24-j)m+1\bmod p\). Evaluating the short factorial multiplier at \(m\equiv-1/24\bmod p\) converts a contact at offset \(t\) into a fixed nonzero rational value of the anchor. In both cases, after absorbing the constants, a true owner satisfies
\[
                       k p=K b_1^3 z^6\pm C U^2
\]
for fixed positive integers \(K,C\) and one of finitely many sign choices. The signs of the coordinates can also be enumerated without changing the bound.

## Lattice parameterization and a nonconstant smooth phase

Put \(Y=\sqrt X\), so \(p\asymp Y^2\). Remove primes for which any of \(|a|,|b_1|,|z|,|w|\) is below \(Y^{1-\delta}\), for a small absolute \(\delta>0\). The two norm-pair boxes bound the loss by \(O(Y^{2-\delta})\). Choose the sign of \(z\) so \(s=z-a\) has \(|s|\ge |a|\), and write \(s(z+a)=b_1^2-6w^2\). In \(\mathbb Q(\sqrt6)\), choose an ideal \(I\) dividing \((b_1+w\sqrt6)\) with \(S=\operatorname{N}I\) divisible by \(|s|\). At a split prime of exponent \(e\) in \(|s|\), allocate exponents totaling \(e\); at an inert prime take exponent \(\lceil e/2\rceil\), and at a ramified one take exponent \(e\). There are at most \(\tau(|s|)\) choices. The real quadratic field has class number one by Minkowski's bound \(\sqrt{24}/2\), since the ideal of norm 2 is principal, generated by \(2+\sqrt6\). Balance a generator \(\alpha\) by a fixed unit so its embeddings have size \(\asymp\sqrt S\).

Now \(b_1+w\sqrt6=\alpha(r+h_0\sqrt6)\) with \(|r|,|h_0|\ll N=Y/\sqrt S\). Norms \(S>Y^{1+\delta}\) contribute \(O_\varepsilon(Y^{2-\delta+\varepsilon})\) by the bound \(O(1+Y^2/S)\) per ideal. Otherwise \(N=Y^{1/2\pm\delta/2}\). Fix \(s,I,h_0\), let \(\alpha/\sqrt S=L+M\sqrt6\), \(\omega=L^2-6M^2=\pm1\), \(R=r/N\), \(W=h_0/N\), \(\sigma=s/Y\), and put
\[
 B=L R+6M W,\quad V=M R+L W,\quad
 A_0=\frac{\omega(R^2-6W^2)-\sigma^2}{2},\quad
 Z_0=A_0+\sigma^2,\quad D_0=A_0^2+\sigma^2B^2 .
\]
Then \(B=b_1/Y,\ V=w/Y,\ A_0=a\sigma/Y,\ Z_0=z\sigma/Y\), and \(D_0=p\sigma^2/Y^2\). The line variable is \(r\), with \(O(N)\) possible lines \(h_0\). The numerator phase is \(f(r)=K b_1^3 z^6/p=KY^7 \sigma^{-4} B^3 Z_0^6/D_0\). Allowed parity classes for \(r\) ensure integer coordinates, since \(z+a=\pm(S/s)(r^2-6h_0^2)\) has integer coefficients. Thus \(p,b_1,z\) have fixed residues modulo \(q\) on any allowed class modulo \(2q\) for odd \(q\).

The rational function \(B^3 Z_0^6/D_0\) is not a polynomial when \(\sigma\ne0\) and neither \(B\) nor \(V\) is identically zero. A root of \(D_0\) among roots of \(B\) must be a single double real root (sum of real squares and nonzero \(B\) slope); real roots of \(Z_0\) are not roots of \(D_0\). For an imaginary common \(Z_0\)-root \(R=i x\), one would have \(B=\pm i\sigma\), so \(MW=0\). If \(W\ne0\), then \(M=0,|L|=1,\omega=1\), and \(x^2=\sigma^2-6W^2<\sigma^2\), contradicting \(|B|=|\sigma|\). If \(W=0\), then \(\omega=1,|x|=|\sigma|,|L|=1\), forcing \(M=0\) and \(V\equiv0\), excluded on physical lines. Thus \(D_0\), which has degree four, does not divide the numerator.

After fifteen derivatives in \(R\), the numerator over \(D_0^{16}\) is a nonzero polynomial of bounded degree. Its coefficients depend polynomially on the compact parameter set, with the linear matrix of \(B,V\) uniformly invertible. The compact [semialgebraic Łojasiewicz bound](https://mate.dm.uba.ar/~psolerno/Solerno%2C%20Effective%20Lojasiewicz%20Inequalities%20in%20semialgebraic.pdf) gives its coefficient norm \(\gg Y^{-O(\delta)}\), using an admissible point with \(|\sigma|,|B|,|V|\gg Y^{-\delta}\). As in the [split-twelfth proof](factorial-dodecic-full-singleton-counts.md), interpolation removes \(O(1)\) intervals of total \(R\)-length \(O(Y^{-2\delta})\) where this polynomial is too small. On the remaining sector \(D_0\asymp\sigma^2\), the fifteenth derivative of \(f\) with respect to \(r\) lies between \(Y^{-1/2-O(\delta)}\) and \(Y^{-1/2+O(\delta)}\) in magnitude. The physical sector and dyadic derivative ranges split into only \(O(\log Y)\) intervals, by bounded degree.

## A square sieve with local masks

As \(U^2\le4p\), the integer \(k\) in the necessary condition is \(\lfloor f(r)\rfloor+j_0\) for a bounded menu of \(j_0\). One sign makes \(Z=\pm C(K b_1^3z^6-kp)\) an actual nonzero square, with \(|Z|\ll_C Y^2\) on the whole candidate line. Sieve with primes \(\ell\asymp Y^\theta\) for a small absolute \(\theta>0\), using the local weight
\[
                            1_{\ell\nmid p(r)}\, (Z\mid\ell).
\]
At an actual prime \(p\) the mask is 1; a nonzero square of this size loses only \(O(1)\) primes in the interval to divisibility. Squaring the sum of weights bounds the count by the usual diagonal \(O(NY^{-\theta}\log Y)\) per line and off-diagonal character averages. For \(q=\ell_1\ell_2\) the local weights vanish on bad input classes mod \(2q\). In each good input class the complete sum over \(k\bmod q\) of the character is zero, because its slope \(p\) is invertible.

For the quantitative floor discrepancy, use harmonics of \(f/q\) up to \(H=Y^\xi\) with \(2\theta\ll\xi\ll1\). Along an input progression the fifteenth derivative of the \(h\)-th phase has magnitude \(h q^{14}Y^{-1/2\pm O(\delta)}\). The [classical fifteenth derivative estimate, equation (1)](https://arxiv.org/pdf/1601.04493) gives a power saving at length \(\asymp N/q=Y^{1/2+O(\delta+\theta)}\): both terms \(L_1\Lambda^{1/(2^{15}-2)}\) and \(L_1^{1-2^{2-15}}\Lambda^{-1/(2^{15}-2)}\) save powers at the central scales \(L_1=Y^{1/2}\), \(\Lambda=Y^{-1/2}\). Choose \(\xi,\delta,\theta\) small enough, with \(\theta\) smallest, to keep the saving larger than \(2\theta\). Erdős–Turán for the interval describing a single floor class mod \(q\) gives an error \(O((N/q)Y^{-\rho})\) per input and output class with \(\rho>2\theta\), allowing the logarithmic subdivision. The \(O(q^2)\) pairs of classes cost \(O(NqY^{-\rho})\), still a power saving after mean cancellation. No primality filter was imposed in the analytic count: the local masks remove exactly the noninvertible residue classes.

Finally sum over all ideals and lines, using
\[
                         \sum_s\sum_I N^2\ll_\varepsilon Y^{2+\varepsilon}.
\]
The derivative sublevel and large-norm losses already save powers; so does the square sieve, proving the theorem. For the indicated tiny logarithmic offset window, the multiplier constants and the number of \(j_0\) values have size at most \(Y^{O(\eta)}\). Taking \(\eta\) after these analytic margins preserves the saving. These two twenty-fourths do not cover arbitrary ratios of \(n\) and \(p\).

## Normalizing the floor for wider logarithmic windows

There is no need to pay a menu of size \(O(C)\) when the coefficient \(C\) of the isolated square is the large short-product constant. Use input classes modulo \(2Cq\) and keep only \(\gcd(p,C)=1\), automatic for actual primes once \(C\ll Y^{1/2}\). In each class \(k_0\equiv Kb_1^3z^6p^{-1}\bmod C\) is fixed. Write
\[
             k=k_0+C\left(\left\lfloor (f-k_0)/C\right\rfloor+j_0\right).
\]
The new \(j_0\)-menu is bounded absolutely because \(U^2/p\le4\). The square variable is now, up to sign,
\[
             (K b_1^3z^6-k_0p)/C
                -\left(\left\lfloor (f-k_0)/C\right\rfloor+j_0\right)p .
\]
The first term is an integer with fixed residue mod \(q\) on the input class, and the same masked character cancellation works.

In detail, suppose \(d=\log_Y C\) is bounded away from \(1/2\), and \(a_1=\log_Y K\) is bounded. Put \(\rho_0=1/2-d>0\). For harmonic phases of \((f-k_0)/C\) on a progression modulo \(2Cq\), choose the derivative order \(k_1=\lceil(7+a_1-d)/\rho_0+1\rceil\). Before the tiny losses from \(q,\delta,h\), its exponent of \(Y\) is \(7+a_1-d-k_1\rho_0\in[-2\rho_0,-\rho_0]\), and the progression length has exponent \(\rho_0\). The two terms of the classical bound save a power throughout this interval. The orders \(k_1\) lie in a fixed finite set, so the same nonpolynomiality and compact sublevel proof works uniformly after shrinking the margins. Summing the input classes now introduces a factor \(C\) canceled by their shorter length \(N/(Cq)\). Thus the power saving persists. The same basic uniformity argument also covers bounded \(C\) with polynomially growing \(K\).

For \(5/24\) with \(t\ge0\), or \(19/24\) with \(t\le0\), the coefficient \(C\) is the large one, bounded by \(X^{12\eta+o(1)}\) if \(|t|\le\eta\log X/\log\log X\). Therefore every fixed \(\eta<1/48\) is allowed in these two directions. In the opposite directions \(C=X^{o(1)}\) and \(K\le X^{12\eta+o(1)}\), so any fixed finite \(\eta>0\) is allowed. Constants and the positive saving may depend on \(\eta\).

## A companion second-digit condition

In the exact gamma identity rotate the Gaussian generator to \(\beta_4=i\alpha_4\), with trace \(\pm2b_1\). The phase \(\epsilon=\pm i\) is thereby absorbed into an overall sign since its Gaussian exponent \(e_4=3\chi_4(j)\) is odd. Let \((T_3,T_4,T_{24})\) be the traces of the three unit generators after this rotation, let \(e_i\) be their exponents, and put \(h=24-j\) and \(W_p=((p-1)!+1)/p\). Then with the actual overall sign,
\[
 ((hm)!)^{12}\equiv
   \pm\prod_i T_i^{e_i}
       \left(1+p\left[\frac h2(H_{hm}-W_p)
                           -\sum_i e_i/T_i^2\right]\right)\pmod{p^2}.
\]
Indeed each generator is the unit root of \(X^2-T_iX+p\), hence \(T_i-p/T_i\bmod p^2\). The difference \(hm+1-j/24=hp/24\) shifts the Morita normalization. The ratio of Morita gamma at \(x+p\) and \(x\), for \(x=hm+1\), is the signed product of the unit entries in one block, congruent to \(1+p(H_{hm}-W_p)\bmod p^2\). This gives the same first-order coefficient after a shift by \(p\) times a \(p\)-adic scalar, and the twelfth power contributes \(h/2\). This identity supplies a necessary second-digit test; the counting result does not assume that its Wilson or harmonic term is generically nonzero.

## A depth-two gate at a small Wilson defect

Let \(n=hm+t\), \(h=5,19\), and put \(\Delta=W_p-H_n\bmod p\). For fixed \(c,t\), there are absolute \(\zeta,\kappa'>0\) such that the true square owners with least signed \(|\Delta|\le X^\zeta\) are \(O_{c,t}(X^{1-\kappa'})\) by a direct modulo-\(p^2\) near-integer test. In the exact critical case \(\Delta=0\) this also gives power saving in wider logarithmic offset windows. This is a test on actual true squares; it does not estimate the distribution of the remaining Wilson defects.

Let \(R_*\) be the exact short product of rational factors \(i-h/24\) for the shift \(t\), using its reciprocal product when \(t<0\). At unit arguments the Morita recurrence gives \(\Gamma_p(j/24+t)=\pm R_*\,\Gamma_p(j/24)\), with \(j=24-h\). Since \(n+1=j/24+t+hp/24\), the first-order block formula at the actual factorial row gives
\[
       \Gamma_p(j/24)^{12}\equiv(c/R_*)^{12}[1+(h/2)p\Delta]\pmod{p^2}
\]
at a true square contact. This is why the \(t\)-shift introduces no extra first digit at \(\Delta=0\).

Use \(B_1=2b_1\), \(C_1=2z\), and define
\[
 L_1=B_1^3 C_1^6-p(3B_1 C_1^6+6B_1^3 C_1^4).
\]
Expanding each norm-\(p\) unit root as its trace minus \(p\) divided by its trace, the exact rotated identity gives
\[
 C U^2\equiv 2Cp\ \pm K\big[L_1+\sigma(h/2)p\Delta B_1^3C_1^6\big]\pmod{p^2},
\]
where \(C,K\) are the tame constants and \(\sigma=1\) for \(h=5\), \(-1\) for \(h=19\) (the latter uses the reciprocal of the gamma target). For an integer representative \(d_1\) of \(\Delta\), this forces
\[
        \left\|K(2L_1+\sigma h p d_1 B_1^3C_1^6)/p^2\right\|\ll C/p ,
\]
because \(U^2\le4p\). Thus the Eisenstein coordinate can now be omitted from the analytic test without a square sieve.

In the preceding real quadratic lattice, for \(d_1=0\), the raw phase \(L_1/p^2\) is
\[
 2^7Y^5\sigma_0^{-4}
 \frac{4\sigma_0^2 B^3 Z_0^6+D_0(-3B Z_0^6-6\sigma_0^2 B^3 Z_0^4)}{D_0^2},
\]
where \(\sigma_0=s/Y\) denotes the lattice parameter (distinct from the sign \(\sigma\)). It is nonpolynomial, since polynomiality would imply \(D_0\mid B^3Z_0^6\), excluded above. The same compact coefficient bound, trimming and dyadic subdivision apply to its **eleventh** derivative, with central size \(Y^{-1/2}\) on the lines. Erdős–Turán for the actual interval of length \(O(C/p)\) gives a power saving after summing over lines and ideals.

For \(d_1\ne0\) in a sufficiently small power-size menu, normalize by \(|d_1|Y^7\sigma_0^{-4}\). The dominant rational function is a fixed nonzero multiple of \(B^3Z_0^6/D_0\); the remaining numerator coefficients are a perturbation of relative size \(O(Y^{-2}/|d_1|)\), over denominator \(D_0^2\). The compact lower bound for the dominant fifteenth-derivative numerator survives this perturbation. Thus the fifteenth-derivative estimate and discrepancy yield a uniform power saving per \(d_1\), and the union of the small power-size menu still saves a power.

For the exact \(d_1=0\) test, the only interval-length requirement is that \(C/p\) be power-small. Hence in the \(C\)-large directions the same argument allows every fixed \(\eta<1/12\) with \(|t|\le\eta\log X/\log\log X\), rather than \(1/48\) for the previous all-defects tame test. Polynomial growth of \(K\) is absorbed by an adaptive bounded derivative order. A compatible actual reflected pair for shifts in \(\{1,-1\}\) is included in \(d_1=0\), by Wilson reflection modulo \(p^2\); the [general defect-spacing result](factorial-wilson-defect-resultant-spacing.md) controls such pairs without a rational-anchor assumption, but in a different counting regime.
