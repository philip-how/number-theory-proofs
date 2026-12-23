# Exact harmonic Fourier profile and arithmetic mismatch bounds at an actual Wieferich owner

*AI-assisted partial result, 23 December 2026. The bounds concern actual first Fermat-quotient digits of companion integer bases on the rank subgroup of a genuine base-2 Wieferich prime. The identities also hold on any Teichmüller subgroup; this allows exact finite checks without assuming hypothetical Wieferich primes. They do not rule out an unrestricted isolated Wieferich square owner.*

Write \(q_p(b)=(b^{p-1}-1)/p\bmod p\) for integers prime to an odd prime \(p\); its value depends on \(b\bmod p^2\). Let \(H\subset\mathbb F_p^\times\) be a subgroup of even order \(d\), and write \(k=(p-1)/d\). Denote the unique Teichmüller lift of \(x\in H\) modulo \(p^2\) by \([x]\), characterized by \([x]^{p-1}=1\bmod p^2\) and reduction \(x\).

Define the companion digit \(F(x)=q_p(1+[x])\) for \(x\in H\setminus\{-1\}\). The singular element \(-1\) is **excluded from all mismatch and nonzero-digit counts** below; for Fourier inversion alone make the canonical polynomial extension \(F(-1)=-1\).

When \(p\) is a true primitive square owner of \(2^n+1\), with \(d=\operatorname{ord}_p(2)=2n\) and \(p^2\mid 2^n+1\), LTE gives \(2^{p-1}\equiv1\bmod p^2\). Thus \(H=\langle2\bmod p\rangle\) satisfies
\[
 F(2^u\bmod p)=q_p(1+2^u)\qquad (0\le u<d,\ u\ne d/2), \tag{1}
\]
with no synthetic choice of lifts or integer bases. In particular this concerns ordinary companion plus values at the same actual prime. Their digits are not the valuation of the singular owner itself.

## 1. Exact harmonic block transform

Use \(H_a=\sum_{m=1}^a m^{-1}\in\mathbb F_p\) for \(0\le a\le p-1\), \(H_0=0\) (in equations with \(H_a\), the subscript distinguishes harmonic numbers from the subgroup \(H\)). Put
\[
 D_a=H_{k(a+1)}-H_{ka},\quad a=0,\dots,d-1,
\]
and extend periodically in \(a\bmod d\). Then the following identity is exact in \(\mathbb F_p\):
\[
 \boxed{\displaystyle
 D_a=\sum_{x\in H\setminus\{-1\}} F(x)(-x^{-1}-1)
                           (-x^{-1})^a .}                    \tag{2}
\]
Consequently the cyclic sequence \(D_a\) has precisely as many nonzero Fourier modes as there are nonzero companion digits \(F(x)\), \(x\ne-1\). No frequency is lost: the multipliers \(-x^{-1}-1\) are nonzero at every nonsingular place, and the frequencies \(-x^{-1}\) are distinct members of \(H\).

Here is a proof with the singular convention explicit. For \(x\ne-1\), the identity \([x]^p=[x]\) and the binomial expansion give
\[
 (1+[x])^p=1+[x]-p\sum_{m=1}^{p-1}(-x)^m/m\bmod p^2,
 \qquad F(x)=-\frac{\sum_{m=1}^{p-1}(-x)^m/m}{1+x}.
\]
The numerator vanishes at \(-1\), because \(H_{p-1}=0\). Polynomial division gives the extension
\[
 R(X)=\sum_{m=1}^{p-2}(-1)^{m+1}H_m X^m,\qquad R(x)=F(x).
\]
Indeed the coefficients of \((1+X)R(X)\) are \((-1)^{m+1}(H_m-H_{m-1})=(-1)^{m+1}/m\), with the boundary checked by \(H_{p-1}=0\). At \(-1\), \(R(-1)=-\sum_{m=1}^{p-2}H_m=-1\): the sum is \((p-1)H_{p-2}-(p-2)=1\) because \(H_{p-2}=1\).

