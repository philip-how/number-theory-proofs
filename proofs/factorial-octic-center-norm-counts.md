# Prime-divisor exclusions at the octic factorial centers

*AI-assisted proof note. These are restrictions on a specified actual prime divisor of a shifted factorial, not a squarefreeness theorem. The earlier [octic lift note](factorial-cubic-quartic-octic-singleton-lifts.md) already recorded the basic congruence (including its second digit) and exclusions in narrower bands.*

Write \(\mathcal L(X)=\log X/\log\log X\). For \(p=8k+1\) prime, take
\[
p=a^2+b^2=x^2+2y^2,\qquad a,x\ \text{odd},\quad b,y>0.
\]
Then \(4\mid b\) and \(2\mid y\). The statements below count primes in \(X<p\le2X\); bounds with an exponent plus \(o(1)\) are for fixed parameters. The offset widths may use \(\mathcal L(p)\) instead of \(\mathcal L(X)\) when their constants are strict.

**Fixed shifts.** For any fixed finite set of nonzero integer shifts, a relative-density-one set of primes \(p\equiv1\bmod8\) has no contact \(p\mid (3k+h)!+c\) when
\[
-\theta_-\mathcal L(p)\le h\le\theta_+\mathcal L(p),
\qquad \theta_-<1/8,\quad\theta_+<1/4.
\]
The same holds simultaneously at \(5k-h\) for the same shifts. In every sufficiently large dyad there are also the following families. Put \(\kappa=0.1631\) and take \(\kappa<\rho<1/2\), with implied constants in each coordinate restriction chosen sufficiently large.
- In the Gaussian sector \(b\ll X^\rho\), at least \(\gg X^{1/2+\rho}/\log X\) primes satisfy the paired exclusions for \(\theta_-<1/8\) and \(\theta_+<(3/2-\rho)/4\).
- In either sector \(x\ll X^\rho\) or \(y\ll X^\rho\), at least \(\gg X^{1/2+\rho}/\log X\) primes satisfy them for \(\theta_-<(3/2-2\rho)/4\) and \(\theta_+<1/4\).

Thus the improved forward constant in the Gaussian sector can approach \(0.334225\), and the improved backward constant in either other sector can approach \(0.29345\). These improvements are on different prime cohorts.

**Moving shifts at the exact upper center.** A relative-density-one set of primes \(p=8k+1\) satisfies \(p\nmid (5k)!+c\) simultaneously for every integer \(0<|c|\le p^\eta\) if \(\eta<1/5\). In the Gaussian sector above the same conclusion holds on \(\gg X^{1/2+\rho}/\log X\) primes when \(\eta<(3/2-\rho)/5\) (constants approaching \(0.26738\)). More generally the Gaussian count allows every \(0<|c|\le p^\eta\) throughout \(5k-\theta_+\mathcal L(p)\le n\le5k\) if \(5\eta+4\theta_+<3/2-\rho\) and \(\eta<1/2\).

**Sharper exact-center count.** For a fixed rational target \(R/S\) of absolute numerator 1, the congruence \((3k)!\equiv R/S\bmod p\) occurs at only \(O_S(X^{1/4+o(1)})\) primes. In particular this covers shifts \(\pm1\) at \(3k\) and every fixed nonzero integer shift at \(5k\), by reflection.

**Pointwise narrow-sector exclusions.** If \(\kappa<\rho<1/4\), then at every sufficiently large split prime with \(b\ll p^\rho\) the exact upper center has no contact for any \(0<|c|\le p^\eta\) with \(4\eta+\rho<1/2\). It also excludes \(c=\pm1\) at the exact lower center. More generally, any prescribed finite shift and offset menus at both centers have complete tame exclusion on a fixed Gaussian ray sector \(b=Dz\ll p^\rho\), with a suitable fixed \(4\mid D\).

## Classical reductions

