# Removed-factorial-source transfer and all-label radical floor for canonical banks

31 December 2026. Addendum to the [odd Hecke](factorial-odd-power-rough-sieved-hecke-cutoff.md) and [quadratic Burgess](factorial-quadratic-rough-sieved-burgess-height.md) cutoffs; also complements the [owner-free rank mimic barrier](factorial-owner-free-rank-mimic-barrier.md). No arbitrary square-owner exclusion.

## 1. Removing an arbitrary small-log divisor from the factorial source

All preceding rough-sieved pointwise theorems allow replacing \(n!\) by \(F=n!/M\), where \(M\ge1\) is any integer divisor of n!, provided the log-height hypothesis is correspondingly
\[
 \log M+\log|V|\le \delta n\log n
\]
for their sufficiently small constant δ. Indeed in \(Z^r=U F+V\), define bad rational q≤n by \(v_q(n!)\le v_q(M)+v_q(V)\). At q not bad, \(v_q(UF)>v_q(V)\), so the unit-root/splitting inference after valuation removal is unchanged (q not dividing r). And
\[
 \sum_{\rm bad}\frac{\log q}{q}\le \frac2n\sum_{\rm bad}(v_q(M)+v_q(V))\log q
 \le 2(\log M+\log|V|)/n.
\]
The rough-sieved arguments use only this budget, prime splitting, and the bounded residual conductor; all weights, counts and Burgess bounds remain unchanged. Thus:
* For fixed odd prime \(\ell\), residual \(\ell\)-power-free representative \(D>0\) of V must equal1 under \(\operatorname{rad}(D)\le n^\alpha,\ \alpha<8\exp(1-1/\ell)/(3(\ell-1))\) (or the improved \(8t_\ell/(3(\ell-1))\) by the published Dickman refinement).
* For r=2, signed squarefree D of V must equal1 under \(|\operatorname{disc}\mathbf Q(\sqrt D)|\le n^A,\ A<4\sqrt e\), with the usual D=1 convention. In both cases U≥1 is arbitrary.

For odd \(\ell\), if D=1 and \(\log M,\log U,\log|V|=o(\log n!)\), even this class is impossible: writing \(V=w^\ell\), factor \(UF=(Z-w)\sum_{j=0}^{\ell-1} Z^{\ell-1-j}w^j\). At q≠\ell, q not≡1 mod\ell, the second factor has valuation \((\ell-1)\min(v_q(Z),v_q(w))\). The corresponding factorial mass lost by dividing M is at most \(\log M\); hence
\[
 \log|Z-w|+(\ell-1)\log|w|\ge ((\ell-2)/(\ell-1)+o(1))\log n!-\log M.
\]
The arch upper bound on its left is only \((1/\ell+o(1))\log n!\), contradiction, by the same equation and sub-factorial logarithmic heights. The inequality also allows explicit sufficiently small fixed fractions of these three log heights. Quadratic D=1 remains possible and is not excluded.

## 2. Every cleared numerator in the moderate actual or putative bank

Use the established canonical labels with fixed c≠0, \(C=n!/|c|\) (integral for large n), s=sign c, \(P=p²\) for an exterior prime p>n. Let \(B|C\), \(C'=C/B\), \(x=P/B\), and choose any allowed central label \(t|C'\) with \(5x/4\le t\le7x/4\). Assume \(\log P=o(\log n!)\) (includes all polynomial and moderate sub-factorial-log heights). Then \(M=|c|Bt\) is an integer divisor of n!, \(M\asymp_c P\), \(F_t=n!/M=C'/t\). Positive cleared numerator identities are
\[
 A_t=F_t(Bt-P)+s,\qquad B_t=F_t(2P-Bt)-s.
\]
They hold irrespective of whether an actual owner P divides \(C+s\). With these t, both positive carry coefficients k are \(<P\). Each numerator is thus \(A=kF_t+u\), k positive integer <P and u=±1 (with the sign choice above).

For each fixed odd prime \(\ell\), write \(A=D z^\ell\) with positive \(\ell\)-power-free D and z positive integer. Multiply by \(D^{\ell-1}\):
\[
 (Dz)^\ell=D^{\ell-1}k F_t+uD^{\ell-1}.
\]
The residual \(\ell\)-core of \(V=uD^{\ell-1}\) has **exactly the same radical as D**, since \(v_q(D)\in[1,\ell-1]\) for its supporting primes and \(\ell-1\) is invertible modulo \ell. If \(\operatorname{rad}(D)\le n^\alpha\) under the preceding odd cutoff, then \(\log D\le(\ell-1)\alpha\log n\); consequently \(\log|V|=O_\ell(\log n),\ \log U=o(\log n!),\ \log M=o(\log n!)\). The generalized theorem forces residual class1, hence D=1, and the preceding perfect-class exclusion then gives contradiction. Thus **every allowed label on both sides**, without any small-core exceptional set, has \(\ell\)-power-free numerator representative of radical \(>n^\alpha\) for every fixed \alpha strictly below that cutoff. This does not replace the stronger superpolynomial radical floor on almost all labels from the established principal-bin sieve; it supplements it with a smaller pointwise floor for all labels.

For parity write \(A=D z²\) with positive squarefree D. Then \((Dz)^2=Dk F_t+uD\), whose residual signed squarefree core is uD. If the absolute fundamental discriminant of uD is ≤\(n^A\), \(A<4\sqrt e\), the quadratic theorem forces uD=1. Hence for the negative-unit numerator side (u=−1) every label has signed-core absolute fundamental discriminant \(>n^A\), and for the positive-unit side either D=1 or the absolute discriminant \(>n^A\). In particular on the negative side \(\operatorname{rad}(D)=D>n^A/4\). Here D's log height is O(log n) under the hypothesized bound, so the removed-source theorem applies. No assertion eliminates positive perfect-square numerators.

If p is an actual owner, the normalized integer bank members are \(v_t=A_t/P,\ w_t=B_t/P\). For parity, division by the square P leaves the squarefree representative unchanged. For odd \ell, the \ell-power class changes only in the p-coordinate: if \(D_{\rm div}\) is the representative of a divided member, then \(\operatorname{rad}(D_{\rm num})\le p\,\operatorname{rad}(D_{\rm div})\), and supports outside p coincide. Hence the all-label floor for divided members is \(\operatorname{rad}(D_{\rm div})>n^\alpha/p\) (nontrivial when \(p<n^\alpha\)); if p does not occur in the numerator representative, full floor \(>n^\alpha\) survives. One must not infer unconditional full numerator floor for divided odd classes. Same p-coordinate observation holds for rational putative members when owner integrality fails.

The new all-label bound is an arithmetic restriction of the factorial denominator construction, and (in numerator form) continues to hold for owner-free putative classes. It is not diagnostic of square divisibility and does not close the generic actual singleton problem. Near-maximal log P is deliberately not covered by this transfer, since M then consumes a macroscopic fraction of factorial log mass.
