# All-integer anchored privacy and a quantitative Wieferich-owner growth alternative

*AI-assisted partial result for the genuine fixed-shift dyadic problem. No unrestricted fixed-shift squarefree-infinitude or eventual-bad exclusion is proved. The results concern primes with actual square contacts, not hypothetical divisibility data, and apply to every coprime integer shift admitting a squarefree seed; no multiplicative independence assumption is needed.*

## Setup and elementary reciprocal bound

Fix integers \(b\ge2\), \(c\ne0\), \((b,c)=1\), and an index \(n_0\ge1\) such that \(b^{n_0}+c\) is squarefree in absolute value. Put
\[
 A=-c,\qquad B=b^{n_0},\qquad u=A/B,\qquad h_*=\log\max(|A|,B)>0 .
\]
Thus \(A,B\) are coprime nonzero integers, \(B\ge2\), and \(u\ne\pm1\). In fact \(b^n+c\ne0\) for every \(n\ge1\), by coprimality. An owner is a prime \(p\) with an actual contact \(p^2\mid b^n+c\) for some positive integer \(n\); every owner is coprime to \(bc\). For such \(p\), write
\[
 d_p=\operatorname{ord}_p u,\quad q_p=\operatorname{ord}_{p^2}u,\quad
 m_p=\operatorname{ord}_{p^2}b,\quad s_H(p)=m_p/(m_p,H).
\]
The squarefree seed implies \(q_p>1\) for every owner: \(q_p=1\) means \(A\equiv B\bmod p^2\), i.e. \(p^2\mid b^{n_0}+c\).

For an odd prime \(p\nmid b\), call it ordinary if \(b^{p-1}\not\equiv1\bmod p^2\), and Wieferich otherwise. The lifted-order formula is \(m_p=p\,\operatorname{ord}_p b\) in the ordinary case and \(m_p=\operatorname{ord}_p b\) in the Wieferich case. Let \(W_c\) denote the set of odd base-\(b\) Wieferich primes which are owners. At an actual contact at a Wieferich prime, \(u=b^{n-n_0}\bmod p^2\) has order dividing \(m_p\), hence \(q_p=d_p\) and in particular \(p^2\mid A^{q_p}-B^{q_p}\).

We use the elementary tail estimate
\[
 S_u(V):=\sum_{\substack{p>V\\p\nmid AB}}\frac1{p\,\operatorname{ord}_p u}
       \ll_{A,B}\frac1{\sqrt V\log(2V)} \qquad(V\ge2).                 \tag{1}
\]
Indeed in a dyad \(Y<p\le2Y\), primes of exact order \(d\le\sqrt Y\) divide the nonzero integer \(A^d-B^d\), whose logarithmic absolute value is \(O_{A,B}(d)\), and there are \(O_{A,B}(d/\log Y)\) of them. Their contribution, summed over \(d\le\sqrt Y\), is \(O(1/(\sqrt Y\log Y))\). For \(d>\sqrt Y\), the prime-count bound \(O(Y/\log Y)\) and the individual weight \(1/(Y\sqrt Y)\) give the same result. Sum over successive dyads. Unlike a sieve over prime multipliers, (1) needs no \(\varphi(d)\) denominator.

An anchor \(H\ge1\) will always satisfy the following two conditions for some \(Q\ge2\):
* Every prime dividing \(H\) is at most \(Q\).
* For each \(p\le Q\) with \(p\nmid b\), the order \(\operatorname{ord}_{p^2}b\) divides \(H\).

Such an anchor exists, for instance
\[
 H=\prod_{\ell\le Q,\ \ell\ {\rm prime}}\ell^{\lceil 2\log Q/\log\ell\rceil}.      \tag{2}
\]
Indeed the order divides \(p(p-1)\), and every prime-power factor of this integer is at most \(Q^2\). The same holds for \(p=2\).

## 1. All-integer private ordinary owners, uniformly in the anchor

Consider the actual rows \(n=n_0+Hm\) over **any** interval of \(M\) consecutive positive integer multipliers \(m\). No primality, roughness, or factorization condition is imposed on \(m\). A contact at \(p\) is equivalent to
\[
                          (b^H)^m\equiv u\bmod p^2.                 \tag{3}
\]
All primes \(p\le Q\) are excluded: if \(p\nmid b\), then \(b^H\equiv1\bmod p^2\) by the anchor, and \(u\not\equiv1\bmod p^2\) by the seed; primes dividing \(b\) cannot be owners. For any actual contact, (3) also gives \(q_p\mid s_H(p)\), because \(b^H\) has exact order \(s_H(p)\).

For an ordinary owner \(p>Q\) on these rows, \(p\nmid H\), and therefore \(p\mid s_H(p)\) by the lifted-order formula. Also \(d_p\mid s_H(p)\), and \(d_p\mid p-1\). Consequently
\[
                         p d_p\mid s_H(p).                          \tag{4}
\]
This does **not** require \(p\nmid m\). In particular it also holds when the multiplier absorbs the wild factor of the lifted order and \(q_p=d_p\).

For a fixed prime \(p\), (3) defines either no multiplier or one residue class modulo \(s_H(p)\): two solutions differ by a multiple of the exact order of \(b^H\). Call an owner private in a multiplier interval of length \(M\) if \(s_H(p)>M\); it can own at most one row in the interval. Otherwise it is nonprivate (a period condition, irrespective of whether it actually owns two rows in the interval). A nonprivate prime covers at most \(M/s_H(p)+1\le2M/s_H(p)\) rows. By (4), the number of multipliers in the interval with **any nonprivate ordinary owner** is therefore at most
\[
                          2M S_u(Q).                                \tag{5}
\]
The bound is uniform in the location and length of the interval and in the admissible anchor, with no owner-height restriction. Thus as \(Q\to\infty\), a density-one subset of the **entire integer interval** has only private ordinary owners, if it has any ordinary owners at all. This strengthens the private-owner assertion for prime-factor-restricted positive-density families in the earlier [prime-multiplier phase cancellation note](dyadic-prime-multiplier-phase-cancellation.md). It does not rule out any private owner.

