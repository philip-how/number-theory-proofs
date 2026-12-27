# Genuine joint modulus--cofactor compression obstruction in a common dyadic base

AI-assisted unconditional partial result, 27 December 2026. This concerns the actual integer cofactor at actual prime-power contacts whose modulus has a short polynomial in a dyadic base (for example the preceding segmented modulus construction). It is a pointwise joint digit-complexity obstruction on every sufficiently long interior run, not a probabilistic assertion about Fermat quotients and not an exclusion of unrestricted singleton owners.

## 1. Statement

Fix a nonzero odd integer \(c\), \(d\ge1\), and an actual contact \(N=p^E\mid2^n+c\), where \(p\) is odd prime, \(E\ge2\), and \(2^n+c>0\). Write \(q=(2^n+c)/N>0\). Suppose there are an integer \(Y=2^k\), \(k\ge1\), a positive integer \(w\) and a degree-\(d\) integer polynomial \(F(T)=\sum_{i=0}^d f_iT^i\) with
\[
 F(Y)=wN,\quad f_d>0,\quad f_0\ne0,\quad
 H=\max(2,w,\max_i |f_i|),
\]
and \(F\) has no root of unity. This includes the actual primitive polynomial shapes from [the segmented prime-power polynomial gap theorem](shifted-power-segmented-prime-power-polynomial-gaps.md), §§1--2, at sufficiently large \(k\): that construction gives \(F=G^a\) with \(G\) primitive irreducible, nonzero constant and noncyclotomic, and \(H=\exp(O_d(\sqrt k))\). Here we allow any polynomial with the stated hypotheses, including repeated factors.

Write \(n=mk+t\), \(0\le t<k\), and let \(B_j\), \(j\ge0\), be the actual canonical base-\(Y\) digits of \(q\), least significant first (pad by zeros above its leading digit). Say a digit is compressed with parameter \(K\ge1\) if there exist integers \(U_j,V_j,W_j\) with
\[
 B_j=Y U_j/W_j-V_j/W_j,\qquad
                 1\le W_j\le K,\quad |U_j|,|V_j|\le K.       \tag{1}
\]
Different digits may use unrelated rational representations; no common denominator is required. Suppose
\[
             C_{d,c} H K^{d+2}<Y,\qquad
                    C_{d,c}=4(d+1)+2|c|.                     \tag{2}
\]

