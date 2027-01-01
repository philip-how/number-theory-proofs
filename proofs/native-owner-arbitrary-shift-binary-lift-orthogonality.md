# Native repeated-owner binary lifts: arbitrary-relative-shift joint language and edit-distance separation

*AI-assisted research note, 1 January 2027; checked in a separate AI pass.* This is a joint exact-original-quotient refinement of the prior individual Bourgain–Chang radix-discrepancy theorem. It applies directly to the actual quotients \((2^n+1)/p^e\), simultaneously across every fixed repeated depth. It excludes local reconstruction and close alignments between different depths, even after independently shifting their binary words. It is not a count of all actual owners or a squarefree-infinitude theorem.

Fix \(h\ge2,\ \kappa>0\). Suppose an actual odd prime \(p\) satisfies
\[
 \operatorname{ord}_p(2)=2n\ge p^\kappa,\qquad p^h\mid 2^n+1.
\]
In particular \(2n\le p-1\). Let \(T=2n\), and for each \(1\le e\le h\) put
\[
 Q_e=(2^n+1)/p^e,\quad V_e=Q_e-1,\quad
 X_{e,s}(i)=\{2^{i+s}/p^e\}.
\]
Here negative exponents mean modular inverse residues modulo \(p^e\); all phases are viewed modulo \(T\). The order modulo every \(p^e\) is exactly \(T\), by the assumed divisibility and minimality modulo \(p\).

## 1. Uniform joint discrepancy for independently shifted native phases

There exists \(\delta=\delta(h,\kappa)>0\), which we may shrink below \(\kappa/4\), such that for arbitrary integers \(s_1,\ldots,s_h\), any interval \(I\) of \(L\le T\) consecutive integers, and any axis-parallel box \(B=\prod_{e=1}^h B_e\) in the torus, one has
\[
 \left|\#\{i\in I:(X_{1,s_1}(i),\ldots,X_{h,s_h}(i))\in B\}-L\,|B|\right|
 \ll_{h,\kappa} (L+T)\,p^{-\delta}(\log p)^{h+1}.
 \tag{1}
\]
Consequently every arbitrary-shift simultaneous binary block of \(b\) bits at each depth occurs in every native half-period, provided \(b\le c_{h,\kappa}\log_2 p\), for sufficiently small \(c_{h,\kappa}>0\). More precisely the relative count is \(1+o(1)\) times \(L2^{-bh}\) on any \(I\) of length at least \(T p^{-\delta/4}\) if, for example, \(b\le(\delta/4h)\log_2 p\).

Proof. We use the exact subgroup estimate in Bourgain–Chang, *Exponential sum estimates over subgroups and almost subgroups of \(\mathbb Z_q^*\), where \(q\) is composite with few prime factors*, Corollary 4.2, primary author PDF https://math.ucr.edu/~mcc/paper/122%20NewExp.pdf#page=39, as in prior individual native radix note. For every \(1\le m\le h\), the subgroup \(G_m=\langle2\bmod p^m\rangle\) has size \(T\) and projection size \(T\ge p^\kappa\) modulo \(p\). Thus every unit-frequency additive sum on \(G_m\) is \(O(Tp^{-\epsilon})\) for a fixed \(\epsilon(h,\kappa)>0\). As in the previous note, this bound extends to multiplicative-character twisted sums, shrinking the exponent: square the twisted sum and sum over ratios \(u\in G_m\). Only \(u=1\) reduces to 1 modulo p, since the projection is bijective; every other ratio gives a unit-frequency untwisted sum. Fourier completion on \(\mathbb Z/T\mathbb Z\) therefore bounds the sum on any interval \(I\) of \(L\le T\) by \(O(T p^{-\epsilon'}\log(2T))\), with \(\epsilon'>0\) uniform over the finite range of \(m\). The same bound holds for every nonzero frequency modulo \(p^h\), reducing the modulus by its valuation.

