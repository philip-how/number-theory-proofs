# Additive superlogarithmic native-bank lower bound for arbitrary finite shifted dyadic cohorts

31 December 2026. AI-assisted extension of the audited signed hyperbola lower bound. This gives a superlogarithmic **actual union bank** coefficient across arbitrary positive odd fixed shifts, including both independent cores and dependent power-ray cohorts, under finite ordinary contact support. A short two-coordinate collision, rather than a general S-unit gcd theorem, separates distinct primitive cores at high prime height. It is a necessary growth obstruction, not fixed-shift squarefree infinitude or exclusion of a general eventually squarefree shift.

## 1. Statement and true label multiplicity

Let \(\mathcal C\) be any finite nonempty set of different positive odd integers \(>1\). Suppose that for each \(c\in\mathcal C\), only finitely many ordinary base-2 primes ever divide a value \(2^n+c\) at a positive integer exponent. Eventual squarefreeness for each shift is a sufficient, stronger hypothesis. Let \(\mathcal B\) be the union of the actual base-two Wieferich prime-contact banks across this cohort (each prime counted once), and
\[
 B(Y)=\#\{q\in\mathcal B:q\le e^Y\}.
\]
Write every shift uniquely as \(c=b_\nu^k\), where \(b_\nu>1\) is an odd integer not a proper positive perfect power; group the shifts by the primitive core \(\nu\). Different such cores are pairwise multiplicatively independent and independent together with 2, as they are odd.

Within each core group distinguish the parity of the positive integer power \(k\). For each parity \(\epsilon\in\{0,1\}\) and each positive denominator \(v\) dividing some \(k\equiv\epsilon\bmod2\) in that core's cohort, put
\[
 k_{\nu,\epsilon}(v)=\min\{k:b_\nu^k\in\mathcal C,\ 
                              k\equiv\epsilon\bmod2,\ v\mid k\}.
\]
Omit empty groups. Define the explicit positive coefficient
\[
                \Lambda(\mathcal C)=
                   \sum_{\nu,\epsilon}\sum_{v}\frac{\varphi(v)}{k_{\nu,\epsilon}(v)} .
                                                                    \tag{1}
\]
If all primitive cores are different and each shift is itself primitive, this is exactly \(|\mathcal C|\). For a single shift with exponent \(k>1\), it is \(\sum_{v\mid k}\varphi(v)/k=1\), consistent with the single-shift superlog result. For a whole odd divisor-power cohort \(b^k,\ k\mid m\) with \(m\) odd, it is \(\sum_{k\mid m}\varphi(k)/k\). The parity separation in (1) is genuine.