For later counting, let \(\mathcal P\) be the finite set of distinct actual owners in the interval and \(\mathcal P_{>M}=\{p\in\mathcal P:s_H(p)>M\}\). If \(D\) denotes the number of nonsquarefree rows in the interval, the same residue-class argument gives the more precise inequality
\[
 \frac{D}{M}\le S_u(Q)+
       \sum_{\substack{p\in\mathcal P\cap W_c\\s_H(p)\le M}}\frac1{q_p}
       +\frac{|\mathcal P|}{M}.                                     \tag{6}
\]
Here private owners contribute at most one each, the ordinary nonprivate contributions \(M/s_H(p)\) are bounded by (4), the nonprivate Wieferich contributions by \(q_p\mid s_H(p)\), and all integer-count rounding terms are charged at most once per distinct actual owner. Alternatively, (5) gives
\[
 \frac{D}{M}\le 2S_u(Q)
   +\sum_{\substack{p\in\mathcal P\cap W_c\\s_H(p)\le M}}
            \left(\frac1{q_p}+\frac1M\right)
   +\frac{|\mathcal P_{>M}|}{M}.                                    \tag{7}
\]
These are finite-interval inequalities, not assumptions about asymptotic equidistribution.

## 2. A fixed-anchor density and prefix-owner criterion

Define the actual prefix statistics
\[
 \begin{split}
 C_c(N)&=\#\{p:p^2\mid b^n+c\text{ for some }1\le n\le N\},\\
 W_c(N)&=\#\{p\in W_c:p^2\mid b^n+c\text{ for some }1\le n\le N\},\\
 F_c(N)&=\#\{1\le n\le N: b^n+c\text{ is squarefree in absolute value}\}.
 \end{split}                                                       \tag{8}
\]
All counts are of distinct primes except \(F_c(N)\), which counts rows. No prime-height cutoff is used.

For a fixed admissible anchor \(H\), let
\[
 \mathcal T(H)=\sum_{\substack{p\in W_c,\ p>Q\\u\in\langle b^H\bmod p^2\rangle}}
          \frac1{s_H(p)} \quad\text{(possibly infinite)} .
\]
Take the interval \(1\le m\le M=\lfloor(N-n_0)/H\rfloor\) for \(N\ge n_0+H\). The union bound used for (6), retaining \(1/s_H(p)\) rather than \(1/q_p\) for the Wieferich terms, gives
\[
 F_c(N)\ \ge\ M\,[1-S_u(Q)-\mathcal T(H)]-C_c(N).                     \tag{9}
\]
Thus even one fixed admissible anchor with \(S_u(Q)+\mathcal T(H)<1\) yields positive upper natural density of squarefree values if \(\liminf_{N\to\infty}C_c(N)/N=0\), and positive lower natural density if \(C_c(N)=o(N)\). In the latter case its lower density is at least \((1-S_u(Q)-\mathcal T(H))/H\).

In particular suppose that
\[
                         \sum_{p\in W_c}1/q_p<\infty .               \tag{10}
\]
For any \(\eta>0\), choose \(Q\) fixed and large enough that \(S_u(Q)+\sum_{p\in W_c,\ p>Q}1/q_p<\eta\), and take (2). Then \(\mathcal T(H)\le\sum_{p\in W_c,\ p>Q}1/q_p\), since all compatible primes satisfy \(q_p\mid s_H(p)\). Formula (9) becomes
\[
                     F_c(N)\ge (1-\eta)\lfloor(N-n_0)/H\rfloor-C_c(N). \tag{11}
\]
If the fixed shift were eventually nonsquarefree, \(F_c(N)=O(1)\), and (11) forces \(\liminf C_c(N)/N\ge(1-\eta)/H>0\) for \(0<\eta<1\). More strongly, on any multiplier interval of length \(M\), (5) and the nonprivate Wieferich union bound \(2M\sum_{p\in W_c,\ p>Q}1/q_p\) show that all but at most \(2\eta M\) rows have only private owners. Once the interval lies above the eventual-bad threshold, these surviving rows require at least \((1-2\eta)M\) distinct actual private primes, not merely the prefix count. Under (10) this is an all-integer, near-full-relative-density strengthening of the previous positive-density-family criterion. Neither (10) nor sublinear prefix-owner growth is known in general.

## 3. A weighted growing-anchor bound for all integer multipliers

We next obtain a different, unconditional alternative involving the **number** of actual Wieferich owners. The anchor controls the excess of the reciprocal target order above a chosen cap, rather than requiring complete clearance of the low-order menu. Fix parameters \(0\le\theta\le1\) and \(0<\delta<1\), and let \(Q\to\infty\) through integers. For \(q\ge2\), define
\[
 f_{\theta,Q}(q)=
 \begin{cases}
    1/q,&q\le\theta Q,\\
    1/q-1/Q,&\theta Q<q\le Q,\\
    0,&q>Q.
 \end{cases}                                                       \tag{12}
\]
This nonnegative function satisfies
\[
              1/q\le f_{\theta,Q}(q)+\frac{\mathbf1_{\{q>\theta Q\}}}{Q}
                           \quad (q\ge2).                           \tag{13}
\]
In fact equality holds up to \(Q\).

For \(2\le q\le Q\) let \(P^-(q)\) be its least prime factor. Put
\[
 \begin{split}
 a_\ell&=\sum_{\substack{2\le q\le Q\\P^-(q)=\ell}}
                         \varphi(q)f_{\theta,Q}(q)\quad(\ell\le Q\text{ prime}),\\
 J&=\sum_{\ell\le Q,\ \ell\ {\rm prime}}\sqrt{a_\ell},\qquad
 K=\frac{h_*}{2\delta},\\
 k_\ell&=\left\lceil\frac{\max(2\log Q,KJ\sqrt{a_\ell})}{\log\ell}\right\rceil,
 \qquad H=\prod_{\ell\le Q,\ \ell\ {\rm prime}}\ell^{k_\ell}.
 \end{split}                                                       \tag{14}
\]
The max ensures that the anchor satisfies the two conditions even for \(a_\ell=0\).

### Weighted norm capacity of actual compatible owners

