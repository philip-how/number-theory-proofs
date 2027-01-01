# Cross-row paired CM class-killer capacity for maximal repeated factorial owners

Exact portfolio-level strengthening of the audited same-row maximal actual CM ray obstruction and signed weighted capacity. Gives a contradiction for restricted global opposite-factor inventories; does not bound unrestricted logmass profiles or exclude arbitrary repeated owners.

Fix integer c0≥1, set F_n=n!/c0 for n sufficiently large (F integer). For each distinct integer row n in a chosen subset I⊂[X,2X], choose s_n∈{±1} and a repeated prime p_n of F_n+s_n which is largest among ALL repeated primes of BOTH F_n+1 and F_n−1. Thus p_n>X, its contact depth≥2, and the opposite shift F_n−s_n has no repeated prime larger than p_n. The previous maximal actual factorial CM theorem gives the full connected χ-ray Selmer space at the appropriate actual conductor C_n (even2, odd (N_0+3)/2), and all possible χ class-killing primes q of the full actual rank-bank excluding P are good genuine opposite-sign factors q|F_n−s_n, q>p_n. In fact the fixed E1 opposite reduction implies q≥4p_n−1 for inert q, and q≥(√(8p_n)−1)² at split q (or stronger quadratic/16 cases). In particular q>2X for large X, and q occurs to exact depth ONE in the opposite expression.

