# Actual prime-height budgets for native Wieferich owners and sharper effective capacity

*AI-assisted partial result for genuine fixed shifts. Sections 1–2 give unconditional actual-prefix restrictions with the actual prime heights, not a hypothesized norm inventory. Section 3 strengthens the native Wieferich count and distinct-order growth alternatives using the explicitly named, independently checked rational abc theorem. No reciprocal convergence assumption is made. These are necessary restrictions on hypothetical eventual-bad covers with sublinear actual prefix-owner subsequences, not a fixed-shift squarefree-infinitude proof.*

## 1. Setup and actual weighted inventories

Fix integers \(b\ge2,\ c\ne0,\ (b,c)=1\), and a squarefree seed \(b^{n_0}+c\) in absolute value, \(n_0\ge1\). Put
\[
 A=-c,\quad B=b^{n_0},\quad u=A/B,\quad h_*=\log\max(|A|,B)>0 .
\]
Thus \(A,B\) are nonzero coprime integers with unequal absolute values. Every owner (prime with at least one actual square contact \(p^2\mid b^n+c\)) is coprime to \(AB\); define
\[
 d_p=\operatorname{ord}_p u,\quad q_p=\operatorname{ord}_{p^2}u>1,\quad
 m_p=\operatorname{ord}_{p^2}b,\quad s_H(p)=m_p/\gcd(m_p,H).
\]
The strict inequality follows from the squarefree seed. An odd prime is native ordinary for \(b\) if \(m_p=p\operatorname{ord}_p b\), native Wieferich otherwise. Let \(C(N)\) count distinct actual owners by \(N\), \(\mathcal W(N)\) be the actual native Wieferich owners by \(N\), \(R(N)=|\mathcal W(N)|\), \(\mathcal D(N)=\{q_p:p\in\mathcal W(N)\}\), and \(K(N)=|\mathcal D(N)|\). Let \(\mathcal O(N)\) be the ordinary but target-Wieferich owners by \(N\), i.e. odd native ordinary owners with \(q_p=d_p\). These names and the following phase counting facts are from the [preceding all-integer privacy theorem](dyadic-all-integer-privacy-growth-alternative.md) and [actual descent and augmented inventory theorem](dyadic-actual-descent-augmented-owner-inventory.md).

Work on arbitrary increasing prefix endpoints with
\[
                        B_N'=\frac{N}{1+C(N)}\longrightarrow\infty,\qquad
                        L=\log B_N'.                               \tag{1}
\]
For anchored rows \(n=n_0+Hm\), \(1\le m\le M=\lfloor(N-n_0)/H\rfloor\), actual contacts have \(q_p\mid s_H(p)\) and form at most one class modulo \(s_H(p)\). Any fixed \(\tau<1\) with \(\log H\le\tau L\) ensures \(M\to\infty\) and \(C(N)/M=o(1)\). If the shift is eventually nonsquarefree, the proportion \(D/M\) of bad rows in this prefix tends to one. A canonical anchor for \(Y\ge2\), supported on primes at most \(Y\) and containing \(\operatorname{ord}_{p^2}b\) for every \(p\le Y\) coprime to \(b\), has log cost \(O(Y)\); for example use \(\prod_{\ell\le Y}\ell^{\lceil2\log Y/\log\ell\rceil}\). It screens all primes at most \(Y\) by the seed.

Every ordinary compatible owner with \(p\nmid H\) has \(p d_p\mid s_H(p)\), and so does every compatible owner with \(q_p=p d_p\) irrespective of \(H\). The elementary reciprocal tail
\[
                       S_u(Y)=\sum_{p>Y,\ p\nmid AB}1/(p d_p)
                                      \ll 1/(\sqrt Y\log(2Y))
\]
bounds their combined reciprocal phase contribution after screening \(p\le Y\). Each actual prime contributes at most one extra integer rounding term, including private periods \(s_H(p)>M\), so the total rounding/private contribution is at most \(C(N)/M\). These inequalities count genuine square contacts and put no upper bound on prime heights.

### A height threshold at any target-Wieferich owner