For any prime \(p>Q\) that can genuinely own an anchored row (3) and has \(q=q_p\le Q\), \(p\nmid q\). The kernel of reduction from units modulo \(p^2\) to units modulo \(p\) has order \(p\), so \(d_p=q\). Therefore \(p^2\mid A^q-B^q\), and in the factorization \(A^q-B^q=\prod_{e\mid q}\Phi_e(A,B)\) into homogeneous cyclotomic polynomials no factor with \(e<q\) is divisible by \(p\): otherwise \(p\mid A^e-B^e\) contradicts the exact residue order \(q\). It follows that
\[
                             p^2\mid\Phi_q(A,B).                     \tag{15}
\]

For each prime \(\ell\mid q\), \(\ell\le Q<p\). Write \(d_b=\operatorname{ord}_p b\) and recall that \(m_p=d_b\) or \(p d_b\). Since \(q\mid s_H(p)\) at a contact,
\[
 1\le v_\ell(q)\le v_\ell(s_H(p))
           =\max(0,v_\ell(d_b)-k_\ell).
\]
Thus \(v_\ell(d_b)\ge k_\ell+v_\ell(q)\). Consequently
\[
                 \log p\ \ge\ \log q+\sum_{\ell\mid q}k_\ell\log\ell
                      =:D(q)>0,                                   \tag{16}
\]
using \(d_b\mid p-1\). This includes cancellation in the integer multiplier and both native order types.

The homogeneous cyclotomic norm satisfies uniformly in \(q\ge2\)
\[
                    \log|\Phi_q(A,B)|\le h_*\varphi(q)+O_{A,B}(1).    \tag{17}
\]
For example factor out the larger absolute base from the identity
\(\Phi_q(A,B)=\prod_{e\mid q}(A^e-B^e)^{\mu(q/e)}\); the logarithmic corrections are bounded by the absolutely convergent sum of \(|\log|1-r^e||\), where \(r\) is the ratio of the smaller to the larger base in absolute value, with its sign. This is valid because \(|A|\ne B\). By (15) and (16), the number of distinct compatible owner primes with \(q_p=q\) is at most \((h_*\varphi(q)+O(1))/(2D(q))\), including any such prime that has an actual contact at any positive integer multiplier. Hence
\[
 \sum_{\substack{p>Q,\ {\rm compatible\ owner}\\q_p\le Q}}f_{\theta,Q}(q_p)
 \le \frac{h_*}{2}\sum_{2\le q\le Q}
                   \frac{\varphi(q)f_{\theta,Q}(q)}{D(q)}+o(1)
 \le \delta+o(1).                                                   \tag{18}
\]
For the last bound, group by \(\ell=P^-(q)\), use \(D(q)\ge k_\ell\log\ell\ge KJ\sqrt{a_\ell}\) on all groups with \(a_\ell>0\), and obtain \(\sum_{\ell:a_\ell>0}\sqrt{a_\ell}/(KJ)=1/K\). The replacement of \(O(1)\) from (17) by \(o(1)\) in the weighted sum is justified as follows. The main weighted sum \(\sum \varphi(q)f_{\theta,Q}(q)/D(q)\) is bounded by \(1/K\). Given a fixed integer \(R\ge2\), the norm-error sum for \(q>R\) is bounded by \(O((K\inf_{q>R}\varphi(q))^{-1})\), and \(\inf_{q>R}\varphi(q)\to\infty\) (for instance \(\varphi(q)\ge\sqrt{q/2}\)). For \(q\le R\), each contribution tends to zero because \(D(q)\ge2\log Q\). Take first \(Q\to\infty\) then \(R\to\infty\). The estimate (18) is uniform over interval lengths and includes no distribution assumption on actual phases.

For \(\theta=1\), (18) bounds the entire reciprocal weight of compatible owners with \(q_p\le Q\). In particular these owners account for at most \((\delta+o(1))M+O(Q^2)\) bad multipliers in an interval of length \(M\): each phase class covers at most \(M/s_H(p)+1\le M/q_p+1\), and (15), (17) give \(O_{A,B}(Q^2)\) distinct primes over this finite menu. For \(\theta=0\), (18) instead bounds the excess \((1/q_p-1/Q)_+\), saving anchor cost while retaining a useful count alternative.

### Cost of the optimized anchor

Let
\[
                         I_\theta=\theta+\frac23(1-\theta)^{3/2}.
\]
We have
\[
                       J=(I_\theta+o(1))\,\frac{Q}{\log Q}.          \tag{19}
\]
For \(\ell\le\sqrt Q\), \(a_\ell\le Q/\ell\), so their total contribution is at most \(\sqrt Q\sum_{j\le\sqrt Q}j^{-1/2}=O(Q^{3/4})\). For \(\ell>\sqrt Q\), the only \(q\le Q\) with \(P^-(q)=\ell\) is \(q=\ell\). Thus \(\sqrt{a_\ell}=\sqrt{1-1/\ell}\) if \(\ell\le\theta Q\), and \(\sqrt{(1-1/\ell)(1-\ell/Q)}\) otherwise. The prime number theorem, by partial summation (or bounded Riemann sums on fixed subintervals of \((0,1]\)), yields the main term \(Q/\log Q\) times
\[
                 \int_0^\theta 1\,dx+\int_\theta^1\sqrt{1-x}\,dx
                        = I_\theta .
\]
The discarded initial portion \(x\in(0,\varepsilon)\) contributes \(O(\pi(\varepsilon Q))\), and can be made arbitrarily small relative to \(Q/\log Q\); this handles the endpoint at zero. All weights are bounded by one in the prime range.

From the max and rounding in (14),
\[
                   \log H=KJ^2+O(Q)
                         =\left(\frac{h_* I_\theta^2}{2\delta}+o(1)\right)
                                      \frac{Q^2}{(\log Q)^2}.        \tag{20}
\]
Indeed the total extra contribution beyond \(KJ\sqrt{a_\ell}\) is at most \(2\log Q+\log\ell\) per prime, hence \(O(\pi(Q)\log Q)=O(Q)\). This also treats any zero-weight groups. In particular the cost for the pure excess anchor \(\theta=0\) is \(4/9\) times the full low-order anchor \(\theta=1\) to leading order.

## 4. An unconditional quantitative growth alternative for an eventual-bad cover

