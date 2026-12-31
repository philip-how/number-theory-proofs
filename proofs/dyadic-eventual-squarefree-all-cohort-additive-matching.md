# Additive high-order matching for arbitrary finite cohorts of eventually-good odd dyadic shifts

This combines [the elementary superlinear-rank matching theorem](dyadic-eventual-squarefree-elementary-superlinear-rank-matching.md) with the classical Corvaja–Zannier S-unit gcd bound. It removes the restriction to multiplicatively dependent odd-power menus in the raw factor-height count: for *any* finite cohort of positive odd eventually-good shifts, the individual primitive-core/power-layer coefficients add. In particular K distinct eventually-good positive odd shifts force a raw Wieferich counting lower coefficient at least 2K, rather than the earlier generic K/2 coefficient. No ERH, checked ABC, or upper-bound conjecture for Wieferich primes is used.

Fix a finite set \(\mathcal C\) of distinct odd integers \(c>1\). Suppose for every \(c\in\mathcal C\), \(2^n+c\) is eventually squarefree. (The shift 1 is already excluded by 9 at exponent 3.) Write each c uniquely as \(d^{2^\nu k}\) with \(d>1\) odd and not an integer perfect power, \(\nu\ge0\), and k positive odd. For each nonempty layer \((d,\nu)\), let \(\mathcal K_{d,\nu}\) be the corresponding finite set of odd k. As in the elementary superlinear-rank matching theorem put
\[
\Lambda(a,\mathcal K)=
(1+\tfrac34\boldsymbol1_{a\text{ fourth power}})
\sum_{\substack{b,e\ge1:\\ be\mid k\text{ for some }k\in\mathcal K}}
\frac{\varphi(b)}{b\varphi(e)} .
\]
Let \(W_2(X)\) count all base-two Wieferich primes up to X.

**Theorem.** Under the cohort premise,
\[
\boxed{\displaystyle
\liminf_{X\to\infty}\frac{W_2(X)}{\log_2 X}
\ge 2\sum_{(d,\nu)}\Lambda(d^{2^\nu},\mathcal K_{d,\nu})
\ge 2|\mathcal C|.}
\]
The same lower bound holds if one counts only actual primes occurring in the designated original shifts. More precisely, along any subsequence \(X\to\infty\) with \(W_2(X)=O(\log X)\), the matches can be chosen at high tame rank \(d_p>N^{4/3-\epsilon}\), \(N\asymp_{\mathcal C}\log_2 X\), for each fixed \(0<\epsilon<1/3\), valuation one in their actual first (original or reciprocal) contact, with count at least the displayed coefficient times \(\log_2 X-o_{\mathcal C,\epsilon}(\log X)\). The little-o loss for cross-core matching is ineffective, from the classical Subspace Theorem.

This proves stronger necessary counting and rank constraints, not an upper bound on Wieferich primes and not fixed-shift squarefree infinitude.

## 1. Uniform low-rank rejection and actual factor-height labels

By eventual goodness every positive original row is squarefree; so is every positive reciprocal row \(c2^n+1\). Indeed a square hit on either side transfers to a periodic square hit on the original side by exponent inversion modulo the appropriate order. Every prime in their actual support is W2, and these supports coincide under inversion.

Use the elementary aggregate rank-two small-subgroup bound of the preceding proof:
\[
\sum_{p\colon\,\operatorname{ord}_p2\le D,\,-c\in\langle2\bmod p\rangle}\log p
\ll_c D^{3/2}.
\]
With occurrence multiplicity at most \(N/\operatorname{ord}_p2+1\) and squarefreeness of rows, the total discarded low-rank log mass over the fixed finite cohort and both sides through N, for \(D=N^{4/3-\epsilon}\), is \(O_{\mathcal C}(N^{2-3\epsilon/2})=o(N^2)\).

