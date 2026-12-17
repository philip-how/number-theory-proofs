# Exact factorial lift tests at every split rational anchor

*AI-assisted proof note, December 2026. This is a local arithmetic test for actual factorial values. It does not assert that the relevant test succeeds for infinitely many primes.*

Let \(m\ge2\), \(p\ge5\) be prime with \(p\equiv1\bmod m\), and \(1\le a<m\) be coprime to \(m\). Put \(r=(p-1)/m\), \(n_0=ar\), and \(t=-a/m\). For \(0\le n<p\) define the signed rational transfer \(v/u\) by
\[
 \frac{v}{u}=\frac{\prod_{j=1}^{n}(j+pt)}{\prod_{j=1}^{n_0}(j+pt)}.
\]
The factors here are \(p\)-units, and the ratio is just a short product or reciprocal across the chosen anchor. Write \(W=((p-1)!+1)/p\), \(H_n^{(j)}=\sum_{i=1}^n i^{-j}\), and \(H_n=H_n^{(1)}\).

We give a construction of \(\Gamma_p(a/m)^m\) from an integer polynomial and an exact formula for its product with \((n!u/v)^m\) at every fixed \(p\)-adic depth. In particular, the comparison with \((-cu/v)^m\) tests \(p^k\mid n!+c\) after the actual tame root \(n!\equiv-c\bmod p\) is selected.

## A normalized Gauss polynomial with separated valuations

