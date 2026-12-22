# A short symmetric determinant certificate for non-Wieferich density above 18.8%

*AI-assisted proof note, 22 December 2026. Independently AI-audited. No human peer review or priority claim.*

Let \(N(X)\) be the number of odd primes \(p\le X\) such that \(p^2\nmid 2^{p-1}-1\). We prove, unconditionally,
\[
 \boxed{\displaystyle\liminf_{X\to\infty}\frac{N(X)}{\pi(X)}
 \ \ge\ \frac{2404199368366958447}{12763209459000000000}
 \ =\ 0.188369498760\ldots.}
\]
This gives a simplified exact-arithmetic proof exceeding the 16.00626595% lower bound in the 17 December manuscript [An explicit lower density bound for base-2 non-Wieferich primes](https://projectdiderot.com/papers/7861b2a2-c57a-42c6-9014-4e08d5e98999) (David Martinez, project initiator; OpenAI Codex, mathematical arguments). We use its exact half-interval rank theorem and [Bachmann's determinant construction](https://arxiv.org/abs/2612.09531v1). The method uses real nonsingularity, universal rank contributions, second-order valuations below the matrix dimension, and a small two-scale rational certificate. **Comparison with the earlier notes in this repository:** the stronger [optimized fourth-digit density bound](non-wieferich-density-optimized-fourth-digit.md) already reaches 33.59221% and uses the same underlying real nonsingularity and small-prime second-digit ideas, including [asymmetric truncation](non-wieferich-density-asymmetric.md). The present note is an independently rederived symmetric version with an elementary closed-form small-prime integral and a compact arithmetic certificate, not an improvement on that earlier bound.

The conclusion is about the total population of non-Wieferich primes. It does not establish density one, an upper bound for Wieferich primes of prescribed ranks, or squarefree infinitude in a fixed translate of powers of two.

## 1. The rational determinant is nonzero in every dimension

Write \(n\) for the matrix dimension. For \(a\ge1\), put \(I_a=\{2-a,4-a,\ldots,a\}\) and
\[
 D_k(a)=\sum_{i\in I_a}\left[\left(\frac2{|2i-1|}\right)^k-
                      \left(\frac3{|3i-1|}\right)^k\right],
 \qquad G_a=D_1(a),\quad H_a=D_2(a).
\]
The rational matrix from the cited papers is
\[
 K_{aa}=H_a,\qquad
 K_{ab}=\left(\frac1{b-a}-\frac1{b+a}\right)(G_a-G_b)\quad(a\ne b).
\]
Set \(M_a=n+a\) for odd \(a\) and \(M_a=\max(n+a,3a)\) for even \(a\), and \(L_a=2\operatorname{lcm}(1,\ldots,M_a)\). The integral matrix is \(A_n=(L_a K_{ab} L_b)_{1\le a,b\le n}\).

For clarity, the integrality and height estimate come from the denominator argument in the cited manuscript, Lemma 3. Each denominator in \(D_k(a)\) divides \(L_a\), and both \(|a-b|\) and \(a+b\) divide \(L_a,L_b\). The sole possible oversized denominator \(|3i-1|\) at odd \(a\) is even and its half is at most \(n+a\). The entries of \(K\) are polynomially bounded in \(n\), so the determinant expansion costs \(O(n\log n)\). Since \(\log\operatorname{lcm}(1,\ldots,m)=m+o(m)\), the row and column multipliers have total logarithm \(2\sum_{a\le n}M_a+o(n^2)=(13/4+o(1))n^2\). Thus for a nonzero determinant
\[
 \log|\det A_n|\le (13/4+o(1))n^2.                     \tag{1}
\]

We prove \(\det A_n\ne0\) for every \(n\). Divide row \(a\) of \(K\) by \(-2a\); the resulting real matrix is symmetric with off-diagonal entries \((G_a-G_b)/(a^2-b^2)\), and diagonal \(-H_a/(2a)\). Directly from the two new terms in \(I_{a+2}\),
\[
 G_{a+2}-G_a=\frac16\left[
 \frac1{(a+3/2)(a+5/3)}-\frac1{(a+1/2)(a+1/3)}\right].
\]
This is negative with absolute value at most \((a^{-2}-(a+2)^{-2})/6\). Telescoping for \(a,b\) of the same parity bounds the corresponding off-diagonal symmetric entry by \(1/(6a^2b^2)\).

For odd \(a\), each pair of terms at \(\pm i\) in \(H_a\) contributes positively: \((i-x)^{-2}+(i+x)^{-2}\) increases with \(x\in(0,i)\). The contribution at \(i=\pm1\) (or the single term at \(a=1\)) gives \(H_a>1.6\). For even \(a\), the \(i=0\) term is \(-5\), and all possible positive contributions are bounded by \(\sum_{i\ge2,\ i\ {\rm even}}(i-1/2)^{-2}<1\), giving \(H_a<-4\). Therefore each same-parity diagonal block is strictly diagonally dominant, one positive definite and one negative definite. The Schur complement of the positive block is negative definite. This gives nonsingularity, including dimensions having only one block. In particular (1) holds along every sequence of dimensions.

## 2. The rank bounds at primes above the dimension

We use the prior manuscript's Theorem 2. For an odd prime \(p\ge7\), put
\[
 s(p)=\lfloor p/4\rfloor-\lfloor p/6\rfloor.
\]
The locally scaled matrix on indices \(1\le a<p/2\), multiplying row and column \(a\) by \(p\) if \(a\) is even and \(p/3<a<p/2\), has rank \(s(p)\) when \(p\) is Wieferich and \(s(p)+2\lfloor p/6\rfloor\) otherwise.

Here is how we use the result. The leading principal block of \(A_n\) on indices \(a\le\min(n,\lfloor p/2\rfloor)\) is obtained from the appropriate submatrix of the local scaled matrix by additional integral \(p\)-local multipliers. The needed factors \(p\) occur in \(L_a\) at every exceptional index. Each restored index outside that leading block increases rank by at most two. Accordingly, with \(X=12n\), \(t=p/X\), and
\[
 w(t)=(\min(11t-1,1-t))_+,\qquad
 w_0(t)=(\min(7t-1,1-5t))_+,
\]
we have
\[
 v_p(\det A_n)\ge n w(t)-O(1)\quad(p\ {\rm Wieferich}),
 \qquad v_p(\det A_n)\ge n w_0(t)-O(1)\quad(\text{all }p).          \tag{2}
\]
The second bound, using the non-Wieferich rank, is an additional baseline; the first has the same weight as the prior manuscript. Both weights vanish outside \(p>n\). In (2), valuation is bounded below by the rank deficiency of the integral matrix modulo \(p\).

## 3. New universal valuations at primes below the dimension

Let \(\sqrt{3n}<p<n\) and \(k=\lfloor n/p\rfloor\). Thus every \(L_a\) has \(p\)-valuation one. Consequently \(A_n\) and \(B=p^2K\) have the same determinant valuation, since their row and column multipliers differ by \(p\)-adic units. The matrix \(B\) is \(p\)-integral.

All off-diagonal entries of \(B\bmod p\) vanish unless \(a\equiv\pm b\pmod p\). We examine a block belonging to \(0<u<p/2\). Use signed indices \(t_j=jp+u\), \(a_j=|t_j|\le n\), and multiply row \(a_j\) by \(\sigma_j=\operatorname{sgn}(t_j)\). This does not change valuation. Write
\[
 G_{a_j}=g_j/p+\widehat G_j,\qquad H_{a_j}=h_j/p^2+\widehat H_j
\]
by separating precisely the boundary summands with denominator divisible by \(p\). The remainders and \(g_j,h_j\) are \(p\)-integral, since \(p^2>3n\). The formulas for \(g_j,h_j\) are sums of the following contributions:
- for each odd \(v<2a_j/p\), add \(2/v,\ 4/v^2\) respectively;
- for each \(3\nmid v<3a_j/p\) with \(1+v\equiv a_j\bmod2\), subtract \(3/v,\ 9/v^2\), respectively.

Indeed \(|2i-1|=pv\) has two candidate integer \(i\) of opposite parity for odd \(v\); exactly one is in \(I_{a_j}\) when the displayed strict bound holds. For \(|3i-1|=pv\) one sign is integral exactly when \(3\nmid v\), with the displayed parity. These statements follow also from \(I_a=\{i:i\equiv a\bmod2,\ |i-1/d|<a\}\) for \(d=2,3\).

Consider odd \(u\) satisfying \(u\le n-kp\) and \(u<(k+1)p-n\). Its block is exactly \(j=-k,\ldots,k\). For odd \(u\), \(g_j=g_{-j},h_j=h_{-j}\) as exact rationals, and \(g_0=h_0=0\). The thresholds \(2j\pm2u/p\) cross no allowed odd integer; the \(3j\pm3u/p\) comparison excludes \(3j\), and the possible adjacent \(3j\pm1\) have the wrong parity. All these arrays are identical for every odd \(u\) with this block size.

After row sign normalization the off-diagonal factor in \(K\) is
\[
 \frac1{t_l-t_j}-\frac1{t_l+t_j}.
\]
Thus the block of \(B\bmod p\) is the symmetric matrix \(M\) with off-diagonal entries \((g_j-g_l)/(l-j)\) and diagonal \(\sigma_jh_j\). Reflection \(j\mapsto-j\) conjugates \(M\) to \(-M\), even as a rational matrix. On the reflection-symmetric space of dimension \(k+1\), \(M\) maps into the antisymmetric space of dimension \(k\). Hence there is a nonzero reflection-symmetric vector \(v\) in the kernel modulo \(p\), which is both a left and a right null vector. Choose the same vector and an exactly symmetric lift for each of these odd-\(u\) blocks.

We now show that the *first-order residual bilinear form* vanishes between every pair of these null vectors. Within one block, for \(j\ne l\),
\[
 B_{jl}\equiv M_{jl}
       +p\frac{\widehat G_j-\widehat G_l}{l-j}
       -p\frac{g_j-g_l}{2u}\pmod {p^2},                         \tag{3}
\]
and \(B_{jj}\equiv M_{jj}\pmod {p^2}\).
We have \(\widehat G_j\equiv\widehat G_{-j}\pmod p\). To verify this for \(j>0\), telescope the differences \(G_{a+2}-G_a\) over \(a=jp-u,jp-u+2,\ldots,jp+u-2\). Their two boundary terms are
\[
 g_-(a)=\frac1{a+1/2}-\frac1{a+1/3},\qquad
 g_+(a+2)=\frac1{a+3/2}-\frac1{a+5/3}.
\]
Under \(a\mapsto2jp-a-2\), each \(p\)-unit term pairs with the negative of the other modulo \(p\). If its denominator is divisible by \(p\), so is the reflected denominator; both are removed in forming the hatted remainders. Cancellation proves the congruence.

The first correction in (3) is therefore anti-centrosymmetric and the second skew-symmetric modulo \(p\). On a symmetric lift \(v\), the leading quadratic form \(v^TMv\) vanishes exactly over the rationals, and both corrections have zero quadratic form modulo \(p\). Thus \(v^TBv/p\equiv0\pmod p\).

For two different odd-\(u,u'\) blocks the off-block entries vanish modulo \(p\); after dividing by \(p\) they are, up to the row factor \(2u/(u'^2-u^2)\), \(g_j-g_l\). The two blocks have identical arrays and identical chosen \(v\). The bilinear sum is zero. This proves the asserted first-order vanishing on the entire subspace \(S\) spanned by the chosen null vectors.

