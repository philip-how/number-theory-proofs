# Sharp actual prime-power depth at short affine dyadic representations

*AI-assisted proof note, 23 December 2026. This is an unconditional restriction on actual prime-power divisors of a fixed shifted power in a specified prime-shape family. It does not bound unrestricted singleton owners or settle Erdős #1102.*

Fix an odd signed integer \(c\) with \(|c|>1\). Consider any sequence of genuine divisibilities
\[
 p^E\mid 2^N+c,\qquad 2^N+c\ne0,\quad p\to\infty,\quad E\ge2,
\]
together with representations
\[
 D2^k=wp+r,\qquad
 D,w\ge1\ {\rm odd},\quad r\ne0\ {\rm odd},\quad
 R=|r|,\quad (D,R)=1,\quad k\ge1.
\]
Let \(L=\log p,\ a=\log D,\ b=\log R\), using natural logarithms except where explicitly specified. Assume
\[
 \log(DRw)=o(L),\qquad DR>1.
\]
Then, uniformly along every such sequence, including any growing depths \(E\),
\[
 \boxed{\quad E L^2\le (1+o(1))N(a+b)\log 2.\quad} \tag{1}
\]
Equivalently \(ELk\le (1+o(1))N(a+b)\), because \(k\log2=(1+o(1))L\). Neither \(r\) nor \(w\) has to be fixed. In particular, a true square owner of \(2^N+3\) with \(D,R,w\le N^C\) has
\[
 \log p\ll_C\sqrt{N\log N}
\]
without an initial upper bound on \(p\). Section 4 below turns this into genuine density-one square-owner exclusions, including some families with no non-Wieferich assumption.

The earlier [affine carry note](dyadic-affine-modulus-carry-exclusion.md) gives fixed-offset and fixed-multiplier results, including stronger endpoints in some individual regimes; the [fixed-offset Padé depth theorem](dyadic-depth-odd-predecessor-height.md) supplies the growing-depth coefficient in a fixed-offset setting. The new point here is that a *single, suitably selected exact Padé identity* gives the same coefficient at every fixed depth even when the signed residual \(r\) moves and \(\log R\) dominates \(\log D\). The prior [signed unit-residual theorem](shifted-power-signed-odd-predecessor-depth.md) is the \(R=1\) special case in this short-coefficient range.

## 1. The integral Padé family

Put \(U=wp\) and \(z=-U/r\), a nonzero rational with denominator prime to \(p\). Indeed \(R=p^{o(1)}\) and \(p\to\infty\). Also \((U,R)=1\) by \(U+r=D2^k\) and \((D,R)=1\).

For integers \(m,\nu\ge0\) with \(m+\nu=E-1\), and \(j\ge E-1\), define
\[
 \begin{split}
 Q_\nu(z)&=\sum_{\ell=0}^\nu
 \binom{m+\nu-\ell}{m}
 \binom{j-m+\ell-1}{\ell}z^\ell,\\
 P_\nu(z)&=\sum_{\ell=0}^m(-1)^\ell
 \binom{m+\nu-\ell}{\nu}\binom{j+\nu}{\ell}z^\ell .
 \end{split}
\]
The binomial with lower index zero equals one, including at upper index \(-1\). The previously proved [binomial Padé identity](dyadic-depth-odd-predecessor-height.md) is
\[
 Q_\nu(z)(1-z)^j\equiv P_\nu(z)\pmod{z^E}. \tag{2}
\]
The coefficient recurrence also proves (2) whenever \(j>m\), including the varying-depth applications below. The special \(j=m=E-1,\nu=0\) is simply the full binomial expansion. Both polynomials have the indicated exact degrees in these ranges, and nonzero constant coefficient \(\binom{E-1}{\nu}\). Also
\[
 P_\nu(1)=(-1)^m\binom{j-1}{m},\qquad Q_\nu(1)>0. \tag{3}
\]
The first identity is the coefficient of \(t^m\) in \((1-t)^{-\nu-1}(1-t)^{j+\nu}=(1-t)^{j-1}\); the second follows from positivity. For \(j\ge E-1\) each adjacent pair satisfies
\[
 P_\nu(z)Q_{\nu+1}(z)-P_{\nu+1}(z)Q_\nu(z)
   =C_{\nu,j,E}z^E,\qquad C_{\nu,j,E}\ne0. \tag{4}
\]
Indeed (2) makes the left side divisible by \(z^E\), its first product has exact degree \(E\), and its second has degree \(E-2\). In particular each \(P_\nu,Q_\nu\) is coprime over \(\mathbf Q\), since a common factor would divide the adjacent monomial and their constants are nonzero. For growing \(E\), (4) holds whenever both chosen \(m\)'s are strictly smaller than \(j\); the same proof applies.

