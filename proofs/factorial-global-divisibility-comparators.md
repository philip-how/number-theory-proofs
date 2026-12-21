# Global nested factorial comparators with eventually growing square failures

*AI-assisted proof note, 21 December 2026. This is an obstruction to certain proof strategies for Erdős #1102, not a theorem about squarefreeness of the actual integers \(n!+c\). The construction and local-control/density arguments were checked in separate AI reviews.*

The [earlier comparison blocks](factorial-exact-recurrence-squarefree-patterns.md) preserve exact factorial recurrence within growing finite blocks, and the [smooth-radical comparisons](factorial-exact-radical-smooth-comparisons.md) preserve much stronger per-row radical and relative-approximation data. Here instead we preserve a **single global integer divisibility chain**, exact consecutive-factorial recurrence on a density-one set of indices, and asymptotically exact local valuations. The comparison is less close numerically than the earlier exponential relative-error constructions, but no independent block seed or quotient by another integer is used.

## Theorem

Let \(f:\mathbb N\to(0,\infty)\) be any function tending to infinity, however slowly. There is a strictly increasing sequence of positive integers \(F_n\) (the initial finitely many values may be chosen as \(n!\)), with integer ratios \(r_n=F_n/F_{n-1}\) for \(n\ge2\), such that:

1. For all sufficiently large \(n\),
   \[
   0<\frac{F_n}{n!}-1\le\frac{f(n)}{n},\qquad
   |r_n-n|\le f(n).
   \]
2. \(r_n=n\) outside a set of natural density zero.
3. For every fixed prime \(q\), for all sufficiently large \(n\),
   \[
   0\le v_q(n!)-v_q(F_n)\le \lfloor\log_q n\rfloor.
   \]
   Moreover, there is a function \(g(n)\to\infty\) such that, on a set of rows of natural density one, \(v_q(F_n)=v_q(n!)\) **simultaneously for every prime \(q\le g(n)\)**. In particular every fixed positive integer divides all sufficiently large \(F_n\).
4. For every fixed nonzero signed integer \(c\), there are primes \(p_n(c)\to\infty\), defined for every sufficiently large row, such that
   \[
   v_{p_n(c)}(F_n+c)\longrightarrow\infty.
   \]
   In particular this strictly increasing sequence has Erdős's property \(P\): every fixed positive translate is nonsquarefree eventually.

The accuracy scale has an arithmetic lower boundary. If a positive integer divisibility chain \(G_{n-1}\mid G_n\) satisfies \(G_n/n!=1+o(1/n)\), then \(G_n=n!\) eventually. Thus an arbitrarily slowly divergent factor above relative scale \(1/n\) permits the construction, whereas an error of smaller order forces the exact factorial tail. The one-sided unit boundary is classified in §8 below; larger bounded factors are not decided here.

## 1. Feedback and the width budget

For sufficiently large \(n\), choose a nondecreasing integer function
\[
 w(n)=\left\lfloor\min\left(\sqrt n,\frac1{100}\inf_{m\ge n} f(m)\right)\right\rfloor .
\]
It tends to infinity and is eventually positive. We will choose special indices, called resets, where a multiplier is selected in a prescribed residue class. Between resets use \(r_n=n\) exactly.

Put \(\rho_n=F_n/n!\). At a reset \(n\), pick a positive integer \(r_n\) strictly above \(n/\rho_{n-1}\) and at distance at most \(w(n)\) above it. Then
\[
 0<\rho_n-1\le \rho_{n-1}w(n)/n.
 \tag{1}
\]
When \(\rho_{n-1}\le2\), this is at most \(2w(n)/n\). Between resets \(\rho_n\) is constant. Initialize with the true factorials until a sufficiently large first reset. We will arrange that between a reset \(s\) and the next reset, \(n\le2s\). It follows from (1) by induction that \(\rho_n\le2\), and eventually
\[
 0<\rho_n-1\le4w(n)/n .
 \tag{2}
\]
At a reset, the distance between \(n\) and the real target \(n/\rho_{n-1}\) is at most \(n(\rho_{n-1}-1)\le8w(n)\) for large \(n\). Thus \(|r_n-n|\le9w(n)\); at other indices the difference is zero. These bounds fit inside the stated \(f\)-tolerance.

