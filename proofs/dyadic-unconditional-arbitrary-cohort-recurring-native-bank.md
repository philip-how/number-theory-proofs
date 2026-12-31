# Unconditional additive recurring-depth versus high-native bank for arbitrary odd-shift cohorts

This extends the dependent-cohort unconditional \(R+B\) dichotomy in [§8 of the all-scale high-order theorem](dyadic-eventual-powerfree-unconditional-high-order-height-matching.md) to **all fixed finite odd-shift cohorts**, with their full additive primitive-core and 2-primary layer coefficients. It uses the new elementary square-root bound for the actual common divisor of rows from distinct primitive cores; no Corvaja–Zannier, ABC, ERH, bounded-count premise, or finite-depth-owner premise is required. The conclusion is an unconditional count of two disjoint actual prime banks, not an exclusion of a fixed shift.

## 1. Definitions and theorem

Fix a nonempty finite menu \(\mathcal C\) of distinct odd integers \(c>1\), and a fixed \(e\ge2\). Work with their original rows \(2^n+c\) and reciprocal rows \(c2^n+1\), positive exponents. Omit a fixed finite set F of coefficient and polynomial-resultant/index primes used in the existing cyclotomic and split labels. Every good prime here is coprime to the corresponding shift and 2. A prime reaching depth e in a reciprocal row also reaches depth e in some original row, by choosing the negative exponent modulo \(\operatorname{ord}_{p^e}2\). All such positive contacts repeat infinitely often.

Write \(c=d^{2^\nu k}\) uniquely, primitive odd d and k odd, and let \(K_{d,\nu}\) be the odd-exponent menu for that layer. Put
\[
L=\sum_{d,\nu}\Lambda(d^{2^\nu},K_{d,\nu}),\quad
\Lambda(a,K)=(1+\tfrac34\mathbf1_{a\text{ fourth power}})
\sum_{BE\mid k\text{ for some }k\in K}\frac{\varphi(B)}{B\varphi(E)}.
\]
Use the previously checked factor labels and height weights across all these layers, taking one representative of identical same-core reduced labels. At \(T=\log_2 X\), let \(N=\lfloor K_0 T\rfloor\) with fixed \(K_0\) covering every eligible representative exponent, and let
\[
S(X)=2LT+O_{\mathcal C}(1)
\]
be the exact count of distinct eligible factor labels of known integer size \(\le X\) on both sides and all layers. The finite slot pool and coefficient are as in the [elementary additive bank companion](dyadic-elementary-shared-row-gcd-additive-matching.md); each eligible factor has logarithmic size comparable to its represented exponent, and all rows lie through N.

Let \(R(X)\) count all distinct good primes \(p\le X\) reaching depth at least e in some designated original row. There is no assumption about its size. Fix \(0<\delta<1/3\). Put
\[
D=N^{4/3-\delta},\qquad P=N^{2-\delta}.
\]
Let \(B_\delta(X)\) count the good primes \(P<p\le X\) outside the entire R union that occur in at least one eligible represented factor-slot at tame rank \(d_p=\operatorname{ord}_p2>D\). Optionally restrict this count further to primes having at that occurrence, on its fixed shift c, the following directional order condition:
\[
\operatorname{ord}_p(2^a(-c)^b)>
\tfrac14\, N^{1-\delta}/J^{3/2}
\quad\left(0<J=\max(|a|,|b|)\le N^{2/3-\delta}\right)
\tag{1}
\]
for every nonzero integer direction (a,b). All bases here are units modulo p. We prove the stronger version with this extra restriction.

Then unconditionally
\[
\boxed{R(X)+B_\delta(X)\ge
2L\log_2X-O_{\mathcal C,e,\delta}((\log X)^{1-\delta/2}).}
\tag{2}
\]
In particular, if \(e=2\), every B prime is a genuine actual valuation-one W2 prime, ordinary to the shift it hits; its represented positive exponent is its least positive original tame contact or least positive reciprocal (=late original) distance because \(d_p>D>N\). At general e it has a bounded positive depth \(<e\), strictly below the native base-two depth and never lifting to depth e in any designated shift. R and B are disjoint union counts with no duplicate across shifts. The coefficient satisfies \(L\ge|\mathcal C|\).

## 2. Native-depth and low-wild mass for arbitrary actual contacts

At a prime p actual to c, put \(d_p=\operatorname{ord}_p2\),
\(w_p=v_p(2^{d_p}-1)=v_p(2^{p-1}-1)\),
\(s_c(p)=v_p(c^{p-1}-1)\), and \(s=\min(w_p,s_c(p))\). By the prime-to-p torsion reduction in the unit group modulo \(p^s\), the tame relation \(2^n\equiv-c\pmod p\) lifts canonically modulo \(p^s\). If \(s_c(p)<w_p\), every occurrence has exact depth \(s_c(p)\), as seen by raising the unit congruence to \(p-1\) and comparing its first nonzero term; if \(s_c(p)\ge w_p\), all tame occurrences reach depth \(w_p\), and higher wild contact depths are determined by the increasing period \(d_p p^j\) at level \(w_p+j\). These are the native/wild facts used in §8 of the companion. In either case the native contribution per occurrence has at most s layers.