Write \(\Delta=jk-N\) and
\[
 A=D^j2^{\max(\Delta,0)},\qquad B=2^{\max(-\Delta,0)}.
\]
The actual depth condition gives
\[
 (-c)A\equiv B(U+r)^j=B r^j(1-z)^j\pmod{p^E}.
\]
Define integral polynomials in \(U\) by
\[
 Q^*(U)=r^\nu Q_\nu(-U/r),\qquad P^*(U)=r^m P_\nu(-U/r).
\]
Multiplying (2) by the appropriate unit denominators gives the exact integer congruence
\[
 (-c)A Q^*(U)\equiv B r^{j+\nu-m}P^*(U)\pmod{p^E}. \tag{5}
\]
We use (5) only with \(j+\nu-m\ge0\).

## 2. Fixed depth: choose the floor/ceiling and one Padé degree jointly

Suppose (1), or equivalently \(ELk\le(1+o(1))N(a+b)\), fails along a subsequence by some fixed relative margin. First take \(E\) fixed. There is \(\eta>0\) with
\[
 N(a+b)/k\le (E-\eta)L.
\]
Hence \(L\gg_E\sqrt N\) (since \(a+b\ge\log3\) and \(k\asymp L\)), so all fixed powers of \(N\) have logarithmic size \(o(L)\).

Let \(j_0=\lfloor N/k\rfloor,\ t=N-j_0 k\), and \(x=j_0a/L,\ y=j_0b/L,\ u=t\log2/L\). We have \(x,y\ge0,\ x+y\le E-\eta,\ 0\le u\le1+o(1)\). The elementary bound \(p^E\le |2^N+c|\) implies \(N\log2\ge EL-o(1)\), and thus \(j_0\ge E-1\) eventually.

Take a small fixed \(\delta\in(0,\eta/4)\); we may replace \(u\) by its truncation to \([0,1]\) at cost \(o(1)\). There is an integer \(\nu\) in \(0\le\nu\le E-1\) satisfying either the floor or the ceiling conditions:
\[
 \begin{array}{ll}
 {\rm floor}:& y+u-1+\delta<\nu<E-x-\delta,\\
 {\rm ceiling}:& y-1+\delta<\nu<E-x-1+u-\delta .
 \end{array} \tag{6}
\]
Indeed these two open intervals overlap, since \(E-x-y>2\delta\), and their union is \((y-1+\delta,E-x-\delta)\), of length greater than one. Every integer in that union is in the required range. Use \(j=j_0\) for the floor or \(j=j_0+1\) for the ceiling, and \(m=E-1-\nu\).

Since \(E\) is fixed and \(j=O(N)\), the coefficients of \(P_\nu,Q_\nu\) have logarithmic size \(O_E(\log N)=o(L)\). Also \(\log U=L+o(L)\) and \(a,b=o(L)\). Thus the left side of (5) has log absolute value at most \((x+\nu+o(1))L\) in the floor case, or \((x+1-u+\nu+o(1))L\) in the ceiling case. The right side is at most \((y+u+m+o(1))L\) for the floor, or \((y+m+o(1))L\) for the ceiling. The strict margins in (6) put both integer values at \(o(p^E)\), so (5) is an **exact equality**.

If \(j=m=E-1,\nu=0\), this is the full untruncated binomial and implies \(-c=2^N\), contrary to the nonzero row. Otherwise \(j>m,\ j+\nu-m\ge1\). Reducing the equality modulo \(D\), noting that \(U\equiv-r\bmod D\) and \(B,r\) are units there, gives
\[
 D\mid P_\nu(1)=(-1)^m\binom{j-1}{m}\ne0.
\]
Likewise the equality gives \(R\mid cQ^*(U)\) because \(R\) is coprime to \(A\). Reducing \(Q^*(U)\) modulo \(R\) leaves only its top term \(q_\nu(-U)^\nu\), where \(q_\nu\) is the nonzero coefficient of \(z^\nu\) in \(Q_\nu\); \(U\) is a unit modulo \(R\). Therefore
\[
 R\mid c q_\nu .
\]
In particular
\[
 a,b=O_{E,c}(\log(2N)). \tag{7}
\]
This is the key use of a single exact Padé equality: *both* a moving leading coefficient and a moving residual become polynomially bounded without an initial polynomial bound.

