# Two-digit actual source capacity and near-total adaptive native banks

31 December 2026. AI-assisted consequence of the exact cyclotomic-symbol inverse-function theorem and the new independently audited uniform sparse-error Stepanov root bound. Separate hypothetical eventual-squarefree question for fixed \(c>1\) odd. This does not refute that hypothesis; it strengthens the previous adaptive coefficient \(1/3\) to asymptotic coefficient \(1\) by showing that residual errors are arithmetically expensive on a second auxiliary digit. It also gives an exact structural lower bound on source burden without any global Wieferich count premise.

Use the exact reciprocity formula and actual selected-prime analysis of the earlier cyclotomic-symbol rational-recurrence theorem. In particular, for an ordinary auxiliary prime \(\ell\ge5\), each selected active prime \(q\) appearing in \(\Phi_{2\ell^s}(2^n,c)\) is truly base-2 Wieferich, has exact valuation one in that integer, and its order is
\[
 d_q=\operatorname{ord}_q(2)=\ell^{b_q}e_q,\qquad
 b_q=v_\ell(q-1)\ge s,\ \ell\nmid e_q .
\]
There is an actual contact phase \(r_q\bmod d_q\) with \(2^{r_q}\equiv-c\bmod q\). Put \(A_q=(q-1)/d_q\), a unit modulo \(\ell\). At level \(s\) its contribution is present precisely if
\[
 d_q/\ell^s\mid n-r_q,\qquad u=(n-r_q)/(d_q/\ell^s)\not\equiv0\pmod\ell ,
\]
and is the normalized inverse symbol \(A_q/(\beta_\ell u)\) in \(\mathbb F_\ell\), where \(\beta_\ell=(2^{\ell-1}-1)/\ell\ne0\bmod\ell\). The exact sum at every actual norm equals the normalized right target \(2^n/(2^n+c)\), or \(1/2\) if singular modulo \(\ell\). All unselected zero-symbol factors contribute exactly zero irrespective of their multiplicity.

Choose \(H\) prime to \(\ell\) and divisible by \(\operatorname{ord}_\ell(2)\), and choose \(1\le n_0\le\operatorname{ord}_\ell(2)\) nonsingular. This is possible since that order is at least 2. Fix \(S\ge1\) levels, and sample the common complete two-digit block
\[
 n=n_0+H(j_0+\ell j_1),\qquad 0\le j_0,j_1<\ell,
 \qquad 1\le s\le S.                                            \tag{1}
\]
All these actual reciprocal symbols have the same nonzero constant right target \(\lambda\). Only finitely many active primes occur in (1); write \(N\) for their number.

## 1. Exact first-digit errors and second-digit burden

