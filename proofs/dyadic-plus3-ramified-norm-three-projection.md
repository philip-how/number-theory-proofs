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
## 5. Explicit depth subcases and anti-ray class orders

Two subcases of (5) remove the unknown unit logarithm:

* If \(p\mid\Delta\), \(\varepsilon/\sigma=\lambda/\bar\lambda\) differs from 1 by \((\lambda-\bar\lambda)/\bar\lambda\) of valuation \(\tfrac12v_p(\Delta)\ge1/2\). Hence \(v_p(\log\varepsilon)=\tfrac12v_p(\Delta)\). The exponent in (5) is exactly \(v_p(\Delta)/2-b\).
* If \(h>e\), then \(p\mid L\), \(\Delta\equiv-12\sigma\bmod p\) is a unit, and \(\varepsilon+\sigma=\lambda L/3\). Consequently \(v_p(\log\varepsilon)=v_p(L)\). From \(x=p^e\), \(v_p(y)=h-e\), one has \(\min(v_p(L),e)=\min(h-e,e)\), including the case of cancellation when \(h=2e\). Thus the index in (5) is \(p^{\min(h-e,e)-1}\) for a nonfull owner projection.

More precisely, define \(C_k\), \(k\ge1\), to be the group of fractional ideals prime to \(p\) modulo principal ideals \((a)\) where \(a\) is a unit at all places over \(p\) and \(a/\bar a\equiv1\bmod p^k\mathcal O_{K_p}\). This is a finite quotient of the usual ray class group of modulus \(p^k\mathcal O_K\); it surjects onto the ordinary class group because ideal classes have representatives prime to \(p\). For sufficiently large actual labels as in §4, set
\[
w_\varepsilon=v_p(\log\varepsilon),\quad w_T=e+\tfrac12v_p(\Delta),\quad
k_b=\begin{cases}k& p\nmid D,\\ k+1/2& p\mid D.\end{cases}
\]
Define \(\delta\in\{1,2\}\) as follows. If \(p\mid D\), put \(\delta=1\). Otherwise let \(s\) be the order of \(\varepsilon\) in the residue norm-one group (cyclic of order \(p-1\) in the split case, \(p+1\) in the inert case). For \(\sigma=+1\), take \(\delta=1\) for odd \(s\) and 2 for even \(s\); for \(\sigma=-1\), take \(\delta=1\) precisely when \(s\equiv2\bmod4\), and 2 otherwise. Then the exact order is
\[
\operatorname{ord}_{C_k}Q_2=N\,\delta\,p^{\max(0,\min(k_b,w_\varepsilon)-w_T)}. \tag{6}
\]
In particular no \(p\)-power increment above its ordinary order occurs at levels \(1\le k\le e\).

Here is the proof. By (2), any power of \(Q_2\) trivial in \(C_k\) is a multiple of \(N\). Its \(N\)-th power has generator \(\alpha/2^t\), so the order increment is the order of the local ratio
\[
A=\alpha/\bar\alpha=(\varepsilon/\sigma)\,T^{-1},\qquad T=R/\bar R
\]
modulo the ratios of global units, which form the cyclic subgroup generated by \(\varepsilon^2\). The local norm-one units split into their finite residue torsion group of order prime to \(p\) and the pro-\(p\) group \(U^1\) of norm-one principal units. This follows from Teichmüller lifts; for ramified \(p\), the residue norm-one units are \(\pm1\), both lifted by \(\pm1\); for an unramified quadratic algebra use the norm-one part of the usual lifts, including the two opposite components in the split case. The logarithm identifies \(U^1\) with the anti-invariant principal-logarithm lattice of §4. Congruence to 1 modulo \(p^k\) corresponds to valuations at least \(k_b\) on this anti-line (the ramified valuations lie in \(1/2+\mathbb Z\)). The cyclic subgroup generated by \(\varepsilon^2\) in the finite quotient has separately the cyclic torsion subgroup and the additive logarithmic subgroup generated by \(2\log\varepsilon\), because their orders are coprime. Since \(A^2=\varepsilon^2T^{-2}\), the \(p\)-part of its order in the quotient is that of \(T\). Its logarithm has valuation \(w_T\) by (4), and the quotient anti-line is cut off at \(\min(k_b,w_\varepsilon)\); this gives the displayed \(p\)-power. Its exponent is integral whenever positive, as both valuations on that line lie in \(b+\mathbb Z\).