The Chinese remainder constraints below will have modulus at most the width budget. In addition, at some steps we must avoid divisibility of \(r_n\) by a finite list of \(B\) reserved primes, each prime greater than \(B\) and coprime to the modulus \(M\). Among the first \(B+1\) representatives of one CRT class strictly above the real target, each reserved prime rules out at most one representative. There is therefore a permissible representative at distance at most \((B+1)M\). Whenever reservation is in effect, we wait until the bound on this latter quantity fits inside \(w(n)\).

## 2. Stage constraints and exact blocks

Enumerate all nonzero signed integers as \(c_1,c_2,\dots\), for example \(1,-1,2,-2,\ldots\). Stage \(t\ge1\) covers \(c_1,\ldots,c_t\), has maximum exact block length \(t\), and prescribes exact square depth \(d_t=t+2\).

Choose a pool \(\mathcal P_t\) of \(t^2\) distinct primes, each greater than \(t\) and \(\max_{i\le t}|c_i|\), satisfying
\[
 \sum_{p\in\mathcal P_t}1/p\le2^{-t}.
\]
Primes can be chosen arbitrarily large, and the choice and preservation of their units across stages are explained below. Let
\[
 Q_t=\prod_{p\in\mathcal P_t}p^{d_t+1},\qquad
 L_t=4t,\qquad
 T_t=\prod_{\substack{q\le t\\q\ {\rm prime}}}q^{L_t+1},
 \qquad M_t=Q_tT_t.
\]

Suppose we are at a reset index \(n\) of stage \(t\), with \(F_{n-1}\) a unit at every prime of \(\mathcal P_t\). Choose a block consisting of rows \(n,\dots,n+\ell-1\), where \(1\le\ell\le t\). The next reset is \(n+\ell\). Set it to the earliest of \(n+t\) and any strictly future index which is

* a multiple of a prime in the active pool, or a multiple of a prime reserved for a future stage; or
* a multiple of \(q^{L_t}\) for some prime \(q\le t\).

For \(n<j<n+\ell\) use exactly \(r_j=j\). Write \(A_h=(n+1)\cdots(n+h)\) for \(0\le h<\ell\), with \(A_0=1\). These products are units at every active pool prime. Assign a different pool prime to every label \((h,i)\), \(0\le h<\ell,\ 1\le i\le t\), possible because \(\ell t\le t^2\). For its assigned \(p\), impose
\[
 A_h F_n\equiv-c_i+p^{d_t}\pmod {p^{d_t+1}}. \tag{3}
\]
At unused active primes impose \(F_n\equiv1\pmod{p^{d_t+1}}\). The required class of \(F_n\) is a unit at every pool prime since \(p>|c_i|\). Since \(F_{n-1}\) is a unit there, each condition gives a CRT class on \(r_n\), preserving that unit property. Equation (3) gives exact depth \(d_t\) in the shifted comparison at its designated row after multiplying by the exact \(A_h\).

We also control the small prime valuations at resets. For an active small prime \(q\le t\), set
\[
 a_q(n)=\min\big(L_t,\max(0,v_q(n!)-v_q(F_{n-1}))\big)
\]
and require \(r_n\equiv q^{a_q(n)}\pmod {q^{L_t+1}}\). This gives \(v_q(r_n)=a_q(n)\), since \(a_q(n)\le L_t\). The small-prime modulus \(T_t\) is coprime to \(Q_t\), so altogether these conditions give a single class of \(r_n\) modulo \(M_t\). They do not change the exact future multipliers within the block.

## 3. Reservation, transitions, and existence of the whole sequence

For the first pool, start after a large genuine factorial row \(s-1\), when \(w(s)\ge|\mathcal P_1|+1\). Choose the primes of \(\mathcal P_1\) greater than every prime factor of \(F_{s-1}\), also satisfying their size bounds. Before activation use resets with modulus 1, avoiding the reserved primes, and the feedback in §1; wait until \(w(n)\ge M_1\) and the stage start condition below holds. This finite initial waiting period has no asymptotic effect.

During stage \(t\), continue the exact blocks of §2. At an ordinary reset, once \(w(n)\ge (B+1)M_t\), \(B=(t+1)^2\), choose a pool for stage \(t+1\) with primes greater than \(B\), all prime factors of the current \(F_{n-1}\), all active primes, \(t+1\), and the absolute values of the shifts to be covered. Also impose its reciprocal-sum bound. Such a finite prime choice is always possible. Reserve those primes from then on. The block rule stops before every exact multiplier divisible by a reserved prime; the avoidance argument in §1 preserves units at each reset using width \((B+1)M_t\). Consequently \(F\) remains a unit at every reserved prime throughout the wait. If reservation is not yet affordable, continue ordinary blocks without it until it is; \(w(n)\to\infty\). We reserve only once in this stage.

