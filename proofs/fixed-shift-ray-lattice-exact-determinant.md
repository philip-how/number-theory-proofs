# Exact determinant and explicit index in the fixed-shift companion lattice

Appendix to [frozen actual fixed-shift companion ray lattice, §3](fixed-shift-actual-companion-ray-lattice.md#3-arbitrary-fixed-odd-shifts-finite-row-full-local-lattice-without-cm), 30 December 2026. Its membership and frozen-bank hypotheses are unchanged; this replaces the qualitative choice of sufficiently large \(J\) by an explicit small one for exterior \(p>d\), and gives an exact logarithmic determinant valuation in all degrees.

In the notation of that theorem, let \(d=[K:\mathbf Q]\), \(h=v_p(N\beta_{m_0})\), \(H_0=v_p(2^D-1)>h\). Set \(S=d(d+1)/2\), choose \(J\ge0\), put \(H=H_0+J\), and take the \(d\) actual rows \(m_i=m_0+D p^J i\), \(1\le i\le d\). If \(p>d\), assume only \(H-h\ge2\) (so \(J=0\) or \(1\) suffices); in general assume \(H-h>1+\log_p(d+1)\), for example \(H-h\ge \lfloor\log_p(d+1)\rfloor+2\).

We claim that the determinant of their logarithmic vectors, expressed in any integral basis of \(O_K\otimes\mathbf Z_p\), has exact valuation
\[
H S-dh+\sum_{j=1}^{d-1}v_p(j!).
\tag{A1}
\]
In particular their actual new weighted companion ideals generate the image of \(p^{C_0}V_L\) at every ray level, where \(V=\prod_{P\mid p}pO_{K_P}\) and the explicit integer
\[
C_0=H S-dh-d+\sum_{j=1}^{d-1}v_p(j!)
\tag{A2}
\]
is nonnegative. For \(p>d\) the factorial sum vanishes.

To prove this, embed all roots \(\theta_1,\ldots,\theta_d\) of \(f\) into a finite unramified extension of \(\mathbf Q_p\); they are pairwise distinct modulo \(p\) since the discriminant is a \(p\)-unit. The Vandermonde matrix of the natural power basis \(1,\theta,\ldots,\theta^{d-1}\) thus has unit determinant, and this is an integral basis locally. It suffices to compute the valuation of the logarithmic matrix in the embedding coordinates. Write
\[
X_j=2^{m_0}/(2^{m_0}-\theta_j),\qquad Y_i=2^{D p^J i}-1 .
\]
Precisely one \(X_j\) has valuation \(-h\), all other \(X_j\) are units; the identity
\[
X_j-X_{j'}=\frac{2^{m_0}(\theta_j-\theta_{j'})}
                    {(2^{m_0}-\theta_j)(2^{m_0}-\theta_{j'})}
\]
gives valuation \(-h\) for the \(d-1\) pairs involving that distinguished coordinate and zero for all others. Thus the ordinary power alternant \(\det(X_j^v)_{j,v=1}^d\) has valuation \(-dh\) (the Vandermonde determinant times the product of the \(X_j\)). By LTE,
\[
v_p(Y_i)=H+v_p(i),\qquad
v_p(Y_{i'}-Y_i)=H+v_p(i'-i)\quad(i'>i).
\]
Therefore the ordinary alternant \(\det(Y_i^v)_{v,i=1}^d\) has valuation
\[
HS+v_p(d!)+\sum_{j=1}^{d-1}v_p(j!).
\]

The logarithmic matrix has entries \(\log(1+X_jY_i)\), with convergent series \(\sum_{v\ge1}(-1)^{v+1}X_j^vY_i^v/v\). By Cauchy–Binet applied to finite truncations and passage to the limit, its determinant is a sum over strictly increasing positive index lists \(1\le l_1<\cdots<l_d\), with terms
\[
\frac{(-1)^{\sum(l_v+1)}}{\prod_v l_v}
\det(X_j^{l_v})\,\det(Y_i^{l_v}).
\tag{A3}
\]
For the leading list \(l_v=v\), the denominator gives exactly \(v_p(d!)\), so this term has valuation (A1).

For any other list, put \(s_v=l_v-v\ge0,\ s=\sum_v s_v>0\). Each generalized alternant divided by its ordinary power alternant is an integer polynomial, homogeneous of degree \(s\). Indeed factor out \(\prod Z_i\) in both, then the remaining alternant is divisible by the ordinary Vandermonde in \(\mathbf Z[Z_1,\ldots,Z_d]\): each factor \(Z_j-Z_i\) divides the alternating polynomial and these distinct primitive linear prime factors multiply. Homogeneity gives the degree. Evaluating these quotient polynomials at \(X\) and \(Y\) respectively bounds their valuations below by \(-hs\) and \(Hs\). Thus the extra term in (A3), relative to the leading valuation, has valuation at least
\[
(H-h)s-\sum_v(v_p(l_v)-v_p(v)).
\tag{A4}
\]
For \(p>d\), \(v_p(v)=0\), and \(v_p(l_v)\le s_v\): if \(p^b\mid l_v\) with \(b\ge1\), then \(l_v-v\ge p^b-(p-1)\ge b\); if \(b=0\) the bound is automatic. Hence (A4) is positive when \(H-h\ge2\). For arbitrary \(d\) a term with \(s_v=0\) contributes zero to the sum in (A4), whereas for \(s_v\ge1\)
\[
v_p(l_v)-v_p(v)\le \log_p(d+s_v)
 \le \log_p(d+1)+\log_p s_v
 \le s_v(1+\log_p(d+1)).
\]
Our general choice again makes (A4) strictly positive, and in fact it grows at least linearly with \(s\). Thus the series of higher terms converges and cannot cancel the unique lowest valuation term. This proves (A1).

Dividing each coordinate in the integral basis by \(p\) to express the logarithms as vectors of \(V\) subtracts \(d\) from their determinant valuation. Their matrix is integral in that basis, so its adjugate contains \(p^{C_0}V\) in its column lattice, proving (A2). The same local unit quotient argument as in the prior theorem now gives at least \(r_2+1\) cyclic factors of order \(p^{L-1-C_0}\) in the actual companion subgroup whenever \(L>C_0+1\).

An explicit translation period also follows. In the \(d\)-row pattern replace \(p^J i\) by \(p^J i+t\), with \(p^R\mid t\) and \(R\ge\max(0,C_0+h+2-H_0)\). The original exact \(h\) and every frozen-bank valuation persist. At any \(p\)-place the ratio of the new \(\delta_m\) to the original one is \(1+(2^m/\beta_m)(2^{Dt}-1)\); its logarithm has valuation at least \(H_0+R-h\), by LTE (with zero difference for \(t=0\)). The corresponding log vectors in a basis of \(V\) therefore differ by multiples of \(p^{C_0+1}\). Their integral determinant retains valuation exactly \(C_0\), so the same index bound (A2) holds in this explicit positive-density translated pattern.

This is a quantitative local-index refinement, without a bound on the prime depths of the fresh factors, and no new squarefree-infinitude claim.