The prime-to-\(p\) increment is the order of the residue of \(\varepsilon/\sigma\) modulo the subgroup generated by \(\varepsilon^2\). In ramified case \(\varepsilon/\sigma=\lambda/\bar\lambda\equiv1\) in the residue field. Otherwise this order is the stated \(\delta\): if \(\sigma=+1\) the element is \(\varepsilon\), and if \(\sigma=-1\) it is \(-\varepsilon\); when \(s\) is even, the unique order-two element is \(\varepsilon^{s/2}=-1\), and when \(s\) is odd, \(-1\) is outside the generated subgroup. This proves (6), and \(k\le e\) gives \(k_b\le w_T\) even in the ramified case, by \(v_p(\Delta)\ge1\) there.

## 6. Finite arithmetic check

An exact arithmetic grid checked all \(5\le p\le251\) ordinary primes, \(8\le n\le600\), and \(e\ge2\) with \(p^e\mid 2^n+3\), retaining \(x\le y,\Delta>0\). There were 86 labels. All satisfied the asserted 3-adic trace/divisibility, \(2\)-adic trace and discriminant square conditions. Seven had \(p\mid\Delta\) (all \(v_p(\Delta)=1\)); thirteen had \(h>e\) and satisfied the stated nonfull depth formula.

For each of these labels, compute \(u=\lambda/\bar\lambda=L\lambda/(3\sigma)-1\) and \(u^{p^2-1}=a+b_1\lambda\) in the ring modulo \(p^{12}\) using \(\lambda^2=L\lambda-3\sigma\). The exponent kills the residue torsion and is prime to \(p\), so \(v_p(\log\varepsilon)=v_p(b_1)+v_p(\Delta)/2\): indeed \(u^{p^2-1}-u^{-(p^2-1)}=b_1(\lambda-\bar\lambda)\), with valuation of the left side equal to the pro-\(p\) logarithm valuation since \(p\) is odd. All valuations were resolved within the modulus cap, maximum unit-log valuation 3. Evaluating the expression for the index exponent in (5) gave zero on 74 labels and one on 12 labels, including all seven ramified cases having zero exponent. The grid checks local arithmetic formulas; it is not a finite assertion that the eventual class-order or field-height theorems hold at each small label.

A separate exact finite quotient enumeration over 328 local levels (ordinary primes 5≤p≤19, 8≤n≤600, 1≤k≤4, actual labels satisfying the stated conditions) matched formula (6): 64 local increments of 1, 262 of 2, and two of 10. The latter occurred at p=5, n=277, e=2, k=3,4. These computational checks test local formulas only.
## 7. Generalization to fixed odd nonsquare shifts (congruence-compatible labels)

Let \(c>1\) be any fixed odd nonsquare positive integer, write \(c=s^2c_0\) with \(c_0>1\) squarefree, and take small actual odd factors \(x\ge2\), \(xy=F+c\), \(\log x=o(n)\), with a sign \(\sigma\in\{\pm1\}\) satisfying
\[
c\mid L=y+\sigma x \quad\text{equivalently}\quad F+\sigma x^2\equiv0\bmod c.
\tag{7}
\]
The equivalence uses \(\gcd(x,c)=1\), automatic since \(\gcd(F,c)=1\). For actual \(x=p^e,\ e\ge2\), the small-height condition again follows from rational ABC, as before. Unlike \(c=3\), condition (7) need not hold for either sign at every label.

Put \(\Delta=L^2-4\sigma c=Dw^2\), \(K=\mathbb Q(\sqrt D)\), \(\lambda=(L+\sqrt\Delta)/2\), \(\mu=\lambda/s\), \(\alpha=\lambda-\sigma x\), \(\theta=\lambda/\sqrt c=\mu/\sqrt{c_0}\). Then (1) holds by exactly the same fixed-field ABC argument, with \(\rho^2=\sigma c\):
\[
x(L+2\rho)=F+\sigma(x+\sigma\rho)^2,\qquad N_{\mathbb Q(\rho)}(L+2\rho)=\Delta.
\]
The inert/split argument excludes odd primes dividing \(2c\), only a bounded radical. Here \(\mu\) is integral since its monic equation has coefficients \(L/s,\sigma c_0\in\mathbb Z\). For every \(\ell\mid c_0\), \(v_\ell((L/s)^2-4\sigma c_0)=1\), because \(\ell\mid L/s\) by (7). Thus precisely the claimed primes dividing \(c_0\) are ramified (others may also ramify). The ideal
\[
(\mu)=\prod_{\ell\mid c_0} P_\ell
\]
is the product of their unique prime ideals, of norm \(c_0\). It follows that \(\varepsilon=\mu^2/c_0=\lambda^2/c\) is an integral, totally positive norm-one unit. It is fundamental: again exponent \(\ge3\) is excluded by (1), while exponent two would force \(\sqrt{c_0}\in K\), impossible as \(D\) tends to infinity.