Let \(V=D2^k=U+r>0\). Denote the nonzero leading coefficients of \(P_\nu,Q_\nu\) by \(p_m,q_\nu\), respectively. Since all their coefficients and \(R\) are polynomially bounded in \(N\), the leading monomials dominate their evaluations for \(U\sim V=\exp((1+o(1))L)\). Both values are nonzero, and
\[
 \frac{|P^*(U)|}{|Q^*(U)|}
 =\left|\frac{p_m}{q_\nu}\right|V^{m-\nu}
 \bigl(1+O_{E,c}(N^{C_E}/U)\bigr).
\]
The small logarithmic error here is nonzero for all sufficiently large \(N\). To see this, the rational function \(P_\nu(z)/Q_\nu(z)\) is not a constant times \((1-z)^{m-\nu}\). When the degrees differ, the rational function has a finite nonzero value at \(z=1\) by (3), unlike a nonzero power of \(1-z\). When the degrees agree and are positive, a constant ratio would contradict coprimality. As \(E\ge2\) they cannot both be constant. Clearing denominators and shifting \(U\) to \(V=U+r\) gives a nonzero integral polynomial of bounded degree and coefficients bounded by a fixed power of \(N\) (one can clear \(|p_m|,|q_\nu|\) as well). Its large positive argument \(V\) cannot be a root by the elementary polynomial root bound. The sign of the ratio near infinity is determined by its leading terms, so taking absolute values has not introduced an additional zero.

