# Balanced signed neutral packets above the prime-square scale

*AI-assisted proof note, with separate checks of the signed coupling, parameter margins and mixed capacity accounting. This is a constructive extension of the [iterated positive factorial decomposition](factorial-iterated-neutral-descent.md), not a proof of fixed-shift squarefree infinitude.*

The earlier positive construction makes \(\sum t_i<p\) for blocks \(1+pt_i\), and consequently each block has height less than \(p^2+1\). We prove a signed construction in which individual blocks can lie strictly above \(p^2\), yet their paired **net** carries are small and strictly positive. This removes that particular height restriction.

## 1. Statement

For sufficiently large fixed \(B\), let \(P=n^B\). For all but \(o(P/\log P)\) primes \(p\in[P,2P]\) there is an exact integer decomposition
\[
 n!=R\prod_{l=1}^J B_l,\qquad
 B_l=\varepsilon_l+pt_l,\quad
 \varepsilon_l\in\{1,-1\},\quad t_l\in\mathbb Z_{>0},
\]
such that
\[
 \prod_l\varepsilon_l=1,\qquad
 0<C_*=\sum_l\varepsilon_l t_l\le p^{1-\delta}
 \tag{1}
\]
for some fixed \(\delta>0\), and
\[
 \log R\ll(\log n)^{C_2},\qquad
 q\mid R\Longrightarrow(\log n)^{C_1}<q<(\log n)^{C_2}
 \tag{2}
\]
for fixed positive \(C_1,C_2\). The blocks comprise ordinary positive blocks and designated pairs \((B_+,B_-)\) with signs \(+1,-1\), both bigger than \(p^2\). Each designated pair satisfies \(0<t_+-t_-\ll p^{1-\delta}/n\) after adjusting \(\delta\). The number of pairs is even. The initial stage can consume any fixed proportion \(1-\rho\), with \(0<\rho<1\), of the eligible harmonic partner mass in these signed pairs up to a relative \(o(1)\) loss.

For a fixed positive shift \(c\), if such a prime is an actual square witness \(p^2\mid n!+c\), then expansion of the signed product gives
\[
 R+c\equiv cpC_*\pmod{p^2},\qquad v_p(R+c)=1.
 \tag{3}
\]
The final residual is coprime to \(c\) eventually, but its size is **not** bounded by \(p^2\). In particular (3) does not contradict square-divisor ownership.

## 2. Two triple-convolution ranges