For completeness, if the total nullity of \(B\bmod p\) is \(d\), the \(d\)-dimensional first-order pairing between the left and right nullspaces is well-defined after division by \(p\). Lifting invertible row/column operations reduces to a Smith block having \(d\) positive elementary valuations, whose entries divided by \(p\) represent this pairing. Since its \(S\times S\) rectangle is zero, its rank is at most \(2(d-\dim S)\). At least \(\max(0,2\dim S-d)\) of the elementary valuations are at least two. Consequently
\[
 v_p(\det A_n)\ge d+\max(0,2\dim S-d)\ge 2\dim S.
\]
Odd \(u\) give \(\dim S\ge \tfrac12\min(n-kp,(k+1)p-n)-O(1)\). We have proved the universal bound
\[
 v_p(\det A_n)\ge\min(n-kp,(k+1)p-n)-O(1).                    \tag{4}
\]
This is a second-order valuation result, independent of the actual Fermat quotient of \(p\). In particular it applies to both Wieferich and non-Wieferich primes. First-order vanishing, not mere singularity of each block, is needed for the coefficient in (4).

## 4. Weighted inequalities at all cutoffs

For \(y=p/n\in(1/(k+1),1/k)\), the bound (4) divided by \(n\) is the tent function \(\min(1-ky,(k+1)y-1)\), with area \(1/(2k(k+1)(2k+1))\). Apply the prime number theorem on each of finitely many such bands and then let the number of bands tend to infinity. The sum of (4), weighted by \(\log p\) and divided by \(nX=12n^2\), has lower limit at least
\[
 I=\frac1{12}\sum_{k\ge1}\frac1{2k(k+1)(2k+1)}
  =\frac{3/2-2\log2}{12}.
\]
The identity follows by telescoping harmonic sums, using
\(1/(2k(k+1)(2k+1))=1/(2k)+1/(2(k+1))-2/(2k+1)\).