Taking absolute values in the exact equality (5) now makes the nonzero real logarithmic form
\[
 \begin{split}
 \Lambda={}&\log|c|+(j-m+\nu)\log D
   +(\Delta-k(m-\nu))\log2\\
 &-(j+\nu-m)\log R+\log|q_\nu/p_m|
 \end{split}
\]
satisfy \(\log|\Lambda|\le -L+O_{E,c}(\log N)+o(L)\). All bases are positive rationals, and by (7) all have logarithmic heights \(O_{E,c}(\log(2N))\); the integer coefficients are \(O_E(N)\). Omit bases equal to one. The classical [Matveev real logarithmic-form bound](https://doi.org/10.1070/IM2000v064n06ABEH000314), Part II, Corollary 2.3, in degree one and at most five logarithms, gives
\[
 \log|\Lambda|\ge -O_{E,c}((\log(2N))^6)
\]
for the already verified nonzero form. No independence of the listed rational bases is required. Since \(L\gg_E\sqrt N\), this contradicts its upper bound. This proves the sharp coefficient in (1) at every fixed depth.

## 3. Growing depth

Suppose instead a fixed-margin violation has \(E\to\infty\). Use the floor \(j=\lfloor N/k\rfloor\), \(A=D^j,\ B=2^{N-jk}\). There is fixed \(\theta>0\) such that
\[
 j(a+b)\le(1-\theta)EL .
\]
The elementary size bound and \(k\log2=(1+o(1))L\) give \(j/E\ge1-o(1)\). Also \(j/E\ll L\) from \(a+b\ge\log3\). Choose two consecutive integers \(\nu,\nu+1\) close to \(jb/L+\theta E/3\). They lie between \(\theta E/4\) and \((1-\theta/2)E\) eventually after rounding, so both complementary degrees \(m=E-1-\nu\) are strictly smaller than \(j\). Consequently the integral identities of Section 1 hold for both.

As in the earlier Padé proof, the coefficient 1-norms have log size \(O(E\log(2+j/E))=o(EL)\): use \(\binom{E}{i}\le2^E\) and the standard binomial bound for upper indices \(\le j+E\) and lower indices \(\le E\). With \(U=\exp((1+o(1))L)\), \(R=\exp(o(L))\), \(\log B=O(L)\), the two log heights in (5) are at most
\[
 ja+\nu L+o(EL),\qquad jb+(E-1-\nu)L+o(EL).
\]
Here changing \(j+\nu-m\) to \(j\) in the contribution of \(\log R\) costs \(O(Eb)=o(EL)\). Both heights have a fixed proportion of slack below \(EL\). Thus (5) is exact for each of the two adjacent values of \(\nu\), with the same \(j,A,B\). Cancel the nonzero powers of \(r\) and substitute \(z=-U/r\), obtaining the two exact rational equalities
\[
 (-c) A Q_i(z)=B r^j P_i(z),\qquad i=\nu,\nu+1.
\]
Eliminating the nonzero constants contradicts (4) at \(z\ne0\). This proves (1) uniformly as \(E\) grows. The bounded-depth and growing-depth subsequences exhaust all possible violations.

If \(D=R=1\), the representation gives \(2^k=wp\pm1\). When \(w=p^{o(1)}\), \(k=O(L)\), so \(\operatorname{ord}_p(2)\le2k=O(L)\). But a supporting prime for \(2^N+c\) has \(-c\in\langle 2\rangle\bmod p\). A fixed sufficiently small rectangular box of integer products \(2^s(-c)^t\), with each exponent ranging up to a positive constant times \(L\), has distinct rational values by oddness and \(|c|>1\), and absolute values at most \(p/3\). They remain distinct modulo \(p\), so \(\operatorname{ord}_p(2)\gg_c L^2\), impossible. Thus this exceptional representation does not occur at unbounded supporting primes with short \(w\).

## 4. Actual square-owner clearance from a moving menu

For \(X<N\le2X\), let \(D_*,R_*,W\ge1\) be bounds depending on \(X\), and put
\[
 M=\log(2D_*R_*),\qquad
 F=D_*R_*\log(2W)+W\min(D_*,R_*).
\]
Assume \(D_*,R_*,W\le X^{C}\) for a fixed \(C\). Restrict to true square owners \(p>X\) admitting an allowed representation with \(D\le D_*, R\le R_*,w\le W\) and the oddness, sign and coprimality conditions above. There is no other upper bound on \(p\).

Every such representation has
\[
 k\ll_{c,C}\sqrt{XM}.
\]
Indeed for \(p\le \exp((\log X)^2)\) this follows directly from the representation. Otherwise all coefficients are short compared with \(L\), and (1) at depth two gives \(L\ll\sqrt{XM}\); the exceptional unit pair \(D=R=1\) was excluded at such large primes. For each fixed \(k,w,r\), the condition \(wp=D2^k-r\) imposes one class of \(D\bmod w\). The resulting elementary count of triples is \(O(D_*R_*\log(2W)+WR_*)\); exchanging \(D\) and \(R\) in the congruence gives \(O(D_*R_*\log(2W)+WD_*)\). Both signs are included; their minimum is \(O(F)\). A representation determines a unique candidate prime, whether prime or not. Duplicates only increase this upper bound.

Thus at most \(O_{c,C}(F\sqrt{XM})\) distinct primes can be square owners across the entire dyad. Each **ordinary** prime (non-Wieferich to base two) has square-depth order \(p\operatorname{ord}_p(2)>X\), and hence at most one hit in the interval. Consequently, for fixed \(\beta,\rho,\gamma\ge0\) with
\[
 \max\bigl(\beta+\rho,\gamma+\min(\beta,\rho)\bigr)<\tfrac12,
\]
the bounds \(D_*=X^\beta,R_*=X^\rho,W=X^\gamma\) give \(o(X/\log X)\) ordinary-square-hit rows. This is density one both on integer exponents and relative to prime exponents.

### Every owner, including common-Wieferich primes

For all actual square owners (not only ordinary ones), the order \(T=\operatorname{ord}_{p^2}(2)\gg_c L^2\). This follows by the same distinct-product box as in Section 3, using the genuine \(-c\in\langle2\rangle\bmod p^2\), with absolute values \(\le p/3\). Thus there are at most \(1+O_c(X/L^2)\) integer hits per candidate prime.

If the bounds \(D_*,R_*,W\) are polylogarithmic in \(X\), then for \(p>X\) we have \(k\asymp L\) and \(k\gg\log X\), uniformly. Summing over \(k\) proves the integer-row bound
\[
 \#\{\text{hit rows}\}\ll_c
 F\left(\sqrt{XM}+\frac X{\log X}\right).
\]
In particular \(F=o(\log X)\) suffices for density-one clearance, without an ordinariness hypothesis.

For prime exponents and \(T<X^{1/2}\), the actual hit class modulo \(T\) must be reduced, since every prime row exceeds \(X>T\). Brun--Titchmarsh and \(\varphi(T)\gg T/\log\log(3T)\) give \(O_c(X\log\log X/(k^2\log X))\) prime rows per candidate. Summing over \(k\gg\log X\) yields \(O_c(F X\log\log X/(\log X)^2)\). For \(T\ge X^{1/2}\), the integer count suffices: per candidate it is at most \(1+O_c(X/\max\{X^{1/2},k^2\})\); summing over \(k\) gives \(O_c(F(\sqrt{XM}+X^{3/4}))\), by splitting at \(X^{1/4}\). Therefore
\[
 F=o(\log X/\log\log X)
\]
suffices for relative-density-one prime-row clearance of **every** owner in this polylogarithmic affine menu, including common-Wieferich primes.

### Larger polylogarithmic menus with a third independent generator

If a given representation has \(2,|c|,D/R\) multiplicatively independent in \(\mathbf Q^\times_{>0}\), there is a stronger order bound. Modulo \(p\), \(D/R\equiv \pm2^{-k}\), and since \(-c\in\langle2\rangle\bmod p\), the three rational generators lie in \(\langle2,-1\rangle\), of size at most \(2\operatorname{ord}_p(2)\). A rectangular box of nonnegative powers, with sides a sufficiently small constant times \(L,L,L/M\), has distinct rational values with numerator and denominator at most \(p^{1/3}\). They remain distinct modulo \(p\), since a nonzero cross difference has absolute value \(<p\) for large \(p\). Hence \(T\ge\operatorname{ord}_p(2)\gg_c L^3/M\).

For these representations alone, the integer-row upper bound becomes \(O_c(F(\sqrt{XM}+XM/(\log X)^2))\). For prime rows with \(T<X^{1/2}\), it becomes \(O_c(F XM\log\log X/(\log X)^3)\); the large-period part is \(O_c(F(\sqrt{XM}+M^{1/3}X^{2/3}))\), splitting at \((MX^{1/2})^{1/3}\). For polylogarithmic bounds this gives relative-density-one prime-row clearance whenever
\[
 FM=o((\log X)^2/\log\log X).
\]
For all representations, those which fail the multiplicative independence condition must still use the preceding rank-two bound; no independence of an arbitrary menu is assumed.

These are restrictions on genuinely occurring factors, not a model of random first-contact phases. They do not imply that generic large square owners admit a short affine dyadic representation; unrestricted singleton ordinary and common-Wieferich square factors remain unresolved.


### Full polylogarithmic menus and uniqueness of the representation

The independence qualification in the last estimate can be dispensed with on the full menu by counting the exceptional ratios separately. Write \(|c|=c_0^e\), where \(c_0>1\) is an integer which is not a proper power. If \(2,|c|,D/R\) are multiplicatively dependent, oddness forces the exponent of 2 in a dependence to vanish. It follows that \(D/R\) is an integral power of \(c_0\): take prime valuations, whose common vector is primitive after dividing by \(e\). Since \((D,R)=1\), either \(D=1\) or \(R=1\), and the other is a nonnegative integral power of \(c_0\). Hence there are \(O_c(M)\) exceptional ordered pairs \((D,R)\) in the whole menu. Allowing both signs and every \(w\le W\) gives only \(O_c(MW)\) candidate primes per \(k\) for this subfamily.

Combining the rank-two and rank-three counts just proved, a **full** polylogarithmic affine menu has density-one clearance on integer rows whenever
\[
 MW=o(\log X),\qquad FM=o((\log X)^2),
\]
and relative-density-one clearance on prime rows whenever
\[
 MW=o(\log X/\log\log X),\qquad
 FM=o((\log X)^2/\log\log X).
\]
For example, at bounded \(W\) one may take \(D_*,R_*\le(\log X)^{1-\varepsilon}\) for any fixed \(0<\varepsilon<1\), and simultaneously exclude these genuine square owners on almost every prime row, regardless of ordinariness or multiplicative dependence.

There is also an exact uniqueness property. If \(p>X\) admits two representations in a polylogarithmic menu, eliminate \(p\) to obtain
\[
 w_2D_1 2^{k_1}-w_1D_2 2^{k_2}
 =w_2r_1-w_1r_2 .
\]
The right side has polylogarithmic magnitude, while \(2^{\min(k_1,k_2)}\gg X/(\log X)^{O(1)}\) divides it, so it vanishes for large \(X\). Oddness then forces \(k_1=k_2\), and the two reduced fractions \(D_i/|r_i|\) agree, with the same sign of \(r_i\). Coprimality gives \(D_1=D_2,\ r_1=r_2\), and then \(w_1=w_2\). This property restricts the possible short representations of a high prime; it does not ensure that one exists.