The element \(\alpha\) has norm \(-\sigma F\) and trace \(A=y-\sigma x\). Set \(t=v_2(c-\sigma x^2)\), finite because \(c\) is nonsquare and positive. Since \(x=F^{o(1)}\), \(t=o(n)\), so \(v_2(A)=t\) for sufficiently large \(n\) by \(xA=F+c-\sigma x^2\). In fact \(t\ge1\) since both \(c\) and \(x\) are odd. Now \(\Delta=A^2+4\sigma F\) is a square in \(\mathbb Q_2^\times\) because \(n+2-2t\ge3\). Thus 2 splits; orient \(Q_2\) so that \((\alpha/2^t)=Q_2^{n-2t}\). The half-regulator calculation from §2 applies with \(\mu\) in place of \(\lambda\), and the norm factor bound \(3\) replaced by \(c_0\). It gives
\[
\operatorname{ord}_{\mathrm{Cl}(K)}Q_2=n-2t,
\qquad
\operatorname{ord}_{\mathrm{Cl}^+(K)}Q_2=
\begin{cases}
2(n-2t)&\sigma=+1,\\n-2t&\sigma=-1.
\end{cases}
\tag{8}
\]
More generally any nontrivial primitive principal ideal without support at primes above \(c_0\) has norm at least \(D/(4c_0\theta)=F^{1-o(1)}\), since the balancing half-step can only add the displayed product of ramified primes. The restriction on support ensures this operation cannot turn the ideal rational.

For actual \(x=p^e\), ordinary \(p\ge5\) (necessarily prime to \(c\)), \(h=v_p(F+c)\), all local formulas (4)–(6) hold unchanged on replacing \(3,F+3\) by \(c,F+c\). In particular \(\varepsilon/\sigma=\lambda/\bar\lambda\), \(\varepsilon+\sigma=\lambda L/c\), \(N R=-c/F\), so the two depth subcases and exact anti-ray order follow without any new estimate. In §4 use \(N=n-2t\).

Moreover projected fields are pairwise distinct for sufficiently large labels from any fixed finite menu of such odd nonsquare shifts, not only within one shift. If two fields coincide, their positive fundamental unit is the same. For the two shifts' squarefree parts \(c_0,d_0\), the ratio of the positive generators \(\mu_c,\mu_d\) is \(\sqrt{c_0/d_0}\in K\). Distinct fixed squarefree parts would determine a fixed field \(K\), contradicting (1); hence \(d_0=c_0\). The two \(\mu\)'s are then equal, so their signs agree and their common trace \(H\) equals \(L_c/s=L_d/t_0\), writing \(c=s^2c_0,d=t_0^2 c_0\), with \(s,t_0\) positive odd integers. Label one \((n,x)\) and the other \((m,z)\), \(m\ge n\); \(H=2^{n(1-o(1))}=2^{m(1-o(1))}\), so \(B=2^{m-n}=F^{o(1)}\). The exact equations
\[
s xH=F+s^2c_0+\sigma x^2,\qquad
t_0 zH=BF+t_0^2c_0+\sigma z^2
\]
imply
\[
(t_0z-Bsx)H=c_0(t_0^2-Bs^2)+\sigma(z^2-Bx^2)=F^{o(1)}.
\]
Consequently \(t_0z=Bsx\). Substitution gives
\((t_0^2-Bs^2)(c_0-\sigma Bx^2/t_0^2)=0\).
The second factor cannot vanish: if \(\sigma=+1\) it would imply \(c_0t_0^2=Bx^2\), impossible by an odd prime of the squarefree \(c_0>1\) occurring to odd depth on the left and even depth on the right; if \(\sigma=-1\) it is positive. Thus \(t_0^2=Bs^2\), so oddness forces \(B=1,t_0=s,z=x\). The labels coincide. These conclusions are only for the explicitly congruence-compatible labels (7); they do not prove that such labels exist for every shift or every row.

## 8. Unconditional single-label certificates and actual singleton examples

