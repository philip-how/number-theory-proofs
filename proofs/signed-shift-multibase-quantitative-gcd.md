# Quantitative common gcd of actual signed shifted powers in independent bases

1 January 2027. The multi-base single-system bound extends from unshifted powers minus one to arbitrary fixed nonzero signed targets, without a cross-coprimality condition. The key is to divide each monomial coordinate by its fixed target monomial; the finite-place coordinate forms again have determinant one, even at primes dividing both a base and a target. This counts exceptional actual common-factor exponents, not squarefree individual values.

Fix multiplicatively independent positive integers \(A_1,\ldots,A_s>1,\ s\ge2\), and fixed nonzero integers \(U_i,B_i\) of either sign. Ignore the finite exponents for which any \(U_iA_i^N-B_i=0\), and put
\[
 G_N=\gcd_i |U_i A_i^N-B_i|.
\]
For \(0<\tau<1\), one has
\[
 \#\{N\ge1:\log G_N\ge\tau N\}
 \le\exp\bigl(O_{\mathbf A,\mathbf U,\mathbf B,s}(\tau^{-s/(s-1)})\bigr).
\]
In particular for any \(\epsilon>0\), among all \(N\in[X,2X]\) except \(O(X^\epsilon)\),
\[
 \log G_N\le C_{\mathbf A,\mathbf U,\mathbf B,s,\epsilon}\frac{N}{(\log X)^{(s-1)/s}} .
\]
The same conclusion holds for the subsequence of prime exponents. The count concerns the actual gcd with full valuations.

## 1. Rational normalized vector with unimodular forms

Write \(C=\sum_i\log A_i,\ M=mC\), choose
\[
 m=\lceil(4C/\tau)^{1/(s-1)}\rceil+1,\qquad r=(m+1)^s-1.
\]
Then \(r\tau\ge4M\). For multiindices \(0\le j_i\le m\) write \(A_{\boldsymbol j}=\prod_i A_i^{j_i}\), \(U_{\boldsymbol j}=\prod_i U_i^{j_i}\), \(B_{\boldsymbol j}=\prod_i B_i^{j_i}\), \(\boldsymbol M=(m,\ldots,m)\). At an exceptional exponent define
\[
 x_{\boldsymbol j}=(U_{\boldsymbol j}A_{\boldsymbol j}^N-B_{\boldsymbol j})/G_N,\qquad
 y_{\boldsymbol j}=x_{\boldsymbol j}/B_{\boldsymbol j}
 \quad(\boldsymbol j\ne\boldsymbol0),
\]
and \(y_{\boldsymbol0}=0\). The integer vector \(x\) is primitive, since it includes the unit-index coordinates \((U_iA_i^N-B_i)/G_N\). The rational vector \(y\) is allowed in the absolute Subspace Theorem over \(K=\mathbb Q\). For every finite prime \(q\), its sup norm satisfies \(1\le\|y\|_q\le\max_j|B_{\boldsymbol j}|_q^{-1}\); the lower bound uses a unit coordinate of \(x\), and the upper uses integrality of \(x\). Away from the fixed target support this norm is one. Over all finite primes the log of the product of these sup norms is therefore \(O_{\mathbf U,\mathbf B}(m)\).

Discard \(N\) below a fixed bound (depending on the bases and targets), so all \(|U_i|A_i^N/|B_i|>2\), and all primes \(q\mid\prod_i A_i\) have \(v_q(G_N)\ll_{\mathbf A,\mathbf U,\mathbf B}1\). To see the latter choose one \(i\) with \(q\mid A_i\); for such sufficiently large \(N\), \(v_q(U_iA_i^N-B_i)=v_q(B_i)\). This includes shared prime supports, since \(B_i\ne0\). The remaining signs do not matter.

At the real place use the \(r\) coordinate forms in \(y\); at each \(q\mid\prod_i A_i\) use the \(r\) forms \(y_{\boldsymbol j}-y_{\boldsymbol M}\) indexed by \(\boldsymbol j\ne\boldsymbol M\), including the zero index. The latter recover every coordinate (zero index is \(-y_{\boldsymbol M}\)), so determinants are \(\pm1\); coefficient heights and degrees are one, and at most \(2r\) forms occur. No evaluated form is zero: for large \(N\) each nonzero monomial quotient has absolute value \(>2\), and the quotient at \(\boldsymbol M\) has strictly larger absolute value than that at any other index. In all places the normalized form absolute values are \(\le1\): real coordinate forms by definition, finite differences by ultrametricity.

