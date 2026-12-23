# Singleton and repeated-contact support in the extreme factorial height band

*AI-assisted partial result, 23 December 2026. Unconditional implications from specified prime-support hypotheses. No upper bound on the unrestricted support or fixed-shift squarefree-infinitude claim.*

This improves the extreme-height coefficient in [Section 13 of the actual factorial support theorem](factorial-actual-square-owner-support-density.md) from \((C_E+K^2/2)/r\) to \((1+K^2/2)/r\), where \(C_E=1.606695\ldots\). It also separates the repeated-contact contribution and handles the joint count over any fixed finite shift menu. An independent integer-multiplicity packing lemma strengthens the earlier binary subset packing.

Fix \(r\ge2\), a nonempty finite set \(C\subset\mathbb Z\setminus\{0\}\), and \(K\ge0\). Take a fixed family of primes \({\cal B}\) and put
\[
 M(u)=\#\{p\in{\cal B}:\log p\le u\},\qquad
 L=\limsup_{u\to\infty}\frac{M(u)\log u}{u}.
\]
Let \(N(X)\) count distinct labels \((n,c)\) with \(1\le n\le X,\ c\in C,\ n!+c\ne0\) possessing an actual exterior owner \(p\in{\cal B},\ p>n\) satisfying
\[
 p^r\mid n!+c,\qquad \log p\ge n\exp(-K\sqrt{\log n}). \tag{1}
\]
Let \(N_{\rm rep}(X)\) count the same labels but require such an owner to have a second distinct actual exterior depth-\(r\) label \((m,d)\), \(1\le m\le X,\ d\in C,\ p>m,\ m!+d\ne0\). The second label need not satisfy the height inequality in (1). This is multiplicity inside the prefix, not global multiplicity.

**Theorem.** For finite \(L\),
\[
 \limsup_{X\to\infty}\frac{N(X)}X\le\frac{1+K^2/2}{r}L,\qquad
 \limsup_{X\to\infty}\frac{N_{\rm rep}(X)}X\le\frac{K^2}{2r}L. \tag{2}
\]
Both counts normalized by \(X\) are of course at most \(|C|+o(1)\). In particular, when \(K=0\) and \(L<\infty\), the repeated-contact portion has density zero even at the critical support scale \(M(u)=O(u/\log u)\); the entire high band has upper label density at most \(L/r\).

For the weighted version put
\[
 \Omega(V)=\sum_{\substack{p\in{\cal B}\1<\log\log p\le V}}\frac1{\log p},
 \qquad L_{\rm av}=\liminf_{V\to\infty}\frac{\Omega(V)}{\log V}.
\]
If this is finite, for every pair of fixed nonnegative weights \(b_1,b_2\),
\[
 \liminf_{X\to\infty}\frac{b_1N(X)+b_2N_{\rm rep}(X)}X
 \le\frac{b_1(1+K^2/2)+b_2K^2/2}{r}L_{\rm av}. \tag{3}
\]
In particular each separate count admits arbitrarily large prefixes meeting its own bound, without an assertion of simultaneous realization of independent liminfs.

## 1. True prefix singleton horizon

By the [global factorial pair-gcd bound, equation (1)](factorial-global-pair-gcd-minkowski.md), distinct labels with larger index \(m\to\infty\) have common gcd of logarithmic height at most \((K_*+o_C(1))m\sqrt{\log m}\), \(K_*<0.943\). If the indices coincide, their different shifts give a bounded gcd; bounded indices also give bounded gcds. Hence every prime owner having two distinct actual exterior labels in the prefix satisfies
\[
 r\log p\le(0.943+o_C(1))X\sqrt{\log X}. \tag{4}
\]
For every fixed \(B>1\), all possible owners in
\[
 U/B\le u=\log p\le U,\qquad
 U=r^{-1}\log(\lfloor X\rfloor!+\max_{c\in C}|c|), \tag{5}
\]
therefore have at most one actual label in the entire prefix once \(X\) is large, since \(U\sim X\log X/r\). This pointwise fact needs no deletion of exceptional labels.

## 2. Joint-menu contact occupancy at lower extreme heights

Let \(v=\log X\) and \(u_0=X\exp(-K\sqrt v)/v\). Delete labels with \(n<X/v\), at cost at most \(|C|X/v=o(X)\). The function \(n\exp(-K\sqrt{\log n})\) is eventually increasing, so any remaining owner in (1) has \(u\ge u_0\).