The ABC inputs are not necessary for the exact algebraic conclusions at an individual label once its discriminant is known sufficiently large. For the congruence-compatible setup of §7 (or the \(c=3\) setup), assume \(L>0\), \(\Delta>0\), \(D>1\), \(D\ne c_0\), and \(n>2t\) with \(n+2-2t\ge3\) and the claimed trace valuation \(t=v_2(y-\sigma x)\). Put \(N=n-2t>1\), and let \(q\) be its least prime divisor. All of these assumptions can be checked directly. The following two purely integral tests suffice:
\[
D^3c^2>64(L+c)^4,\qquad
D^2c>16c_0^2(L+c)^2\,2^{2N/q}. \tag{9}
\]
Indeed \(\lambda<L+c\) for either sign and \(L\ge1\); the first inequality gives \(D>4\varepsilon^{2/3}\), so the fundamental-unit argument excludes all exponents \(\ge3\), while \(D\ne c_0\) excludes exponent two. For class-order saturation, the half-regulator argument does not need the known unit \(\varepsilon\) to be fundamental: multiplying by its integer powers is legitimate regardless. If \(h\) were a proper divisor of \(N\), \(h\le N/q\), the balancing inequality would give
\[
D\le4c_0\theta\,2^{N/q}<4c_0(L+c)2^{N/q}/\sqrt c,
\]
contrary to the second inequality. Thus the exact class order follows. The narrow-order, full actual S-unit and anti-ray order conclusions then apply by the same algebraic arguments and with the indicated local hypotheses. No asymptotic ABC claim is needed for these single-label certificates.

Here are five explicit verified \(c=3\) labels. All have odd ordinary owners \(p\); their \(x=p^e\), \(p^e\mid F+3\); the displayed \(D\) is squarefree. Each passed both exact integer tests in (9), the trace/splitting conditions, and \(D\ne3\). The listed order pairs are ordinary and narrow split-two class orders.

| \(n\) | \(p^e\) | \(L\) | \(D\) | Order pair |
|---:|---:|---:|---:|:---|
| 17 | \(5^2\) | 5268 | 6937953 | (15, 30) |
| 17 | \(7^2\) | 2724 | 1855041 | (15, 30) |
| 33 | \(11^3\) | 6455076 | 10417001541441 | (31, 62) |
| 37 | \(5^2\) | 5497558164 | 7555786441640762721 | (35, 70) |
| 38 | \(7^2\) | 5609753154 | 1966833153050809233 | (34, 34) |

The exact factorizations of the discriminants in that order are
\[
\begin{aligned}
&4\cdot3\cdot11\cdot210241,\\
&4\cdot3\cdot618347,\\
&4\cdot3\cdot11\cdot315666713377,\\
&4\cdot3\cdot11\cdot22907\cdot9995338783091,\\
&16\cdot3\cdot151\cdot1093\cdot2833\cdot6949\cdot201781.
\end{aligned}
\]
Every displayed odd factor is prime by trial division up to its square root. The shifted powers factor as
\[
\begin{aligned}
2^{17}+3 &=5^2\,7^2\,107,\\
2^{33}+3 &=5\,11^3\,577\,2237,\\
2^{37}+3 &=5^2\,35573\,154543,\\
2^{38}+3 &=7^2\,5609753203.
\end{aligned}
\]
Thus the \(n=37,38\) labels are genuine singleton depth-two owners, and \(n=33\) is a singleton depth-three owner. These are unconditional demonstrations of the algebraic conclusions. They are not exclusions of singleton owners; in fact the factorizations exhibit them.

## 9. Joint independence of same-row norm projections

This short supplement strengthens the pairwise field separation of the conditional norm-three projection theorem. It uses its discriminant-height conclusion, not any additional ABC inputs.