Every actual native Wieferich owner has \(q_p=d_p\). Every prime with \(q_p=d_p=q>1\), whether native Wieferich or ordinary, satisfies \(q\mid p-1\) and \(p^2\mid\Phi_q(A,B)\), where \(\Phi_q\) is the homogeneous cyclotomic polynomial: the exact order modulo \(p\) excludes every lower divisor factor of \(A^q-B^q\), while the exact order modulo \(p^2\) gives divisibility by \(p^2\). If such an owner is compatible with the anchor and \(\ell\mid q\) is prime, then \(\ell\ne p\) and \(q\mid s_H(p)\). Consequently \(\ell^k\mid H\) forces \(q\ell^k\mid p-1\) (the \(\ell\)-valuation is entirely in the tame part of \(m_p\)). In particular
\[
                       \log p\ge \log q+k\log\ell .                 \tag{2}
\]

Take any finite **actual** subset of primes \(p\) with \(q_p=d_p\) by the endpoint \(N\). Give each a nonnegative weight \(w_p\) and assign it to one prime divisor \(\ell(p)\mid q_p\). Put \(a_\ell=\sum_{p:\ell(p)=\ell} w_p\log p\) for nonzero groups and \(J=\sum_\ell\sqrt{a_\ell}\). Ignore zero weights. For a desired \(0<\delta<1\), set \(T_\ell=J\sqrt{a_\ell}/\delta\) and augment the anchor by powers \(\ell^{k_\ell}\) with
\[
 k_\ell=\left\lceil
    \frac{(T_\ell-\min_{p:\ell(p)=\ell,\ w_p>0}\log q_p)_+}{\log\ell}
       \right\rceil .
\]
Then \(k_\ell\log\ell\le T_\ell\), and (2) ensures \(\log p\ge T_\ell\) for every compatible member of the group. Thus
\[
        \sum_{\text{compatible assigned }p} w_p\le
                      \sum_\ell a_\ell/T_\ell=\delta,\qquad
        \sum_\ell k_\ell\log\ell\le J^2/\delta .                     \tag{3}
\]
The empty positive-weight inventory needs no factors and has zero weight. This is an exact actual weighted-height budget; in particular no norm upper bound for its weights is needed. Further multiplying the anchor preserves the capacity bounds.

For each native Wieferich target order define the actual weight
\[
              A_N(q)=\frac1q\sum_{\substack{p\in\mathcal W(N)\\q_p=q}}\log p .
\]
For an assignment \(\sigma(q)\mid q\) of prime divisors to the native order set define
\[
       J^{\rm ht}_\sigma=\sum_\ell\sqrt{\sum_{q:\sigma(q)=\ell}A_N(q)},\qquad
       B_\sigma=|\{\sigma(q):q\in\mathcal D(N)\}\cap\mathcal O(N)|.   \tag{4}
\]
The latter is the number of distinct selected native roots which are themselves actual ordinary target-Wieferich primes in the prefix, not the count of arbitrary prime factors.

For reference, (3) also strengthens the actual path budget (16)–(17) of the preceding note. Retain any subset \(\mathcal D'\subseteq\mathcal D(N)\) whose omitted actual reciprocal weight \(\sum_{q\notin\mathcal D'}\#\{p\in\mathcal W(N):q_p=q\}/q\le\eta\). Choose a divisor assignment on \(\mathcal D'\) and let \(J^{\rm ht}(\mathcal D',\sigma)\) use the actual weights \(A_N(q)\) on that subset. Let \(P_N(\mathcal D',\sigma)\) be the sum of the actual shortest ordinary target-Wieferich path screening costs of its assigned roots (or the minimum forest cost from that note), taking the base cutoff \(\max(3,\lfloor L^{1/4}\rfloor)\). Then eventual badness requires
\[
 \liminf\frac1L
    \min_{\mathcal D',\sigma}\left\{\frac{J^{\rm ht}(\mathcal D',\sigma)^2}
                                         {1-\eta}
                                  +P_N(\mathcal D',\sigma)\right\}\ge1 . \tag{5}
\]
Indeed a fixed slack below one on a subsequence permits choosing \(\delta<1-\eta\) sufficiently close to \(1-\eta\), and (3) with weights \(1/q_p\) for the retained native primes, followed by the actual path screening. The retained reciprocal weight is at most \(\delta\), omitted mass at most \(\eta\), ordinary tail \(o(1)\), and log anchor cost at most the expression with \(1/\delta\) in place of \(1/(1-\eta)\), plus \(o(L)\) from the base cutoff. Thus \(D/M\le\delta+\eta+o(1)<1\), a contradiction. This uses actual weighted prime heights in place of the earlier universal cyclotomic norm capacity, with no norm-correction term.

