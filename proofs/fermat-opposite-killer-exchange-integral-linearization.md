# Integral linearization of the native opposite-killer exchange: square-root-log coindex

1 January 2027. Fix a dyadic color D≥2, let r tend to infinity through odd primes, m=Dr/2, x=2^m. Under the hypotheses of the [exact rank-carry theorem](fermat-native-opposite-killer-exact-square-rank-carry.md), p is an actual native repeated prime of x²+1 with p²≥x/r^{1−δ} for fixed δ>0 and q is an actual opposite-bank source satisfying q≡χ modp, χ=(2/q). That theorem forces q|x+1 and q≥2rp. Write q=χ+kp, t=(x+1)/q and T=t−2χ, and fix the orientation χ (there are only two). The fixed L is (2^(D/2))²+1 for χ=1, and (2^(D/2)+4)²+1 for χ=−1. The exact rank carry supplies a fixed positive odd L>1 with p²/x→2/L and
\[
pu=T^2+2\chi T+2,\qquad Lp=2kT+u,\qquad
u^2+2kTu=L(T^2+2\chi T+2).
\]
Here k→∞ and T/p→0. Also T→∞ since t≥√(p−1)−1. The two equations give T a_3=u²−2L with the integer a_3=L(T+2χ)−2ku. Since L is odd, u²−2L≠0; thus |u²−2L|≥T and u→∞. We now prove the stronger quantitative statement
\[
\boxed{\log k\le(\sqrt{\log L}+o(1))\sqrt{\log p}.}
\]
Thus q/p is at most exp((√log L+o(1))√log p), with fixed color and each of the two possible orientations χ. Logs are natural.

## 1. Exact integral linear recurrence

