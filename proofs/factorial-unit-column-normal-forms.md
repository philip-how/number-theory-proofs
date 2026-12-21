# Exact local normal forms for factorial unit columns

AI-assisted proof note, 22 December 2026. These are local results for the factorial with all factors divisible by \(p\) omitted, along a changing column parameter. The ordinary factorial \(n!\) for \(n<p\) sits at just one fixed parameter; none of the statements rules out a square divisor of a fixed \(n!+c\) at that parameter.

Let \(p\ge5\) be prime, \(0\le n<p\), and put
\[
U_p(M)=\prod_{1\le i\le M,\ p\nmid i}i,\quad
J(j)=(-1)^j U_p(n+jp)/n!,\quad
W=((p-1)!+1)/p,\quad
H_n^{(r)}=\sum_{a=1}^n a^{-r}.
\]
Here \(J(j)\in1+p\mathbb Z_p\) for \(j\ge0\) by Wilson. Write \(H_n=H_n^{(1)}\). This is a normalized disk of [Morita's \(p\)-adic gamma function](https://cir.nii.ac.jp/crid/1390853649532240000). We give elementary analytic proofs in the disk, including a complete quadratic-image statement in the stationary case.

## 1. An integral logarithmic expansion

Set \(S_m(j)=\sum_{0\le k<j}k^m\) for positive integers \(j\), viewed as a polynomial. In the restricted power series ring (coefficients tend to zero \(p\)-adically),
\[
\begin{aligned}
\log J(j)={}&j\log(1-pW)\\
 &+\sum_{m\ge1}\frac{(-1)^{m+1}p^m}{m}
       H_{p-1}^{(m)}S_m(j)
  +\sum_{m\ge1}\frac{(-1)^{m+1}p^m}{m}H_n^{(m)}j^m .
\end{aligned}
\]
For integer \(j\), split the product into \(j\) full blocks and one length-\(n\) block. A full block at index \(k\), after extracting \((p-1)!\), has factors \(1+pk/a\), \(1\le a<p\); the partial block has factors \(1+pj/a\), \(1\le a\le n\). Expanding their logarithms proves the formula. For convergence as a restricted series use
\[
S_m(j)=\sum_{r=0}^{m}\left\{\begin{matrix}m\\r\end{matrix}\right\}
               \frac{(j)_{\!r+1}}{r+1},
\]
where \((j)_{\!r+1}=j(j-1)\cdots(j-r)\) and the braces are Stirling numbers of the second kind. Every coefficient has valuation at least \(-\lfloor\log_p(m+1)\rfloor\). The factor \(p^m/m\) makes the terms tend to zero in the Gauss norm, uniformly on \(\mathbb Z_p\).

The full-block sum is in \(p^3\mathbb Z_p\langle j\rangle\). For \(m=1\), pairing \(a,p-a\) and using \(\sum_{a=1}^{p-1}a^{-2}\equiv0\bmod p\) gives \(p^2\mid H_{p-1}\) in \(\mathbb Z_p\). For \(m=2\) the latter sum supplies one factor \(p\). For \(m\ge3\), \(m-v_p(m)-\lfloor\log_p(m+1)\rfloor\ge3\), directly for \(m=3,4,5\) and from \(m-2\log_5(m+1)>3\) for \(m\ge6\). Thus
\[
\log J(j)
\equiv p(H_n-W)j-\frac{p^2}{2}\bigl(W^2j+H_n^{(2)}j^2\bigr)
\pmod{p^3}
\]
coefficientwise.

## 2. The linear and quadratic cases

If \(H_n-W\) is a unit, then \(\log J/p\) is a restricted power series congruent coefficientwise to a unit times \(j\). It is an isometric bijection of \(\mathbb Z_p\): the difference quotient is a unit for every distinct pair, and Hensel lifting solves each target. Thus \(J\) ranges bijectively over \(1+p\mathbb Z_p\) in the normalized column, and \(j\bmod p^{s-1}\) gives exactly all lifts modulo \(p^s\). Fixing the parity of integer \(j\) does not change the conclusion, since \(j=\varepsilon+2t\) is an isometry in the \(p\)-adic parameter \(t\).

Suppose \(H_n-W\equiv0\bmod p\). Put \(F=\log J/p^2\) and
\[
A=(H_n-W)/p-W^2/2,\qquad B=-H_n^{(2)}/2.
\]
Then \(F\equiv A j+B j^2\bmod p\). If \(B\equiv0\) and \(A\not\equiv0\), \(F\) is again an isometric bijection; only the extra leading digit of the logarithm is fixed. If \(B\) is a unit, \(F'\) has exactly one zero \(j_\ast\in\mathbb Z_p\), by its linear reduction and Hensel. Taylor expansion in the restricted algebra gives
\[
F(j_\ast+x)=F(j_\ast)+B x^2(1+pG(x)),\qquad G\in\mathbb Z_p\langle x\rangle .
\]
The binomial series gives \(\sqrt{1+pG(x)}\in1+p\mathbb Z_p\langle x\rangle\). Hence \(x\mapsto x\sqrt{1+pG(x)}\) is an isometric bijection (its difference quotient is \(1\bmod p\)). This proves the exact image
\[
F(\mathbb Z_p)=F(j_\ast)+B\{y^2:y\in\mathbb Z_p\}.
\]
In particular the entire image for \(U_p\), in a parity class, follows by exponentiating these logarithmic coordinates. For \(s\ge3\), in a full parity-fixed period in \(j\) of length \(p^{s-1}\), a target normalized logarithm modulo \(p^s\) has \(p\) times the number of roots of the corresponding square equation modulo \(p^{s-2}\), or zero if it fails the two leading digits. The number of distinct normalized values is
\[
1+\frac{p-1}{2}\sum_{r=0}^{\lfloor(s-3)/2\rfloor}p^{s-3-2r}.
\]
For example, \(p=7,n=2,s=4\) gives 22 values, with 21 of multiplicity 14 and one of multiplicity 49, also checked by direct modular products.

## 3. Polynomial normal forms at later regular orders

The following elementary device is useful even when the first reduced logarithm is not quadratic. If \(F\in\mathbb Z_p\langle j\rangle\) has a reduction whose derivative is not the zero polynomial, it is right equivalent, by an isometric change \(\phi(j)\equiv j\bmod p\) coefficientwise, to an ordinary polynomial of degree \(\deg\bar F\). Start with a polynomial lift \(P\) of \(\bar F\). At precision \(p^r\), write \(F\circ\phi=P+p^rE\). Divide \(\bar E\) by \(\overline{P'}\) over \(\mathbb F_p\), lift minus the quotient to \(u\), and replace \(\phi\) by \(\phi\circ(\mathrm{id}+p^r u)\). Taylor expansion modulo \(p^{r+1}\) leaves only the remainder of the division. Absorb \(p^r\) times that remainder into \(P\); its degree is less than \(\deg\overline{P'}\), so the degree and reduction of \(P\) do not change. The corrections converge in the restricted algebra, and the limiting \(\phi\) is an isometric bijection by its coefficientwise reduction to the identity. This gives an exact polynomial model, not just a congruence at one precision.

Let \(s\) be the smallest valuation of a coefficient of \(\log J\). It is finite: \(J(1)=-U_p(n+p)/n!\ne1\) and the logarithm is injective on \(1+p\mathbb Z_p\). If \(s\le p-3\), the reduction of \(\log J/p^s\) is a nonconstant polynomial of degree at most \(s\). Indeed for \(m<p-1\), the full harmonic sum in the block term contributes at least one extra factor \(p\), so its term of degree at most \(m+1\) has valuation at least \(m+1\); the partial block's degree \(m\) term has valuation at least \(m\). For \(m\ge p-1\), all terms have valuation at least \(p-2\): check \(m=p-1,p\) directly and use \(m-2\log_p(m+1)>p-2\) for \(m\ge p+1\). The constant term is zero and the reduction is nonzero by choice of \(s\). Its degree is less than \(p\), so the preceding change of variables applies.

For concreteness, when \(p\ge7\) and \(A\equiv B\equiv0\bmod p\), the reduction at order three can be written \(A_3j+B_3j^2+C_3j^3\), where, modulo \(p\), with \(L=H_{p-1}^{(2)}/p\),
\[
A_3=\frac{H_n-W-pW^2/2}{p^2}-\frac{W^3}{3}+\frac L6,\qquad
B_3=-\frac{H_n^{(2)}}{2p},\qquad
C_3=\frac{H_n^{(3)}}3-\frac L6 .
\]
In fact \(H_{p-1}/p^2\equiv-L/2\bmod p\), by pairing \(a,p-a\) to one more digit and \(\sum a^{-3}\equiv0\bmod p\). The order-three block contribution is \(-L(S_1+S_2)/2=-L(j^3-j)/6\), and the listed terms follow from the logarithms of the constant and partial blocks. Whenever that reduction is nonzero, the exact normal form has degree at most three.

The locations of the roots in these moving columns are not controlled relative to \(j=0\). In particular a bijective or quadratic column image is not an estimate for the original fixed-shift square-divisor fibre.


## 4. Marked origins and reflection

The polynomial reduction can always be made **pointed at the factorial origin**. In the inductive division of §3, divide instead by \(j\overline{P'}\), and choose the correction \(u\) to be minus \(j\) times its quotient. This still cancels precisely the quotient part of the error, now with the correction fixing zero exactly. The new remainder has degree less than \(\deg(j\overline{P'})\le \deg\bar F\), so there is no increase in the polynomial degree. At the limit \(\phi(0)=0\) and \(P(0)=F(0)\). More generally, for marked centers \(a_i\in\mathbb Z_p\) and positive integers \(m_i\), use \(B_0(j)=\prod_i(j-a_i)^{m_i}\) in place of \(j\). Corrections preserve the corresponding Taylor jets of the identity through order \(m_i-1\). The polynomial model has degree at most
\(\max(\deg\bar F,\deg B_0+\deg\overline{P'}-1)\).
These are exact equivalences, but they leave the constant value at any fixed marked origin unchanged rather than determining it from other data.

There is also an exact reflection of the columns. Put \(n'=p-1-n\). In the same logarithmic coordinates,
\[
J_n(j)J_{n'}(-j-1)=\frac{(-1)^{n+1}}{n!\,n'!},\qquad j\in\mathbb Z_p.
\]
For a direct proof, define \(G(x)=(-1)^{n+1}n!J_n(j)\) on \(x=n+1+pj\). On positive integers this is Morita's normalized product \((-1)^xU_p(x-1)\), so \(G(x+1)/G(x)=-x\) when \(x\) is a unit and \(-1\) otherwise; continuity gives this on every disk. Thus the quotient of successive values of \(G(x)G(1-x)\) is \(-1\) for a unit \(x\) and \(1\) otherwise. Its value at \(x=1\) is \(-1\), since the recurrence gives \(G(0)=1\). It consequently equals \((-1)^{n+1}\) on the disk \(x=n+1+pj\), first on integers and then everywhere. Expressing \(1-x\) in the complementary column proves the formula.

In particular for \(n=n'=(p-1)/2\), \(\log J_n(-1/2+x)-\log J_n(-1/2)\) is odd exactly. Its first nonzero reduced order therefore admits an odd polynomial normal form whenever the reduced derivative is nonzero: use the inductive proof with odd errors and divide by the even derivative, which gives an odd quotient and odd remainder. The corrections and limiting change are odd. There is no nondegenerate quadratic order at this midpoint.

For a reflected square test at unit shifts one can see the obstruction directly in the reflection formula. If \(n!+c\equiv0\bmod p^s\) with \(p\nmid c\), the complementary factorial equals the forced residue \((-1)^n/c\bmod p^s\) if and only if \(J_n(-1)\equiv1\bmod p^s\). In the nonstationary case this never occurs at \(s\ge2\). In the stationary nondegenerate case of §2, equality at \(s=3\) means \(A\equiv B\bmod p\). If this occurs, \(F\) has a unique zero \(j_1\equiv-1\bmod p\) in that residue disk, and
\[
v_p(J_n(-1)-1)=2+v_p(j_1+1).
\]
Indeed \(F'(-1)\) is a unit and the difference between \(F\) at two points in that disk has the valuation of their difference. This recovers the lifted reflected condition; it does not estimate how often such a condition or the original square divisor occurs.
