# Polynomial Pell equations and regulators at factorial arguments

AI-assisted proof note, 22 December 2026. The proof uses checked [truncated Vojta](https://math.mit.edu/~drew/vojta/) and [sharp higher abc, in its three-term fixed-field case](https://math.mit.edu/~drew/abc/#sharphigherabc). The applications here are not Lean formalizations. The terminology of polynomial Pell equations is classical; see, for example, [Zannier's treatment](https://ricerca.sns.it/retrieve/fd4a200f-a31e-49ca-b8d7-8efb5cf31/1-s2.0-S0723086917300609-main.pdf). The classification below concerns specialization at factorial arguments.

## The dichotomy

Let \(f\in\mathbb Z[T]\) be squarefree, nonconstant, with positive leading coefficient. Exclude only the case of a constant multiple of \(T\). At \(x=n!\), put \(f(x)=r_n^2 A_n\) with \(A_n\) positive squarefree and \(r_n>0\). Then \(A_n\to\infty\). Precisely one of the following cases holds.

1. There is no pair \(V,W\in\mathbb Q[T]\) with \(W\ne0\),
   \[
   V^2-fW^2=\pm1,\qquad 2V(0)\in\mathbb Z .
   \]
   Then \(\operatorname{Reg}(\mathbb Q(\sqrt{f(n!)}))/\log(n!)\to\infty\).
2. There is such a pair. Normalize a polynomial unit on the positive real branch at infinity to be positive and growing, and choose the smallest possible degree of \(V\) among the indicated pairs. The normalized unit of that degree is unique. For all sufficiently large \(n\) its specialization
   \[
    V(n!)+r_n W(n!)\sqrt{A_n}
   \]
   is the fundamental unit greater than one in the **maximal** integer ring, allowing either norm. In particular the regulator is \((\deg V)\log(n!)+O(1)\).

For example all odd-degree \(f\) in the stated range fall in the first case, since the degrees in a nonconstant polynomial Pell identity cannot balance. In contrast \(f(T)=(T+a)(T+a+2)\) has \(V=T+a+1,\ W=1\), so for integer \(a\) it is in the second case. Squarefreeness here means squarefreeness as a polynomial, not that its specialized values are squarefree.

## 1. A graph estimate with finitely many exceptions

For any fixed positive-leading nonconstant polynomial \(g\in\mathbb Z[T]\), write \(m=\deg g\). For \(x=n!\) and \(y=Y/U>0\) in lowest terms with \(y\asymp g(x)\), the [resolved-surface argument for a cofactor power](factorial-cofactor-roth-vojta.md) generalizes to the graph \(y=g(x)\). For every fixed \(\eta>0\), all such points with \(y\ne g(x)\) satisfy
\[
\log\frac{y}{|y-g(x)|}
 \le \log\operatorname{rad}(YU)+\eta\bigl(\log x+h(y)\bigr)+O_\eta(1)+O(n)
\]
unless \(y=G(x)\) for one of finitely many fixed rational functions \(G\in\mathbb Q(T)\). We give the details needed for this generalization.

Over a fixed splitting field of \(g\), take the reduced boundary of \(\mathbb P^1_x\times\mathbb P^1_y\) consisting of both axes \(0,\infty\) in each coordinate and the graph. Before resolution the log canonical class is \((m,1)\). At infinity the graph has equation \(1/y=a (1/x)^m(1+O(1/x))\) with \(a\ne0\); the \(m\) triple-point blowups give normalized archimedean correction \(m\log x+O(1)\), with no finite infinity correction since \(x\) is integral. At a finite root \(\xi\) of multiplicity \(b\), set the local coordinate to \(x-\xi\) and absorb the local unit in the graph equation into \(y\). The resolution at \((\xi,0)\) gives a correction at each good finite prime bounded by
\[
T_{\mathfrak p}=\min\{b\,v_{\mathfrak p}(x-\xi),v_{\mathfrak p}(y)\}
\]
if both valuations are positive, and zero otherwise. Indeed the first center has two branches (or three if \(\xi=0\) is also a vertical boundary), and the later centers have three; summing the min-valuations of the center ideals gives at most the displayed bound. The roots have disjoint reductions outside fixed primes. At the finitely many other primes the same bound holds up to a fixed additive error: positive approach to two different roots is bounded by the valuation of their fixed nonzero difference, and the other root factors and the leading coefficient contribute only bounded corrections when one root is approached more closely. Thus the lifted log canonical height is at least
\[
h(y)-\frac{1}{[E:\mathbb Q]}\sum_{\mathfrak p}T_{\mathfrak p}\log N\mathfrak p-O(1)
\]
over the fixed splitting field \(E\).

With \(\Delta=Y-Ug(x)\), each positive \(T_{\mathfrak p}\) is bounded by \(v_{\mathfrak p}(\Delta)\), up to the same fixed error at model primes, and its underlying prime already occurs in \(Y\). Strip these amounts from the norm of \(\Delta\) when bounding the truncated count, which counts the support only once. This gives
\[
N_D^{(1)}
 \le \log\operatorname{rad}(xYU)+\log|\Delta|
       -\frac{1}{[E:\mathbb Q]}\sum_{\mathfrak p}T_{\mathfrak p}\log N\mathfrak p+O(1).
\]
Using \(\log|\Delta|=h(y)-\log y+\log|y-g(x)|\) for large \(x\), the claimed estimate follows from checked Vojta with the pullback of the big bidegree \((1,1)\) height and degree one over \(E\). The constants depend on the fixed graph and chosen \(\eta\).

The exceptional closed set projects to finitely many algebraic curves and points. The [factorial curve argument](factorial-cofactor-roth-vojta.md#3-eliminating-the-exceptional-curves), marking only zeros and poles of \(x\) on each normalization, turns any curve meeting infinitely many such rational points into a graph of a fixed rational function of \(x\). Thus it makes no assumption on the denominator of \(y\). In the genus-zero two-point case the degree of the \(x\)-map is one by a prime \(\ell\in(n/2,n]\), and rational values at infinitely many rational \(x\) make the resulting graph rational over \(\mathbb Q\).

## 2. Radical control and fixed-function rigidity

Put \(F=\log x\) for \(x=n!\). If \(f(0)\ne0\), checked three-term abc in a fixed splitting field makes each nonzero-root factor \(x-\xi\) have normalized log radical at least \(F-o(F)\). Their prime supports are disjoint off fixed primes, and their total log norm is \((\deg f)F+O(1)\). Thus the powerful part of \(f(x)\) has log size \(o(F)\), and \(\log A_n=(\deg f+o(1))F\). If \(f(0)=0\), write \(f=x f_1\), where \(f_1(0)\ne0\) and \(f_1\) is nonconstant. The same argument controls its powerful part; small primes shared with \(x\) can only divide \(f_1(0)\), and at each of them \(v_p(f_1(n!))=v_p(f_1(0))\) eventually. Consequently in both cases
\[
 \log A_n\gg F,\qquad \log\operatorname{rad}(r_n)=o(F).
\]

We also use this consequence of [fixed-function rigidity](factorial-cofactor-roth-vojta.md#3-eliminating-the-exceptional-curves): if \(G\in\mathbb Q(T)^\times\) takes rational square values at infinitely many \(x=n!\), then \(G\) is a square in \(\mathbb Q(T)\). At zero, a prime in \((n/2,n]\) outside fixed support forces an even order. At any other finite zero or pole \(\xi\), an odd order would force even positive valuations of \(x-\xi\) outside fixed primes, contradicting its \(F-o(F)\) normalized radical from three-term abc over a fixed field. Thus \(G\) is a constant times a rational-function square, and one nonzero rational square specialization makes the constant a square. For \(-G\) the argument applies without change when the values are negatives of squares.

## 3. From small arithmetic units to polynomial units

Suppose there are infinitely many rows on which the maximal-order regulator is \(O(F)\). Write the fundamental unit as \((v+u\sqrt A)/2\), with \(A=A_n\), \(u,v\) integers, positive for large rows, \(v^2-Au^2=4\sigma\), \(\sigma=\pm1\). The bound on its logarithm implies \(u\le x^C\) for a fixed \(C\). Take \(r=r_n\) and
\[
 y=r^2(v/u)^2,\qquad y-f(x)=4\sigma(r/u)^2 .
\]
Then \(y\asymp f(x)\), and with \(y=Y/U\) reduced,
\[
\begin{aligned}
\log\frac{y}{|y-f(x)|}&=\log A+2\log u+O(1),\\
\log\operatorname{rad}(YU)&\le\log\operatorname{rad}(r)+\log(vu)
      \le \tfrac12\log A+2\log u+o(F).
\end{aligned}
\]
Their difference is at least a fixed positive multiple of \(F\), by §2, whereas \(h(y)=O_C(F)\). Choose \(\eta\) sufficiently small in §1. Every such point for large \(n\) lies on one of a fixed finite list of curves. Along one infinite branch \(y=G(x)\), with \(\sigma\) fixed, both \(G(x)\) and \(\sigma(G(x)-f(x))\) are squares. Section 2 yields \(G=S^2\) and \(G-f=\sigma\,T^2\) in \(\mathbb Q(x)\) with \(S,T\ne0\). Then
\[
 V=S/T,\qquad W=1/T,\qquad V^2-fW^2=\sigma .
\]
At those factorial arguments \(V(x)=\pm v/2\), so \(2V(x)\) is integral. A fixed rational function that takes integer values at infinitely many unbounded integers is a polynomial: after writing it with relatively prime integral numerator and denominator polynomials, the evaluated gcd is bounded by their fixed Bezout resultant, so a growing nonconstant denominator is impossible. Hence \(V\) is polynomial. The identity \(f=T^2(V^2-\sigma)\) and squarefreeness of \(f\) prohibit any finite zero of \(T\); thus \(W=1/T\) is polynomial as well. Finally \(2V(0)\in\mathbb Z\), because all fixed coefficient denominators divide sufficiently large factorials and \(2V(n!)-2V(0)\) is then integral. This proves necessity and shows that under any fixed regulator bound the large-row units come from a finite list of such polynomial pairs.

## 4. Specialization and uniqueness

Conversely, a polynomial pair as in the theorem has \(2V(n!)\in\mathbb Z\) for all large \(n\). The value \(V(n!)+r W(n!)\sqrt A\) is in the real quadratic field and satisfies the monic polynomial with trace \(2V(n!)\) and norm \(\pm1\); it is therefore an algebraic integer unit of the maximal ring. Choose signs and inverse if necessary so it is positive and growing at the positive real branch. Its logarithm is \((\deg V)F+O(1)\).

For uniqueness at fixed degree, use the smooth projective curve \(Z^2=f(X)\). A polynomial unit of norm \(\pm1\) has divisor supported at the infinities, since its inverse is also regular on the affine curve. A nonconstant unit has a pole of order \(\deg V\) at the chosen infinity and a zero of the same order at the other; if there is only one infinity there can be no such unit. Two normalized units of equal degree therefore have the same divisor, so their ratio is constant. That constant is rational, positive, and has norm \(\pm1\), hence is \(1\). This proves uniqueness. A minimum-degree admissible unit provides a uniform polynomial bound for the arithmetic fundamental units. The necessity argument under that bound supplies a finite list of polynomial possibilities for them; all higher degrees eventually lose to the minimum, and the equal-degree possibility is unique. This proves eventual exact specialization and completes the dichotomy.


## 5. Two, four, and six consecutive shift factors

Write \(f_j(T)=\prod_{i=1}^j(T+i)\). For \(j=2\) the minimal admissible polynomial unit is
\((2T+3)+2\sqrt{f_2(T)}\); for \(j=4\) it is \((T^2+5T+5)+\sqrt{f_4(T)}\). In each case the norm is one and minimality follows from \(\deg V\ge \deg(f_j)/2\). Their maximal-order regulators at factorial arguments therefore equal respectively \(F+\log4+o(1)\) and \(2F+\log2+o(1)\).

For \(j=6\) the conclusion is different, even though the degree is even and the leading coefficient a square. Here is an explicit non-Pellian certificate. Center and scale the hyperelliptic curve to
\[
 Z^2=(Y^2-1)(Y^2-9)(Y^2-25).
\]
The map \(U=Y^{-2},\,V=Z/Y^3\) to the elliptic curve \(V^2=(1-U)(1-9U)(1-25U)\) takes its two infinities to \((0,1)\) and \((0,-1)\). With \(X=-225U,\ W=225V\) the elliptic equation becomes
\[
W^2=X^3+259X^2+7875X+50625,
\]
and the difference of the two images is \(2P\) for \(P=(0,225)\). The tangent slope at \(P\) is \(35/2\), giving \(X(2P)=189/4\). In the integral short model \(X'=9X+3\cdot259,\ W'=27W\), one gets \(X'(2P)=4809/4\), a noninteger, so \(2P\) is nontorsion by Lutz–Nagell. A polynomial Pell unit on the original curve would make a nonzero multiple of the difference of the infinities principal, and pushforward of principal divisors under this map would make a multiple of \(2P\) zero. Thus \(f_6\) is not Pellian. Its regulator at factorial arguments divided by \(F\) tends to infinity by the dichotomy.


In fact the sextic argument works for any six distinct integer shifts symmetric about a half-integer center. After scaling, replace \(1,3,5\) by distinct positive odd integers \(a,b,c\). Put \(S_1=a^2+b^2+c^2\), \(S_2=a^2b^2+a^2c^2+b^2c^2\), \(D=(abc)^2\). The same reciprocal elliptic model is \(W^2=X^3+S_2X^2+DS_1X+D^2\) with \(P=(0,D)\); the integral short-model \(X\)-coordinate of \(2P\) is \(9(S_1^2/4-S_2)+3S_2\), nonintegral because \(S_1\) is odd. Thus these sextics are all non-Pellian. For those in the scope above their factorial-specialization regulators are all superlogarithmic.


### Classification of the symmetric rational sextics

For distinct positive rational \(a,b,c\), the sextic
\[
f(Y)=(Y^2-a^2)(Y^2-b^2)(Y^2-c^2)
     =Y^6-S_1Y^4+S_2Y^2-D
\]
is Pellian over \(\mathbb Q\) exactly when one of \(a,b,c\) equals the sum of the other two, or their squares have this relation. Indeed the reciprocal elliptic quotient above has full rational two-torsion and \(P=(0,D)\) is twice a rational point: the line
\(W=(ab+ac+bc)X-D\) through \(-P\) leaves, after removing the root \(X=0\), the square factor \((X-abc(a+b+c))^2\) in the intersection equation. A polynomial Pell unit forces \(2P\), hence \(P\), to be torsion. By [Mazur's rational torsion theorem](https://www.numdam.org/article/PMIHES_1977__47__33_0.pdf), a nonzero point divisible by two in a rational torsion group with full rational two-torsion has order \(2,3\), or \(4\). The \(W\)-coordinate of \(P\) excludes order 2. The order-3 condition is \(X(2P)=0\), namely \(S_1^2=4S_2\), equivalent by factoring the usual triangle-area expression to the degenerate triangle case. The order-4 condition is \(W(2P)=0\); direct doubling gives
\[
 8W(2P)=\prod_{b_0\in\{a,b,c\}}(S_1-2b_0^2),
\]
so this is precisely the Pythagorean case.

The converse and minimal degrees are explicit. In the degenerate case use the norm-one pair
\[
 V=(Y^3-S_1Y/2)/(abc),\qquad W=1/(abc).
\]
In the Pythagorean case put \(m=D/S_1\) and take
\[
 V=(Y^4-S_1Y^2/2+m)/m,\qquad W=Y/m .
\]
These identities follow by squaring and comparing coefficients. Degree three is the lowest possible, and a cubic solution would force \(S_1^2=4S_2\) by comparison of the coefficients of \(Y^5,\ldots,Y^2\); thus the Pythagorean minimum is degree four.

For a translated sextic, apply the trace-admissibility test at the corresponding value of \(Y\) when the factorial input is zero. In fact the primitive growing polynomial unit already decides admissibility: all growing units are powers of it by their integer pole orders, and if its trace has negative valuation at a prime, the recurrence \(t_{j+2}=t_1t_{j+1}-\sigma t_j\) for traces of powers (norm \(\sigma=\pm1\)) gives \(v(t_j)=jv(t_1)<0\) for all \(j>0\). No power restores integrality. As an example \(a,b,c=3,4,5\) with \(Y=X+6\) has \(V(0)=13/2\), so the maximal-order regulator is eventually \(4F+O(1)\), even though the primitive polynomial unit has half-integral rather than integral \(V(0)\).
