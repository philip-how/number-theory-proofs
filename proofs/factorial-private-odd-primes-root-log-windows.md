# Globally private odd-valuation primes in density-one factorial windows of root-logarithmic width

1 January 2027,  Unconditional, based on the previously checked structured rough quadratic kernel packing and polynomial-shift common-class Gram bounds. This increases the earlier abc-free window width in factorial-untwisted-power-class-separation.md from order sqrt(log X/loglog X) to order sqrt(log X). Unlike rank/Hall results, every retained prime is private against the whole selected block. No arbitrary square owner exclusion.

## 1. Uniform structured kernel escape, including polynomial signed moving shifts

Fix B>0. Put L=log X, l=loglog X, Ψ=L²/l. For X≤n≤3X and 0<|c|≤(3X)^B, write n!+c=D z²>0 with D>0 squarefree (z positive integer), and let S be the signed squarefree core of cD. Let b>0, λ>0 with

    2 b log 2 + λ < 1.

Except for O_{b,λ,B,ε}(X^{2b log 2+λ+ε}) labels (n,c), it is impossible simultaneously that

    |S|≤exp(bL²),    every prime q|S satisfies q≤exp(λΨ).           (1)

Here one may apply the count in two dyads to cover [X,3X]; constant-scale changes of L,l,Ψ are absorbed by arbitrarily small fixed slack in b,λ and ε. More precisely, the exponent inequality with ε holds by proving the bound at X and 2X with enlarged b,λ by arbitrarily small fixed amounts as needed.

This is the extension to polynomial moving signed shifts of the character packing in **factorial-rough-quadratic-kernels.md**, section "Density-one restriction at log-squared kernel height". We give the exact changes to check, rather than assuming positive squarefree shift normalization. The common signed character and normalized-label counting are as in **factorial-squares-polylogarithmic-count.md**, sections "Arbitrary fixed polynomial width" and "An explicit exponent from Burgess packing".

For y=floor(X/(log X)^3), v_q(n!) exceeds v_q(c) by at least three uniformly at every prime q≤y, since q≤sqrt X gives v_q(n!)≫sqrt X, and q>sqrt X gives v_q(c)≤2B+O(1) and floor(n/q)≥log³ X. The same margin at 2 follows immediately. Consequently the valuation equality v_q(c)=v_q(D)+2v_q(z) holds and the resulting local signed kernel S is a unit quadratic residue modulo q (and S≡1 mod8). Thus every prime dividing |S| exceeds y, and χ_S is identically 1 on the y-smooth positive integers. Include S=1 as principal. For S≠1 it is a primitive quadratic character of odd squarefree signed fundamental discriminant S.

Run the cited rough-kernel packing with this prime cutoff y in place of X. Choose
    a0∈(2b log 2+λ,1),   M=floor exp(a0 Ψ),    V=exp(bL²).