Write the local deficit as
\[
 \Delta_q(n)=v_q(n!)-v_q(F_n).
\]
Stage \(t\) may transition only after every prime \(q\le t\) has attained \(\Delta_q=0\) at some row of that stage. We do not require simultaneous zero. We show below that this condition will eventually hold during the stage. At an ensuing reset \(n\) with \(w(n)\ge M_{t+1}\) and \(n\ge(t+1)^6\), activate the reserved pool, retire the old pool, and begin stage \(t+1\) (without reserving yet another pool at that same reset). The same CRT construction now applies using the new pool. Stage 1 also starts at least at index 2 and sufficiently late for the feedback. All stages obey \(n\ge t^6\) and \(t\le n\).

The stages are finite. All moduli and avoidance costs for a given stage are finite, and \(w(n)\to\infty\). The exact-block length is at most \(t\), so there are infinitely many opportunities to reset if a stage continues indefinitely. Finally the zero-deficit condition is eventually attained, as proved next. These facts justify inductively every stage transition and the existence of the infinite sequence. In particular all its ratios are positive integers, and except for finitely many initial rows they exceed 1 since they are \(n+O(w(n))\).

## 4. Exact control of fixed prime valuations

At an exact step the deficit is unchanged. At a reset in a stage protecting \(q\), putting \(x=v_q(n)\) and \(\Delta=\Delta_q(n-1)\), it becomes
\[
 \Delta'=\Delta+x-\min(L_t,\max(0,\Delta+x)).
 \tag{4}
\]
Once nonnegative it stays nonnegative. If negative, it is nondecreasing until first becoming nonnegative. While a stage continues, every multiple of \(q^{L_t}\) is a reset, so a negative value cannot persist indefinitely: such a reset increases it by at least \(L_t\) unless it becomes nonnegative.

Suppose now that it becomes nonnegative but never hits zero. At every subsequent reset it subtracts the full service \(L_t=4t\) in (4). For any interval of integer indices of length \(h\) ending at \(b\), the total arrivals satisfy
\[
 \sum_{a\le i\le b}v_q(i)\le h/(q-1)+\lfloor\log_q b\rfloor ,
 \tag{5}
\]
by counting multiples of each power of \(q\). There is a reset at least every \(t\) indices. Thus service grows at least as \(4h-O(t)\), exceeding the arrivals \(h/(q-1)+O(\log b)\) as the hypothetical infinite stage proceeds. This contradicts a permanently positive deficit. Each protected prime therefore attains zero eventually, completing the stage-feasibility argument.

After the first stage protecting a fixed \(q\) has attained zero, \(\Delta_q\) is always nonnegative and \(q\) is protected at all subsequent stages. There is also a uniform logarithmic bound. At a row with positive deficit, take the interval from the first positive reset since its most recent zero through the last reset before or at this row. Suppose these positive resets are \(s_1<\cdots<s_m\), with stage numbers \(t_i\). Their gaps satisfy \(s_{i+1}-s_i\le t_i\), even through stage transitions. All these resets charge full \(4t_i\), and
\[
 \sum_i t_i\ge s_m-s_1+1.
\]
All arrivals are among the physical indices from \(s_1\) through \(s_m\); apply (5). Starting from zero the deficit at \(s_m\), and hence at the row in question, is at most \(\lfloor\log_q s_m\rfloor\le\lfloor\log_q n\rfloor\) (the service dominates the linear term in (5)). This proves the pointwise fixed-prime bound in the theorem without accumulating errors across stages.