Combining (1), (2) and (4), whose small-prime and large-prime bands are disjoint, gives
\[
 \frac1X\sum_{\substack{p\le X\\p\ {\rm non\text{-}Wieferich}}}
     W(p/X)\log p\ge g-o(1),                                \tag{5}
\]
where
\[
 W=w-w_0,\qquad
 g=\frac{25}{66}-\frac{13}{48}+\frac{3/2-2\log2}{12}
   =0.117430015361\ldots>\frac{11743}{100000}.
\]
Here \(\int_0^1 w=25/66\); the baseline \(w_0\) reduces the weight lost on non-Wieferich primes. The piecewise linear \(W\) rises with slope \(11\) from \(1/11\) to \(1/7\), with slope \(4\) to \(1/5\), and decreases with slope \(-1\) to \(1\). Real nonsingularity means (5) is valid at every \(X\), first \(X=12n\) and then arbitrary \(X\) by rounding and continuity. In particular it holds simultaneously at any finite collection of fixed proportional cutoffs.

For an explicit rational lower bound on \(g\), use the first ten terms in \(\log2=2\sum_{j\ge0}3^{-2j-1}/(2j+1)\) and bound their tail by \(2\cdot9/(21\cdot3^{21}\cdot8)\). The resulting upper bound on \(\log2\) is \(15628494739817537/22547151857690460\); this gives \(g\ge31772548667999621/270565822292285520>11743/100000\).