For \(t_{\boldsymbol j}=\sum_i j_i\log A_i\), one has
\[
 \log H(y)\le N(M-\tau)+O_{\mathbf U,\mathbf B}(m+1)
\]
because \(\log\|y\|_\infty\le NM-\log G_N+O_{\mathbf U,\mathbf B}(m+1)\). The real denominator also satisfies \(\|y\|_\infty\ge |y_{\boldsymbol M}|\ge \tfrac12|U_{\boldsymbol M}|e^{NM}/(|B_{\boldsymbol M}|G_N)\). Consequently the real coordinate ratio at index \(\boldsymbol j\) has log at most
\[
             -N(M-t_{\boldsymbol j})+O_{\mathbf U,\mathbf B}(m+1).
\]
For a finite difference indexed by \(\boldsymbol j\ne\boldsymbol M\) the numerator equals
\[
 \frac{U_{\boldsymbol j}A_{\boldsymbol j}^N/B_{\boldsymbol j}
                   -U_{\boldsymbol M}A_{\boldsymbol M}^N/B_{\boldsymbol M}}{G_N}.
\]
Since \(A_{\boldsymbol j}\mid A_{\boldsymbol M}\), its \(q\)-adic valuation is at least
\(N\sum_i j_i v_q(A_i)-O_{\mathbf A,\mathbf U,\mathbf B}(m+1)\). Dividing by the finite sup norm \(\ge1\) thus gives a normalized log absolute value at most
\[
             -N\Bigl(\sum_i j_i v_q(A_i)\Bigr)\log q
                    +O_{\mathbf A,\mathbf U,\mathbf B}(m+1).
\]
For the zero index the same expression has weight zero and we use the exact ultrametric bound.

## 2. A single exponent system

Use the nonnegative weights \(w_{iv}\) equal to \(M-t_{\boldsymbol j}\) at the real place and \((\sum_i j_i v_q A_i)\log q\) at a finite place. The total is exactly \(W=(r-1)M\), as in the unshifted theorem: finite summation recovers the \(t_{\boldsymbol j}\) sum excluding the largest index, and real summation excludes zero. Any positive weight is at least the fixed \(\min_i\log A_i\) or \(\log2\). Set \(\eta=\tau/(4M)\). After discarding at most \(O_{\mathbf A,\mathbf U,\mathbf B}(m^2/\tau+1)\) initial exponents, all the preceding error terms give
\[
 \log H(y)\le N(M-3\tau/4),\qquad
 \log(\text{normalized ratio})\le -(1-\eta)Nw_{iv}.
\]
For zero weights this is precisely the previously noted \(\le1\) bound. Thus for \(H(y)>1\),
\[
 \frac{\log(\text{normalized ratio})}{\log H(y)}
 \le-\frac{(1-\eta)w_{iv}}{M-3\tau/4}
 \le-\frac{w_{iv}}{M-\tau/2}.
\]
The last inequality follows by cross multiplication, since
\((M-\tau/4)(M-\tau/2)\ge M(M-3\tau/4)\).
Now \(r\tau\ge4M\) gives \(W/(M-\tau/2)\ge r+1\). As before the single fixed exponent system
\[
        d_{iv}=-(r+1/2)w_{iv}/W
\]
has sum \(-r-1/2\), nonpositive entries, and every entry dominates the logarithmic normalized ratio. We may therefore use Theorem 3.1 of Evertse–Ferretti (Ann. Math. 177 (2013), 513–590, DOI 10.4007/annals.2013.177.2.4); the individual determinant factors \(A_v\) in (3.7) are exactly one, not estimated. With \(\varepsilon=1/2\), height threshold \(r^{2r}\) and \(R\le2r,D=1,H^*=1\), at most \(\exp(O(r))\) proper rational subspaces contain all larger-height candidates.

A linear relation on one subspace gives after multiplication by \(G_N\) a nonzero exponential polynomial
\(\sum_{\boldsymbol j\ne0}u_{\boldsymbol j}(U_{\boldsymbol j}A_{\boldsymbol j}^N/B_{\boldsymbol j}-1)\).
Its bases \(A_{\boldsymbol j}\) together with 1 are distinct, so at most \(r\) real zeros by induction and Rolle's theorem. For low heights, \(G_N\le 2\max_i|U_i|\min_i A_i^N\) for large \(N\), so the real denominator lower bound and finite sup norm product \(\ge1\) give \(\log H(y)\ge NM/2-O_{\mathbf U,\mathbf B}(m+1)\). Thus \(H(y)\le r^{2r}\) permits \(N=O_{\mathbf A,\mathbf U,\mathbf B}(r\log r/m+1)\). Initial discarded exponents contribute only polynomially in \(\tau^{-1}\). With \(r=O_{\mathbf A,s}(\tau^{-s/(s-1)})\) the stated bound follows. To obtain the dyadic estimate choose \(\tau=K(\log X)^{-(s-1)/s}\), where \(K\) is large enough to bound the exceptional count by \(X^\epsilon\).

