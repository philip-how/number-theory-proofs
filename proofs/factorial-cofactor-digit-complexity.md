# Digit complexity of actual shifted-factorial cofactors

*AI-assisted proof note. These are restrictions on the cofactor of a genuine prime-square divisor, not a squarefree-infinitude proof. For context on factorial representations, digit windows and sparse factorial sums see [Pineda Montoya](https://hexagonmath.org/pdf/2612.02765v1), especially §§3 and 7. The exact prefix congruence below targets the actual quotient rather than a general polynomial image.*

Fix a nonzero integer \(c\). Let \(P>1\) be an integer divisor of \(n!+c\), all of whose prime factors exceed \(n\), and put \(m=(n!+c)/P\). In particular one can take \(P=p^2\) at a genuine square owner. For late rows \(p>|c|\) at every prime of \(P\). Write the canonical factorial expansion
\[
 m=\sum_{i\ge1}d_i i!,\qquad 0\le d_i\le i .
\]
Allow also finite signed representations \(m=\sum_{i\ge1}a_i i!\) with integer coefficients, with a polynomial bound on the coefficients below any index to which a theorem is applied.

## Main result: local distance from rational digit slopes

Fix \(0<\alpha<1,\ A\ge0,\ C>0,\ \epsilon>0\). Allow \(K=K(n)\ge1\) with
\[
 K^3\log(2K)=o(\log n);
\]
in particular \(K\) may be fixed. There is a sufficiently small constant \(\chi>0\), depending only on the fixed parameters, such that the following holds with
\[
 h=\lceil 2K+A+5\rceil,\qquad
 B=\exp\left(\frac{\chi\log n}{(K+3)^3}\right).
\]
For every sufficiently large \(n\) with \(P\le n^K\) and every signed representation satisfying \(|a_i|\le C n^A\) for \(i<n\), there are at most \(O(n^\epsilon)\) terminal positions \(\alpha n\le j\le n\) with the following property:

For **each** of the \(h\) consecutive positions \(i=j-h,\ldots,j-1\), there is a rational \(\lambda_i\) of height at most \(B\) such that
\[
 |a_i-\lambda_i i|\le B . \tag{1}
\]
Height here is the maximum of absolute numerator and positive denominator in lowest terms; the rational slope is allowed to vary freely from digit to digit. The implied constant and threshold are independent of the owner and the representation (the asymptotic condition on \(K\) is used). In the canonical case one may state the conclusion just for rational slopes in \([0,1]\) with denominator at most \(B\).

For fixed \(K\), \(h\) is fixed and \(B=n^\delta\) for a constant \(\delta>0\). Even for \(K=(\log n)^a\) with \(0<a<1/3\) one has \(B\to\infty\). Taking \(\epsilon<1\), in every fixed proportional range of canonical digits of length \(\lambda n+O(1)\), \(0<\lambda<1\), whose left endpoint is at least \(\alpha n\), at least \((\lambda n-o(n))/h\) digits are more than \(B\) from **every** such rational slope times their index. In particular they are more than \(B\) from both 0 and their maximal digit \(i\), and the mean of \(\log(1+\min(d_i,i-d_i))\) over that range is at least \((1-o(1))(\log B)/h\). This is a positive multiple of \(\log n\) for fixed \(K\), and grows without bound for \(K=(\log n)^a,\ a<1/4\). The same local-window theorem forbids a signed representation over any fixed finite alphabet at these owner sizes, even if there are arbitrarily many later terms of index at least \(n\).

### Exact prefix congruence

For the canonical digits let \(R_j=m\bmod j!\) in \([0,j!-1]\). For any signed representation let \(S_j=\sum_{i<j}a_i i!\). Since all subsequent terms are divisible by \(j!\), for \(j\le n\)
\[
 P S_j=c+k_j j!,\qquad k_j\in\mathbb Z,\qquad (k_j,P)=1. \tag{2}
\]
The coprimality follows by reduction at each prime of \(P\), since \(j!\) and \(c\) are units there. In the canonical case \(1\le k_j\le P-1\) once \(j!>|c|\), because \(R_j\) cannot be zero and \(0<R_j<j!\).

Put \((x)_r=x(x-1)\cdots(x-r+1)\) for the falling factorial. At a terminal position \(j\) with a length-\(h\) suffix,
\[
 \frac{k_j}{P}=\sum_{r=1}^h\frac{a_{j-r}}{(j)_r}
       +O\left((2/\alpha)^h n^{A-h}\right)\quad(j\ge\alpha n). \tag{3}
\]
Indeed \(S_{j-h}/j!=O(n^A/(j)_h)\) using \(\sum_{i<s}i!\le2s!\), and \(c/(Pj!)\) is negligible. The stated estimate is uniform since \(h=o(n)\). For canonical digits alone the prefix error is even \(O(1/(j)_h)\).

### An integer Padé certificate

Fix a terminal satisfying (1), and denote the matched rational slopes in reverse order by \(\lambda_r\), with errors \(b_r=a_{j-r}-\lambda_r(j-r)\). Telescoping the slopes gives the rational function
\[
 T_h(x)=\lambda_1+
 \sum_{r=1}^{h-1}\frac{b_r+\lambda_{r+1}-\lambda_r}{(x)_r}
 +\frac{b_h-\lambda_h}{(x)_h}.
\]
At \(x=j\) this is exactly the sum in (3), since \((j-r)/(j)_r=1/(j)_{r-1}-1/(j)_r\). Multiplying by \((x)_h\) and by the product of the slope denominators expresses \(T_h=A_0/B_0\) for integer polynomials, with \(\deg A_0\le b=\deg B_0\le h\). The common scalar is at most \(B^h\); the \(\ell^1\)-norm of each polynomial \((x)_h/(x)_r\) is at most \(h!\), and the rational coefficients in the displayed expression have absolute values at most \(3B\). Thus the integer coefficient heights of \(A_0,B_0\) are bounded by some \(H_0\) with
\[
 \log H_0=O(h(\log B+\log(2h))).
\]

Replace \(\epsilon\) in the estimates by \(\epsilon_*=\min(\epsilon,1/2)\), and choose \(\eta=\epsilon_*/4,\ \gamma=\epsilon_*/(20(K+3))\). Write \(\kappa=\log P/\log n\) and \(k=\lceil\kappa+\eta\rceil-1\). Then
\[
 \kappa\le k+1-\eta,\qquad k-\kappa<\eta,\qquad 1\le k\le K+1.
\]
Seek integer polynomials \(U,V\) of degree at most \(k\) such that
\[
 \deg(A_0V-B_0U)\le b-k-1
 \tag{4}
\]
(a negative degree bound means the polynomial is zero). In the \(2k+2\) coefficient unknowns this is a homogeneous linear system of at most \(2k+1\) equations: set to zero the coefficients from degree \(\max(0,b-k)\) through \(b+k\). Hence there is a nonzero rational kernel vector. Taking a set of independent columns and one extra column, and clearing their maximal-rank minors, gives a nonzero integer kernel vector of coefficient height at most \((2k+1)! H_0^{2k+1}\) (in rank zero a coordinate vector suffices). Every such nonzero solution has \(V\ne0\), since substituting \(V=0\) in (4) would force \(U=0\).

The coefficient heights of \(U,V,A_0V-B_0U,B_0\) have logarithm \(O(K^2(\log B+\log(2K)))\) with a constant depending on \(A\). By \(K^3\log(2K)=o(\log n)\) and the choice of \(B\), take \(\chi\) sufficiently small so all these heights are at most \(n^\gamma\). This gives a uniform quantitative certificate, without requiring nonsingularity of any Padé moment determinant.

At \(j\ge\alpha n\) the leading term of every nonzero integer polynomial of height at most \(n^\gamma\) dominates its lower terms (sum a geometric series), so \(V(j)\ne0\), \(|V(j)|\le2n^\gamma j^{\deg V}\), and \(|B_0(j)|\ge j^b/2\). By (4),
\[
 P\,|V(j) T_h(j)-U(j)|
  \ll P n^\gamma j^{-k-1}
  \le \alpha^{-k-1}O(n^{-\eta+\gamma})=o(1).
\]
Also (3), multiplied by \(P|V(j)|\), contributes at most \(O((2/\alpha)^h n^{A-h+\kappa+k+\gamma})=o(1)\) by the choice of \(h\). The integer \(k_j V(j)-P U(j)\) therefore has absolute value less than 1, hence is zero. By (2),
\[
 P\mid V(j),\qquad \deg V\le k,\qquad \text{height}(V)\le n^\gamma .
 \tag{5}
\]
A nonzero constant \(V\) is impossible here since \(P>n\). At fixed \(P\) there are at most \((3n^\gamma)^{k+1}\) possibilities for the nonconstant polynomial \(V\), and each integer quotient \(v=V(j)/P\) has \(|v|\le2 n^{k-\kappa+\gamma}\le2n^{\eta+\gamma}\). For each pair \(V,v\), the nonzero polynomial \(V(x)-Pv\) has at most \(k\) roots. The total is \(O(n^{\eta+\gamma(k+2)+o(1)})=O(n^\epsilon)\), since \(3^{k+1}k=n^{o(1)}\), completing the theorem. Each digit is in at most \(h\) windows, proving the asserted density and mean-log consequences.

The count here varies the **digit index within a single exact cofactor**; it is not a count of original factorial rows or of their prime-square owners.

## Polynomial runs and a larger prime-power range

There is a pointwise theorem using an explicit Padé approximation, including denominators \(P\) beyond polynomial size. At a terminal \(j\le n\), assume \(|a_i|\le Cj^A\) for \(i<j\). Fix a nonnegative integer \(r\), and choose a fixed integer \(s>A+2r+2\). Uniformly for integers \(1\le d\le j/4\), if
\[
 P\le\binom jd/j^{A+r},\qquad H=2d+s,
 \tag{6}
\]
then for large \(j\) the digits \(a_{j-H},\ldots,a_{j-1}\) cannot agree with any real polynomial of degree at most \(r\) evaluated at their indices. In particular, for \(P\le j^K\), choose a fixed integer \(d>K+A+r\) and use that every run of length \(H\) has a nonzero \((r+1)\)-st finite difference. Taking \(d\) growing to \(j/4\) makes (6) useful even for prime powers of subexponential or sufficiently small exponential size in \(j\).

### Exact Charlier approximation

Put \(L_j=\sum_{1\le i<j}i!\) and \(u_j=L_j/j!=\sum_{l=1}^{j-1}1/(j)_l\). Define
\[
 C_d(x)=\sum_{k=0}^d(-1)^{d-k}\binom dk(x)_k .
\]
For fixed \(d\) this is the monic integral Charlier polynomial for Poisson parameter one. Its accompanying numerator \(U_{d-1}(x)\) is the polynomial part of \(C_d(x)\sum_{l\ge1}1/(x)_l\) in the formal variable \(x^{-1}\); it is integral since all Laurent coefficients are integers. This formal series has the Bell-number coefficients, by the Stirling-number expansion of inverse falling factorials (also \(ju_j=1+u_{j-1}\)). The exact remainder bound needed here is stronger than a fixed-degree asymptotic:
\[
 E_d(j)=u_j-\frac{U_{d-1}(j)}{C_d(j)}
 \asymp \frac{d!}{(j)_d(j)_{d+1}},\qquad E_d(j)>0,\quad
 \frac23\le \frac{C_d(j)}{(j)_d}\le1
 \tag{7}
\]
with absolute constants, uniformly \(1\le d\le j/4\) as \(j\to\infty\).

For the proof, the exact identity
\[
 (j)_k u_j=u_{j-k}+\sum_{\ell=0}^{k-1}(j-k+1)^{\overline\ell}
\]
shows, on taking the alternating binomial combination for \(C_d\), that
\[
 C_d(j)u_j-U_{d-1}(j)=\sum_{k=0}^d(-1)^{d-k}\binom dk u_{j-k}.
\]
Indeed the displayed polynomial terms supply \(U_{d-1}\) by formal uniqueness, or by taking the polynomial part of the same identity with the formal series. For every \(l\le j-d-1\) the common reciprocal terms in this sum combine to the positive value
\[
 T_l=\frac{(l+d-1)!}{(l-1)!(j)_{l+d}} .
\]
This is the beta integral \(1/(x)_l=\int_0^1 t^{x-l}(1-t)^{l-1}\,dt/(l-1)!\), multiplied by \((t^{-1}-1)^d\). Successive \(T_l\) ratios are \((l+d)/(l(j-l-d))\): at \(l\le(j-d)/2\) they are at most \(2/3+o(1)\), and in the remaining range where a next term exists they are at most \(5/6\). The common sum is between \(T_1=d!/(j)_{d+1}\) and at most a constant times \(T_1\). The remaining terms, with \(l>j-d-1\), have total absolute value at most \(d\,2^d d!/(j-d)!\), which is \(o(T_1)\) uniformly by Stirling's bound. Thus the remainder before division by \(C_d(j)\) is positive and comparable to \(T_1\). Finally \(C_d(j)/(j)_d\) is an alternating sum with first term 1 and successive absolute ratios at most \(d/(j-d+1)\le1/3\), proving (7).

### Excluding a polynomial run

Set \(b=j-H\). If the alleged polynomial is \(F\), Newton interpolation at \(r+1\) consecutive integer nodes implies \(r!F\in\mathbb Z[x]\) with coefficients \(O_{C,r}(j^{A+r})\). This uses differences of the integer values of size \(O_{C,r}(j^A)\) and the integer coefficients of \(r!\binom{x-b}{k}\) of size \(O_r(j^r)\). The operator \(\mathcal TQ(x)=(x+1)Q(x+1)-Q(x)\) is monic on the highest-degree monomial, increasing its degree by one. Consequently
\[
 r!F=\mathcal TQ+B,\quad Q\in\mathbb Z[x],\ \deg Q\le r-1,\ B\in\mathbb Z
\]
with the same coefficient bound up to fixed constants (put \(Q=0\) for \(r=0\)). Telescoping the run and using (2) gives
\[
 \left|r!k_j/P-Q(j)-B u_j\right|
          \ll_{C,r}\frac{j^{A+2r}}{(j)_H}. \tag{8}
\]
Indeed \((\mathcal TQ)(i)i!=Q(i+1)(i+1)!-Q(i)i!\); the entire earlier prefix, \(Q(b)b!\) and \(BL_b\), costs \(O(j^{A+2r}b!)\). The term \(c/(Pj!)\) is negligible. All bounds are uniform for growing \(d\le j/4\) since \(b\ge j/3\) eventually.

The error in (8) divided by \(E_d(j)\) is at most
\[
 O\left(j^{A+2r+1-s}3^{d+s}/d!\right)=o(1),
\]
using \((j)_d(j)_{d+1}/(j)_{2d+s}\le3^{d+s}j^{1-s}\). If \(B\ne0\), the rational \(Q(j)+BU_{d-1}(j)/C_d(j)\) is therefore distinct from \(r!k_j/P\). Yet the absolute distance, multiplied by \(P|C_d(j)|\), is
\[
 O\left(\frac{P j^{A+r}}{(j-d)\binom jd}\right)=o(1)
\]
by (6), contrary to the gap between distinct rationals. If \(B=0\), \(r!k_j/P\) is not integral by (2) and roughness of \(P\); its distance to \(Q(j)\) is at least \(1/P\), while multiplying the right side of (8) by \(P\) gives
\[
 O\left(j^{r-s}(3/j)^d3^s/d!\right)=o(1).
\]
This proves the polynomial-run theorem, including varying polynomial coefficients.

For canonical constant runs \(d_i=B\ge1\) one may sharpen to length \(2d+2\) with \(P\le c_0\binom jd\) for a sufficiently small absolute constant \(c_0>0\). In fact \(R_j-BL_j=R_{j-2d-2}-BL_{j-2d-2}\) has magnitude at most \(3(j-2d-2)!\), since \(B\le j-2d-2\). Divide by \(j!\) and compare to (7): their error ratio is \(O(3^{d+1}/(j d!))=O(1/j)\). The rational comparison times \(P C_d(j)\) is \(O(P/\binom jd)\) since \(B\le j\), so choosing \(c_0\) small excludes different rationals and the nonzero remainder excludes equality. The complement prefix \(j!-1-R_j\) has digits \(i-d_i\) and rational part \((P-k_j)/P\) with a negligible factorial-denominator correction, giving the identical result for constant deficits. Zero runs follow directly from (2): a zero suffix of length \(H\) has \(R_j<(j-H)!\), whereas \(R_j\ge(j!+c)/P\). The maximal-digit case follows by complement.

## Sparse expressions at all owner heights

A separate elementary prefix argument applies even when \(P\) is much larger. Suppose
\[
 m=\frac{F(S_1,\ldots,S_l)}{D_0},
\]
where \(D_0\) is a positive integer, \(F\) an integer polynomial of total degree \(b\ge1\) and coefficient \(\ell^1\)-norm \(W\ge1\), and the \(S_a\) are signed factorial sums with coefficients of absolute value at most \(B_0\ge1\) after combining repeated indices and the two equal weights \(0!,1!\). Require \(P\nmid cD_0\). Let \(J_0\) be the number of distinct positive factorial indices below \(n\) used across these sums; any index zero may be merged with index one. Define
\[
 \Lambda=\log P+\log W+b\log(3B_0)+\log(1+|c|D_0)+1 .
\]
For every \(j\le n\) truncate each \(S_a\) to terms below \(j\). Then \(j!\) divides \(P F(S_1(j),\ldots,S_l(j))-cD_0\), a nonzero integer by the assumption. If the largest retained index is \(u\) (use \(0!=1\) when absent), its height is bounded by \(P W(3B_0 u!)^b+|c|D_0\). Consequently \(\log j!\le b\log u!+\Lambda\). Evaluate this inequality at each successive used index and finally \(j=n\). Induction gives
\[
 \log n!\le \Lambda(1+b+\cdots+b^{J_0}).
\]
For \(b=1\) this requires \(J_0\ge \log n!/\Lambda-1\); for \(b\ge2\) it requires \(J_0\ge\log_b(1+(b-1)\log n!/\Lambda)-1\). Thus at polynomial owner sizes with polynomially bounded coefficients and denominator \(D_0\), an affine representation needs \(\Omega(n)\) positions, and fixed degree at least two needs at least \(\log n/\log b-O(1)\) positions.

For a powerful divisor \(P\) of the actual \(n!+c\), the [checked rational abc radical bound](factorial-radical-deficit-checked-abc.md) gives \(\log P=o(\log n!)\) (the powerful divisor satisfies \(P\le[(n!+c)/\operatorname{rad}(n!+c)]^2\)). Hence a representation with fixed \(b,J_0\), subpower coefficient norm, coefficient sizes and denominator \(D_0=(n!)^{o(1)}\), and \(P\nmid cD_0\), is impossible eventually. This includes fixed rational polynomials with fixed denominators. It is not a claim about rational functions with variable denominators, nor about unrestricted cofactor shapes.

All three results use the actual prefix congruence of a genuine divisor. They supply digit and representation constraints even for an isolated square owner, but do not preclude generic cofactors satisfying these constraints.
