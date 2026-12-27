# Ramified norm-three projection at actual square owners of a dyadic shift

**Status.** Conditional on the effective rational and fixed-quadratic-field ABC inequalities in the pinned formal corpus cited below (in their conventional ideal-height interpretations). This is a projection, exact unit/class-order and local-log theorem for actual owners; it does not exclude singleton owners or settle Erdős #1102.

## 1. Setup and height of the projection

Let \(F=2^n\), \(x\ge 2\) an odd divisor of \(F+3\), \(y=(F+3)/x\), and suppose \(\log x=o(\log F)\) along the family considered. Set
\[
\sigma=(-1)^{n+1},\quad L=y+\sigma x,\quad
\Delta=L^2-12\sigma=Dw^2,\quad
\lambda=(L+w\sqrt D)/2.
\]
Here \(D\) is positive squarefree and \(w>0\) for sufficiently large \(n\). In particular one may take \(x=p^e\), for any actual \(p^e\mid F+3\), \(e\ge2\), \(p\) odd. Rational ABC implies the required small-height condition uniformly: \(\operatorname{rad}(F+3)\le(F+3)/p^{e-1}\), so ABC for \(F+3\) gives \(\log p^{e-1}=o(\log F)\) and hence \(\log x=o(\log F)\).

We use the rational logarithmic ABC and the relative logarithmic fixed-number-field ABC statements in Sernau's [abc-lean corpus, pinned commit 6b1a33c1a329](https://github.com/lsernau/abc-lean/tree/6b1a33c1a329), as independently checked in [Sutherland's report](https://math.mit.edu/~drew/abc-lean/). The precise conventional inputs are: for coprime rational triples, \(\log c\le(1+\epsilon)\log\operatorname{rad}(abc)+O_\epsilon(1)\); for a fixed field \(E\), and \(a+b=1\), \(h_E(a)\le(1+\epsilon)\operatorname{rad}_E(a,b)+O_{E,\epsilon}(1)\), where \(h_E=[E:\mathbb Q]h\) and the radical sums \(\log N\mathfrak q\) over primes where the valuations of \(a,b,1\) are not all equal. These are the named checked inputs, not a new Lean formalization of the deductions; the statement here is explicitly conditional on those interpretations.

For \(\rho^2=3\sigma\) in the fixed quadratic field \(E=\mathbb Q(\rho)\), the exact identity
\[
C=x(L+2\rho)=F+\sigma(x+\sigma\rho)^2=F+B
\]
has \(\log|N_E B|=o(\log F)\) and each embedding \(|B^{(i)}|=F^{o(1)}\). Both \(F\) and \(C^{(i)}\) have size \(F(1+o(1))\). The common ideal of \(F,C\) divides \(B\), so \(h_E(F/C)\ge2\log F-o(\log F)\). Fixed-field ABC yields
\[
\log N_E\operatorname{rad}(L+2\rho)\ge (2-o(1))\log F,
\]
because all radical contributions from \(F,B,x\) total \(o(\log F)\). This follows for each fixed epsilon first and then by epsilon tending to zero; both possible fields form a finite set. At odd rational primes \(q\ne3\), an inert prime cannot divide \(L+2\rho\), as \(\rho\bmod q\) is not rational; at split primes at most one of the two primes can divide it, since otherwise conjugation gives both \(L\pm2\rho\) zero at one prime, contradicting \(q\nmid4\rho\). All such factors have residue degree one. Primes over 2,3 contribute bounded radical. Since \(N_E(L+2\rho)=\Delta\), it follows that \(\operatorname{rad}(\Delta)\ge F^{2-o(1)}\). As \(\Delta=F^{2-o(1)}\) and \(D\ge\operatorname{rad}(\Delta)^2/\Delta\), we obtain
\[
D=F^{2-o(1)}. \tag{1}
\]
In particular \(D>3\), and this is a genuine real quadratic field \(K=\mathbb Q(\sqrt D)\).

## 2. Primitive half-regulator and class-order saturation

Neither \(F+3\) nor \(x\) is divisible by 3. Since \(x^2\equiv1\bmod3\), \(xL=F+3+\sigma x^2\equiv0\bmod3\), so \(3\mid L\) and \(v_3(\Delta)=1\). Thus 3 ramifies in the maximal order of \(K\). Its unique prime ideal \(P_3\) is principal:
\[
(\lambda)=P_3,\qquad N_K\lambda=3\sigma.
\]
Indeed \(\lambda\) is integral by its monic equation \(T^2-LT+3\sigma\); its ideal has norm 3. Consequently
\[
\varepsilon=\lambda^2/3
\]
is an integral unit of norm +1, totally positive and \(>1\) at the chosen real embedding.

It is the fundamental unit (positive at that embedding). To see this, every positive unit \(u>1\) has \(|u-\bar u|\ge\sqrt D\), since an algebraic integer difference is a nonzero integral multiple of \(\sqrt D\). Hence \(u+1/u\ge\sqrt D\), so \(u\ge\sqrt D/2\). If \(\varepsilon=u_0^j\), \(j\ge3\) is impossible by (1) and \(\varepsilon=F^{2-o(1)}\). The case \(j=2\) would give \(\sqrt3=\lambda/u_0\in K\), contradicting \(D>3\). Therefore \(j=1\); there is no unit of norm −1.

Define \(\alpha=\lambda-\sigma x\). Its norm is \(-\sigma F\), and trace \(A=y-\sigma x\). Since
\[
xA=F+3-\sigma x^2,
\]
and odd squares are 1 mod 8, for \(n\ge3\) we have \(t=v_2(A)=1\) if \(\sigma=+1\) and \(t=2\) if \(\sigma=-1\). For sufficiently large \(n\), \(\Delta=A^2+4\sigma F\) is a square in \(\mathbb Q_2^\times\), because \(\Delta/A^2\) is a 2-adic unit congruent to 1 mod 8. Thus 2 splits in \(K\). At its two primes, the valuations of \(\alpha\) sum to \(n\); they are unequal (otherwise the trace valuation would be at least \(n/2>t\)), and so their minimum is \(t\). Orient \(Q_2\) toward the larger valuation. Then
\[
(\alpha/2^t)=Q_2^N,\qquad N=n-2t.
\]

Write \(\theta=\lambda/\sqrt3>1\), a positive real number with \(\theta^2=\varepsilon\). Suppose \((\eta)=Q_2^h\) where \(h\mid N\) is the ordinary class order. Use a half-regulator step: choose \(a\in\mathbb Z\) such that
\[
|\log|\eta|-(h/2)\log2+a\log\theta|\le\tfrac12\log\theta.
\]
Write \(a=2j+b\), \(j\in\mathbb Z,\ b\in\{0,1\}\); multiplying by \(\varepsilon^j\lambda^b\) implements this normalized logarithm adjustment. The resulting algebraic integer \(\eta'\) has ideal \(Q_2^hP_3^b\), norm of absolute value \(2^h3^b\), and both real embeddings of absolute value at most \(\sqrt{3\cdot2^h\theta}\). Its ideal is nonrational, so \(|\eta'-\bar\eta'|\ge\sqrt D\). Thus
\[
D\le12\cdot2^h\theta.
\]
From (1) and \(\theta=F^{1-o(1)}\), \(h\ge(1-o(1))n\); as \(h\mid N\le n\), for all sufficiently large \(n\), \(h=N\). In particular
\[
\operatorname{ord}_{\mathrm{Cl}(K)}Q_2 =
\begin{cases}n-2& n\text{ odd},\\n-4& n\text{ even}.\end{cases} \tag{2}
\]
The narrow order is \(2N\) for odd \(n\) and \(N\) for even \(n\): the generator \(\alpha/2^t\) has norm \(-\sigma 2^N\), and all units have positive norm. When the norm is positive, multiplication by −1 if necessary makes both embeddings positive.

The same balancing applies to any principal primitive integral ideal \(I\) whose split-prime factors have only one chosen orientation, and with at most exponent one at each ramified prime other than 3, no factors at 3, provided \(I\ne(1)\). Multiplying by a unit and optionally \(P_3=(\lambda)\) preserves the property of not being a rational ideal. Its generator difference therefore gives
\[
N I\ge D/(12\theta)=F^{1-o(1)}. \tag{3}
\]
This is a uniform relation-weight bound for signed orientations and ramified bits; unlike an ordinary full-regulator balancing, this half-step uses a nonunit but incurs only the constant norm factor 3.

## 3. Separation of actual projected fields

For sufficiently large labels \((n,x)\) satisfying the assumptions, the field determines \(\lambda\): its positive fundamental unit \(\varepsilon\) determines the largest real \(\lambda=\sqrt{3\varepsilon}\), which in turn determines the sign of its algebraic norm \(3\sigma\) and trace \(L\).

If labels \((n,x),(m,z)\) with \(m\ge n\) give the same field, they have the same \(\sigma,L\). Since \(L=F^{1-o(1)}=(2^m)^{1-o(1)}\), \(m/n=1+o(1)\). Put \(A_0=2^{m-n}\), so \(A_0=F^{o(1)}\), and \(z=F^{o(1)}\). Subtract the two exact equations \(xL=F+3+\sigma x^2,\ zL=A_0F+3+\sigma z^2\) after multiplying the former by \(A_0\):
\[
(z-A_0x)L=\sigma(z^2-A_0x^2)+3(1-A_0).
\]
Its right side is \(F^{o(1)}\), so the integer \(z-A_0x=0\). Substitution yields \((A_0-1)(\sigma A_0x^2-3)=0\); as \(x\ge2\), this forces \(A_0=1\), i.e. \(m=n,z=x\). The asymptotic statements hold uniformly on any family with \(\log x=o(n)\), in particular all actual prime-power divisors of depth at least two under rational ABC.

## 4. Actual ordinary owner local logarithms

Suppose \(x=p^e\), \(e\ge2\), \(p\ne2,3\), with \(p\) ordinary for base two, i.e. \(v_p(2^{p-1}-1)=1\). Set \(h=v_p(F+3)\ge e\). Regard \(K_p=K\otimes\mathbb Q_p\) as a product or field, with conjugation and the usual p-adic logarithm on local units (zero on torsion). Normalize each valuation by \(v_p(p)=1\). Both \(\alpha,\lambda\) are units everywhere above \(p\); let \(R=\lambda/\alpha\). Exact formulas give
\[
R-1=\sigma x/\alpha,\qquad N R=-3/F,\qquad
\frac R{\bar R}-1=\frac{\sigma x(\bar\lambda-\lambda)}{\bar\lambda\alpha}.
\]
Since these are in the range of isometric convergence of the log (p at least 5, e at least 2), one has
\[
v_p(\log R)=e,\quad v_p(\log N R)=h,\quad
v_p(\log(R/\bar R))=e+\tfrac12 v_p(\Delta).
\tag{4}
\]
The latter two formulas hold in either split component or the quadratic field.

By (2), for sufficiently large labels the group of units outside primes above 2 is generated by \(-1,2,\varepsilon,\alpha/2^t\). Indeed any valuation pair \((a,b)\) satisfies \(N\mid a-b\) since the two split ideals have inverse classes; the generators with valuation pairs (1,1) and (N,0), together with the fundamental unit, span every such pair. Conversely all four are units outside 2.

Let \(\mathcal L\) be the \(\mathbb Z_p\)-span of logarithms of those generators. Its rational component is \(p\mathbb Z_p\), since \(\log2\) has valuation 1 by ordinariness. Subtracting from \(\log(\alpha/2^t)\) its rational component \(N\log2/2\) gives its anti-invariant part \(\ell\), and the identity \(2\ell-\log\varepsilon=-\log(R/\bar R)\) shows that the anti-invariant part of \(\mathcal L\) is generated by \(\log\varepsilon,\log(R/\bar R)\). Put \(b=1\) if unramified at \(p\) (including split), \(b=1/2\) if ramified. The anti-invariant uniform principal-logarithm lattice is the line of valuation at least \(b\): in the unramified case this is the anti-invariant part of \(p\mathcal O_{K_p}\); in the ramified case it is the anti-invariant part of the maximal ideal, since \(\sqrt D\) has valuation \(1/2\). Log is an isomorphism on these ideals because \(p\ge5\) and the ramification degree is at most 2. Thus the exact index of this \(\mathbb Z_p\)-span in the full principal-logarithm lattice equals
\[
p^{\min\{v_p(\log\varepsilon),\ e+\tfrac12v_p(\Delta)\}-b}. \tag{5}
\]
The exponent is a nonnegative integer, with \(v_p(0)=+\infty\). In the split case valuation in a nonzero anti-invariant vector is the same in each component. Formula (5) measures the full actual local obstruction, not a mere span of an arbitrary set of admissible candidate units.

No estimate on the first term in the minimum strong enough to yield a fixed-shift singleton exclusion is asserted. In particular these theorems do not show that actual \(p^2\mid2^n+3\) cannot occur.