## 3. Exact shared-divisor scope

For the actual fixed shifted sequences \(A_i^N+c_i\), take \(U_i=1,B_i=-c_i\). Any shared prime-power \(q^h\) at the same original exponent \(N\) divides \(G_N\), so all such primes with their common valuation depth have log mass \(O(N/(\log X)^{(s-1)/s})\) outside \(O(X^\epsilon)\) exceptional exponents. This is independent of the heights of the individual prime owners and does not require primitive contact or any conjecture about Wieferich primes. Positive affine dilations and nonnegative offsets in the exponents are included directly by replacing \(A_i\) by \(a_i^{d_i}\) and taking \(U_i=a_i^{b_i}\), for exponents \(d_iN+b_i\) with fixed integers \(d_i\ge1,b_i\ge0\). For negative fixed offsets multiply the corresponding actual value by the fixed power \(a_i^{-b_i}\) and apply the theorem to this enlarged gcd (an upper bound for the original one). Multiplicative independence is unchanged under positive integer powers. It does not force a shared square owner or exclude an individual singleton.


## 4. Uniform growing coefficients and drifting offsets

The preceding constants can be tracked uniformly in the integer coefficient/target menu. Put
\[
 B=1+\sum_{i=1}^s\log(2|U_i B_i|).
\]
Every real or finite additive error in Section 1 is \(O_{\mathbf A,s}((m+1)B)\), including the bound on \(v_qG_N\) for \(q\mid\prod A_i\), after \(N\ge C_{\mathbf A,s} B\). Indeed \(\log|U_{\boldsymbol j}|,\log|B_{\boldsymbol j}|\le mB\); the condition \(N\ge C_{\mathbf A,s}B\) gives \(|U_i| A_i^N/|B_i|>2\) and \(v_q(U_i A_i^N)>v_q(B_i)\) whenever \(q\mid A_i\). The finite sup norms are bounded by the inverse target monomials as before. One can take the discarded initial interval in Section 2 to be \(N<C'_{\mathbf A,s}(m+1)^2 B/\tau\). For an exponent above this threshold, the lower height bound and \(B\ge1\) imply \(H(y)>r^{2r}\) once \(N>C''_{\mathbf A,s}r\log r/m\). The EF forms, the exponent system, dimension, and subspace-count constants do not depend on the coefficients at all.

Thus for \(\tau=K(\log X)^{-(s-1)/s}\), \(m\asymp_{\mathbf A,s,K}(\log X)^{1/s}\). For each fixed coefficient menu in which
\[
        B=o\bigl(X/(\log X)^{1+1/s}\bigr)
\]
uniformly as \(X\to\infty\), the same \(O(X^\epsilon)\) exceptional dyadic bound holds uniformly; the menu itself may be chosen anew at each dyadic scale. The threshold estimates apply to every \(N\in[X,2X]\) for large \(X\). If a set of coefficient menus has at most \(X^\zeta\) elements, a union bound gives \(O(X^{\zeta+\epsilon})\) exceptional exponents.

For example, keep fixed independent bases \(a_i\), fixed nonzero shifts \(c_i\) and fixed positive dilations \(d_i\). Fix \(h_1=0\) and allow integer offsets \(|h_i|\le X^\gamma\) for \(i=2,\ldots,s\), with \(0<\gamma<1/(s-1)\). Every menu of actual values \(a_i^{d_iN+h_i}+c_i\) fits the preceding bound after clearing negative offsets by their fixed base power, with coefficient height \(B=O(X^\gamma+1)\). There are \(O(X^{\gamma(s-1)})\) menus. Choose \(\epsilon>0\) so \(\gamma(s-1)+\epsilon<1\). On all but \(O(X^{\gamma(s-1)+\epsilon})=o(X/\log X)\) integers \(N\in[X,2X]\), simultaneously for every allowed offset tuple, the log mass of the actual common gcd is
\[
      O_{\mathbf a,\mathbf c,\mathbf d,s,\gamma}\bigl(N/(\log X)^{(s-1)/s}\bigr).
\]
In particular this is uniform on density-one prime centers. No restriction on the common prime heights or depths is needed. This is a shared-owner result across independent bases, not an exclusion of original singleton owners.