We next show simultaneous **exact** valuation agreement on a density-one set of rows. In any segment \([a,b]\) of stage \(t\), write \(M=b-a+1\). For a prime \(q\le t-1\), a zero was attained in a previous stage, so the inherited deficit is nonnegative and \(O(\log b)\), uniformly in such \(q\). At resets its update is
\[
 b_i=(b_{i-1}+x_i-4t)_+,\qquad x_i=v_q(\text{reset index}).
\]
A reset with \(x_i\le2t\) and **positive** post-reset deficit reduces the backlog by at least \(2t\). A large-arrival reset can increase it by at most \(x_i\). Consequently the number of small-arrival resets with positive post-deficit is at most
\[
 \frac{b_{\rm init}+\sum_{i:x_i>2t}x_i}{2t}.
\]
The number of large-arrival resets is bounded by \(\sum_{x_i>2t}x_i/(2t)\). Each positive post-reset deficit can cover at most \(t\) physical rows before the next reset; an initial partial block contributes at most \(t\) more. Counting multiples gives
\[
 \sum_{\substack{a\le j\le b\\v_q(j)\ge2t}} v_q(j)
 \le 2t\left(\frac M{q^{2t}}+1\right)
 +\sum_{h>2t}^{\lfloor\log_q b\rfloor}\left(\frac M{q^h}+1\right)
 =O(Mtq^{-2t}+t+\log b).
\]
It follows that in this stage segment the number of rows with nonzero \(q\)-deficit is \(O(Mt q^{-2t}+t+\log b)\). Taking the union over primes \(q\le t-1\) makes this
\[
 O(Mt^2 2^{-2t}+t^2+t\log b). \tag{6}
\]
Summing over stages up to index \(N\), the maximum stage number is at most \(N^{1/6}\). The additive terms in (6) sum to \(O(N^{1/2}+N^{1/3}\log N)=o(N)\); the coefficient \(t^2 2^{-2t}\) of the segment length tends to zero as the stages advance, while every earlier stage is finite. Thus on a density-one set all primes up to \(g(n)=t(n)-1\) have exact valuations, as claimed (one can set \(g=1\) initially).

## 5. Density of exact factorial steps and shift failures

In a stage segment of length \(M\) with fixed reservation status, a reset is due to exhaustion of a length-\(t\) block, a compulsory multiple, or an endpoint. Its total count is bounded by
\[
 O\!\left(\frac{M}{t}+ M\sum_{p\ {\rm active/reserved}}\frac1p
 + M\sum_{q\le t} q^{-4t}+t^2+1\right).
\]
The coefficient of \(M\) tends to zero; there are at most two such segments per stage, and the sum of their \(O(t^2)\) additive costs up to index \(N\) is \(O(N^{1/2})\). Earlier finite stages are negligible. Therefore the total number of resets up to \(N\) is \(o(N)\). This proves assertion 2. In particular, even the global weighted prime-exponent error satisfies
\[
 \sum_q|v_q(F_N)-v_q(N!)|\log q
 \le \sum_{\substack{j\le N\\j\ {\rm reset}}}
       (\log r_j+\log j)=o(N\log N),
\]
because all other multipliers agree exactly and \(r_j=O(j)\). This does not assert equality of the full radicals.

For each fixed \(c=c_i\), stage \(t\ge i\) covers that shift on every block and every row. Equation (3) supplies a genuine designated prime of exact valuation \(d_t=t+2\) of \(F_n+c\). The primes of the pool are greater than \(t\); stage numbers tend to infinity. This proves assertion 4, without depending on the behavior of any other prime factors at that label.

Every fixed prime-power divides \(F_n\) eventually by the deficit bound and Legendre's formula for \(v_q(n!)\). This proves the remaining divisibility statement in assertion 3. The feedback estimates prove assertion 1.

## 6. The relative-error boundary and scope

Let \(G_n\) be positive, with integer ratios \(G_n/G_{n-1}\), and put \(\lambda_n=G_n/n!\). If \(\lambda_n=1+o(1/n)\), then
\[
 \frac{G_n}{G_{n-1}}=n\frac{\lambda_n}{\lambda_{n-1}}=n+o(1).
\]
The ratio is an integer, hence equals \(n\) eventually, so \(\lambda_n\) is constant eventually and must be 1. This proves the lower boundary. In the one-sided case \(1\le\lambda_n\le1+C/n\), the same argument forces eventual equality when \(C<1\), since \(|n(\lambda_n/\lambda_{n-1}-1)|\le C+o(1)\).

The signed deficit update and finite busy-reset potential inequalities in §4 are [kernel-checked in Lean 4.29.0](../formal/GlobalFactorialComparator/BUILDING.md). The CRT construction, asymptotic counting and factorial-divisibility estimates are conventional proofs.

The new infinite comparison is globally nested, closely normalized, and retains the exact multiplier on density-one indices. Its fixed-prime valuations approach those of factorials very strongly, including simultaneous exact agreement over a growing prime range on density-one rows. Yet every fixed translate eventually fails squarefreeness, and with arbitrarily high prime-power witnesses. Thus these qualitative global recurrence, normalization, and local-limit constraints together do not force fixed-shift squarefree infinitude.

