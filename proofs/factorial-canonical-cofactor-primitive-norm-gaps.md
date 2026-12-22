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


## 6. Actual split-owner ideal classes: order and maximal-ring bounds

The displayed norm form also has the exact identity
\[
 (a,b)=(u x+M y,\ x+uQy),\qquad
 D(a,b)=s(x^2-MQy^2).                              \tag{5}
\]
The coefficient matrix of (5) has determinant \(u^2Q-M=s=\pm1\), so it is an integral bijection preserving primitivity. Thus every primitive norm in the quadratic order
\[
 \mathcal O=\mathbb Z[\sqrt{MQ}]
\]
of absolute value below \(B_s\) has absolute value \(1\) or \(Q\).

Choose any set of fully removed even-depth exterior owners of the normalized factorial \(S=M+s\): that is, choose an odd prime \(p\) among these owners with exact valuation \(2k\ge2\) in \(S\), include \(p^k\) in \(u\), and ensure \(p\nmid Q=S/u^2\). More than one such owner may be included. Then \(p\nmid MQ\). Suppose \(p\) splits in the quadratic field of \(MQ\). Since \(p\) is odd and \(p\nmid MQ\), it is prime to the discriminant of \(\mathcal O\); its two prime ideals in \(\mathcal O\) are distinct invertible ideals of norm \(p\), with product \((p)\). Let \(\mathfrak p\) denote one of them, and let \(r_{\mathcal O}\) be its order in the group of invertible ideal classes of \(\mathcal O\).

If \(\mathfrak p^{r_{\mathcal O}}=(\gamma)\), then \(\gamma=x+y\sqrt{MQ}\in\mathcal O\) has absolute norm \(p^{r_{\mathcal O}}\). Its coefficients are primitive: a prime dividing both would have to be \(p\) by the norm, but divisibility by the rational integer \(p\) contributes both distinct oriented prime ideals, contradicting the pure ideal power. Applying (5) and the primitive gap, neither exceptional absolute norm \(1\) nor \(Q\) can be this positive power of \(p\). Hence
\[
 p^{r_{\mathcal O}}\ge B_s,\qquad
 r_{\mathcal O}\ge\frac{\log B_s}{\log p}.          \tag{6}
\]
This is a class-order bound in the indicated possibly nonmaximal quadratic order, without a generic maximal-order identification.

For several distinct such removed split owners \(p_i\), choose orientations \(\mathfrak p_i\). Any nontrivial integral relation among their ideal classes, \(\prod \mathfrak p_i^{r_i}\) principal as a fractional ideal, satisfies
\[
 \sum_i |r_i|\log p_i\ge\log B_s.                 \tag{7}
\]
To see this, replace every negative exponent by a positive exponent of the conjugate prime ideal, using \(\mathfrak p_i\overline{\mathfrak p_i}=(p_i)\). The resulting integral ideal is principal and pure at each of its rational prime factors. Its generator is again primitive by the same argument, and its norm has absolute value \(\prod p_i^{|r_i|}>1\), coprime to \(Q\). Apply the primitive gap. In particular any integer box of exponent vectors whose pairwise weighted absolute differences are strictly below \(\log B_s\) maps injectively to the ideal class group. At one fixed bounded-exponent polynomial-height owner \(p\), with \(u=p^k\), (6) is \(r_{\mathcal O}\ge (1-o(1))\log M/\log p\).

