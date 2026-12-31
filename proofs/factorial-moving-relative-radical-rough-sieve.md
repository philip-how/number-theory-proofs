# Extended moving relative kernel radical floor for factorial sources

31 December 2026. Addendum integrating the pointwise rough-sieved Hecke/Burgess results without overstating overlap. This is the true new moving-height extension; the fixed-shift-only corollaries are already known in this repository with equal or stronger constants.

Fix \(M|n!\), positive rational U, nonzero rational V, and
\[
 W=\frac{U(n!/M)+V}{V}=1+(U/V)(n!/M).
\]
Write \(h(x)=\log\max(|\operatorname{num}x|,\operatorname{den}x)\) for nonzero rational x in lowest terms. Assume \(\log M+h(U)+h(V)=o(\log n!)\). Then:
* For fixed odd prime \(\ell\), let \(D_\ell(W)>0\) be the rational \(\ell\)-power-free representative (each valuation representative 0,...,\ell−1; sign absorbed by odd power). For every fixed \(\alpha<8\exp(1-1/\ell)/(3(\ell-1))\) (or \(8t_\ell/(3(\ell-1))\) by the Dickman refinement) we have \(\operatorname{rad}(D_\ell(W))>n^\alpha\) for all large n.
* For quadratic signed representative D of W, either D=1 (W positive rational square), or its absolute fundamental discriminant exceeds \(n^A\) for every fixed \(A<4\sqrt e\). In particular when V<0, W<0 for large n and D=1 is impossible, so \(\operatorname{rad}(D)=|D|>n^A/4\) pointwise, irrespective of the radical of V itself.

Both remain true if instead \(\log M+h(U)+h(V)\le\delta n\log n\) for a sufficiently small positive constant δ depending on the cutoff. U,V may therefore have very large total heights, in contrast to the previous polynomial-height moving odd relative theorem. No assumption on small radical of the individual U,V.

**Proof of nonprincipal class exclusion.** Put \(R=U/V\ne0\). Declare q≤n bad if \(v_q(n!)\le v_q(M)+\max(0,-v_q(R))\). At every other q, \(R n!/M\in q\mathbf Z_q\), hence \(W\in1+q\mathbf Z_q\) is an \(\ell\)-power for q≠\ell by Hensel (square for odd q). The rough-sieved tests omit the finitely many primes above \ell anyway. This conclusion uses only the relative class, not any integral equation for W. The exact weighted bad budget is
\[
 \sum_{\rm bad}\frac{\log q}{q}\le\frac2n\left(\log M+\log\operatorname{den}(R)\right)
 \le\frac2n(\log M+h(U)+h(V)).
\]
Thus the complete odd Hecke or rational quadratic rough-sieved proof applies directly to the residual class of W: local good-prime splitting, same conductor from its radical, same rough sieve, and the stated small bad reciprocal mass after sifting. Every class below cutoff must be principal. This does not depend on the total numerator of W, or on individual prime factors of V.

**Odd principal exclusion.** Suppose \(W=(a/b)^\ell\), coprime signed integer a and positive b. Then \(b^\ell=\operatorname{den}(W)\) divides \(\operatorname{den}(R)M\) (indeed M|n! permits the sharper denominator R bound). Thus \(\log b\le(h(U)+h(V)+\log M)/\ell=o(\log n!)\), while \(\log|W|=(1+o(1))\log n!\) and \(\log|a|=(1/\ell+o(1))\log n!\). Put \(\mu=R b^\ell/M\), a nonzero rational with \(h(\mu)=o(\log n!)\). Then
\[
 a^\ell-b^\ell=\mu n!,\quad a-b\ne0.
\]
For q≠\ell, q not≡1 mod\ell, the cyclotomic factor \((a^\ell-b^\ell)/(a-b)\) is a q-unit: if one of a,b nonunit, exactly one monomial survives, and if both units the ratio has no nontrivial \(\ell\)-th root and the sum at ratio1 is \(\ell\). Therefore by the corresponding factorial prime mass,
\[
 \log |a-b|\ge\sum_{\substack{q\ne\ell\\q\not\equiv1\bmod\ell}}v_q(n!)\log q-\log\operatorname{den}(\mu)
 =((\ell-2)/(\ell-1)+o(1))\log n!,
\]
contradicting the arch bound \((1/\ell+o(1))\log n!\). All estimates with fixed little-oh margin remain strict when the three log heights are each bounded by a sufficiently small fixed fraction of \(\log n!\) (e.g. \(\log|a-b|\le(1/\ell+O_\ell(\delta)+o(1))\log n!\), denominator loss \(O_\ell(\delta)\log n!\)); choose δ also small enough for the rough-sieved reciprocal budget.

For quadratic and V<0, positivity of U and the height hypothesis imply \(|U/V|n!/M\to\infty\), hence W<0; no principal square.

**Actual-owner reformulation.** If \(p^r J=n!+c\) (fixed nonzero c), and an actual integral cofactor has shape \(J=aY^\ell+b\) with a>0, put \(V=c-p^r b\ne0\). Then \(W=(n!+V)/V=p^r aY^\ell/V\), so the relative \(\ell\)-core is precisely the rational class of \(p^r a/V\). The theorem excludes such actual owners with \(\log|V|=o(n\log n)\) and \(\operatorname{rad}(\operatorname{core}_\ell(p^r a/V))\le n^\alpha\) under its threshold, even when a,p,b or rad V are individually very large. For quadratic r=2, \(J=aY²+b\), V<0 gives no principal exception and the signed core of a/V must have absolute fundamental discriminant >\(n^A\). These are restricted shape and relative-core conditions, not forced for arbitrary singleton owners.

**Fixed-shift overlap and comparison.** Setting M=U=1,V=c, the odd relative core's support differs from the raw \(\ell\)-free shifted factorial only at primes dividing fixed c. The theorem therefore implies its eventual fixed radical floor (absorb fixed constant by exponent slack). But [factorial-full-power-kernel-radical.md](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-full-power-kernel-radical.md) already proves the strictly stronger \(4t_\ell/(\ell-1)\) exponent for fixed shifts, also moving rational U,V of polynomial height. We do not claim improvement in that polynomial-height regime; the novelty is sub-factorial-log moving coefficients and removed divisor M. For quadratic fixed c, [factorial-relative-parity-kernel-repulsion.md](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-relative-parity-kernel-repulsion.md) already proves the same \(4\sqrt e\) relative conductor cutoff for arbitrary products of fixed rows, with no principal exception for c<0 and D_raw=sf(c) as the only exception for c>0. Its adaptive shift corollary goes to \(|c|\le n^\alpha,\alpha<1\); our one-row relative result extends the height vastly, not the fixed-row exponent or multirow product conclusion. Thus no publication should present the fixed shifted factorial corollaries as novel.
