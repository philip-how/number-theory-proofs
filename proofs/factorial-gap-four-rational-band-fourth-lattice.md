# A wider rational-band exclusion for gap-four factorial square pairs

Fix two nonzero shifts; use \(A,B\) for the corresponding transfer constants as in the [fixed-gap note](factorial-near-endpoint-fixed-gap-power-owners.md#square-depth-at-gap-four-in-thin-quadratic-bands). For each fixed positive rational \(K\), a sufficiently small fixed constant \(\kappa>0\) gives the following exclusion for all sufficiently large complements \(s\):
\[
|s^2+5s+5-Kp|\le \kappa s^{9/5}
\]
cannot contain a shared actual prime-square owner at gap four, except possibly the exact opposite-sign branch \(s^2+5s+5=Kp\), \(B=-A\). In that branch \(K\) must be an odd integer for all sufficiently large primes. In particular \(K=4\) has no exception. This refines the \(7/4\) corridor; it does not treat arbitrary \(p\asymp s^2\), or isolated square divisors.

## Set-up and exact reductions

Use the variables of the \(7/4\) proof, writing \(u\) for the variable previously denoted \(u\) there, and \(V=K^2-5,\ J_0=4(A+B)/A,\ L=L_1\). Thus \(t=2s+5\), \(R=s^2+5s+5-Kp\), \(u=-b/(8AK)\), and the cubic in that proof applies. In this corridor \(t\asymp s\), \(|u|\ll 1+\kappa t^{4/5}\). Define
\[
E=L(t-3K)-2Ku^2-Vu,\qquad
d_0=(15-7K^2)/(4K),\qquad F=(u-d_0)E-2L^2+VL .
\]
Set
\[
\begin{aligned}
G&=-2K^3u^2+(4J_0-4K^2L+5V)u+5KL-KJ_0/2-2KL^2,\\
D_0&=V^2+2Kd_0V-J_0,\qquad \Lambda=5KV-d_0(5-6K^2),\\
v_1&=-4J_0-5V-K^2V-2K^3d_0,\qquad
v_2=-5K-4K^2d_0-3K^3-2KV,\\
v_3&=(4J_0+5V)d_0+KJ_0/2-K^2 E,\\
H_1&=v_1u^2+(2KL^2+v_2L+v_3)u-6K^2L^2-2KLE
                 +d_0(5KL-KJ_0/2-2KL^2).
\end{aligned}
\]
The cubic from the earlier proof, then the definition of \(F\), give the exact identities
\[
\begin{aligned}
(t+2K)E&=(4KL-2KV)u+(5-6K^2)L-J_0-G/t,\\
(t+2K)F&=D_0 u-8KL^2+\Lambda L-(2L-V)E+d_0J_0+H_1/t .
\end{aligned}
\tag{1}
\]
For the second, multiply the first by \(u-d_0\), subtract \((2L^2-VL)(t+2K)\), and use
\(2Ku^2=Lt-Vu-3KL-E\).
For \(x=\max(1,|u|)\), these equations and the prior elementary bound \(L=O(x^3/t)\) imply
\[
L=O(x^2/t),\qquad E=O(x/t+x^3/t^2),\qquad F=O(x/t+x^4/t^3).
\tag{2}
\]
For the first bound, isolate \(Lt^3\) in the cubic; all terms linear in \(L\), and the \(L^2\) term using the coarse bound, can be absorbed. The other two bounds follow from (1).

## The fourth lattice quantity

Put
\[
\beta=\frac{3}{8K},\quad
a_1=\frac{D_0}{2K},\quad
b_1=\frac{\Lambda-4KV+v_1/(2K)}{4K},\qquad
Z=(u-K)F+2LE+\beta E^2-a_1L-b_1E.
\]
All these expressions in the variables are on fixed rational lattices. The key further cancellation is
\[
(t+2K)Z=\frac{9K^2-5}{2}\frac{L^2u}{t}
                      +O(1+x+x^6/t^4).
\tag{3}
\]
Here is bookkeeping for (3). Expand its left side using (1), keeping the numerator contribution \([(u-K)H_1-(2L+\beta E-b_1)G]/t\) separate. In the remaining polynomial replace \(Eu=F+2L^2-VL+d_0E\). The terms not bounded by \(O(1+x+x^6/t^4)\) are
\[
-L^3+(5-3K^2)L^2-\frac{v_1}{2K}Lu+
   [2K-d_0/2+\beta(5-6K^2)]LE.
\]
In the separate numerator replace \(2Ku^2=Lt-Vu-3KL-E\). The terms \(v_1u^3/t\) and \(2KL^2u^2/t\) cancel the \(Lu\) and \(L^3\) terms. The \(L^2\) coefficient cancels using \(v_2=2KV\). What remains, apart from terms within the error by (2), is
\[
[3K/2-d_0/2+\beta(5-5K^2)]LE+[-V-2Kd_0]L^2u/t .
\]
For instance \(LF,L^3/t,LEu/t\) all lie within the stated error. Now \(LE=4KL^2u/t+O(1+x+x^6/t^4)\) by the first identity in (1), proving (3).

Taking \(\kappa\) sufficiently small makes \(|Z|\) smaller than its lattice gap, by (2)–(3); hence \(Z=0\). If \(|u|/t^{3/4}\to\infty\), then \(L\sim2Ku^2/t\) and the main term in (3) dominates the error: \(|u|^5/t^3\gg |u|\), and \(x^6/t^4=o(|u|^5/t^3)\). Its coefficient is nonzero for rational \(K\), a contradiction. If \(|u|/t^{3/4}\to0\), the bound for \(F\) gives \(F=0\). The following consequences of (1) give the \(7/4\) conclusion in that case. If \(|u|/t^{2/3}\to\infty\), the term \(-8KL^2\) dominates the second equation when \(F=0\). If \(|u|/t^{2/3}\to0\), \(E=0\) by (2) and the earlier cubic and lattice proof applies. At the intermediate scale \(E\) is bounded; if its fixed value is nonzero, \(F=0\) gives
\(u=(2L^2-VL)/E+d_0\). Dividing \(2Ku^2+Vu+E\) by \(L\) in the identity for \(t\), the remainder tending to zero forces \(E=(5/2)d_0(K^2-1)\). The coefficients of \(L^2,L\) in the second identity of (1) then give \(D_0=4KE\) and \(4J_0=V^2+KE\), respectively, using \(u^2/t=L/(2K)+O(1/L)\) and \(u/t=E/(4KL)+O(1/L^2)\). They imply \(507(K^2)^2-1310K^2+675=0\), impossible over the rationals since the discriminant is \(347200=1600\cdot217\). A fixed zero value of \(E\) is already covered by the cubic argument.

## The remaining transition

It remains to treat \(|u|\asymp t^{3/4}\). In this case \(F\) is bounded and cannot tend to zero, by the dominant \(-8KL^2/t\) in (1). Pass to a fixed nonzero value of \(F\) on its lattice. Then \(|E|\to\infty\) and \(L\asymp E^2\). Eliminating \(u\) between \(Z=0\) and the definition of \(F\) gives the exact quadratic
\[
2F L^2+(2E^2-a_1E-VF)L+\beta E^3-b_1E^2-(K-d_0)F E+F^2=0 .
\]
Its large branch is \(L=-E^2/F+mE+z+O(1/|E|)\) with fixed rational \(m,z\). The fixed lattice forces equality with this polynomial, and comparison of its coefficients yields
\[
a_1=F(2m-\beta),\quad b_1=F\beta m+V-2z,\quad
F=z(V-2z),\quad Fm=z(\beta z-(K-d_0)).
\tag{4}
\]
In particular \(z\ne0\). By \(Z=0\), \(u\) is a fixed rational polynomial in \(E\). From the definition of \(E\),
\[
t=(2Ku^2+Vu+3KL+E)/L.
\]
Divide its numerator by the quadratic \(L\) in \(\mathbb Q[E]\). The remainder divided by \(L\) tends to zero. The polynomial quotient is on a fixed rational lattice (as \(E\) is on one), and \(t\) is integral; hence the remainder polynomial vanishes identically.

Reducing \(u\) modulo \(L\) in \(Z=0\) and using (4) gives \(u\equiv R_0+E/z\), \(R_0=K-\beta z\). The linear remainder of \(2Ku^2+Vu+E\), multiplied by \(z\), is
\(4KR_0+V+z+2KFm/z=-V/2+z/4\); therefore \(z=2V\). Its constant remainder gives \(2KR_0^2+VR_0+2KF/z=0\), or
\[
9z^2+(-188K^2+60)z+160K^4-480K^2=0 .
\]
Substituting \(z=2V\) forces \(9(K^2)^2-58K^2-15=0\), whose discriminant \(3904=64\cdot61\) is nonsquare. This excludes the transition.

The remaining bounded case reduces to the previous \(7/4\) proof, giving \(R=0,\ B=-A\). Then \(y=Kp\) forces \(K\) an integer for sufficiently large primes, and an odd integer since \(y\) is odd. The result is still a hole around each fixed rational center, not a uniform exclusion in the quadratic range.


## A complete near-endpoint exclusion for certain shift ratios

If \((A+B)/A\) is a **nonzero rational square**, no common square owner exists at gap four with \(p/s\to\infty\), even without a thin-band assumption. Indeed write the square as \((a/b)^2\) with fixed nonzero integers \(a,b\). Tame divisibility of \(A(y^2-(a/b)^2)\) gives \(by=Jp\pm a\) for an integer \(J\), for every sufficiently large \(p\). Thus \(y=Kp+R\) where now \(K=J/b\) need not be fixed and \(R=\pm a/b\). Square depth forces \(p\mid 2AR(K-t)\) after clearing the fixed denominators. But \(K=O(s^2/p)+O(1/p)=o(s)\), while \(t=2s+5\), so \(0<|J-bt|=O_b(s)=o(p)\), impossible. If \(A+B=0\) instead, the transfer polynomial is a fixed multiple of \((y-tp+p^2)^2\): transfer at square depth is exactly \(p\mid y\). In the same-shift case \((A+B)/A=2\) is not a rational square, so this does not solve that case.

More generally, for fixed gap and shifts, suppose the integer transfer polynomial
\[
L_0(S)=A\prod_{i=1}^h(S+i)-B
\]
has no repeated factors over \(\mathbb Q\) and all its irreducible factors have degree at most \(d\). Then, for \(p\to\infty\) with \(p/s\to\infty\) and \(p/s^{d-1}\to\infty\), it cannot satisfy \(p^2\mid L_0(s-p)\). Outside the fixed primes dividing leading coefficients or pairwise resultants, one integral factor \(L\) would have to carry the square. But \(L(s-p)\equiv L(s)-pL'(s)\bmod p^2\) and \(|L(s)-pL'(s)|=O(s^d+p s^{d-1})=o(p^2)\) under these hypotheses. Equality to zero would force \(p=L(s)/L'(s)\asymp s\), a contradiction. The repeated-factor case is deliberately excluded from this general statement.


### All reducible quartic transfer ratios

In gap four write \(x=s+5/2\), and let \(r_0=B/A\). The transfer polynomial divided by \(A\) is
\[
x^4-\tfrac52 x^2+\tfrac9{16}-r_0 .
\]
Its rational reducibility is completely described by the two possibilities
\[
1+r_0\text{ is a rational square},\qquad\text{or}\qquad
r_0=-a^4/4+5a^2/4-1\quad(a\in\mathbb Q).
\tag{7}
\]
Indeed any rational root gives its negative (or a double zero at \(x=0\)), so a reducible even quartic splits into rational quadratics. Write them as \((x^2+a x+b)(x^2-a x+d)\). If \(a=0\), the discriminant in \(x^2\) gives the first possibility. Otherwise the zero linear coefficient forces \(b=d=(a^2-5/2)/2\), giving the second. The converse follows by the same factorizations.

For a separable polynomial in (7), the factor argument above excludes any common prime square when \(p/s\to\infty\). At \(r_0=9/16\), the repeated factor is \(x^2\), but \(p\) cannot divide \(2x=2s+5\) in this range, so the remaining quadratic gives the same exclusion. At \(r_0=-1\), the whole polynomial is \((x^2-5/4)^2\). In that case \(p\mid y\) is equivalent to depth-two transfer, and the transfer has **exactly** depth two when \(p/s\to\infty\): its square root is \(y-tp+p^2\), and if \(y=Kp\) then \(p\nmid K-t\) for large \(p\), because \(K=O(s^2/p)=o(s)\). There are no other repeated ratios, by differentiating the centered quartic. Thus the unresolved quadratic-scale case at \(r_0=1\) is an irreducible one, not an exception concealed by the factor test.