There is also a weaker, sometimes useful unconditional bound in the **maximal** integer ring. Write \(MQ=d t^2\) with \(d>1\) squarefree, put \(K=\mathbb Q(\sqrt d)\) and let \(r_K\) be the class order of the chosen split prime above \(p\) in the maximal ring \(\mathcal O_K\). If \(\mathfrak p_K^{r_K}=(\gamma)\), write \(\gamma=(x+y\sqrt d)/2\) with integers \(x,y\). The algebraic integer
\[
 \beta=2t\gamma=t x+y\sqrt{MQ}
\]
belongs to the explicit order \(\mathcal O\) and has absolute norm \(4t^2 p^{r_K}\). Divide its two integral coefficients by their positive gcd \(g\). Since \(p\) is odd and \(p\nmid MQ\), it does not divide \(2t\). If \(p\mid g\), then \(\beta\in p\mathcal O_K\), so its maximal-ring ideal would contain both prime orientations above \(p\), impossible for \(2t\gamma\). Thus \(p\nmid g\), and the resulting primitive element of \(\mathcal O\) retains the factor \(p^{r_K}\) in its norm. By (5) and the primitive gap, its norm, which is neither of the exceptional absolute values \(1,Q\), has absolute size at least \(B_s\). In particular
\[
 4t^2 p^{r_K}\ge B_s,\qquad
 r_K\ge\frac{\log(B_s/(4t^2))}{\log p}.            \tag{8}
\]
The latter bound can be trivial for large \(t\); it does not assert that the order bound (6) holds in the maximal ring. The joint version of (8) replaces \(r_K\log p\) by \(\sum_i |r_i|\log p_i\) for a nontrivial relation among the maximal-ring classes of any such distinct split removed primes. The proof is the same: conjugate the negative exponents to get a pure integral ideal, multiply its generator by \(2t\), and note that no prime in the relation divides the common coefficient gcd.

To evaluate (8) in the actual factorial setting, let \(v^2\) be the largest square divisor of \(Q\), and write \(\operatorname{sf}(M)\) for the squarefree *parity* kernel of \(M\). Since \(\gcd(M,Q)=1\),
\[
 t^2=\frac{M}{\operatorname{sf}(M)}\,v^2,\qquad
 \frac{B_s}{4t^2}
 =\frac{((2u-1)Q-s)\operatorname{sf}(M)}{4Mv^2}.
\]
For fixed \(c\), the prime number theorem gives
\[
 \log\operatorname{sf}(n!/|c|)=(\log2+o(1))n.
\]
For clarity, primes above \(\sqrt n\) have odd valuation in \(n!\) precisely on the intervals \((n/(2j),\,n/(2j-1)]\), \(j\ge1\). Summing the Chebyshev prime weights for the first \(J\) intervals gives \(n\sum_{j=1}^J(1/(2j-1)-1/(2j))+o_J(n)\); the remaining primes contribute \(O(n/J)\). Let \(J\) tend to infinity to get the alternating harmonic sum \(\log2\). Dividing by the fixed integer \(|c|\) affects only a bounded logarithmic weight.

Consequently (8) implies
\[
 r_K\log p\ \ge\ (\log2+o(1))n-\log u-2\log v-O(1). \tag{9}
\]
Here the last constants follow from \(Q=(M+s)/u^2\), \(u\ge2\), \(Q\ge1\), so \(B_s/(4t^2)\) is bounded above and below by absolute positive constants times \(\operatorname{sf}(M)/(u v^2)\). In particular, at a sole exact-depth-two exterior owner of polynomial height \(p\le n^A\), take \(u=p\) and assume the remaining cofactor \(Q\) is squarefree (so \(v=1\)). If this owner splits, its maximal-ring ideal class order satisfies the unconditional bound
\[
 r_K\ge\frac{(\log2-o(1))n}{\log p}
 \ge\left(\frac{\log2}{A}-o(1)\right)\frac{n}{\log n}.
\]
The same conclusion in the first inequality holds when \(\log u+2\log v=o(n)\). This is a restriction on the ideal classes attached to actual split exterior owners, not a proof eliminating them. Inert primes are not assigned split orientations by this argument, and a large remaining square part may make (9) trivial.


## 7. A real split companion for every fully removed even-depth owner (checked abc)