Let \(\omega\) be the Teichmüller character and \(\chi=\omega^{-r}\). For \(i\) coprime to \(m\) in \(1,\ldots,m-1\), put
\[
 G_i=\sum_{x\in\mathbb F_p^\times}\chi^i(x)\zeta_p^x,\qquad
 \Xi_i=(-1)^{m+1}G_i^m/p,\qquad
 P(Y)=\prod_{(i,m)=1}(Y-\Xi_i).
\]
The action on \(\zeta_p\) multiplies \(G_i\) by a root of unity of order dividing \(m\), so \(\Xi_i\in\mathbb Q(\zeta_m)\). The conjugates permute \(i\). In the chosen split \(p\)-adic embedding, the [Gross–Koblitz formula](https://annals.math.princeton.edu/1979/109-3/p06) gives
\[
 \Xi_i=(-1)^{i+1}p^{\,i-1}\Gamma_p(i/m)^m.
 \tag{1}
\]
Here \(G_i=-\pi^{ir}\Gamma_p(i/m)\) and \(\pi^{p-1}=-p\). All \(p\)-adic valuations in (1) are nonnegative, also at other primes above \(p\) by Galois conjugation; away from \(p\) integrality is immediate. Thus \(P\in\mathbb Z[Y]\).

Put \(d_a=\sum_{(i,m)=1}\min(i-1,a-1)\). The polynomial \(p^{-d_a}P(p^{a-1}Y)\) still has integer coefficients. Modulo \(p\) it is a nonzero constant times \(Y^{\#\{i>a:(i,m)=1\}}\) times a single linear factor with nonzero root. Indeed the roots of index below \(a\) contribute unit constants after scaling, that of index \(a\) contributes the linear factor, and the other factors contribute \(Y\). The unique nonzero root therefore lifts by Hensel. Multiplying that root by \((-1)^{a+1}\) gives \(\Gamma_p(a/m)^m\). No selection among multiple unit roots is required.

## The physical factorial correction at any fixed depth

Let \(S_j(t)\) denote the Faulhaber polynomial taking the value \(\sum_{b=0}^{t-1}b^j\) on nonnegative integers. For any fixed \(k\ge2\), with \(p>k+1\), set
\[
 \Lambda_k=
 a\log(1-pW)
 +m\sum_{j=1}^{k-1}\frac{p^j}{j}
   \left[(-t)^j H_n^{(j)}-(-1)^{j+1}S_j(t)H_{p-1}^{(j)}\right]
 \pmod{p^k}.
 \tag{2}
\]
The logarithm of \(1-pW\) is truncated at degree \(k-1\). Then
\[
 \log\!\big(\Gamma_p(a/m)^m(n!u/v)^m\big)\equiv\Lambda_k\pmod{p^k}.
 \tag{3}
\]
In particular the unit in parentheses is \(1\bmod p\). Given the tame condition \(n!\equiv-c\bmod p\) for a nonzero integer \(c\) prime to \(p\), there is an actual hit
\[
 p^k\mid n!+c
 \quad\Longleftrightarrow\quad
 \Gamma_p(a/m)^m(-c\,u/v)^m\equiv\exp(\Lambda_k)\pmod{p^k}.
 \tag{4}
\]
The exponential can again be truncated. Raising the ratio of two numbers in the same nonzero tame class to the \(m\)-th power preserves the \(p\)-adic distance to 1, so (4) is an equivalence. Without the tame condition it need not distinguish different roots.

For the derivation, use Morita's signed unit factorial for \(\Gamma_p\). Set \(q=n_0\). For a nonnegative integer \(b_0\), divide the factors in the ratio \(\Gamma_p(q+1+pb_0)/\Gamma_p(q+1)\) into complete blocks indexed by \(0\le b<b_0\). The full block is
\[
 (1-pW)\prod_{i=1}^{p-1}(1+pb/i).
\]
The boundary factors for \(i\le q\) telescope to \(\prod_{i=1}^q(1+pb_0/i)\). Taking logarithms and passing by continuity to \(b_0=t\in\mathbb Z_p\) gives the terms involving \(S_j(t)\) plus the boundary terms involving \(t^jH_q^{(j)}\). For the finite congruence all polynomial denominators are units under \(p>k+1\). Reflection at \(a/m\), with \(1-a/m=q+1+pt\), inverts this ratio; the reflection sign cancels the sign of \(\Gamma_p(q+1)\), since \(a/m\bmod p=p-q\). Finally the signed offset factors satisfy \(j/(j+pt)=(1+pt/j)^{-1}\), for the actual integer factors \(j\) between the two rows. They replace \(H_q^{(j)}\) by \(H_n^{(j)}\) at every order. Multiplying the logarithm by \(m\) gives (2).

In particular, using the usual full harmonic congruences \(H_{p-1}\equiv0\bmod p^2\) and \(H_{p-1}^{(2)}\equiv0\bmod p\), (3) reads at cube precision
\[
 p\,a(H_n-W)+p^2\left(\frac{a^2}{2m}H_n^{(2)}-\frac a2W^2\right)\pmod{p^3}.
\]
These congruences also follow by pairing \(i,p-i\) and summing inverse squares. The [exact character-count checker](../code/factorial-rational-anchor-gauss-check.js) verifies (3) in 1,504 cases at depths 2 through 5 without numerically approximating Gauss sums.

## A smaller integer coefficient at the lower anchor

At \(a=1\), let \(T=\sum\Xi_i\) and \(S=\sum_{i<j}\Xi_i\Xi_j\). All but \(\Xi_1\) have valuation at least one. Modulo \(p^2\), the only possible contribution from another root is \(\Xi_2\), when \(m\) is odd. Hence \(T\) is a unit, \(p\mid S\), and \(\Xi_1\equiv T-S/T\bmod p^2\). From (3), and then on the actual tame root for the square test, this gives
\[
 T(-c\,u/v)^m\equiv
 1+p\left(H_n-W+\frac{S/p}{T^2}\right)\pmod{p^2}.
 \tag{5}
\]
Here the multiplier is \(T\), not \(T^2-S\). The complex Gauss-sum absolute values give \(|T|\le\varphi(m)p^{m/2-1}\). For even \(m\), \(p^2\mid S\) and the displayed correction can be omitted modulo \(p\).

There is an exact trace valuation at prime-power anchors. For a divisor \(d\mid m\), let \(C_{m,d,s}\) count \(m\)-tuples of nonzero residues whose product is a \(d\)-th power and whose sum is \(s\). The nonzero sum fibers have the same size by scaling all entries. Expanding the Gauss powers and using the Ramanujan sum over \(i\) gives
\[
 pT=(-1)^{m+1}\sum_{d\mid m}d\,\mu(m/d)(C_{m,d,0}-C_{m,d,1}).
 \tag{6}
\]
For \(m=\ell^b\), only \(d=\ell^{b-1},\ell^b\) contribute. Cyclically permute the \(\ell\) blocks of entries of length \(m/\ell\); modulo \(\ell\) only the fixed tuples matter, with all blocks equal. Repeating the block therefore reduces the product condition from exponent \(\ell^{b-1}\) to \(\ell^{\max(b-2,0)}\), while the sum is multiplied by the unit \(\ell\bmod p\). Iterate to one entry with no product condition, where the difference between the zero and nonzero sum fibers is \(-1\). It follows from (6) that
\[
 v_\ell(T)=b-1.
\]
In particular, at fifths \(T\equiv1\bmod5\). In a backward window \(n=r-h\), \(v=5^h\) and \(u\), up to sign, is \(\prod_{i=0}^{h-1}(5i+1)\). If an actual square hits and \(K=(T(-c u)^5-v^5)/p\), then the corrected harmonic residue at the anchor is represented by
\[
 K/5^{5h}-5\sum_{i=0}^{h-1}(5i+1)^{-1}.
\]
For \(h>v_5(c)\), its reduced denominator has 5-adic exponent \(5(h-v_5(c))\). For \(h\le\alpha\log p/\log\log p\), \(\alpha<1/10\), its numerator is at most \(p^{1/2+5\alpha+o(1)}\) and its denominator is \(p^{o(1)}\), using the least common multiple of the harmonic denominators. Thus the reduced denominator can be identified by short-rational comparison. It reconstructs the candidate offset from the actual corrected harmonic residue; it does not predict how often that residue occurs.


## Local coefficient ratios at nonlowest anchors

List the coprime indices in increasing order \(i_1,\ldots,i_s\), and put \(v_j=i_j-1\), \(s_j=v_1+\cdots+v_j\). Let \(E_j\) be the \(j\)-th elementary symmetric coefficient in the roots \(\Xi_i\), with \(E_0=1\). The normalized integer coefficients \(e_j=E_j/p^{s_j}\) are units: the unique term of minimum valuation is the product of the first \(j\) roots. Put
\[
 R_j=e_j/e_{j-1},\qquad U_j=\Xi_{i_j}/p^{v_j}.
\]
In particular \(U_j\equiv R_j\bmod p\). At square precision the explicit local formula is
\[
 U_j\equiv R_j-p^{v_{j+1}-v_j}R_{j+1}
          +p^{v_j-v_{j-1}}\frac{R_j^2}{R_{j-1}}\pmod{p^2},
 \tag{7}
\]
where a missing neighboring term is omitted. For even \(m\) all gaps are at least 2, so (7) reduces to \(U_j\equiv R_j\bmod p^2\) at **every** anchor, not only the lowest one.

To see this, write \(e_j=(U_1\cdots U_j)D_j\). Each term of \(D_j-1\) is obtained by exchanging equally many small and large indices from the initial segment: it has the form \(p^\Delta\) times the ratio of the inserted units to the removed units, with \(\Delta\ge1\). Modulo \(p^2\) only the adjacent exchange \(j\mapsto j+1\) with valuation gap one can contribute. Substitute into \(U_j=R_j D_{j-1}/D_j\). More generally to compute at precision \(p^k\), omit exchanges of weight \(\Delta\ge k\), and evaluate the remaining unit ratios using precision \(p^{k-1}\); their errors are all multiplied by \(p\). This yields recursive recovery of all local roots using only integer coefficients and unit divisions. The [coefficient-ratio checker](../code/gauss-local-ratio-check.js) verifies 50 such local roots modulo \(p^6\) from exact character counts.

When isolating just one root, after scaling the characteristic polynomial at valuation \(v_j\), the \(l\)-th coefficient is \((-1)^l e_l p^{w_l}\), where \(w_l=s_l-s_j+(j-l)v_j\). For \(l\ge j\), \(w_l\ge(l-j)(l-j+1)/2\); for \(l\le j-1\), \(w_l\ge(j-1-l)(j-l)/2\). This follows by summing the strictly increasing integer valuations on the appropriate side. Thus only \(O(\sqrt{k})\) consecutive normalized coefficients near \(j-1,j\) are needed to Hensel-lift the simple nonzero root modulo \(p^k\). The lower bounds on \(w_l\) double for even \(m\).

For \(m>2\), the exact Gauss identity \(G_iG_{m-i}=\chi^i(-1)p\) gives \(\Xi_i\Xi_{m-i}=p^{m-2}\). It follows that \(e_j=e_{s-j}\) and that the normalized units at reciprocal anchors are inverse. One can also pair the roots in the real cyclotomic field: the degree-\(s/2\) polynomial with roots \(\Xi_i+\Xi_{m-i}\) for \(i<m/2\) has integer coefficients and strictly separated valuations at those roots. After normalizing such a root, the unique unit solution of
\[
 U_j+\frac{p^{m-2-2v_j}}{U_j}=\frac{\Xi_{i_j}+\Xi_{m-i_j}}{p^{v_j}}
\]
recovers the original unit. The elementary height bound
\[
 |e_j|\le \binom{s}{j}p^{j(m/2-1)-s_j}
\]
follows from the complex Gauss absolute values. The real polynomial obeys the same exponent bound with \(\binom{s}{j}\) replaced by \(2^j\binom{s/2}{j}\) in its lower half.

There is an additional cross-denominator reduction when \(4\mid m\). Write \(\mathcal U_m(i)=\Xi_i/p^{i-1}\) for a normalized unit at denominator \(m\). For \(i<m/2\) coprime to \(m\),
\[
 \mathcal U_m(i)
  =\frac{\mathcal U_m(m/2-i)}{\mathcal U_{m/2}(m/2-i)^2}.
 \tag{8}
\]
To prove it, let \(A=\chi^i\) and \(\phi\) be the quadratic character. Substituting \(z=2x-1\) in the Jacobi sum gives \(J(A,A)=A(4)^{-1}J(A,\phi)\), using the vanishing full sum of \(A\). The Gauss-ratio expression for these Jacobi sums gives \(G(A)G(A\phi)=A(4)^{-1}G(A^2)G(\phi)\). Raise to \(m\): the twist disappears, \(G(\phi)^m=p^{m/2}\), and \(A^2\) is the designated character at denominator \(m/2\). After inserting valuations and using reciprocity, the result is (8). In particular the highest lower-half anchor \(i=m/2-1\) uses just the lowest-anchor units at \(m\) and \(m/2\). At depth two these are the traces, so the rational coefficient has numerator and denominator height exponents \(m/2-1\) and \(m/2-2\), respectively. At arbitrary fixed depth the triangular valuation bounds keep the required coefficient heights at \(p^{O(m\sqrt{k})}\) instead of the crude order-\(m^2\) exponents from the middle of the coefficient list. These improvements concern evaluating the gate; they do not control corrected harmonic residues at the physical cutoffs.