Modulo \(X^d-1\), the coefficient of \(X^a\), \(0\le a<d\), in \(R\) is \((-1)^{a+1}T_a\), where
\[
 T_a=\sum_{m=0}^{k-1}H_{a+md}.
\]
This also holds at \(a=0\), as \(H_0=0\). Extend \(T\) periodically; \(T_d=T_0\) since \(H_{kd}=H_{p-1}=0\). For \(1\le a\le d\) its consecutive difference is
\[
 T_a-T_{a-1}=\sum_{m=0}^{k-1}\frac1{a+md}
      =k\left(H_{ka}-H_{k(a-1)}\right),                     \tag{3}
\]
where \(d=-k^{-1}\bmod p\), and the denominators after multiplication by \(k\) run through the block \(ka,ka-1,\ldots,k(a-1)+1\). None is zero. Thus \(T_a=T_0+kH_{ka}\). The constant has an exact arithmetic description:
\[
 T_0=(1-q_p(d))/d.                                           \tag{3a}
\]
Indeed in the ring modulo \(p^2\) the Teichmüller lifts of \(H\) are all \(d\)-th roots of unity. Differentiating \(X^d-1\) at its root \(-1\), with \(d\) even, gives
\(\prod_{x\in H\setminus\{-1\}}(1+[x])=d\bmod p^2\).
The additivity of \(q_p\) on products of units shows that the sum of their digits is \(q_p(d)\). With the canonical value \(-1\) at the singular element, the constant Fourier coefficient of \(R\) is \((q_p(d)-1)/d=-T_0\). This proves (3a). In particular for an actual base-2 Wieferich owner with \(d=2^{s+1}r^j\), this is \(T_0=(1-jq_p(r))/d\). Equivalently it is \(q_p(k)/d\), since \(q_p(d)+q_p(k)=q_p(p-1)=1\).

Discrete Fourier inversion on the distinct \(d\)-th roots of unity gives
\[
 (-1)^{a+1}T_a=d^{-1}\sum_{x\in H}F(x)x^{-a}.
\]
At \(x=-1\), \(F(-1)=-1\) contributes the constant \(1/d\) to \(T_a\). All other terms give
\[
 T_a=\frac1d-\frac1d\sum_{x\in H\setminus\{-1\}}F(x)(-x^{-1})^a .
\]
Taking the forward difference and using \(kd=p-1=-1\bmod p\) proves (2).

The reciprocity \(F(x)=F(x^{-1})\) holds for \(x\ne-1\), as \(1+[x^{-1}]=(1+[x])/[x]\) and \(q_p([x])=0\). Thus nonsingular nonzero digits pair except possibly at \(x=1\). In the actual base-2 Wieferich case \(F(1)=q_p(2)=0\), so their number is even.

## 2. A nonzero-digit lower bound

Let \(t\) count the nonzero digits \(F(x)\) with \(x\ne-1\). Then
\[
 \boxed{\displaystyle (k+1)t\ \ge\ d-k+1 .}                 \tag{4}
\]
For a genuine base-2 Wieferich owner one may round the lower bound to the next even nonnegative integer. It is nontrivial for index \(k<d+1\), becoming of order \(d^2/p\) for small index \(k\); it is not a universal lower bound of positive proportion.

Let \(z_x=-x^{-1}\), and take the monic recurrence polynomial
\[
 P(Z)=\prod_{\substack{x\in H\setminus\{-1\}\\F(x)\ne0}}(Z-z_x)
      =\sum_{i=0}^t P_iZ^i .
\]
By (2), \(\sum_{i=0}^t P_iD_{a+i}=0\) for every \(a\bmod d\). This includes \(t=0\): then \(P=1\) and the identity would say that every block difference is zero. As \(D_a\) is the sum of reciprocals in a length-\(k\) block, for each integer \(a=0,\dots,d-1-t\) no wrapping is needed, and we obtain \(d-t\) zeros of the rational function over \(\mathbb F_p\)
\[
 \mathcal R(X)=\sum_{i=0}^tP_i\sum_{m=1}^k\frac1{k(X+i)+m}.
\]
The \(k(t+1)\) potential poles are pairwise distinct: after scaling by \(k\), they are the consecutive negatives of \(1,\dots,k(t+1)\), and \(t\le d-1\) so \(k(t+1)\le p-1\). The function is nonzero since \(P_t=1\) and a pole in its last block cannot be canceled by any other shift. Its numerator over the product of these distinct linear denominators has degree at most \(k(t+1)-1\). For each of the designated zeros, all denominators lie in the nonzero range \(1,\dots,p-1\). The zero count forces \(d-t\le k(t+1)-1\), exactly (4). In particular this proof never assumes that the existing nonzero digits are random or uniform.

## 3. Sparse polynomial and rational prediction on the rank subgroup