Let \(\delta_2\) be the lower reciprocal-prime density of ordinary base-two primes. Our cited primary input Ogarko [arXiv:2612.36233v2](https://arxiv.org/pdf/2612.36233v2), Theorem 1.2 and Remark 1.3, gives \(\delta_2>.4745826489\). Then
\[
 \boxed{\displaystyle
 \limsup_{Y\to\infty}\frac{B(Y)}{Y\log\log Y}
      \ge\frac{2\delta_2}{\log2}\Lambda(\mathcal C).}              \tag{2}
\]
The same holds with liminf if \(B(Y)=O(Y^{2-\eta})\) for any fixed \(\eta>0\). The scale is \(\log X\log_3 X\) when \(X=e^Y\). This strengthens the earlier additive finite logarithmic coefficient estimates in scale, not just in the numerical factor.

## 2. Signed cyclotomic-hyperbola sources for canonical labels

Use the prior exact signed hyperbola reciprocity source theorem for each shift. For ordinary auxiliary prime \(\ell\ge5\) and signed nonzero exponent \(n\), it gives an actual selected prime \(q\) with the ratio \(z=-2^n/c\bmod q\) of exact order \(\ell\), and base order containing the full \(\ell\)-part of \(q-1\). The source is a prime divisor of \(\Phi_{2\ell}(2^n,c)\) for positive \(n\) or \(\Phi_{2\ell}(c2^{-n},1)\) for negative \(n\). Both positive integer norms obey
\[
                  \log F\le\ell(|n|\log2+\log(c+1)).
\]
Every selected prime contacts its designated original shift modulo its base order, hence is in the actual native bank for sufficiently large auxiliary \(\ell\): a selected source satisfies \(q>\ell\), so excluding the finite auxiliary cutoff removes all possibly ordinary contact primes of this fixed finite cohort. Exact valuation one is not needed. Also exclude the finitely many auxiliary primes dividing any shift or any of the \(k\)'s in the cohort.

Take a large log-height parameter \(Y\), lower auxiliary cutoff \(L_0\ge5\), upper \(L_1=o(Y)\), and the ordinary auxiliaries \(\mathcal A\subseteq[L_0,L_1]\) after the fixed exclusions. For each core, parity and denominator \(v\) in (1), choose its representative shift \(k=k_{\nu,\epsilon}(v)\), \(c=b_\nu^k\). Its **canonical labels** are
\[
       (\ell,\nu,\epsilon,u/v),\qquad
       \gcd(|u|,v)=1,\quad u\ne0,\qquad n=ku/v,
\]
where we restrict
\[
          1\le |u|\le
       \frac{v}{k\log2}\big(Y/\ell-\log(c+1)\big).
\]
This is an integer signed exponent since \(v\mid k\). The selected real norm has height at most \(\exp Y\) by construction. We count a canonical reduced quotient only once in each core/parity/auxiliary class; the minimum representative \(k\) maximizes the leading admissible numerator cutoff.

For each such fixed representative family, the number of admissible primitive signed numerators is
\[
 \frac{2\varphi(v)}{k\log2}\frac{Y}{\ell}
       +O_{\mathcal C}(1)
\]
by elementary counting in residue classes mod \(v\). Summing the finite family and auxiliaries gives the actual number of labels
\[
 P_Y=\frac{2\Lambda(\mathcal C)Y}{\log2}
                      \sum_{\ell\in\mathcal A}\frac1\ell
                  +O_{\mathcal C}(|\mathcal A|).                 \tag{3}
\]

## 3. High-height privacy across unrelated cores and within a core

For an actual bank prime \(q\), \(d_q=\operatorname{ord}_q(2)\). Since it contacts at least one fixed cohort shift (multiplicatively independent of 2), the rank-two collision argument gives \(\log q\ll_{\mathcal C}\sqrt{d_q}\), uniformly over the finite cohort. We will declare a source low if \(\log q\le C_{\mathcal C}\sqrt{Y L_1}\), with a sufficiently large fixed constant; every other source is private to one canonical hyperbola label. Here and below \(Y/L_1\to\infty\).

**Distinct primitive cores.** Suppose the same \(q\) is selected for labels from distinct cores \(b_1,b_2\), exponents \(k_1,k_2\), signed rows \(n_1,n_2\), and auxiliaries \(\ell_1,\ell_2\). The exact ratio-order contacts give
\[
 2^{2\ell_i n_i} b_i^{-2\ell_i k_i}\equiv1\pmod q,\qquad i=1,2.
\]
Squaring removes all sign ambiguity, and negative exponents are rational units modulo \(q\). Put \(M=\lfloor\sqrt{Y/L_1}\rfloor\), which tends to infinity. The \((M+1)^2\) signed real integers \(u\ell_1n_1+v\ell_2n_2\) for \(0\le u,v\le M\) lie in an interval of length \(O(MY)\) because \(|\ell_i n_i|\le Y/\log2\). Partition it into fewer than \((M+1)^2\) intervals of length \(O(Y/M)\). Two positions in the box share an interval, yielding integers \(u,v\), not both zero, with \(|u|,|v|\le M\) and
\[
              |u\ell_1 n_1+v\ell_2 n_2|\ll Y/M .
\]
Multiply the two congruences to these powers. The resulting rational S-unit
\[
 2^{2(u\ell_1n_1+v\ell_2n_2)}
     b_1^{-2u\ell_1 k_1}b_2^{-2v\ell_2 k_2}\equiv1\pmod q
\]
is **not 1 as a rational number**: \(2,b_1,b_2\) are multiplicatively independent, and one of the two core coordinates is nonzero. Clear its numerator and denominator to obtain a nonzero integer difference divisible by \(q\), of logarithm at most
\[
 O_{\mathcal C}(Y/M+ M L_1)=O_{\mathcal C}(\sqrt{Y L_1}).
\]
Thus a common source from different cores is necessarily low. This elementary two-coordinate collision uses neither abc nor a non-effective common-divisor bound.

**Same primitive core.** If the same \(q\) is selected for two shifts \(b^{k_1},b^{k_2}\), set \(z_i=-2^{n_i}/b^{k_i}\) modulo \(q\), with exact order \(\ell_i\). Then \(z_1^{k_2}/z_2^{k_1}=(-1)^{k_2-k_1}2^{k_2n_1-k_1n_2}\). Squaring removes the sign, so
\[
                   d_q\mid 2\ell_1\ell_2(k_2n_1-k_1n_2).
\]
If the reduced signed rational quotients \(n_i/k_i\) differ, the right multiple is a nonzero integer of size \(O_{\mathcal C}(Y L_1)\) by the hyperbola bounds. Then the rank-two collision gives \(\log q=O_{\mathcal C}(\sqrt{Y L_1})\), so again the source is low.

If the reduced quotients are equal, the ratio of the powers is exactly \((-1)^{k_2-k_1}\). If the two powers have different parity, this is \(-1\), impossible as their ratio belongs to a subgroup of odd order dividing \(\ell_1\ell_2\). If the parities agree, the powers are equal; since \(\ell_i\) divides none of the fixed exponents \(k\), their exact orders are still \(\ell_i\), forcing \(\ell_1=\ell_2\). The two canonical labels are then literally the same and only one representative shift was used. Thus distinct high-height sources are private across all different labels, including the parity colors.

## 4. Low-source incidence and the superlog lower bound

For each fixed shift and auxiliary, a selected prime has \(d_q/\ell\) dividing the difference of any two signed seed exponents, because the ratio quotient has order dividing \(\ell\). Hence its selected possibilities among signed exponents up to the hyperbola bound number at most \(2Y/(d_q\log2)+1\). Such a prime has \(\ell\mid d_q\). Put \(\omega_{\mathcal A}(d)=\#\{\ell\in\mathcal A:\ell\mid d\}\). Allowing all shifts (rather than keeping only canonical labels) bounds the total low-source recurrence part by a fixed cohort factor times
\[
             Y\sum_{\substack{q\in\mathcal B\\
                             \log q\le C_{\mathcal C}\sqrt{Y L_1}}}
                 \frac{\omega_\mathcal A(d_q)}{d_q}.
\]

For the additive \(+1\) part, for each given shift \(c\) either \(q\) occurs at only one distinct auxiliary, or if it occurs at two different auxiliaries their signed seeds are distinct and the same-shift marker gives \(d_q\mid\ell_i\ell_j(n_i-n_j)\), whence \(d_q\ll YL_1\). In that case the number of distinct auxiliaries is at most \(\log(CYL_1)/\log L_0\). Thus all such additive burdens are at most
\[
 O_{\mathcal C}\left((1+\log(YL_1)/\log L_0)
                     B(C_{\mathcal C}\sqrt{Y L_1})\right).
\]
These are bounds on actual pair multiplicity. Choose one real selected prime from each label in (3). High primes are pairwise disjoint by §3; low ones can cover at most the displayed summed burdens.

If \(B(Y)=O(Y^{2-\eta})\), \(0<\eta<1\), set \(L_0=(\log Y)^2,\ L_1=Y^\theta\) with \(0<\theta<\eta/(2-\eta)\). The series \(\sum_{q\in\mathcal B}\log d_q/d_q\) converges: rank-two collision gives \(\log d_q/d_q\ll_{\mathcal C}\log h/h^2\) for \(h=\log q\) large, and dyadic shells with the count bound yield a summable \(O(j2^{-\eta j})\). Since \(\omega_\mathcal A(d)\) tends to zero for each fixed \(d\) as \(L_0\to\infty\), and is at most \(\log d/\log2\), dominated convergence makes the recurrence burden \(o(Y)\). The additive burden is \(O(Y^{(1+\theta)(2-\eta)/2}\log Y)=o(Y)\).

The ordinary-prime reciprocal sum in (3) is at least \((\delta_2-o(1))\log\log Y\) by the named density result and prime Mertens for the discarded polylogarithmic lower range. It follows that
\[
       B(Y)\ge P_Y-o(Y)\ge
        (2\delta_2\Lambda(\mathcal C)/\log2-o(1))Y\log\log Y .
\]
This proves the liminf result with the subquadratic upper envelope. If the unconditional limsup assertion (2) failed, \(B(Y)=O(Y\log\log Y)\) would imply that same subquadratic premise and yield a contradiction. No common-factor or rank upper bound for the unrestricted bank is asserted.

The argument also extends to a fixed general base coprime to all shifts with primitive cores independent together with that base, using \(1/\log a\) and the supplied ordinary reciprocal density for the base; we restrict the theorem here to the dyadic odd-shift cohort so the cross-core independence is automatic. An eventual impossibility of a global logarithmic Wieferich upper envelope already follows for a single shift. The new content is the exact additive superlog scale (1)--(2), with parity and canonical-ratio deduplication, and the elementary high-height privacy across unrelated primitive cores. This does not exclude a faster genuine native population or prove either fixed-shift squarefree-infinitude assertion.
