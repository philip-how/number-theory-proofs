# Cross-projection norm identities and regulators in product quadratic fields

The same-row projection theorem associates quadratic fields to actual small factors \(x\mid F+c\), \(F=2^n\), of a fixed odd nonsquare shift. This note gives exact cross-field norm identities and a regulator constraint in their product fields. The identities are unconditional whenever the stated fields are independent and the stated \(2\)-adic splitting holds. The asymptotic regulator conclusion uses the same fixed-field ABC height and joint independence inputs as that theorem. It does not give a singleton exclusion.

## 1. Two nested actual factors

Let \(x,z=ax\) be distinct positive odd actual factors with integer \(a>1\), and common compatible sign \(\sigma\). Write
\[
y_i=(F+c)/i,\quad L_i=y_i+\sigma i,\quad
\Delta_i=L_i^2-4\sigma c=D_iw_i^2,\quad
\lambda_i=(L_i+\sqrt{\Delta_i})/2,\quad
\alpha_i=\lambda_i-\sigma i
\]
for \(i=x,z\). Then \(N\lambda_i=\sigma c\), \(N\alpha_i=-\sigma F\), and \(\operatorname{Tr}\alpha_i=A_i=y_i-\sigma i\), with
\[
L_x-a L_z=\sigma x(1-a^2),\qquad A_x-a A_z=\sigma x(a^2-1).
\]
Assume \(K_x=\mathbb Q(\sqrt{D_x})\), \(K_z=\mathbb Q(\sqrt{D_z})\) are distinct quadratic fields. In the biquadratic compositum \(E=K_xK_z\) put
\[
\beta=\alpha_x-a\alpha_z.
\]
Directly,
\[
\begin{aligned}
N_{E/K_x}\beta
&=\alpha_x^2-aA_z\alpha_x-\sigma a^2F
=(a^2-1)\bar\lambda_x\alpha_x,\\
N_{E/K_z}\beta
&=a^2\alpha_z^2-aA_x\alpha_z-\sigma F
=-(a^2-1)\bar\lambda_z\alpha_z,\\
N_{E/\mathbb Q}\beta
&=-cF(a^2-1)^2. \tag{1}
\end{aligned}
\]
Here the \(\alpha\)'s satisfy \(T^2-A_iT-\sigma F=0\), and \(\bar\lambda_i\alpha_i=\sigma(i\alpha_i-F)\), which verifies the two signs. Thus every prime dividing the ideal of \(\beta\) lies above \(2c(a^2-1)\).

When \(c=3\), both 2-adic projections split for sufficiently large \(n\), with \(t=1\) on odd rows, \(t=2\) on even rows. The two local valuations of \(\alpha_i\) are \(n-t,t\), and those of \(\lambda_i\) are zero. Orient the four split primes of \(E\) at 2 by the high/low valuation at \(x,z\), and put \(v=v_2(a^2-1)\). At the two mixed orientations, the valuation of \(\beta\) is \(t\), since \(a\) is odd and the two summands have unequal valuations. The two subfield norm identities in (1) then determine the other orientations. The exact valuation array in this order is
\[
(\mathrm{high,high},\mathrm{high,low},\mathrm{low,high},\mathrm{low,low})
=\big(n-2t+v,\ t,\ t,\ v\big). \tag{2}
\]
For example the first row sum is \(v+n-t\), which subtracting the mixed \(t\) gives the first coordinate. The second row sum is \(v+t\), giving the last coordinate.

Let \(\tau\) be the simultaneous conjugation in \(E\), so its fixed field is \(M=\mathbb Q(\sqrt{D_xD_z})\). The integral element \(U=\beta\,\tau(\beta)\in M\) has norm \(-cF(a^2-1)^2\). Explicitly
\[
U=-\sigma F(1+a^2)-\tfrac a2(A_x A_z-\sqrt{\Delta_x\Delta_z}).
\]
Its two valuations at 2, for \(c=3\), are \(n-2t+2v,2t\); thus \(U/2^{2t}\) is integral and has a pure oriented split-two exponent \(n-4t+2v\), nonzero for large \(n\), with all odd support above \(3(a^2-1)\). This is a precise relative ideal relation in the product quadratic field, not a claim of its class order.