Use [Pascadi's Theorem 4.2](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A) exactly as in §2 of the positive descent. It supplies a power-saving summed absolute discrepancy over prime moduli \(p\sim P\) for three separable 1-bounded sequences in suitable exponent ranges, with residue denominator \(h\le x^{\delta_*}\). The conductor cutoff is below \(P\), so on these prime moduli the correction consists only of the principal character. Both residue targets \(hA\equiv1\) and \(hA\equiv-1\pmod p\) are allowed by the two numerator signs. We use its uniform bound in the denominator \(h\), including \(hq\) when a prime \(q\) is prescribed.

Choose two product-height exponents \(T_+,T_s\) relative to \(n\). Take \(T_+/B\) as in the positive proof, sufficiently close to \(107/66\) from above, and less than 2. For the signed branch choose \(T_s/B=2+u\) with \(u>0\) sufficiently small. At \(\log_x P=1/2\) the three product-length proportions
\[
 (u_M,u_N,u_L)=(0.45,0.30,0.25)
\]
have strict margins in the theorem's other inequalities: \(u_N+u_L=0.55\), \(9u_N+8u_L=4.7<5\), \(u_N<0.5\), and, with its spectral constant \(\omega=7/32\),
\[
 4u_N+7u_L+2\omega(u_N-u_L)=2.95+0.1\omega<3,\quad
 (12-6\omega)u_N+(11-6\omega)u_L<6-4\omega+1 .
\]
Choose the theorem's small \(\varepsilon\) first within these strict margins. Then choose \(u>0\) small so that the lower modulus bound \((1-\varepsilon)/2<1/(2+u)\) also has a strict margin. This gives an open neighborhood of admissible proportions for the signed branch. The positive branch's margins were checked in the previous note.

In either branch write \(x=\) product of grouped variable lengths, and allow a fixed, sufficiently small relative exponent tolerance so that \(x\) lies in a narrow window \(n^{T_*-zB}\le x\le n^{T_*+zB}\) and the three proportions remain admissible. Here \(z>0\) can be as small as required and we take \(z<u/2\). After reciprocal weighting and dyadic decomposition over the three grouped variables, the theorem gives uniform discrepancy \(O(n^{-\sigma})\) summed over \(p\sim P\), for some \(\sigma\) proportional to \(B\), in both branches. This is the same normalization as in the positive proof. Each prime-slot product is uniquely represented.

Choose a small positive packet-height exponent \(\Lambda/B\), a fixed small \(\delta_0>0\), and two log-bin mesh exponents \(0<\gamma_m<\gamma_f\) such that
\[
 \gamma_m>u+z+\Lambda/B+\delta_0,\qquad
 \gamma_f>\gamma_m,\qquad
 B\gamma_f+\Lambda+\tau+h_0+2<\sigma.
 \tag{4}
\]
Here \(\tau>5\) will be a fixed error exponent and \(h_0>0\) an arbitrarily small harmonic-mass exponent. Also require
\(\gamma_f-\gamma_m>(h_0+\tau+2)/B\),
\(\gamma_f<2+u-z\), \(B\delta_0>3\), and
\(1+\Lambda+T_++zB-B<(1-\delta_0)B\).
The denominator bounds of both analytic ranges must allow \(hq\le n^{\Lambda+1}\).

These are compatible: first fix the two neighborhoods and their saving exponents divided by \(B\), initially taking the signed neighborhood near \(1/2\), then choose \(u,z,\Lambda/B,\delta_0\) and the two \(\gamma\)'s sufficiently small relative to these savings. Finally take \(B\) large to absorb all fixed exponents and rounding errors; \(\Lambda>2\) is possible. The harmonic parameter \(h_0\) can be made as small as required using a large terminal cutoff constant.

## 3. Paired sign sampling with positive carry

For a stage \(m\ge(\log n)^C\) and a fixed narrow exponent band \([a,b]\), choose \(k\) disjoint harmonic prime cells between \(m^a\) and \(m^b\), using the signed length \(T_s\) in the formula \(k\approx T_s\log n/(\beta\log m)\), \(\beta=(a+b)/2\). The construction and estimates (7)–(9) of the previous positive proof apply: prime products \(A\) have weight \(1/A\), unique representation, total harmonic mass \(H\ge n^{-h_0}\), and ordinary per-prime harmonic marginal \(H/(qW_i)\) for \(q\) in cell \(i\). All product heights satisfy
\[
 P^{2+u-z}\ll A\ll P^{2+u+z}
\]
by the band-width and integer-slot rounding choices.

We need to couple two samples with the **same** packet \(h\le n^\Lambda\) but opposite required residues \(hA_+\equiv1\pmod p\), \(hA_-\equiv-1\pmod p\). It is not enough to sample them independently: their carries individually exceed \(p\) and may be much larger.

Take two nonnegative smooth partitions of unity on the real variable \(\log A\). The coarse windows \(w_b\) are spaced by \(P^{-\gamma_m}\), the fine windows \(v_j\) by \(P^{-\gamma_f}\), and each window is supported within one mesh length of its center. Define the unconditional harmonic mass in the combined window by
\[
 H_{bj}=\sum_A A^{-1} w_b(\log A)v_j(\log A),\qquad \sum_{b,j}H_{bj}=H.
\]
Define \(H_{bj}^{\pm}(p,h)\) by imposing the respective sign residue condition.

For clarity, imposing such fine **product** windows does not require a Cartesian partition of the three grouped variables into comparably fine intervals. The Fourier representation of \(w_b(t)v_j(t)\) has bounded \(L^1\) transform norm, uniformly in its translation and the two scales: each transform has scale-invariant \(L^1\) norm, and use convolution for the product. At \(t=\log(M_1M_2M_3)\), its Fourier phases are separable in the three variables. Apply Pascadi's estimate inside the Fourier integral with these phases as 1-bounded coefficients, and use triangle inequality. Including the ordinary dyadic partitions and reciprocal weighting gives
\[
 \sum_{p\sim P\atop p\text{ prime}}
 \left|H_{bj}^\pm(p,h)-H_{bj}/(p-1)\right|\ll n^{-\sigma}
\]
uniformly per nonempty window. There are only \(O(P^{\gamma_f}\log P)\) nonempty coarse-fine combinations: each fine window intersects \(O(1)\) coarse windows. Thus the summed absolute error over all windows and primes is \(O(P^{\gamma_f+o(1)}n^{-\sigma})\).

By Markov and union over all \(h\le n^\Lambda\), stages and bands, outside \(o(P/\log P)\) primes the total error across these windows is at most \(n^{-\tau} H/(p-1)\) for each sign and packet. The first strict saving inequality in (4) justifies this. For these same primes the **unconditioned by size window** per-prime marginals with each sign are \((1+O(n^{-\tau}))/(qW_i)\), by the ordinary triple-convolution estimate with the prime's slot removed and denominator \(hq\); it is unnecessary to sum individual-prime discrepancies across the fine windows. The corresponding positive-branch uniform estimates are unchanged. All allowed packet choices are covered in advance.

Normalize the two signed window arrays to probability measures \(\mu_{bj}^\pm\). They are each \(O(n^{-\tau})\)-close in total variation to \(\nu_{bj}=H_{bj}/H\). We give a coupling that produces **positive** carry, not just bounded absolute carry.

Within coarse window \(b\) order the fine indices. Write \(U_b^\pm=\sum_j\mu_{bj}^\pm\), \(D_b=\sum_j|\mu_{bj}^+-\mu_{bj}^-|\), \(L_b=\max_j\mu_{bj}^+\), and set \(s_b=D_b+4L_b\). Match minus quantile \(v\) to plus quantile \(v+s_b\) for
\[
 0\le v\le \min(U_b^-,\,U_b^+-s_b)_+.
\]
Choose the coarse window proportionally to the retained mass and the quantile uniformly in this range. Conditional on the two selected fine-window indices, sample from their harmonic signed distributions. This is a coupling of subprobability measures; normalize by its total retained mass.

If the minus fine index is \(j\), its lower cumulative boundary is \(F^-_{j-1}<v\) except possibly at a measure-zero endpoint. Since \(F^+_{j+2}\le F^-_{j-1}+D_b+3L_b<v+s_b\), the plus fine index is at least \(j+3\). Thus both sampled products lie in the same coarse window and their log sizes are strictly ordered with separation at least one fine mesh length.

The discarded mass in this coupling is
\[
 O\!\left(n^{-\tau}+\sum_b \max_j \nu_{bj}\right).
\]
Every fine window contains distinct integer products in a real interval of relative width \(O(P^{-\gamma_f})\). Its harmonic mass is at most \(O(P^{-\gamma_f}+P^{-(2+u-z)})\) just by counting integers; no real-size smooth distribution is assumed. There are \(O(P^{\gamma_m}\log P)\) coarse windows and \(H\ge n^{-h_0}\). Our choices in (4) imply that the discarded mass is \(O(n^{-\tau'})\) with \(\tau'>2\), and by making the strict gaps a little larger one can take \(\tau'>1+\kappa\) for any fixed small \(\kappa\) used below. The resulting two marginals differ from their full signed harmonic distributions in total variation by at most this loss. Their prime-inclusion probabilities therefore remain \((1+o(m^{-\kappa}))/(qW_i)\), uniformly for \(q\le n\). Indeed the absolute \(O(n^{-\tau'})\) error is relative \(O(n^{1-\tau'})\) against \(1/(qW_i)\).

Put \(B_\pm=h A_\pm\). Both are strictly above \(p^2\) eventually. The fine separation implies \(h(A_+-A_-)>2\) (the fine relative width times the minimum product tends to infinity). Thus
\[
 t_+-t_-=\frac{h(A_+-A_-)-2}{p}\in\mathbb Z_{>0}.
 \tag{5}
\]
The common coarse window gives \(|A_+-A_-|\ll P^{2+u+z-\gamma_m}\), so (4) bounds (5) by \(O(P^{1-\delta_0})\). This proves the required positive-carry coupling for every allowed identical packet. The number of pairs across all iterations will be \(O(n\log\log n)\), making their total carry \(O(p^{1-\delta_0/2})\).

## 4. Mixing the signed and positive blocks in the exact factorial

The remaining construction follows the reserve stages of the [positive descent, §§3–5](factorial-iterated-neutral-descent.md), with the following details to account for identical packets and pairs.

Fix \(0<\rho<1\), small fixed tail exponents \(\eta,\alpha>0\), and \(0<\kappa<\min(\eta,\alpha)/10\). Make the middle bands narrow enough for both convolution neighborhoods; \(\eta,\alpha\) can be as small as necessary depending on \(\rho\) and \(\Lambda/B\). At stage \(m\) factor \(U=(m!/m'!)E\), where \(m'=\lfloor m^{1-\kappa/2}\rfloor\) except for the terminal stage \(m'=1\), and \(\log E=o(m\log m)\). Put \(m_0=m-m'\), \(\epsilon_m=m^{-\kappa}\). For each band of harmonic weight \(W\), choose ordinary positive slots and signed slots of numbers
\[
 M_+=\left\lfloor \rho(1-\epsilon_m)m_0 W/k_+\right\rfloor,\qquad
 M_s=4\left\lfloor (1-\rho)(1-\epsilon_m)m_0 W/(4k_s)\right\rfloor .
\]
Here \(k_+,k_s\) correspond to product lengths \(T_+,T_s\); the two independent sets of harmonic cells partition the same band for the two sampling types. The signed slots come in pairs, and their total number of negative signs in each band is even. The aggregate number of slots of each type is asymptotic, up to fixed factors, to \(m\log m/(T_*\log n)\), as before. Floor losses are negligible uniformly at \(m\ge(\log n)^C\).

Take all prime occurrences in \(E\) and all occurrences of the factorial quotient outside the middle bands as the packet stock. Split each prime's stock multiplicity into an even part and at most one odd occurrence. Greedily balance the odd occurrences over the ordinary positive slots. Their total logarithmic mass is \(O(m)+\log E=o(m\log m)\) (the \(E\) factors need not all be at most \(m\), but their logarithmic mass is already small). Thus their packet loads are \(o(\log n)+\log n\), below \(\Lambda\log n\).

Take one copy from every pair of equal occurrences in the even stock, greedily balance these half-stock factors over the signed pairs, then assign an identical packet to both slots of each pair. Their total load is at most half of the outside-factorial plus extra-factor mass, and their maximum load is bounded by the average plus \(\log n\). In view of the lower count of signed pairs and the bound \((\eta+\alpha+o(1))m\log m\) for the outside stock, choosing the tail widths sufficiently small ensures all these packets too have height at most \(n^\Lambda\). This uses only predetermined aggregate capacity constants, not random truncation. Every stock factor is assigned exactly, including every odd exponent.

For each ordinary positive slot sample with its packet in the positive branch of the uniform residue theorem. For each signed pair use §3. Different positive slots and pairs are independent. A given prime may occur in zero, one or both partners of a signed pair, so its usage is a sum of independent variables bounded by 2. The two types use the same middle-band stock; their expected usages add to
\[
 (1-2\epsilon_m)m_0/q\le\mathbb E X_q
 \le (1-\epsilon_m/2)m_0/q
\]
because both harmonic marginal estimates are uniform and the numbers of slots allocate the two displayed fractions. As before \(v_q(m!/m'!)\ge m_0/q-1\), \(q\le m^{1-\alpha}\). Chernoff on each usage divided by 2 shows, with probability \(1-o(1)\), that **all** capacities are respected. This uses the same \(m^{\alpha-2\kappa}\) exponent as previously with a harmless absolute factor.

The expected total partner logarithmic mass differs from the available middle-band mass by \(O(m^{1-\kappa}\log m)\), using both sides of the marginal estimate and the factorial valuation formula. Its variance is \(O(m\log m\log n)\) because each independent pair contributes a bounded \(O_B(\log n)\) amount, as does a single ordinary slot. Chebyshev gives a realization meeting all capacities and consuming all but \(O(m^{1-\kappa}\log m)\) of the middle-band log mass. No packet is discarded after allocation. The extra factor \(E'\) in the next reserve \(m'!\,E'\) consists solely of unconsumed middle-band prime factors of the current quotient and has \(\log E'=O(m^{1-\kappa}\log m)=o(m'\log m')\) at a nonterminal stage. This proves the induction with all exact exponent capacities.

Use the predetermined stages down to \(m\) polylogarithmic as before, with no reserve at the final stage. This gives (2). Each ordinary block has positive carry bounded in aggregate by \(p^{1-\delta}\), by its height and the choice of parameters in (4). Every signed pair also has strictly positive carry (5) and their sum is bounded by a power below \(p\) as shown above. Decrease \(\delta\) to absorb the sum of the two aggregate bounds. The number of negative signs is even at each stage, so the overall sign is \(+1\). Expanding modulo \(p^2\) proves (3).

## Scope

The construction genuinely admits individual packet products exceeding \(p^2\) while keeping their total signed carry positive and less than \(p\). Pairing uses actual product sizes, not merely equal expected sizes or a cancellation heuristic. This may be useful in terminal matching arguments where the positive individual-height restriction impedes smooth residue supply.

It does not construct a neutral packing with residual height \(R<p^2\). Nor does its generic prime exception set automatically avoid actual witnesses. In particular it has no stronger fixed-shift squarefree conclusion than the earlier positive descent. An argument that transfers the signed construction to the actual witnesses and reaches a sufficiently small residual, or another independent singleton exclusion, is still needed.
