# Pointwise exclusions in Gaussian shells at factorial halves and quarters

*AI-assisted proof note. A shell prime does not divide the indicated factorial translates, and hence cannot be their squared prime divisor. This does not exclude other primes at those rows. For comparison, the [earlier quarter analysis](factorial-jacobi-anchor-square-gates.md) uses the same classical congruence for unselected primes, while the [earlier midpoint budget](factorial-two-corridor-critical-envelopes.md) counts contacts across primes.*

Write \(\mathcal L(p)=\log p/\log\log p\). Fix \(0.119<\rho<1/2\) and \(0<\rho_0<\rho\), and restrict to \(p=a^2+b^2\equiv1\bmod4\), \(a,b>0\), with the smaller coordinate in \([p^{\rho_0},Kp^\rho]\), where \(K\) is a suitable fixed constant. In every sufficiently large dyad there are \(\gg X^{1/2+\rho}/\log X\) such primes. Write \(b_{\mathrm{even}}\) for the even coordinate. Deleting primes for which \(b_{\mathrm{even}}/2\) is a square preserves this lower bound.

For every remaining prime \(p\) sufficiently large, simultaneously for all integers \(0<|c|\le p^\eta\), \(0\le\eta<\rho_0\):

- At \(m=(p-1)/2\), there is no contact \(p\mid(m+h)!+c\) for \(0\le h\le\theta_+\mathcal L(p)\) if \(\theta_+<1-\rho\). There is none at \(m-h\) for \(0\le h\le\theta_-\mathcal L(p)\) if \(\theta_-+\eta<1-\rho\).
- At \(k=(p-1)/4\), and simultaneously at its reflected rows \(p-1-(k+h)\), there is no contact for \(0\le h\le\phi_+\mathcal L(p)\) if \(\phi_++\eta<1/4\) and \(\rho+\eta<1/2\). At \(k-h\) and its reflections, there is none for \(0\le h\le\phi_-\mathcal L(p)\) if \(\phi_-+\eta<1/2-\rho\).

Thus for fixed shifts the midpoint coefficient approaches \(0.881\). In the shell where the **even** coordinate is small, the quarter widths can instead be taken at \(\phi_++\eta<1/2\), \(\rho+2\eta<1\), and \(\phi_-+\eta<(1-\rho)/2\). For that shell one can use the dyadic prime count with \(\rho>0.1631\) from Coleman, so the backward quarter coefficient for fixed shifts approaches \(0.41845\) by that input alone. Harman–Lewis also state in their introduction that their method improves Coleman’s Theorem 2 to aperture exponent \(0.381\) for the general ideal-class setting, which would give the even-coordinate variant for \(\rho>0.119\) and backward coefficient approaching \(0.4405\). Reflection reverses which side of the upper quarter receives each width.

## Population of shell primes