All factorial congruences in this section are modulo \(p\). Set \(A=k!\), \(B=(2k)!\), \(C=(3k)!\), and \(D=(4k)!\). Splitting the even factors of \((2k)!\), and replacing odd factors \(2j-1\) by \(-2(4k+1-j)\), gives \(BC=(-4)^kAD\). The Gauss binomial congruence gives \(B^4=-1/(4a^2)\), using \(D^2=-1\); see [Cosgrave–Dilcher, Theorem 1](https://johnbcosgrave.com/media/files/gauss-jacobi-mod-p3-aa-accepted.pdf). The octic binomial congruence gives \(D/(AC)=\pm2x\); see [Hudson–Williams, Theorem 11.2](https://doi.org/10.1090/S0002-9947-1984-0722761-X). Taking the fourth power of \(B=(-4)^k(\pm2x)A^2\) and then using \(D^8=1\) yields
\[
 A^8=-\frac1{64a^2x^4},\qquad C^8=-\frac{a^2}{4x^4}=\frac{b^2}{4x^4}\pmod p.
\]
If \(C\equiv R/S\) with nonzero integers \(R,S\) prime to \(p\), factor the resulting difference of squares. For a sign \(\epsilon=\pm1\),
\[
 \epsilon S^4 b + 2R^4x^2 = v p,\qquad v\in\mathbb Z.
 \tag{1}
\]
Since \(x^2=p-2y^2\), this also gives
\[
 \epsilon' S^4 b+4R^4 y^2=v' p
 \tag{2}
\]
for another sign and integer. We use either form of the marker.

For a lower-row offset \(h\ge0\), the multiplicative ratio of the row factorial to \(C\) is \(8^{-h}\prod_{j=1}^h(8j-3)\). For \(h=-u<0\), it is \((-8)^u/\prod_{j=0}^{u-1}(8j+3)\). A fixed translate therefore has \((|R|,|S|)\le (X^{o(1)},X^{\theta_++o(1)})\) for positive offsets and \((X^{\theta_-+o(1)},X^{o(1)})\) for negative offsets. All factors are prime to \(p\) in the ranges used. Wilson reflection gives
\[
 (3k+h)!(5k-h)!\equiv (-1)^{p-(3k+h)}\pmod p.
\]
Consequently a fixed translate at \(5k-h\) leads to one of a fixed finite menu of signed reciprocal targets at \(3k+h\); it does not change the exponents. For a varying upper-center shift \(0<|c|\le (2X)^\eta\), the exact center has \(|R|=1,\ |S|=|c|\), and at \(h\ge0\) one can use \((|R|,|S|)\le(X^{o(1)}, X^{\eta+\theta_++o(1)})\).

## Uniform counting of the marker

For a fixed target \(R/S\) of polynomial height in \(X\), put \(E=\epsilon' S^4,\ F=4R^4\) in (2). Fix \(y\) and \(v'\ne0\). Then
\[
 (2v'b-E)^2+(2v'a)^2=E^2+4v'F y^2.
\]
The right side has polynomial height and is positive on any solution since \(a\ne0\). The sum-of-two-squares divisor bound gives \(X^{o(1)}\) pairs per \(y,v'\), hence at most that many primes. When \(v'=0\), \(y\) fixes \(b\), and \((a-x)(a+x)=2y^2-b^2\ne0\), again with a divisor bound. It follows that over \(y\ll X^\rho\) the number of contacts per target is at most
\[
 X^{\rho+o(1)}
 \left(1+|S|^4 X^{-1/2}+|R|^4 X^{2\rho-1}\right).
 \tag{3}
\]
This is also valid for \(x\ll X^\rho\) by using (1): when \(v\ne0\) use the same Gaussian norm count at fixed \(x,v\); when \(v=0\) the fixed \(x\) determines \(b\), and \(a^2-2y^2=x^2-b^2\ne0\) because \(x\) is odd and \(b\) is even. The fixed-norm bound below applies.

In the Gaussian sector fix \(b\) and \(v'\) instead. If \(v'\notin\{0,F/2\}\), (2) gives
\[
 (v'x)^2+v'(2v'-F)y^2=v'Eb.
\]
For \(v'\ne0\) this is a nonzero norm of polynomial height, in a possibly varying quadratic field. More explicitly, write \(v'(2v'-F)=d u^2\) with signed squarefree \(d\); use the algebraic integer \(v'x+u y\sqrt{-d}\). A nonzero norm \(N\) gives at most \(\tau(|N|)^2\) possible principal ideals since each divides \((N)\), including in the presence of ramification. In an imaginary field each has at most six generators. In a real field the two embeddings have polynomial upper bounds in absolute value; their product has absolute value \(|N|\ge1\), giving inverse polynomial lower bounds. The logarithms of the absolute values of units are separated by at least \(\log((1+\sqrt5)/2)\), so each ideal contributes \(O(\log X)\) possible generators. If \(-d=1\), direct rational factorization gives the divisor bound. If \(2v'=F\), then \(x\) is fixed by \(v'x^2=Eb\); use the nonzero norm \(a^2-2y^2=x^2-b^2\). If \(v'=0\), \(y\) is fixed up to sign and use the difference-of-squares bound as before. Thus over \(b\ll X^\rho\) the contact count per target is at most
\[
 X^{\rho+o(1)}
 \left(1+|S|^4 X^{\rho-1}+|R|^4\right).
 \tag{4}
\]
The \(o(1)\) terms are uniform at fixed polynomial height, because the divisor and unit bounds are uniform.

For the fixed-shift corollaries sum over \(O(\mathcal L(X))\) offsets and finitely many targets. Formula (3) with \(\rho=1/2\) gives the full progression directly by the prime number theorem; the positive and negative offset costs are respectively \(X^{\max(0,4\theta_+-1/2)}\) and \(X^{4\theta_-}\) up to subpowers. For smaller \(\rho\), the corresponding costs are \(X^{\max(0,4\theta_+-1/2)}\) and \(X^{\max(0,4\theta_-+2\rho-1)}\). In (4) they are \(X^{\max(0,4\theta_++\rho-1)}\) and \(X^{4\theta_-}\). Each stated strict width makes the relevant costs less than \(X^{1/2}\) by a fixed power.

For the varying upper-center shift use (3) with \(\rho=1/2\) to get a total \(O(X^{1/2+\eta+o(1)}+X^{5\eta+o(1)})\). In (4) the total with offsets is at most \(X^{\rho+\eta+\max(0,4(\eta+\theta_+)+\rho-1)+o(1)}\). The stated hypotheses again make this smaller than \(X^{1/2+\rho}\) by a fixed power.

For the sector lower bounds, use [Coleman, *The Rosser–Iwaniec sieve in number fields, with an application*, Corollary 4 and its dyadic proof](https://matwbn.icm.edu.pl/ksiazki/aa/aa65/aa6515.pdf#page=13), with sector exponent \(1/2-\rho<0.3369\). Use the primitive forms \(a^2+16z^2,\ x^2+8z^2,\ 8z^2+x^2\) respectively, with the final coordinate restricted. These yield \(b=4z\) small, \(y=2z\) small, or \(x\) small, respectively. All odd primes represented by the three forms are 1 modulo 8. The proof of the corollary first works in the dyad \((X,2X)\) and then combines dyads; the count needed here is the dyadic lower bound. Subtracting the contact bounds proves the simultaneous exclusions for the specified prime in each pair of corridors.

## Exact-center sharpening

If \(|R|=1\) and \(S\) is fixed, in (2) we have \(4\mid v'\) because \(4\mid b\) and \(p\) is odd. But \(|v'|\le2+O_S(X^{-1/2})\) because \(2y^2\le p\). Thus \(v'=0\) for all sufficiently large \(p\), so \(S^4 b=4y^2\). Since \(b\ll\sqrt X\), this leaves \(O_S(X^{1/4})\) potential values of \(y\). For each \(y\), fix \(b\) as above and count \((a-x)(a+x)=2y^2-b^2\ne0\) by divisors. This proves the claimed \(X^{1/4+o(1)}\) bound. The same proof gives \(X^{1/4+\eta+o(1)}\) for the union of exact-center targets \(\pm1/S\) with \(1\le S\le X^\eta,\ \eta<1/8\): the height estimate for \(v'\) still gives zero, and \(S^4 b=4y^2\) forces \(S^2\mid 2y\), leaving \(O(X^{1/4})\) choices per \(S\).

In the narrow Gaussian sector, after \(v'=0\) the identity gives \(4y^2=S^4 b\). If \(b\ll p^\rho\), \(\rho<1/4\), and \(S\le p^\eta\) with \(4\eta+\rho<1/2\), then \(b^2\) and \(2y^2\) are both \(o(\sqrt p)\). The nonzero integer \(a^2-x^2=2y^2-b^2\) would then have absolute value less than \(|a|+|x|\sim2\sqrt p\), impossible. This proves the pointwise palette and unit-shift claims. For a fixed finite menu of rational targets \(R/S\) arising from bounded offsets and fixed shifts, take \(D=4\operatorname{lcm}(|R|^4)\) over the menu and restrict to \(b=Dz\ll p^\rho\). In (2) now \(4R^4\mid v'\), while \(|v'|\le2R^4+o(1)\); hence \(v'=0\) again. The same gap argument applies because \(y^2=O(b)\). Coleman gives the same lower bound \(\gg X^{1/2+\rho}/\log X\) for the primitive form \(a^2+D^2z^2\).

There is no pointwise exclusion without the sector restriction: for example \(p=555097\), \(k=69387\), \(p=731^2+144^2=745^2+2\cdot6^2\), and \((208161)!\equiv-1\bmod p\). Its residue modulo \(p^2\) is \(14139985880\), so this example does not lift to a square. Even the growing-band results concern only the specified prime \(8k+1\), not other prime divisors of the same row.
