# Exact phases and early square exclusions at \(p=x^m+2\)

*AI-assisted proof note, December 2026. These are actual first-contact and prime-power bounds on specified prime shapes. They do not assert prime infinitude in those shapes or control arbitrary providers of squares.*

Fix an odd integer \(x>1\), an integer \(\nu\ge1\), and depth \(e\ge2\). Suppose \(m\) tends to infinity through powers of two, with \(p=x^m+2\) prime. Then, for either sign,
\[
 p^e\mid 2^n\pm x^\nu
 \quad\Longrightarrow\quad
 n\ge (e-o(1))\,m\log_2p
     =(e-o(1))\,\frac{(\log_2p)^2}{\log_2x}.
 \tag{1}
\]
In particular this is an actual \(2^n\pm3\) bound for \(p=3^m+2\), where \(v_2(p-1)=1\); its quadratic scale improves on a fixed-power height comparison and on the generic checked radical envelope for such a prescribed family. We also give the corresponding result when \(m\) is an odd prime and the exact tame phases for \(x=3,\nu=1\).

## The short intrinsic power lifted from a contact

Write \(d=\operatorname{ord}_p(2)\). For dyadic \(m\), \(p\equiv3\bmod8\), hence \(d=2R\) with \(R\) odd. Every odd prime factor of \(p-1=x^m+1\) has \(x\)-order \(2m\), so \(R\equiv1\bmod2m\). Put \(s=1\), \(B=-2^R\) and \(y=2^{(R-s)/m}\). Then \(B\equiv1\bmod p\), and
\[
 (x^s y)^m=(-1)^{s+1}(1-p/2)^s B.
 \tag{2}
\]
Already modulo \(p\), \(x^s y\equiv\pm1\) because \(\gcd(m,p-1)=2\). As this positive integer exceeds 1, it is at least \(p-1\). In particular \(R\ge m\log_2p-O_x(m)\).

If \(p^e\mid2^n\pm x^\nu\), raise the congruence to \(m\) and divide by \(2^\nu\). Its tame part forces \(mn-\nu=hR\) for a positive integer \(h\), and the sign determined modulo \(p\) gives
\[
 B^h\equiv(1-p/2)^\nu\pmod{p^e}.
 \tag{3}
\]
For purposes of (1) it suffices to consider \(n\le C_{x,e,\nu}m^2\) with a fixed large constant; beyond that the result is immediate. Thus \(h=O_{x,e,\nu}(m)\), by the tame lower bound on \(R\), so \(p\nmid h\). Since \(B\) is in the principal unit group, (3) gives the unique lift \(B\equiv(1-p/2)^{\nu/h}\bmod p^e\). Set \(k=(sh+\nu)/m\), an integer since \(R\equiv s\bmod m\). Equation (2) now gives a Tame root \(x^sy\equiv\pm1\bmod p\) whose lift is
\[
 x^s y\equiv \pm(1-p/2)^{k/h}\pmod{p^e}.
 \tag{4}
\]

The reduced denominator \(h_0=h/\gcd(k,h)\) is at least \(h/\nu\), since \(\gcd(k,h)\mid\nu\). Also \(h\equiv-\nu\bmod m\), so \(h\ge m-\nu\) for sufficiently large \(m\). In particular \(h_0>1\). Truncate (4) at degree \(e-1\) in \(p\) with \(M=(2h_0)^{e-1}(e-1)!\), and let \(P(T)\) be the resulting integer polynomial after multiplication by \(M\). For any prime \(q\mid h_0\) the top coefficient of \(P\) is a \(q\)-unit (the numerator of \(k/h\) is prime to \(q\)); all lower coefficients are multiples of \(q\). As \(q\ne p\), the multiple \(Mx^sy\mp P(p)\) of \(p^e\) cannot be zero. Since \(k/h=O_{x,\nu}(1/m)\), the error term \(|P(p)|\ll_{x,e,\nu} M p^{e-1}\) is negligible compared with \(p^e\). Therefore \(x^s y\gg p^e/M\), giving
\[
 R\ge e\,m\log_2p-O_{x,e,\nu}(m\log m).
 \tag{5}
\]
Finally \(n=(hR+\nu)/m\ge(1-\nu/m)R\), proving (1).

## Odd prime generator exponent

Let instead \(m\) be an odd prime greater than \(x+1\), with \(p=x^m+2\) again prime. Put \(R=d/2\) if \(d\) is even and \(R=d\) if odd. Every odd prime factor of \(R\) either divides \(x+1\) or has \(x\)-order \(2m\); in the former case its valuation in \(p-1=x^m+1\) is just its valuation in \(x+1\) by lifting the exponent. The same holds for the 2-part of \(p-1\). Thus \(R=sD\) where \(s\mid x+1\) and \(D\equiv1\bmod2m\). Use \(y=2^{(R-s)/m}\) and \(B=-2^R\) if \(d\) is even, \(B=2^R\) if \(d\) is odd. In both cases \(B\equiv1\bmod p\). Also \(\gcd(m,p-1)=1\), since \(p-1\equiv x+1\bmod m\). The tame comparison in (2), now with the sign appropriate to \(B\), again gives \(R\ge m\log_2p-O_x(m)\).