## 2. Unconditional augmented actual-height forcing

We first record a universal capacity used only for bounding the cost of adding the exceptional ordinary-root orders. For each integer \(q\ge2\), put
\[
  {\cal C}(q)=\min\left\{
       \tfrac12\log|\Phi_q(A,B)|,\ 
       \log\frac{|A^q-B^q|}{\operatorname{rad}(|A^q-B^q|)}
                    \right\}.                                     \tag{6}
\]
Use \(\operatorname{rad}(1)=1\); all the integers are nonzero. This is an exact nonnegative bound on the sum of \(\log p\) over **all** primes with \(q_p=d_p=q\): their squares divide both the norm and \(A^q-B^q\). No actual contact with the fixed shift is needed to upper-bound the capacity, so it applies in particular to any finite actual owner subset. Unconditionally
\[
                             {\cal C}(q)\le(h_*/2)\varphi(q)+O_{A,B}(1),
                                                                      \tag{7}
\]
by the uniform homogeneous cyclotomic norm formula. In applications below the exact mass of native primes is kept, not replaced by (7).

**Actual-height tradeoff.** If the fixed shift is eventually nonsquarefree, then for every subsequence (1), every sequence of native-order assignments, and every fixed \(0<\eta<1\),
\[
 \boxed{\displaystyle
   \liminf\left[
        \frac{J^{\rm ht}_\sigma}{\sqrt L}
       +\frac{4\sqrt{h_*/2}}{3\eta}\,
           \frac{B_\sigma}{\sqrt L\log L}
          \right]\ \ge\ \sqrt{1-\eta}.}                             \tag{8}
\]

**Proof.** Suppose the expression is bounded strictly below the proposed constant along a further subsequence. Extract limits of its two nonnegative normalized quantities \(J^{\rm ht}_\sigma/\sqrt L\to j\) and \(B_\sigma/(\sqrt L\log L)\to\beta\). Set \(U=\max(3,\lceil B_\sigma/\eta+L^{1/4}\rceil)\) and use a canonical base anchor for cutoff \(U\), log cost \(O(U)=o(L)\).

Construct an augmented weighted inventory of distinct **actual primes**. Every native Wieferich prime by \(N\) receives weight \(w_p=1/q_p\), assigned to its native order's prime \(\sigma(q_p)\). Every selected root in \(\mathcal O(N)\) with \(q_p\le U\) receives weight \(w_p=(1/q_p-1/U)_+\), assigned to the least prime divisor of \(q_p\). These two prime sets are disjoint, even when their orders coincide. In that case the two sets may be assigned to different prime divisors of their common order; both assignments are legitimate in (3), which is a prime-weight construction and does not require a common assignment for equal orders across the two classes. The new roots from the ordinary subset are at most \(U\), hence screened by the base anchor. Roots with zero weight need no factors. Any target-Wieferich ordinary prime dividing the final anchor outside the base cutoff must therefore be one of the original selected native roots.

By (3), we can bound the compatible total weight of this augmented inventory by \(\delta\) at log anchor cost \(J_{\rm aug}^2/\delta\) in addition to the base. Square-root subadditivity gives \(J_{\rm aug}\le J^{\rm ht}_\sigma+J_{\rm add}\). For the ordinary roots, group actual \(\sum w_p\log p\) by the least prime \(\ell\mid q\). Their mass is upper-bounded using the universal capacity (6)–(7):
\[
  J_{\rm add}\le
     \sum_{\ell\le U\ {\rm prime}}
       \sqrt{\sum_{\substack{2\le q\le U\\P^-(q)=\ell}}
                               {\cal C}(q)(1/q-1/U)}
      \le (2/3+o(1))\,\sqrt{h_*/2}\,\frac{U}{\log U}.                \tag{9}
\]
Here \(P^-(q)\) is the least prime divisor. For \(\ell\le\sqrt U\), the inner sum is \(O(U/\ell)\) from (7), so the total of these groups is \(O(U^{3/4})\), negligible. For prime \(\ell>\sqrt U\), the sole order in the group is \(q=\ell\), and the inner weight is at most \((h_*/2+o(1))(1-\ell/U)\) by (7). The prime number theorem and bounded Riemann sums give the integral \(\int_0^1\sqrt{1-t}\,dt=2/3\). Thus (9) follows. This estimates a universal upper bound only for the additional low-root primes; the native inventory remains weighted by its actual heights.

