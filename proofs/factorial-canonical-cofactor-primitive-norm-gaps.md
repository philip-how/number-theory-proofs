# Sharp primitive norm gaps and exact continued fractions at an actual factorial square divisor

AI-assisted proof note, 22 December 2026. In the factorial application this elementary canonical quotient-form theorem holds at every actual exterior square divisor, not just a typical prime or moving shift. It does not establish that such a divisor cannot occur. No priority claim is made for the classical near-square continued-fraction calculations.

The related [cofactor approximation and moving-twist theorem](factorial-cofactor-roth-vojta.md) distinguishes the canonical consecutive-product field from other twists by checked Vojta and abc inputs; the exact norm spectrum below requires neither input. The [transformed near-square regulator theorem](near-square-quadratic-regulator-and-actual-quotient-norm.md) concerns different fields and oriented prime ideals.

## 1. Statement

Let \(M\ge 2\) be an integer, \(s\in\{1,-1\}\), and suppose
\[
 S=M+s=u^2 Q,\qquad u\ge2,\quad Q\ge1
\]
with integers \(u,Q\). Define the indefinite integral form
\[
 D(a,b)=Q a^2-M b^2,\qquad B_s=(2u-1)Q-s.
\]
For a primitive pair \((a,b)\in\mathbb Z^2\), meaning \(\gcd(a,b)=1\), if
\[
 |D(a,b)|<B_s,
\]
then the only possible values are \(D(a,b)=s\) and \(D(a,b)=Q\). More precisely, every such pair belongs to one of the two indicated types of integral orbit:
\[
 (\pm u,\pm1),\qquad (\pm1,0),
\]
under powers (positive or negative) of
\[
 T=\begin{pmatrix}M+S&2uM\\2uQ&M+S\end{pmatrix}\in\mathrm{SL}_2(\mathbb Z).
\]
Signs are independent. The first type has norm \(s\) and \(u\mid a\); the second has norm \(Q\) and \(u\nmid a\). When \(s=Q=1\) the two types have equal norm but remain distinguished by the divisibility of \(a\). The bound \(B_s\) is sharp: the primitive pair \((u-1,1)\) has norm \(-B_s\), distinct from the two indicated values.

In particular, even without primitivity,
\[
 0<|Q a^2-M b^2|<Q
 \quad\Longrightarrow\quad
 D(a,b)=s d^2\ \text{for an integer }d,\qquad u\mid a.
\]
More generally below \(B_s\) each nonzero value is a positive-square multiple of one of the two exceptional primitive values described above.

For a fixed nonzero signed squarefree shift \(c\) and sufficiently large \(n\), put \(M=n!/|c|\), \(s=\operatorname{sgn}c\). Then \(n!+c=|c|(M+s)\). If \(u^2\mid (n!+c)/|c|\) is any actual square divisor, the theorem applies to its true quotient \(Q\). In particular one may take \(u=p\) for an exterior prime-square owner \(p>n\). The first nonexceptional primitive norm then has absolute size
\[
 B_s=(2p-1)\frac{n!+c}{|c|p^2}-s,
\]
of order \(n!/p\). There is no upper bound on the size of \(a,b\), or on \(u\), other than \(u^2\mid S\).

## 2. Integral balancing

The product \(MS\) is nonsquare: its consecutive positive factors are coprime, and two distinct positive consecutive squares do not exist. Thus \(MQ\) is nonsquare as well. Consequently \(D(a,b)\ne0\) for a nonzero pair.

Set
\[
 z=a\sqrt Q+b\sqrt M,\quad z'=a\sqrt Q-b\sqrt M,\quad zz'=D,\qquad
 \varepsilon=(\sqrt M+\sqrt S)^2=M+S+2u\sqrt{MQ}>1.
\]
Multiplication of \(z\) by \(\varepsilon\) acts on \((a,b)\) by the displayed matrix \(T\). Its determinant is \((M+S)^2-4MS=1\). The conjugate second embedding is multiplied by \(\varepsilon^{-1}\). These operations preserve the norm and primitivity. Also \(M+S\equiv -s\bmod u\), so they preserve the condition \(u\mid a\) in both directions.

Write \(d=|D|>0\). By changing the overall sign and multiplying by a suitable integral power of \(\varepsilon\), reduce to
\[
 \sqrt{d/\varepsilon}\le z<\sqrt{d\varepsilon},\qquad z>0.
\]
The new pair is still integral and has the same norm. Here
\[
 \sqrt\varepsilon+1/\sqrt\varepsilon=2\sqrt{\max(M,S)},\qquad
 \sqrt\varepsilon-1/\sqrt\varepsilon=2\sqrt{\min(M,S)}.
\]
From \(2b\sqrt M=z-D/z\) and the balanced interval, one obtains
\[
 b^2\le
 \begin{cases}
 d,&\operatorname{sgn}D=s,\\
 dS/M,&\operatorname{sgn}D=-s.
 \end{cases}                                      \tag{1}
\]
For example when \(s=1,D>0\), the difference \(|z-d/z|\) is at most \(\sqrt d(\sqrt\varepsilon-1/\sqrt\varepsilon)=2\sqrt{dM}\); when \(s=1,D<0\) use the corresponding sum and \(\sqrt{\max(M,S)}=\sqrt S\). When \(s=-1\) the roles of the sum and difference reverse. This proves (1) for both signs.

Write \(L=a^2-u^2 b^2\). The exact representation is
\[
 D=QL+s b^2.                                      \tag{2}
\]
In the same-sign case (1) gives \(|L|=(d-b^2)/Q\le d/Q\); in the opposite-sign case \(|L|=(d+b^2)/Q\le(2+1/M)d/Q\).

