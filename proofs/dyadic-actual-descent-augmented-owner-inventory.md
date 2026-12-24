# Actual target-Wieferich descent paths in an eventual-bad dyadic cover

*AI-assisted partial result for fixed integers. A new adaptive anchor can neutralize only the actual ordinary target-Wieferich primes that obstruct it, via descending prime-divisor paths of their actual target orders. This improves the native Wieferich order-diversity constant, gives a coupled count/diversity growth alternative, and forces long actual prime-target-order chains in a specified low-diversity regime. It does not prove sublinear prefix-owner growth or exclude all private square owners.*

## 1. Setup and the finite counting bound

Use the notation of [all-integer anchored privacy and growth alternatives](dyadic-all-integer-privacy-growth-alternative.md). Fix \(b\ge2,\ c\ne0,\ (b,c)=1\), and \(n_0\ge1\) with \(b^{n_0}+c\) squarefree in absolute value. Put
\[
 A=-c,\quad B=b^{n_0},\quad u=A/B,\quad h_*=\log\max(|c|,b^{n_0})>0.
\]
An owner is a prime with an actual square contact \(p^2\mid b^n+c\) at some positive integer \(n\). For an owner write \(d_p=\operatorname{ord}_p u\), \(q_p=\operatorname{ord}_{p^2}u>1\) (the squarefree seed excludes \(q_p=1\)), \(m_p=\operatorname{ord}_{p^2}b\), \(s_H(p)=m_p/(m_p,H)\). On the actual anchored rows \(n=n_0+Hm\) a contact is equivalent to
\[
                         (b^H)^m\equiv u\bmod p^2.                 \tag{1}
\]
This gives one residue class modulo \(s_H(p)\), if there is any, and \(q_p\mid s_H(p)\). An odd prime is native ordinary if \(m_p=p\operatorname{ord}_p b\), native Wieferich otherwise. In the latter case \(m_p=\operatorname{ord}_p b\), so every owner of this type has \(q_p=d_p\). An odd prime always has \(q_p=d_p\) or \(p d_p\).