For fixed c and \(D_0\ge1\), the elementary weighted rank-two collision bound is
\[
\sum_{p\text{ actual to }c,\ d_p\le D_0}s\log p\ll_c D_0^{3/2}.
\tag{3}
\]
Indeed \(2,-c\) belong to the same cyclic prime-to-p torsion subgroup modulo \(p^s\) of order \(d_p\): modulo p the latter element is a power of 2, and torsion reduction is injective. A collision among \((1+\lfloor\sqrt{D_0}\rfloor)^2>D_0\) monomials therefore gives \(p^s\) dividing a nonzero rational monomial difference numerator with signed exponents in a box of side \(O(\sqrt{D_0})\). The numerator is nonzero by multiplicative independence of 2 and c (odd c>1). The product of all such numerators has logheight \(O_c(D_0^{3/2})\), proving (3), including valuation weights. Partial summation against \(d_p^{-1}\), counting every tame contact class at most \(N/d_p+1\) times on each side, gives
\[
\text{native mass through N at }d_p\le D_0
\ll_{\mathcal C} N\sqrt{D_0}+D_0^{3/2}.
\tag{4}
\]
Pointwise the same collision argument with \(D_0=d_p\) gives \(\log p\ll_{\mathcal C}\sqrt{d_p}\).

Choose a fixed \(A>4\max r\), where the maximum is over the full exponents \(r=2^\nu k\) in the primitive cores of all menu shifts, and also A>2. For each p choose the first level \(h_p\) for which lifted order \(\operatorname{ord}_{p^{h_p}}2>AN\); it exists by the order formula
\[
\operatorname{ord}_{p^j}2=d_p p^{\max(0,j-w_p)}.
\]
Call an eligible occurrence high-hit if its full depth is at least \(h_p\), and low-hit otherwise. Every wild layer at a low-hit has period \(\le AN\). Such layers, summed over all actual primes and both sides through N, cost
\[
O_{\mathcal C,A}\!\left(N\sum_{p\text{ actual}}\frac{\log p}{d_p(p-1)}\right)=O_{\mathcal C,A}(N).
\tag{5}
\]
To verify this, a wild layer at depth \(w_p+j\) with \(j\ge1\) has period \(d_pp^j\le AN\) and therefore at most \(N/(d_pp^j)+1\le(1+A)N/(d_pp^j)\) hits per shift and side. Sum the geometric tail, then use \(\log p\ll\sqrt{d_p}\) to dominate the series by a fixed multiple of \(\sum_{p\ {\rm prime}}1/(p\log p)<\infty\), which follows from the elementary Chebyshev dyadic prime-count bound. If \(d_p>AN\), then \(h_p=1\) and no low-hit exists. Fixed F primes in full rows contribute O(N) aggregate valuation mass by the lifted period sum over j through O(N) possible levels, independently of the rest of the bank.

## 3. Deleting recurrent high-hit labels once globally

For a fixed good p with a high-hit, there is at most one distinct eligible high-hit label in any given primitive core across both sides and all its power layers. At the common crossing modulus \(p^{h_p}\), the exact signed ratio argument for common-core rows uses \(\operatorname{ord}_{p^{h_p}}2>AN\): for two shifted rows in that core their signed exponents and full power exponents satisfy the doubled difference or sum divisibility; any nonzero such quantity has magnitude at most \(4(\max r)N<AN\). Hence opposite sides are impossible, and same-side rows must have identical normalized ratio. At identical ratio the canonical cyclotomic index separation in distinct layers and within a layer follows already modulo p (outside fixed index primes), and split pieces have fixed resultant. These are exactly the previous core label checks, now at the actual lifted crossing modulus. Thus each p has at most a fixed number of high-hit labels globally, one per primitive core.

For each distinct p counted by R(X), if it has any high-hit eligible labels, choose one with **maximum full valuation** \(v_{\max}\) and delete that label. Delete at most one label per p, so this costs at most \(R(X)\) labels even if labels are marked repeatedly by different p. Every remaining high-hit occurrence of this p must lie in another primitive core, since same-core high-hit labels were unique. Both its represented row and the chosen maximum-depth row lie through N, and their common divisor contains \(p^v\), where v is the remaining full valuation. The new elementary actual gcd lemma gives
\[
v\log p\le \log\gcd(R_{\rm chosen\ row},R_{\rm remaining\ row})
\ll_{\mathcal C}\sqrt N.
\tag{6}
\]
The lemma is for the entire integer gcd, so it does not assume the remaining contact has valuation one, or that native and lifted ranks coincide. Consequently, after removing these at most R(X) labels, the total mass of all remaining high-hit occurrences of R primes is
\[
O_{\mathcal C}(R(X)\sqrt N).
\tag{7}
\]
All remaining **low-hit** occurrences of R primes have \(d_p\le AN<D\) for sufficiently large N, so their native mass is controlled by (4) and wild mass by (5).