The conic in (T,u) has Vieta reflections, in succession,
\[
T'=2ku/L-2\chi-T,\qquad u'=-2kT'-u.
\]
They preserve that conic, and the two root products are
\[
TT'=(2L-u^2)/L,\qquad uu'=-L((T')^2+2\chi T'+2).
\]
Starting from T_0=T,u_0=u, iterate these two rational reflections to get T_s,u_s for all s≥0. Although denominators may arise, both L^sT_s and L^su_s are integers: each step multiplies by the necessary factor L to clear the only division, and then the second reflection is integral in the resulting scaled coordinates.

Write a_{2s+1}=(-L)^sT_s, a_{2s+2}=(-L)^su_s for all s≥0. Root products show these are exactly alternating quadratic exchange terms, satisfying a_{j−1}a_{j+1}=f_j(a_j) for j≥2, with f_j(Y)=Y²+c_jY+d_j, c_j=2χ(-L)^((j−1)/2) for j odd, c_j=0 for j even, d_j=2(-L)^(j−1). Indeed the odd root products become f_{2s+1}, and the even root products become f_{2s+2} including s=0. Because f_j has no rational zero (negative discriminant for odd j, odd 2-adic valuation of the square target for even j), induction proves no exchange term can vanish. In particular every a_j is a nonzero integer, a sharpening of the earlier fixed-depth denominator bound.

The reflections themselves give a linear recurrence
\[
a_{j+2}=La_j-2ka_{j+1}+e_j,
\quad e_{2s+1}=2\chi L(-L)^s,\quad e_{2s+2}=0
\]
for j≥1. This follows by simply multiplying each reflection by (-L)^(s+1).

## 2. Uniform stable/unstable decomposition

Normalize b_j=a_j/L^((j−1)/2) and K=2k/√L. Then
\[
b_{j+2}=b_j-Kb_{j+1}+h_j,
\quad h_{2s+1}=2\chi(-1)^s,\quad h_{2s+2}=0.
\]
A particular period-four solution z_j satisfies z_{j+2}=−z_j, where
\[
z_1=-4\chi/(K^2+4),\qquad z_2=2K\chi/(K^2+4).
\]
Thus |z_j|=O(1/K) uniformly for j. Let ρ=(√(K²+4)−K)/2; then ρ≈1/K and ρ−1/ρ=−K. The complete solution is
\[
b_j=z_j+A\rho^{j-1}+B(-1/\rho)^{j-1}.
\]
The input b_1=T,b_2=u/√L satisfies b_2²+Kb_1b_2−b_1²−2χb_1=2. Subtracting the affine center (z_1,z_2) cancels the linear terms, giving
\[
(b_2-z_2)^2+K(b_1-z_1)(b_2-z_2)-(b_1-z_1)^2
=2-4/(K^2+4).
\]
The two pure eigenterms vanish in this homogeneous quadratic form, and its cross term is −(K²+4)AB. Hence
\[
AB=-\frac{2-4/(K^2+4)}{K^2+4}.
\]
In particular |AB|≪K^−2. Since T,u→∞, A=(b_2-z_2+(b_1-z_1)/ρ)/(ρ+1/ρ)>0 eventually. Then B<0 and A=T−z_1−B=(1+o(1))T, so A→∞ and log A≤log p+O(1).

## 3. Integral obstruction at the crossing index

Choose the least integer j≥1 with S=A ρ^(j−1)≤1. Then ρ<S≤1 and
\[
j\le\frac{\log A}{\log(1/\rho)}+2
\le\frac{\log p+O(1)}{\log K}+2
\]
for large K. The unstable magnitude at index j is U=|AB|/S≪K^−1. If S≤K^−1/2, then |b_j|≤|z_j|+S+U≪K^−1/2. Otherwise S>K^−1/2; at the next index the stable magnitude is ρ S≪K^−1 and the unstable magnitude is U/ρ≪1/(KS)≪K^−1/2. Thus also in this case |b_{j+1}|≪K^−1/2.

Let i be the corresponding index j or j+1. The exact integrality and nonvanishing of a_i imply |b_i|≥L^(-(i−1)/2), so
\[
K\ll L^{i-1}\le L^j.
\]
All implicit constants here are absolute or depend only on fixed L. Taking logs and substituting the index bound,
\[
\log K\le(\log L)\frac{\log p+O(1)}{\log K}+O_L(1).
\]
Therefore (log K)^2 ≤ (log L)log p+O_L(log K+1); since K→∞ and p→∞, the desired estimate follows, and replacing K by k changes log only by a fixed constant.

## Interpretation

This moves the actual opposite-killer coindex from an arbitrary subpower corridor into the narrower exp(O(√log p)) range, using an exact pair of Vieta exchanges and their integral linearization. The input r→∞ keeps k≥2r, entirely compatible with this bound. The result does not establish that a killer exists, nor does it force any original isolated p² owner to disappear. No squarefree-infinitude statement follows.


# Supplement: Local denominator refinement for the integral opposite-killer exchange

This is a short supplement to the argument above. Retain its exact rank-carry hypotheses, including the fixed odd L and k→∞. Define
\[
M=L/\gcd(L,k^2).
\]
The quantitative conclusion strengthens to
\[
L\nmid k^2,\qquad
\log k\le(\sqrt{\log M}+o(1))\sqrt{\log p}.
\]
The first assertion holds for all sufficiently large actual contacts; M takes only finitely many divisors of fixed L, so the asymptotic statement is uniform.

Proof. The exact conic reflections used in the previous note are
\[
T_{s+1}=-T_s+(2k/L)u_s-2\chi,\quad
u_{s+1}=-2kT_{s+1}-u_s.
\]
Set V_s=kT_s. Their equivalent affine recurrence is
\[
V_{s+1}=-V_s+(2k^2/L)u_s-2\chi k,\quad
u_{s+1}=-2V_{s+1}-u_s.
\]
Since L is odd, multiplying the rational coefficient 2k²/L by M clears its denominator. Therefore M^s V_s and M^s u_s are integers, by induction from integral initial V_0,u_0. For T_s itself use its first original recurrence and induction: L M^s T_s is an integer for all s≥0. Indeed L M^{s+1}T_{s+1} is an integral combination of L M^s T_s, M^s u_s and integers, because L cancels the only fixed denominator L.

The normalized sequence in the previous note has
\[
b_{2s+1}=(-1)^s T_s,\qquad b_{2s+2}=(-1)^s u_s/\sqrt L.
\]
Both are nonzero. The just-proved denominator bounds imply, for either type,
\[
|b_i|\ge L^{-1} M^{-\lfloor(i-1)/2\rfloor}.
\]
The previous note's exact linearization and its archimedean crossing argument do not depend on the denominator estimate. They give an index i∈{j,j+1} with |b_i|≪K^{-1/2}, K=2k/√L, j≤(log p+O(1))/log K+2. Combining now gives
\[
K\ll_L M^{2\lfloor(i-1)/2\rfloor}\le M^j.
\]
If M=1, this bounds K by a fixed constant, contrary to k→∞. Otherwise (log K)²≤(log M)log p+O_L(log K+1), proving the claimed bound.

This is a necessary congruence/size condition on an actual opposite-bank killer of a high repeated owner. It does not assert that a killer exists, nor does its failure exclude an original repeated owner absent such a killer. No squarefree-infinitude assertion follows.


AI-assisted research note; independently checked internally, not externally refereed.
