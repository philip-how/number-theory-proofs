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