This selection is made over all eligible labels before any mass pruning. The maximum-depth label is genuinely a represented integer factor; its containing row has full valuation at least that depth (outside F it is equal). If another R prime also marks that label, we still have the same chosen row for applying (6). No prime \(p>X\) can occur in the eligible label pool. This is why charging one maximum-depth hit per R prime suffices even across unrelated cores.

## 4. Nonrecurrent high-native bank and effective additive coefficient

After the R-label deletion, discard all remaining R occurrences: their high mass is (7), and low native/wild mass is covered above. For non-R primes every actual positive depth is between 1 and e−1 and strictly below w_p; otherwise either a bounded depth at least e or an unbounded lift reaches depth e, contradicting nonmembership in R. Thus these primes are W2. Discard all occurrences of non-R primes with \(d_p\le D\). Together with the native/wild low mass of R, (4)–(5) and the fixed F cost bound this low-order pruning by \(O(N^{2-3\delta/2})\), plus the high-R cost (7).

For the remaining non-R primes \(d_p>D>N\), each p occurs at most once per side and shift, and at bounded valuation. Discard those with \(p\le P=N^{2-\delta}\); their total occurrence mass is \(O_{\mathcal C,e}(\sum_{p\le P}\log p)=O(P)\) by Chebyshev. For the optional direction condition (1), group nonzero directions into boxes of dyadic size \(H\le2N^{2/3-\delta}\). For a box use the absolute nonzero integer numerators of \((2^a(-c)^b)^t-1\) for \(|a|,|b|\le H\), not both zero, and \(1\le t\le\lfloor N^{1-\delta}/H^{3/2}\rfloor\). Their total logheight is \(O_c(H^3(N^{1-\delta}/H^{3/2})^2)=O_c(N^{2-2\delta})\). Outside F, a prime failing (1) in its particular shift divides at least one such numerator in the least covering dyadic box \(J\le H<2J\), since \(1/4<2^{-3/2}\) and the t cutoff at the largest scale tends to infinity. The per-prime valuation is capped by e−1 and high rank makes occurrences private within each side and shift, so the discarded mass over the \(O(\log N)\) boxes and fixed menu is \(O_{\mathcal C,e,\delta}(N^{2-\delta})\). The nonzero numerators follow from multiplicative independence of 2 and odd c. Thus after these additional prunings, the surviving primes are counted by \(B_\delta(X)\).

Every surviving B prime shared between eligible factors from different primitive cores has \(\log p\ll_{\mathcal C}\sqrt N\) by the elementary gcd bound; each occurs in O_{\mathcal C}(1) slots at bounded depth. Remove all such shared primes, at aggregate cost \(O_{\mathcal C,e}(B_\delta(X)\sqrt N)\). The remaining B primes are disjoint across all distinct eligible labels by the exact same-core high-order checks and this cross-core pruning.

If \(R(X)+B_\delta(X)\ge S(X)\), (2) holds already. Otherwise both counts are O_{\mathcal C}(N). Hence the total discarded mass on all nondeleted labels is
\[
O_{\mathcal C,e,\delta}\left(N^{2-\delta}+
(R(X)+B_\delta(X))\sqrt N\right)=O(N^{2-\delta}),
\]
because \(0<\delta<1/3\). Remove additionally the \(O(N^{1-\delta/2})\) eligible slots whose row exponents are at most \(N^{1-\delta/2}\). Every remaining eligible factor has logheight \(\gg_{\mathcal C}N^{1-\delta/2}\); a slot with no surviving B prime charges its full mass to the discarded bound. Thus at most \(O_{\mathcal C,e,\delta}(N^{1-\delta/2})\) additional slots lack a surviving prime. The other at least \(S(X)-R(X)-O(N^{1-\delta/2})\) labels contain a distinct B prime each. This yields (2) for all X.

**Scope and overlap.** Earlier §8 proves essentially this native/wild pruning for one shift or a dependent odd-power menu. The new maximum-depth R-label argument and full common-divisor square-root estimate make the same count additive over *all* primitive cores and 2-primary exponent layers, without charging a recurrent prime once per core and without assuming a global logarithmic bank bound. The prior independent-cohort heavy tradeoff uses Corvaja–Zannier for superquadratic order at heavy lifted contacts; this new theorem asks only for the polynomial-rank, high-height, directional **nonrecurring** B bank, and is a different effective all-scale count. Neither original fixed-shift squarefree infinitude nor fixed-shift eventual-good exclusion is established here.