The comparison has **not** retained the entire true factorial radical, nor a near-full factorial divisibility sandwich. Its active pool primes deliberately remain units until retirement, even after they lie below the row index. This is essential to the width budget. Nor is its exact recurrence retained at every reset. Consequently none of this is a counterexample about \(n!\) itself; proving or refuting squarefree infinitude for an actual fixed translate remains a separate arithmetic question.


## 7. Preserving global \(n\)-smoothness and all but an arbitrarily slowly growing number of radical primes

The theorem can in fact be strengthened simultaneously. Given also any function \(h(n)\to\infty\), we may require for every sufficiently large \(n\)
\[
 P^+(F_n)\le n,\qquad
 \#\{q\le n:q\text{ prime},\ q\nmid F_n\}\le h(n).
 \tag{7}
\]
More precisely, the only absent primes at most \(n\) will be members of the active or reserved pools. This gives a globally \(n\)-smooth comparison, with a radical contained in the factorial radical and an arbitrarily slowly growing bound on the number of omissions. It still does not give equality of radicals: the active pool primes are necessarily absent.

Here are the changes to the construction, all compatible with the other conclusions.

* Use maximum block length \(H_t=2t\), pool size \(B_t=2t^2\), and service cap \(L_t=8t=4H_t\). In the rule for the next reset, if the nominal endpoint \(n+2t\) is prime, shorten the nominal block by one row, to an endpoint \(n+2t-1\), which is even and composite for all sufficiently large indices. Compulsory multiples (active or reserved prime multiples or \(q^{L_t}\)-multiples) take priority when earlier. It follows that every reset at a prime index can only be at a prime belonging to an active or reserved pool. The nominal block lengths lie in \([2t-1,2t]\), so the reset count bound is unchanged in order. The valuation service and busy-period proofs use only a maximum gap \(H_t\) and capacity \(4H_t\); the large-arrival threshold \(L_t/2\) is now \(4t\) instead of \(2t\), which only improves (6).

* At every reset of stage \(t\), also require \(r_n\equiv0\pmod{\ell_t}\) for an auxiliary prime \(\ell_t>t\) distinct from all pool primes involved in that stage and transition. Choose \(\ell_t\) and wait until stage start \(>4\ell_t\). This is compatible with all protected small-prime and square-witness classes by CRT. Multiply the stage modulus bound by \(\ell_t\). The feedback still gives \(n/2<r_n\le n+w(n)<2n\) eventually, so this multiplier is composite and every one of its prime divisors is at most \(n\). Every exact multiplier equals \(n\). Thus, starting from a factorial, the entire comparison remains \(n\)-smooth.

* At the transition to stage \(t\), always at an already scheduled reset, simultaneously require \(r_n\) divisible by the product \(U_{t-1}\) of **all** retired pool primes. When choosing a stage-\((t-1)\) pool, take its primes greater than \(t+1\), ensuring \(U_{t-1}\) is coprime to the protected small-prime modulus at this transition. The old and new pools and the auxiliary prime at transition are distinct. Wait until the width budget supports the extra factor \(U_{t-1}\) in the transition modulus. This is a fixed finite cost while waiting. It restores every prime of the retired pool at the moment of retirement. Choosing the next auxiliary prime distinct from the current pool and newly selected reserved pool, and choosing future reserve primes distinct from the current auxiliary prime, suffices for all the CRT and avoidance steps. The stage-completion criterion and feedback are unaffected: they depend on the maximum reset gap and the width budget, not the numerical modulus before it becomes affordable.

* For the finite startup period, reserve the stage-1 pool at a sufficiently late genuine factorial row, with all its primes greater than the row index. Choose them odd. Until activation use the exact multipliers \(r_n=n\) except at multiples of a reserved prime. At those reset indices select an even multiplier in the feedback interval avoiding all reserved primes (use the modulus 2 and the same \(B_1+1\) candidates), and include a sufficiently large startup-width threshold. The gap between those reset indices is bounded by the least reserved prime, and the first such reset is at least that large, so the feedback bounds still apply. Activate at one of those resets after the first stage width and index conditions hold. This waiting period is finite. Every prime index outside the reserved pool has its exact multiplier, and the modified multipliers are composite and \(n\)-smooth. Thus the startup has no missing radical primes except reserved ones.

