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