Within a layer \((d,\nu)\), set \(a=d^{2^\nu}\) and let \(k\in\mathcal K_{d,\nu}\). Use exactly the elementary odd-menu reduced-quotient factor labels from the preceding matching theorem: write an exponent quotient \(n/k=A/B\) in lowest terms, and label the polynomial factors by \((A,B,E)\), where \(BE\mid k\). The original factor is \(\Phi_{2E}(2^A,a^B)\), and the reciprocal factor is \(\Phi_{2E}(a^B2^A,1)\). For each (B,E) fix one suitable menu member k to represent all such A. The height-weight of an unsplit slot is \(\varphi(E)A+O(1)\), and the fourth-power split slots (if applicable and \(A\equiv2\bmod4\)) have half that weight. Each slot with weight at most \(\log_2 X-O_{\mathcal C}(1)\) is eligible, ensuring that its prime factors are ≤X. The previous exact factor-height count gives
\[
\Lambda(a,\mathcal K_{d,\nu})\log_2 X+O_{\mathcal C}(1)
\]
eligible slots on each side of that layer, all represented in rows \(n\le N=\lfloor K_0\log_2 X\rfloor\) for a fixed sufficiently large \(K_0\) (e.g. twice the maximum odd menu exponent across layers, with a harmless fixed enlargement). Exclude rows with \(n=o(N)\) sufficiently slowly, so every remaining slot has linear lower log-size in n and the discarded total low-rank mass can spoil only \(o(N)\) slots. This is the elementary matching argument of the preceding theorem.

Within a layer, different slots admit disjoint choices of high-rank primes, and original/reciprocal choices are disjoint, by the exact quotient-label and separable cyclotomic order argument of that theorem. We next show that they can be matched disjointly between layers too.

## 2. Distinct 2-primary power layers of the same primitive core cannot share high-rank matched primes

Work with a fixed primitive d. Write original shifts as \(c_i=d^{m_i}\), \(m_i=2^{\nu_i}k_i\), with \(k_i\) odd, and suppose a prime p of order \(d_p>D\) is shared by two original rows \(n_i,n_j\le N\). Their tame congruences give
\[
2^{m_jn_i-m_in_j}\equiv(-1)^{m_j-m_i}\pmod p.
\]
Thus \(d_p\mid2(m_jn_i-m_in_j)\). As \(d_p>D\) and D grows faster than every fixed multiple of N, the difference is zero. If the parities differ there is already a contradiction at zero exponent; otherwise we obtain a common reduced full quotient
\[
\frac{n_i}{m_i}=\frac{n_j}{m_j}=\frac{A_0}{B_0},
\quad \gcd(A_0,B_0)=1.
\]

Relate each layer label to the canonical cyclotomic label at the full quotient. If the layer's reduced quotient is \(n_i/k_i=A_i/B_i\) with \(B_i\) odd, let \(j_i=\min(v_2(A_i),\nu_i)\). Then
\[
A_i=2^{j_i}A_0,\qquad B_0=2^{\nu_i-j_i}B_i.
\]
Its original slot becomes
\[
\Phi_{2E_i}(2^{A_i},d^{2^{\nu_i}B_i})
=\Phi_{2E_i}\big((2^{A_0})^{2^{j_i}},(d^{B_0})^{2^{j_i}}\big)
=\Phi_{2^{j_i+1}E_i}(2^{A_0},d^{B_0}),
\]
since \(E_i\) is odd and \(\Phi_{2E}(U^{2^j},V^{2^j})=\Phi_{2^{j+1}E}(U,V)\) for E odd. This identity follows by comparing primitive-root sets and degrees, or by iterating \(\Phi_{2q}(Z)=\Phi_q(Z^2)\) for q even. Define the canonical half-index \(E_i^*=2^{j_i}E_i\). Its 2-valuation is
\[
v_2(E_i^*)=j_i=\nu_i-v_2(B_0).
\]
Outside fixed coefficient/index primes (which all satisfy \(d_p\le p-1\ll_{\mathcal C}1\) and hence cannot be high-rank), actual membership in this cyclotomic slot forces the exact multiplicative order \(2E_i^*\) of \(2^{A_0}/d^{B_0}\bmod p\), because the relevant polynomial \(Z^{2E_i^*}-1\) is separable modulo p. This also holds for any Aurifeuillian subfactor of the slot. If \(\nu_i\ne\nu_j\), the canonical indices have different 2-valuations and exact orders cannot agree. Thus p cannot be shared between distinct layers of the same d.

The reciprocal side is identical, taking the canonical factor \(\Phi_{2^{j_i+1}E_i}(d^{B_0}2^{A_0},1)\), and using the reciprocal tame congruence \(d^{m_i}2^{n_i}\equiv-1\). A high prime shared across original and reciprocal sides (even between different layers of the same d) would satisfy
\(d_p\mid 2(m_jn_i+m_in_j)\), a positive integer at most a fixed constant times N, impossible. This proves layer/side disjointness at a fixed primitive core without any deep theorem.