If \(\beta>0\), then \(U\sim(\beta/\eta)\sqrt L\log L\), \(\log U\sim\tfrac12\log L\). If \(\beta=0\), then \(U=o(\sqrt L\log L)\) and \(U\ge L^{1/4}\), so \(U/(\sqrt L\log U)\to0\). In both cases (9) yields
\[
           \limsup J_{\rm aug}/\sqrt L
                  \le j+\frac{4\sqrt{h_*/2}}{3\eta}\beta
                  <\sqrt{1-\eta}.
\]
Choose fixed \(0<\delta<1-\eta\) close enough to \(1-\eta\) to preserve this strict quadratic slack, and use the anchor from (3). Its log cost is \(O(U)+J_{\rm aug}^2/\delta\le\tau L\) eventually for some fixed \(\tau<1\).

For square-owner counting, native Wieferich primes have full weight \(1/q_p\) in (3). Exceptional ordinary target-Wieferich roots \(p>U\) have reciprocal contribution at most their assigned excess weight plus \(1/U\), with zero assigned weight when \(q_p>U\). This extra cost is at most \(B_\sigma/U\le\eta\). Every other compatible ordinary owner has \(p d_p\mid s_H(p)\), because either \(p\nmid H\) or \(q_p=p d_p\); outside the base cutoff all anchor primes not among native roots were added at primes at most \(U\), which are already screened. Thus (3) and the actual phase count give
\[
                   D/M\le S_u(U)+\delta+\eta+C(N)/M
                                       =\delta+\eta+o(1)<1 ,
\]
contradicting eventual badness. \(\square\)

For example let a prime set of cardinality \(r_N=o(\sqrt L\log L)\) hit every native target order in \(\mathcal D(N)\), allowing the prime identities to vary with \(N\). Assign each order to one of those primes. Then \(B_\sigma\le r_N\), and Cauchy–Schwarz gives \((J^{\rm ht}_\sigma)^2\le r_N\sum_{p\in\mathcal W(N)}\log p/q_p\). Taking fixed \(\eta\downarrow0\) in (8) gives the unconditional **actual weighted prime-height mass** restriction
\[
            \boxed{\displaystyle\liminf
                      \frac{r_N\sum_{p\in\mathcal W(N)}\log p/q_p}{L}
                                           \ge1 .}                  \tag{10}
\]
This strengthens the earlier norm-capacity transversal bound \(r_N\sum_{q\in\mathcal D(N)}\varphi(q)/q\) by keeping the actual mass; it can be much smaller than the universal norm upper bound. Likewise if a sequence of native assignments has \(J^{\rm ht}_\sigma=o(\sqrt L)\), optimizing (8) at \(\eta=2/3\) gives \(B_\sigma/(\sqrt L\log L)\) liminf at least \(1/\sqrt{6h_*}\), an actual ordinary target-Wieferich root linkage as before but with a weaker, actual-weight low-diversity premise. None of these implies that such a deficiency occurs.

## 3. Sharper effective capacity from the independently checked rational abc inequality