Let h_n be the dimension lost from that full χ ray space upon quotienting by any chosen subset of its actual opposite-sign prime classes. (All small or own-side classes have zero χ projection, so this includes loss for the entire S-bank.) Let \(\mathcal Q_X\) be a finite inventory containing all opposite rational primes that can contribute to the specified losses across these rows (noncontributing entries may be removed). Let \(\mathcal P_X=\{p_n:n\in I\}\), and for q∈Q_X put \(B_q=\#E_1(\mathbb F_q)\), \(E_1:y²=x³-x\). If n never uses q as a contributor, omit that entry; we may thus assume q>2X throughout. Then with absolute implied constants in the multiplicity factors:
\[
 \boxed{\ 
 \sum_{n\in I}h_n\log p_n
 \ \ll\ \sum_{q\in Q_X}\sum_{\substack{p\in P_X\\p\ne q}}
 v_p(B_q)\log p\
 \min\left\{X^{2/3},\ 1+\frac{X\log(2X)}{2\log p+\log q-\log 2}\right\} .
 \ }
\]
One can replace each \(v_p(B_q)\) by its cap 2 for split rational q (cap1 for inert rational q) at first-layer ray rank. For higher scalar module-length losses under the audited higher-layer quotient hypothesis, the displayed uncapped valuation bound remains valid. If the selected p_n are distinct across rows, the multiplicity factor can be replaced by 1 exactly.

In particular let \(W_q=\sum_{p\in P_X,p\ne q}v_p(B_q)\log p\le\log(B_q/2^{v_2(B_q)})\). Then
\[
 \sum_{n\in I}h_n\log p_n
 \ll \sum_{q\in Q_X} W_q\min\{X^{2/3},\,1+X\log(2X)/\log q\}
 \ll X^{2/3}\sum_{q\in Q_X}\log q.
\]
Also regardless of the sizes of q, the number of rows with any loss is \(O(X^{2/3}|Q_X|)\). These are genuine cross-row restrictions, not merely the per-row rank capacity.

## Proof: exact pair recurrence and finite fibers

For a fixed pair (p,q) occurring at two distinct rows n<m≤2X with respective signs s_n,s_m, the actual contact relations are
\[
 F_n\equiv-s_n\bmod p²,\quad F_m\equiv-s_m\bmod p²,
 \qquad F_n\equiv s_n\bmod q,\quad F_m\equiv s_m\bmod q.
\]
All residues are units. Since \(F_m=F_n\prod_{j=1}^{m-n}(n+j)\), both congruences force
\[
 p² q\mid \prod_{j=1}^{m-n}(n+j)-s_m/s_n .
\]
The sign ratio is ±1, and this positive integer is at most \(2(2X)^{m-n}\) for large X. Thus two repetitions of this pair must be separated by at least \((2\log p+\log q-\log 2)/\log(2X)\) rows. This proves the second multiplicity bound in the minimum. If all selected depths have common lower bound h0≥2, the same proof replaces 2log p by h0 log p.

There is also a uniform, height-independent multiplicity bound for any single opposite q. Because q>2X, all physical indices in [X,2X] are distinct modulo q. Sort all n in that interval for which \(F_n\equiv\pm1\bmod q\). Two consecutive hits with gap k≥1 imply \(\prod_{j=1}^{k}(n+j)\equiv\pm1\bmod q\). For fixed k, the two monic degree-k polynomials \(\prod(T+j)\mp1\) have at most 2k roots total modulo q, hence at most 2k distinct physical gap starts. Sum for k≤H to obtain O(H²) short consecutive gaps. Gaps>H number at most X/H by telescoping the span. Taking H=⌈X^{1/3}⌉ proves \(O(X^{2/3})\) hits for each q. This is independent of q height, any selected p, choice of signs, or class-field structure. In particular it bounds both pair multiplicity and the count of rows with any qualifying loss in a q inventory.

## Proof: weighted multiplicity of actual CM primes

For each row n and fixed good opposite q, the reduced E is the FIXED E1 (earlier proved by actual F≡s_n and D z²≡2s_n). Thus B_q is independent of n, sign s_n, cofactor, and chosen λ orientation. The stabilizer of a prime class under the full scalar G acts trivially on that class, so equivariant χ images vanish unless its K-place splits in L (for first-layer rank), or have length at most the scalar valuation of Frobenius minus one for higher scalar module lengths. As in the audited signed joint capacity proof, at split q the two Gaussian Frobenius conjugates give the sum of possible place valuations exactly \(v_p(B_q)\) (inert p local norm doubles); at inert q the only scalar −q gives \(v_p(q+1)=v_p(B_q)\). Consequently the contribution of q to the dimension lost on any row using p_n=p is at most \(v_p(B_q)\), independent of how the torsion field or ray conductor at p varies with the row. At first-layer ray each contributing orbit has dimension at most one, giving the caps 1 or 2.

The lost dimension from the union of all q orbits is at most the sum of their dimensions (or module lengths in the scoped higher version). Multiply by \(\log p_n\), sum over n, and group by actual pairs (p,q). The two exact multiplicity bounds above prove the boxed inequality. If p_n are distinct the same pair can be counted at most once. The group-order bound on W_q and Hasse \(B_q\le q+2\sqrt q+1\) imply \(W_q\ll\log q\) uniformly, and all other stated estimates follow. No class-group semisimplicity at higher e or conjectural class-killer independence is needed.

## Concrete restricted-profile contradiction

Suppose for a fixed η>0 at least ηX chosen rows have positive root sign for the selected maximal repeated p_n and full actual S-ray χ quotient dimension ≤1. Their complete χ-ray Selmer space has dimension at least two by the exact parity result, hence h_n≥1 when all S-bank relations are taken, yielding \(\sum h_n\log p_n\ge\eta X\log X\). The boxed bound then forces
\[
 \sum_{q\in Q_X} W_q\,\min\{X^{2/3},1+X\log(2X)/\log q\}\gg_{\eta} X\log X .
\]
Thus such a profile is impossible if the left side is \(o(X\log X)\). In particular either a palette of \(o(X^{1/3})\) actual opposite candidate primes, or a total opposite logmass \(\sum_{q\in Q_X}\log q=o(X^{1/3}\log X)\), cannot support that many rank losses. For globally private selected p_n the stronger contradiction threshold is \(o(X\log X)\) in the selected-prime group-order weighted inventory without multiplicity factors. These conditional exclusions use actual opposite sign factors, exact-depth recurrence and fixed local reductions across the rows, rather than independent field-by-field class estimates.

No assertion that the actual opposite-factor inventory is this thin, or the actual S-ray χ dimension at most one, has been proved. In particular the maximal repeated prime across both signs need not lie on a root-positive sign. The theorem is a quantitative barrier for bounded inventory and rank-collapse profiles only, and does not prove fixed-shift squarefree infinitude or arbitrary singleton exclusion.