## 5. A two-scale density certificate

Let \(\delta=\liminf N(X)/\pi(X)\). Along a sequence tending to this lower limit, pass to a weak limit of the measures \(X^{-1}\sum_{p\le X,\ p\ {\rm non\text{-}Wieferich}}\log p\,\delta_{p/X}\). The prime number theorem gives a density \(0\le f\le1\) for the limit, with
\[
 \int_0^1 f=\delta,\qquad \int_0^t f\ge\delta t\quad(0\le t\le1).
\]
Indeed replacing each \(\log p\) by \(\log X\) costs \(O(X/\log X)\) in total; apply the definition of the lower limit at each fixed \(tX\). Domination by Lebesgue measure follows from the prime number theorem for the full prime measure. By (5), for every fixed \(y\in(0,1]\),
\[
 \int_0^1 W(t/y) f(t)\,dt\ge gy.                            \tag{6}
\]
Extend \(W\) by zero outside \([0,1]\).

First we prove \(\delta>181/1000=b\). Put \(t_0=(1-b)/(5-b)=819/4819\), \(t_1=b+(1-b)t_0=1543/4819\) and \(r=4t_0=1-t_1\). The function \(h(t)=r-W(t)\) on \(0\le t\le t_0\), zero elsewhere, is nonnegative and nonincreasing. The cumulative lower bound gives \(\int h f\ge\delta\int h\). Also \(W\le r-h+(W-r)_+\). Hence if \(\delta\le b\), the integral of \(W f\) is at most \(b\int_0^{t_0} W+\int_{t_0}^{t_1}W =5422941/46382875 <11743/100000\). In this substitution the coefficient of \(\delta\) is nonnegative, and \(t_1-t_0=b(1-t_0)\). This contradicts (6) at \(y=1\).

Now choose the explicit function
\[
 J(t)=\frac{29}{20} W(t)+\frac{143}{100}W(100t/17)
           +\mathbf1_{[0,9/500]}(t).
\]
Since \(0\le f\le1\), \(\int J f\le\delta+\int(J-1)_+\). In the other direction, apply (6) at \(y=1,17/100\) and the cumulative bound at \(9/500\), with \(g>11743/100000\), \(b=181/1000<\delta\). This gives
\[
 \int J f\ge
 \left(\frac{29}{20}+\frac{143}{100}\frac{17}{100}\right)
       \frac{11743}{100000}+\frac9{500}\frac{181}{1000}
 =\frac{202078733}{10^9}.
\]
All that remains is a piecewise linear integral. The knots of \(J-1\) are \(0,17/1100,9/500,17/700,17/500,1/11,1/7,17/100,1/5,1\). The positive-part integrals on the successive intervals are
\[
 0,\ \frac{637}{2125000},\ 0,\ \frac{1377}{4468750},\
 \frac{2754}{2234375},\ \frac{458329}{2134979000},\
 \frac{458329}{739704000},\ \frac8{3625},\ \frac{32}{3625}.
\]
Their sum is \(174973828121377/12763209459000000\). Subtracting yields the claimed rational bound on \(\delta\), strictly greater than \(0.188\).

## Scope

This uses the previously published half-interval rank theorem and rederives explicit universal determinant divisibility, including small primes at which the original large-prime argument cannot be used. Independent AI mathematical audits checked the real nonsingularity, block symmetry, first-order pairing and valuation argument. The remaining density computation is exact rational arithmetic, reproduced in [the certificate](../checks/nonwieferich-density-certificate.cjs). This note has not been formalized in Lean or externally peer reviewed. It gives a simpler but weaker population-level estimate than the earlier optimized proof, and leaves the sparse primitive Wieferich obstruction in the actual fixed-shift squarefree problem unresolved.