An actual hit gives \(mn-\nu=hR\) for a positive integer \(h\); if \(d\) is odd the subgroup cannot contain \(-1\), so any existing contact has the positive sign after the raising step. In either case normalization gives precisely (3). Since \(sh+\nu\) is a positive multiple of \(m\), we have \(h\ge(m-\nu)/s\) and \(h/\nu\to\infty\). Under \(n=O(m^2)\), the same truncated-root argument gives (5). More generally the tame residue of \(h\) sharpens the resulting lower bound on \(n=(hR+\nu)/m\).

## Explicit phases for the paired shifts \(2^n\pm3\)

Take \(x=3,\nu=1\). For dyadic \(m\), the least nonnegative tame exponents for \(+3\) and \(-3\), respectively, are
\[
 R-\frac{R-1}{m},\qquad 2R-\frac{R-1}{m}\qquad(d=2R).
\]
Indeed the only two solutions after raising to the \(m\)-th power come from \(h=m-1,2m-1\). They have opposite parity, and the smaller is odd since \(R\equiv1\bmod2m\). Because \(2\) and \(-3\) are nonresidues at these primes, the smaller is the \(+3\) target. This is an exact tame exclusion before almost \(d/2\), not merely an estimate for the lifted carry.

For odd prime \(m\ge3\), primality forces \(m\equiv3\bmod4\) (otherwise \(3^m+2\) is divisible by 5). Here \(p\equiv5\bmod8\) and \(d=4r\) where \(r\equiv1\bmod2m\), so \(R=2r\) and \(s=2\). For \(+3\) the integer \(h\) must be even, and for \(-3\) odd. Solving \(2h+1\equiv0\bmod m\) with those parities gives least tame exponents
\[
 3r-\frac{r-1}{m},\qquad r-\frac{r-1}{m},
\]
respectively. Thus the actual \(+3\) contact cannot occur before almost \(3d/4\) in this low-\(v_2(p-1)\) family. At depth two, after the correct tame phase is chosen, a hit is equivalent by (3) to
\[
 h\,\frac{2^R+1}{p}\equiv\frac12\pmod p,\qquad h=(mn-1)/R.
\]
At every fixed depth \(e\), (5) and the least tame exponents show that first actual \(+3\) and \(-3\) contacts in this odd-prime family have lower bounds \((3e/2-o(1))(\log_2p)^2/\log_23\) and \((e/2-o(1))(\log_2p)^2/\log_23\), respectively.

For example, direct reduction gives the tame pairs \((3,8)\) for \(p=11,m=2\), \((31,72)\) for \(p=83,m=4\), and \((19,5)\) for \(p=29,m=3\). These are bounds for the indicated prime shapes; ordinary high-order zero carries on arbitrary primes remain uncontrolled.


## The sign distinguishes the first depth bound

For dyadic \(m\), the congruence is in fact \(h\equiv mn-\nu\bmod 2m\), because \(R\equiv1\bmod2m\). Thus an even exponent requires \(h\ge2m-\nu\), improving (1) to \((2e-o(1))m\log_2 p\) in that sign class. An odd exponent has the original lower bound \(h\ge m-\nu\). The parity is determined by the quadratic character of the target since \(2\) is a nonresidue. For fixed odd \(x\) the character of \(x\) is \((x/p)=(-2/x)\) by quadratic reciprocity and \(p\equiv2\bmod x\). In particular for \(x=3\), all \(3^\nu\) are residues, and the targets \(-3^\nu\) and \(+3^\nu\) give odd and even exponents respectively. Their exact first tame phases are \(R-\nu(R-1)/m\) and \(2R-\nu(R-1)/m\) for large \(m\), and their depth bounds have coefficients \(e\) and \(2e\).

For \(x=3\) and odd prime \(m\equiv3\bmod4\), keep \(d=4r,\ R=2r,\ s=2\). Write \(2h+\nu=k m\) at a contact. For \(2^n+3^\nu\) the sign after raising is \((-1)^{\nu+1}\), so \(h\equiv\nu+1\bmod2\); the corresponding computation for \(2^n-3^\nu\) has \(h\equiv\nu\bmod2\). Hence \(k\equiv\nu+2\bmod4\) for the plus shift and \(k\equiv\nu\bmod4\) for the minus shift. With \(k_0\in\{1,2,3,4\}\) the respective least positive representative, the exact earliest tame phase is
\[
 k_0 r-\nu(r-1)/m .
\]
Together with (5) this gives the depth bound \((k_0 e/2-o(1))m\log_2p\). These sign-sensitive statements still concern only the prescribed prime shape.