## 3. Distinct primitive cores: uniformly small common prime heights

For different primitive odd integers \(d,d'\), their odd prime-valuation vectors are linearly independent over \(\mathbb Q\); otherwise they would be powers of the same primitive positive integer, hence equal. In particular \(2,d,d'\) are multiplicatively independent.

Use the classical theorem of P. Corvaja and U. Zannier, *A lower bound for the height of a rational function at S-unit points*, Monatsh. Math. 144 (2005), 203–224, arXiv:math/0311030v2, Corollary 1, p.2 (https://arxiv.org/pdf/math/0311030v2). It states that for multiplicatively independent pairs \((u,v)\) in a fixed finitely generated multiplicative group in two coordinates, the logarithmic height of \((u-1)/(v-1)\) is asymptotic to the projective height \(h(1:u:v)\) as \(\max(h(u),h(v))\to\infty\). Equivalently the generalized gcd log is little-o of that height. The hypothesis of multiplicative independence, not an assertion for arbitrary cosets, is checked below.

For a row integer \(R\) from a shift \(c_i=d^{m_i}\), write \(u=-2^n/c_i\) on the original side, or \(u=-c_i2^n\) on the reciprocal side. Thus \(u-1=-R/A_i\), with \(A_i=c_i\) or \(1\), fixed. For a row \(S\) from core \(d'\), write \(v\) similarly so \(v-1=-S/A_j\). Every such pair lies in a fixed finitely generated multiplicative group of rational pairs (generated by all fixed bases, 2,−1 in each coordinate). Moreover they are multiplicatively independent: an equation \(u^a v^b=1\) gives an odd-prime valuation vector equal to a nonzero fixed multiple of \(a m_i\) times the vector of d plus a signed multiple of \(b m_j\) times that of d', forcing \(a=b=0\). Signs do not change this argument.

For rows \(n,n'\le N\), \(h(u)=n\log2+O_{\mathcal C}(1)\) and likewise \(h(v)=n'\log2+O_{\mathcal C}(1)\). The ratio \((u-1)/(v-1)\) is \(R A_j/(S A_i)\). If \(G=\gcd(R,S)\), its logarithmic height is at most
\[
\max(\log R,\log S)+O_{\mathcal C}(1)-\log G.
\]
The projective height \(h(1:u:v)\) is at least \(\max(h(u),h(v))\), equal to \(\max(\log R,\log S)+O_{\mathcal C}(1)\). Corvaja–Zannier therefore gives
\[
\log\gcd(R,S)=o_{\mathcal C}(N)
\]
uniformly for all such row pairs through N from distinct primitive cores. More explicitly, for each fixed height threshold the below-threshold rows form a finite set with bounded gcd; above it the theorem gives any fixed arbitrarily small relative error, since max height is \(O_{\mathcal C}(N)\). There are only finitely many target and side pairs, so uniformity follows. In particular every shared prime between distinct cores in the represented rows has \(\log p=o_{\mathcal C}(N)\).

## 4. Factor-height matching and counting without cross-core repetitions

If \(\liminf W_2(X)/\log_2 X=\infty\), the theorem is trivial. Otherwise take a subsequence of \(X\to\infty\) realizing that finite lower limit, so \(W_2(X)=O(\log X)=O_{\mathcal C}(N)\). Every prime factor of an eligible slot is ≤X by its own factor-height cutoff. Discard all **high-rank** \(p\le X\), \(d_p>D\), that occur in represented rows through N of two distinct primitive cores. Every such prime is W2 under the hypothesis, and by §3 has \(\log p=o_{\mathcal C}(N)\) uniformly. Their count is at most \(W_2(X)=O_{\mathcal C}(N)\) on this subsequence, so their total log mass is \(o_{\mathcal C}(N^2)\). Each high-rank prime can occur in at most one row per designated shift and side since \(d_p>D>N\), so its occurrence-multiplicity across this finite cohort is bounded by \(2|\mathcal C|\). Therefore the discarded shared-prime log mass in the eligible slots is still \(o_{\mathcal C}(N^2)\).

Within a row every eligible slot has disjoint prime support from the other selected slots under actual squarefreeness (if repeated representations of identical slots arise, retain only the prescribed canonical representative). Remove the initial \(o(N)\) rows slowly enough that each remaining slot has logarithmic size much larger than the discarded mass divided by N. The low-rank and shared-prime mass together then spoil only \(o_{\mathcal C}(N)\) slots. Every surviving slot supplies a high-rank actual W2 prime ≤X. The layer matching and §2 eliminate repeated choices within a core, and §3–4's deletion eliminates cross-core sharing. The factor-height eligible slot count is
\[
2\sum_{(d,\nu)}\Lambda(d^{2^\nu},\mathcal K_{d,\nu})\log_2 X
+O_{\mathcal C}(1).
\]
Subtract \(o_{\mathcal C}(N)=o_{\mathcal C}(\log X)\), divide by \(\log_2 X\), and pass to the subsequence. This proves the first inequality.

For the last inequality, for each distinct \(k\in\mathcal K\) the exact labels \(BE=k\) are disjoint from those of any other k and are among the allowed labels. By multiplicativity,
\[
\sum_{BE=k}\frac{\varphi(B)}{B\varphi(E)}
=\prod_{\ell^a\parallel k}
\left(\sum_{j=0}^a
\frac{\varphi(\ell^j)}{\ell^j\varphi(\ell^{a-j})}\right)
=\prod_{\ell\mid k}\left(1+\frac1{\ell(\ell-1)}\right)\ge1 .
\]
The prime-power equality follows from the finite geometric series (and gives 1 for k=1 via the empty product). Hence \(\Lambda(a,\mathcal K)\ge|\mathcal K|\). Summing the sizes of all layers gives \(|\mathcal C|\).

The only nonelementary new input is the named classical Corvaja–Zannier height theorem for *different primitive cores with independent odd valuation vectors*. Its usage is unconditional and ineffective, in the standard classical sense; no effective ABC, GRH, modern Wieferich-density claim, or unproved upper count is assumed. The finite-liminf subsequence is a proof device for a raw liminf inequality; it is not an additional global count hypothesis. The theorem concerns a necessary Wieferich growth obstruction under eventual goodness, not fixed-shift squarefree infinitude.


## Near-quadratic rank matching on finite logarithmic bank subsequences

This strengthens the precise rank cutoff in the audited arbitrary finite cohort additive matching theorem, while preserving its raw counting coefficient. No extra global prime-count hypothesis is necessary: the previous finite-liminf proof device already supplies the subsequence needed.

Fix a finite cohort C of distinct odd c>1, each hypothetically eventually squarefree on positive dyadic rows 2^n+c. Let B be the union of their actual prime banks (equal to the union of reciprocal banks). For X→∞ write N=K_0 log_2 X+O(1) with fixed K_0 sufficiently large for the prior factor-height packing. Suppose a chosen subsequence has |B∩[1,X]|=O(log X); in particular this applies whenever total W_2(X)=O(log X) on the subsequence. For any fixed 0<ε<2/3, all but o_C,ε(N) eligible factor slots in both original and reciprocal sides together can be matched disjointly to actual valuation-one Wieferich primes p≤X having d_p=ord_p(2)>N^(2−ε). Thus at least
 2 Σ_(d,ν) Λ(d^(2^ν),K_(d,ν)) log_2 X − o_C,ε(log X)
distinct such primes exist, with notation and factor-height slots exactly as in the previous arbitrary finite cohort additive matching theorem. The raw unconditional-under-premise liminf lower bound is unchanged, but the precise finite-liminf rank scale improves from N^(4/3−ε) to N^(2−ε).

Proof. For every actual p in the fixed cohort, −c lies in its base-two subgroup for some c∈C. The elementary collision proof, individually (before summing over all primes), gives
 log p ≪_C sqrt(d_p).
Indeed the (floor(sqrt(d_p))+1)^2 monomials 2^i(−c)^j yield a nontrivial collision in the cyclic subgroup of cardinal d_p; the resulting nonzero integer 2^{a_+}c^{b_+}−(−1)^b 2^{a_-}c^{b_-}, divisible by p, has log absolute size O_C(sqrt(d_p)), since 2 and odd c>1 are multiplicatively independent.

Choose D_0=N^(4/3−ε_0) with a fixed ε_0∈(0,1/3), for example ε_0=1/6, so D_0>N. The previous elementary aggregate rank-two mass theorem gives total discarded log mass o(N²) from actual primes of ranks at most D_0 through N on all original and reciprocal rows in the fixed cohort. This uses actual squarefreeness (all valuation multiplicities one). Now additionally remove primes p≤X with D_0<d_p≤N^(2−ε). There are O(N) such primes by the subsequence bank upper bound. Their log sizes are O_C(N^(1−ε/2)) by the individual collision relation just proved. Each such prime has at most one occurrence per designated shift and side through N since d_p>D_0>N. Thus the additional discarded logarithmic mass across all eligible slots is O_C(N^(2−ε/2))=o(N²). If the extra range is empty there is nothing to remove.

The previous cross-core estimates remain valid: under the same logarithmic subsequence count, high primes shared across distinct primitive cores have individually log p=o_C(N) by Corvaja–Zannier, so their total discarded log mass is o(N²). Distinct 2-primary power layers at a common primitive core and both original/reciprocal sides have disjoint choices by the previous exact cyclotomic-order checks, which apply a fortiori at the larger superlinear threshold. Removing initial o(N) rows slowly enough and all remaining slots with no surviving prime costs o(N) slots because every remaining slot has logarithmic size comparable below to its row index. The earlier exact factor-height count therefore gives the claimed matching with the stronger rank cutoff.

For a single shift or dependent fixed cohort the same argument applies without any Corvaja–Zannier input. No assertion is made of a near-quadratic rank cutoff uniformly over scales where the actual bank count is much larger than logarithmic; the earlier unconditional-under-premise 4/3 cutoff still applies there. No fixed-shift squarefree-infinitude theorem follows.

## Fixed positive quadratic-order scale for nearly all eligible matches

The previous proof can give actual prime size at a fixed positive power of X and tame order at a fixed positive multiple of (log X)^2, losing an arbitrarily small specified fraction of the factor-height coefficient instead of o(1). Fix a subsequence and a constant M with |B∩[1,X]|≤M log_2 X on that subsequence. For every fixed δ>0 there is κ=κ(C,M,δ)>0 such that on all sufficiently late scales in that subsequence at least
 [2 Σ_(d,ν) Λ(d^(2^ν),K_(d,ν))−δ] log_2 X
 distinct actual matched primes p≤X have p≥X^κ and d_p≥κ' (log X)^2 for some κ'=κ'(C,M,δ)>0. They are matched to eligible actual slots as before, with no repetition across sides or cores.

Indeed preserve the previous rejection of low-order primes through D_0>N, with o(N²) mass, and shared cross-core primes (o(N²) mass). Now discard all remaining primes p≤X with log p<κ_0 N. They number at most M log_2 X=O_M(N); each has at most one occurrence per designated shift and side through N, so their total log mass over all eligible slots is O_C(Mκ_0 N²). Remove all rows up to θN, where θ>0 is a fixed small parameter. Because the finite slot menu and factors per row are fixed, this removes at most C_1 θN+O_C(1) eligible slots. Every remaining slot has log-size at least C_2 θ N for a fixed C_2>0. The discarded mass can spoil at most O_C(Mκ_0 N/θ)+o_C(N) further slots. Choose θ sufficiently small depending only on C and δ, then κ_0≪_C δ θ/(M+1) fixed so both slot losses together are less than δ log_2 X, with room for the o(N) term. The exact factor-height packing gives the asserted count. Each survivor has log p≥κ_0 N≍_C κ_0 log X, hence p≥X^κ for some fixed κ>0, and the pointwise collision estimate d_p≫_C(log p)^2 supplies the claimed positive κ'.

These near-quadratic and fixed-scale variants also apply under the finite-fixed-depth-owner premise of the audited finite-deep-owner theorem: outside the finite exceptional set depths are capped by e−1, so the extra mass computations multiply by at most e−1, and fixed exceptional primes already contribute O(N). More generally they apply on any subsequence with O(N) primes in the *broader* restricted inventory p≤X, actual to a represented row through N, and rank d_p>D_0, even if the rest of the bank is larger. All extra discards are inside that broader inventory; no bound on the narrower rank-selected inventory by itself is substituted. The fixed-scale variant then uses the corresponding inventory upper bound M N instead, with constants also depending on e when appropriate. No global upper bound on Wieferich counts is inferred.