Call an active prime absorbed if \(e_q\mid H\), and otherwise mixed; in the latter case put \(F_q=e_q/\gcd(e_q,H)>1\). Absorbed primes active somewhere necessarily satisfy \(e_q\mid n_0-r_q\). At level \(s\), absorbed primes with \(b_q=s\) give full inverse functions solely of \(j_0\): their coefficients are \(A_q e_q/(\beta_\ell H)\), with inverse pole \(j_0=(r_q-n_0)/H\bmod\ell\); the contribution is zero at the pole. This holds throughout every \(j_1\) in that first-digit fiber. Group the coefficients at identical poles, writing \(D_s(a)\) for the resulting coefficient at \(a\in\mathbb F_\ell\) (zero for absent poles), and \(k_s=\#\{a:D_s(a)\ne0\}\). Define the residual errors
\[
 R_s(j_0)=\sum_a D_s(a)(j_0-a)^{\ell-2},\qquad
 E_s(j_0)=\lambda-R_s(j_0),\qquad
 T_s=\#\{j_0:E_s(j_0)\ne0\}.                                    \tag{2}
\]
The residual is independent of \(j_1\) because the full inverse sum is; hence at every second-digit position in a fiber the actual combined contribution of all other sources is exactly this same residual. Also \(\sum_{j_0}E_s(j_0)=0\), since each complete inverse sum and the constant sum vanish modulo \(\ell\).

An absorbed prime with \(b_q>s\) contributes to at most one first-digit fiber at level \(s\), since activity requires \(n-r_q\equiv0\bmod\ell\). Within this fiber:

- If \(b_q=s+1\), then \((n-r_q)/(\ell e_q)\) varies affinely in \(j_1\), of nonzero slope \(H/e_q\) modulo \(\ell\). The exact contribution as a function of \(j_1\) is again a full inverse function with one pole and zero at the pole.
- If \(b_q>s+1\), then activity requires \(n-r_q\equiv0\bmod\ell^2\), so this prime contributes at at most one second-digit position.

For each \(s,j_0\) let \(A_{s,j_0}\) count absorbed higher-\(b_q\) primes active somewhere in that fiber, and let \(U_{s,j_0}\) count occupied positions in the fiber of any mixed contribution, or any chosen larger bound on their total position incidences. If \(E_s(j_0)\ne0\), apply the elementary constant-target rational inverse point bound on the full second-digit line. In detail, group the full higher inverse labels, say with \(k'\) different nonzero poles. Away from their poles and the occupied singleton/mixed positions, the rational sum of full labels equals the nonzero \(E_s(j_0)\). Its numerator after subtracting that constant is nonzero of degree \(k'\) (or the full sum is zero and agrees nowhere); at most \(k'\) positions are poles. Hence
\[
                   \ell\le 2A_{s,j_0}+U_{s,j_0}.                 \tag{3}
\]
This replaces \(k'\) by at most the number of higher full primes, and counts each absorbed higher singleton by at most one (bounded by two in the displayed coarser count). No mixed source contributes outside its actual support and no equidistribution is assumed.

Sum (3) across fibers with nonzero residual and across all \(s\). Write \(N_{\rm abs},N_{\rm mix}\) for the numbers of absorbed and mixed primes in the entire actual block. Any absorbed prime can appear as a higher-\(b_q\) source in at most **two lower levels** across (1). In fact the \(\ell\)-adic valuation of \(n-r_q\) is zero outside one \(j_0\); within that fiber it is exactly one outside one \(j_1\); the unique remaining pair may have higher valuation (or infinite valuation for an integer representative). Tame order determines the selected level \(s=b_q-v_\ell(n-r_q)\) if it is positive, and at most one lower level arises in each of these two branches. At either lower level there is at most one first-digit fiber for this prime. Thus
\[
                   \sum_{s,j_0}A_{s,j_0}\le2N_{\rm abs}.
\]
For a mixed prime \(q\), activity at any level requires \(e_q\mid n-r_q\), hence \(j=j_0+\ell j_1\) belongs to at most one class modulo \(F_q\). There are at most \(\lceil\ell^2/F_q\rceil\) such seed positions in (1). At each position the exact order of \(-2^n/c\bmod q\) is unique, so at most one level \(s\) can contribute. Bounding the mixed occupied positions by the sum of these actual incidences and adding (3) gives the exact structural inequality
\[
 \boxed{\quad
 \ell\sum_{s=1}^S T_s
     \le 4N_{\rm abs}+
         \sum_{q\ {\rm mixed}}\lceil\ell^2/F_q\rceil .\quad}      \tag{4}
\]
The earlier single-digit estimates treated each higher-prime occurrence as one exceptional position. Here such a position contributes a whole nonzero second-digit target, requiring an actual further source bank. This accounts for the factor \(\ell\) on the left.

## 2. Actual full coefficients and the new sparse-error degree gap

For each \(s\), (2) is exactly the inverse convolution setting of the independently audited uniform Stepanov sparse-error theorem. Its root bound for \(D_s\) gives
\[
                 k_s\ge\ell-1000(T_s+1)^{1/3}\ell^{2/3},         \tag{5}
\]
with exact \(k_s=\ell-1\) when \(T_s=0\). Every nonzero grouped coefficient requires at least one distinct absorbed exact-primary prime \(b_q=s\), and these exact-primary banks are disjoint across \(s\). Hence
\[
 \boxed{\quad
 N\ge \sum_s k_s\ge \ell S-
          1000\,\ell^{2/3} S^{2/3}\!
                    \left(S+\sum_sT_s\right)^{1/3}.\quad}        \tag{6}
\]
The last inequality is concavity of the cube root. Together (4)–(6) are exact necessary conditions in one actual block; no adaptation or count assumption is needed for them. A positive fraction of missing full-pole groups requires a positive proportion of nonzero first-digit residual targets by (5), and these in turn require quadratic second-digit source effort unless sufficiently many mixed small residual periods are present.

## 3. Efficient adaptive bank with asymptotic coefficient one

We retain exact dependence on the largest allowed step multiplier. Choose any integer \(F_0\ge2\), possibly depending on \(\ell\). If every unabsorbed active prime in (1) has \(F_q>F_0\), then (4) yields
\[
 \sum_s T_s
 \le \frac{4N_{\rm abs}+(1+\ell^2/F_0)N_{\rm mix}}{\ell}
 \le (5/\ell+\ell/F_0)N.                                        \tag{7}
\]
If \(N\le\ell S\), combining (6)–(7) yields
\[
 N\ge S\left(\ell-1000\ell^{2/3}(6+\ell^2/F_0)^{1/3}\right).     \tag{8}
\]
If \(N>\ell S\), this same lower bound is automatic. Thus it holds for every such block with no small unabsorbed residual period.

For all sufficiently large \(\ell\) and any \(F_0/\ell\to\infty\), define
\[
 K=\left\lfloor S\left(\ell-1000\ell^{2/3}(6+\ell^2/F_0)^{1/3}\right)\right\rfloor>0.
\]
Start \(H_0=\operatorname{ord}_\ell(2)\) and a tracked bank empty. Keep the same \(n_0\), and keep \(H\) divisible by every tracked prime's \(e_q\), divisible by \(H_0\), and prime to \(\ell\). At each stage consider the actual two-digit block (1). Stop if its active primes together with the tracked bank number at least \(K\). Otherwise \(N<K\); by (8) some actual mixed prime must have
\[
                            1<F_q\le F_0.
\]
It is necessarily fresh relative to the tracked bank, all of whose order parts are absorbed. Add this one prime and replace \(H\) by \(\operatorname{lcm}(H,e_q)=H F_q\). This preserves the invariants and increases the multiplier by at most \(F_0\). After at most \(K\) enlargements the procedure stops with at least \(K\) distinct true native primes in the union of sampled blocks. This is an existential finite construction, not a claim to actually factor those norms.

Throughout,
\[
 H\le(\ell-1)F_0^K,\qquad n\le\ell^2H\le\ell^3F_0^K.
\]
The actual homogeneous norm size bounds all encountered primes by
\[
                   \log q\le C_c\,\ell^{S+3} F_0^K.             \tag{9}
\]
For \(F_0=\ell^2\) the count is
\(K\ge(\ell-O(\ell^{2/3}))S-1\). More economically, \(F_0=\lceil\ell\log\ell\rceil\) still gives \(K=(1-o(1))\ell S\) and bounded multiplier only \(\ell^{1+o(1)}\), with \(\log q\le C_c\ell^{S+3}(\lceil\ell\log\ell\rceil)^K\). All errors are uniform in \(S\ge1\). Each prime has exact saturation and true valuation one of the original actual symbol-selected norms in some controlled block at some \(1\le s\le S\).

This improves the earlier adaptive one-digit lower coefficient \(\lceil\ell S/3\rceil\) to asymptotic \(\ell S\) with a bounded-power multiplier. The stronger nonadaptive structural constraint is (4)–(6): if the residual errors are not sparse, they must have genuinely many second-digit active sources or many small unabsorbed mixed periods. It still does not bound the unrestricted real bank enough to rule out eventual squarefreeness, nor does it prove any fixed-shift squarefree infinitude.