The maximal-class restriction can be made unconditional on the *splitting* of the original canonical field, and does not need the original remaining cofactor to be squarefree, if the named checked rational abc theorem is used. The field in this extension is a companion constructed from the same actual value, not the original \(\mathbb Q(\sqrt{MQ})\).

Fix \(c\ne0\), put \(F=n!/|c|\), \(s=\operatorname{sgn}c\), and let \(S=F+s\). For sufficiently large \(n\) these are integers. Let \(p>n\) be an actual exterior owner of exact even depth \(2k\ge2\), and write \(u=p^k\), \(S=u^2 Q\), \(p\nmid Q\). Set \(L=\log F\). Choose an integer \(d>1\), prime to \(p\), as follows: use \(d=4\) if \((-sQ/p)=1\), and a quadratic nonresidue \(2\le d<p\) otherwise. Then define
\[
                  Q'=dQ,\qquad M'=dS-s=dF+(d-1)s .
\]
These satisfy \(M'+s=u^2 Q'\), \(\gcd(M',Q')=1\), \(p\nmid M'Q'\) and
\[
                     (M'Q'/p)=(-sdQ/p)=1.
\]
Thus the actual \(p\) splits in the real quadratic companion \(K'=\mathbb Q(\sqrt{M'Q'})\). It is an exact canonical pair to which the preceding maximal-ring bound (8) applies.

The external input is the same [kernel-verified rational abc inequality](https://math.mit.edu/~drew/alpoge-anon-claude/) used in the [pointwise factorial radical-deficit note](factorial-radical-deficit-checked-abc.md). Its fixed-shift consequence is \(\log(S/\operatorname{rad}S)=o(L)\), so \(\log u=o(L)\), \(\log p=o(L)\) and consequently \(\log d=o(L)\), uniformly over all actual even-depth exterior owners. If \(v^2\) is the largest square divisor of \(Q'\), the elementary valuation inequalities give
\[
 2\log v\le2\log(Q'/\operatorname{rad}Q')
            \le2\log(S/\operatorname{rad}S)+2\log d=o(L).
\]
Unlike the original smooth factorial backbone, the companion \(M'\) has a large squarefree parity kernel. Indeed apply abc to \(dF+(d-1)s=M'\), dividing by any common gcd. The gcd divides \(d-1\) with logarithm \(o(L)\). Also \(\log\operatorname{rad}(dF)\le\log d+\vartheta(n)=o(L)\) and \(\log\operatorname{rad}(d-1)=o(L)\). The primitive triple's height logarithm is \((1+o(1))L\); first using arbitrary fixed abc exponent increment and then taking the limit gives \(\log\operatorname{rad}(M')\ge(1-o(1))L\) uniformly. Since \(\log M'=(1+o(1))L\) and \(\operatorname{sf}(M')\ge\operatorname{rad}(M')^2/M'\), we have \(\log\operatorname{sf}(M')=(1+o(1))L\).

Applying (8) with \(M',Q'\) (and the same \(u\)) gives, for either split orientation in the maximal ring of the companion,
\[
                  \operatorname{ord}_{\mathrm{Cl}(K')}[\mathfrak p]
                    \ \ge\ \frac{\log\operatorname{sf}(M')-\log u-2\log v-O(1)}
                                      {\log p}
                    \ \ge\ (1-o(1))\frac{\log F}{\log p}.
\]
In the first inequality use \(B_s'=(2u-1)Q'-s\) and the identity preceding (9) with the coprime pair \(M',Q'\). This class order tends to infinity uniformly, and is at least \((1/A-o(1))n\) for \(p\le n^A\). It covers each actual fully removed even-depth exterior owner, whether split or inert in the original canonical field, and requires no restriction on other repeated factors of \(S\). The cost is the choice of companion field and the stated external abc input. If a depth is odd, its prime cannot be fully removed by \(u^2\) and this particular construction does not assert a split companion of the same kind.

This is still a class-order constraint on a genuine hypothetical or actual square owner, not its exclusion.