Let \(C(N)\) count distinct actual owners with a contact by row \(N\), \(\mathcal W(N)\) be the set of native Wieferich owners by \(N\), \(R(N)=|\mathcal W(N)|\), and
\[
 \mathcal D(N)=\{q_p:p\in\mathcal W(N)\},\qquad K(N)=|\mathcal D(N)|.
\]
For \(q\in\mathcal D(N)\) let \(r_N(q)=\#\{p\in\mathcal W(N):q_p=q\}\). These are actual prefix counts, not prime-height counts. Let
\[
 \mathcal O(N)=\{p:\ p\text{ native ordinary, actual owner by }N,\ q_p=d_p\}.
\]
Thus \(\mathcal O(N)\) is the set of ordinary-for-\(b\) but Wieferich-for-\(u\) owners. Its primes are odd: if \(p=2\) is coprime to \(AB\), then \(d_2=1\) and \(q_p>1\). For \(p\in\mathcal O(N)\) at any actual contact \(n\) one has \(p\mid n-n_0\), since the order of \(u=b^{n-n_0}\bmod p^2\) lacks the factor \(p\) in \(m_p=p\operatorname{ord}_p b\). In particular \(p\le N\) for \(N\ge n_0\).

We work along any increasing sequence of prefix endpoints satisfying
\[
               B_N'=\frac{N}{1+C(N)}\longrightarrow\infty,\qquad
               L=\log B_N'.                                       \tag{2}
\]
The prime on \(B_N'\) distinguishes the prefix ratio from \(B=b^{n_0}\). Let \(Q_0=\max(3,\lfloor L^{1/4}\rfloor)\), and start with the base anchor \(H_0=\prod_{\ell\le Q_0}\ell^{\lceil2\log Q_0/\log\ell\rceil}\) over primes \(\ell\). Its log cost is \(O(Q_0)=o(L)\) and it screens every prime \(p\le Q_0\) by the seed. Multiplying it by any further integer preserves that property.

If a final anchor \(H\), potentially depending on \(N\), has \(\log H\le\tau L\) for fixed \(\tau<1\), then
\[
               M=\lfloor(N-n_0)/H\rfloor\to\infty,\qquad
               C(N)/M=O((B_N')^{\tau-1})=o(1).                     \tag{3}
\]
If the fixed shift is eventually nonsquarefree, the proportion \(D/M\) of bad rows on the anchored prefix \(1\le m\le M\) tends to one.

We use the elementary reciprocal bound
\[
 S_u(Q_0)=\sum_{p>Q_0,\ p\nmid AB}\frac1{p\,d_p}
                         \ll_{A,B}(\sqrt{Q_0}\log(2Q_0))^{-1}=o(1).
\]
It was proved by dyadic exact-order counting in the linked note. Whenever every compatible ordinary owner on these rows has \(p>Q_0\) and \(p d_p\mid s_H(p)\), the single phase class (1) gives the finite count
\[
 \frac{D}{M}\le S_u(Q_0)
           +\sum_{\substack{p\in\mathcal W(N)\\ p\ {\rm compatible\ with}\ H}}
                  1/q_p
           +C(N)/M.                                                 \tag{4}
\]
Indeed each ordinary reciprocal term is \(1/s_H(p)\le1/(p d_p)\), each native Wieferich reciprocal term is \(1/s_H(p)\le1/q_p\), and the integer rounding term in counting at most \(M/s_H(p)+1\) rows per prime costs at most one per distinct actual owner. Formula (4) may include primes not actually contacting the anchored prefix in its Wieferich sum; this only increases the bound.

## 2. Actual descending-path screening

An arbitrary added anchor factor \(\ell\) can only interfere with the ordinary \(p d_p\) argument if \(\ell\in\mathcal O(N)\) and \(\ell>Q_0\). Indeed an ordinary owner \(p\nmid H\) has \(p\mid s_H(p)\) and \(d_p\mid s_H(p)\) with \(p\nmid d_p\); one with \(q_p=p d_p\) has \(p d_p\mid s_H(p)\) regardless of \(H\). The remaining possible case is an ordinary owner with \(p\mid H\) and \(q_p=d_p\), precisely the ordinary target-Wieferich set. Primes which are not actual owners by \(N\) cannot interfere on these prefix rows.

We now eliminate only those actual ordinary target-Wieferich primes, rather than screening the full prime-factor closure of every added anchor root.

For a prime \(\ell\), define the nonnegative cost \(D_N^{\rm path}(\ell)\) recursively. Set it to zero if \(\ell\notin\mathcal O(N)\) or \(\ell\le Q_0\). Otherwise, \(q_\ell=d_\ell>1\) divides \(\ell-1\) and also divides \(m_\ell\), the latter by actual contact at some integer exponent. For any prime \(r\mid q_\ell\), define
\[
                 e(\ell,r)=v_r(m_\ell)-v_r(q_\ell)+1\ge1.
\]
Put
\[
 D_N^{\rm path}(\ell)=
       \min_{r\mid q_\ell,\ r\ {\rm prime}}
                      \{e(\ell,r)\log r+D_N^{\rm path}(r)\}.         \tag{5}
\]
This is well-defined by descent, since \(r\mid\ell-1\) implies \(r<\ell\). The cost is the minimum over finite prime-divisor paths with all internal vertices in the actual set \(\mathcal O(N)\) above \(Q_0\), ending at a terminal vertex not in that set or at most \(Q_0\).

**Path-screening lemma.** If an added root prime \(\ell\) is to divide an anchor, one can augment the anchor by powers along a minimizing path (5), at log cost at most \(D_N^{\rm path}(\ell)\), so that every ordinary actual target-Wieferich owner on this path is incompatible with the augmented anchor. For a finite set of root primes, summing these individual costs suffices. After augmenting an anchor consisting of \(H_0\) times powers of the chosen roots in this way, every compatible ordinary owner by \(N\) has \(p>Q_0\) and \(p d_p\mid s_H(p)\), so (4) applies.

**Proof.** For an internal vertex \(\ell\) and its chosen child \(r\), multiply the anchor by \(r^{e(\ell,r)}\). Then
\[
 v_r(s_H(\ell))=\max(0,v_r(m_\ell)-v_r(H))
                      \le v_r(q_\ell)-1 .
\]
Consequently \(q_\ell\nmid s_H(\ell)\), which excludes (1) at \(\ell\). The exclusion is preserved by further multiplying \(H\). If \(r\) is itself in \(\mathcal O(N)\) and above \(Q_0\), repeat. All extra prime factors of the resulting multipliers are path vertices, and every internal vertex is screened by its next edge. A terminal vertex at most \(Q_0\) is already screened; one outside \(\mathcal O(N)\) is either not an actual owner by \(N\), native Wieferich (already accounted for in the native Wieferich sum), or ordinary with \(q_p=p d_p\), whose compatible contacts obey the ordinary reciprocal bound irrespective of the anchor. If several paths share vertices, multiplying their factors may overcount cost but does not undo any exclusion. The base anchor's prime factors are at most \(Q_0\). This proves the lemma. \(\square\)

### Two quantitative bounds for the path cost

For any edge from an internal vertex \(\ell\),
\[
                 e(\ell,r)\log r\le v_r(m_\ell)\log r
                    =v_r(\operatorname{ord}_\ell b)\log r
                    \le\log(\ell-1)\le\log\ell ,                    \tag{6}
\]
because \(r\ne\ell\) and \(v_r(q_\ell)\ge1\). Moreover \(\ell>Q_0\ge3\), so \(\ell\ge5\), and every prime factor of the even composite integer \(\ell-1\) is at most \((\ell-1)/2\). Thus \(r<\ell/2\) on every internal edge. Starting at \(x=\log\ell\), the successive log sizes drop by at least \(\log2\). By bounding the descending arithmetic sum by its initial term plus its integral,
\[
                     D_N^{\rm path}(\ell)
                            \le\frac{(\log\ell)^2}{2\log2}+\log\ell. \tag{7}
\]
This is about a factor four cheaper in its leading term than screening the entire prime-factor closure as in the previous note. It only uses actual owner data.

A more structural bound distinguishes prime and composite target orders. For \(Q\ge2\), let \(H_N^{\rm chain}(Q)\) be the maximum length \(t\) of a descending prime sequence \(p_0>p_1>\cdots>p_t\), with \(p_0\le Q\), such that \(p_i\in\mathcal O(N)\) and \(q_{p_i}=p_{i+1}\) is prime for every \(0\le i<t\). The terminal prime \(p_t\) need not be in \(\mathcal O(N)\); if there are no edges take length zero. Every edge except possibly the terminal one thus joins actual ordinary target-Wieferich owners. This is a specific target-order graph, not an arbitrary prime-factor or \(p-1\) chain.

Choose the least prime divisor of \(q_\ell\) at each step of a (not necessarily minimizing) screening path. At a composite target order, the new prime \(r\) is at most \(\sqrt{q_\ell}\le\sqrt{\ell-1}\), so the log size is at least halved. At a prime target order the edge has exactly \(r=q_\ell\), and a consecutive run of such edges has length at most \(H_N^{\rm chain}(Q)\) when the initial prime is at most \(Q\). Partition a path into blocks consisting of a (possibly empty) prime-target run followed by at most one composite-target edge. Each block has at most \(H_N^{\rm chain}(Q)+1\) edges, each of cost at most the starting log size of that block by (6). Between blocks the log size drops by at least a factor two. Summing their initial log sizes gives at most \(2\log\ell\). Hence
\[
            D_N^{\rm path}(\ell)\le
                   2\bigl(H_N^{\rm chain}(Q)+1\bigr)\log\ell
                       \quad(\ell\le Q).                            \tag{8}
\]
This estimate is useful when long actual prime-target-order chains are absent; it does not assume their absence.

## 3. Adaptive norm thresholds and improved native divisor diversity

We recall a norm-capacity identity from the earlier proof. If \(p\in\mathcal W(N)\), then \(q=q_p=d_p>1\), \(q\mid p-1\), and
\[
                         p^2\mid\Phi_q(A,B).
\]
Indeed \(u\) has exact order \(q\) modulo both \(p\) and \(p^2\), so \(p^2\mid A^q-B^q\) and no proper cyclotomic divisor of \(A^q-B^q\) is divisible by \(p\). The homogeneous norm bound is
\[
                 \log|\Phi_q(A,B)|\le h_*(\varphi(q)+C_0)            \tag{9}
\]
for some fixed \(C_0\ge0\) and all \(q\ge2\). It follows by the standard cyclotomic product formula, factoring out the larger absolute base so that the remaining log correction is absolutely summable, since \(|A|\ne B\).

If \(\ell\mid q\) is a prime and the anchor includes \(\ell^k\), then any compatible native Wieferich owner of order \(q\) has \(q\ell^k\mid p-1\): \(q\mid s_H(p)\), \(\ell\ne p\), and the \(\ell\)-adic valuation of \(m_p=\operatorname{ord}_p b\) is at least \(k+v_\ell(q)\). Thus \(\log p\ge\log q+k\log\ell\). More generally, for any finite inventory \(\mathcal D'\subseteq\mathcal D(N)\), assign each order \(q\) one prime divisor \(\ell(q)\), and write for each nonempty group
\[
   a_\ell=\sum_{q:\ell(q)=\ell}\frac{\varphi(q)}q,\qquad
   a_\ell^+=\sum_{q:\ell(q)=\ell}\frac{\varphi(q)+C_0}q .
\]
For chosen real thresholds \(T_\ell>0\), adding
\[
             k_\ell=\left\lceil
              \frac{(T_\ell-\min_{q:\ell(q)=\ell}\log q)_+}
                   {\log\ell}\right\rceil                          \tag{10}
\]
as exponents ensures \(\log p\ge T_\ell\) for all compatible native Wieferich owners in the group. The cost \(k_\ell\log\ell\le T_\ell\); positive exponents have \(\log\ell<T_\ell\). By (9), the sum of reciprocal target orders of all compatible native Wieferich owners with \(q_p\in\mathcal D'\) is at most
\[
                          \frac{h_*}{2}\sum_\ell a_\ell^+/T_\ell.    \tag{11}
\]
Further path-screening multipliers cannot weaken this bound, as they only shrink the set of compatible primes or raise their required height.

### Improved grouped native order-diversity constant

For a finite order set \(\mathcal D\), let
\[
 {\cal J}_{2/3}(\mathcal D)=
       \min_{\ell(q)\mid q,\ \ell(q)\ {\rm prime}}
          \sum_\ell\left(\sum_{q:\ell(q)=\ell}\frac{\varphi(q)}q
                    \right)^{2/3}.
\]
All minima over assignments exist; the empty inventory has value zero. The actual path screening improves the previous grouped native-Wieferich theorem as follows. If the shift is eventually nonsquarefree, then for every subsequence (2),
\[
 \boxed{\displaystyle\liminf
      \frac{{\cal J}_{2/3}(\mathcal D(N))}{L^{1/3}}
                       \ge \left(\frac{8\log2}{h_*^2}\right)^{1/3}. } \tag{12}
\]

**Proof.** Choose an assignment attaining the minimum for all \(\mathcal D(N)\), and write \(J=\sum a_\ell^{2/3}\) and \(J^+=\sum(a_\ell^+)^{2/3}\). Use a fixed \(0<\delta<1\) and thresholds \(T_\ell=h_* J^+(a_\ell^+)^{1/3}/(2\delta)\); then (11) is at most \(\delta\), and \(\sum T_\ell^2=h_*^2(J^+)^3/(4\delta^2)\). If the inventory is empty take no extra anchor powers. After adding (10), screen the actual ordinary target-Wieferich paths of just the selected roots \(k_\ell>0\). Equations (7), (10) give
\[
             \log H\le O(Q_0)+\frac1{2\log2}\sum_\ell T_\ell^2
                                      +2\sum_{\ell:k_\ell>0}T_\ell .
\]
For any fixed \(T_0>0\), selected roots with \(T_\ell\le T_0\) lie among the finitely many primes \(\ell\le e^{T_0}\), so contribute \(O_{T_0}(1)\) to the linear cost. The others contribute at most \(\sum T_\ell^2/T_0\). Hence
\[
       \log H\le O(Q_0)+O_{T_0}(1)
          +\left(\frac1{2\log2}+\frac2{T_0}\right)
                               \frac{h_*^2}{4\delta^2}(J^+)^3 .     \tag{13}
\]
As in the earlier note, splitting finitely many small orders and using \(\varphi(q)\to\infty\) gives \(J^+\le(1+\epsilon)^{2/3}J+O_\epsilon(1)\) for every \(\epsilon>0\), uniformly over inventories and assignments. Explicitly \(a_\ell^+\le(1+\epsilon)a_\ell+c_\ell\) where the \(c_\ell\) are error weights \(C_0/q\) from a fixed finite set of \(q\), and the subadditivity of the \(2/3\)-power bounds their contribution by a constant.

If (12) fails, restrict to a subsequence with \(J\le\kappa L^{1/3}\) and \(\kappa<(8\log2/h_*^2)^{1/3}\). Fix \(\delta<1\) sufficiently close to one, \(\epsilon>0\) sufficiently small, and \(T_0\) sufficiently large that
\[
        \left(\frac1{2\log2}+\frac2{T_0}\right)
                     \frac{h_*^2(1+\epsilon)^2\kappa^3}{4\delta^2}<1 .
\]
Then (13) gives \(\log H\le\tau L\) for some fixed \(\tau<1\). The path lemma guarantees the ordinary reciprocal bound, and the native Wieferich bound is \(\delta\). Thus (3), (4) give \(D/M\le\delta+o(1)\), contradicting eventual badness. \(\square\)

In particular, for any set of \(r_N\) primes hitting every native Wieferich target order in \(\mathcal D(N)\),
\[
 \liminf\frac{r_N\left(\sum_{q\in\mathcal D(N)}\varphi(q)/q\right)^2}{L}
           \ge\frac{8\log2}{h_*^2},\qquad
 \liminf\frac{r_N K(N)^2}{L}\ge\frac{8\log2}{h_*^2}.                 \tag{14}
\]
Indeed the concavity bound \({\cal J}_{2/3}\le r_N^{1/3}(\sum\varphi(q)/q)^{2/3}\) follows by assigning orders to the hitting primes; also \(\sum\varphi(q)/q\le K(N)\). The individual distinct-order consequence is \( \liminf K(N)/L^{1/3}\ge(8\log2/h_*^2)^{1/3}\), since \({\cal J}_{2/3}\le K(N)\). These improve the constants in (39), (45) and (29) of the linked proof. The mechanism additionally records genuine actual order-divisor paths.

## 4. A coupled actual-prefix budget, count–diversity tradeoff and chain obstruction

The path lemma allows a stronger condition coupling the actual native Wieferich order inventory, the multiplicity of those orders, and the ordinary target-Wieferich graph. This uses actual prefix data rather than a uniform cutoff in target order.

For any finite \(\mathcal D'\subseteq\mathcal D(N)\) and prime-divisor assignment \(\sigma\), define
\[
              J(\mathcal D',\sigma)=\sum_\ell\sqrt{a_\ell},
         \qquad
              P_N(\mathcal D',\sigma)=\sum_{\ell\text{ assigned}}
                                                D_N^{\rm path}(\ell).
\]
For fixed \(0<\eta<1\), retain any subset \(\mathcal D'\) satisfying
\[
                     \sum_{q\in\mathcal D(N)\setminus\mathcal D'}
                                           \frac{r_N(q)}q\le\eta.    \tag{15}
\]
The empty assignment and sums are allowed if \(\mathcal D'=\varnothing\). Define the finite budget
\[
  V_N(\eta)=\min_{\mathcal D',\,\sigma\ {\rm satisfying}\ (15)}
           \left\{\frac{h_*}{2(1-\eta)} J(\mathcal D',\sigma)^2
                              +P_N(\mathcal D',\sigma)\right\}.     \tag{16}
\]
The minimum exists because the inventories and assignment choices are finite; retaining all orders is always feasible. The path costs in (16) are for the actual prefix \(N\), with the small-prime screen \(Q_0\) as fixed in §1.

**Actual-prefix budget theorem.** Under eventual nonsquarefreeness, every subsequence (2) satisfies, for each fixed \(0<\eta<1\),
\[
                           \boxed{\liminf V_N(\eta)/L\ge1.}         \tag{17}
\]

**Proof.** Suppose there is a further subsequence with \(V_N(\eta)\le(1-\gamma)L\) for some \(\gamma>0\). At each endpoint choose a minimizing inventory and assignment. For these groups put \(J^+=\sum\sqrt{a_\ell^+}\). Choose a fixed \(0<\delta<1-\eta\) sufficiently close to \(1-\eta\), and use \(T_\ell=h_*J^+\sqrt{a_\ell^+}/(2\delta)\) in (10). Formula (11) bounds the compatible reciprocal mass from retained orders by \(\delta\), and (15) bounds the omitted reciprocal mass by \(\eta\), irrespective of the anchor. The logarithmic cost of the added exponents is at most \(h_*(J^+)^2/(2\delta)\). Screen the actual paths of the selected roots at cost at most \(P_N(\mathcal D',\sigma)\) (which counts all assigned roots, even unselected ones). Uniformly in the choices, the norm correction satisfies \(J^+\le\sqrt{1+\epsilon}\,J+O_\epsilon(1)\) for every \(\epsilon>0\), again by splitting the finite small orders. Since \(J^2=O(L)\) on the hypothesized subsequence, choosing \(\delta\) as above and \(\epsilon\) sufficiently small yields
\[
             \log H\le O(Q_0)+\frac{h_*}{2\delta}(J^+)^2+P_N
                          \le (1-\gamma/2)L
\]
eventually (or any fixed smaller positive slack). This also holds for an empty inventory, taking no extra roots. The path-screening lemma and (4) then give \(D/M\le\delta+\eta+o(1)<1\) using (3), a contradiction. \(\square\)

Thus a native Wieferich order inventory cannot both have a cheap multiplicatively grouped norm capacity **and** admit cheap actual ordinary-target-Wieferich descent paths, after discarding orders of small total reciprocal weight.

### Explicit count–diversity tradeoff

Define
\[
 J_*(\mathcal D)=\min_\sigma\sum_\ell
                    \sqrt{\sum_{q:\sigma(q)=\ell}\frac{\varphi(q)}q}.
\]
For eventual badness on a subsequence (2), \(R=R(N)\to\infty\) there. Otherwise a further subsequence has bounded \(R\), hence bounded \(K\); the native distinct-order lower bound following (12) contradicts that as \(L\to\infty\). For any fixed \(\eta>0\), take \(Q=\max(2,\lceil R/\eta\rceil)\) and retain \(\mathcal D'=\{q\in\mathcal D(N):q\le Q\}\). Because each omitted prime has \(1/q<1/Q\), the omitted weight is at most \(R/Q\le\eta\), so (15) holds. Restrict a minimizer of \(J_*(\mathcal D(N))\) to the retained orders; then \(J(\mathcal D',\sigma)\le J_*(\mathcal D(N))\). Every assigned prime is at most \(Q\), and there are at most \(K=K(N)\) roots. By (7), their total path cost is at most
\[
                  K\left(\frac{(\log Q)^2}{2\log2}+\log Q\right).
\]
Combining with (17), and noting \(\log Q=\log R+O_\eta(1)\), yields the following coupled necessary growth condition:
\[
 \boxed{\displaystyle
 \liminf
      \frac{\frac{h_*}{2}J_*(\mathcal D(N))^2
                     +\frac{K(N)(\log R(N))^2}{2\log2}}
           {L}\ge1 .}                                               \tag{18}
\]
For precision, if (18) failed, on the contradicting subsequence both \(J_*^2/L\) and \(K(\log R)^2/L\) would be bounded. Since \(R\to\infty\), the linear error \(K\log Q/L\) is then \(o(1)\), and replacing \((\log Q)^2\) by \((\log R)^2\) in the normalized bound likewise costs \(o(1)\) for fixed \(\eta\). Choose \(\eta>0\) sufficiently small that the factor \(1/(1-\eta)\) multiplying the first term preserves a fixed slack below one. This contradicts (17).

For example, if the actual native-Wieferich inventory has \(J_*(\mathcal D(N))=o(\sqrt L)\) along a subsequence with (2), eventual badness forces
\[
                   \log R(N)\ge(\sqrt{2\log2}-o(1))\sqrt{L/K(N)} .  \tag{19}
\]
Thus low grouped target-order diversity can require exponentially many actual native Wieferich primes in the prefix, rather than just the earlier isolated count lower bound. Conversely, if \(\log R=o(L^{1/4})\), then along any subsubsequence \(K\le\kappa\sqrt L\) the second term of (18) is \(o(L)\); hence \(J_*/\sqrt L\) cannot have a liminf below \(\sqrt{2/h_*}\) there. More generally the higher the multiplicity growth \(R\), the larger the allowance for expensive descending paths in (18). Formula (18) does not establish an upper bound on \(R\) or \(C(N)\).

### A required actual prime-target-order chain in a low-diversity regime

Use the same truncation \(Q=\max(2,\lceil R/\eta\rceil)\) for any fixed \(0<\eta<1\). Instead of (7), apply (8) to its chosen roots. Then (17) implies the exact asymptotic bound
\[
 \liminf
      \frac{\frac{h_*}{2(1-\eta)}J_*(\mathcal D(N))^2+
                  2K(N)(H_N^{\rm chain}(Q)+1)\log Q}
           {L}\ge1 .                                                \tag{20}
\]
In particular, along any subsequence (2) with \(J_*(\mathcal D(N))=o(\sqrt L)\), for every fixed \(0<\eta<1\) an eventual-bad cover must satisfy
\[
             H_N^{\rm chain}(\lceil R(N)/\eta\rceil)+1
                         \ \ge\ \left(\frac12-o(1)\right)
                                      \frac{L}{K(N)\log R(N)} .     \tag{21}
\]
Here \(\log Q\sim\log R\) because \(R\to\infty\). In the regime \(K(N)\log R(N)=o(L)\), the right side tends to infinity and the \(+1\) is negligible. This forces actual chains, among ordinary target-Wieferich owners already appearing by \(N\), with arbitrarily many consecutive edges whose parent has target order equal to the next (smaller) prime. It is a necessary actual linkage, not a statement about all abstract prime chains or a claimed upper bound on such linkage. More generally (17) describes the minimum weighted cost of the actual descent paths needed to neutralize the chosen native orders in that prefix.

The unrestricted private owner branch, possible large prefix-owner growth, and arbitrary native Wieferich and ordinary target-Wieferich order graphs remain uncontrolled. No eventual-bad cover contradiction for an unconditional fixed shift has been obtained. In particular the squarefree-infinitude direction of Erdős #1102 remains open.

## 5. Actual first-contact compression and sublinear prefix inventories

The ordinary target-Wieferich primes used in the path mechanism admit a genuine prefix-count upper bound, without an eventual-bad assumption or a hypothesis on Wieferich density. It follows from compression to a smaller **actual valuation-one row**. Other initial-phase and low-order owner inventories also have sublinear bounds.

### 5.1 Exact compression of an ordinary target-Wieferich contact

Let \(p\in\mathcal O(N)\), and write \(d_b(p)=\operatorname{ord}_p b\). Since \(u\bmod p\) lies in \(\langle b\bmod p\rangle\) at every actual contact, let \(k_p\) be its least positive tame phase:
\[
                   b^{k_p}\equiv u\bmod p,\qquad 1\le k_p<d_b(p).
\]
The strict upper bound follows because \(d_p=q_p>1\), so \(u\not\equiv1\bmod p\). For native ordinary \(p\), \(b^p\bmod p^2\) generates a subgroup of order \(d_b(p)\), mapping bijectively onto \(\langle b\bmod p\rangle\). The target \(u\bmod p^2\) has order \(q_p=d_p\) coprime to \(p\), and reduces to that subgroup. Consequently \(u\equiv b^{p k_p}\bmod p^2\): there is a unique lift of a residue to the prime-to-\(p\) subgroup of the cyclic unit group modulo \(p^2\). Equivalently, both \(u\) and \(b^{p k_p}\) have orders prime to \(p\) and agree modulo \(p\); their ratio has order both prime to \(p\) and dividing \(p\), hence is one.

More generally a positive relative exponent \(j=n-n_0\) gives a square contact at this ordinary target-Wieferich prime if and only if \(j=pk\) for some \(k\equiv k_p\bmod d_b(p)\). The necessity of \(p\mid j\) follows from the lifted order formula. For \(j=pk\), the remaining equivalence follows from reduction modulo \(p\) and the same unique prime-to-\(p\) lift. Thus its first positive square contact relative to the seed is exactly
\[
                              n=n_0+p k_p .                         \tag{22}
\]

At the smaller, actual row \(n=n_0+k_p\), the valuation is exactly one:
\[
                              v_p(b^{n_0+k_p}+c)=1.                 \tag{23}
\]
Indeed the Fermat quotient \(Q_p(b)=(b^{p-1}-1)/p\bmod p\) is nonzero by ordinary status. Using \(1\le k_p<d_b(p)\le p-1\), so \(p\nmid k_p\), gives
\[
 \begin{split}
   b^{p k_p}&=b^{k_p}(b^{p-1})^{k_p}
                  \equiv b^{k_p}(1+p k_p Q_p(b))\bmod p^2,\\
   B b^{k_p}-A &\equiv -p k_p Q_p(b)\,B b^{k_p}\bmod p^2,
 \end{split}
\]
where the second line uses \(u=b^{p k_p}\bmod p^2\) and \(u=A/B\). The final right side is divisible by \(p\) but not \(p^2\).

Only finitely many primes can own a row below the seed \(n_0\). Each such prime in the ordinary target-Wieferich set also has the positive contact (22), at a fixed finite index. Hence for all sufficiently large \(N\), **every** \(p\in\mathcal O(N)\) has \(p k_p\le N-n_0\). Alternatively, at any positive relative exponent \(j=p^e k\) with \(p\nmid k\), reducing modulo \(p\) compresses to the row \(n_0+k\), which also has exact valuation one by the identical computation with \((p^e-1)/(p-1)\equiv1\bmod p\).

### 5.2 Unconditional ordinary target-Wieferich prefix count and natural densities

For \(p\in\mathcal O(N)\) at sufficiently large \(N\), (23) implies
\[
               \log p\le \log|b^{n_0+k_p}+c|
                       \le k_p\log b+O_{b,c,n_0}(1).
\]
Multiplying by \(p\) and using (22) shows \(p\log p\ll_{b,c,n_0}N\), including the finitely many small primes by enlarging the constant. In particular \(p\ll_{b,c,n_0}N/\log N\) as \(N\to\infty\).

More strongly, in a dyad \(P<p\le2P\) each such compressed contact has \(k_p\le N/P\). The distinct primes in this dyad therefore divide the product of the nonzero integers \(b^{n_0+k}+c\) with \(1\le k\le\lfloor N/P\rfloor\). Its log size is \(O_{b,c,n_0}((N/P)^2)\) whenever the interval contains any contacts. The number of these primes in the dyad is at most \(O_{b,c,n_0}(N^2/(P^2\log P))\). Combining with the prime-count upper bound and splitting at \(P=N^{2/3}\), followed by summing the larger dyads, gives
\[
 \boxed{\displaystyle
                       |\mathcal O(N)|\ll_{b,c,n_0}\frac{N^{2/3}}{\log N}.} \tag{24}
\]
Indeed primes at most \(N^{2/3}\) contribute \(O(N^{2/3}/\log N)\); the dyadic geometric series above that point has the same bound. This proves genuinely sublinear prefix-owner growth for the entire ordinary target-Wieferich branch, not for the remaining native ordinary \(q_p=p d_p\) or native Wieferich branches.

An unconditional density consequence is also available for precisely this ordinary target-Wieferich branch. Let \(\mathcal O_\infty\) be the union of \(\mathcal O(N)\) over prefixes, and consider the Boolean indicator of whether \(b^n+c\) has an owner in \(\mathcal O_\infty\). The number of \(n\le N\) with any such owner \(p>Y\) is at most
\[
 \begin{aligned}
  \sum_{\substack{p\in\mathcal O(N)\\p>Y}}\bigl(N/[p d_b(p)]+1\bigr)
    &\ll_{b,c,n_0}
         \frac{N}{\sqrt Y\log(2Y)}+\frac{N^{2/3}}{\log N},\quad Y\ge2.
 \end{aligned}                                                      \tag{25}
\]
The first term uses the elementary reciprocal-order dyadic estimate for \(b\), proved just as for \(u\); the exact phase modulo \(p d_b(p)\) gives the integer count. The rounding term is (24). For any fixed prime cutoff the indicator is periodic. Formula (25) implies that its limiting natural density exists, equal to the limit of the finite-periodic densities. The same holds for every fixed finite Boolean combination of these indicators at fixed integer shifts of the exponent, including relative to a fixed arithmetic progression of exponents: the symmetric difference with the truncated tests is bounded by the sum of the individual tails (25), with the endpoints shifted by fixed amounts, and relative normalization by the fixed progression density. This proves a true natural-density assertion for this particular branch without a premise on total \(C(N)\).

In fact avoiding all these owners has positive lower natural density. Choose fixed \(Y\) large and fixed anchor (2) of the earlier note absorbing all small prime periods and supported on primes at most \(Y\). They are screened by the seed. At \(p>Y\) on anchored rows, \(p d_p\mid s_H(p)\) by ordinary lifting and \(p\nmid H\), so the number of affected rows among \(1\le m\le M\) is at most \(M S_u(Y)+|\mathcal O(n_0+HM)|\). The latter is \(o(M)\) for fixed \(H\), by (24). Taking \(S_u(Y)<1\) proves the claim, with a lower density at least \((1-S_u(Y))/H\) in the original exponents. This still leaves square divisors from the other branches.

### 5.3 A compressed-row screening forest budget

The path cost in (5) can be sharpened when several root paths meet, or when several ordinary target-Wieferich vertices compress to the same short actual row. For a finite root set \(S\), choose for each internal ordinary target-Wieferich vertex above \(Q_0\) on its descending paths one outgoing prime child dividing its target order, until terminal vertices are reached. The directed graph on the selected vertices has no cycles (primes strictly decrease), and paths merging at an internal vertex can share its outgoing path thereafter. We call this a screening forest; in particular choosing at each internal vertex a minimizing child in (5) gives one such forest. Include a root which is not internal as a terminal vertex if necessary. Its internal-vertex set is finite.

Add the corresponding factors from §2 once per **distinct internal vertex** \(p\) rather than once on every root path. Its logarithmic edge cost is at most \(\log p\), by (6), and the same proof shows all actual interfering vertices are excluded. If \(\mathcal K\) is the set of distinct compressed phases \(k_p\) of the internal vertices, (23) gives the aggregate bounds
\[
 \begin{split}
  \log(\text{added screening factor})
       &\le \sum_{\text{distinct internal }p}\log p\\
       &\le \sum_{k\in\mathcal K}\log|b^{n_0+k}+c|
        \le (\log b)\sum_{k\in\mathcal K}k+O_{b,c,n_0}(|\mathcal K|). \tag{26}
 \end{split}
\]
For the second line group by the compressed phase: the distinct primes in one group all divide the same nonzero actual row (in fact to exact valuation one), so their product divides it. Distinctness of the compressed phases is **not** assumed; the bound takes advantage of collisions. This uses the full finite prefix inventory, and holds for sufficiently large \(N\) as in §5.1.

In the actual-prefix budget theorem (17), the term \(P_N\) may consequently be replaced by the minimum **forest** edge cost over all screening forests of the assigned roots, rather than the sum of shortest individual path costs. The minimum exists by strict prime descent and finite choice at each internal vertex. One may also replace it by the minimum of the compressed-row log mass in (26) over such forests: this is an upper bound for a feasible screening cost and so the contradiction proof of (17) remains valid. The proof is otherwise unchanged; in particular the assigned roots with positive exponents suffice, but allowing all assigned roots only enlarges the screening budget. This is a structural refinement using genuine actual valuation-one row collisions, not an assumption that different vertices must compress to different rows.

For example, along (2) under eventual badness, fix \(0<\eta<1\). If an assignment and retained inventory obey (15) and \(J(\mathcal D',\sigma)=o(\sqrt L)\), then for **every** chosen screening forest of its assigned roots the compressed-row log mass in (26) has liminf after division by \(L\) at least one. This follows from the refined budget theorem, as the grouped threshold term is \(o(L)\). If \(T_{\mathcal K}=\max_{k\in\mathcal K}k\), then
\[
     \sum_{k\in\mathcal K}\log|b^{n_0+k}+c|
        \le \tfrac12(\log b)\,T_{\mathcal K}^2+O(T_{\mathcal K}).
\]
Thus such a low-diversity native cover must include at least one internal ordinary target-Wieferich vertex whose first compressed phase satisfies
\[
                    T_{\mathcal K}\ge
                         \left(\sqrt{2/\log b}-o(1)\right)\sqrt L.   \tag{27}
\]
Likewise \( |\mathcal K|T_{\mathcal K}\ge((\log b)^{-1}-o(1))L\), because each term in (26) is at most \(T_{\mathcal K}\log b+O(1)\) and \(T_{\mathcal K}\to\infty\). These are necessary actual compressed-row incidence constraints. They do not give any unconditional stronger chain-length upper bound: the compressed phases can be large, and no pairwise distinctness of such phases has been proved. For completeness, the contribution of internal vertices \(p>P\) to the screening cost is \(O_{b,c,n_0}((N/P)^2)\), by grouping compressed phases \(k_p\le N/P\) as in (24); this may supplement (7) for a particular prefix and forest, but is not claimed to improve its leading universal constant.


For an exact example of such a collision, take \(b=2,\ c=479,\ n_0=1\). The seed is \(481=13\cdot37\). Both primes 7 and 3 are native ordinary, and for \(u=-479/2\) one has \(u\equiv30\bmod49\) of order 3 and \(u\equiv8\bmod9\) of order 2. Their actual square contacts include \(2^8+479=735=7^2\cdot15\) and \(2^4+479=495=3^2\cdot55\), respectively. Thus \(7\to3\to2\) is an actual prime-target chain, yet the two internal vertices have the same first compressed phase \(k_p=1\), at the row \(2^2+479=483=3\cdot7\cdot23\). It is therefore essential not to assume distinct compressed phases even on a consecutive prime-target chain.

### 5.4 Additional sublinear owner inventories

The least positive tame phase \(k_p\) can be defined for any actual owner, irrespective of its order type, as the least positive \(k\) with \(b^k\equiv u\bmod p\) (if the residue phase is zero use \(k_p=d_b(p)\)). This is defined because an actual contact gives \(u\in\langle b\bmod p\rangle\), and always \(p\mid b^{n_0+k_p}+c\). For a real \(T\ge1\), the number of distinct actual prefix owners with \(k_p\le T\) is bounded by
\[
                         \pi(N)+O_{b,c,n_0}((T^2+T)/\log N).        \tag{28}
\]
For \(p\le N\) count all primes; for \(p>N\), each divides the product of \(b^{n_0+k}+c\) for \(1\le k\le T\), whose log size is \(O(T^2+T)\), and each contributes at least \(\log N\). Thus this entire initial-small-phase inventory is \(o(N)\) for \(T=o(\sqrt{N\log N})\).

If \(|c|>1\), the two rationals \(b,u\) are multiplicatively independent by coprimality (compare the valuations at a prime dividing \(c\)). For any actual prime owner, \(\langle b,u\bmod p\rangle=\langle b\bmod p\rangle\). The earlier rank-two grid collision estimate gives logarithmic mass \(O_{b,c,n_0}(D^{3/2})\) for primes where this joint group has size at most \(D\): use the grid \(b^i u^j\) with \(0\le i,j\le\lceil\sqrt D\rceil\), which forces a nontrivial rational multiplicative relation modulo each prime. The \(O(D)\) possible exponent differences of size \(O(\sqrt D)\) have nonzero rational numerators of log size \(O(\sqrt D)\); all such primes divide their product. Therefore the number of actual prefix owners with \(d_b(p)\le D\) is bounded by
\[
                           \pi(N)+O_{b,c,n_0}(D^{3/2}/\log N),      \tag{29}
\]
and is \(o(N)\) for \(D=o((N\log N)^{2/3})\). These are bounds on actual owner subsets, not a bound on \(C(N)\).

In particular, if eventual badness holds and the earlier native Wieferich reciprocal-order convergence condition yields \(\liminf C(N)/N>0\), then by taking sufficiently small fixed constants in \(T=\kappa_1\sqrt{N\log N}\) and (for \(|c|>1\)) \(D=\kappa_2(N\log N)^{2/3}\), (28)–(29) imply that a positive linear number of actual distinct owners by \(N\) have \(p>N\), tame first phase \(k_p>T\), and (when \(|c|>1\)) native order \(d_b(p)>D\). The choice of small constants follows because \(\pi(N)=o(N)\), and the respective upper bounds for the discarded subsets are \(O(\kappa_1^2N)\) and \(O(\kappa_2^{3/2}N)\). This quantifies the remaining high-initial-phase, high-order or private branches which defeat the elementary count. Neither reciprocal convergence nor the required unrestricted private-owner exclusion has been established.

## 6. A sharper augmented inventory: count–linkage tradeoff on the \(\sqrt L\) scale

The descending-path lemmas are useful when one wants to neutralize every chosen root. For a diversity bound it is more efficient to charge high-target-order ordinary roots to the reciprocal coverage budget, and add only their low-order counterparts to the norm inventory. This yields a stronger native order bound than the cube-root estimate (12), without any hypothesis about chain length.

At an endpoint \(N\), choose **any** prime-divisor assignment \(\sigma(q)\mid q\) for the distinct native Wieferich orders \(\mathcal D(N)\). Write
\[
 \begin{split}
   J_\sigma&=\sum_\ell\sqrt{\sum_{q:\sigma(q)=\ell}\varphi(q)/q},\\
   S_\sigma&=\{\sigma(q):q\in\mathcal D(N)\},\\
   B_\sigma&=|S_\sigma\cap\mathcal O(N)|.
 \end{split}                                                       \tag{30}
\]
Thus \(B_\sigma\) counts distinct selected root primes which are themselves actual ordinary target-Wieferich owners by the endpoint. It is not the number of arbitrary prime factors in the order inventory. The empty inventory has zero values. Any sequence of assignments may depend on \(N\).

**Augmented-inventory tradeoff.** If the fixed shift is eventually nonsquarefree, then on every subsequence (2), for every sequence of such assignments and every fixed \(0<\eta<1\),
\[
 \boxed{\displaystyle
   \liminf\left\{\frac{J_\sigma}{\sqrt L}
            +\frac{4}{3\eta}\frac{B_\sigma}{\sqrt L\log L}\right\}
                   \ \ge\ \sqrt{\frac{2(1-\eta)}{h_*}} .}            \tag{31}
\]

**Proof.** Suppose (31) fails. On a further subsequence the expression on the left is bounded and has a limit strictly below the asserted constant; by extracting again, assume its two nonnegative normalized quantities separately tend to \(j,\beta\ge0\):
\[
              J_\sigma/\sqrt L\longrightarrow j,\qquad
              B_\sigma/(\sqrt L\log L)\longrightarrow\beta .
\]
Take
\[
                U=\max(3,\lceil B_\sigma/\eta+L^{1/4}\rceil).
\]
For this proof use a new base anchor \(H_0\) of the standard form absorbing all primes at most \(U\), supported on them. Its log cost is \(O(U)=O(\sqrt L\log L)=o(L)\); this replaces the earlier small-prime cutoff \(Q_0\) in §1. All such primes remain screened after adding more factors. We will not need paths in this construction.

Form an augmented weighted order inventory as follows.
* Every native Wieferich order \(q\in\mathcal D(N)\) is retained with weight \(w(q)=1/q\) and its original assigned prime \(\sigma(q)\).
* From the actual ordinary target-Wieferich roots \(p\in S_\sigma\cap\mathcal O(N)\), take the distinct target orders \(q_p\le U\) which are **not already in** \(\mathcal D(N)\). Retain each such order once with weight \(w(q)=1/q-1/U\) and assign it to its least prime divisor. Roots with \(q_p=U\) may be omitted since the weight is zero. All these new assigned primes are at most \(U\), hence already screened by \(H_0\).

Let \(\mathcal A\) denote this augmented order set and its assignment, with zero-weight entries disregarded. Put
\[
     a_\ell^{\rm aug}=\sum_{q\in\mathcal A\ {\rm assigned\ to}\ \ell}
                                 \varphi(q) w(q),\quad
     (a_\ell^{\rm aug})^+=\sum_{q\in\mathcal A\ {\rm assigned\ to}\ \ell}
                                 (\varphi(q)+C_0) w(q),
 \qquad
     J_{\rm aug}=\sum_\ell\sqrt{a_\ell^{\rm aug}},\
     J_{\rm aug}^+=\sum_\ell\sqrt{(a_\ell^{\rm aug})^+}.
\]
Here \(C_0\) is the fixed exact norm correction in (9). We still have the height-capacity argument (10)–(11), now with weights \(w(q)\) in place of \(1/q\): for any owner with \(q_p=d_p=q\), (9) applies, and for any compatible such owner with assigned \(\ell\mid q\), the valuation argument gives \(q\ell^{k_\ell}\mid p-1\) irrespective of native order type. In particular the argument is valid at the ordinary target-Wieferich roots of the native assignment.

The added grouping cost satisfies
\[
                  J_{\rm aug}\le J_\sigma+
                             (2/3+o(1))\,U/\log U.                  \tag{32}
\]
Indeed by subadditivity of square roots, the new contribution is at most the sum over **all** integers \(2\le q\le U\), grouped by their least prime factor, with weight \(\varphi(q)(1/q-1/U)\). This is precisely the pure excess grouping \(\theta=0\) in Section 3 of the [earlier weighted-anchor theorem](dyadic-all-integer-privacy-growth-alternative.md), whose asymptotic is \((2/3+o(1))U/\log U\). To recall the elementary leading calculation, groups \(\ell\le\sqrt U\) contribute at most \(O(U^{3/4})\) using \(a_\ell\le U/\ell\), and for prime \(\ell>\sqrt U\) the only order of least prime \(\ell\) is \(q=\ell\), with square-root weight \(\sqrt{(1-1/\ell)(1-\ell/U)}\). The prime number theorem gives \((U/\log U)\int_0^1\sqrt{1-x}\,dx=(2/3)U/\log U\). As all weights \(w(q)\le1/q\), the finite-small-order split in the proof of (17) gives the same uniform correction
\[
                      J_{\rm aug}^+\le
                              \sqrt{1+\epsilon}\,J_{\rm aug}+O_\epsilon(1)
                                                                      \tag{33}
\]
for every fixed \(\epsilon>0\).

If \(\beta>0\), then \(U\sim(\beta/\eta)\sqrt L\log L\), \(\log U\sim\tfrac12\log L\), and (32) gives \(\limsup J_{\rm aug}/\sqrt L\le j+4\beta/(3\eta)\). If \(\beta=0\), use \(U\ge L^{1/4}\) and \(U=o(\sqrt L\log L)\), so \(U/(\sqrt L\log U)\to0\), obtaining the same bound with \(\beta=0\). By the supposed failure of (31),
\[
                     \limsup J_{\rm aug}/\sqrt L
                              <\sqrt{2(1-\eta)/h_*}.
\]
Choose \(0<\delta<1-\eta\) sufficiently near \(1-\eta\) and \(\epsilon>0\) sufficiently small to preserve strict slack in the corresponding quadratic cost bound. On the augmented inventory choose thresholds
\[
 T_\ell=h_*J_{\rm aug}^+\sqrt{(a_\ell^{\rm aug})^+}/(2\delta),
 \qquad
 k_\ell=\left\lceil
        \frac{(T_\ell-\min_{q\in\mathcal A\ {\rm assigned\ to}\ \ell}\log q)_+}
                  {\log\ell}\right\rceil ,
 \quad H=H_0\prod_\ell\ell^{k_\ell}.
\]
If the augmented inventory is empty, take \(H=H_0\) and its sums zero. As before each exponent cost is at most \(T_\ell\), and every compatible owner with target order \(q=d_p\) in the group has log height at least \(T_\ell\). Hence the norm bound gives
\[
 \sum_{\substack{p\ {\rm compatible},\ q_p=d_p\\q_p\in\mathcal A}}
                       w(q_p)\le\frac{h_*}{2}
                           \sum_\ell (a_\ell^{\rm aug})^+/T_\ell=\delta,
 \qquad
                    \log H\le O(U)+\frac{h_*}{2\delta}(J_{\rm aug}^+)^2 .
                                                                      \tag{34}
\]
Only primes with a well-defined target order as above enter the sum, and it bounds in particular all actual prefix primes of interest. By the strict slack and (33), \(\log H\le\tau L\) for fixed \(\tau<1\), so (3) applies.

It remains to check all other square-owner possibilities on the actual anchored prefix. Every prime at most \(U\) is excluded. All additional prime factors of the anchor belong either to \(S_\sigma\) or to primes at most \(U\). Thus any compatible ordinary owner \(p>U\) with \(p\mid H\) and \(q_p=d_p\) must be one of the \(B_\sigma\) actual ordinary target-Wieferich roots of the native assignment. Every ordinary owner not of this exceptional type satisfies \(p d_p\mid s_H(p)\): if \(p\nmid H\), use its native wild factor and \(d_p\mid s_H(p)\); if \(q_p=p d_p\), use \(q_p\mid s_H(p)\). Its contribution to the reciprocal count is bounded by the tail \(S_u(U)=o(1)\).

Each native Wieferich owner has its full weight \(w(q_p)=1/q_p\) in (34). Each exceptional ordinary root with target order in the native inventory also has its full weight there; otherwise its reciprocal weight is at most \(w(q_p)+1/U\), interpreting \(w=0\) for \(q_p>U\). The excess \(1/U\) per exceptional root costs at most \(B_\sigma/U\le\eta\). Native and exceptional ordinary owners are disjoint prime sets, so the common norm sum (34), which bounds all compatible primes with the indicated order, is not separately charged to each class. Count actual phase classes over \(1\le m\le M\) with the rounding contribution at most \(C(N)\) as before. We obtain
\[
                     D/M\le S_u(U)+\delta+\eta+C(N)/M
                                   =\delta+\eta+o(1)<1 ,
\]
contradicting eventual nonsquarefreeness. This proves (31). \(\square\)

**Consequences.** Since \(J_\sigma\le K(N)\) and \(B_\sigma\le K(N)\) for every assignment, the theorem yields the improved unrestricted native distinct-order bound
\[
                  \boxed{\displaystyle
                      \liminf\frac{K(N)}{\sqrt L}\ge \sqrt{2/h_*}.} \tag{35}
\]
Indeed if \(K(N)\le\kappa\sqrt L\) for \(\kappa<\sqrt{2/h_*}\) on a subsequence, then \(B_\sigma/(\sqrt L\log L)\to0\) and \(J_\sigma/\sqrt L\le\kappa\); choose \(\eta\) small enough to contradict (31). This supersedes the cube-root count consequence of (12), although the grouped closure and path-budget inequalities continue to describe other regimes.

More generally, if \(r_N=o(\sqrt L\log L)\) primes hit all native orders \(\mathcal D(N)\), assign to that transversal. Then \(B_\sigma\le r_N\), and Cauchy–Schwarz yields \(J_\sigma^2\le r_N\sum_{q\in\mathcal D(N)}\varphi(q)/q\), so letting fixed \(\eta\downarrow0\) in (31) gives
\[
            \liminf\frac{r_N\sum_{q\in\mathcal D(N)}\varphi(q)/q}{L}
                         \ge2/h_* ,
           \qquad
            \liminf\frac{r_N K(N)}L\ge2/h_* .                        \tag{36}
\]
These bounds even allow the prime identities of the transversal to vary with \(N\); for a common prime divisor they demand linear-logarithmic distinct native orders.

Finally, if the chosen native assignments have \(J_\sigma=o(\sqrt L)\), then (31) implies
\[
            \boxed{\displaystyle
                \liminf\frac{B_\sigma}{\sqrt L\log L}
                              \ge1/\sqrt{6h_*}.}                    \tag{37}
\]
In fact for every fixed \(0<\eta<1\) the lower bound on this liminf is
\((3\eta/4)\sqrt{2(1-\eta)/h_*}\), maximized at \(\eta=2/3\).
Thus in the low grouped-diversity regime, **each such low-cost assignment must select many primes that are themselves actual ordinary target-Wieferich owners**, each selected prime dividing a native Wieferich target order in the same prefix. In particular (24) is a genuine upper bound on the size of the ambient ordinary target-Wieferich set, but remains far too large to violate (37) at the known scales. No unconditional fixed-shift solution follows. This weighted augmented-inventory argument does not require paths to be long, and complements the exact path/chain and compressed-row budgets of §§2, 4, and 5.

## 7. Totient weights and a doubly exponential count alternative in the low-diversity regime

The ordinary-root count in the augmented-inventory bound can be controlled directly by the native grouped diversity if one first truncates the native orders by their actual prefix multiplicities. This gives a stronger coupled restriction when the grouped diversity is small.

Write \(J_N=J_*(\mathcal D(N))\), using the square-root assignment functional of §4, and let \(\gamma_{\!E}\) be Euler's constant. If the fixed shift is eventually nonsquarefree, then on every subsequence (2) and for every fixed \(\eta_1,\eta_2>0\) with \(\eta_1+\eta_2<1\),
\[
 \boxed{\displaystyle
   \liminf\left\{\frac{J_N}{\sqrt L}
       +\frac{4e^{\gamma_{\!E}/2}}{3\eta_2}
          \frac{J_N\sqrt{\log\log R(N)}}{\sqrt L\log L}\right\}
       \ge \sqrt{\frac{2(1-\eta_1-\eta_2)}{h_*}} .}                  \tag{38}
\]
The expression is interpreted at sufficiently large \(N\), when \(R(N)\to\infty\), as follows already from (12) or (35).

**Proof.** Write \(R=R(N)\) and use the retained native order inventory
\[
                \mathcal D'=\{q\in\mathcal D(N):q\le Q\},
                          \quad Q=\min\{N,\max(3,\lceil R/\eta_1\rceil)\}.
\]
If the minimum in \(Q\) is \(N\), all omitted native owners have \(q_p>N\), hence \(s_H(p)\ge q_p>N\) at any compatible anchor and contribute at most one each on a multiplier prefix of length \(M\le N\); charge them only to the rounding/private term \(C(N)/M\). If \(Q=\max(3,\lceil R/\eta_1\rceil)\), omitted native orders have total reciprocal weight at most \(R/Q\le\eta_1\) (for all large \(R\)). Thus in either case the omitted native primes cost at most \(\eta_1\) in the reciprocal part of (4), irrespective of the anchor.

Restrict a minimizing assignment for \(J_N\) to the retained native orders. Its grouped square-root sum is at most \(J_N\). The number \(r'\) of distinct assigned prime roots, and hence the number \(B'\le r'\) of such roots in the actual set \(\mathcal O(N)\), is bounded by
\[
         B'\le r'\le(e^{\gamma_{\!E}/2}+o(1))J_N\sqrt{\log\log Q}
                    \le(e^{\gamma_{\!E}/2}+o(1))
                                     J_N\sqrt{\log\log R}.           \tag{39}
\]
Indeed for all \(2\le q\le Q\), uniformly as \(Q\to\infty\),
\[
                       \varphi(q)/q
                         \ge (e^{-\gamma_{\!E}}+o(1))/\log\log Q .
\]
To see the bound, put \(y=\log Q\). The product of \((1-1/p)\) over prime factors of \(q\) at most \(y\) is at least the product over all primes at most \(y\), asymptotic to \(e^{-\gamma_{\!E}}/\log y\) by Mertens. There are at most \(\log Q/\log y=y/\log y\) prime factors of \(q\) exceeding \(y\), and their reciprocal sum is at most \(1/\log y=o(1)\); their product of \((1-1/p)\) is \(1-o(1)\) uniformly. Every assigned nonempty group contains at least one such order, so its contribution to the grouped square-root sum is at least \((e^{-\gamma_{\!E}/2}+o(1))/\sqrt{\log\log Q}\). This proves the first inequality of (39); the second uses \(Q\le\lceil R/\eta_1\rceil\) for large \(R\).

Now carry out the weighted augmented-inventory argument of §6 on the **retained** native order set and assignment, with \(B'\) ordinary target-Wieferich roots and root-excess parameter \(\eta_2\) (so \(U=\max(3,\lceil B'/\eta_2+L^{1/4}\rceil)\)). All its conclusions about ordinary compatible owners hold unchanged: any omitted native owner remains native Wieferich, and any ordinary owner dividing the anchor that is not small and has target order lacking \(p\) must belong to the selected actual ordinary root set. If an ordinary root has an order shared with an omitted native prime, it can be added anew with the root-excess weight when the order is small; double counting that omitted native prime in the norm bound and the omitted mass is harmless.

If (38) failed, choose a further subsequence where the expression in braces is bounded and strictly below its proposed bound. By (39), \(B'/(\sqrt L\log L)\) is bounded; likewise the retained grouped sum divided by \(\sqrt L\) is bounded. Extract limits of both these nonnegative quantities. The §6 proof up to (34) applies with the retained grouped sum and \(B'\), and by (39) its upper bound on the limiting augmented grouped cost divided by \(\sqrt L\) is at most the limiting value of the expression in (38), along a further convergent subsequence. More explicitly, for \(B'/(\sqrt L\log L)\to\beta>0\) the extra cost is at most \((4/(3\eta_2)+o(1))\beta\sqrt L\); if \(\beta=0\) it is \(o(\sqrt L)\), as in §6. Thus choose \(0<\delta<1-\eta_1-\eta_2\) sufficiently close to this upper endpoint and the fixed norm-correction parameter sufficiently small that the anchor has \(\log H\le\tau L\) for some \(\tau<1\). All small primes at most \(U\) are screened at base cost \(O(U)=o(L)\). The full bad-row count is now
\[
               D/M\le S_u(U)+\delta+\eta_1+\eta_2+C(N)/M
                            =\delta+\eta_1+\eta_2+o(1)<1.
\]
This contradicts eventual nonsquarefreeness. In the case \(Q=N\) the omitted private primes were charged only once to \(C(N)\), so this inequality still holds. The proof of (38) is complete. \(\square\)

Two consequences make the strength of the coupled bound explicit.

* If \(\log\log R(N)=o((\log L)^2)\) on a subsequence (2), then
\[
                            \liminf J_N/\sqrt L\ge\sqrt{2/h_*}.      \tag{40}
\]
Indeed any subsequence contradicting this has \(J_N/\sqrt L\) bounded; the second term of (38) tends to zero there, and one chooses both fixed \(\eta_1,\eta_2\) sufficiently small. In particular (40) holds on every power-sublinear prefix-owner subsequence \(C(N)\le N^{1-\sigma+o(1)}\) with fixed \(\sigma>0\): then \(L\ge(\sigma-o(1))\log N\) and \(\log\log R\le\log\log N=(1+o(1))\log L\).
* Conversely if \(J_N=o(\sqrt L)\) on a subsequence (2), then (38) gives
\[
       \boxed{\displaystyle
       \liminf \frac{J_N\sqrt{\log\log R(N)}}{\sqrt L\log L}
                        \ge \frac{e^{-\gamma_{\!E}/2}}{\sqrt{6h_*}} .} \tag{41}
\]
For fixed \(\eta_1,\eta_2\), the lower constant is
\((3\eta_2/(4e^{\gamma_{\!E}/2}))\sqrt{2(1-\eta_1-\eta_2)/h_*}\).
Take \(\eta_1\downarrow0\) and \(\eta_2=2/3\) (or optimize before taking \(\eta_1\downarrow0\)); this proves (41). In particular this low grouped-diversity regime requires \(\log\log R(N)\ge(e^{-\gamma_{\!E}}/(6h_*)-o(1))L(\log L)^2/J_N^2\), so \(\log\log R(N)/(\log L)^2\to\infty\). It forces doubly exponential native Wieferich prime count in the prefix, on the scale of the grouped-diversity deficiency, rather than just the exponential count tradeoff (19).

This is a necessary restriction on a hypothetical eventual-bad cover with a sublinear prefix-owner subsequence, not a proof that the indicated deficiency actually occurs or that the required Wieferich count is impossible. Both fixed-shift squarefree-infinitude gaps remain.


## 8. Higher missing wild-depth owners have a sharper sublinear prefix law

The exact compression of §5 is not limited to contact modulo \(p^2\). For each fixed integer \(a\ge1\), let \(\mathcal O_a(N)\) be the distinct odd native-ordinary primes \(p\) having some genuine contact by positive exponent \(n\le N\) at a level \(p^r\), \(r\ge a+1\), whose target order has lost at least \(a\) of the available wild powers:
\[
                 p^r\mid b^n+c,\qquad
       v_p(\operatorname{ord}_{p^r}u)\le r-1-a .
\]
Here the seed \(n_0\), \(u=A/B\), and coprimality assumptions are those of §1. Equivalently the contact is already one at level \(p^{a+1}\) with target order prime to \(p\) at that level. Then, unconditionally,
\[
       \boxed{|\mathcal O_a(N)|\ll_{a,b,c,n_0}
                         N^{2/(2a+1)}/\log N.}                     \tag{42}
\]
In particular \(a=1\) recovers (24), while \(a=2\) gives \(O(N^{2/5}/\log N)\) and \(a=3\) gives \(O(N^{2/7}/\log N)\).

Indeed for native ordinary \(p\), the lifted order of \(b\) modulo \(p^r\) is \(p^{r-1}d_b(p)\), by the usual odd-prime lifting formula. Writing \(j=n-n_0\ne0\) for a contact, the \(p\)-part of the target order is exactly \(p^{\max(0,r-1-v_p(j))}\). (The excluded \(j=0\) cannot contact any \(p^2\) since the seed is squarefree.) Thus the displayed condition forces \(p^a\mid j\) and a contact at depth \(a+1\) of target order prime to \(p\). Conversely the latter is itself an allowed contact at \(r=a+1\).

Let \(k_p\) be the least positive tame phase of \(u\) as in §5.1. Its residue modulo \(d_b(p)\) is nonzero: otherwise the target of prime-to-\(p\) order would be 1 modulo \(p^{a+1}\), contradicting the seed. The subgroup generated by \(b^{p^a}\) modulo \(p^{a+1}\) has order \(d_b(p)\) and maps bijectively onto the tame subgroup modulo \(p\). Since \(p^a\equiv1\bmod d_b(p)\), the qualifying positive relative contacts are precisely
\[
                   j=p^a k,\qquad k\equiv k_p\bmod d_b(p).
\]
The first positive relative contact is therefore \(j=p^a k_p\), with \(1\le k_p<d_b(p)\le p-1\). At the compressed actual row \(n_0+k_p\), one has exact valuation one: writing \(Q_p(b)=(b^{p-1}-1)/p\bmod p\ne0\), use
\[
 b^{p^a k_p}=b^{k_p}(b^{p-1})^{k_p(1+p+\dots+p^{a-1})}
                  \equiv b^{k_p}(1+p k_p Q_p(b))\pmod{p^2}.
\]
The same comparison with the target as in (23) proves the assertion.

Only finitely many primes can have a contact at \(n<n_0\); for each qualifying prime the first positive relative contact exists at a fixed finite index, so for all sufficiently large \(N\) every prime in \(\mathcal O_a(N)\) has \(p^a k_p\le N-n_0\). In particular \(p^a\log p\ll_{b,c,n_0}N\). For primes \(P<p\le2P\), the compressed indices satisfy \(k_p\le N/P^a\); their distinct primes divide the product of the nonzero integers \(b^{n_0+k}+c\) over \(1\le k\le N/P^a\). If the dyad is nonempty this has log size \(O_{b,c,n_0}(N^2/P^{2a})\). Consequently the dyad count is \(O(N^2/(P^{2a}\log P))\). Count all primes at most \(N^{2/(2a+1)}\) by the elementary prime-count upper bound, and sum the larger dyads geometrically. This proves (42) for each fixed \(a\), without a density or convergence premise for the unrestricted native-Wieferich branch.

The qualifying row indicator also has a natural density, as do fixed finite Boolean combinations of its translated indicators on any fixed progression. Its tail above \(Y\ge2\) is bounded by the exact single phase modulo \(p^a d_b(p)\) and (42):
\[
 \#\{n\le N:\text{a qualifying }p>Y\}
 \ll_{a,b,c,n_0}
       N\,Y^{1-a}\sum_{p>Y}\frac1{p\,d_b(p)}
                     +\frac{N^{2/(2a+1)}}{\log N}
 \ll_{a,b,c,n_0}
        \frac{N}{Y^{a-1/2}\log(2Y)}
                     +\frac{N^{2/(2a+1)}}{\log N}.
\]
The finite-prime indicators are periodic and the dyadic reciprocal-order estimate for \(b\) gives the last inequality. The limiting density claim follows as in (25). The qualifying rows for every \(a\) form a subset of the \(a=1\) rows (reduce the contact to level two), so the positive avoidance density of §5.2 applies to all of them. These are restrictions on a precisely defined higher-deficiency branch only; they do not bound the remaining ordinary full-wild-order or native Wieferich owners or prove fixed-shift squarefree infinitude.