Now the multivariate Fourier frequency \(\mathbf u=(u_1,\ldots,u_h)\) with \( |u_e|\le p-1\), nonzero, produces the single additive frequency
\[
 r(\mathbf u)=\sum_{e=1}^h u_e p^{h-e}2^{s_e}\pmod{p^h}.
\]
Here modular inverses are used if needed for \(2^{s_e}\). Let \(e_0\) be the largest \(e\) with \(u_e\ne0\). The summand with \(e=e_0\) has valuation \(h-e_0\), since \(0<|u_{e_0}|<p\). Every other term has strictly higher valuation. Thus \(r(\mathbf u)\) is not zero modulo \(p^h\), irrespective of all shifts. Apply the completed subgroup estimate to this frequency. The standard multidimensional Erdős–Turán–Koksma inequality with cutoff \(H=p-1\) gives absolute box count error
\[
 \ll_h L/p+ T p^{-\epsilon'}\log(2T)
 \sum_{\substack{\mathbf u\ne0\\\|\mathbf u\|_\infty\le H}}
 \prod_{e=1}^h \max(1,|u_e|)^{-1}
 \ll_h L/p+T p^{-\epsilon'}(\log p)^{h+1}.
\]
The star-box inequality extends to general axis-parallel boxes by finite differences, and wrapping intervals by finite splitting. Shrinking the exponent gives (1). A specified \(b\)-bit block at each depth is precisely a dyadic half-open box of volume \(2^{-bh}\) in these phases (odd denominator precludes dyadic boundary ambiguities). Under the stated inequalities on \(L,b\), the ratio of error to \(L2^{-bh}\) is \(O(p^{-\delta/2}(\log p)^{h+1})\), proving the full joint language.

## 2. Exact quotient words, arbitrary rotations, and uniform local Hamming distance

Let \(W_e\) be the \(n\)-bit binary word of \(V_e\), allowing leading zeros. The phase word of \(1/p^e\) has exactly the repeating \(2n\)-bit pattern
\[
 W_e\,\overline{W_e},
\]
where the bar denotes bitwise complement. Indeed, \(1/p^e=Q_e/(2^n+1)\) has repeating-period numerator
\[
 Q_e(2^n-1)=(Q_e-1)2^n+(2^n-Q_e),
\]
whose two halves are \(V_e\) and its bitwise complement. Actual \(Q_e\) is odd and less than \(2^n\), so its padded \(n\)-bit word differs from \(W_e\) in exactly the final bit. The same statements hold at every \(e\), including \(e=h\); no unprovided cofactor is used.

For distinct levels \(e,f\), compare any independently shifted length-\(L\) binary subwords of the corresponding antiperiodic words in the same forward direction, optionally complementing either. Their Hamming distance is
\[
 L/2+O_{h,\kappa}((L+T)p^{-\delta}(\log p)^{h+1}).
 \tag{2}
\]
Indeed, mismatches are the union of two boxes in (1), with the other levels unrestricted; their total volume is \(1/2\), unchanged by complement. This is uniform in the two starting positions. In particular any ordinary cyclic rotations of the \(n\)-bit words \(W_e,W_f\), with either independently complemented, have distance \(n/2+O(n p^{-\delta}(\log p)^{h+1})\): split at the at most two wrap cuts and use (2), because replacing antiperiodic wrapping by ordinary wrapping only complements one interval per word. Passing to the actual \(Q_e,Q_f\) changes the distance by at most 2. The local version for cyclically wrapped intervals of length \(L\le n\) holds with the same form of error, since there are at most two cuts.

Moreover any local deterministic rule predicting the next \(b_0\) bits at a selected depth from independently shifted windows of total length \(b\) at each other depth, together with a preceding length-\(b\) window at the selected depth, fails whenever \(b_0\ge1,\ b+b_0\le(\delta/4h)\log_2p\) and \(p\) is sufficiently large. Indeed the full simultaneous language of the previous section realizes the same prescribed input windows with either next bit at the selected depth, inside each native half-period. An ordinary wrap cut may be avoided by restricting to a sufficiently long interior interval, and changing the single final bit to recover actual \(Q_e\) affects at most \(O_h(b+b_0)\) input positions, negligible relative to the positive block multiplicities \( \gg T2^{-h(b+b_0)}\). Thus no universal bounded-window cross-lift reconstruction exists; this assertion concerns deterministic local rules, not arbitrary global arithmetic algorithms.

## 3. Polynomial lower bound for all edit alignments between depths

The Levenshtein edit distance, allowing insertions, deletions and single-bit substitutions, between any independently rotated and/or complemented padded actual quotient words \(Q_e,Q_f\) with \(e\ne f\) is
\[
 \gg_{h,\kappa} p^{\delta}/(\log p)^{h+1}.
 \tag{3}
\]
This follows from (2) and holds uniformly over all rotations, complements and edit alignments.

For a putative edit script of cost \(E\), take its alignment into equal-length stretches of source and target bits, separated by individual insertion/deletion operations. This standard alignment representation is valid for Levenshtein distance; the matched stretches may contain substitutions. There are at most \(E+1\) stretches, and their total aligned length is at least \(n-E\). Apply the local version of (2) to each stretch (or trivially for zero lengths), enlarging constants for wrapping cuts and the at most two changed endpoint bits. If \(K=C_{h,\kappa}T p^{-\delta}(\log p)^{h+1}\), every aligned stretch of length \(L\le n\) requires at least \(L/2-K\) substitutions. Summing gives
\[
 E\ \ge\ (n-E)/2-(E+1)K-O(1).
\]
Since \(\delta<\kappa/4\), \(K\to\infty\) and \(K=o(n)\), using \(T=2n\ge p^\kappa\). Rearrangement gives
\[
 E\ge\frac{n/2-K-O(1)}{3/2+K}\gg n/K\asymp p^\delta/(\log p)^{h+1}.
\]
This proves (3) without assuming that the optimal edit script uses a common global shift.

These actual-owner restrictions concern fixed \(h,\kappa\). They do not force rarity of an owner with arbitrary binary quotient profile, and the Bourgain–Chang power saving assumes \(T\ge p^\kappa\); neither covers subpower-order high-height contacts nor rules out isolated native depth two at polynomial height. The essential new ingredient is that all depth coordinates have distinct intrinsic p-adic frequency valuations, giving independence under arbitrary relative shifts rather than only single-coordinate distributions.


**Stronger elementary edit bound.** The [actual-depth denominator-separation theorem](actual-owner-depth-quotient-elementary-global-edit-gap.md) improves the edit-distance conclusion to ≫n/log p at fixed depth, uniformly over rotations and complements, without a native-order hypothesis; it extends to every fixed nonzero signed shift. The distributional joint-language and Hamming conclusions here continue to require the stated order hypothesis.