## Exact disjointness and a polynomial delay when the tame order is short

The first digit gives an additional all-exponent exclusion, even without the lower bounds above. More generally suppose \(Jp=x^m+2\), with \(p\) odd and \(p\nmid Jmx\nu\). Write \(q_p(u)=(u^{p-1}-1)/p\bmod p\) for \(p\nmid u\). The additivity of this digit and \(x^m=-2(1-Jp/2)\) give
\[
 m q_p(x)=q_p(2)+J/2\bmod p.
\]
If \(p\) is base-2 Wieferich, \(q_p(\pm2^n)=0\) but \(q_p(x^\nu)=\nu J/(2m)\ne0\). Therefore **no exponent** \(n\) has \(p^2\mid2^n\pm x^\nu\). This is positional disjointness for these particular prime shapes, not a statement about all Wieferich primes.

Suppose, as in the two families above with \(J=1\), that \(R\equiv s\bmod m\) for a positive bounded \(s\), and \(z=x^s2^{(R-s)/m}=\varepsilon+pT\) with \(\varepsilon\in\{-1,1\}\). At a square contact take \(h=(mn-\nu)/R\) and \(k=(sh+\nu)/m\). The equality
\[
 2^n/x^\nu=(-1)^k(1-Jp/2)^{-k}z^h
\]
then implies
\[
 (2mT+\varepsilon J s)h+\varepsilon J\nu\equiv0\pmod {mp}.
\]
Indeed the relative first digit is \(\varepsilon hT+Jk/2\), which must vanish modulo \(p\), and multiplication by \(m\) gives the displayed modulus. For fixed \(J,\nu\) and large \(m\), \(h\ge(m-\nu)/s>|J\nu|\), so the left side cannot vanish as an integer. Consequently,
\[
 h\ge\frac{mp-|J\nu|}{|2mT+\varepsilon Js|},
 \qquad
 n\ge \frac{R}{m}\frac{p-|J\nu|/m}{2|T|+|Js|/m}.
\]
In particular, if \(R\le\rho m\log_2p\) for fixed \(1\le\rho<2\), then \(T=O_{x,s}(p^{\rho-1})\). Combining with the tame lower bound \(R/m\gg\log p\), every actual square contact has \(n\gg p^{2-\rho}\log p\).

The same argument also covers the quotient family \(J=3\), \(x\equiv7\bmod8\), \(x\equiv1\bmod3\), \(m>x+1\) an odd prime, and \(p=(x^m+2)/3\) prime. Here \(p\equiv3\bmod8\), \(R=\operatorname{ord}_p(2)/2\) is odd, and \(p-1=(x^m-1)/3\). Factor \(R=sD\), with \(s\mid x-1\) containing all prime factors from \(x-1\) and \(D\equiv1\bmod m\), since every remaining prime factor has \(x\)-order \(m\). Then \(R\equiv s\bmod m\), and \(\gcd(m,p-1)=1\) makes \(z\equiv\pm1\bmod p\), by (2) with \(1-p/2\) replaced by \(1-3p/2\). The tame comparison and the first-digit argument apply unchanged.

### The cubic contact in the short-order range

With the same hypotheses, put \(v=-2\varepsilon T\) and \(A=mv-Js\). In either \(J=1\) family, \(T\ge1\) and consequently \(v(J-v)<0\). For \(J=3\) the latter inequality also holds if \(T\ge2\), or if \(\varepsilon=+1\). Assume \(mT^2\le c_{J,\nu,s}p\) with a sufficiently small constant. Then at an actual contact modulo \(p^3\) the expansion of the relative principal unit through degree two gives
\[
 4A^2 h\equiv 4\nu J A+\nu m J v(J-v)p\pmod{p^2}.
\]
Indeed the formal logarithms of \(1+\varepsilon pT\) and \(1-Jp/2\), each truncated modulo \(p^3\), first give \(Ah\equiv \nu J\bmod p\). The next digit gives \(Ah\equiv\nu J+(p/4)((J^2s-mv^2)h+J^2\nu)\bmod p^2\); substitute the first digit after multiplication by \(4A\). Here \(A\ne0\bmod p\) for sufficiently large \(m\), by boundedness of \(s,J\), \(T\ge1\), and the size restriction.

The integer on the right is strictly negative for large \(p\), with magnitude less than \(p^2/2\). Since \(4A^2h>0\), we get \(h\ge p^2/(8A^2)\) and hence \(n\gg p^2\log p/(m^2T^2)\). In particular, for any fixed \(0\le\beta<1/2\), the short-order bound \(R\le(1+\beta)m\log_2p\) gives \(T=O(p^\beta)\); a cubic contact in these sign and shape ranges then requires \(n\ge p^{2-2\beta-o(1)}\). No statement for general primes or unrestricted orders is implied.