The smooth test set of integers ≤M and y-smooth has size T=M X^{-a0+o(1)} by Hildebrand and Dickman, because log y=(1-o(1))L. For distinct S,S', the product character is the nonprincipal primitive signed quadratic character with absolute conductor D0=|SS'|/g², g=gcd(|S|,|S'|), times 1_(m,g)=1. Omitting the latter costs at most
    M Σ_{q|g}1/q + ω(g)
    ≤ M·O(log V/(y log y)) + O(log V/log y)
    = M X^{-1+o(1)} = o(T).
All primes of D0 exceed y and lie below exp(λΨ); D0≤V².

Choose γ>λ/a0 and σ>0 with 2b log2<a0(1-σ-γ), then γ<β<1. These choices are possible by the strict a0 inequality. The small-conductor case D0≤M^β uses Pólya–Vinogradov exactly as before. Otherwise the greedy final modulus R lies between M^(β-γ) and M^β, and the coprime other blocks number k≤(2b/(a0(1-σ-γ))+o(1))l, so 2^k≤L^(1-ξ) for fixed ξ>0. All shift lengths from Cochrane–Granville–Zheng Proposition 7 are ≥M^(2σ/3+o(1)). The terminal polynomial nonsquare argument, distinct-shift-pair averaging and Weil bound in the cited proof are independent of the actual small prime cutoff apart from the following two estimates:
    product_{q|R}(1+k/sqrt q)=1+o(1),
    O(2^k+1)^ω(R)=R^{o(1)}.
Both still hold uniformly since q>y=X^(1-o(1)), ω(R)≤log R/log y and k=O(l). Hence the normalized original nonprincipal character sum is O((k+1)exp(-c L^(1+ξ)/l))=o(T/M), just as in the cited proof. This accounts for both signs of S and S': any product still has odd squarefree fundamental discriminant, character values real; no change to the finite-field polynomial calculation at its odd prime factors.

The same Cauchy/Gram character packing therefore gives at most (1+o(1))M/T=X^{a0+o(1)} distinct signed classes S in (1). Let a0 decrease to 2b log2+λ with fixed small slack. For each S, the cited moving polynomial-width common-class Gram estimate is O_B(log² X) labels: take one representative per normalized value n!/c, compare Y_i=D_i z_i using S and D_i c_i=S m_i², and use the common split prime 2 to bound O(log X) labels per O(X/log X) short window. All losses O_B(log X)+O(log|S|) are o(X); log|S| in fact O_B(log X)+log D but (1) supplies O(L²)=o(X). The same nonvanishing proof uses logarithmic error O(H logX+log|c_i|+log D_i); if necessary note D_i≤|c_i||S|≤exp(O(L²)) because c_i D_i has kernel S and D_i squarefree. Thus the losses are O_B(L²)=o(X), and the proof carries over unchanged with absolute window constant sufficiently small. A normalized value repeats at most B+O(1) times since different indices a gap h apart change factorial by ≥X^h, while |c_i|≤(3X)^B. Overall the number in (1) has the asserted exponent.

This uses the existing CGZ differencing argument without any unproved smooth-modulus extension. Primary references pinned in factorial-rough-quadratic-kernels.md: Cochrane–Granville–Zheng arXiv:2601.10927 Proposition 7 and Lemmas 5,7; Hildebrand smooth-number estimate DOI 10.1016/0022-314X(86)90013-2. The previous character packing is reproduced sufficiently to identify every dependence on the changed roughness cutoff.

## 2. Actual private-prime consequence throughout a whole block

Fix integer m≥1, real B>0 and h>0 with

    h < 1/sqrt(log 2).

Let H=floor(h sqrt(L/m)). For all but O(X^{1-δ}) base integers x∈[X,2X], for some fixed δ>0 depending on h,m,B (and if desired on slack), the following holds. Take any selection of at most m distinct labels (n,c) per row n∈[x,x+H], each 0<|c|≤n^B, and require pairwise distinct normalized shifts c/n!. Every selected actual value N=n!+c has genuine globally private odd-valuation primes above x+H: each such prime divides no other selected actual value, and their product has logarithm at least κ Ψ for some fixed κ>0 depending only on the strict parameters. In particular their untwisted squareclasses are fully independent; one may delete any set of prime coordinates of total logarithmic weight below κ Ψ and they still are fully independent modulo squares. If each selected label has the isolated exact-square profile (all repeated-prime depths even), each private odd-valuation prime is actually of valuation exactly one. No such singleton profile is required to establish the parity statement itself.

Choose h²/2<b<1/(2 log 2) and λ>0 small so 2b log2+λ<1. Choose ε in §1 small to retain exponent <1; the number of starts whose whole H-window contains any bad label from (1) is at most (H+1) times the bad label count, hence O(X^(1-δ)) after slight decrease of δ. This is uniform over ALL polynomial shifts, not merely a fixed menu.

For any selected good label N, let D=sf(N) and S=sf_signed(cD) as above. If |S|>exp(bL²), then log D≥log|S|−log|c|>bL²−O_B(L). Otherwise (1) fails because some q|S has q>exp(λΨ). This q cannot divide c (polynomial height), hence q|D and has odd valuation in N. Moreover it is itself private against the entire selected block, since any pair of distinct normalized labels (i,c_i),(j,c_j), i≤j, satisfies

    gcd(i!+c_i,j!+c_j) | c_j−R c_i ≠0,  R=j!/i!,
    log |c_j−R c_i| ≤ (j−i)log(3X)+O_B(L).

The maximal right side O_B((H+1)L)=O(L^(3/2)) is o(Ψ); q>exp(λΨ) cannot divide it. Clearly q>x+H.

For the other case log D>bL²−O_B(L), discard all primes dividing any other selected label. Their lost log weight is no more than the sum of the pair gcd logs, and for the row i=x+r, 0≤r≤H, this is bounded by
    m log(3X) Σ_(j=x)^(x+H)|j−i| + O_B(m(H+1)L)
    ≤ (m/2) H(H+1) log(3X)+O_B(m(H+1)L)
    = (h²/2+o(1))L².
The same-row distinct shift case is included (R=1). The remaining primes still carry odd valuations. In both cases additionally discard primes ≤x+H. A prime ≤i dividing N divides c, costing at most log|c|=O_B(L). All primes in (i,x+H] have total log weight trivially at most H log(3X)=O(L^(3/2)); these costs are o(L²). Hence the remaining genuinely private log mass is at least (b−h²/2−o(1))L², much greater than Ψ. In the big-prime case private log mass was already >λΨ. Take e.g. κ=λ/2 for large X.

The independence claim follows directly from a private coordinate for each label. Exact-once under even repeated-depth profile follows because odd positive valuation cannot then exceed one. In particular any actual singleton p² owner necessarily has a distinct private exterior simple prime in every such selected good block, without any bound on p's height; if all block labels are singleton profiles, the primes belong to their actual simple cofactors and are globally distinct.

## 3. Scope and possible extensions

The previous abc-free bound in **factorial-untwisted-power-class-separation.md**, section local untwisted parity independence without abc, has H<2 sqrt(L/(m l)); the present structured-kernel split improves this by a factor asymptotic to a constant times sqrt(l). Conditional/effective-ABC larger sqrt X blocks in that file are not used. Existing smooth-edge rank in factorial-odd-prime-logarithmic-distance.md gives a much larger rank window but counts good rows or Hall matchings, not an individually private prime for EVERY selected label against the complete local block; thus it does not imply this uniform all-label privacy.

The same proof applies to rows spaced by an integer s≥1: if the whole span W grows and each row spacing is ≥s on an arithmetic progression of ≤W/s+1 labels, pair cost ≤m W(W+s)L/(2s)+O_B(m(W/s+1)L). In particular W≈h sqrt(sL/m) is allowed whenever s=o(W), W L=o(Ψ), and the number of candidate starts/offsets is polylogarithmic (so the density-one exceptional-window union remains negligible). The primary theorem above is consecutive-row, avoiding any need to track uniform s. These restrictions make the large-prime case automatically private. No implication that any row lacks a repeated owner, or that a fixed shift is squarefree infinitely often.

## 4. Growing shift palettes and arbitrary log-sized one-row menus

All exceptional-row estimates of §1 are independent of m and H. Thus the main theorem §2 actually holds for any integer-valued m=m(X)≥1 with m=o(L), and H=floor(h sqrt(L/m)), with the same fixed strict h,B and exception exponent δ. Indeed H→∞, mH²≤h²L, and the pair-gcd error O_B(m(H+1)L)+O(mHL) in the rounded quadratic sum is o(L²) because m(H+1)=O(sqrt(mL)+m)=o(L). The maximal individual pair determinant still has log O_B((H+1)L)=O(L^(3/2))=o(Ψ), and the exceptional window union still costs only O(sqrt L). The entire selected block may therefore carry a growing palette of polynomial shifts, with total private-label capacity of order sqrt(mL), including palettes as close to order L as desired up to a slowly diverging divisor. This is an all-label private prime statement, not just rank in a preselected shift pattern.

One can also take H=0 and up to m≤θ L shifts at a single good row n, for fixed θ>0 with Bθ<b<1/(2log2) (if B=0 the polynomial-height menu is fixed). Each same-row determinant is a nonzero difference of shifts, of log≤B L+O_B(1), so the total pair budget per selected label is ≤(Bθ+o(1))L². The big-prime case is automatically private and the large-kernel case has positive remaining log mass as before. This gives genuine private odd-valuations for arbitrary menus of floor(θ log X) polynomial shifts spanning the whole allowed polynomial range, not necessarily contained in a short interval or consecutive progression. The earlier short shift-interval result is stronger in count for its structured menus and is not replaced.