Take any interval of \(M\) consecutive positive integer multipliers with the anchor (14), and let
\[
 W^{\rm rec}_{\theta}(H,M)=
 \#\{p\in\mathcal P\cap W_c:s_H(p)\le M,\ q_p>\theta Q\}.
\]
This is a count of distinct **actual** nonprivate Wieferich owners on those rows, with the order threshold indicated; \(\mathcal P\) is as in Section 1. Equations (6), (13), and (18) give
\[
       \frac{D}{M}
          \le S_u(Q)+\delta+o(1)
                +\frac{W^{\rm rec}_{\theta}(H,M)}{Q}
                +\frac{|\mathcal P|}{M}.                            \tag{21}
\]
The \(o(1)\) is as \(Q\to\infty\) for fixed \(A,B,\theta,\delta\), independent of \(H,M\) (where \(H\) is (14)) and interval location. The same argument with (7) replaces \(S_u(Q)\) by \(2S_u(Q)\) and the final term by
\[
 \frac{|\mathcal P_{>M}|}{M}
 +\frac{\#\{p\in\mathcal P\cap W_c:s_H(p)\le M\}}{M}.                 \tag{22}
\]
This version isolates private-owner growth explicitly.

For illustration, with \(\theta=1\), \(Q=\lfloor\sqrt{\log N}(\log\log N)^{1-\varepsilon}\rfloor\), \(0<\varepsilon<1\), and any fixed \(\delta>0\), (20) gives \(H=N^{o(1)}\). In the prefix multiplier interval \(1\le m\le M=\lfloor(N-n_0)/H\rfloor=N^{1-o(1)}\), (21) implies that an eventual-bad cover must have either a proportionate number of distinct prefix owners (on the scale \(M\)), or on the scale \(Q\) distinct actual nonprivate Wieferich owners of target order \(q_p>Q\), with the precise tradeoff given by (21). This is independent of either reciprocal convergence or sublinear prefix-owner growth.

A sharper count tradeoff, optimized against the *observed* sublinear prefix ratio, follows.

**Growth theorem.** Suppose the fixed shift is eventually nonsquarefree. Consider any infinite sequence of increasing prefix endpoints \(N\) for which
\[
             B_N=\frac{N}{1+C_c(N)}\longrightarrow\infty,
                       \qquad L_N=\log B_N .                        \tag{23}
\]
(If no such subsequence exists, the prefix-owner count already has linear lower growth.) Fix \(0\le\theta\le1\), \(0<\delta,\tau<1\) and any
\[
                     0<\kappa<\sqrt{\frac{\delta\tau}{2h_* I_\theta^2}} .
\]
For these endpoints let \(Q=\lfloor\kappa\sqrt{L_N}\log L_N\rfloor\) (large enough that \(Q\ge2\)). Then there are at least
\[
                   (1-\delta-o(1))\,\kappa\sqrt{L_N}\log L_N       \tag{24}
\]
distinct actual Wieferich owners by the endpoint \(N\), each with \(q_p>\theta Q\), and indeed nonprivate on the same anchored prefix multiplier interval.

**Proof.** Choose the anchor (14). Since \(\log Q\sim\frac12\log L_N\), (20) gives
\[
 \log H=\left(\frac{2h_* I_\theta^2\kappa^2}{\delta}+o(1)\right)L_N<\tau L_N
\]
eventually. Thus \(H\le B_N^\tau\le N^\tau\) and \(M=\lfloor(N-n_0)/H\rfloor\sim N/H\to\infty\). Moreover
\[
                  C_c(N)/M=O(B_N^{\tau-1})=o(1).
\]
Every prime counted in \(\mathcal P\) on \(1\le m\le M\) is included in \(C_c(N)\), by definition. Since all but finitely many original row indices are nonsquarefree, \(D/M\to1\) on these actual anchored rows. Substitute into (21), use (1), and obtain \(W^{\rm rec}_{\theta}(H,M)\ge(1-\delta-o(1))Q\). This proves (24). \(\square\)

In particular take \(\theta=0\), so \(I_0=2/3\) and \(q_p>0\) imposes no extra restriction. For fixed \(\delta,\tau\) let \(\kappa\) approach its admissible upper bound, then take \(\tau\) arbitrarily close to one. The constant in the resulting lower bound on \(\liminf W_c(N)/(\sqrt{L_N}\log L_N)\) is
\[
                 \frac{(1-\delta)\sqrt{\delta}}{I_0\sqrt{2h_*}}.
\]
It is maximized at \(\delta=1/3\), since \((1-\delta)^2\delta\) has derivative \((1-\delta)(1-3\delta)\). Hence every eventual-bad cover satisfies, on **any** subsequence obeying (23),
\[
 \boxed{\displaystyle
       \liminf\frac{W_c(N)}
                        {\sqrt{\log B_N}\,\log\log B_N}
                           \ \ge\ \frac1{\sqrt{6\log\max(|c|,b^{n_0})}} .
       }                                                            \tag{25}
\]
All parameters are fixed before taking the limit; taking their suprema afterward justifies the sharp stated lower constant from this bound. The unweighted threshold case \(\theta=1\) gives the smaller constant \(\sqrt{2/(27h_*)}\) but requires all the counted recurrent Wieferich owners to have target order \(q_p>Q\).

For example, if along a subsequence \(C_c(N)\le N^{1-\sigma+o(1)}\) for some fixed \(0<\sigma<1\), then \(L_N\ge(\sigma-o(1))\log N\), and (25) forces
\[
              \liminf\frac{W_c(N)}{\sqrt{\log N}\log\log N}
                            \ge \sqrt{\frac{\sigma}{6h_*}}.          \tag{26}
\]
Thus a power-sublinear actual prefix-owner subsequence together with \(W_c(N)=o(\sqrt{\log N}\log\log N)\) along it proves infinitely many genuinely squarefree values. More generally, any violation of (25) along a subsequence satisfying (23) has the same consequence. This criterion does **not** require the reciprocal series (10) to converge.

To summarize the scope: all-integer recurrent ordinary owner coverage is unconditionally small on anchors (5). The fixed-anchor criterion (11) gives a density consequence under stated assumptions. The weighted growing-anchor theorem (25) places an unconditional quantitative restriction on the actual Wieferich support of any eventual-bad cover with sublinear prefix growth. It neither establishes such sublinear prefix growth nor bounds the unrestricted private owner inventory, and it does not resolve either fixed-shift case of Erdős #1102.

## 5. Adaptive anchors and distinct target-order diversity

The preceding theorem counts actual prime owners. Distinct target orders carry additional information: a large number of primes with the same order cannot be treated as a large number of independent orders. We give two adaptive-anchor restrictions. The first counts the target orders of native base-\(b\) Wieferich owners alone. The second uses a stronger diversity functional over the slightly larger class of owners that are Wieferich for the fixed rational target \(u\). Both results remain conditional in their application to a sublinear prefix-owner subsequence, but their necessary inequalities for eventual-bad covers are unconditional.

Throughout this section take endpoints \(N\) with \(B_N=N/(1+C_c(N))\to\infty\), write \(L=L_N=\log B_N\), and let \(Q_0=\max(2,\lfloor L^{1/4}\rfloor)\). Start with the canonical anchor (2) for \(Q_0\), denoted \(H_0\); it absorbs all primes at most \(Q_0\) and has \(\log H_0=O(Q_0)=o(L)\), by the prime-count bound. Multiplying \(H_0\) by any integer preserves clearance of these primes. We will use \(H=H(N)\) and \(M=\lfloor(N-n_0)/H\rfloor\) as in Section 4. Whenever \(\log H\le\tau L\) for a fixed \(\tau<1\), we have \(M\to\infty\) and \(C_c(N)/M=O(B_N^{\tau-1})=o(1)\).

### 5.1 A reusable norm capacity for a chosen target order

For any actual owner \(p\) with \(q_p=d_p=q\), one has \(p\nmid q\), \(q\mid p-1\), and \(p^2\mid\Phi_q(A,B)\), by the argument for (15). This holds whether or not \(q\le Q_0\), and whether or not \(p\) is Wieferich for \(b\). Suppose \(p\) is compatible with an anchor \(H\), so \(q\mid s_H(p)\), and \(\ell\mid q\) is prime. If \(\ell^k\mid H\), then \(\ell\ne p\) and the argument of (16) gives
\[
                              q\,\ell^k\mid p-1.                    \tag{27}
\]
Here \(q\mid d_b\), and the exponent condition for \(\ell\) follows from the order of \(b^H\), even if \(p\mid H\).

Fix a distinct target order \(q\ge2\), a prime divisor \(\ell\) of \(q\), and a real capacity threshold \(T>0\). If \(\log q\ge T\), then \(\log p\ge T\) for every corresponding owner automatically. Otherwise one can ensure \(\log p\ge T\) for every compatible owner with this \(q\) by incorporating
\[
                       \ell^{\lceil(T-\log q)/\log\ell\rceil}
\]
into the anchor, using (27). The added logarithmic cost is at most \(T-\log q+\log\ell\le T\). Consequently, by (17), as soon as this threshold holds, the number of distinct compatible actual owner primes with order \(q\) and \(q_p=d_p\) is at most
\[
                           \frac{h_*\varphi(q)+O_{A,B}(1)}{2T}.       \tag{28}
\]
This is an all-height bound. It applies to a chosen finite order inventory, such as that of all owners occurring by an endpoint \(N\), without imposing any order cutoff independent of the inventory.

### 5.2 Distinct native Wieferich target orders

For a prefix endpoint \(N\), define the set of distinct native Wieferich target orders
\[
 \mathcal D_W(N)=\{q_p:p\in W_c,\ p^2\mid b^n+c\text{ for some }1\le n\le N\},
 \qquad K_W(N)=|\mathcal D_W(N)|.
\]
Each order is at least two by the seed. An eventual-bad cover with sublinear prefix-owner growth must satisfy
\[
 \boxed{\displaystyle
   \liminf\frac{K_W(N)}{(\log B_N)^{1/3}}
        \ \ge\ \left(\frac{2\log 2}{h_*^2}\right)^{1/3}
     }                                                              \tag{29}
\]
on every subsequence with \(B_N\to\infty\).

**Construction and proof.** Write \(K=K_W(N)\). Choose a real \(T>0\). For each distinct \(q\in\mathcal D_W(N)\) with \(\log q<T\), choose one prime divisor \(\ell\) and incorporate the power specified in Section 5.1. For repeated selected primes take the maximum requested exponent. There are at most \(K\) distinct selected root primes, each with \(\log\ell\le\log q<T\); the total logarithmic exponent cost is at most \(KT\). Each compatible native Wieferich owner by \(N\) now has \(\log p\ge T\), and (28) bounds their total reciprocal order weight by
\[
                \sum_{p}\frac1{q_p}
                   \le \frac{h_*K}{2T}
                          +O_{A,B}\!\left(\frac{\log(K+1)}T\right).   \tag{30}
\]
Indeed \(\varphi(q)/q\le1\) for each distinct \(q\), and the sum of \(1/q\) over \(K\) distinct integers \(q\ge2\) is at most \(\sum_{j=2}^{K+1}1/j=O(\log(K+1))\). The sum on the left is over compatible native Wieferich owners occurring by \(N\).

The extra root primes might exceed \(Q_0\), so ordinary owners dividing the enlarged anchor require care. We handle them by screening the entire prime-factor closure of the selected roots: from every prime \(r\) in the closure, include every prime dividing \(r-1\), recursively down to 2. This is a finite closure of primes because each descendant is smaller than its parent. Multiply the anchor additionally by
\[
                         \prod_{r\ {\rm in\ closure}}r(r-1).
\]
Every prime factor of this product lies in the closure, and for each prime \(r\nmid b\) in the closure its order modulo \(r^2\) divides \(r(r-1)\), so it is screened by the seed. Every prime dividing the final anchor is now screened: the primes from \(H_0\) are at most \(Q_0\), and all additional prime factors lie in the closure. Thus every actual ordinary owner on these anchored rows has \(p>Q_0\) and \(p\nmid H\), and (4) applies with \(Q_0\) in place of \(Q\).

For clarity, the closure cost is bounded elementarily. Start with a root prime \(\ell\), form the tree of its recursively chosen distinct prime factors of each \(r-1\) (allow repetitions across branches when upper-bounding), and note that at each generation the sum of the logarithms of all child primes is at most the sum of the logarithms of all parent primes. For \(r\ge5\), each prime factor of \(r-1\) is at most \((r-1)/2<r/2\), because \(r-1\) is even and composite. The final chain \(3\to2\) is the only possible exception to halving. There are at most \(2+\log\ell/\log2\) nonempty generations, counting the root. Consequently the sum of logarithms of distinct primes in the closure of this root is at most
\[
                     (2+\log\ell/\log2)\log\ell .
\]
Summing over at most \(K\) roots, each with \(\log\ell<T\), bounds the logarithm of the product of \(r(r-1)\) by \(2K(2T+T^2/\log 2)\). The final anchor therefore satisfies
\[
                         \log H\le \frac{2}{\log 2}KT^2+5KT+O(Q_0). \tag{31}
\]
The augmentation only increases the compatible-owner height threshold and does not affect (30).

Suppose, contrary to (29), that there is a further subsequence with \(K\le\kappa L^{1/3}\) for a fixed \(\kappa<(2\log 2/h_*^2)^{1/3}\). Choose \(0<\delta<1\) so close to one that \(h_*^2\kappa^3/(2\delta^2\log 2)<1\), and set \(T=h_*K/(2\delta)+L^{1/6}\). Formula (30) is at most \(\delta+o(1)\). For (31),
\[
 KT^2\le\frac{h_*^2}{4\delta^2}K^3+O(K^2L^{1/6}+KL^{1/3})
        \le \frac{h_*^2\kappa^3}{4\delta^2}L+o(L).
\]
Hence (31) gives \(\log H\le\tau L\) for some fixed \(\tau<1\) eventually. Consider the actual rows \(1\le m\le M\) of this anchor. The same finite phase-class counting as in (6), or its proof, gives
\[
             D/M\le S_u(Q_0)+\delta+o(1)+C_c(N)/M=\delta+o(1).
\]
Here the ordinary reciprocal bound holds because every prime dividing \(H\) is screened, and the Wieferich bound uses (30) for the actual prefix inventory. If the shift were eventually nonsquarefree, the left side would tend to one, contradicting \(\delta<1\). This proves (29). The construction also covers \(K=0\) (there are then no extra roots and (30) vanishes). \(\square\)

### 5.3 A stronger prime-transversal diversity bound for target-Wieferich owners

Define the target-Wieferich exceptional owner set by
\[
 \mathcal E_c(N)=\{p:\ p^2\mid b^n+c\text{ for some }1\le n\le N,\
                                  q_p=d_p\},\qquad
 \mathcal D_E(N)=\{q_p:p\in\mathcal E_c(N)\}.
\]
These are the primes at which the rational target \(u=A/B\) has no wild factor in its lifted order, not necessarily the native base-\(b\) Wieferich primes. Every native Wieferich owner is in \(\mathcal E_c(N)\). Every odd ordinary prime \(p\in\mathcal E_c(N)\) must satisfy \(p\mid n-n_0\) at each actual contact: the order of \(b\) modulo \(p^2\) is \(p\,\operatorname{ord}_p b\), and the order of \(u=b^{n-n_0}\) has no factor \(p\), so \(p\) divides the exponent \(n-n_0\). In particular such an ordinary exceptional prime is at most \(N\) for \(N\ge n_0\), since no contact occurs at \(n=n_0\). The prime 2 cannot be in \(\mathcal E_c(N)\), as \(d_2=1\) whenever it is defined and \(q_p>1\) for every owner.

For a finite set \(\mathcal D\) of integers at least two, assign to each \(q\in\mathcal D\) any one prime divisor \(\ell(q)\). Define
\[
   J_*(\mathcal D)=
          \min_{\ell(q)\mid q,\ \ell(q)\ {\rm prime}}
                 \sum_{\ell}
                       \sqrt{\sum_{\substack{q\in\mathcal D\\\ell(q)=\ell}}
                                         \frac{\varphi(q)}q} .      \tag{32}
\]
The sum is over nonempty assigned groups. This minimum exists because there are finitely many assignments; for the empty set it is zero. It penalizes both the number of distinct target orders and the inability to group many orders under a shared prime factor.

**Prime-transversal diversity theorem.** If the shift is eventually nonsquarefree, then on every subsequence with \(B_N\to\infty\),
\[
 \boxed{\displaystyle
          \liminf\frac{J_*(\mathcal D_E(N))}{\sqrt{\log B_N}}
                                 \ \ge\ \sqrt{\frac2{h_*}} .
       }                                                            \tag{33}
\]

**Proof.** A useful difference from Section 5.2 is that we no longer need all the factors of the anchor to be screened. Indeed all compatible owners \(p\notin\mathcal E_c(N)\) on rows by \(N\), after the small prime screen \(H_0\), are odd and satisfy the lifted-order formula for the target itself, \(q_p=p\,d_p\). Since \(q_p\mid s_H(p)\), we have \(p d_p\mid s_H(p)\) for these owners with no condition on the prime factors of \(H\). All the possible exceptional owners, whether ordinary for \(b\) or not, are included in \(\mathcal E_c(N)\).

Write \(\mathcal D=\mathcal D_E(N)\), choose an assignment attaining the minimum in (32), and let \(\mathcal D_\ell=\{q\in\mathcal D:\ell(q)=\ell\}\). Choose a fixed \(C_0\ge0\), depending only on \(A,B\), such that (17) holds as \(\log|\Phi_q(A,B)|\le h_*(\varphi(q)+C_0)\) for all \(q\ge2\). Define
\[
 a_\ell=\sum_{q\in\mathcal D_\ell}\frac{\varphi(q)}q,\quad
 a_\ell^+=\sum_{q\in\mathcal D_\ell}\frac{\varphi(q)+C_0}q,\quad
 J=\sum_\ell\sqrt{a_\ell}=J_*(\mathcal D),\quad
 J^+=\sum_\ell\sqrt{a_\ell^+}.
\]
If \(\mathcal D\ne\varnothing\), set, for any fixed \(0<\delta<1\),
\[
 T_\ell=\frac{h_*}{2\delta}\,J^+\sqrt{a_\ell^+},\qquad
 k_\ell=\left\lceil\frac{(T_\ell-\min_{q\in\mathcal D_\ell}\log q)_+}{\log\ell}
                   \right\rceil,\qquad
 H=H_0\prod_\ell\ell^{k_\ell}.                                      \tag{34}
\]
For the empty inventory set \(H=H_0\).

As in Section 5.1, \(k_\ell\log\ell\le T_\ell\), even if \(k_\ell=0\), because \(\min_{q\in\mathcal D_\ell}\log q\ge\log\ell\). Each compatible owner from \(\mathcal E_c(N)\) with \(q_p\in\mathcal D_\ell\) thus has \(\log p\ge T_\ell\), by (27) when the exponent is positive, and by \(p>q_p\) otherwise. Therefore (28), with the exact constant \(C_0\), gives the two simultaneous bounds
\[
 \begin{split}
   \sum_{\substack{p\in\mathcal E_c(N)\\p\text{ compatible with }H}}\frac1{q_p}
     &\le \frac{h_*}{2}\sum_\ell a_\ell^+/T_\ell=\delta,\\
   \log H &\le O(Q_0)+\sum_\ell T_\ell
               =O(Q_0)+\frac{h_*}{2\delta}(J^+)^2 .
 \end{split}                                                       \tag{35}
\]
These remain valid when \(\mathcal D\) is empty, with the corresponding sums zero.

The uniform norm correction does not change the leading diversity threshold. For every \(\epsilon>0\), take \(R\) fixed so that \(C_0/\varphi(q)\le\epsilon\) for \(q>R\). Then \(a_\ell^+\le(1+\epsilon)a_\ell+c_\ell\), where \(c_\ell\) is the contribution of the error \(C_0/q\) from the finitely many \(2\le q\le R\) assigned to group \(\ell\). By \(\sqrt{x+y}\le\sqrt x+\sqrt y\),
\[
                    J^+\le\sqrt{1+\epsilon}\,J+O_{A,B,\epsilon}(1). \tag{36}
\]
The additive constant is independent of the order inventory and its assignment, since the sum of \(\sqrt{c_\ell}\) is bounded by \(\sum_{q=2}^R\sqrt{C_0/q}\).

Suppose (33) fails, so along some subsequence with \(B_N\to\infty\) one has \(J\le\kappa\sqrt L\) for a fixed \(\kappa<\sqrt{2/h_*}\). Choose \(0<\delta<1\) and \(\epsilon>0\) so that \(h_*(1+\epsilon)\kappa^2/(2\delta)<1\). By (35), (36), and \(Q_0=o(L)\), there is a fixed \(\tau<1\) with \(\log H\le\tau L\) eventually. Hence \(C_c(N)/M=o(1)\) on the anchored prefix interval. Count its nonsquarefree rows with the same union bound as in (6): nonexceptional actual owners contribute at most \(M S_u(Q_0)\) in the reciprocal terms because their target lifted order is \(p d_p\), exceptional owners contribute at most \(\delta M\) by (35), and the rounding and private contributions together cost at most \(C_c(N)\). We obtain \(D/M\le S_u(Q_0)+\delta+C_c(N)/M=\delta+o(1)\), whereas eventual nonsquarefreeness gives \(D/M\to1\). This proves (33). \(\square\)

An immediate consequence is that the number \(K_E(N)=|\mathcal D_E(N)|\) of distinct exceptional target orders satisfies \(\liminf K_E(N)/\sqrt{\log B_N}\ge\sqrt{2/h_*}\), since \(J_*(\mathcal D)\le|\mathcal D|\). More sharply, let \(r_N\) be the cardinality of any set of primes hitting all the exceptional orders (each order is divisible by at least one prime in the set). Assign each order to one such prime. Cauchy–Schwarz gives \(J_*^2\le r_N \sum_{q\in\mathcal D_E(N)}\varphi(q)/q\le r_N K_E(N)\). Thus under eventual nonsquarefreeness,
\[
     \liminf\frac{r_N\sum_{q\in\mathcal D_E(N)}\varphi(q)/q}{\log B_N}
                     \ge\frac2{h_*},\qquad
     \liminf\frac{r_N K_E(N)}{\log B_N}\ge\frac2{h_*}.                 \tag{37}
\]
For example, if all the exceptional target orders on a subsequence are even, or more generally have any fixed common prime divisor, then one may take \(r_N=1\) and their number must be at least \((2/h_*-o(1))\log B_N\). If all are supported on a fixed set of \(r\) primes, their number must similarly grow at least on the scale \(\log B_N/r\).

These adaptive bounds (29), (33), and (37) describe distinct target-order support that any genuine eventual-bad cover with a sublinear prefix-owner subsequence must exhibit. They do not establish sublinear prefix growth, nor exclude all target-Wieferich or private owners. The distinction between the native Wieferich orders in (29) and the larger target-Wieferich exceptional inventory in (33) is essential.

### 5.4 Grouped native-Wieferich divisor diversity

The cube-root count in (29) strengthens to a divisor-assignment functional for the **native** Wieferich orders. For a finite \(\mathcal D\subseteq\{2,3,\ldots\}\) define
\[
 {\cal J}_{2/3}(\mathcal D)=
       \min_{\ell(q)\mid q,\ \ell(q)\ {\rm prime}}
           \sum_\ell\left(\sum_{\substack{q\in\mathcal D\\\ell(q)=\ell}}
                       \frac{\varphi(q)}q\right)^{2/3},              \tag{38}
\]
taking value zero for the empty set. If the fixed shift is eventually nonsquarefree, then on every subsequence with \(B_N\to\infty\),
\[
 \boxed{\displaystyle
   \liminf\frac{{\cal J}_{2/3}(\mathcal D_W(N))}{(\log B_N)^{1/3}}
                      \ \ge\ \left(\frac{2\log 2}{h_*^2}\right)^{1/3}.
       }                                                            \tag{39}
\]

**Proof.** Retain the notation \(L=\log B_N\), \(Q_0=\max(2,\lfloor L^{1/4}\rfloor)\) and base anchor \(H_0\) from the beginning of Section 5. Choose an assignment attaining (38) for \(\mathcal D=\mathcal D_W(N)\), and define \(a_\ell,a_\ell^+\) using the same norm correction \(C_0\) as in Section 5.3. Put \(J=\sum_\ell a_\ell^{2/3}={\cal J}_{2/3}(\mathcal D)\) and \(J^+=\sum_\ell(a_\ell^+)^{2/3}\). For nonempty groups and a fixed \(0<\delta<1\), use thresholds
\[
 T_\ell=\frac{h_*}{2\delta}J^+(a_\ell^+)^{1/3},\qquad
 k_\ell=\left\lceil
     \frac{(T_\ell-\min_{q:\ell(q)=\ell}\log q)_+}{\log\ell}
          \right\rceil .                                          \tag{40}
\]
Incorporating \(\ell^{k_\ell}\) ensures \(\log p\ge T_\ell\) at every compatible native Wieferich owner of any assigned order, by (27). The exact norm capacity gives total reciprocal weight of compatible native Wieferich owners by \(N\) at most
\[
                  \frac{h_*}{2}\sum_\ell a_\ell^+/T_\ell=\delta .
\]
The equalities \(\sum_\ell(a_\ell^+)^{2/3}=J^+\) and
\[
                   \sum_\ell T_\ell^2=\frac{h_*^2}{4\delta^2}(J^+)^3 \tag{41}
\]
explain the exponent \(2/3\). For the empty inventory all extra sums and factors are absent.

As in Section 5.2, screen the prime-factor closure of the selected roots \(\ell\) (those with \(k_\ell>0\)) by multiplying the anchor additionally by \(\prod_{r\ {\rm in\ closure}}r(r-1)\). Each selected root has \(\log\ell<T_\ell\), and \(k_\ell\log\ell\le T_\ell\). The closure bound already proved in Section 5.2 gives
\[
                  \log H\le O(Q_0)+\frac2{\log2}\sum_\ell T_\ell^2
                                      +5\sum_{\ell:k_\ell>0}T_\ell.  \tag{42}
\]
Every prime factor of this anchor is screened, so all ordinary compatible owners obey (4). For any fixed \(T_0>0\), the selected roots with \(T_\ell\le T_0\) lie among the finitely many primes \(\ell\le e^{T_0}\), hence their total \(T_\ell\)-sum is \(O_{T_0}(1)\), regardless of \(N\). For the others \(T_\ell\le T_\ell^2/T_0\). Therefore (41) and (42) imply
\[
        \log H\le O(Q_0)+O_{T_0}(1)
               +\left(\frac2{\log2}+\frac5{T_0}\right)
                  \frac{h_*^2}{4\delta^2}(J^+)^3.                  \tag{43}
\]

The error correction is uniform over assignments: for any \(\epsilon>0\), split the finitely many \(q\le R\) as in (36), so \(a_\ell^+\le(1+\epsilon)a_\ell+c_\ell\), with \(\sum_\ell c_\ell^{2/3}\le\sum_{q=2}^R(C_0/q)^{2/3}=O_{A,B,\epsilon}(1)\). Subadditivity of the \(2/3\)-power gives
\[
                      J^+\le(1+\epsilon)^{2/3}J+O_{A,B,\epsilon}(1). \tag{44}
\]
Suppose that (39) fails along a subsequence with \(B_N\to\infty\), so \(J\le\kappa L^{1/3}\) for fixed \(\kappa<(2\log2/h_*^2)^{1/3}\). Choose fixed \(\delta<1\) sufficiently close to one, \(\epsilon>0\) sufficiently small, and \(T_0\) sufficiently large that
\[
        \left(\frac2{\log2}+\frac5{T_0}\right)
               \frac{h_*^2(1+\epsilon)^2\kappa^3}{4\delta^2}<1.
\]
Equations (43), (44) and \(Q_0=o(L)\) give \(\log H\le\tau L\) eventually for some fixed \(\tau<1\); hence \(C_c(N)/M=o(1)\). Counting actual bad rows on the anchored multiplier prefix now gives \(D/M\le S_u(Q_0)+\delta+C_c(N)/M=\delta+o(1)\), whereas eventual nonsquarefreeness gives \(D/M\to1\). This proves (39). \(\square\)

In particular, if \(r_N\) primes hit every order of \(\mathcal D_W(N)\), assign each order to one of them. By concavity, \(\sum_\ell a_\ell^{2/3}\le r_N^{1/3}(\sum_\ell a_\ell)^{2/3}\). Thus (39) implies
\[
 \liminf\frac{r_N\left(\sum_{q\in\mathcal D_W(N)}\varphi(q)/q\right)^2}{\log B_N}
                      \ge\frac{2\log2}{h_*^2},
 \qquad
 \liminf\frac{r_N K_W(N)^2}{\log B_N}\ge\frac{2\log2}{h_*^2}.        \tag{45}
\]
This is a native-Wieferich prime-transversal restriction, rather than the larger target-Wieferich inventory in (37). It recovers (29) since \({\cal J}_{2/3}(\mathcal D)\le|\mathcal D|\), and for an inventory sharing a common prime divisor (even one varying with \(N\)), (45) forces \(K_W(N)\) on at least the \(\sqrt{\log B_N}\) scale. These are still necessary restrictions on eventual-bad covers with a sublinear prefix-owner subsequence, not an exclusion of all such covers.

If one **fixed finite** set \(S\) of primes hits every native Wieferich target order on the subsequence, the closure has bounded cost independent of \(N\), giving a stronger specialization:
\[
       \liminf\frac{|S|\sum_{q\in\mathcal D_W(N)}\varphi(q)/q}{\log B_N}
                   \ge\frac2{h_*},\qquad
       \liminf\frac{|S|K_W(N)}{\log B_N}\ge\frac2{h_*}.               \tag{46}
\]
Indeed assign each order to a divisor in \(S\), and now use the square-root thresholds (34) on the native Wieferich inventory. Screen the prime-factor closure of \(S\) as in Section 5.2, at the fixed additional logarithmic cost \(O_S(1)\). All ordinary owners again obey (4), the native Wieferich reciprocal mass is at most \(\delta\), and \(\log H\le h_*(J^+)^2/(2\delta)+O(Q_0)+O_S(1)\), where \(J=\sum_\ell\sqrt{a_\ell}\) and \(J^+\) is its norm-corrected version. Estimate (36) is uniform and \(J^2\le |S|\sum_{q\in\mathcal D_W(N)}\varphi(q)/q\). If the first bound in (46) fails, choose \(\delta<1\) close to one and the norm-correction parameter small enough that \(\log H\le\tau L\) for fixed \(\tau<1\), exactly as in Section 5.3. The same contradiction \(D/M\le\delta+o(1)\) proves (46); the second bound follows from \(\varphi(q)/q\le1\). In contrast to (45), this specialization uses the fixed identity of the primes in the transversal, not only its cardinality.