The conditional height theorem and exact pair gcd bound give \(D_M=D_xD_z/\gcd(D_x,D_z)^2=F^{4-o(1)}\) for small \(x,z=F^{o(1)}\). Let \(R_M\) be the regulator of \(M\). As \((U)\) is not a rational ideal by its unequal split-two valuations, multiplication by any unit cannot make \(U\) rational. Balancing its two real embedding sizes by a power of the fundamental unit gives an integral nonrational \(U'\) with both embedding absolute values at most \(\sqrt{|N U|e^{R_M}}\). Therefore \(D_M\le4|N U|e^{R_M}\). Since \(|N U|=F^{1+o(1)}\), this proves
\[
R_M\ge(3-o(1))\log F. \tag{3}
\]
This improves the elementary discriminant-only floor \((2-o(1))\log F\) for this particular product field.

## 2. Fixed-size subsets of actual depth projections

Take a fixed integer \(m\ge2\) and \(m\) distinct factors \(x_i=p^{e_i}\), where \(p\ne2\) is prime and \(e_i\ge1\), with common sign \(\sigma\) and compatible projections in the same row; in particular these are available whenever the corresponding divisors occur in \(2^n+3\), with its automatic sign. Suppose the largest factor \(H=\max x_i\) tends to infinity and \(\log H=o(n)\). The earlier conditional individual-height and joint-gcd theorems give
\[
D_I=\operatorname{sf}\left(\prod_{i=1}^m D_i\right)=F^{2m-o(1)}.
\tag{4}
\]
Indeed the product loses only \(F^{o(1)}\) from the finitely many pairwise shared factors. In particular these fields are independent, and \(M_I=\mathbb Q(\sqrt{D_I})\) is a real quadratic field.

The claim is
\[
R_{M_I}\ge (m+1-o(1))\log F. \tag{5}
\]
Here is a direct construction of the required small-norm principal ideal. Set \(v_i=x_i^2\), ordered \(v_1<\cdots<v_m\). For a variable \(T\) define the monic polynomial
\[
P(T)=\prod_{i=1}^m Q_i(T),\qquad
Q_i(T)=(T+c+\sigma v_i)^2-4\sigma c\,v_i.
\]
Let \(A(T)\) be the polynomial part of the formal expansion at infinity of the square root \(\sqrt{P(T)}\) with leading term \(T^m\). All its coefficients have denominators bounded by a fixed integer \(d_m\), by the finite binomial-series expansion of the monic integral polynomial. Write \(r\) for the coefficient of \(T^{-1}\). We show it is nonzero with \(|r|\asymp_{c,m}v_m^m\) when \(v_m\) is large.

Regard \(c,v_i\) as variables for this coefficient. By homogeneous scaling of \(T,c,v_i\), \(r\) is a rational homogeneous polynomial of total degree \(m+1\). At \(c=0\) the square root is \(\prod_i(T+\sigma v_i)\), with no negative powers. Its derivative in \(c\) is
\[
\sum_i\frac{T-\sigma v_i}{T+\sigma v_i}\prod_{j\ne i}(T+\sigma v_j).
\]
For each summand the polynomial part contributes no \(T^{-1}\); the residue at its single finite pole \(T=-\sigma v_i\) is \(-2\sigma^m v_i\prod_{j\ne i}(v_j-v_i)\), which is exactly its \(T^{-1}\) coefficient. Thus
\[
r=-2c\sigma^m \sum_i v_i\prod_{j\ne i}(v_j-v_i) + O_{c,m}(v_m^{m-1}). \tag{6}
\]
The bound on the remaining terms follows from homogeneity, since they have \(c\)-degree at least two and \(c\) is fixed. The largest-index summand has absolute value
\[
v_m^m\prod_{j<m}(1-v_j/v_m)\ge v_m^m(1-1/(p^2-1)),
\]
because the ratios are distinct powers of \(p^{-2}\) and \(\prod(1-u_j)\ge1-\sum u_j\). The sum of absolute values of all smaller-index summands is at most
\[
\sum_{i<m}v_i v_m^{m-1}\le v_m^m/(p^2-1).
\]
Since \(p\ge3\) (indeed \(p\ge2\) would suffice for this estimate), (6) proves the nonzero estimate.

All roots of the \(Q_i\)'s have modulus \(O_c(v_m)\); the square root branch at infinity is analytic after dividing by \(T^m\) in a disk around \(1/T=0\) of radius \(\gg_c v_m^{-1}\). For fixed \(m,c\), Cauchy's coefficient estimate on a smaller such disk gives a bound \(O_{c,m}((C_cv_m)^{m+j})\) on the coefficient of \(T^{-j}\). Hence the tail after \(r/T\) at \(T=F\) is \(O_{c,m}(v_m^{m+2}/F^2)\) (absorbing fixed constants), negligible compared with \(|r|/F\) as \(v_m=F^{o(1)}\). Since
\(P(F)=\prod_i x_i^2\Delta_i\), its positive square root belongs to \(M_I\). The element
\[
W=d_m(\sqrt{P(F)}-A(F))
\]
is integral (both \(d_m\sqrt{P(F)}\) and \(d_m A(F)\) are integral) and nonrational by (4). The two real embedding sizes are
\[
|W|=F^{-1+o(1)},\qquad |\bar W|=F^{m+o(1)},\qquad
|N W|=F^{m-1+o(1)}. \tag{7}
\]

We must check that unit-balancing \(W\) cannot make it rational. If \((W)\) were a rational ideal, it would equal \((b)\) for a nonzero rational \(b\), and \(W/b\) would be a nontrivial unit. Its absolute logarithm at the chosen embedding, in absolute value, would equal
\(\frac12|\log|W/\bar W||=((m+1)/2+o(1))\log F\) by (7). But every nontrivial real quadratic unit has absolute log at least \(\frac12\log D_I-\log2=(m-o(1))\log F\), by its nonzero integral-multiple difference from its conjugate. These inequalities contradict each other because \(m>1\). Thus \((W)\) is not rational. Balancing gives \(D_I\le4|NW|e^{R_{M_I}}\), and (4),(7) prove (5).

For \(m=2\) there is an exact simplification valid without \(H\to\infty\): if \(A\) is the quadratic polynomial part above, direct expansion gives
\[
P(T)-A(T)^2=4c(v_1-v_2)^2 T,
\]
nonzero for distinct factors. Equation (5) then holds for fixed distinct factors too, under the same discriminant-height hypothesis. This is consistent with the explicit product norm relation in §1. For larger \(m\), the proof as stated requires fixed \(m\), not uniformly growing \(m\).

These product regulators give additional constraints on the entire projected compositum: each fixed-size nontrivial subset of an actual polynomial-height owner with sufficiently large largest prime power has a regulator at least \((m+1-o(1))\log F\). They do not control the full class group or imply a contradiction to an actual square owner. Larger regulators are compatible with these constraints.