We justify the radical assertion inductively. A new prime \(n\) entering the true factorial radical occurs at an exact multiplier \(r_n=n\) unless it belongs to a pool and its index forces a reset. At any composite index the true factorial radical has no new prime, and no new prime above \(n\) can enter the comparison because its multiplier is \(n\)-smooth. The active and reserved primes remain units by construction, and all primes that leave a pool are supplied by the transition multiplier. Every new reserved prime is chosen beyond the current prime factors (and beyond the current index), so reservation cannot remove a previously present prime. These facts, including the startup assertion, show that at every later row \(n\)
\[
 \operatorname{rad}(F_n)=
 \prod_{\substack{q\le n\ {\rm prime}\\q\notin
    \mathcal P_{t(n)}\cup\mathcal R_{t(n)}}}q ,
\]
where \(\mathcal R_{t(n)}\) is the currently reserved next pool if any, or the empty set. There is no conflict between the restoration requirement and missing primes of the newly active pool because the pools are disjoint. Every stage pool already activated lies below the index, since its product of powers fitted inside \(w(n)\le\sqrt n\) at activation.

Finally delay the start of stage \(t\), in addition to the earlier transition conditions, until
\[
 \inf_{m\ge n}h(m)\ge B_t+B_{t+1}.
\]
This finite delay is permitted since \(h\to\infty\). Thus throughout the stage, even after reservation, the number omitted is at most \(h(n)\), proving (7). All reset and valuation-density estimates still hold with the changed block length, service and pool sizes. For any fixed shift the prime-power witnesses and their exact growing depths are as before.

This strengthening makes the missing ingredient more precise. Even global smoothness, an arbitrarily small unbounded *number* of missing radical primes, almost-everywhere exact recurrence, and the local valuation approximation are compatible with eventual failure of squarefreeness for every fixed translate in this comparison. But the omitted primes are exactly where its designated square owners live. It does not show that the actual factorial integers, which have no such omissions, behave this way.


## 8. Exact classification at the one-sided unit boundary

In fact the one-sided relative-error unit boundary can be described completely. Suppose a positive integer divisibility chain \(G_{n-1}\mid G_n\) has
\[
 1\le G_n/n!\le1+1/n
\]
for all sufficiently large \(n\). Then it must equal \(n!\) at infinitely many rows. More precisely, from some point its integer multipliers are the natural sequence of consecutive integers with some disjoint adjacent pairs interchanged; at each such pair the first row has \(G_n=n!+(n-1)!\), and the second returns to the exact factorial. All other rows are exact. Conversely every such tail of adjacent swaps from an exact factorial row obeys the window.

For \(A=(n-1)!\) and \(B=(n-2)!\), the two successive windows are
\[
 A\le G_{n-1}\le A+B,\qquad nA\le G_n\le(n+1)A,
 \qquad A=(n-1)B.
\]
Write \(G_n=rG_{n-1}\). If \(r\le n-2\), then \(r(A+B)<(n-1)(A+B)=nA\), impossible; if \(r\ge n+2\), then \(r A>(n+1)A\), also impossible. The two exceptional ratios are forced to the endpoints:

* \(r=n-1\) implies \(G_{n-1}=A+B\) and \(G_n=nA\), by equality in the lower bound.
* \(r=n+1\) implies \(G_{n-1}=A\) and \(G_n=(n+1)A\), by equality in the upper bound.

Otherwise \(r=n\) and the relative ratio is unchanged. These finite step inequalities, including the result that strict upper bounds at both rows force \(r=n\), are [Lean-checked](../formal/GlobalFactorialComparator/GlobalComparatorBoundary.lean).

An infinite tail which never again meets the exact factorial cannot use either exceptional ratio, since each would give exactness at one of its two endpoints. Its relative ratio would stay constant above 1, contradicting the shrinking window. So it meets an exact factorial. Subsequently a ratio \(n\) simply retains exactness, whereas a ratio \(n+1\) takes it to the upper endpoint, from which at the next index the unchanged relative ratio is too large for the smaller window. The lower exceptional ratio at that next index is forced, returning to the exact factorial. Repeating gives precisely the adjacent swaps just described.

If in addition each row is \(n\)-smooth and has the exact factorial radical, a swap at \(n,n+1\) can occur only when **both** indices are composite: if \(n\) is prime it is omitted from the first row's radical, and if \(n+1\) is prime it is introduced above the first row's smoothness cutoff. Conversely a swap of two composite indices leaves the first row \(n\)-smooth with the exact radical, and the second row is the factorial.

Thus strict one-sided error below \(1/n\) forces eventual exactness; the nonstrict unit boundary permits only isolated single-row deviations. The earlier construction treats every divergent factor above the boundary. The range of larger bounded factors is not settled here, and this boundary classification does not assert that any actual factorial shift is squarefree infinitely often.