A stronger form is a lower bound on the number of genuine mismatches against a proposed rational predictor of these companion digits. Let \(U,V\in\mathbb F_p[X]\), with \(V\ne0\), \(\deg V=m<d\). Reduce \(U\) modulo \(X^d-1\) and let \(s\) be the number of its nonzero monomials (including a constant term if present). Count as a mismatch each \(x\in H\setminus\{-1\}\) at which \(V(x)=0\) or
\[
          V(x)F(x)\ne U(x).
\]
Let \(t\) be this number. Then
\[
 \boxed{\displaystyle
 (k+s+1)t\ \ge\ d-(k+1)m-k-2s+1.}                           \tag{5}
\]
The numerator can of course be negative, in which case the bound says nothing. When \(m=s=0\) and \(V\) is constant nonzero, this is exactly (4). For polynomial predictors \(V=1\), use \(m=0\). For a fixed nonzero constant predictor, one obtains the slightly sharper \((k+1)t\ge d-k-1\).

To prove (5), write \(E(x)=V(x)F(x)-U(x)\) on all of \(H\), keeping the canonical convention at \(-1\). The support of \(E\) away from \(-1\) is contained in the designated mismatches (some poles can give \(E(x)=0\), which is harmless). Use the monic degree-\(t\) recurrence \(P\) with roots \(z_x=-x^{-1}\) at the designated mismatches; these are distinct and never \(1\). It annihilates the exponential sum \(\sum_x E(x)(z_x-1)z_x^a\). The possibly nonzero error at \(-1\) contributes nothing since \(z_{-1}=1\).