## 3. The sharp gap

Suppose the pair is primitive and \(d<B_s\).

If \(b=0\), primitivity gives \(a=\pm1\), hence norm \(Q\). If \(L=0\), then \(a=\pm u b\); primitivity gives \(|b|=1\), hence norm \(s\). It remains to exclude \(bL\ne0\).

For integers \(A=|a|\), \(w=u|b|\ge2\), the smallest nonzero value of \(|A^2-w^2|\) is \(2w-1\). Thus
\[
 |L|\ge2u|b|-1.                                   \tag{3}
\]
We claim \(|L|<4u-2\). In the same-sign case this follows at once from \(d/Q\le B_s/Q\) and \(u\ge2\). In the opposite-sign case with \(s=1\), note that \(B_s=(2u-1)Q-1<M=u^2Q-1\). Therefore (1) and the integer nature of \(b^2,d\) give \(b^2\le d\). Since \(d<B_s<(2u-1)Q\), we have \(|L|\le2d/Q<4u-2\). In the opposite-sign case with \(s=-1\), (1) gives \(b^2\le dS/M<d\), and \(d<B_s=(2u-1)Q+1\) gives \(d\le(2u-1)Q\) because \(d\) is integral. Hence again \(|L|<2d/Q\le4u-2\).

Combining with (3) forces \(|b|=1\). Then if \(L<0\), its magnitude is at least \(2u-1\), and if \(L>0\), it is at least \(2u+1\). Formula (2) gives respectively
\[
 |D|\ge(2u-1)Q-s=B_s,\qquad
 |D|\ge(2u+1)Q+s\ge B_s,
\]
the latter comparison using \(Q\ge1\). Both contradict the assumed strict cutoff. This proves the complete primitive orbit classification; applying the balancing matrix in reverse gives the original pair. At \((u-1,1)\), the lower negative value is attained exactly.

To obtain the nonprimitive statements, divide the pair by its positive gcd. Its norm divides by the square of that gcd, so the primitive theorem applies. In particular the second type cannot occur when \(0<|D|<Q\), and divisibility by \(u\) is inherited from the first type.

## 4. A sparse spectrum beyond the sharp gap

The same proof gives a finite explicit inventory of all primitive norm values of size at most \(H=C uQ\), for any real \(C\ge1\), uniformly in the underlying factorial and divisor. There are \(O(C\log(2C))\) possible primitive orbit representatives, with an absolute implied constant; in particular no denominator cap is involved.

Indeed take the balanced representative. The cases \(b=0\) or \(L=0\) give the two special types. Otherwise (1)--(3) give
\[
 B=|b|\le\frac{(2+1/M)H/Q+1}{2u}=O(C),\qquad
 |t|=\big||a|-u B\big|\le\frac{|L|}{uB}=O(C/B).
\]
Consequently every remaining value is obtained from a pair of integers \(B\ge1,t\ne0\), with \(uB+t\ge0\) and \(\gcd(t,B)=1\), in these bounds:
\[
 D=Q(2uBt+t^2)+s B^2.
\]
Summing the \(O(C/B)\) choices over \(1\le B=O(C)\) proves the stated size bound; the finitely many possible signs affect only an absolute factor. Conversely each listed pair represents the displayed integer, so testing its size and primitivity is an exact finite inventory of possible values. The bounded representatives need not all lie in the balanced interval; this causes no problem for the inventory or its upper bound.

## 5. Exact continued fractions and rational gaps

The canonical quotient ratio is
\[
 \alpha=\sqrt{\frac M Q}=\sqrt{u^2-\frac{s}{Q}}.
\]
It is irrational by the nonsquare observation in §2. Its ordinary simple continued fraction has the following explicit periodic expansion:
\[
\begin{array}{c|c}
s=-1 &[u;\overline{2uQ,\,2u}]\\
s=1  &[u-1;\overline{1,\,2uQ-2,\,1,\,2u-2}].
\end{array}
\]
The displayed blocks are periods, not necessarily minimal (in particular the second may shorten for \(Q=1\)). For the minus sign, \(\alpha-u=1/[Q(\alpha+u)]\), so the successive complete quotients cycle between \(Q(\alpha+u)\) and \(\alpha+u\). For the plus sign put \(\delta=u-\alpha=1/[Q(u+\alpha)]\). It belongs to \((0,1/2)\), as does \(Q\delta\). The complete quotients cycle through
\[
 \frac1{1-\delta},\quad \frac1{\delta}-1,\quad
 \frac1{1-Q\delta},\quad \frac1{Q\delta}-1.
\]
Their integer parts are precisely \(1,2uQ-2,1,2u-2\).

For any positive reduced rational \(a/b\) with \(b>0\) outside the two exceptional primitive matrix orbits, the sharp norm bound gives
\[
 \left|\alpha-\frac ab\right|
 \ge\frac{2u-1-s/Q}{b^2(\alpha+a/b)}.               \tag{4}
\]
For \(u>2\), in particular every reduced positive approximation satisfying
\[
 \left|\alpha-\frac ab\right|<\frac{1-2/u}{b^2}
\]
must be in one of the two exact orbits (both identified independently of the denominator). Indeed this approximation would give \(\alpha+a/b<2u+1+1/u\); the ratio of the numerator of (4) to this last bound is at least \((2u-2)/(2u+1+1/u)>1-2/u\). Thus (4) contradicts the proposed approximation unless it is exceptional. At the true exterior owner \(u=p\to\infty\), the nonexceptional approximation constant approaches one.

The exceptional orbit of norm \(s\) is present by construction at an actual square divisor. No assertion here rules out that orbit, nor rules out the actual isolated square owner that supplied \(u\).