**Theorem.** Every run of consecutive compressed digits inside \(1\le j\le m-1\) has length
\[
                     O_{d,c}(1+\log H+\log(2K)).             \tag{3}
\]
In particular at least
\[
             \frac{m-1}{C'_{d,c}(1+\log H+\log(2K))}-1        \tag{4}
\]
of these interior positions fail compression (enlarge the constant if the right side is nonpositive). Zero digits always pass (1), so the counted failures are genuine nonzero digits of the actual quotient. The constants are uniform over the coefficients, dyadic base, owner height, depth and all adaptive choices of compressed representations.

The key feature is that one can enforce exact carry splitting by clearing only the at most \(d+1\) denominators at an individual position; the global lcm of denominators of all the quotient digits can be arbitrarily large.

## 2. Exact integer carries, and their local split

Extend the quotient digits by \(B_j=0\) for \(j<0\). Put \(A_j=\sum_{i=0}^d f_i B_{j-i}\). From \(F(Y)q=w(2^n+c)\) we have
\[
               \sum_j(A_j-D_j)Y^j=0,\qquad
 D_0=wc,\quad D_m=w2^t,\quad D_j=0\ (j\notin\{0,m\});
\]
when \(m=0\) the theorem is vacuous, so take \(m\ge1\). No positivity or base-digit constraint is imposed on the \(D_j\). There are exact integer carries \(T_0=0\),
\[
                   A_j+T_j=D_j+YT_{j+1}.                    \tag{5}
\]
Inductively \(T_{j+1}=Y^{-(j+1)}\sum_{h=0}^j(A_h-D_h)Y^h\) is an integer because the finite polynomial sum is zero. Since \(|A_j|\le(d+1)H(Y-1)\), \(|D_0|\le |c|H\), and \(D_j=0\) for \(1\le j<m\), induction gives \(|T_j|\le(d+1+|c|)H\) for \(1\le j\le m\). This bound uses only the base-digit range \(0\le B_j<Y\), not the sign pattern of \(F\).

Let \([a,b]\subseteq[1,m-1]\) be a compressed run, and choose any representations (1) throughout it. Write \(u_j=U_j/W_j,\ v_j=V_j/W_j\). For any \(a+d\le j\le b\), substituting (1) into (5) gives
\[
 Y\left(\sum_{i=0}^d f_i u_{j-i}-T_{j+1}\right)
          =\sum_{i=0}^d f_i v_{j-i}-T_j.
\]
Multiply by the lcm of its \(d+1\) digit denominators, which is at most \(K^{d+1}\). The right side becomes an integer of absolute value
\[
        \le [2(d+1)+|c|]H K^{d+2}<Y
\]
by (2), while the left side is an integer multiple of \(Y\). Therefore both vanish exactly:
\[
               \sum f_i u_{j-i}=T_{j+1},\qquad
               \sum f_i v_{j-i}=T_j.                         \tag{6}
\]
For \(a+1\le j\le b\) define \(z_j=v_j-u_{j-1}\), of rational logarithmic height at most \(2\log K+\log 2\). Subtract the first equality of (6) at \(j-1\) from the second at \(j\). We obtain the exact rational recurrence
\[
                 \sum_{i=0}^d f_i z_{j-i}=0,
                                    \qquad a+d+1\le j\le b.  \tag{7}
\]
Its characteristic polynomial is the reciprocal \(T^dF(1/T)\), with nonzero leading and constant coefficients and no root of unity. It is not necessary that the recurrence be simple or irreducible.

## 3. Bounded-height runs of a recurrence with no root-of-unity factor

We give the height-growth argument in detail since it also covers repeated characteristic factors. Let a degree-\(d\) integer annihilator have nonzero leading and constant and coefficients bounded by \(H\), with no root-of-unity factor. Suppose a nonzero rational sequence satisfies its homogeneous recurrence on a consecutive interval of \(J\ge d\) entries, each of logarithmic height \(\ll\log(2K)\). Extend its first \(d\) entries uniquely as a two-sided rational sequence with that annihilator, using nonzero leading and constant coefficients. This extension agrees with the entire interval. If it is not identically zero, its unique monic minimal annihilator \(P\in\mathbb Q[T]\) divides the given characteristic polynomial by polynomial division. Choose any irreducible factor \(G_0\mid P\) and apply the complementary polynomial \(P/G_0\) in the forward shift to the extended sequence, scaling that polynomial to be integral. The resulting sequence \(y_j\) is nonzero by minimality and is annihilated by \(G_0\). Only at most \(d+1\) consecutive original entries are used in this operation.

The scaled complementary polynomial has coefficient logarithmic heights \(O_d(1+\log H)\). Indeed it is a primitive integer factor of the given integer polynomial up to an integer scalar chosen to make it primitive; by Gauss's lemma its leading coefficient divides the primitive leading coefficient, and the elementary root bound \(1+H\) and fixed-degree symmetric-function formulas bound its coefficients by \(H^{O_d(1)}\). Thus on the original interval shortened by at most \(d\) entries, \(y_j\) has logarithmic height \(O_d(1+\log H+\log(2K))\). Let \(\lambda\ne0\) be a root of \(G_0\), degree \(g\le d\), and \(K_0=\mathbb Q(\lambda)\). Its height is \(O_d(1+\log H)\). It is not a root of unity.

By separability and the nondegenerate trace pairing, the nonzero rational sequence \(y_j\) has an expression
\[
                         y_j=\operatorname{Tr}_{K_0/\mathbb Q}
                                             (\beta\lambda^j)
\]
for a nonzero \(\beta\in K_0\), after indexing the extended sequence from any fixed origin. To see this, solve for \(\beta\) in the basis \(1,\lambda,\dots,\lambda^{g-1}\) from the first \(g\) consecutive values: the trace Gram matrix \((\operatorname{Tr}(\lambda^{i+j}))_{0\le i,j<g}\) is nonsingular. The resulting trace sequence satisfies the same irreducible recurrence and agrees with the \(g\) initial values, hence with the whole two-sided sequence. The same Gram matrix recovers \(\beta\lambda^j\) from the \(g\) consecutive values starting at \(j\). Its entries have rational height \(O_d(1+\log H)\) by the elementary height inequalities for powers and sums of conjugates. Cramer's rule at this fixed dimension, and expansion in the same power basis, therefore give
\[
 h(\beta\lambda^j)\ll_d 1+\log H+\log(2K)
\]
whenever the \(g\) entries starting at \(j\) lie in the shortened interval. Here \(h\) is the absolute logarithmic Weil height, agreeing with \(\log\max(|u|,|v|)\) for reduced rational \(u/v\). No estimates of complex root separation or fundamental units are needed.

Take the first and last such \(j,j'\), losing at most \(2d\) entries. Height multiplicativity and the quotient inequality give
\[
 (j'-j)h(\lambda)=h(\lambda^{j'-j})
                 \le h(\beta\lambda^{j'})+h(\beta\lambda^j)
                 \ll_d1+\log H+\log(2K).
\]
For any nonzero algebraic number of degree \(\le d\) not a root of unity there is a positive lower bound \(h(\lambda)\ge\delta_d>0\). Indeed the fixed-degree set with height \(\le1\) is finite by the elementary Mahler measure coefficient bound (Northcott); height zero nonzero numbers are roots of unity by Kronecker. This bound depends only on degree, not on the actual moving coefficients or field. Consequently every such nonzero interval has length \(J\ll_d 1+\log H+\log(2K)\) (shorter intervals are already included). Apply this to (7). It proves (3) unless the extended \(z\)-sequence is identically zero, or the run is too short even to supply \(d\) initial entries, which trivially satisfies (3).

## 4. The zero recurrence case is impossible over a long actual quotient block

If \(z_j=0\) throughout \([a+1,b]\), then \(v_j=u_{j-1}\) there. Put \(J=b-a\). The block of \(J\) base-\(Y\) digits telescopes exactly:
\[
 \sum_{j=a+1}^b B_jY^{j-a-1}=u_bY^J-u_a .
\]
Thus, putting \(s=\lfloor q/Y^{b+1}\rfloor\) and including the smaller digits below the block,
\[
 \left|u_b-(q/Y^{b+1}-s)\right|\le (K+1)Y^{-J}.
\]
Since \(b+1\le m\), the integer \(2^n/Y^{b+1}\) is a power of 2 and is coprime to \(N=p^E\). The genuine cofactor identity gives
\[
 q/Y^{b+1}-s=\frac{\rho}{N}+\frac{c}{N Y^{b+1}},\qquad
 \rho=2^n/Y^{b+1}-Ns,\qquad(\rho,N)=1.
\]
The reduced denominator of \(\rho/N\) is \(N\); that of \(u_b\) is at most \(K\). The height constraint (2) implies \(N>K\): indeed \(Y>2dH\) gives
\[
          Y^d/2\le F(Y)\le(d+1)H Y^d,\qquad
          Y^d/(2H)\le N\le(d+1)H Y^d,
\]
and \(Y>2H K\). Hence the two rationals are different and their distance is at least \(1/(KN)\). But
\[
 KN|u_b-\rho/N|
     \le 2(d+1)H K^2Y^{d-J}+|c|K/Y^{b+1}<1
                                      \quad\hbox{if }J\ge d+2,
\]
by (2): the first term is \(<2(d+1)/(C_{d,c}Y)\) and the second \(<1/2\). This is a contradiction. Therefore the zero-recurrence run has length \(J+1\le d+2\). This completes (3). To get (4), if \(M\) of the \(m-1\) interior digits fail the test, then the other digits fall into at most \(M+1\) compressed runs, all bounded by (3). Solve the resulting length inequality, enlarging \(C'_{d,c}\).

## 5. Concrete Hankel versions on joint actual words

At any true segmented modulus with the height bound from the cited polynomial gap theorem, \(H=\exp(O_{c,d,E}(\sqrt k))\), apply the above result to the \(k\)-bit binary words of the actual quotient's base-\(Y\) digits. For example, any such block with deficient \((k-R)\times(R+1)\) rational Hankel rectangle and \(R(R+3)/2\le k\) has a periodic extension with the representation (1), \(K=3^R\), by the same block proof used for the modulus. This includes leading zero blocks and zero-order extensions. Condition (2) is automatic for \(R=O(\sqrt k)\) as \(k\to\infty\). Taking the largest allowed \(R\), every run of \(O_{c,d,E}(\sqrt k)\) interior quotient digits must contain a block failing that rank test (use a sufficiently large constant in the run length). There are \(\gg_{c,d,E} n/k^{3/2}-O(1)\) such failures. At polynomial-height owners \(k\asymp_{d,E}\log n\), this is \(\gg n/(\log n)^{3/2}\) nonzero actual quotient blocks.

A distinct nonperiodic version uses \(K_R=2(R+1)^{(R+3)/2}\) and any \(R\ge1\) with \(2^{k-R}>K_R\). The same bordered-gap calculation as [the nonperiodic prime-power prefix proof](shifted-power-actual-prime-power-word-multiplicative-gaps.md), §2, gives (1) for any deficient block. It does not require the block integer to be a prime power: if its first column is zero, take the zero-order relation, \(U=0,W=1,V=-B\) with \(|V|<2^R\); otherwise use the earliest dependent column \(t\ge1\), and perform the integral \(2z-1\) gap exclusion and evaluation. Choose the common sign of \(W\ne0\) positive; no odd normalization or coprimality with a prime factor is needed for (1). This gives integer \(U,W,V\) of the asserted coefficient bound even for leading zeros.

For any fixed \(0<\gamma<2\log 2/(d+2)\), take \(R\le\gamma k/\log k\); then \(\log K_R\le(\gamma/2+o(1))k\), \(\log H=O(\sqrt k)\), and both \(2^{k-R}>K_R\) and (2) hold for large \(k\). Consequently every sufficiently long \(O_{c,d,E,\gamma}(k)\) interior run has a block failing this substantially larger Hankel cap, yielding \(\gg n/k^2-O(1)\) such full-rank-at-cap blocks. More finely the run length and failure count retain the dependence \(1+\log H+\log K_R\) of (3)--(4). No whole-quotient recurrence is assumed to exist.

This is a direct restriction on the genuine concomitant quotient of each recognized modulus, without counting any modeled phase. It does not force unrestricted actual moduli to be polynomial-shaped, nor does it prove that the required quotient complexity is impossible.

## Exact checks at genuine fixed \(+3\) contacts

Two actual primes and exponents used in exact modular checks were
\[
 \begin{array}{r|r|r}
 p&k&n\\\hline
 16381&14&255241364\\
 536870909&29&1745640161045622899
 \end{array}
\]
with \(p=2^k-3\), \(n\equiv0\bmod k\), and exact \(p^2\mid2^n+3\) verified by modular powering. Both primalities were verified by trial division through the square root. Here \(F(T)=(T-3)^2,w=1,H=9\).

No gigantic quotient integer need be materialized: for \(1\le j\le m\), since \(2^{n-jk}\) is integral and coprime to \(p^2\), the small correction \(3/Y^j<1\) gives
\[
 B_j=\left\lfloor(2^{n-jk}\bmod(NY))/N\right\rfloor,\quad N=p^2.
\]
For \(d\le j\le m\), the true carry can also be obtained exactly by
\[
 T_j=w(2^{n-jk}\bmod N)-
             \sum_{i=1}^{d} f_i\sum_{\ell=j-i}^{j-1}
                                      B_\ell Y^{\ell+i-j}.
\]
This follows by truncating \(q\) below \(Y^j\) in \(F(Y)q=w(2^n+c)\): its fractional quotient has the stated remainder divided by \(N\) plus \(c/(NY^j)\), while the displayed double sum removes convolution terms above the truncation. At 1,000 selected interior indices for each actual contact, the recovered carries passed (5) exactly with maximum absolute value 9.

For the second prime take \(K=40\); inequality (2) is strict, \(18\cdot9\cdot40^4=414720000<536870912=Y\). Its last four padded interior digits, at \(j=m-4,m-3,m-2,m-1\), are exactly \(27,6,1,0\), with all their carries zero. They are compressed by \(u_j=0,v_j=-B_j\). The two full local carry-splitting equations in (6), at \(j=m-2,m-1\), pass exactly. The single nontrivial \(z\)-recurrence test at \(j=m-1\) gives \(9z_{m-1}-6z_{m-2}+z_{m-3}=0\); the sequence is nonzero and its characteristic polynomial is the repeated factor \((3T-1)^2\) up to sign. These checks use actual fixed-shift square contacts and their real quotient digits, not interpolated or synthetic starts. They merely check the local formulas, not the asymptotic height argument.

### Sharp height-sensitive run bound for the genuine primitive polynomial power

In the actual segmented modulus setting the preceding factorization theorem gives primitive \(F=G^a\), with \(G\) irreducible and noncyclotomic. Set \(H_F=\max(2,\max_i|f_i|)\), omitting the possibly much larger multiplier \(w\). Under the same local condition (2) (which still uses \(H\) including \(w\)), the run bound improves to
\[
                  O_d\!\left(1+\frac{\log(2K)}{1+\log H_F}\right).          \tag{8}
\]
Indeed the nonzero-sequence argument of §3 now has only one possible irreducible reciprocal factor. For any of its roots \(\lambda\), the degree identity and the reciprocity of Weil height give
\[
 d\,h(\lambda)=a\log M(G)=\log M(F),
\]
where \(M\) is Mahler measure. The elementary coefficient bound \(H_F\le 2^{d+1}M(F)\) and the same fixed-degree positive height minimum imply \(h(\lambda)\gg_d1+\log H_F\). All of the complementary-polynomial and trace-recovery height bounds in §3 use only the recurrence's coefficients and thus are \(O_d(1+\log H_F+\log(2K))\), independently of \(w\). Dividing the resulting linear growth inequality by the sharper lower bound on \(h(\lambda)\) proves (8); the zero-sequence branch already has bounded run length by §4.

Consequently, if \(\log(2K)\ll_d1+\log H_F\), a positive fraction of all interior actual quotient digits must fail (1). For example, on segmented moduli with \(\log H_F\gg\sqrt{k}\), using periodic binary-block caps \(R\asymp\sqrt{k}\) and \(K=3^R\) gives \(\gg_{c,d,E}n/k-O(1)\) actual quotient blocks failing that rank cap (hence \(\gg n/\log n\) at polynomial-height roots). This sharper conclusion has the stated modulus-height hypothesis; no lower bound of order \(\sqrt{k}\) on the coefficient height of *every* recognized modulus is asserted.