The following strengthens the scales under the exact checked effective abc input, without an assumption on Wieferich reciprocal convergence. Define \(L_2(x)=\log\log x\) for sufficiently large \(x\); below a fixed positive threshold use an arbitrary positive truncation. Put
\[
                           \alpha_*=12(\log2)h_* .
\]
We use the [independently verified rational abc statement of Alpöge–Anonymous–Claude](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), as recorded in [the verifier's report, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/). The precise statement and threshold optimization are the same as in the earlier [explicit signed-depth rank bound](shifted-powers-explicit-abc-signed-depth-ranks.md): for each nonnegative integer \(j\), rational abc holds with exponent increment \(1/(j+1)\) and constant \(K_j=T_3(12j+90)\), \(T_0(x)=x,T_{i+1}(x)=2^{T_i(x)}\). For a primitive positive additive triple of log largest entry \(H\to\infty\), choose \(j=L_2(H)/(12\log2)+O(1)\) as the largest integer with \(\log K_j\le\sqrt H\). Dividing the log abc inequality by \(1+1/(j+1)\) gives log radical at least
\[
                       H-(12\log2+o(1))H/L_2(H).
\]
This uses the exact named all-\(j\) primitive-triple theorem, not any stronger bound. For the coprime fixed-support difference/sum \(A^q-B^q\) (arrange signs into a positive additive triple), \(H=h_*q+O(1)\); the other two terms add only the fixed support radical. Thus the second capacity in (6) gives
\[
                     {\cal C}(q)\le(\alpha_*+o(1))\,q/L_2(q)
                                  \quad(q\to\infty).                \tag{11}
\]
The raw bound (7) remains available for all \(q\), including the small ones. The factor in (11) is not halved, because a squared prime contributes \(\log p\), not \(2\log p\), to a radical deficit.

For \(0\le\theta\le1\) and integer \(Q\to\infty\), use weights \(f_{\theta,Q}(q)=1/q\) for \(2\le q\le\theta Q\), \(1/q-1/Q\) for \(\theta Q<q\le Q\), zero otherwise. Then \(1/q\le f_{\theta,Q}(q)+\mathbf1_{\{q>\theta Q\}}/Q\). Let
\[
 J_Q=\sum_{\ell\le Q\ {\rm prime}}\sqrt{
            \sum_{\substack{2\le q\le Q\\P^-(q)=\ell}}
                              {\cal C}(q) f_{\theta,Q}(q)},\quad
 I_\theta=\theta+\frac23(1-\theta)^{3/2}.
\]
By (11) one has the sharper upper estimate
\[
             J_Q\le (I_\theta+o(1))\sqrt{\alpha_*}\,
                       \frac{Q}{\log Q\sqrt{L_2(Q)}}.               \tag{12}
\]
Indeed groups \(\ell\le\sqrt Q\) contribute \(O(Q^{3/4})\) by (7), negligible even on this smaller scale. At \(\ell>\sqrt Q\) the only order with least divisor \(\ell\) is \(q=\ell\). Uniformly there \(L_2(q)\sim L_2(Q)\), so (11) bounds the square-root weights by \(\sqrt{(\alpha_*+o)/L_2(Q)}\) times 1 when \(\ell\le\theta Q\), and \(\sqrt{1-\ell/Q}\) otherwise. The PNT weighted integral gives \(I_\theta\).

### 3.1 Native Wieferich count without reciprocal convergence

Under the checked abc input above and eventual badness, along every subsequence (1),
\[
 \boxed{\displaystyle
      \liminf\frac{R(N)}{\sqrt L\log L\sqrt{L_2(L)}}
                         \ge \frac1{\sqrt{12\alpha_*}}
                          =\frac1{\sqrt{144(\log2)h_*}} .}           \tag{13}
\]
To prove it, choose fixed \(0<\delta,\tau<1\), and
\[
    Q=\lfloor\kappa\sqrt L\log L\sqrt{L_2(L)}\rfloor,\qquad
                     \kappa<\sqrt{\frac{\delta\tau}{4\alpha_*I_\theta^2}} .
\]
For each least-prime group in (12) with weight \(a_\ell\), set \(T_\ell=J_Q\sqrt{a_\ell}/\delta\). Use the standard anchor absorbing all primes up to \(Q\), augmenting the \(\ell\)-powers so that \(k_\ell\log\ell\ge T_\ell\). The total log anchor cost is \(J_Q^2/\delta+O(Q)\): use a maximum with \(2\log Q\) then round up, as in the earlier weighted-anchor proof. For compatible native Wieferich owners with order \(q\le Q\) the height threshold (2) gives \(\log p\ge T_{P^-(q)}\), and their log-height capacity is (6). Thus their weighted order sum \(\sum f_{\theta,Q}(q_p)\le\delta\) exactly. Zero-capacity groups need no extra exponents.

By (12), \(\log Q\sim\tfrac12\log L\), \(L_2(Q)\sim L_2(L)\), and \(Q=o(L)\), the anchor has \(\log H\le\tau L\) eventually. On the anchored prefix ordinary reciprocal contributions are at most \(S_u(Q)=o(1)\). Native Wieferich reciprocal contribution is at most \(\delta+R_\theta(N)/Q\), where \(R_\theta(N)\) counts actual native Wieferich owners with \(q_p>\theta Q\) by \(N\). Including the rounding/private cost gives
\[
              D/M\le S_u(Q)+\delta+R_\theta(N)/Q+C(N)/M.
\]
Eventual badness and \(C(N)/M=o(1)\) force \(R_\theta(N)\ge(1-\delta-o(1))Q\). Take \(\theta=0\), so \(I_0=2/3\) and all native Wieferich primes are counted. Let \(\kappa\) approach the stated upper bound, \(\tau\uparrow1\), and optimize the factor \((1-\delta)\sqrt\delta\) at \(\delta=1/3\). This gives (13), since \((1-1/3)\sqrt{1/3}/(2 I_0)=1/\sqrt{12}\). All parameters are fixed before passing to a liminf. For a threshold on the retained target orders one may also use \(\theta>0\) with its displayed constant.

### 3.2 Actual-height augmented tradeoff at the sharper logarithmic scale

The argument of §2 also sharpens with the checked input: on each subsequence (1), for every assignment and fixed \(0<\eta<1\), eventual badness forces
\[
 \boxed{\displaystyle
       \liminf\left[
        \frac{J^{\rm ht}_\sigma}{\sqrt L}
          +\frac{4\sqrt{\alpha_*}}{3\eta}
                 \frac{B_\sigma}{\sqrt L\log L\sqrt{L_2(L)}}
                   \right]\ge\sqrt{1-\eta}.}                        \tag{14}
\]
Retain the exact actual native height weights (4), and use (11)–(12) with \(\theta=0\) only for the additional ordinary-root weight, so \(J_{\rm add}\le(2/3+o(1))\sqrt{\alpha_*}\,U/(\log U\sqrt{L_2(U)})\). If (14) fails, extract limits \(J^{\rm ht}_\sigma/\sqrt L\to j\), \(B_\sigma/(\sqrt L\log L\sqrt{L_2(L)})\to\beta\) with strict slack. Again set \(U=\max(3,\lceil B_\sigma/\eta+L^{1/4}\rceil)\). Its base anchor cost is \(O(U)=o(L)\). If \(\beta>0\), then \(\log U\sim\tfrac12\log L\), \(L_2(U)\sim L_2(L)\), so \(J_{\rm add}/\sqrt L\) has limsup at most \(4\sqrt{\alpha_*}\beta/(3\eta)\). If \(\beta=0\), the same limiting term is zero, since \(U\ge L^{1/4}\), giving \(\log U\gg\log L\) and \(L_2(U)\gg L_2(L)\), and \(U=o(\sqrt L\log L\sqrt{L_2(L)})\). The actual group capacity (3) and counting proof of (8) now apply unchanged, with reciprocal weights for selected ordinary roots truncated at \(1/U\), so \(D/M\le\delta+\eta+o(1)<1\) for a suitable fixed \(\delta<1-\eta\). This proves (14).

In particular a prime transversal of size \(r_N=o(\sqrt L\log L\sqrt{L_2(L)})\) gives the actual weighted-height condition (10) on the wider allowed transversal scale. If \(J^{\rm ht}_\sigma=o(\sqrt L)\), the same optimization \(\eta=2/3\) forces
\[
                      \liminf\frac{B_\sigma}
                            {\sqrt L\log L\sqrt{L_2(L)}}
                                 \ge1/\sqrt{12\alpha_*},            \tag{15}
\]
a stronger count of actual ordinary target-Wieferich selected roots, not hypothetical prime factors.

### 3.3 Native distinct target orders

Under the checked abc input and eventual nonsquarefreeness, every subsequence (1) satisfies
\[
 \boxed{\displaystyle
                      \liminf\frac{K(N)}{\sqrt{L\,L_2(L)}}
                                       \ge1/\sqrt{\alpha_*}
                                       =1/\sqrt{12(\log2)h_*}.}     \tag{16}
\]
Indeed, for any assignment of \(K\) distinct native orders, the actual-height weight obeys
\[
 J^{\rm ht}_\sigma\le\sum_{q\in\mathcal D(N)}\sqrt{A_N(q)}
        \le\sum_{q\in\mathcal D(N)}\sqrt{{\cal C}(q)/q}
        \le(\sqrt{\alpha_*}+o(1))\,\frac{K}{\sqrt{L_2(K)}} \quad(K\to\infty).
                                                                      \tag{17}
\]
The first inequality is square-root subadditivity, the second uses (6), and the last splits distinct orders \(q\le\sqrt K\) (at most \(\sqrt K\), uniformly bounded individual weights by (7), negligible), and \(q>\sqrt K\), for which (11) applies uniformly and \(L_2(q)\ge L_2(K)+O(1)\). If (16) fails, take a further subsequence with \(K\le\kappa\sqrt{L L_2(L)}\) for fixed \(\kappa<1/\sqrt{\alpha_*}\). When \(K\le L^{1/4}\) the crude bound \(J^{\rm ht}_\sigma=O(K)\) suffices for \(o(\sqrt L)\); otherwise \(L_2(K)\sim L_2(L)\), and (17) gives \(\limsup J^{\rm ht}_\sigma/\sqrt L\le\sqrt{\alpha_*}\kappa\). In both cases \(B_\sigma\le K=o(\sqrt L\log L\sqrt{L_2(L)})\). Choose fixed \(\eta>0\) sufficiently small to contradict (14), proving (16).

Equations (13) and (16) strengthen the earlier elementary native count and distinct-order alternatives by the additional factor \(\sqrt{\log\log L}\), with explicit constants from the named checked abc statement. For example on a power-sublinear owner subsequence \(C(N)\le N^{1-\rho+o(1)}\), fixed \(\rho>0\), they force on the scales \(\sqrt{\log N}\log\log N\sqrt{\log\log\log N}\) and \(\sqrt{\log N\,\log\log\log N}\) lower liminf constants respectively \(\sqrt{\rho/(12\alpha_*)}\) and \(\sqrt{\rho/\alpha_*}\), since \(L\ge(\rho-o(1))\log N\). These implications do not give sublinear \(C(N)\) or an upper bound for actual native Wieferich growth. The arbitrary ordinary full-wild private-owner branch remains uncontrolled.

## 4. Capacity-weighted target diversity and prime transversals

The sharper capacity can also be combined with the native truncation argument, rather than using merely the number of distinct orders. This section uses the same named checked abc input as §3.

First, for any prime transversal of size \(r_N=o(\sqrt L\log L\sqrt{L_2(L)})\) hitting every native order, (10) in its enhanced-scale version from (14) gives
\[
                   \liminf\frac{r_N\sum_{p\in\mathcal W(N)}\log p/q_p}{L}
                                \ge1.
\]
Since (11) bounds each distinct order's actual mass by \((\alpha_*+o(1))/L_2(q)\), one obtains
\[
 \boxed{\displaystyle
      \liminf\frac{r_N\sum_{q\in\mathcal D(N)}1/L_2(q)}{L}
                              \ge1/\alpha_* ,\qquad
      \liminf\frac{r_N K(N)}{L\,L_2(K(N))}\ge1/\alpha_* .}             \tag{18}
\]
For the first inequality use the bound \((\alpha_*+\epsilon)/L_2(q)\) above a fixed threshold; the finitely many smaller orders have total log mass bounded independently of \(N\) by (6), and \(r_N=o(L)\). Then take \(\epsilon\downarrow0\). For the second, among \(K\) distinct positive orders at most \(\sqrt K\) are at most \(\sqrt K\); all others have \(L_2(q)\ge L_2(K)+O(1)\), so their combined sum is at most \((1+o(1))K/L_2(K)\). The small orders contribute negligibly by positive truncation of \(L_2\). In particular a transversal of fixed size \(r\), even with varying prime identities, forces \(K\ge(1/(\alpha_* r)-o(1))L L_2(L)\); here \(L_2(K)\sim L_2(L)\) on any potential contradicting subsequence by (16).

For the grouped form define
\[
   \Psi_N=\min_{\sigma(q)\mid q,\ \sigma(q)\ {\rm prime}}
            \sum_\ell\sqrt{\sum_{q\in\mathcal D(N):\sigma(q)=\ell}
                                             \frac1{L_2(q)}} .
\]
Then for every subsequence (1) and fixed \(\eta_1,\eta_2>0\) with \(\eta_1+\eta_2<1\), eventual badness requires
\[
 \boxed{\displaystyle
  \liminf\left[
       \frac{\sqrt{\alpha_*}\Psi_N}{\sqrt L}
       +\frac{4\sqrt{\alpha_*}}{3\eta_2}
           \frac{\Psi_N\sqrt{L_2(R(N))}}
                    {\sqrt L\log L\sqrt{L_2(L)}}
        \right]\ge\sqrt{1-\eta_1-\eta_2}.}                           \tag{19}
\]
To prove this, retain native orders \(q\le Q=\min(N,\max(3,\lceil R/\eta_1\rceil))\). If \(Q=N\), the omitted native primes have \(q_p>N\), hence compatible periods at least \(q_p>N\), and are private on the anchored prefix of length \(M\le N\); they are charged only to \(C(N)/M\). Otherwise their reciprocal sum is at most \(R/Q\le\eta_1\) for large \(R\). In either case the omitted native primes cost at most \(\eta_1\) in the reciprocal part of the count. Here \(R\to\infty\) follows from (13).

Restrict a minimizing assignment for \(\Psi_N\) to the retained orders. At least one \(q\le Q\) is in each nonempty group; hence the number of its assigned roots, and a fortiori the count \(B'\) of those roots that belong to the actual ordinary target-Wieferich set, is at most \(\Psi_N\sqrt{L_2(Q)}\le(1+o(1))\Psi_N\sqrt{L_2(R)}\). Use monotonic positive truncation for \(L_2\) below its large-argument definition. The retained actual height functional satisfies
\[
                  J_{\rm retained}^{\rm ht}
                        \le\sqrt{\alpha_*+\epsilon}\,\Psi_N+
                                       O_{A,B,\epsilon}(1)
\]
uniformly for each fixed \(\epsilon>0\). To verify this, use (11) for all but a fixed finite set of orders; their weights \(A_N(q)\) are at most \((\alpha_*+\epsilon)/L_2(q)\). The remaining orders have bounded capacity (6), and the sum of square roots of their masses is bounded independently of assignments and \(N\); subadditivity splits these two contributions.

Use the augmented actual-height construction of §3.2 on the retained native assignment with parameter \(\eta_2\), so \(U=\max(3,\lceil B'/\eta_2+L^{1/4}\rceil)\). An ordinary root whose target order is shared with an omitted native order is assigned in the ordinary-root inventory independently, as allowed in §2. Native and root primes remain disjoint; omitted native owners still have the separate upper cost \(\eta_1\) or private count. If (19) fails, take a further subsequence on which its normalized expression is bounded with strict slack, and the nonnegative normalized retained height sum and root count have convergent subsubsequences. The preceding bounds and the additional-root grouping estimate (12), with \(\theta=0\), imply that the limsup augmented actual-height cost divided by \(\sqrt L\) is at most the alleged value in braces in (19), up to an arbitrarily small norm coefficient error \(\epsilon\). The same two cases of a zero or positive normalized root count as in §3.2 apply. The base cutoff \(U=O(\sqrt L\log L\sqrt{L_2(L)})\) has log cost \(o(L)\). Choose the fixed reciprocal-budget parameter \(\delta<1-\eta_1-\eta_2\) sufficiently close to that endpoint and \(\epsilon\) small. Then the anchor has \(\log H\le\tau L\) for fixed \(\tau<1\), and the phase count becomes \(D/M\le S_u(U)+\delta+\eta_1+\eta_2+C(N)/M=\delta+\eta_1+\eta_2+o(1)<1\), contradicting eventual badness. This proves (19).

In particular if \(L_2(R)=o((\log L)^2L_2(L))\), then
\[
                             \liminf \Psi_N/\sqrt L\ge1/\sqrt{\alpha_*}.
                                                                      \tag{20}
\]
Indeed on a contradicting subsequence \(\Psi_N/\sqrt L\) is bounded, so the second term in (19) vanishes; choose \(\eta_1,\eta_2\) small. This applies in particular along every power-sublinear owner subsequence \(C(N)\le N^{1-\rho+o(1)}\), since then \(L\ge(\rho-o(1))\log N\) and \(L_2(R)\le\log\log N\sim\log L\). Conversely, if \(\Psi_N=o(\sqrt L)\), letting \(\eta_1\downarrow0\) and optimizing at \(\eta_2=2/3\) gives
\[
 \boxed{\displaystyle
   \liminf\frac{\Psi_N\sqrt{L_2(R(N))}}
                    {\sqrt L\log L\sqrt{L_2(L)}}
                             \ge1/\sqrt{12\alpha_*}.}                \tag{21}
\]
Equivalently the low grouped weighted-diversity regime requires \(\log\log R(N)\ge(1/(12\alpha_*)-o(1))L(\log L)^2L_2(L)/\Psi_N^2\). Neither the deficiency premise nor an upper bound that would contradict this doubly exponential requirement is established here.