[Harman–Lewis, Theorem 2 and §2](https://doi.org/10.1112/S0025579300014388) give a lower count \(\gg X\gamma/\log X\) for Gaussian primes in sectors of aperture \(\gamma\ge X^{-0.381}\). Their proof restricts the squared norm to a dyad; see the radial range in the definition of the sieved set in [the full article](https://www.academia.edu/63544589/Gaussian_primes_in_narrow_sectors). Choose a near-axis aperture comparable to \(X^{\rho-1/2}\). Rational prime norms are obtained with bounded multiplicity; inert degree-two primes do not enter an open angular subinterval off the axis. The smaller coordinate is then \(O(X^\rho)\). Deleting smaller coordinate \(< (2X)^{\rho_0}\) costs \(O(X^{1/2+\rho_0})\) lattice points. If the even coordinate is the small one, the exception \(b_{\mathrm{even}}/2\) square costs \(O(X^{1/2+\rho/2})\); if it is the larger coordinate it costs \(O(X^{\rho+1/4})\). Both are lower powers than the shell count. For the shell with specifically the even coordinate small, apply [Coleman, Corollary 4 and its dyadic proof](https://matwbn.icm.edu.pl/ksiazki/aa/aa65/aa6515.pdf#page=13) to \(a^2+16z^2\), giving the small coordinate \(4z\) and the same lower bound for \(\rho>0.1631\).

## Midpoint

Use either coordinate as \(b\), specifically the smaller one. Wilson gives \((m!)^2\equiv-1\bmod p\). For \(h\ge1\) put \(D_h=(2h-1)!!\). The ratio to the center factorial is \(D_h/2^h\) at \(m+h\), and \((-2)^h/D_h\) at \(m-h\). Consequently a contact requires \(p\mid U^2+V^2\), where
\[
 (U,V)=(D_h,\,2^hc)\ \text{at }m+h,
 \qquad (U,V)=(cD_h,\,2^h)\ \text{at }m-h.
\]
Since \(a/b\) is a square root of \(-1\bmod p\), we have \(p\mid bU+aV\) or \(p\mid bU-aV\). In the claimed ranges \(\log D_h=h\log h+O(h)\), so \(b|U|=o(p)\) and \(a|V|=o(p)\). Therefore \(b|U|=a|V|\) as positive integers. Coprimality implies \(b\mid V\), impossible since \(|V|\le p^{\eta+o(1)}<b\) on the upper side and \(2^h=p^{o(1)}<b\) below. At \(h=0\) the necessary marker \(c^2+1\) lies strictly between zero and \(p\).

Outside the shell, whenever the same integer-size inequalities hold, the equality forces \((a,b)=(|U|,|V|)/\gcd(U,V)\). Thus the only possible prime is \((U^2+V^2)/\gcd(U,V)^2\). In particular for \(|c|=1\) it is \(D_h^2+4^h\); if this is prime and the rows are physical, the same ratios show each reflected row hits one of the two signs modulo \(p\). They cannot both lift to squares, even allowing different signs. Indeed the exact ratio of the two factorials is
\[
 \frac{(m+h)!}{(m-h)!}
 =4^{-h}\prod_{j=1}^h (p^2-(2j-1)^2)
 \equiv(-1)^{h+1}+(-1)^h p/4^h\pmod{p^2}.
\]
If both were square contacts to signs, their ratio would be one of \(\pm1\bmod p^2\), which this is not at odd \(p\). More precisely, write \(S_h=\sum_{j=1}^h(2j-1)^{-1}\), \(H_m=\sum_{j=1}^m1/j\), and \(W_p=((p-1)!+1)/p\). Conditional on the tame sign, the upper offset is a square contact exactly when \(W_p-H_m=2S_h-4^{-h}\bmod p\), and the lower one exactly when \(W_p-H_m=2S_h+4^{-h}\bmod p\). This follows by squaring the offset products to first order and using \((m!)^2=-1+p(W_p-H_m)\bmod p^2\); the square test selects the one tame sign because \(p\) is odd.

## Quarters and their reflections

Now \(a\) denotes the odd coordinate, \(b=b_{\mathrm{even}}\), and \(F=k!\). The classical Gauss binomial congruence and Wilson give \(4a^2F^4\equiv-1\bmod p\); see [Cosgrave–Dilcher, Theorem 1](https://johnbcosgrave.com/media/files/gauss-jacobi-mod-p3-aa-accepted.pdf). For \(h\ge0\), the offset ratios to \(F\) are respectively
\[
 4^{-h}\prod_{j=1}^h(4j-1),\qquad
 (-4)^h/\prod_{j=0}^{h-1}(4j+1).
\]
Use the target \(-c\bmod p\) at a lower row; a reflected contact prescribes one of \(\pm 1/c\) at the lower row by Wilson reflection. If dividing by the offset ratio gives \(F\equiv R/S\), use \(a^2=-b^2\bmod p\) and factor the congruence to obtain
\[
 2bR^2\equiv\pm S^2,\qquad
 2a^2R^2\equiv\pm bS^2\pmod p.
 \tag{1}
\]
The second follows by multiplying the first by \(b\) and replacing \(b^2\) by \(-a^2\). The rational target need not be reduced; \(p\) divides neither its numerator nor its denominator in the stated ranges.

With \(h\le\phi\mathcal L(p)\), on the forward side we have \((|R|,|S|)\le(p^{\eta+o(1)},p^{\phi+\eta+o(1)})\) for either type of target. On the backward side we have \((|R|,|S|)\le(p^{\phi+\eta+o(1)},p^{\eta+o(1)})\). If the odd coordinate \(a\) is small, use the second identity in (1): its two sides are \(o(p)\) under the stated \(\phi_\pm\) bounds, so \(2a^2R^2=bS^2\) over the integers. This would make \(b/2=(aR/S)^2\) an integer square. If the even coordinate is small, use the first identity: its sides are \(o(p)\) under the stronger even-coordinate bounds, so \(2bR^2=S^2\), again making \(b/2\) an integer square. The deleted family was exactly this exception.

## Rare-phase supplements at the midpoint

The statements below require a hypothesis about the **actual** midpoint phase. No abundance of primes with the required phase is asserted.

### Gaussian primes with a rational phase approximation

Keep the midpoint shell above, with \(b\) the smaller coordinate and no need to delete the parity-square family. Put \(T=(a^2-b^2)/(2ab)\) in \(\mathbb Z_p\); then \(T^2=-1\bmod p^2\). Choose \(\varepsilon_p=\pm1\) with \(m!\equiv\varepsilon_p T\bmod p\), and define an integer residue \(\lambda\bmod p\) by
\[
 m!/(\varepsilon_p T)\equiv1+p\lambda\bmod p^2.
\]
Fix \(0\le\alpha<\rho_0\) with \(\alpha+\rho<1/2\), \(\eta>1/2+\rho+\alpha\), and \(0<\delta<1-\rho-\alpha\). Suppose that for some rational \(A/B\) in lowest terms,
\[
 \left\|\frac{[\lambda]_p}{p}-\frac AB\right\|\le p^{-\eta},
 \qquad 1\le B\le \exp\!\big((1-\rho-\alpha-\delta)(\log 2)\mathcal L(p)\big).
 \tag{2}
\]
Then all \(0<|c|\le p^\alpha\) are free of squared contacts at the displayed prime in windows
\[
 0\le h\le \theta_+\mathcal L(p)\text{ at }m+h,\qquad
 0\le h\le \theta_-\mathcal L(p)\text{ at }m-h,
 \quad
 \theta_+<1,\quad \theta_-+\alpha+\rho<3/2.
\]

Indeed, absorb an integral wrap into \(A/B\), and write \(\lambda_0=(B[\lambda]_p-Ap)/B\). It is congruent to \(\lambda\bmod p\) and \(|\lambda_0|\le p^{1-\eta}\). The first-order offset ratios give the necessary signed congruences
\[
\begin{aligned}
 \varepsilon_p(a^2-b^2)D_h
 &\equiv -2ab\,c\,2^h(1-p(\lambda_0+S_h)) &&\text{at }m+h,\\
 -2ab\,c\,D_h
 &\equiv \varepsilon_p(-2)^h[(a^2-b^2)-2pb^2(\lambda_0+S_h)] &&\text{at }m-h
 \pmod{p^2}.
\end{aligned}
\]
Here (S_h=sum_{j=1}^h(2j-1)^{-1}) as above. In the second line the correction uses \(a^2-b^2=p-2b^2\) to remove the multiple \(p^2(\lambda_0+S_h)\). Multiply by \(B\) times the least common multiple of the odd integers through \(2h-1\), an integer of size \(p^{o(1)}\) since \(h=O(\mathcal L(p))\). The bounds on \(\theta_\pm,\eta,\alpha,\rho\) make both sides \(o(p^2)\), hence literal equality. The tame shell theorem already excludes \(h=0\) and every \(h<(1-\rho-\alpha-o(1))\mathcal L(p)\). Any surviving \(h\) thus exceeds \(v_2(B)\), so the upper equality is impossible by parity: \(a^2-b^2\) and \(D_h\) are odd.

For the lower equality the prime number theorem supplies a prime \(q\in[h,2h-1]\) not dividing \(B\), because the product of the primes in that interval is \(\exp(h+o(h))>B\). The odd prime \(q\) occurs in exactly one of the denominators of \(S_h\), so \(v_q(\lambda_0+S_h)=-1\). If \(q\nmid b\), the right side is not \(q\)-integral whereas the left is. If \(q\mid b\), the right side is a \(q\)-unit (its first term is a unit, the correction has valuation \(2v_q(b)-1\ge1\)), whereas the left is divisible by \(q\). Either way the equality is impossible.

### Primes \(p\equiv3\bmod4\): isolation after one exceptional contact

For \(p\equiv3\bmod4\) choose \(\varepsilon_p=\pm1\) with \(m!\equiv \varepsilon_p\bmod p\). If for some fixed \(e\ge2\) there is the exceptional contact
\[
                    p^e\mid (m-1)!+2\varepsilon_p,
 \tag{3}
\]
then, for any fixed \(0\le\alpha<1\) and margin \(\gamma>0\), it is the **only** depth-\(e\) contact at this prime among \(m\pm h\), \(0\le h\le(e-\alpha-\gamma)\mathcal L(p)\), for nonzero integer shifts \(|c|\le p^\alpha\). The same proof is uniform when \(e=o(\sqrt{\log\log p})\). Here “only” refers to the physical lower row and its prescribed shift, not to another prime.

In fact (3) implies \(m!\equiv\varepsilon_p(1-p)\bmod p^e\). For \(h\ge1\), put \(a_j=2j-1\). Apply the exact ratio formulas, expand at \(p=0\), and use the cancellation of the \(a_1=1\) factor at the lower row. The signed conditions become
\[
\begin{aligned}
 -c D_h &\equiv \varepsilon_p(-2)^h
       [\prod_{j=2}^{h}(1-t/a_j)^{-1}]_{<e,\ t=p}
       &&\text{at }m-h,\\
 \varepsilon_p D_h &\equiv -c2^h
       [(1-t^2)^{-1}\prod_{j=2}^{h}(1+t/a_j)^{-1}]_{<e,\ t=p}
       &&\text{at }m+h
 \pmod {p^e}.
\end{aligned}
\]
The brackets are truncated Taylor polynomials of degree at most \(e-1\). Clear the denominators by \(\operatorname{lcm}(1,3,\ldots,2h-1)^{e-1}\), an odd factor of log height \(O(eh)\), and use Stirling for \(D_h\) and the elementary coefficient bound \((h+1)^{O(e)}\). Every cleared magnitude is \(o(p^e)\) in the stated range: the factorial term saves the fixed margin \(\gamma\), and the correction term has degree \(e-1\) and \(|c|\le p^\alpha\) with \(\alpha<1\). For moving \(e=o(\sqrt{\log\log p})\), the log denominator cost is still \(o(\log p)\) and \(\log(2h)\le\log\log p+O(1)\) with the sharper bound \(\log(2h)\le\log\log p\) eventually. The congruences therefore lift to literal integer equalities.

The upper equality is impossible by parity after the odd clearing. For \(h\ge2\), choose an odd prime \(q\in[h,2h-1]\) by Bertrand's postulate (take \(q=3\) when \(h=2\)). Only one denominator \(a_j\) is a multiple of \(q\). In the lower bracket the term \((p/q)^{e-1}\) has strictly smaller \(q\)-valuation than every other term, so the right side is not \(q\)-integral before clearing, whereas the left is integral. At \(h=1\) the empty product gives exactly \(c=2\varepsilon_p\). At \(h=0\) exact equality would require \(c=\varepsilon_p(p-1)\), outside the palette. This proves isolation.

There is also an exact affine companion. If
\[
 L=(m-1)!+2\varepsilon_p,\qquad
 U=2(m+1)!-\varepsilon_p,
\]
then
\[
 U=\frac{p^2-1}{2}L-\varepsilon_p p^2 .
\]
Thus the two square conditions are equivalent, and both cannot lift to depth three. For every larger \(h\), normalized affine companions \(D_h(m-h)!-\varepsilon_p(-2)^h\) and \(2^h(m+h)!-\varepsilon_pD_h\) have matching odd logarithmic terms and opposite even terms. In detail, if \(Z=m!/\varepsilon_p\), their logarithmic phases are \(\sum_{j\le h}\log(1-p/a_j)\) and \(-\sum_{j\le h}\log(1+p/a_j)\), respectively, with \(a_j=2j-1\). Their difference starts with \(-p^2\sum a_j^{-2}\bmod p^4\). Hence they meet the same square gate, and, whenever \(\sum a_j^{-2}\not\equiv0\bmod p\), at least one has exact depth two if they meet that gate. For \(p\in[X,2X]\) the number of primes exceptional to the latter condition for some \(1\le h\le H=o(\sqrt X)\) is \(O(H^2/\log X)\) by the fixed-h rational numerator: its log height is \(O(h)\) after clearing the square of the odd least common multiple. None of these identities provides an infinite supply of primes satisfying (3).

### A rational-tube form without the exceptional hypothesis

At \(p\equiv3\bmod4\), define \(\lambda\) by \(m!/\varepsilon_p=1+p\lambda\bmod p^2\). Fix \(0\le\alpha<1\), \(\eta>\alpha\), and \(0<\delta<1-\alpha\). If \([\lambda]_p/p\) is within \(p^{-\eta}\) on the circle of a reduced \(A/B\) with \(B\le\exp((1-\alpha-\delta)(\log 2)\mathcal L(p))\), the only possible squares with \(0<|c|\le p^\alpha\) and \(h\le(2-\alpha-\gamma)\mathcal L(p)\) are the center with \(\lambda=0\bmod p,\ c=-\varepsilon_p\), and the lower \(h=1\) with \(\lambda=-1\bmod p,\ c=2\varepsilon_p\). A nonzero rational center on the circle excludes even those two, by its distance at least \(1/B\) from zero.

For the proof take \(\lambda_0=(B[\lambda]_p-Ap)/B\) after absorbing an integral wrap. The necessary signed congruences are
\[
 -cD_h\equiv\varepsilon_p(-2)^h[1+p(\lambda_0+S_h)]
 \quad\text{at }m-h,\qquad
 \varepsilon_pD_h\equiv-c2^h[1-p(\lambda_0+S_h)]
 \quad\text{at }m+h.
\]
Clear \(B\) and the odd least common multiple. These are exact equalities by the height estimates, using \(p^{2+\alpha-\eta+o(1)}=o(p^2)\) for the phase correction. Apart from the center and the zero lower marker at \(h=1,\ |c|=2\), the signed tame markers already force \(h\ge(1-\alpha-o(1))\mathcal L(p)\). Then \(h>v_2(B)\), so the upper equality fails by parity. The lower equality fails at an odd prime \(q\in[h,2h-1]\) not dividing \(B\) as before: the product of those primes exceeds \(B\) and \(S_h\) has a \(q\)-pole. The center and the zero marker can be checked directly in the displayed midpoint phase formula.


For a **fixed** nonzero integer shift \(c\), the admissible denominator bound in this last tube test can be enlarged to
\[
                 B\le \exp((2+\log 2-\delta)\mathcal L(p)).
 \tag{4}
\]
Indeed in a noncanonical contact \(h\to\infty\), the odd part of \(c\) divides \(D_h\). In either signed literal equality, \(\lambda_0+S_h\) therefore has no odd prime in its denominator: the apparent factor \(p\) obtained by solving for this sum cancels since the original left side is \(p\)-integral. Its exact \(2\)-adic denominator exponent is \(h-v_2(c)\) below or \(h+v_2(c)\) above. Since \(\lambda_0\) is reduced with denominator \(B\) (because \(\gcd(A,B)=1\) and \(p\nmid B\)), it follows that
\[
                B=2^{h\mp v_2(c)}d_h,\qquad
                d_h=\operatorname{denom}(S_h)
\]
with minus for the lower row. The required phase denominator thus has log \((2+\log 2+o(1))h\), as \(\log d_h\sim2h\). To see the latter, for primes \(q>(2h)^{2/3}\) up to \(2h-1\) the harmonic denominator loses \(q\) only if \(q\) divides the numerator of an odd harmonic sum of length at most \((2h)^{1/3}\). Indeed multiply \(S_h\) by \(q\) and keep just the odd multiples of \(q\). The log mass of all such lost primes is \(O(h^{2/3})\) by bounding the log numerator of each shorter sum by \(O(j)\) at length \(j\). The prime number theorem supplies total large-prime log mass \((2+o(1))h\), while the odd least common multiple gives the matching upper bound. The fixed-shift tame marker forces \(h\ge(1-o(1))\mathcal L(p)\), so (4) precludes a noncanonical contact.

A related elementary endpoint observation uses the ordinary harmonic denominator. Let \(s=p-1-n\) and suppose \(p^2\mid n!+c\) with fixed nonzero \(c\) and nonzero reflected marker \(B_s=c(-1)^s s!-1\). Write \(K=B_s/p\) and \(H_s=N_s/D_s\) in lowest terms. Wilson reflection gives \(W_p\equiv H_s-K\bmod p\), hence
\[
       \frac{[W_p]_p}{p}=\frac z{D_s}+
             \frac{N_s-D_sK}{D_s p}\pmod 1,
       \qquad pz\equiv-N_s\pmod{D_s}.
\]
Here \(z/D_s\) is reduced. The same large-prime argument with ordinary rather than odd harmonic sums gives \(\log D_s\sim s\). Nonzero tame markers require \(s\ge(1-o(1))\mathcal L(p)\); for \(s\le(2-\epsilon)\mathcal L(p)\) the error is at most \(p^{-\epsilon+o(1)}/D_s\). Consequently the genuine normalized Wilson phase cannot be within \(p^{-\eta}\), for fixed \(\eta>0\), of a rational of denominator \(b\le \exp((1-\delta)\mathcal L(p))\): \(b<D_s\) eventually and distinct reduced fractions are separated by \(1/(bD_s)\). This is a pointwise phase restriction, not a claim about the distribution of Wilson quotients or a stronger prime count than the nonzero marker itself.

## Finite checks

The non-shell candidate family is nonempty beyond the smallest cases. At \(h=10\), \(D_h=654729075\), and \(D_h^2+4^h=428670161651404201\) is prime. A short Pocklington certificate uses witness 2 at all three levels:
\[
\begin{aligned}
 428670161651404201-1 &= 6600\cdot64950024492637,\\
 64950024492637-1 &= 12\cdot5412502041053,\\
 5412502041053-1 &= 4\cdot109\cdot5659\cdot2193673 .
\end{aligned}
\]
The final three factors are prime by trial division. At each level the displayed prime factors (excluding the small prefactor) have product \(F>\sqrt p\); direct modular exponentiation gives \(2^{p-1}\equiv1\bmod p\) and \(\gcd(2^{(p-1)/q}-1,p)=1\) for each factor \(q\mid F\). Consequently one of the two physical offsets is a tame contact to \(c=+1\) (the signs are opposite at this even \(h\)), though this does not certify a square.

For the exceptional signed midpoint condition at \(p=71\), the lower value \(34!+2\) and the upper affine companion \(2\cdot36!-1\) are both divisible by \(71^2\). Dividing by \(71^2\) gives respective residues \(38\) and \(51\bmod71\); both have exact depth two.