Write \(V(X)=\sum_{\nu=0}^m v_\nu X^\nu\). By \(x^\nu=(-1)^\nu z_x^{-\nu}\), (2) yields
\[
 D'_a=\sum_{\nu=0}^m v_\nu(-1)^\nu D_{a-\nu}
          =\sum_x V(x)F(x)(z_x-1)z_x^a .
\]
The difference between \(D'_a\) and the exponential sum annihilated by \(P\) is the predictor defect
\[
 G_a=\sum_x U(x)(z_x-1)z_x^a.
\]
A monomial \(c X^i\) contributes
\(cd[(-1)^{a+1}\mathbf1_{i\equiv a+1}-(-1)^a\mathbf1_{i\equiv a}]\)
to \(G_a\), by full subgroup orthogonality. This is supported at two adjacent cyclic positions, \(i-1,i\) modulo \(d\), not at an arbitrary interval. Thus the recurrence for \(D'_a\) is valid on every window \(a,\dots,a+t\) avoiding all these defects.

If \(m+t\ge d\), then \(t\ge d-m\) and (5) follows immediately, since its numerator is at most \(d-m\) and its denominator is positive (when the numerator is negative this is automatic). Otherwise take the \(d-m-t\) nonwrapping starts \(m\le a\le d-1-t\). Each adjacent defect pair excludes at most \(t+2\) of those starts: for a nonwrapping pair the two start intervals overlap or abut, and for the wrapping pair \(d-1,0\) at most the two endpoint starts can occur. There are at least \(d-m-t-s(t+2)\) good starts. Each is a zero of
\[
 \mathcal R_V(X)=\sum_{i=0}^t\sum_{\nu=0}^m
         P_i v_\nu(-1)^\nu\sum_{l=1}^k\frac1{k(X+i-\nu)+l}.
\]
Its shift coefficients are the Laurent product \(P(Z)V(-Z^{-1})\), nonzero in the integral domain \(\mathbb F_p[Z,Z^{-1}]\). Distinct shift blocks in \(-m,\ldots,t\) have disjoint poles, because their combined span consists of at most \(k(m+t+1)\le p-1\) consecutive residue positions. At least one shift coefficient is nonzero, so the rational function is nonzero. Its numerator degree is at most \(k(m+t+1)-1\). At every valid start each \(a+i-\nu\) lies in \([0,d-1]\), so denominators are again among \(1,\dots,p-1\). Even if the indicated lower bound on good starts is negative, the inequality
\[
 d-m-t-s(t+2)\le k(m+t+1)-1
\]
still follows, and simplifies to (5).

For the constant nonzero predictor \(U=c,V=1\), the only defects lie at positions \(0,d-1\). Instead use the \(d-2-t\) starts \(1\le a\le d-2-t\), all defect-free (if there are none the associated bound is already automatic). The same rational numerator estimate gives \(d-2-t\le k(t+1)-1\), or \((k+1)t\ge d-k-1\).

## 4. Norm-tier dichotomy at arbitrary index and at higher depth

For any odd prime \(r\) and \(i\ge1\) with \(r^i\mid d\), consider just the \(x\in H\) of exact multiplicative order \(2r^i\); these exist because \(d\) is even. Their negatives are all the primitive \(r^i\)-th roots. The cyclotomic identity
\[
 \prod_{\operatorname{ord}(x)=2r^i}(1+[x])=\Phi_{r^i}(1)
    =r\bmod p^2
\]
gives
\[
 \sum_{\operatorname{ord}(x)=2r^i}F(x)=q_p(r).               \tag{6}
\]
Because \(r^i>1\), the reciprocal pairs in this tier have two distinct members and none is singular. If \(q_p(r)\ne0\), every one of these tiers must contain at least two nonzero companion digits. This holds even when the index \(k\) is arbitrarily large, where (4)–(5) can be vacuous.

Here is the direct higher-depth form for an actual base-2 owner with \(d=2^{s+1}r^j\) and \(h=v_p(2^d-1)\ge2\). The integer \(2\) is congruent to its Teichmüller lift modulo \(p^h\): both solve \(X^d=1\), have the same reduction, and Hensel gives uniqueness since \(p\nmid d\). Thus all companions \(1+2^u\) in the tier have the genuine congruences modulo \(p^h\) used in the product. For \(p\)-adic units define the additive logarithm
\[
 \Lambda(b)=\frac{\log(b^{p-1})}{p-1}.
\]
Here \(\log\) is the convergent \(p\)-adic principal-unit logarithm, so it is additive, kills the Teichmüller part, and satisfies \(v_p\Lambda(b)=v_p(b^{p-1}-1)\). The exact norm identity of the full Teichmüller lifts gives the congruence
\[
 \sum_{\substack{0\le u<d\\\operatorname{ord}_p(2^u)=2r^i}}
                  \Lambda(1+2^u)
                 \equiv\Lambda(r)\pmod{p^h}.                \tag{7}
\]
All factors are \(p\)-units. Congruence follows because replacing congruent units modulo \(p^h\) changes the log by an element of \(p^h\mathbb Z_p\). Reciprocal pairing again preserves the logs modulo \(p^h\), since the powers of 2 have log zero at this precision.

Consequently, if \(v_p(r^{p-1}-1)<h\), every tier \(1\le i\le j\) contains at least two companion bases whose Fermat depth is no larger than \(v_p(r^{p-1}-1)\). Alternatively, if an entire tier has Fermat depth at least \(h\), then \(p^h\mid r^{p-1}-1\): the actual owner is also a Wieferich prime to the rank-prime base \(r\), to at least depth \(h\). When \(j\ge2\), \(p\equiv1\bmod r^j\) already yields \(r^j\mid p^{r-1}-1\), giving a high-depth mutual Wieferich pair. There is, however, a further restriction on the tame index \(k=(p-1)/(2^{s+1}r^j)\). Additivity and \(q_p(p-1)=1\) give
\[
                      j q_p(r)+q_p(k)=1 \pmod p.             \tag{8}
\]
At precision \(p^h\), the corresponding identity is
\[
                j\Lambda(r)+\Lambda(k)
                    \equiv\log(1-p)\pmod{p^h},
\]
since the base-2 term has depth at least \(h\) and \(\Lambda(-1)=0\). Thus in the simultaneous depth-\(h\) alternative \(q_p(r)=0\), \(q_p(k)=1\) exactly and \(\Lambda(k)\) has valuation one. In particular \(k\) must have a prime factor \(\ell\notin\{2,r\}\) with \(q_p(\ell)\ne0\). If \(k\) is supported only on the primes \(2,r\) (regardless of its size), the simultaneous Wieferich alternative is impossible and every displayed rank tier has at least two nonzero actual companion digits. This rules out a particular arithmetic alternative, not the owner itself. No exclusion of such mutual Wieferich pairs in general is established here.

## 5. Scope and checks

On the known true plus-owner \(p=1093\), \(d=364,k=3\), \(\operatorname{ord}_{p^2}(2)=364\) as well, so (1) uses the actual integer values \(1+2^u\). Direct modular exponentiation across all \(364\) exponents shows 352 nonzero companion digits and 11 zero digits away from the single excluded singular exponent \(u=182\). Inequality (4) gives at least 92 nonzero digits (with the parity improvement). The odd-order prime 3511 is not a plus owner and is not needed for this theorem.

The [exact Python checker](../checks/fermat-companion-digit-check.py), using all even subgroup divisors for primes up to 160 and several larger samples including the actual prime \(1093\), reproduced 5,144 block identities, 676 rational-predictor inequalities and 139 norm-tier identities modulo \(p^3\). Those are checks of the formulas, not the proof.

The predictor theorem concerns companion quotients at a particular true owner and is not a global count of Wieferich primes. Its interpolation lower bounds weaken at large index \(k\); the norm-tier dichotomy still holds but does not control the alternative of simultaneous Wieferich primes to bases 2 and \(r\). Even a nonzero companion digit does not contradict \(p^2\mid 2^n+1\). It therefore does not establish fixed-shift squarefree infinitude.