At such a prime enlarge the set of contacts to all exterior depth-\(r\) labels in the prefix. All have distinct indices for large \(X\), since \(p\ge e^{u_0}\) exceeds all fixed shift differences. All indices tend to infinity because \(ru\le\log(n!+|c|)\). List the labels as \((n_0,c_0),\ldots,(n_{J-1},c_{J-1})\) in index order. If \(J>0\), write
\[
 P_0=n_0!,\quad h_0=n_0,\quad Q_0=P_0/(-c_0);
 \qquad
 P_i=n_i!/n_{i-1}!,\quad h_i=n_i-n_{i-1},
 \quad Q_i=P_i c_{i-1}/c_i\quad(i\ge1).
\]
Every \(Q_i\equiv1\pmod{p^r}\) as a rational unit. Set \(M_C=\max(2,\max|c|)\), \(D_C=\log(4M_C^2)\), \(a=(ru-D_C)/v,\ S=X/a\). The first contact and later nonzero transfer markers \(c_{i-1}P_i-c_i\) imply \(h_i\ge a\); those markers are nonzero because \(P_i\ge n_{i-1}+1\to\infty\). Uniformly in this band \(a\gg_{K,r}X\exp(-K\sqrt v)/v^2\gg X^{0.525}\). By [Baker–Harman–Pintz, Theorem 1](https://doi.org/10.1112/plms/83.3.532), each later block contains a prime exceeding its previous endpoint, absent from all fixed shifts. Thus the \(Q_i\) are multiplicatively independent over integer vectors: for a nontrivial relation, the largest surviving index \(i\ge1\) has a prime absent from earlier blocks and shifts, while a relation supported only on index zero is impossible since \(|Q_0|>1\).

For any two distinct indices compare \(Q_i,Q_j\), clearing their two fixed denominators. The resulting nonzero integer is bounded by \(2M_C^2X^{\max(h_i,h_j)}\). It is divisible by both \(p^r\) and the coprime gcd \(\gcd(P_i,P_j)\), which contains \(\min(h_i,h_j)!\). With \(x_i=h_i/a\ge1\) and \(t=1-(\log a-C_0)/v\) for an absolute \(C_0\ge1\), Stirling implies
\[
 \max(x_i,x_j)\ge1+(1-t)\min(x_i,x_j),\qquad
 \sum_i x_i\le S. \tag{6}
\]
Here \(0<t<1\) uniformly for large \(X\), because \(a<X\) by the factorial ceiling and \(a\to\infty\). Sorting the \(x_i\) increasingly gives
\[
 J\le tS+4\sqrt S. \tag{7}
\]
Indeed the \(j\)th sorted length is at least \((1-(1-t)^j)/t\). When \(Jt\le1\), it is at least \(j/2\), giving \(J\le2\sqrt S\). When \(Jt>1\), summing the first \(\lfloor1/t\rfloor\) terms gives \(1/t\le4\sqrt S\) (for \(t>1/2\) use \(S\ge1\)). Summing the geometric bound also gives \(J\le tS+1/t\). This proves (7), including the case \(J=0\).

## 3. Pointwise support summation

For finite \(L\), fix \(B>1\). By (4), the upper range (5) contributes at most \(M(U)\) labels to \(N(X)\), and none to \(N_{\rm rep}(X)\). Normalized by \(X\) this is at most \((L+o(1))/r\).

On \(u_0\le u<U/B\), let \(T=Xv/r\). Equation (7) gives
\[
 tS\le(1+o(1))\frac{X}{ru}(\log(T/u)+C_1),\qquad
 \sqrt S\ll_r\sqrt{Xv/u}
\]
for a fixed \(C_1>0\). For \(\epsilon>0\), use \(M(u)\le(L+\epsilon)u/\log u\) throughout this range. Since \(\log u=(1+o(1))v\), Stieltjes partial summation bounds the normalized main part by
\[
 \frac{L+\epsilon}{r}(1+o(1))\left[
 O_B(1/v)+\frac1v\int_{u_0}^{U/B}
     \frac{\log(T/u)+C_1+1}{u}\,du\right].
\]
Now \(\log(T/u_0)=K\sqrt v+2\log v-\log r\) and \(\log(TB/U)=O_B(1)\), so the last integral divided by \(v\) tends to \(K^2/2\), also when \(K=0\). The normalized square-root part is \(O_r((L+\epsilon)/\sqrt B)\): partial summation gives \(\sum_{u_0\le\log p<U/B}(\log p)^{-1/2}\ll(L+\epsilon)\sqrt{U/B}/v\), over the specified support. Endpoint inclusion is harmless by starting immediately below \(u_0\). Add the common \(o(X)\) discarded labels and send \(\epsilon\downarrow0\), \(B\to\infty\). Summing over actual owners overcounts both label sets, giving (2).

## 4. Weighted prefix averaging

Take a sequence \(V\to\infty\) realizing finite \(L_{\rm av}\), with \(\Omega(V)=O(\log V)\). Average the normalized counts with measure \(dv/v\), \(X=e^v\), on \(\exp(\sqrt{\log V})\le v\le V/2\), of measure \((1+o(1))\log V\). Write \(w=\log\log p\). After the same common deletion, the two height inequalities give
\[
 w-O_r(\log w)\le v\le w+K\sqrt w+O_{K,r}(\log w),
 \qquad w\le V. \tag{8}
\]
Indeed \(e^w\ge e^v e^{-K\sqrt v}/v\) and \(re^w\le e^vv(1+o(1))\) first give \(v\sim w\) and then (8). Put \(x=re^w/(e^vv)\). For \(x\ge1/B\), (4) applies for sufficiently large \(v\), and the repeated contribution is zero. From \(dx/dv=-x(1+1/v)\) and \(x\le1+o(1)\), the integrated normalized contribution is at most \((1+o(1))e^{-w}/r\).

For \(x<1/B\), integrate the main term in (7) over (8), bounding it by
\[
 \frac{1+o(1)}{re^w}\int
   (\max(v-w,0)+O_{K,r}(\log w))\,\frac{dv}{v}
 \le(K^2/2+o(1))\frac{e^{-w}}r .
\]
Use \(v\sim w\) and integrate \(s\) from zero to \(K\sqrt w+O(\log w)\). The normalized square-root error integrates to \(O_r(e^{-w}/\sqrt B)\), since
\[
 e^{-w/2}\int_{v\ge b_B}e^{-v/2}v^{-1/2}\,dv
 \ll_r e^{-w}/\sqrt B,\qquad b_B+\log b_B=w+\log(Br).
\]
All errors are uniform over contributing primes as their \(w\to\infty\) with the lower averaging endpoint. Summing over primes, dividing by the averaging measure, and sending \(B\to\infty\) proves the mean bound for every fixed nonnegative linear combination, hence (3).

## 5. Independent integer-multiplicity separation lemma

The earlier prefix proof used binary subsets of the \(Q_i\). Here one can allow digits \(0,1,\ldots,A\) in each coordinate. Cancel common powers of two different digit vectors and let \(H_+,H_-\) be the two resulting weighted length sums. Multiplicative independence makes the remaining products distinct. Clearing all shift-ratio factors introduces logarithmic overhead \(O_C(AJ+1)\), since their multiplicities total at most \(AJ\) on either side. Both products are congruent to one modulo \(p^r\).

For each prime power \(q^k\le a\), the valuation on either integer-product side is at least
\[
 \sum_i m_i\lfloor h_i/q^k\rfloor\ge H_\pm(1/q^k-1/a),
\]
where \(m_i\ge0\) are the remaining multiplicities. By the same elementary factorial mass bound in [Section 10 of the previous proof](factorial-actual-square-owner-support-density.md), the common gcd of the integer products has logarithm at least \(\min(H_+,H_-)(\log a-C_0)\). Since this gcd is coprime to \(p\), the nonzero comparison gives separation of the original normalized digit sums:
\[
 |s-s'|\ge1-tAS/2-O_C((AS+1)/(av)). \tag{9}
\]
Use \(J\le S\) and \(\min(H_+,H_-)\le ASa/2\). All sums lie in \([0,AS]\). Whenever the right side is at least \(1/2\), packing gives
\[
 (A+1)^J\le1+2AS. \tag{10}
\]
For a fixed upper height fraction \(U/B\le u\le U\), \(S\le(1+o(1))B,\ t=o(1)\), and \(av\to\infty\). Choose a fixed integer \(A>2B+2\). Equation (10) is incompatible with \(J\ge2\), yielding an independent proof of the singleton property in that band without (4). More quantitatively, if \(J\ge2\) and \(tS^2\le1/20\), choose \(A=\lceil4S\rceil\le5S\). Then \(tAS/2\le1/8\); \(t\ge C_0/v\) implies \(S^2=O(v)\) and the error in (9) is \(O_C(S^3/(Xv))=o(1)\). Equation (10) again contradicts \(J\ge2\). Thus \(J\ge2\) requires \(tS^2>1/20\) for large \(X\). This last consequence is not a stronger two-row logarithmic-height cutoff than (4); its utility is the general bounded digit-packing restriction on genuine contact families.

All the conclusions concern actual high owners in the specified support family. The unrestricted singleton and ordinary-height exterior-owner branches, and the fixed factorial case of Erdős #1102, remain open.