Fix a row \(F=2^n\), \(c>0\) odd fixed nonsquare, \(S=F+c\), and a common sign \(\sigma\in\{\pm1\}\). Take distinct actual factors \(x,z\) of \(S\), with compatible norm projections as in the earlier theorem (for \(c=3\), the sign is automatically common). Write
\[
\Delta_x=(S/x+\sigma x)^2-4\sigma c,\qquad D_x=\operatorname{sf}(\Delta_x)
\]
and similarly for \(z\). These are positive for all sufficiently large labels of small height. For \(T\) an integer variable define
\[
P_x(T)=(T+\sigma x^2)^2-4\sigma c\,x^2.
\]
Then \(x^2\Delta_x=P_x(S)\) and
\[
P_z(T)-P_x(T)=(z^2-x^2)(2\sigma T+z^2+x^2-4\sigma c).
\]
If an odd prime \(\ell\) divides both \(D_x,D_z\) but not \(xz(z^2-x^2)\), reducing at \(S\) gives \(2\sigma S\equiv4\sigma c-z^2-x^2\bmod\ell\). Substitute this into \(4P_x(S)\equiv0\):
\[
(x^2-z^2)^2-8\sigma c(x^2+z^2)+16c^2
=\big((x+z)^2-4\sigma c\big)\big((x-z)^2-4\sigma c\big)\equiv0\bmod\ell.
\]
Consequently the exact elementary bound is
\[
\gcd(D_x,D_z)\ \mid\ \operatorname{rad}\left(
2xz(z^2-x^2)\big((x+z)^2-4\sigma c\big)
\big((x-z)^2-4\sigma c\big)\right). \tag{1}
\]
The product is nonzero: \(x,z>0\) distinct and \(c\) nonsquare, so neither squared integer can equal \(4\sigma c\). In particular for \(2\le x,z\le H\) it gives \(\gcd(D_x,D_z)\le C_c H^8\) with a fixed constant \(C_c\).

Now take \(m=m(n)\) distinct compatible factors \(2\le x_i\le H\) in the same row and with common sign, assuming \(m\log H=o(n)\). The earlier conditional height theorem gives uniformly \(D_{x_i}=F^{2-o(1)}\), because \(\log H=o(n)\). The part of \(D_{x_i}\) shared with any other \(D_{x_j}\) divides \(\prod_{j\ne i}\gcd(D_{x_i},D_{x_j})\), of size at most
\[
(C_c H^8)^{m-1}=F^{o(1)}.
\]
Therefore each \(D_{x_i}\) has a prime divisor absent from every other \(D_{x_j}\). Their squareclasses in \(\mathbb Q^\times/\mathbb Q^{\times2}\) are independent. Equivalently the compositum of the real quadratic fields \(\mathbb Q(\sqrt{D_{x_i}})\) has exact degree \(2^m\) over \(\mathbb Q\), with Galois group \((\mathbb Z/2)^m\).

In particular an actual prime owner \(p^h\mid2^n+3\) gives projections \(x=p,p^2,\ldots,p^h\); all have common compatible sign. If \(h^2\log p=o(n)\), the resulting \(h\) quadratic fields have degree \(2^h\) compositum, and each carries the same exact split-two class order \(n-2t\) from the projection theorem (\(t=1\) or 2 according to parity). This covers any fixed depth actual owner of polynomial height. It is a structural relation among its projections, not an exclusion of that actual square or a fixed-shift squarefreeness result.

The private-prime criterion is also unconditional for individual labels whenever \(D_{x_i}>\prod_{j\ne i}\gcd(D_{x_i},D_{x_j})\), and can be certified by (1) or exact gcds.

### Opposite signs and an exact finite example

For general \(c\), the sign may depend on the label. If the signs at \(x,z\) are \(\sigma,-\sigma\), use \(P_z(T)=(T-\sigma z^2)^2+4\sigma c z^2\). Then
\[
P_z(T)-P_x(T)=(z^2+x^2)(-2\sigma T+z^2-x^2+4\sigma c).
\]
Outside the primes dividing \(2xz(z^2+x^2)\), a common prime of \(D_x,D_z\) forces \(2\sigma S=z^2-x^2+4\sigma c\) in the residue field. Substitution gives
\[
B=(z^2+x^2)^2+8\sigma c(z^2-x^2)+16c^2\equiv0.
\]
The integer \(B\) is strictly positive, since \((z^2+x^2)^2+16c^2\ge8c(z^2+x^2)>8c|z^2-x^2|\). Hence the pairwise gcd divides \(\operatorname{rad}(2xz(z^2+x^2)B)\), again bounded by \(C_cH^8\). The private-prime argument therefore holds with arbitrary compatible sign choices, not just a common sign.

For a fully unconditional finite example, \(2^{17}+3=5^2\cdot7^2\cdot107\). The four actual factors \(x=5,7,25,49\) have squarefree discriminant parts respectively
\[
171872097=3\cdot193\cdot296843,\qquad
87721953=3\cdot11\cdot83\cdot32027,\qquad
6937953=3\cdot11\cdot210241,\qquad
1855041=3\cdot618347.
\]
All indicated odd factors are distinct primes except for the displayed shared factors, and each factor's product of pairwise gcds with the other three is respectively \(27,297,297,27\). Thus these four actual projections have independent squareclasses and compositum of exact degree 16. This is an example exhibiting actual primes at depth two, not excluding them.
