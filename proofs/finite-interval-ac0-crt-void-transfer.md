# Transferring a full CRT avoidance probability to subexponential moduli on actual intervals

AI-assisted proof note, 24 December 2026. New finite-interval transfer using a bounded-independence theorem from circuit complexity. The application establishes unconditionally a large set of actual shifted-power rows avoiding an entire specified fixed finite menu of tame phases through a subexponential rank cutoff, even when the actual reciprocal intensity is unbounded (the latter is verified under the named Dedekind ERH). This does not cover unrestricted large prime-square owners or settle either fixed-shift squarefree-infinitude question.

## 1. General finite-interval CRT transfer

For any fixed C>0 and 0<α<1/3, let S→∞ and D→∞ satisfy log D≤(log S)^α. Take any family of at most D^C congruence events E_i={u≡a_i mod b_i}, 2≤b_i≤D, including arbitrary repetitions and residue assignments. Let β be the fraction of residues modulo Q=lcm_i b_i avoiding every event. Then on every actual integer interval of S consecutive integers the fraction β_I avoiding all satisfies

                 |β_I−β|≪_C D^(-1).                              (1)

The modulus Q may far exceed S. No independence of the original events is asserted.

For each prime q|Q set A_q=v_q(Q); q^{A_q}≤D because this is the maximum q-power dividing a single input modulus. Under uniform measure modulo Q the residues r_q= u mod q^{A_q} are mutually independent, and their base-q digits are independent uniform digits in {0,...,q−1}. Under uniform measure on I, a collection of j prime coordinates has total variation distance at most (∏ q^{A_q})/S≤D^j/S from its full-CRT distribution: the count of each residue modulo the indicated product differs from S/product by at most 1.

Lift each base-q digit v to a random real y=(v+V)/q, with fresh independent V uniform on [0,1) for every digit, and record its first K binary bits (the null dyadic endpoints may be given either convention). Take K=ceil((C+5)log_2 D). In the full CRT experiment these bits, grouped or not, are exactly independent fair bits, because uniform v and independent V give uniform y. In the interval experiment any collection of at most r distinct bits involves at most r prime coordinates; by the preceding CRT count and contraction of total variation under randomized maps, its law is D^r/S-close to uniform. This statement includes any repetitions of a prime coordinate across the selected bits. There are N≤D log_2(D) K bits.

The digit equality v=j is equivalent to y in [j/q,(j+1)/q). Replace this interval by the union of K-bit dyadic cells meeting it (an enlarged interval), or by the union of cells contained in it (a contracted interval). The exact and modified digit tests differ only in at most two endpoint cells of length 2^{-K}, under uniform y. Congruence E_i is a conjunction of the specified low base-q digits over q^{v_q(b_i)}||b_i, with at most log_2 D such tests. The enlarged events are pointwise supersets of the true events and contracted events are subsets. Under the full CRT uniform bit experiment the discrepancy in the corresponding avoid-all probability is at most 2D^C log_2 D·2^{-K}=O(D^{-4}log D), by the union bound over every digit test (which needs no joint independence).

Circuit representation: the accepted K-bit integers for each modified digit equality form a single contiguous interval (possibly empty), which is the disjoint union of at most 2K+2 dyadic prefix cylinders by the binary interval decomposition. Each cylinder is a conjunction of bit literals. Distribute the conjunction over the digit tests for one phase event: a DNF with at most (2K+2)^{log_2 D} conjunctions results, since there are at most log_2 D tests. Taking the OR over the entire list, the union of forbidden events is a DNF of at most m=D^C(2K+2)^{log_2 D} clauses. Its complement is a CNF with that many clauses. In particular log m=O_C(log D·loglog D), despite the expansion; the number N of underlying bits has not increased. This is a depth-two representation for either enlarged or contracted events.

Use the Bazzi–Razborov theorem ([Razborov, A simple proof of Bazzi's theorem, Theorem 1](https://people.cs.uchicago.edu/~razborov/files/bazzi.pdf), also stated as Theorem 1 in [Mark Braverman, Poly-logarithmic independence fools AC0 circuits](https://www.cs.toronto.edu/~mbraverm/Papers/FoolAC0v7.pdf)): r=O(log²(m/ε)) exact r-wise independence fools m-clause DNF/CNF to additive error ε. The approximate-independence transfer of Alon–Goldreich–Mansour (Theorem 3 in Braverman's paper) states that a (δ,r)-approximation on N bits is within N^rδ in total variation of an exact r-wise independent distribution. Take ε=D^{-1}/2 and r=ceil(O_C((log D)^2(loglog D)^2)). If r≥N we may instead use the direct joint CRT estimate on all the bit coordinates. Otherwise take δ=D^r/S; then

 log(2N^rδ/ε)≤O_C((log D)^3(loglog D)^2)−log S→−∞

by α<1/3, so N^rδ=o(ε). The actual augmented-bit experiment therefore has modified avoidance probabilities within D^{-1} of their full CRT values. Sandwich the true avoidance probability between the enlarged-event and contracted-event avoid probabilities, and use the uniform endpoint discrepancy above. This gives (1) without any estimate on Q itself. Integers in I are the original sample; auxiliary uniform reals are only a proof device, not a change of sampling.

## 2. Full CRT void for a rough prime-form menu

We use the fixed-menu two-form upper sieve from [§29 of the phase note](shifted-primitive-rough-rank-unsaturation.md). For fixed finite positive integer coefficients K, every record has P0-rough rank P0<b≤D with p=Kb+1 prime, and an arbitrary designated residue mod b. Allow a fixed bounded number of records per K,b (e.g. two signs). Put t0=log P0 and

                         R=1+log log D/t0.

Assume P0→∞, D≥P0. We shall use P0 as a small power of log log S below. Write m_g=∑_{records:g|b}1/b, including m_1=λ (total harmonic intensity). For squarefree P0-rough g>1 the elementary sieve, keeping the omission product rather than assuming it tends to 1, gives

                  m_g≪_K R f(g)/g,    f(g)=∏_{q|g}(1−1/q)^(-1). (2)

For completeness write b=gm. The m=1 case costs O_K(1/g). In dyads Y<m≤2Y, Y≥P0/2, sift m of primes through min(P0,Y^ε0) and prime form Kgm+1 through Y^ε0, with fixed small ε0 and level Y^{1/2}. The usual two-form dimension-two upper sieve has local root counts 2 where both forms are sifted and q∤Kg, 1 for singly sifted forms. At a prime q|g the nonzero prime-form root is absent; if both conditions sifted the omitted-root ratio is (q−1)/(q−2)≤(1−1/q)^{-1}(1+O(1/q²)), otherwise it is (1−1/q)^{-1}. Fixed K factors cost a constant, and the product of O(1/q²) corrections is bounded. The CRT error O(Y^{1/2}(1+log Y)^7) is absorbed uniformly in O(Y f(g)/[(log Y)t0]), since Y≥P0/2 and f(g)≥1. Weight 1/m and sum dyads to D: integral log log D/t0 and the m=1 term give (2). Taking g=1 gives λ≪R. In particular m_q≪R/q for primes q>P0.

On uniform CRT coordinates, join distinct records sharing a prime factor of b. This is a dependency graph of residue events. For E_i let ν_i=∑_{j~i}1/b_j. Sum weighted neighborhood mass:

                    ∑_i ν_i/b_i≤∑_{q>P0}m_q²≪R²/P0.             (3)

Suppose R²/P0=o(1). Discard records with ν_i>1/8 into a set A_bad; their total intensity is o(1) by (3). The good records satisfy the asymmetric Lovász local lemma with x_i=2/b_i: x_i<1/2 for large P0, and ∏_{good j~i}(1−x_j)≥exp(−4ν_i)≥exp(−1/2)>1/2, so P(E_i)=1/b_i≤x_i∏(1−x_j). Thus the CRT good-avoid event has probability β_G≥∏(1−x_i)≥exp(−4λ_G).

Use the standard conditional consequence of the asymmetric local lemma: on avoiding all good events, any additional event depending on a specified coordinate set has probability at most its unconditional probability times ∏_{good neighbors}(1−x_j)^{-1}. This follows by ordering those neighbors, bounding the no-neighbor-conditioned denominator by the product of 1−x_j using the usual LLL induction; the additional event is independent of the joint set of good nonneighbors. For a bad record E_i, its conditional probability is ≤(1/b_i)exp(4ν_i^G), where ν_i^G=∑_{good j:gcd(b_i,b_j)>1}1/b_j≤∑_{q|b_i}m_q^G. We control the aggregate inflation even though individual ν_i^G can be large. Expand the product:

 exp(4ν_i^G)−1≤∑_{g|b_i, g>1 squarefree}∏_{q|g}(exp(4m_q^G)−1).

Because R²/P0=o(1), R/P0→0, so each local factor is O(R/q). On multiplying by 1/b_i and summing even over all records, (2) gives an upper bound

 ≪ R [∏_{q>P0}(1+C_K R/[q(q−1)])−1] ≪ R²/P0=o(1).              (4)

The Euler product bound follows by log(1+x)≤x and the elementary sum ∑_{q>P0}1/q²≪1/P0. Hence the union bound of all bad records conditional on good avoidance has cost λ_bad+o(1)=o(1). Consequently the FULL CRT avoid probability is at least (1−o(1))exp(−4λ_G)≥exp(−C_K R). This step uses no ERH, no distribution of actual phases, no rank-local restriction and no CRT-size assumption.

## 3. Actual entire fixed tame menu through exp((log X)^α)

Let X→∞, L=log X, U=log L; choose fixed ε0>0, fixed 0<α<1/3, P0=floor(U^{2+ε0}), t0=log P0, anchor M=lcm(1,...,P0)^2, n=Mu+1∈[X,2X]. The number of consecutive u is S=X/M+O(1)=X^{1-o(1)}. Set D=exp(L^α). To apply (1) choose an arbitrarily slightly larger α'<1/3, since logS∼L and logD≤(logS)^{α'} eventually. Take any fixed finite h,i menus of the preceding phase notes, for c=±3, actual phase records with p=ih b+1, P0-rough P0<b≤D, h=(d,M) and target order b, p>P0. The h menu fixed ensures the compression b is P0-rough eventually. There are at most O_K(D) records. Apply §§1–2 with R=1+loglogD/t0≈α U/[(2+ε0)log U], so R²/P0→0. The CRT void lower bound exp(-C_K R) dominates D^{-1}. The actual interval therefore has at least exp(-C'_K R) proportion of rows avoiding ALL such designated records through D, not a selected sublist. The conclusion is unconditional even for arbitrary assigned phase residues with the same prime-form support.

Under the named Dedekind ERH, this avoidance crosses the reciprocal-sum threshold by unbounded mass. It suffices to include c=−3,h=1,i=2. As in [§28 part 2 and §30](shifted-primitive-rough-rank-unsaturation.md), count primes p=2b+1≡23 mod24 with b P0-rough. The dimension-one lower sieve with level B^σ in dyads B<b≤2B, t=log B≥t0(log t0)^2, gives ≫B/(tt0) uniformly because log B/log P0→∞. The same three-range Hooley argument deletes order-deficient primes q>P0 with o(B/(tt0)): small-q splitting errors and main tail, middle Brun–Titchmarsh loss O(B log t/t²) with t0 log t/t=o(1), large q reduced-order numerator product. Both ord_p(2)=ord_p(3/2)=b hold among the remaining primes; h=1, i=2 are exact and every prime supplies the actual unique phase. Thus the reciprocal intensity of the whole menu is at least a fixed positive multiple of t0^{-1}∫_{t0(log t0)^2}^{log D}dt/t ≍R→∞, by summing full dyads. The previous near-critical result concerned a screen through polynomial X^ρ cutoffs on a much larger anchor; this theorem changes the anchor and gives a much smaller but substantially subexponential horizon D=exp(L^α), which is larger than any exp((log log X)^C). It proves actual all-menu void at unbounded intensity, not avoidance of every tame or square contact at arbitrarily high prime or unbounded residual index.

The full-CRT transfer lesson is separate from the rough-prime menu: for any polynomial-size collection of congruence classes with sufficiently subexponential moduli, the finite-interval void probability can be recovered to error O(D^-1) by a standard AC0 bounded-independence theorem, despite the full lcm being astronomical. No proof of fixed-shift squarefree infinitude is claimed.

## 4. Conditional CRT transfer even on very large single progressions

The bounded-independence transfer in §1 can be strengthened to a joint estimate with an additional residue event of unrestricted modulus. This is useful when the added modulus exceeds the length of the sampled interval, so that ordinary conditioning on an actual nonempty progression need not make sense.

Keep the assumptions of §1 and let F be the indicator of avoiding its family. For any positive integer T and any residue event \(A=\{u\equiv a\bmod T\}\), use uniform CRT measure modulo \(\operatorname{lcm}(Q,T)\) on the right. Then, uniformly in T and a,
\[
 \left|\Pr_I(F\cap A)-\Pr_{\rm CRT}(F\cap A)\right|
 \ll_C \frac1{TD}+\frac{\exp(O_C((\log D)^3(\log\log D)^2))}{S}.                \tag{5}
\]
In particular the second term is \(S^{-1+o(1)}\) under the strict exponent condition of §1. There is **no** lower bound on the actual number of rows in A.

To prove (5), use the CRT reference space **conditioned on A**. For each original prime coordinate \(q^{A_q}\), precisely its lowest \(\min(A_q,v_q(T))\) base-q digits are fixed by A. The remaining digits are mutually independent uniform base-q digits across all coordinates. Represent each unfixed digit by its K-bit auxiliary lift via the auxiliary continuous uniform lift of §1. Under this conditional CRT reference these bits are exactly fair independent bits. Their number N does not exceed \(D(\log D)^{O(1)}\). Fixed digit tests are Boolean constants. As in §1, the two dyadically rounded avoidance functions \(F^-\le F\le F^+\) are depth-two circuits of logarithmic size \(O_C(\log D\log\log D)\) after expanding the digit interval DNF conjunctions as in revised §1, and their expectations in the reference uniform bit law differ from the true conditional F probability by \(O(D^{-4}\log D)\). The same pointwise inequalities hold on actual rows in A, after giving each of their unfixed digits the same auxiliary lift. No lifting outside A is needed.

Write \(r=O_C((\log D)^2(\log\log D)^2)\) with a sufficiently large constant for the Bazzi–Razborov exact-independence theorem cited as Theorem 1 in Braverman's manuscript, error \(\varepsilon=D^{-1}\) at depth 2. We compare the *unnormalized* measures on bits: the interval law with each sample weighted by \(1_A\), and the conditional CRT uniform bit law multiplied by \(1/T\). For any Walsh monomial (product of \((-1)^{\text{bit}}\)) of degree at most r, the monomial uses at most r original prime coordinates. Their full prime powers have product at most \(D^r\). Each possible compatible tuple of these prime residues together with A describes one residue class modulo the corresponding least common multiple with T; its actual probability differs from its CRT probability by \(O(1/S)\), irrespective of T. The auxiliary bit monomial has conditional expected value of absolute value at most one on each tuple. Summing over at most \(D^r\) tuples proves an unnormalized Walsh-moment discrepancy \(O(D^r/S)\), including degree zero. This proof applies even when A has no row in I. If \(N\le r\), the same tuple argument applied to all the bits, by summing total variation over the tuples and contracting under the auxiliary lift, gives (5) directly.

For \(N>r\), use the following elementary finite linear-programming consequence of exact bounded-independence fooling. For a Boolean function H on N bits, if every r-wise independent distribution has mean of H within \(\varepsilon\) of its uniform mean, there exist real degree-at-most-r Walsh polynomials \(P_-\le H\le P_+\) pointwise on the cube, with uniform expectations differing from \(E H\) by at most \(\varepsilon\) in their respective directions. Indeed maximize and minimize the mean of H over all nonnegative probability weights on the finite cube with the degree-1-through-r Walsh moments prescribed to equal zero. These feasible bounded linear programs (the uniform measure is feasible) are dual to the corresponding majorant and minorant polynomial problems, by finite linear-programming duality, with the degree-zero term corresponding to the normalization constraint. The optimal objectives differ from \(E H\) by at most \(\varepsilon\) by the fooling hypothesis. Moreover the majorant is nonnegative, so each of its Walsh coefficients has absolute value at most its expectation, which is at most \(1+\varepsilon\). The same argument applied to \(1-P_-\ge0\) bounds the nonconstant coefficients of the minorant by \(1+\varepsilon\), and its constant coefficient by 1. Therefore the coefficient \(\ell^1\) norm of either polynomial is at most \(2\sum_{j\le r}\binom Nj\le 2(N+1)^r\) for \(\varepsilon\le1\).

Apply this to each of \(F^\pm\), using exact r-wise independence fooling in the **conditional** representation just constructed (not in the unconditional representation of §1). By the unnormalized Walsh-moment discrepancy, the expectation of each sandwiching polynomial under the actual measure weighted by \(1_A\) differs from its uniform expectation divided by T by at most \(O((N+1)^rD^r/S)\). Thus, in the upper or lower direction as appropriate, the actual joint expectation is bracketed by the reference conditional circuit mean divided by T, with error \(\varepsilon/T+O((N+1)^rD^r/S)\). The dyadic endpoint discrepancy \(O(D^{-4}\log D)/T\) can then be added. Since \(r\log(D(N+1))=O_C((\log D)^3(\log\log D)^2)\), this proves (5).

This argument uses conditioning only on the finite CRT reference, where A always has positive probability. In particular no division by an actual small progression probability or any factor of T in the second error is required. Taking a different conditional bit representation for each A is legitimate: all auxiliary variables are only used for proving the expectation of that single actual indicator.

## 5. Simultaneous ordinary-square removal on the larger subexponential horizon

Apply (5) to the actual fixed-menu void in §3. On its same rows one may also eliminate every ordinary prime-square owner of either shift \(2^n-3\) or \(2^n+3\) in the two ranges
\[
                     p\le X^{1-\eta}
             \quad\hbox{or}\quad
                     p\operatorname{ord}_p(2)\le X^{5/3-\eta},
                   \qquad 0<\eta<1\ \text{fixed}.                  \tag{6}
\]
Unlike the selected tame menu, these ordinary phases have no fixed \(h,i\) or roughness restriction. The conclusion is unconditional; the named ERH remains necessary only for the growing-harmonic-intensity assertion of §3.

Here are the details, using the ordinary phase and rank-marker estimates also proved in the smaller direct-CRT anchor result [§31 of the phase note](shifted-primitive-rough-rank-unsaturation.md). For \(p\le P_0\) the anchor \(n=Mu+1\) already clears both prime squares because \(p(p-1)\mid M\) for odd p and \(2\pm3\) are squarefree, while p=2 divides neither shift. For \(p>P_0\) ordinary, meaning \(v_p(2^d-1)=1\) with \(d=\operatorname{ord}_p(2)\), put \(b=d/(d,M)\) and \(T=pb\). Every soluble square phase has one residue mod T on the core variable, and \(p\mid((-c)^b-2^b)\) implies \(b\gg\log p\). Over all such ordinary phases (including signs), their total weight and rough squarefree divisor weights are bounded by
\[
 \sum_{\mathcal O}1/T\ll1/t_0=o(1),\qquad
 \sum_{\mathcal O:g\mid T}1/T\ll1/\varphi(g)
       \quad(g>1\ {\rm squarefree},\ g\ P_0\text{-rough}).           \tag{7}
\]
For the latter, if \(p\nmid g\) then \(g\mid b\mid p-1\), and the sum of \(1/(p\log p)\) over \(p\equiv1\bmod g\) is \(O(1/\varphi(g))\) by Brun–Titchmarsh in dyads above 2g (the first band contributes \(O(1/(g\log g))\)). Explicitly in the jth band the estimate is \(O(1/(\varphi(g)j(\log g+j)))\), a summable bound. If \(p\mid g\), then \(g/p\mid b\mid p-1\), so p must be the largest prime factor of g and its at most two signs cost \(O(1/g)\).

Let G denote the retained (good) tame list of §2, and \(\beta_G\) its full-CRT void probability. For any ordinary phase event \(E_T\), the conditional LLL estimate of §2 with the primes dividing T as its coordinate support gives unconditional denominator \(1/T\) and inflation factor at most \(\exp(4\sum_{q\mid T,\ q>P_0}m_q^G)\). Expanding the product of \(1+(\exp(4m_q^G)-1)\) as in (4) and using (7) yields
\[
 \sum_{\mathcal O}\Pr_{\rm CRT}(E_T\mid\text{no G})
 \ll t_0^{-1}+
       \left[\prod_{q>P_0}(1+C_K R/[q(q-1)])-1\right]
 =o(1).                                                          \tag{8}
\]
Indeed \(m_q^G\ll R/q\), \(R/P_0=o(1)\), and the product logarithm is \(O(R/P_0)\). Each individual conditional estimate is computed on the appropriate full CRT space with modulus \(\operatorname{lcm}(Q_G,T)\), so the same \(\beta_G\) is used for all.

The number of ordinary phase records in (6) is \(O(X^{1-\eta}+X^{1-3\eta/5})\). For the second count, with \(Z=X^{5/3-\eta}\), the primes \(p\le Z^{3/5}\) contribute trivially \(O(Z^{3/5})\). The others with \(pd\le Z\) have \(d\le Z^{2/5}\). A necessary tame contact implies \(9\in\langle2\rangle\bmod p\) for either sign. Among the more than d monomials \(2^u9^v\) with \(0\le u,v\le\lfloor Z^{1/5}\rfloor+1\) there is a collision mod p, giving a nonzero difference vector in a box of side \(O(Z^{1/5})\). Thus p divides a nonzero numerator of \(2^{u'}9^{v'}-1\). The product over all \(O(Z^{2/5})\) nonzero difference vectors has logarithmic magnitude \(O(Z^{3/5})\), because 2 and 9 are multiplicatively independent and each vector's numerator has logarithmic size \(O(Z^{1/5})\). This bounds the number of distinct primes in the remaining range by \(O(Z^{3/5}/\log Z)\), as needed.

Now apply (5) individually with \(F\) equal to the G void and \(A=E_T\). Sum over the ordinary records in (6), multiplying no error by T. By (7), the first error sum is \(O(D^{-1}/t_0)\); by the preceding count the second error sum is \(X^{-\gamma+o(1)}\) for some fixed \(\gamma>0\). Both are \(o(\beta_G)\), since \(\beta_G\ge\exp(-O(R))\). Thus (8) proves that the actual proportion of G-avoiding rows with any of these ordinary contacts is \(o(\beta_G)\). The full tame void already has actual proportion \((1-o(1))\beta_G\) or larger: this follows by combining the full CRT bound after (4) with §1 and its \(O(D^{-1})\) error. Subtract the ordinary loss from that full void (which is a subset of the G void). The same lower bound \(\exp(-O(R))\) holds for simultaneous full selected tame avoidance through \(D=\exp((\log X)^\alpha)\) and ordinary-square removal (6).

The ranges (6) are genuine ordinary first-phase restrictions without a rank-menu assumption, but they do not control arbitrarily high ordinary periods or all native nonordinary square owners. Together with the full selected tame menu they therefore remain a partial fixed-shift result.


## 6. Growing compressed residual index: an unconditional logarithmic-power menu

The preceding full-CRT argument also allows the entire range of small compressed residual indices, growing with X. A useful parametric form of §§1 and 4 is obtained by taking target error \(\eta_S=\exp(-L_S^\zeta)\), where \(L_S=\log S\), \(\log D\le L_S^\alpha\), and \(\alpha<\zeta<(1-\alpha)/2\). Take bit precision \(K_{bit}=\lceil\log_2(D^{C+4}/\eta_S)\rceil\), increased by one if needed. The same dyadic endpoint error is \(o(\eta_S)\). The expanded depth-two circuit has \(\log m=O_C(\log D\log K_{bit})\) and \(N\le D\log_2D\,K_{bit}\) bits. Bazzi–Razborov require \(r=O_C((L_S^\alpha\log L_S+L_S^\zeta)^2)=O_C(L_S^{2\zeta})\). Thus \(r\log(D(N+1))=o(L_S)\) by \(2\zeta+\alpha<1\). The approximate-independence comparison of §1 gives error \(O(\eta_S)\) (its remaining error is \(S^{-1+o(1)}=o(\eta_S)\)); the conditioned sandwich argument of §4 gives joint error \(O(\eta_S/T)+S^{-1+o(1)}\), uniformly in T. This version needs only changes of precision and of the invoked fooling error. Write \(L=\log X,\ D=\exp(L^\alpha)\), with \(0<\alpha<1/3\) as in revised §1. Fix \(0<\theta<(1-\alpha)/2\), choose \(\max(\alpha,\theta)<\zeta<(1-\alpha)/2\), and choose \(\epsilon>0\) so that \(2\theta+\epsilon<1\). In particular any fixed \(\theta<1/2\) is allowed for sufficiently small fixed \(\alpha>0\). Use the anchor
\[
     J=L^\theta,\quad P_0=\lfloor L^{2\theta+\epsilon}\rfloor,
     \quad M=\operatorname{lcm}(1,\ldots,P_0)^2,\quad n=Mu+1.
\]
There is a proportion \(\exp(-O(L^\theta))\) of the actual rows \(X\le n\le2X\) avoiding **all** tame phase records of both signs with
\[
         p>P_0,\quad d=\operatorname{ord}_p(2),\quad h=(d,M),
         \quad b=d/h\le D,\quad K=(p-1)/b\le J.                   \tag{9}
\]
Here only actual tame phase solubility is required, not exact target order b, and neither h nor the ordinary residual index \(i=(p-1)/d\) is fixed. On the same rows all ordinary squares of (6) can be removed. This assertion is unconditional.

First observe that these compressed ranks b are \(P_0\)-rough automatically. If \(q\le P_0\) divided b, the definition of h would force \(v_q(h)=2\lfloor\log P_0/\log q\rfloor\). This power of q is strictly larger than \(P_0\): indeed for \(q^a\le P_0<q^{a+1}\), \(a\ge1\), one has \(q^{2a}\ge q^{a+1}>P_0\). Hence \(h>P_0\), contradicting \(h\le K\le J<P_0\). Also b cannot equal 1, since an actual tame phase would then require \(-c/2\equiv1\bmod p\), impossible at \(p>P_0>5\). For each prescribed \(K,b\), the prime \(p=Kb+1\) is determined, and d, h and i are then determined; at most two signs contribute. Odd K is impossible since b is odd and \(p>2\).

The proof of (2) applies uniformly to K up to J, retaining an additional omission factor \(f(K)\). At primes dividing K or g the prime-form root is absent; the omission factor is at most \(f(K)f(g)\) times a bounded product of \(1+O(q^{-2})\) corrections, with the prime 2 handled by the fact that K is even. Thus for every rough squarefree g, including \(g=1\),
\[
   m_g\ll \frac{R f(g)}g\sum_{K\le J}f(K)
       \ll \frac{W f(g)}g,\qquad
   R=1+\frac{\log\log D}{\log P_0}=O_{\theta,\epsilon,\alpha}(1),
   \quad W=JR=O(L^\theta).                                       \tag{10}
\]
Indeed \(f(K)=\sum_{d\mid K}\mu^2(d)/\varphi(d)\), so its summatory function is \(O(J\sum_{d\ge1}\mu^2(d)/(d\varphi(d)))=O(J)\). The dyadic upper-sieve remainder of (2) remains valid uniformly in the coefficients of the two linear forms, since its local congruence root numbers are bounded independently of K. All constants here are uniform in the chosen ranges.

Since \(W^2/P_0=o(1)\), use (3)–(4) with W in place of R. The entire CRT void has probability at least \(\exp(-O(W))\). These records number \(O(JD)\), which is \(D^{O(1)}\), so revised §1 transfers the void to the actual interval with the parametric error \(O(\eta_S)=o(\exp(-O(W)))\) because \(\theta<\zeta\) and \(\log S\sim L\) and \(M=X^{o(1)}\). The square removal of §5 still applies: in (8) use \(m_q^G\ll W/q\), giving inflation \(O(W/P_0)=o(1)\). The parametric endpoint errors, summed over (6), are exponentially small in L or at most \(O(\eta_S/\log P_0)\); both are negligible relative to the CRT void \(\exp(-O(W))\). This proves the simultaneous statement without ERH. It concerns the full actual small compressed residual-index menu, not merely one specified order-shape or tame sublist.

## 7. Under Dedekind ERH, all polynomially growing compressed residual indices on rough ranks

A different anchor permits much larger indices when the actual compressed rank is rough. Fix \(0<\tau<1/7\), \(0<\alpha<1/3\), and \(\epsilon>0\); put
\[
 L=\log X,\quad U=\log L,\quad P_0=\lfloor U^{2+\epsilon}\rfloor,
 \quad t_0=\log P_0,\quad M=\operatorname{lcm}(1,\ldots,P_0)^2,
 \quad D=\exp(L^\alpha).
\]
On the actual unfiltered anchor \(n=Mu+1,\ X\le n\le2X\), under the named Dedekind ERH for the splitting fields used below, a proportion at least \(\exp(-O(U))\) avoids **all** actual tame contacts of both signs whose compressed ranks satisfy
\[
 p>P_0,\quad d=\operatorname{ord}_p(2),\quad h=(d,M),\quad
 b=d/h\text{ is }P_0\text{-rough},\quad 1<b\le D,\quad
 i=(p-1)/d,\quad K=ih=(p-1)/b\le b^\tau .                         \tag{11}
\]
There is no restriction fixing h or i, nor must the target \(-c/2\) have exact order b; only actual phase solubility is required. This menu includes the seed \(h=1,i=2,c=-3\) for large b, so its actual harmonic intensity is \(\gg U/t_0\to\infty\) by the same ERH seed argument of §3. The same rows can also avoid every ordinary prime-square owner of both shifts in (6), with no menu restriction on those owners.

### 7.1. Mixed splitting bound with all h and i

For a dyad \(B<b\le2B,\ t=\log B,\ B\ge P_0/2\), let \(g\) be rough squarefree, \(g\mid b\). For a prescribed pair \(h,i\), write \(K=ih\), \(v=-c/2\), and
\[
                     F=\mathbb Q(\zeta_K,2^{1/i},v^{1/K}).
\]
The contact implies complete splitting of p in F: order \(d=(p-1)/i\) makes 2 an i-th power mod p, and solubility of the core phase puts v in the subgroup of order b, making it a K-th power. For all large X the primes considered do not divide the ramified factors \(6K\), since \(p=Kb+1>P_0\).

We recall the rational radical degree argument to track its uniformity. Over \(C=\mathbb Q(\zeta_K)\), the two radicals arise from the Kummer classes of \(2^h\) and v modulo K-th powers. If \((2^h)^a v^b\) belongs to \(C^{\times K}\), then \(K\mid 2b\) and \(K\mid2ha\), by the valuations at 3 and 2: whenever a signed rational number has a K-th root in a cyclotomic field, all its rational-prime valuations multiplied by 2 are divisible by K. To justify this last assertion, enlarge the field by \(\zeta_{2K}\) to take the positive real K-th root of its absolute value. If its reduced denominator of rational prime valuations is \(m\), the degree of that root over \(\mathbb Q\) is exactly m: the denominators of its valuations force each local ramification degree at an appropriate rational prime to be divisible by the corresponding prime-power divisor of m, hence the global degree is divisible by m, by the local-degree formula. Its m-th power is rational and therefore the degree is at most m. For m>2 the real radical field is not normal (its irreducible binomial has nonreal conjugate roots), so cannot lie in an abelian cyclotomic extension. Thus \(m\le2\). This proves the valuation assertion. In the present case reducing \(a\bmod i,\ b\bmod K\), there are at most four kernel pairs, since \(i\mid2a\) and \(K\mid2b\). Kummer theory gives
\[
                           [F:\mathbb Q]\ge iK\varphi(K)/4.        \tag{12}
\]

Write \(g_1=(g,i)\), \(g_2=g/g_1\). Since \(h\mid M\) is \(P_0\)-smooth and g is rough, \(g_2\) is coprime to K. Adjoining \(\zeta_{g_2}\) to F multiplies its degree by \(\varphi(g_2)\), since their intersection is unramified at every finite prime (the ramification supports \(6K\) and \(g_2\) are disjoint). The condition \(g\mid b\) implies splitting in this enlarged field. Similarly the squarefree sieve moduli j supported on primes up to the rough cutoff, excluding \(6K\), adjoin a further disjoint cyclotomic factor of degree \(\varphi(j)\).

All these fields have logarithmic root discriminant \(O(\log(2Kgj))\). For example they are subfields of the fixed-base radical superfield \(\mathbb Q(\zeta_{2Kgj},2^{1/K},3^{1/K})\); over its cyclotomic base the two radicals together have degree \(\gg K^2\) by the same valuation-kernel argument. Each sequential radical extension therefore has degree \(\gg K\). The monic minimal factors of the integral binomials have discriminants dividing the binomial discriminants (the remaining factors and their resultants are integral). The binomial discriminants are \(O(K\log(2K))\) in logarithmic size; their contribution divided by the corresponding relative degree in the root-discriminant tower, and the standard cyclotomic discriminant bound give the asserted logarithmic bound. The root discriminant of any subfield is no larger. The split-prime effective Chebotarev estimate under Dedekind ERH used in §26 of the phase note (from the Grenié–Molteni prime-ideal bound separating degree-one ideals and higher residue degrees) gives an absolute error \(O(\sqrt{KB}\,t^{C_1})\) in the interval for p at each of these fields, uniformly for \(K\le(2B)^\tau,\ g\le2B,\ j\le B^\sigma\). Here \(\sigma>0\) is fixed and sufficiently small. Equivalently one may use the standard effective split-completely Chebotarev error with logarithmic root discriminant and count higher-degree prime ideals separately as in the cited bound. The uniform degree and discriminant estimates above verify its parameters.

Apply the dimension-one upper Rosser sieve to rough b in this dyad, using level \(B^\sigma\) and cutoff \(z=\min(P_0,B^{\sigma/(2s_0)})\), fixed sufficiently large \(s_0\). For primes \(q\le z\) not dividing \(6K\), divisibility \(q\mid b\) is exactly \(p\equiv1\bmod q\). Local sieve weights are \(1/(q-1)\). Their product, omitting \(q\mid6K\), is \(O(f(K)/t_0)\): \(\log z\gg t_0\) as \(B\ge P_0/2\), the factors \(1-1/(q-1)\) differ from Mertens factors by a convergent correction, and omitted inverse factors cost \(O(f(K))\). The prime interval main term from (12) is thus at most
\[
                   \ll \frac{B f(K)}{t t_0\,i\,\varphi(K)
                                              \varphi(g_2)} .
\]
Sum this over both signs and over all \(h\mid M,\ i\ge1,\ ih\le(2B)^\tau\). The restrictions that were dropped can only increase the bound. We have \(\varphi(ih)\ge\varphi(i)\varphi(h)\), \(f(ih)\le f(i)f(h)\), and
\[
        \sum_{h\mid M}f(h)/\varphi(h)
          \le\prod_{q\le P_0}(1+q^2/(q-1)^3)\ll t_0 .
\]
For a prescribed divisor \(g_1\mid g\), summing over \(i\) with \(g_1\mid i\) gives
\[
 \sum_{g_1\mid i}\frac{f(i)}{i\varphi(i)}
        \ll\frac{f(g_1)}{g_1\varphi(g_1)}
\]
by the convergence of \(\sum_{j\ge1} f(j)/(j\varphi(j))\) and the same multiplicative inequalities. Consequently summing the main terms over \(g_1\mid g\) bounds the dyadic weighted count by
\[
     \ll \frac1t\sum_{g_1\mid g}
                   \frac{f(g_1)}{g_1\varphi(g_1)\varphi(g/g_1)}
      =\frac{f(g)^2}{t g}. 
\]
The equality uses squarefree g and \(1+f(q)/q=f(q)\). For errors the number of pairs \((h,i)\) being summed is at most \(\sum_{K\le(2B)^\tau}\tau_{\rm div}(K)=O(B^\tau(1+\log B))\), where \(\tau_{\rm div}\) is the divisor-count function; the number of sieve terms is \(O(B^\sigma)\) with coefficients at most one in absolute value. The preceding split-prime errors sum after normalization by B to \(O(B^{-1/2+3\tau/2+\sigma}t^{C_2})\). Choose fixed \(\kappa_0<(1-3\tau)/2-\sigma\). We conclude that uniformly for all such g, including \(g=1\), the harmonic mass from this dyad is
\[
                         \ll f(g)^2/(t g)+B^{-\kappa_0}.           \tag{13}
\]

### 7.2. Uniform dependency weights and full CRT void

Choose \(\sigma,\kappa_0\) so that there is a fixed \(\kappa\) with \(2\tau<\kappa<\kappa_0\), possible exactly with a strict margin \(\tau<1/7\) here, and set \(\Delta=1-\tau/\kappa>1/2\). For \(g>B^\kappa\) an elementary bound supersedes (13): the number of b in the dyad divisible by g is \(O(B/g)\) when \(g\le2B\) (zero otherwise); the number of possible K is \(O(B^\tau)\); each \(K,b\) determines its prime and there are at most two records. Thus the dyadic mass is \(O(B^\tau/g)\), independent of h,i.

For squarefree rough \(g>1\), sum this last bound in dyads \(B<g^{1/\kappa}\), obtaining \(O(g^{-1+\tau/\kappa})=O(g^{-\Delta})\). Sum (13) in the remaining dyads \(B\ge g^{1/\kappa}\) up to D: the main sum is \(O(U f(g)^2/g)\) and the power-error sum \(O(g^{-\kappa_0/\kappa})=O(g^{-1})\). For \(g=1\), (13) directly gives total mass \(O(U)\). Hence uniformly over all sublists of the full actual (11) menu,
\[
       \lambda\ll U,\qquad m_g\ll U f(g)^2/g+g^{-\Delta}
                         \quad(g>1\text{ squarefree }P_0\text{-rough}). \tag{14}
\]
In particular \(m_q\ll U/q+q^{-\Delta}\). The total weighted neighbor mass of the whole dependency graph is therefore
\[
             \ll U^2/P_0+P_0^{1-2\Delta}=o(1).
\]
Trim records with neighbor mass above \(1/8\), losing \(o(1)\) intensity, and apply the LLL to the rest G as in §2. Its CRT void probability is at least \(\exp(-O(U))\). To include the trimmed records, expand their conditional inflation in squarefree divisors exactly as in (4); now \(a_q=\exp(4 m_q^G)-1\ll U/q+q^{-\Delta}\) uniformly. Against (14), the two terms of the divisor expansion sum to at most
\[
 \begin{split}
  &O\left(U\left[\prod_{q>P_0}(1+C(U/q+q^{-\Delta}) f(q)^2/q)-1\right]\right)\\
  &\qquad{}+O\left(\prod_{q>P_0}(1+C(U/q+q^{-\Delta})q^{-\Delta})-1\right)
      \ll U^2/P_0+U/P_0^\Delta+P_0^{1-2\Delta}=o(1).
 \end{split}
\]
The products converge since \(\Delta>1/2\); their logarithms tend to zero using even the sums over all integers above \(P_0\). The last estimate uses \(P_0=U^{2+\epsilon}\). The LLL conditional union bound then gives a full CRT void probability at least \((1-o(1))\exp(-O(U))\). 

There are at most \(O(D^{1+\tau})\) records in this menu (sum the bound on K over b), and their moduli are all at most D. Revised §1 transfers this entire CRT void to the actual interval with error \(O(D^{-1})\), negligible relative to \(\exp(-O(U))\). This establishes full menu avoidance in (11), not just an arbitrary sparse family selected from it.

Finally ordinary-square removal (6) carries over by (5) and (7). In (8) replace the local weights \(O(R/q)\) by \(O(U/q+q^{-\Delta})\); the divisor-product correction is now \(O(U/P_0+P_0^{-\Delta})=o(1)\), using \(m_g^{\mathcal O}\ll1/\varphi(g)\). All endpoint errors remain negligible: \(D^{-1}\) and \(X^{-\gamma+o(1)}\) both dominate in decay the CRT void \(\exp(-O(U))\). This proves the simultaneous ordinary ranges. 

The preceding conditional conclusion covers polynomially growing K on rough compressed ranks; the next part removes the roughness restriction. The unrestricted high-index branch and larger periods or primes are not covered.


### 7.3. Removing the rough-rank restriction altogether

In fact all actual phases with \(K\le b^\tau,\ b\le D\) can be treated on this anchor; the \(P_0\)-rough condition on b in (11) can be dropped. For \(b=1\) there is no actual contact at \(p>P_0>5\), as in §6. If \(b>1\) is not \(P_0\)-rough, at least one prime \(q\le P_0\) divides it, forcing \(h=(d,M)\) to contain the saturated power \(q^{2a_q}\), \(a_q=\lfloor\log P_0/\log q\rfloor\). As in §6 this implies \(h>P_0\), so also \(b>P_0^{1/\tau}\). The sum over all h dividing M with at least one such saturation has weight
\[
 \sum_{\substack{h\mid M\\\exists q\le P_0:\ q^{2a_q}\mid h}}
                     f(h)/\varphi(h)
 \ll t_0\sum_{q\le P_0}q^{-2a_q}\ll t_0 P_0^{-1/2}.
\]
For the first inequality use the union bound over the saturated coordinate in the same convergent-prime-product estimate as in §7.1, noting that \(f(q^{2a_q})/\varphi(q^{2a_q})\ll q^{-2a_q}\) uniformly. For the second, when \(q>\sqrt{P_0}\) sum \(q^{-2}\), and for \(q\le\sqrt{P_0}\) use \(q^{a_q}>P_0/q\), hence \(q^{-2a_q}<q^2/P_0^2\), and sum even over all integers q in that range.

For these nonrough records use the same mixed splitting fields and extra \(\zeta_{g_2}\) of §7.1 for any **rough** squarefree divisor \(g\mid b\), but no small-prime roughness sieve. Thus no factor \(1/t_0\) is gained from sifting, while the h sum is now \(O(t_0P_0^{-1/2})\) instead of \(O(t_0)\). The normalized dyadic bound analogous to (13) is
\[
             \ll \frac{t_0P_0^{-1/2} f(g)^2}{t g}
                                      +B^{-\kappa_0},
\]
by the same i sum and degree lower bound, with Chebotarev errors no larger because there is no sum over sieve j. This estimate applies only to dyads with \(B\gg P_0^{1/\tau}\) and vanishes below those. Taking \(g=1\) and summing gives total actual nonrough intensity \(O(Ut_0P_0^{-1/2})+o(1)=o(1)\) under the named ERH. For rough squarefree \(g>1\), repeat the split at \(B=g^{1/\kappa}\) with the same trivial large-g estimate of §7.2. Since \(t_0P_0^{-1/2}=o(1)\), the bound (14) remains valid for these added records as well.

Use the trimmed good rough list G from §7.2 for the LLL conditioning. A nonrough record can share a neighbor with G only at one of its prime divisors greater than \(P_0\), so its conditional inflation is bounded by the exact same product expansion over **rough** squarefree g, using (14) for the added list. Its aggregate inflation is \(o(1)\) and its unconditional total intensity was just shown to be \(o(1)\). Thus it can be included in the conditional union bound alongside the discarded rough records. The resulting full CRT void is still at least \(\exp(-O(U))\), and the total list size remains \(O(D^{1+\tau})\). Transfer to the actual interval and removal of the ordinary owner ranges are unchanged. This proves the assertion of §7 with **no roughness restriction on b**, no upper bound on h or i individually except their product \(K\le b^\tau\), and no exact target-order requirement. The large compressed residual index \(K>b^\tau\) and large ordinary periods and prime heights outside the stated ranges, as well as unrestricted common nonordinary owners there, remain open.



### 7.4. Sharper polynomial cutoff \(0<\tau<1/5\)

The same conclusion, including the removal of the rough-rank restriction in §7.3, holds for every fixed \(0<\tau<1/5\) if one takes \(P_0=\lfloor U^A\rfloor\) with a sufficiently large fixed A depending on \(\tau\). The proof retains the main splitting estimates (12)–(13) but treats large gcds in the conditional inflation by a per-record Rankin bound instead of a global squarefree-divisor product.

Choose sufficiently small \(\sigma>0\) and fixed \(\kappa,\kappa_0\) with
\[
            \tau<\kappa<\kappa_0<(1-3\tau)/2-\sigma,\qquad
            \Delta=1-\tau/\kappa>0.
\]
These inequalities are possible for every stated \(\tau<1/5\). The same sieve/ERH proof establishes (13), and the trivial dyadic bound for \(g>B^\kappa\) still applies, where g is squarefree and rough. The nonrough-rank records are included using the saturated h bound of §7.3; when \(A>2\) their total intensity is \(o(1)\) and their dyadic bounds are no larger than (13) (increase constants). Thus \(\lambda\ll U\) for the full selected menu, and summing the two ranges of dyads gives (14) with the new positive \(\Delta\), which can now be less than \(1/2\).

For each prime \(q>P_0\), decompose \(m_q=m_q^{\rm sm}+m_q^{\rm lg}\), the contributions where respectively \(q\le B^\kappa\) and \(q>B^\kappa\) in the dyadic band of the compressed rank b. The estimates used to derive (14) show \(m_q^{\rm sm}\ll U/q,\ m_q^{\rm lg}\ll q^{-\Delta}\). But also
\[
                 \sum_{q>P_0}m_q^{\rm lg}\ll_\kappa \lambda\ll U,
\]
since each record in a band \(B<b\le2B\) has \(O_\kappa(1)\) prime divisors greater than \(B^\kappa\). Hence
\[
 \sum_{q>P_0}m_q^2
       \ll U^2/P_0+P_0^{-\Delta}U=o(1)
\]
if A is chosen sufficiently large. This proves the small weighted dependency cost for the rough-rank graph, without needing \(\Delta>1/2\). Trim the rough records as before, obtaining G of CRT void at least \(\exp(-O(U))\). The nonrough records still have unconditional intensity \(o(1)\) and are kept for the conditional union bound along with the trimmed rough records.

For \(q>P_0\) put \(a_q=\exp(4m_q^G)-1\ll U/q+q^{-\Delta}\). The sum of inflation terms is again bounded by the sum over squarefree rough divisors \(g>1\) of \(a(g)=\prod_{q\mid g}a_q\) times the corresponding weighted record count. For the contributions with \(g\le B^\kappa\) in their record bands, (13) summed only over \(B\ge g^{1/\kappa}\) gives \(m_g^{\rm sm}\ll U f(g)^2/g\); the normalized error \(O(g^{-\kappa_0/\kappa})\) is absorbed. The resulting product cost is
\[
 \ll U\left[\prod_{q>P_0}(1+C(U/q+q^{-\Delta})f(q)^2/q)-1\right]
        \ll U^2/P_0+U/P_0^\Delta=o(1).
\]
All constants here are independent of X.

For the contributions with \(g>B^\kappa\), fix any \(0<s<\min(\Delta,1)\). For each single record in the b-band, including nonrough b, use the elementary Rankin inequality
\[
 \sum_{\substack{g\mid b,\ g>B^\kappa\\g\ {\rm squarefree},\
                      g\ P_0{\rm -rough}}}a(g)
    \le B^{-\kappa s}
       \prod_{\substack{q\mid b\\q>P_0}}(1+a_q q^s).
\]
The logarithm of the product is bounded by
\[
 O\left(\frac{\log(2B)}{t_0}
              (U/P_0^{1-s}+P_0^{-(\Delta-s)})\right)
                       =o(\log B)
\]
uniformly once \(A(1-s)>1\), since \(b\le2B\) has at most \(\log(2B)/t_0\) rough prime divisors. Thus the large-divisor weight per record is \(O(B^{-\kappa s/2})\). All rough bands have \(B\ge P_0/2\), and nonrough contacts have even larger b. Multiplying by record weights and summing all bands costs \(O(U P_0^{-\kappa s/2})=o(1)\) if \(A\kappa s/2>1\). Choose A to satisfy these and the earlier inequalities. The conditional inflation of the omitted rough and all nonrough records is therefore \(o(1)\). This establishes the full CRT void lower bound \(\exp(-O(U))\) for all actual \(K\le b^\tau\) contacts through D, without any roughness restriction.

Revised §1 transfers this void to the actual interval, and the ordinary-square removal §5 is unchanged. Its divisor product against \(m_g^{\mathcal O}\ll1/\varphi(g)\) has logarithm \(O(U/P_0+P_0^{-\Delta})=o(1)\), not requiring \(\Delta>1/2\), and all endpoint errors remain negligible. The ERH seed of §3 continues to give harmonic intensity \(\gg U/\log P_0\) because A is fixed. This proves the sharper cutoff; the unrestricted high-index branch \(K>b^\tau\) is still not excluded.


## 8. Simultaneous extra tame families with power-saving support counts

The larger-cutoff void of §7.4 can be combined with additional actual tame or native nonordinary square phase families far outside its modulus horizon. The following transfer observation makes explicit the support-count hypothesis needed; it does not assert that unrestricted high-index contacts satisfy that hypothesis.

Keep the anchor and good rough list G of §7.4, with the sufficiently large fixed A there in \(P_0=U^A+O(1)\), its CRT void probability \(\beta_G\ge\exp(-O(U))\), and its prime dependency weights \(m_q^G\ll U/q+q^{-\Delta}\) for \(q>P_0\), \(\Delta>0\). For any additional event of one residue modulo T, the LLL conditional inflation factor is bounded by
\[
 \exp(4\nu(T))\le
 \exp\left(4\sum_{\substack{q\mid T\\q>P_0}}m_q^G\right)
 \le T^{e_X},\qquad
 e_X\ll\frac{U/P_0+P_0^{-\Delta}}{\log P_0}=o(1).
\]
The estimate follows since T has at most \(\log T/\log P_0\) distinct prime divisors greater than \(P_0\); it is uniform even for arbitrarily large T. Thus an auxiliary family whose T-dyad counts are \(O(Y^{1-\delta_1})\) for \(Y<T\le2Y\), a fixed \(\delta_1>0\), and whose minimum modulus tends to infinity, has total CRT conditional probability sum \(o(1)\). More generally it suffices directly that \(\sum T^{-1+e_X}=o(1)\) for the auxiliary family. If its total number of events is \(O(X^{1-\delta_2})\) for some fixed \(\delta_2>0\), (5) transfers this negligible cost to the actual G-avoiding rows: summing the two errors gives \(O(D^{-1}\sum 1/T)+X^{-\delta_2+o(1)}=o(\beta_G)\). This applies alongside the already established ordinary ranges and the full selected menu of §7.4, whose actual void was at least \((1-o(1))\beta_G\). In particular the positive \(\exp(-O(U))\) lower fraction persists.

Here is a concrete additional **actual tame** application, including every common native nonordinary square owner in its range. Use the selected-divisor support estimates already proved under the named Dedekind ERH in [§16 of the phase note](shifted-primitive-rough-rank-unsaturation.md). In the original notation \(d=\operatorname{ord}_p(2)\), \(i=(p-1)/d\), choose
\[
       0<\lambda_0<\mu_0<1/2,\qquad
       \lambda_0<c<1,\qquad
       \rho=\max(1-2\lambda_0,\,1/2+\mu_0),\qquad c+\rho<1.
\]
Require \(i\le p^c\) and the existence of an integer \(j\mid i\) with \(p^{\lambda_0}\le j\le p^{\mu_0}\). As in the cited §16, every prime supporting either shift splits in the rank-two fields \(\mathbb Q(\zeta_j,2^{1/j},9^{1/j})\). The support-prime count in \(P\le p<2P\) is \(O(P^\rho)\), independent of the true phase. Indeed the mixed degree is \(\gg j^2\varphi(j)\), the logarithmic root discriminant \(O(\log j)\), and the smoothed effective split-prime GRH estimate (75) there bounds each j by \(O(P/(j^2\varphi(j)\log P)+\sqrt P)\). Summing over the divisor interval gives the claimed exponent. This is the previous rank-two estimate, not a new Artin-density assumption.

Consider every actual contact in this selected-divisor class at prime heights
\[
                 \exp(U^{A+1})\le p\le X^{(1-\eta)/\rho},
                    \qquad 0<\eta<1\ \text{fixed}.                \tag{15}
\]
If the lower endpoint exceeds the upper for small X the range is empty; for large X it is nonempty as a numerical range. The actual core tame modulus is \(b=d/h\), \(h=(d,M)\), with no restriction on the anchor gcd or on exact target order. Since \(h\le M\), \(\log M=O(U^A)=o(\log p)\) uniformly in (15). Thus \(b\ge p^{1-c-o(1)}\) and \(b\le p\). On prime height dyads the sum of conditional-weight upper bounds \(b^{-1+e_X}\) is at most
\[
                             O(P^{\rho+c-1+o(1)}),
\]
uniformly, which is summable and has tail tending to zero from the lower height in (15), by the strict margin \(\rho+c<1\). The total support-prime count through its upper height is \(O(X^{1-\eta})\), summing the same dyadic bound and allowing both signs. When a tame contact is soluble, it has exactly one core residue modulo b, so the preceding auxiliary lemma applies with \(T=b\), even for those b above D. Removing the entire list therefore costs \(o(\beta_G)\) on the same actual rows.

For example \(\lambda_0=0.16,\ \mu_0=0.17,\ c=0.30\) give \(\rho=0.68\), \(\rho+c=0.98<1\). This includes some indices reaching \(p^{0.30}\) in size and tame-contact prime heights above X if \(\eta<0.32\). It is a genuine additional menu, not all such indices or all high prime heights. In particular, for any fixed \(0<\kappa_1<c_1<1/4\), all indices \(p^{\kappa_1}\le i\le p^{c_1}\) can be handled at once by finitely many such windows: cover the exponent interval \([\kappa_1,c_1]\) by open windows \((\lambda_0,\mu_0)\) with \(\mu_0<2\lambda_0,\ \mu_0<1/4\); take \(c=\mu_0\) for each and \(j=i\). Then \(c+\rho<1\) for every window. Use the maximum \(\rho\) from the finite windows in the upper height of (15); all support and recurrence bounds continue to hold simultaneously.

This appendix combines previously established selected-divisor support-count ranges with a full-CRT void through the much smaller D; it does not presume that all other high indices share these bounds. Native/common nonordinary square owners in the stated class are removed because a square contact necessarily entails the corresponding tame contact. Outside this class and the earlier menus, the unrestricted high-index and high-prime singleton problem remains open.

## 9. General fixed independent shifts

The AC0/LLL argument above applies to arbitrary fixed integers \(a\ge2\), \(c\ne0\) with \(\gcd(a,c)=1\), \(a,|c|\) multiplicatively independent, whenever a squarefree seed \(a^{n_0}+c\ne0\) is known for some fixed positive integer \(n_0\). Use the same anchors \(M=\operatorname{lcm}(1,\ldots,P_0)^2\), but take
\[
 n=n_0+Mu,\quad X\le n\le2X,\qquad v=-c/a^{n_0}.
\]
For every prime \(p>P_0\), put \(d=\operatorname{ord}_p(a)\), \(h=(d,M)\), \(r=d/h\), \(i=(p-1)/d\), \(K=ih=(p-1)/r\), ignoring the fixed prime divisors of \(ac\) (none divides a shifted value). An actual soluble tame phase on the core variable \(u\) has modulus \(r\), with \(v\in\langle a^M\bmod p\rangle\). For all sufficiently large \(P_0\) such a phase has \(r>1\), because \(r=1\) would require \(p\mid(-c-a^{n_0})\ne0\).

The following conclusions hold, with constants allowed to depend on the fixed data:
* The unconditional entire fixed finite \(K\)-menu tame void of §3 (anchor \(P_0=\lfloor(\log\log X)^{2+\epsilon}\rfloor\), \(D=\exp((\log X)^\alpha)\), \(\alpha<1/3\)) applies to all actual phases with \(r\le D\) and \(K\) in that menu. No exact target-order assumption is needed. Its proportion among actual anchored rows is at least \(\exp(-O(R))\), with \(R=1+\log\log D/\log P_0\).
* The unconditional growing menu of §6 applies with \(K\le(\log X)^\theta\), \(r\le D\) and its specified larger anchor \(P_0\); the resulting proportion is \(\exp(-O((\log X)^\theta))\) for the same allowed \(\alpha,\theta,\epsilon\).
* Under the named Dedekind ERH for the radical splitting fields below, the growing menu of §§7.1–7.3 applies on the first, smaller anchor with \(K\le r^\tau,\ r\le D\), for every fixed \(0<\tau<1/7\), with no roughness or exact target-order restriction. The sharper §7.4 cutoff covers every fixed \(0<\tau<1/5\) on its larger anchor \(P_0=\lfloor (\log\log X)^A\rfloor\), where the fixed \(A\) is chosen sufficiently large as in that section. In both cases the void proportion is at least \(\exp(-O(\log\log X))\).

In each conclusion, on those same actual rows one may also remove **all ordinary prime-square contacts** of this shift in the two ranges
\[
           p\le X^{1-\eta}\quad\text{or}\quad
           p\operatorname{ord}_p(a)\le X^{5/3-\eta},
                      \qquad 0<\eta<1\text{ fixed}.                \tag{15}
\]
Here ordinary means \(\operatorname{ord}_{p^2}(a)=p\operatorname{ord}_{p}(a)\) for odd \(p\nmid a\). No assertion of unbounded actual tame intensity is made for a general shift; the special explicit ERH seed giving that additional conclusion for \(2^n-3\) is not used in this extension.

To verify the transfer, first note that the full CRT and conditional CRT statements §§1,4 are purely statements about congruence events. The bounds of §§2,6 involve only the moduli \(r\) and the prime forms \(p=Kr+1\), with a bounded number of phases per pair \(K,r\); here there is at most one. Thus all those sieve, weighted-neighborhood and dependency-graph arguments apply unchanged. For the fixed or the unconditional growing menu, \(K<P_0\) eventually, so \(r\) is \(P_0\)-rough automatically by the exact saturation argument of §6 (\(q\le P_0\) dividing \(r\) forces \(h\) divisible by \(q^{2\lfloor\log P_0/\log q\rfloor}>P_0\)). The interval in \(u\) has length \(S=X/M+O(1)=X^{1-o(1)}\) and is consecutive; the AC0 precision and all size comparisons are unchanged.

For the square removal, all primes \(p\le P_0\) are already clear by the squarefree seed: if \(p\nmid a\), the order of \(a\) modulo \(p^2\) divides \(p(p-1)\mid M\) for odd \(p\), and for \(p=2\nmid a\) it divides \(2\mid M\); primes dividing \(a\) cannot divide the shifted row. For \(p>P_0\) ordinary, \(p\nmid M\) and any soluble square phase on \(u\) has exactly one residue class of period \(T=pr\). Tame solubility gives
\[
                     p\mid(-c)^r-a^{n_0 r}\ne0 ,
\]
so \(r\gg_{a,c,n_0}\log p\). It follows that their total reciprocal weight is \(O(1/\log P_0)\). If \(g>1\) is rough squarefree and \(g\mid T\), then either \(p\nmid g\), in which case \(g\mid p-1\) and Brun–Titchmarsh gives the divisor weight \(O(1/\varphi(g))\) by the same dyadic sum as (7), or \(p\mid g\), in which case \(g/p\mid p-1\) and \(p\) must be the largest prime factor of \(g\), with its single phase costing \(O(1/g)\). Thus (7) holds verbatim.

The number of square phase records in (15) is \(O_{a,c}(X^{1-\eta}+X^{1-3\eta/5})\). Indeed for \(Z=X^{5/3-\eta}\), the primes \(p\le Z^{3/5}\) are trivial. All others with \(pd\le Z\) have \(d\le Z^{2/5}\). Tame solubility in the original exponent implies \(-c\in\langle a\bmod p\rangle\); use the same rank-two collision product of \(a^{u'}(-c)^{v'}-1\) (clearing denominators), with \(|u'|,|v'|\ll Z^{1/5}\). Multiplicative independence makes every nonzero-vector numerator nonzero, and the total logarithmic product is \(O_{a,c}(Z^{3/5})\), giving \(O_{a,c}(Z^{3/5}/\log Z)\) remaining primes. The conditional CRT square-removal argument of §5, applied with these (unchanged shape) divisor weights and record count, then works in each of the three menus. In particular no new estimate at actual large square periods is implicit in (15).

For the Dedekind ERH menu, the only additional arithmetic inputs requiring verification in §§7.1–7.3 are the mixed Kummer degrees and ramification. For the prescribed integers \(h,i,K=ih\), replace the field by
\[
                   F=\mathbb Q(\zeta_K,a^{1/i},v^{1/K}).
\]
A soluble phase forces complete splitting at \(p=Kr+1\), because \(a\) is an \(i\)-th power and \(v\) is a \(K\)-th power in \(\mathbb F_p^\times\). The primes under consideration are unramified since \(p\nmid acK\) for large \(P_0\).

Here is a uniform degree bound, including cyclotomic ramification at primes dividing the fixed radicands. Choose a nonzero two-by-two minor \(\mathcal D\) of the rational-prime valuation vectors of \(a,v\) (the latter is the vector of \(|c|\) minus \(n_0\) times that of \(a\)). If \((a^h)^x v^y\in C^{\times K}\) for a cyclotomic field \(C\), then all its rational-prime valuations multiplied by 2 are divisible by \(K\). Indeed enlarge the cyclotomic field by \(\zeta_{2K}\) to take the positive real root of the absolute value. If this radical \(\beta>0\) has least positive rational-power denominator \(e\), so \(\beta^e\in\mathbb Q^\times\), its degree over \(\mathbb Q\) is exactly \(e\): the degree is at most \(e\), and if the degree is \(f\), the norm of \(\beta\) is \(\beta^f\) times a root of unity; positivity of \(\beta\) and rationality of the norm force \(\beta^f\in\mathbb Q\), hence \(e\mid f\). A real radical field of degree \(e>2\) is not normal, since its irreducible binomial has nonreal conjugate roots. A subfield of an abelian cyclotomic extension is normal, so \(e\le2\). This proves the valuation assertion. Apply the adjugate of the chosen two-by-two minor to the valuation congruences: \(K\mid 2\mathcal D h x\) and \(K\mid2\mathcal D y\), so \(i\mid2\mathcal D x\), \(K\mid2\mathcal D y\). There are at most \(4\mathcal D^2\) kernel pairs modulo \(i,K\). Thus Kummer theory gives
\[
              [F:\mathbb Q]\ge \frac{i K\varphi(K)}{4\mathcal D^2}. \tag{16}
\]
This replaces (12) only by a fixed constant factor.

For rough squarefree \(g\mid r\), use \(g_1=(g,i)\), \(g_2=g/g_1\) as in §7.1. Since \(h\mid M\) is smooth, \(g_2\) is coprime to \(K\); for large \(P_0\) it is also coprime to \(ac\). Hence adjoining \(\zeta_{g_2}\) contributes degree \(\varphi(g_2)\) by disjoint finite ramification, and adjoining the squarefree small-prime sieve moduli \(j\) supported outside \(6acK\) contributes the corresponding factor \(\varphi(j)\). The logarithmic root discriminant is \(O_{a,c,n_0}(\log(2Kgj))\): these fields lie in
\[
           \mathbb Q(\zeta_{2Kgj},a^{1/K},|c|^{1/K}).
\]
The same radical-kernel argument for \(a,|c|\) gives joint radical degree \(\gg_{a,c}K^2\) over its cyclotomic base, so each sequential radical extension has degree \(\gg_{a,c}K\). The two monic integral binomials have logarithmic discriminant \(O_{a,c}(K\log(2K))\). Their minimal factors over the respective intermediate number fields are monic integral and their discriminants divide the binomial discriminants by the resultant product identity. Dividing these relative logarithmic discriminant bounds by the corresponding degrees in the root-discriminant tower gives the stated bound, together with the elementary cyclotomic discriminant bound and monotonicity for subfields.

These are precisely the degree, ramification and root-discriminant estimates used in §§7.1–7.3. The same cited effective split-prime estimate under Dedekind ERH, the dimension-one upper sieve (omitting the fixed primes of \(6ac\)), and the sums over \(h,i,g_1\mid g\) prove (13)–(14) with constants depending on \(a,c,n_0\). The omitted fixed primes merely modify these constants. The nonrough saturation and \(h\)-weight bound of §7.3 depend only on M, not on the radicands. All ensuing LLL conditioning, complete-list transfer and ordinary-square removal therefore apply unchanged, including the per-record large-divisor Rankin refinement of §7.4, which depends only on the estimates (13)–(14) and the stated larger anchor. This proves the general fixed-shift extension with the stated scope; unrestricted compressed residual indices and large ordinary private square phases remain open.

### 9.1. Generic unbounded actual intensity under the same ERH

For the general independent shift of §9, there is in fact a fixed \(K_0\), depending only on \(a,c,n_0\), such that the first (small-anchor) fixed menu already has unbounded actual reciprocal intensity under Dedekind ERH. The same then holds for the larger compressed-index menu of §7 on both of its polylogarithmic anchors. This extends the special intensity seed of §3; it is not a squarefree-infinitude theorem.

Let \(\mathcal D\ne0\) be the valuation minor from (16). Choose a fixed even integer \(K_0\) divisible by \(8\operatorname{rad}(ac)\) and with \(v_2(K_0)>v_2(2\mathcal D)\). Write
\[
          C_0=\mathbb Q(\zeta_{K_0}),\qquad
          F_0=C_0(a^{1/K_0},v^{1/K_0}).
\]
The maximal subfield of \(F_0\) abelian over \(\mathbb Q\) is precisely \(C_0\). To verify this, \(F_0/\mathbb Q\) is Galois, and its maximal abelian subfield \(F_{\rm ab}\) contains \(C_0\). By exact Kummer correspondence over \(C_0\), the intermediate field \(F_{\rm ab}/C_0\) is generated by radicals of the form \(\beta=(a^xv^y)^{1/K_0}\) (the relevant Kummer class subgroup is a subgroup of the classes of \(a,v\) generated in \(C_0^\times/C_0^{\times K_0}\); multiplying representative by a \(K_0\)-th power of an element of \(C_0\) does not change the generated field). Since \(F_{\rm ab}\) is abelian over \(\mathbb Q\), the positive real \(K_0\)-th root of \(|a^xv^y|\) is in an abelian extension after adjoining \(\zeta_{2K_0}\). The same real-radical degree argument as for (16) shows that its rational-power denominator is at most 2, hence the valuations of \(a^xv^y\) satisfy \(K_0\mid2\mathcal D x,2\mathcal D y\). Our choice of the 2-adic depth of \(K_0\) makes \(x,y\) even. In particular \(a^xv^y>0\), irrespective of the sign of \(v\). Its positive root is now already in \(F_{\rm ab}\) (multiply by a \(K_0\)-th root of unity if needed). It has degree at most two, and its rational squareclass, if nontrivial, is supported on primes dividing \(ac\). Every such quadratic field has conductor dividing \(8\operatorname{rad}(ac)\) and is therefore in \(C_0\). Hence every radical generator of \(F_{\rm ab}/C_0\) lies in \(C_0\), proving the assertion.

It follows for every positive integer \(j\) that
\[
        F_0\cap\mathbb Q(\zeta_{K_0 j})=C_0,\qquad
        [F_0(\zeta_{K_0 j}):F_0]=
                     \varphi(K_0j)/\varphi(K_0).                  \tag{17}
\]
Indeed the intersection is abelian over \(\mathbb Q\), and the degree identity follows from Galois linear disjointness over the intersection. This removes every possible fixed cyclotomic obstruction to making \(r=(p-1)/K_0\) rough at primes splitting in \(F_0\), including primes dividing \(K_0\).

Take \(P_0=\lfloor U^A\rfloor\), \(U=\log\log X\), with any fixed \(A>2\) (this includes \(A=2+\epsilon\) of the small anchor or \(A\) as prescribed for §7.4), \(t_0=\log P_0\), and a dyad \(B<r\le2B\), \(t=\log B\ge t_0(\log t_0)^2\). Sift primes \(p=K_0r+1\) splitting completely in \(F_0\), imposing \(r\) coprime to every prime at most \(P_0\). For squarefree sieve divisor \(j\), the condition \(j\mid r\) means \(p\equiv1\bmod K_0j\), so by (17) the simultaneous split-prime main term is the base split-prime main term times
\[
       \frac{\varphi(K_0)}{\varphi(K_0j)}
       =\prod_{\substack{q\mid j\\q\mid K_0}}\frac1q
        \prod_{\substack{q\mid j\\q\nmid K_0}}\frac1{q-1}.
\]
Equivalently this includes the fixed exact \(q\)-adic levels \(v_q(p-1)=v_q(K_0)\) for \(q\mid K_0\). Every bad local weight is strictly less than 1, since \(2\mid K_0\), and their product of surviving factors is \(\asymp_{K_0}1/t_0\) by Mertens. The same effective prime-ideal Chebotarev estimate under Dedekind ERH and dimension-one lower Rosser sieve as in §3 apply with level \(B^\sigma\) for sufficiently small fixed \(\sigma>0\). In detail the root-discriminant bound for these fields is \(O_{a,c,K_0}(\log(2j))\) by the superfield argument of §9, so the sum of the errors over the sieve moduli is \(O_{a,c,K_0}(B^{1/2+\sigma}t^{C_3})\) for a fixed \(C_3\), negligible compared with \(B/(t t_0)\). The lower-sieve parameter \(\log(B^\sigma)/\log P_0=\sigma t/t_0\to\infty\), so its lower bound is a fixed positive multiple of the main product. Thus
\[
 \#\{B<r\le2B:\ r\text{ is }P_0\text{-rough},\
       p=K_0r+1\text{ splits completely in }F_0\}
                    \gg_{a,c,K_0}\frac{B}{t t_0}.                 \tag{18}
\]

For these split primes, both \(a,v\) are \(K_0\)-th powers modulo \(p\), so each order divides \(r\). We remove primes where at least one of the orders is a proper divisor. If \(w\) is either \(a\) or \(v\) and its order is a proper divisor of \(r\), there is a prime \(q\mid r\) such that \(\operatorname{ord}_p(w)\mid r/q\). Necessarily \(q>P_0\). For large \(P_0\), \(q\nmid K_0ac\). Then \(p\equiv1\bmod K_0q\) and \(w\) is a \(K_0q\)-th power in the cyclic group modulo \(p\), so \(p\) splits in the one-radical field \(\mathbb Q(\zeta_{K_0q},w^{1/(K_0q)})\). Its degree is \(\gg_{a,c,K_0}q(q-1)\): \(w\ne\pm1\), and the real-radical valuation argument bounds the kernel of its single Kummer generator by a constant depending only on \(w\). Its log root discriminant is \(O_{a,c,K_0}(\log(2q))\) by the same superfield argument as above. The following three-range estimates are the same Hooley deletion estimates of §3, with these explicit degree and height inputs.

Choose a sufficiently large fixed \(C_4\). For \(P_0<q\le\sqrt B/t^{C_4}\), sum the effective split-prime estimates (dropping the original splitting or roughness requirements only enlarges the count). Their total main term is \(O(B/(tP_0))\); the summed errors are \(O(B/t^{C_4-C_5})\) for a fixed \(C_5\), by the uniform root-discriminant bound. Taking \(C_4>C_5+4\) makes this \(o(B/(t t_0))\), since \(t\ge t_0(\log t_0)^2\). The main term is likewise negligible.

For \(\sqrt B/t^{C_4}<q\le\sqrt B\,t^{C_4}\), use only \(p\equiv1\bmod K_0q\). Brun–Titchmarsh gives \(O_{K_0}(B/(q t))\) primes per q, since \(\log(B/q)\asymp t\) throughout. By the prime reciprocal sum on this narrow multiplicative interval (or Chebyshev in dyads), the total is \(O(B\log t/t^2)=o(B/(t t_0))\).

Finally any \(q>\sqrt B\,t^{C_4}\) forces \(\operatorname{ord}_p(w)\le 2\sqrt B/t^{C_4}\). These primes divide the product of the nonzero cleared numerators of \(w^d-1\) for \(1\le d\le2\sqrt B/t^{C_4}\). Its logarithmic size is \(O_w(B/t^{2C_4})\), so the count of distinct primes, each costing \(\gg t\) in this product, is \(O_w(B/t^{2C_4+1})=o(B/(t t_0))\). This works equally for a rational signed \(w=v\) since \(|v|\ne1\).

Taking the union over the two bases still deletes only \(o(B/(t t_0))\) primes. Thus a fixed positive multiple of (18) remains, with both orders exactly \(r\). At every retained prime \(d=r\) is rough, \(h=(d,M)=1\), \(i=K_0\), and \(v\in\langle a^M\bmod p\rangle=\langle a\bmod p\rangle\), because the cyclic group has a unique subgroup of each order and \((r,M)=1\). Each prime therefore supplies a genuine soluble tame phase on the core variable. It is in the fixed compressed \(K_0\) menu and also in each growing menu once \(r\) is sufficiently large.

Summing the reciprocal mass of these actual phase records over full dyads within \(t_0(\log t_0)^2\le\log r\le\log D\) gives
\[
      \gg_{a,c,K_0}\frac1{t_0}
                   \int_{t_0(\log t_0)^2}^{\log D}\frac{dt}{t}
       \asymp \frac{U}{t_0}\longrightarrow\infty .
\]
Indeed \(\log D=(\log X)^\alpha\), \(\log\log D=\alpha U\), and the logarithm of the lower endpoint is \(O(\log t_0)=o(U)\). The void theorem of §9 therefore avoids the entire selected actual tame list at genuinely unbounded harmonic intensity for any fixed independent shift under the named ERH. There is no corresponding intensity assertion here on the much larger anchor of its unconditional logarithmic-power \(K\)-menu, whose \(\log P_0\) is on the scale \(U\). The square removal remains limited to (15) and unrestricted large private square contacts remain open.


## 10. Further polynomial-index improvement to \(0<\tau<1/3\)

The full conclusion of §7.4, including all nonrough compressed ranks, holds for every \(0<\tau<1/3\). No new splitting-field estimate is needed: use (13) even for the large-prime-divisor contribution to the dependency graph rather than its former elementary substitute.

Fix \(\sigma>0\) small enough and fixed \(0<\kappa<\kappa_0<(1-3\tau)/2-\sigma\), and increase the anchor exponent A in \(P_0=\lfloor U^A\rfloor\) as necessary below. The proof of (13) was uniform for all squarefree rough \(g\le2B\), with no condition relating g and \(B^\kappa\). The same is true of the nonrough-rank bound in §7.3, which has a smaller main-term coefficient since \(t_0/\sqrt{P_0}=o(1)\) and no sieve error sum. Hence both bounds are valid at \(g=q\) even when \(q>B^\kappa\). For this large-q branch, sum dyads \(q/2\le B<q^{1/\kappa}\): the main terms contribute \(O(U/q)\) and the power-error sum \(O(q^{-\kappa_0})\). For the small-q branch the same bound as in §7.4 gives \(O(U/q)\). Consequently
\[
 m_q^{\rm lg}\ll U/q+q^{-\kappa_0},\quad
 m_q^{\rm sm}\ll U/q,\qquad
 \sum_{q>P_0}m_q^{\rm lg}\ll_\kappa U .
\]
The last inequality is still the simple per-record bound of \(O_\kappa(1)\) prime divisors \(q>B^\kappa\). Thus the weighted neighborhood sum is
\[
 \sum_{q>P_0}m_q^2\ll U^2/P_0+ UP_0^{-\kappa_0}=o(1)
\]
for fixed sufficiently large A. The total harmonic weight is \(O(U)\) from (13) at \(g=1\); the nonrough contribution is \(O(Ut_0/\sqrt{P_0})+o(1)=o(1)\) by §7.3. Trim rough records and apply LLL to G as before, giving CRT void at least \(\exp(-O(U))\).

The conditional product expansion of §7.4 now has local weights
\(a_q=\exp(4m_q^G)-1\ll U/q+q^{-\kappa_0}\). For \(g\le B^\kappa\), summing (13) over \(B\ge g^{1/\kappa}\) absorbs the errors into \(O(U f(g)^2/g)\), since \(\kappa_0/\kappa>1\). The small-divisor expansion costs \(O(U^2/P_0+U/P_0^{\kappa_0})=o(1)\). For \(g>B^\kappa\), fix \(0<s<\min(\kappa_0,1)\) and use exactly the per-record Rankin bound of §7.4 with \(\kappa_0\) in place of \(\Delta\): its product logarithm is at most
\[
 O\left(\frac{\log(2B)}{t_0}
                (U/P_0^{1-s}+P_0^{-(\kappa_0-s)})\right)=o(\log B).
\]
The aggregate large-divisor cost is \(O(U P_0^{-\kappa s/2})=o(1)\); choose A with \(A(1-s)>1\), \(A\kappa s/2>1\), \(A\kappa_0>1\), and \(A>2\). This includes the trimmed rough records and all nonrough records. Their total conditional cost remains \(o(1)\), proving the same full CRT void. Transfer to the actual interval and simultaneous ordinary ranges (6) are unchanged. In §8's auxiliary-family estimate one may now replace \(\Delta\) by \(\kappa_0\); all selected-divisor applications there continue to apply.

Thus under the same named Dedekind ERH, for every fixed \(0<\tau<1/3,\ 0<\alpha<1/3\), an actual proportion \(\exp(-O(\log\log X))\) on the anchor \(M=\operatorname{lcm}(1,\ldots,\lfloor(\log\log X)^A\rfloor)^2\) avoids all tame contacts of both signs with \(b\le\exp((\log X)^\alpha)\) and \(K\le b^\tau\), without roughness, target-order or individual h/i restrictions, simultaneously with (6) and the auxiliary families of §8. The harmonic intensity is still unbounded by the same seed under ERH. The larger \(K>b^\tau\) class and unrestricted high-prime singleton owners remain outside the theorem.

The same improvement applies to the general fixed independent shifts of §9, with their squarefree seed anchor and the corresponding ordinary ranges (15). In fact its proof changes only the fixed constant in (13), by the determinant-based degree estimate (16) and the root-discriminant bound of §9. The large-q aggregation, nonrough saturation and Rankin estimate use only (13), bounded record multiplicity, and the unchanged rough divisor weights of the ordinary contacts. No unbounded actual harmonic intensity is asserted for an arbitrary shift.

## 11. Sparse compressed indices and mixed selected divisors, including a critical prime window

The preceding polynomial cutoff extends much further on sparse structural index families. The same named Dedekind ERH is assumed. Keep the notation \(U=\log\log X\), \(P_0=\lfloor U^A\rfloor\), \(M=\operatorname{lcm}(1,\ldots,P_0)^2\), \(D=\exp((\log X)^\alpha)\) with \(0<\alpha<1/3\). The conclusions below concern actual tame phases (so also all native square owners within them), for both signed shifts as in §10, and, by §9, fixed independent coprime shifts with a fixed squarefree seed. None of the added families exhausts all high indices.

### 11.1. A sparse-index full-menu theorem

Fix \(0<t<1,\ \rho\ge0\) with \(t+2\rho<1\). On each dyad \(B<b\le2B\) designate any set of integers \(\mathcal K_B\subset[1,(2B)^t]\) with cardinality \(O_\epsilon(B^{\rho+\epsilon})\) for every fixed \(\epsilon>0\), uniformly in X and B. The sets can depend on the dyad, parameters, and shift, provided the uniform bound holds. Include every actual tame contact for which \(K=ih\in\mathcal K_B\), with no rough-rank or target-order restriction, through \(b\le D\). One may include any fixed finite collection of such menus alongside the full dense menu \(K\le b^{\tau_0}\) for any fixed \(\tau_0<1/3\) of §10. There remains an actual fraction at least \(\exp(-O(U))\) of anchor rows avoiding the entire union simultaneously with the ordinary ranges (6) and the §8 auxiliary families, for fixed A sufficiently large.

Indeed, in the proof of (13) simply designate the allowed pairs h,i in the dyad. Every main-term bound remains valid: they were already summed over all h dividing M and all i. The number of pairs for the new menu is at most
\[
 \sum_{K\in\mathcal K_B}\tau_{\rm div}(K) \ll_\epsilon B^{\rho+\epsilon}.
\]
For a squarefree rough \(g\mid b\), the split-field bound of §7.1 is uniform for \(g\le2B\), and the log root discriminants are \(O(\log B)\) throughout. After normalization by B, the total Chebotarev error, even with all \(O(B^\sigma)\) sieve divisors, is
\[
 O_\epsilon\big(B^{-1/2+t/2+\rho+\sigma+\epsilon}\big)
\]
for any \(\epsilon>0\), absorbing the log powers and divisor factors by choosing a slightly smaller auxiliary exponent. Choose fixed \(\sigma,\epsilon,\kappa_0>0\) with \(\kappa_0<(1-t)/2-\rho-\sigma-\epsilon\). For the combined finite union take a common smaller positive \(\kappa_0\) also satisfying the dense-menu cutoff. Thus (13) holds for the entire union with that error and an increased constant. The nonrough rank bound of §7.3 holds in exactly the same form since the saturated h sum was bounded without the K cutoff and there is now no sieve error. A compatible nonrough record has \(h>P_0\), hence \(b\gg P_0^{1/t}>P_0\) on the new menu (up to a fixed constant if allowing the upper dyadic endpoint). A rough record has \(b>P_0\); a compatible \(b=1\) is absent for \(p>P_0\) as before.

All of §10's dependency and conditional inflation estimates therefore apply with \(0<\kappa<\kappa_0\), including the large-prime-divisor branch which uses (13) for *all* \(g\le2B\). The total list size is at most a fixed power of D, since \(p=Kb+1\ll D^{1+t}\); take the maximum exponent for a finite union. No additional independence assumption on the phases or on the selected K-sets is used. This proves the assertion.

Two explicit examples extend beyond the dense cutoff, in addition to any fixed finite sparse index lists:

* All \(K\le b^t\) with \(\operatorname{rad}(K)\le b^\rho\), for \(t+2\rho<1\). Indeed, given a fixed squarefree radical \(r\), the count up to Y of integers with radical exactly r is at most
  \[
  Y^\epsilon \prod_{q\mid r}(q^\epsilon-1)^{-1}\ll_\epsilon Y^\epsilon.
  \]
  This is Rankin's inequality applied to the product of geometric series over all positive exponents at the primes q dividing r. The product is uniformly bounded because only finitely many primes have a factor greater than one. Sum over \(r\le(2B)^\rho\). Thus, for example, all prime-power indices up to \(b^t\) with base prime at most \(b^\rho\) are included, even when \(t>1/2\) for sufficiently small \(\rho>0\).
* All powerful indices \(K\le b^t,\ t<1/2\), where every prime exponent in K is at least two. Such integers have the representation \(K=u^2v^3\) with v squarefree: write each even exponent as twice an integer and each odd exponent at least three as three plus an even integer. Their count up to Y is \(O(\sqrt Y\sum_{v\ge1}v^{-3/2})=O(\sqrt Y)\). Take \(\rho=t/2\).

These statements are not a weighted first-moment theorem for all rank-two residual indices. In particular they leave a large prime-index tail.

### 11.2. Mixed selected divisors measured on the compressed-rank scale

Here the auxiliary deletion (§8) gives a different enlargement, with no high-prime-height condition to make h negligible. Fix \(0<t<1/2\) and exponents \(0<\lambda\le\mu_0<\mu_1<(1-t)/2\) with \(t<\lambda+\mu_0\). Consider all actual compatible contacts satisfying
\[
 K=ih\le b^t,\qquad \exists j\mid K,\ e\mid\gcd(i,j),\quad
 b^{\mu_0}\le j\le b^{\mu_1},\quad e\ge b^\lambda .
\]
On a dyad \(B<b\le2B\) there are \(O(B^{1-\delta})\) such phase records, where any fixed
\[
 0<\delta<\min\{\lambda+\mu_0-t,\ (1-t)/2-\mu_1\}
\]
is admissible. Each actual p supporting the shifted power splits in
\[
 F_{j,e}=\mathbb Q(\zeta_j,a^{1/e},v^{1/j}),\qquad v=-c/a^{n_0},
\]
with \((a,n_0)=(2,1)\) for the original anchor. The contact means v is a K-th power, i is the residual index of a, and \(e\mid i,\ e\mid j,\ j\mid K\). By the same two independent rational valuation minor argument as (12) and §9, the degree is \(\gg e j\varphi(j)\) (constant depending only on the fixed shift and base). In detail the Kummer classes over \(\mathbb Q(\zeta_j)\) are \(a^{j/e},v\); if their powers with exponents x modulo e, y modulo j multiply to a j-th power, applying the two-prime valuation minor and the cyclotomic rational-root denominator bound gives \(e\mid 2\Delta x,\ j\mid2\Delta y\), with fixed nonzero determinant \(\Delta\). The number of kernel pairs is at most \((2|\Delta|)^2\). The log root discriminant is \(O(\log(2j))\) from the same fixed-base superfield estimate, including the base and numerator/denominator of v; all sufficiently large p in the dyad are unramified because \(j\mid p-1\) and the fixed base/shift factors are bounded.

As \(p\le(2B)^{1+t}+1\), apply the split-prime count over prime-height dyads through this upper bound (starting at \(p>B\)). The smoothed bound (75) in the phase note, or its log-power variant in §7.1, applies uniformly, as \(\log j=O(\log p)\). For the cumulative P upper bound \(\asymp B^{1+t}\) this gives a main term \(O(P/(e j\varphi(j)\log B))\) and error \(O(\sqrt P(\log B)^C)\) per pair. For all possible pairs in the given range, using the divisor-count bound and \(\varphi(j)\ge j^{1-o(1)}\), the total after division by B is at most
\[
 B^{t-\lambda+o(1)}\sum_{j\ge B^{\mu_0}} j^{-2}
            + B^{-(1-t)/2+\mu_1+o(1)}
 \ll B^{t-\lambda-\mu_0+o(1)}+B^{-(1-t)/2+\mu_1+o(1)} .
\]
This counts each actual support prime at least once per relevant sign, and each support prime gives at most one compressed phase per sign. The asserted power-saving count follows.

Every such event has modulus \(b>P_0\) eventually, by the same saturation and \(K\le b^t\) argument in §11.1. So the conditional weights \(b^{-1+o(1)}\) of §8 are summable with vanishing tail, and the total number of events through
\[
 b\le X^{(1-\eta)/(1-\delta)},\qquad 0<\eta<1
\]
is \(O(X^{1-\eta})\). They can all be removed on the very same actual void rows. In particular for \(t\in(1/3,1/2)\), take \(t/2<\lambda=\mu_0<\mu_1<(1-t)/2\), and \(j=e\) any divisor of i in that window. This includes a high-index smooth-rank branch: if \(i\ge b^\lambda\) and all prime factors of i are at most \(b^\zeta\) with \(0<\zeta<\mu_1-\lambda\), successively multiplying its prime factors with multiplicity until first reaching \(b^\lambda\) gives a suitable divisor j. No restriction on h besides its definition or on the prime height relative to M is needed. The mixed version also allows extra factors in j coming from h; when \(e<j\), the degree saving is precisely the displayed e factor.

### 11.3. A logarithmically supercritical, constant-ratio prime window

The critical balance of §11.2 admits a further real enlargement for a narrow **prime** divisor window at moderate compressed ranks. Let \(\nu<1/2\) be fixed, put \(r=(1-\nu/2)/3\), fix \(C_*>0\) and fixed \(0<c_1<c_2\). Include all compatible contacts with
\[
 K\le b^{1/2}(\log b)^\nu,\qquad
 c_1\frac{b^{1/4}}{(\log b)^r}\le j\le
 c_2\frac{b^{1/4}}{(\log b)^r},\qquad j\mid i,\ j\text{ prime},
 \qquad b\le \exp(U^{C_*}).
\]
For large B write \(T=\log B,\ J=B^{1/4}T^{-r}\), and \(P\asymp B^{3/2}T^\nu\). All selected j in the dyad are in a fixed ratio interval about J. They give rank-two split fields of degree \(\gg j^2\varphi(j)\gg j^3\). In this paragraph the log-free smoothed split-prime error \(O(\sqrt P)\) is essential: this is (75) in the phase note, obtained by bounding the normalized smoothed prime-ideal error by \(\sqrt P(\log|\Delta_F|/[F:\mathbb Q]+1)/\log P+O(1)=O(\sqrt P)\). Its hypotheses hold for these j, whose logarithms are \(O(\log p)\) throughout the dyadic summation. The main term summed over j uses \(\sum_{j\asymp J,\ j\ {\rm prime}}j^{-3}\ll J^{-2}/\log J\); the error sum uses \(\#\{j\asymp J\}\ll J/\log J\). Thus the dyadic count divided by B is
\[
 \ll T^{\nu+2r-2}+T^{\nu/2-r-1}
   =O(T^{-4/3+2\nu/3}).
\]
Both terms have equal exponent, which is less than \(-1\) by the strict assumption on \(\nu\). The dyadic harmonic tail from \(b>P_0\) therefore tends to zero. The lower bound \(b>P_0\) again holds eventually: for all sufficiently large b the K cutoff is at most \(b^{t'}\) for a fixed \(1/2<t'<1\), so saturation forces \(b>P_0\) for a nonrough event, whereas rough b has this automatically. A fixed bounded b cannot be compatible for \(p>P_0\) since \(p\) divides the fixed numerator of \(v^b-1\) and \(v\) is not a rational root of unity.

For this logarithmic tail it would not suffice to use the uniform \(b^{o(1)}\) inflation without tracking its exponent. Instead choose A in the anchor so large that
\[
 e_X U^{C_*}=o(1),\qquad
 e_X\ll (U/P_0+P_0^{-\kappa_0})/\log P_0 ,
\]
where \(\kappa_0\) is the common positive dependency exponent of §11.1/§10. Hence \(b^{e_X}=1+o(1)\) uniformly in the stated cutoff, and the actual conditional sum is still \(o(1)\). The number of eligible p is \(X^{o(1)}\) there, so the accumulated (5) errors are negligible relative to the CRT void. All these phases are removed on the same rows. In particular positive \(\nu<1/2\) permits K strictly above the square-root scale by a logarithmic factor in a genuinely critical selected-prime window. The finite-height restriction \(\exp(U^{C_*})\) matters; the estimate is not asserted at arbitrary b. Higher K of other shapes and unrestricted actual singleton squares remain outside these results.


### 11.4. Smooth components of the compressed index

Let \(S_0(K)\) be the full \(P_0\)-smooth part of \(K=ih\), including every prime power with prime at most \(P_0\). In particular \(h\mid S_0(K)\). Fix \(0<\eta_0\le t<1,\ 0<\delta<s<1\) such that
\[
                   (1-s)\eta_0>(3t-1)/2.                         \tag{17}
\]
One may include all actual tame contacts with
\[
      p>P_0,\quad \log b\ge P_0^{1-\delta},\quad b\le D,\quad
                  K\le b^t,\quad S_0(K)\ge b^{\eta_0}
\]
in the simultaneous avoidance of §11.1, with no roughness or exact target-order restriction. In each dyad \(B<b\le2B\), count K by its smooth divisor \(w=S_0(K)\):
\[
 \#\{K\le(2B)^t:S_0(K)\ge B^{\eta_0}\}
 \ll B^t\sum_{\substack{w\ge B^{\eta_0}\\w\ P_0\text{-smooth}}}1/w
 \le B^{t-(1-s)\eta_0}
                      \prod_{q\le P_0}(1-q^{-s})^{-1}
 =B^{t-(1-s)\eta_0+o(1)}.
\]
Uniformly from the stated dyads, \(\log B\ge P_0^{1-\delta}-\log 2\), so the logarithm of this product \(O_s(1+P_0^{1-s})=o(\log B)\) because \(s>\delta\). Thus §11.1 applies with \(\rho=t-(1-s)\eta_0\ge0\), its strict condition \(t+2\rho<1\) exactly (17). The conclusion includes any h-dominated compressed index satisfying \(h\ge b^{\eta_0}\), since h divides its smooth component. For example \(t=1/2\) permits \(\eta_0>1/4\) by choosing sufficiently small fixed \(s,\delta\); \(t=0.6\) permits \(\eta_0>0.4\); and any \(t<1\) allows \(\eta_0\) sufficiently close to t. The resulting union may be taken on the same rows as the auxiliary families below. This applies equally to the fixed independent shifts of §9, where the same sparse-index theorem was proved.

### 11.5. A rank-one selected smooth component, including mixed h/i factors

In the next part as well, \(S_0(K)\) means the full \(P_0\)-smooth part of K (not merely that of i). We use the anchor \(P_0=\lfloor U^A\rfloor\), \(U=\log\log X\), with A sufficiently large for the preceding finite union. These are complementary high-index restrictions; the generic rough high-index branch remains open.

Fix constants \(0<\lambda\le\tau<1\), \(0<\delta<s<1\) satisfying the strict margins
\[
        \tau<(2-s)\lambda,\qquad \tau+2s\lambda<1 .                \tag{A}
\]
For such parameters define
\[
      \varepsilon_*=\min\{(2-s)\lambda-\tau,\ (1-\tau)/2-s\lambda\}>0 .
\]
One may choose \(0<\nu<\min(\varepsilon_*,1)\) arbitrarily. All actual tame contacts of both signs in the class
\[
    p>P_0,\quad \log b\ge P_0^{1-\delta},\quad K\le b^\tau,\quad
             S_0(K)\ge b^\lambda,\quad
             b\le X^{(1-\eta)/(1-\nu)},\quad 0<\eta<1\text{ fixed},  \tag{B}
\]
can be removed on the same actual rows as the entire union of fixed sparse menus in §11.1 (including §11.4), the dense menu of §10, and the other ordinary and extra-family screens already established. The anchored void fraction remains at least \(\exp(-O(U))\). If \(\eta<\nu\), (B) is even a superlinear compressed-rank horizon. In particular the assertion applies if \(h\ge b^\lambda\); for this latter subclass, since \(h\le M\), the actual ranks automatically satisfy \(b\le M^{1/\lambda}=X^{o(1)}\). No assertion of superlinear b for the h-only subclass is intended.

Here is the support count. In a dyad \(B<b\le2B\) in (B), with \(\log B\ge P_0^{1-\delta}-\log 2\), choose a divisor \(j\mid S_0(K)\) with \(B^\lambda\le j\le P_0 B^\lambda\), by multiplying its prime factors in order until reaching \(B^\lambda\). Every such j is \(P_0\)-smooth. Rankin's bound gives the number of possible selected j as
\[
 \ll (P_0 B^\lambda)^s
                \prod_{q\le P_0}(1-q^{-s})^{-1}
       \le B^{s\lambda+o(1)}.                                    \tag{C}
\]
Indeed the logarithm of the product is \(O_s(1+P_0^{1-s})=o(\log B)\) uniformly since \(s>\delta\), and \(\log P_0=o(\log B)\) too.

A soluble phase forces p to split in \(F_j=\mathbb Q(\zeta_j,v^{1/j})\): \(j\mid K\) implies \(p\equiv1\bmod j\) and v is a j-th power mod p. Here \(p>j\) since \(p=Kb+1\). The rank-one Kummer degree is \([F_j:\mathbb Q]\ge j\varphi(j)/2\). For completeness, the valuation at 3 of v is exactly 1. If \(v^k\) is a j-th power in the cyclotomic field, the real-radical argument of (12) gives \(j\mid 2k\), so the kernel in the cyclic group of j exponents has size at most two. The logarithmic root discriminant is \(O(\log(2j))\), by the same fixed-base radical superfield \(\mathbb Q(\zeta_{2j},2^{1/j},3^{1/j})\) and the rank-two joint degree bound used in §7.1, or directly by its minimal binomial factors and the root-discriminant tower. Thus the smoothed effective split-prime bound (75) of the phase note gives uniformly in a prime dyad
\[
       \#\{p\text{ split in }F_j,\ P\le p<2P\}
               \ll P/(j\varphi(j)\log P)+\sqrt P .
\]
As \(p=Kb+1\) in our b dyad, \(B<p\ll B^{1+\tau}\). Sum the preceding bound over this range in prime-height dyads; geometric summation gives \(O(B^{1+\tau}/(j\varphi(j)\log B)+B^{(1+\tau)/2})\). Sum this over the smooth menu (C), using \(j\varphi(j)\ge B^{2\lambda-o(1)}\), and divide by B to estimate the total reciprocal-rank intensity in the b dyad. It is at most
\[
                \ll B^{\,\tau-(2-s)\lambda+o(1)}
                       + B^{-(1-\tau)/2+s\lambda+o(1)}
                   \ll B^{-\nu},                                 \tag{D}
\]
where the last bound holds for sufficiently large X uniformly in the indicated dyads. The same computation before division by B gives \(O(B^{1-\nu})\) possible p. Each p yields at most two actual phases (one per sign), and determines its own b on the fixed anchor. This proves the dyadic record count needed in §8 of the AC0 note. Since the minimum b in (B) tends to infinity and their number through its stated upper cutoff is \(O(X^{1-\eta})\), §8 transfers the whole sparse list to the same CRT-void rows of §10, with conditional loss \(o(\beta_G)\). Both its tame and native nonordinary square contacts are therefore excluded.

The parameter range is genuinely beyond the unrestricted \(\tau_0<1/3\): for any fixed \(\tau<1\) and \(\lambda\) strictly between \(\tau/2\) and \(\tau\), choose a sufficiently small fixed \(s>0\) satisfying (A), then \(0<\delta<s\). This includes e.g. \(\tau=0.8,\lambda=0.5\), any sufficiently small \(s<0.2\). Large h in this range is not forbidden by the anchor shape: \(h\mid M\) permits values of logarithmic size comparable to \(P_0\), and the condition \(\log b\ge P_0^{1-\delta}\) allows \(h\ge b^\lambda\) at such scales. For a b beyond the h-only range, a large smooth part may instead come from i or their product. These are arithmetic parameter possibilities, not a claim of existence of actual contact primes in any special shape.


For the fixed independent coprime shifts of §9, use \(v=-c/a^{n_0}\) instead. Any one nonzero rational-prime valuation \(w\) of v gives the same rank-one degree lower bound with constant \(1/(2|w|)\), by the rational cyclotomic radical denominator argument. The logarithmic root-discriminant bound follows from the fixed-base superfield as in §9, and all count and simultaneous-transfer arguments are unchanged.

## 12. Tunable small anchors and near-endpoint simultaneous ordinary-square screens

For the general independent fixed shift and seed of §9, the bounded-independence transfer also admits a tunable anchor on which the **entire fixed finite compressed-residual-index menu** is avoided, yet the simultaneous ordinary-square screens extend almost to the Kummer support endpoint measured in the actual core interval length. No assertion about unrestricted large square owners is made.

Fix \(0<\alpha<1/3\), a finite set \(\mathcal K\) of positive residual indices, a fixed \(0<\eta_0<1\), and a function \(f(U)\to\infty\) with \(f(U)=o(\log U)\). For example one may use \(f(U)=\sqrt{\log U}\). Put
\[
 L=\log X,\quad U=\log L,\quad
 P_0=\lfloor\exp(U/f(U))\rfloor,\quad t_0=\log P_0,\quad
 M=\operatorname{lcm}(1,\ldots,P_0)^2,\quad D=\exp(L^\alpha).
\]
Take the actual consecutive interval in \(u\) defined by \(n=n_0+Mu\in[X,2X]\), of length \(S=X/M+O(1)\). Write \(d,h,r,K\) for the actual order, anchor gcd, compressed order and compressed residual index from §9. There is a fixed constant \(C_*>0\), depending on the fixed data and menu but not on \(X\), such that for \(C_1>C_*\) fixed and \(E=\exp(-C_1 f(U))\), a proportion at least \(\exp(-O(f(U)))\) of this actual anchored interval simultaneously has:

1. No soluble tame phase with \(p>P_0,\ r\le D,\ K\in\mathcal K\).
2. No ordinary square owner at a prime \(p\le Y\), or of true square period \(p\,\operatorname{ord}_p(a)\le Z\), where
\[
       Y=E S\log S\,t_0,\qquad
       Z=(E S\log S)^{5/3}t_0.                                  \tag{19}
\]

The statement is unconditional, using the already established [uniform Kummer prime-support sieve](uniform-kummer-prime-support-menus.md) in its effective unconditional form for the extra factors \(t_0\). Without that additional sieve input, the same argument proves \(Y=E S\log S\), \(Z=(E S\log S)^{5/3}\) using only prime counting and the rank-two marker bound in the present note. In terms of the core length the stronger endpoints in (19) are \(Y=S\log S(\log\log S)^{1-o(1)}\) and \(Z=(S\log S)^{5/3}(\log\log S)^{1-o(1)}\); here \(S=X^{1-o(1)}\), but \(Y=o(X)\) because of the actual large anchor. Thus the prime cutoff is superlinear in \(S\), not in the original exponent scale \(X\).

Under the named Dedekind ERH of §9.1, if the fixed menu includes its fixed \(K_0\), the actual reciprocal intensity of the entire avoided tame menu tends to infinity, in fact it is \(\gg f(U)\). ERH is needed only for this additional lower-intensity assertion, not for the stated avoidance endpoints.

**Tunable anchor and the void.** We have \(t_0\sim U/f(U)\), \(P_0=L^{o(1)}\), \(\log M=O(P_0)=o(L)\), \(\log S\sim L\), \(\log\log S\sim U\). The fixed \(K\)-menu has rough compressed ranks automatically once \(P_0>\max\mathcal K\), by the saturation argument of §9. Its reciprocal weights and full CRT void proof are exactly §§2–3 and 9 with
\[
 R=1+\log\log D/t_0=O(f(U)),\qquad R^2/P_0=o(1).
\]
The retained good list G has \(\beta_G\ge\exp(-C R)\), and including the trimmed records costs \(o(1)\) conditionally as in §2. The degree of the circuit and the error \(O(D^{-1})\) of §1 are valid unchanged: for any fixed \(\alpha<\alpha'<1/3\), \(\log D\le(\log S)^{\alpha'}\) eventually. Thus the actual full tame void proportion is \((1-o(1))\beta_G\).

All ordinary squares with \(p\le X^{1-\eta_0}\) can first be removed from that void at cost \(o(\beta_G)\), by the same §5 and §9 conditional argument. More explicitly its reciprocal weight is \(O(1/t_0)\), divisor inflation now \(O(R/P_0)=o(1)\), and there are \(O(X^{1-\eta_0})\) phase records. The errors in (5) summed over these records are \(O(D^{-1}/t_0)+X^{-\eta_0+o(1)}=o(\beta_G)\), since \(S=X^{1-o(1)}\), \(R=O(f(U))\), and \(f(U)=o(\log U)\). After this removal, the full tame void still has at least \(\exp(-C_* f(U))\) proportion for a fixed sufficiently large \(C_*\). The small-prime seed screen remains exact as in §9.

**Possible first-level support above the ordinary screening range.** Every actual exponent on the anchor has the same residue \(n_0\) modulo every auxiliary prime \(\ell\le P_0\). For \(V\ge S^{1/3}\), we have \(P_0\le(\log V)^{\eta_1}\) eventually for any fixed \(\eta_1>0\), since \(\log P_0\sim U/f(U)\) and \(\log V\gg L\). Use \(\eta_1\) smaller than the effective exponent in the cited unconditional Kummer support sieve, restricted to auxiliary primes up to \(P_0\). Its proof with this smaller range gives \(O_{a,c}(V/(\log V\,t_0))\) possible tame supporting primes on \(V<p\le2V\): throughout the selected auxiliary range the exponent projection has size one, so its Selberg denominator is \(\gg\log P_0\), using the same Euler-product truncation and the same uniform error bound as in that proof. This concerns all possible first-level prime divisors of the entire anchor, with no restriction to \(\mathcal K\) and no assumption on the actual wild lift. All actual square owners are in this supporting set.

By (19), \(Y/S=E\log S\,t_0\to\infty\), \(\log Y\sim\log S\), and \(Y>X^{1-\eta_0}\) for large X. Summing the dyadic support estimate above \(\sqrt Y\) and adding at most \(O(\sqrt Y)=o(E S)\) smaller primes, the number of distinct supported primes up to \(Y\) is
\[
                          O_{a,c}(Y/(\log Y\,t_0))=O(E S).
\]
The support sieve is applied only on dyads with lower endpoint at least a constant times \(\sqrt Y\ge S^{1/3}\). For the remaining primes \(p>Y\) whose true square period \(pd\le Z\), necessarily
\[
                    d\le Z/Y=(E S\log S)^{2/3}.
\]
Every actual tame contact implies \(-c\in\langle a\bmod p\rangle\). The elementary rank-two collision product of §9 therefore bounds the log mass of the distinct possible primes here by \(O_{a,c}((Z/Y)^{3/2})=O_{a,c}(E S\log S)\). Each prime exceeds \(Y\) and hence costs \(\gg\log S\), so there are \(O_{a,c}(E S)\) such primes. This also demonstrates explicitly the balance between the prime cutoff and the true-lifted-period cutoff.

**Direct actual square incidence count.** For every remaining ordinary prime \(p>X^{1-\eta_0}\) with a soluble square phase, that phase on \(u\) is one residue class of period \(pr\) (since \(p\nmid M\)); its actual number of hits in the length-S interval is at most \(1+S/(pr)\). The two preceding counts give total \(O(E S)\) for the rounding terms for all newly removed ordinary phases in (19). For the recurring part, use \(r\gg_{a,c,n_0}\log p\) from the marker \((-c)^r-a^{n_0r}\ne0\) as in §9. Summing even over all primes \(p>X^{1-\eta_0}\) gives
\[
        S\sum_{p>X^{1-\eta_0}}\frac1{pr}
                         \ll_{a,c,n_0,\eta_0} S/\log X .
\]
Thus the actual number of rows removed is \(O(E S+S/\log X)\); no conditional model or transfer error is charged to these high private phases. This is \(o(S\exp(-C_* f(U)))\) since \(C_1>C_*\) and \(f(U)=o(\log U)\). Subtract from the earlier actual tame void after small-prime square removal to obtain the assertion. For the baseline endpoints without the Kummer sieve, use the prime number theorem instead for the low prime count, retaining the same balance \(Z/Y=(E S\log S)^{2/3}\).

Finally, on this anchor \(\log M\gg P_0\) by the prime number theorem, while \(\log(Y/S)=O(U)\) and \(P_0\gg U\); hence \(Y=o(X)\). The expression of (19) in terms of \(\log\log S\) follows from \(E=U^{-o(1)}\) and \(t_0\sim U/f(U)=U^{1-o(1)}\).

**Intensity under ERH.** The proof of the generic seed of §9.1 with its fixed \(K_0\) works for this \(P_0\) as well. Indeed throughout the dyads \(B<r\le2B\) with \(t=\log B\ge t_0(\log t_0)^2\), its stated lower-sieve parameter \(t/t_0\to\infty\), its uniform split-prime error bounds and all three Hooley deletion ratios are unchanged as \(t_0\to\infty\). Retained actual primes furnish exact \(h=1,i=K_0\) and ord both equal to r. Sum their weights over the full dyads up to \(D\) to obtain
\[
   \gg \frac1{t_0}\int_{t_0(\log t_0)^2}^{\log D}\frac{dt}{t}
       \asymp U/t_0\asymp f(U)\longrightarrow\infty,
\]
since the logarithm of the lower endpoint is \(O(\log U)=o(U)\). This is compatible with the actual complete tame void and the enlarged ordinary square screens proved above. The high branch outside both endpoints (19), and native nonordinary square owners not in the selected tame menu, are not excluded.

## 13. A full weighted local lemma without trimming and superlinear ordinary-square horizons in the original exponent

The quadratic budget \(R^2/P_0=o(1)\) in §2 is not necessary. The all-divisor bound (2) itself yields suitable local-lemma weights on the **entire** menu, as follows. This improves the actual anchor size, not merely the notation for its core length.

### 13.1. Global tilted weights

Suppose more generally that the finite rough list has
\[
 m_g=\sum_{E:\,g\mid b_E}b_E^{-1}\le C W f(g)/g
\]
for every rough squarefree \(g\ge1\), with fixed \(C\ge1\), \(f(g)=\prod_{q\mid g}(1-1/q)^{-1}\), all \(b_E>P_0\) rough, and \(P_0\to\infty\). Assume only \(W/P_0\le c_0\) for a sufficiently small fixed \(c_0>0\) depending on C. This hypothesis is satisfied in particular when \(W/P_0=o(1)\). Define on every event
\[
 x_E=b_E^{-1}\exp\left(HW\sum_{q\mid b_E}q^{-1}\right),
 \qquad H=16C.
\]
Since the rough primes dividing \(b_E\) number at most \(\log b_E/\log P_0\),
\[
 x_E\le b_E^{-1+HW/(P_0\log P_0)}<1/2
\]
uniformly for sufficiently large \(P_0\). For each rough prime q put \(a_q=\exp(HW/q)-1\). For \(W/P_0\le c_0\) we have \(a_q=O_H(W/q)\) uniformly. Expanding the finite products of \(1+a_q\), then using the divisor bounds, gives for any rough prime q
\[
\begin{split}
 \sum_{E:q\mid b_E}x_E
 &=e^{HW/q}\sum_{\substack{g\ {\rm squarefree,\ rough}\\(g,q)=1}}
       \left(\prod_{r\mid g}a_r\right)m_{qg}\\
 &\le C W \frac{f(q)}q e^{HW/q}
        \prod_{\substack{r>P_0\\r\ne q}}
            \left(1+a_r f(r)/r\right)
 \le 4C W/q .
\end{split}
\]
The infinite product is an upper bound for the finite expansion. Its logarithm is \(O_H(W\sum_{r>P_0,\ r\ {\rm prime}}r^{-2})=O_H(W/(P_0\log P_0))=o(1)\) by the elementary upper prime count and partial summation. Choose \(c_0\) small enough that \(e^{Hc_0}\le3/2\), and use \(f(q)=1+o(1)\) uniformly; the displayed constant 4 is thus more than sufficient. The expansion with no distinguished q similarly gives \(\sum_E x_E\le 2 C W\).

Events are joined when their moduli share a prime coordinate. The sum of x-weights of all neighbors of E is at most \(4CW\sum_{q\mid b_E}q^{-1}\); overcounting a repeated neighbor only enlarges the bound. Hence
\[
 x_E\prod_{F\sim E}(1-x_F)
 \ge x_E\exp(-2\sum_{F\sim E}x_F)\ge b_E^{-1}.
\]
The asymmetric Lovász local lemma gives a full CRT avoid probability \(\beta\ge\prod_E(1-x_E)\ge\exp(-4CW)\). There is no discarded bad list and no appeal to phase randomness.

On avoiding this whole list, an additional residue event of modulus T has conditional probability at most
\[
 \frac1T \exp\left(8C W\sum_{\substack{q\mid T\\q>P_0}}q^{-1}\right)
\]
by the same conditional LLL inequality as §2. In particular for the ordinary phase list with weights (7), expanding that exponential and summing the ordinary divisor weights gives aggregate conditional probability
\[
 \ll \frac1{\log P_0}
      +\left[\prod_{q>P_0}
          \left(1+O_C(W/[q(q-1)])\right)-1\right]=o(1).
\]
The stronger prime-tail bound above shows the product error tends to zero even for fixed \(W/P_0\le c_0\). The additional LLL weights do not affect §1's circuit transfer, which concerns the original events, not their numerical weight assignment.

In particular this improves the anchor requirement of §6: in (9) one can take \(P_0=\lfloor L^{\theta+\epsilon}\rfloor\), with any sufficiently small \(\epsilon>0\) satisfying \(\theta+\epsilon<1\), instead of \(L^{2\theta+\epsilon}\). The uniform bound (10), \(W=JR=O(L^\theta)\), still holds and all b are rough, since \(h\le K\le J<P_0\). The entire parametric AC0 argument and ordinary removals there remain valid, using the just-proved full LLL (no trimming) and conditional product. The range \(\theta<1/2\) is still imposed by the stated parametric transfer, not by the weighted graph.

### 13.2. Growing indices and ordinary cutoffs beyond the original scale X

For the generic fixed data of §9 (and thus the original two signs separately or simultaneously when both have a squarefree seed at the same \(n_0\)), let \(L=\log X,\ U=\log L,\ D=\exp(L^\alpha)\) with fixed \(0<\alpha<1/3\). Let \(1\le J=J(X)=o(\log U)\) be an integer, constant or growing. In particular it may be as large as \(\lfloor\log U/\log\log U\rfloor\) for large X. Take a sufficiently large fixed \(A>0\), and set
\[
 P_0=\left\lceil A J U/\log U\right\rceil,\quad
 t_0=\log P_0,\quad M=\operatorname{lcm}(1,\ldots,P_0)^2,\quad
 S=X/M+O(1),\quad R=1+\log\log D/t_0,\quad W=JR .
\]
As in §6, every actual tame phase with \(K\le J\), \(p>P_0\) and \(b\le D\) has rough \(b>P_0\) once X is large, by saturation and exclusion of \(b=1\). The two-form sieve's uniform coefficient bound (10), with \(R\) as displayed here, applies without any assumption on assigned phases. Thus \(m_g\le C W f(g)/g\) with constant C independent of J. Indeed the \(\sum_{K\le J} f(K)=O(J)\) bound was uniform, and the dyadic root counts and sieve remainders in §6 did not rely on its particular P0. The number of events is \(O(JD)\). Here \(t_0\sim\log U,\ W\asymp_{\alpha} J U/\log U\), so \(W/P_0\ll_\alpha 1/A\). Choose A sufficiently large for §13.1.

All small-prime squares at \(p\le P_0\), including native nonordinary primes, are cleared exactly by the squarefree seed on \(n=n_0+Mu\). The weighted lemma supplies \(\beta\ge\exp(-O(W))\) for the **whole** tame list. Also \(\log M=O(P_0)=o(U)\), so \(S=X\exp(-O(P_0))\), up to rounding, and \(\log S\sim L\). Use the AC0 error (1) and the uniform joint error (5), as in §5, to pass this full void to the length-S actual core interval and simultaneously clear all ordinary squares \(p\le X^{1-\eta_0}\) for any fixed \(0<\eta_0<1\). Its ordinary conditional cost is \(o(1)\) by §13.1; the summed error is \(O(D^{-1}/t_0)+X^{-\eta_0+o(1)}=o(\beta)\), as \(W=o(U)\). The actual fraction remaining is at least \(\exp(-C_* W)\) for a fixed constant \(C_*\).

Take \(E=\exp(-C_1 W)\) for fixed sufficiently large \(C_1>C_*\). **The same actual rows, after removal of an \(o(1)\) fraction of the preceding void, clear all ordinary squares whenever**
\[
 p\le Y=E S\log S\,t_0,\qquad\text{or}\qquad
 p\operatorname{ord}_p(a)\le Z=(E S\log S)^{5/3}t_0 .
\]
This follows directly from the incidence count in §12 with this anchor and these parameters: the unrestricted first-level support sieve can use all auxiliary primes up to \(P_0=U^{1+o(1)}\), since this is \((\log V)^{o(1)}\) at all dyads \(V\ge S^{1/3}\); its candidate count through Y is \(O(ES)\). Above Y with true period \(pd\le Z\), the rank-two marker bound gives \(O((Z/Y)^{3/2}/\log Y)=O(ES)\). For each new ordinary phase \(p>X^{1-\eta_0}\) its actual integer-core count is at most \(1+S/(pb)\), and \(b\gg\log p\) by the compatible target marker. Thus the entire added incidence cost is \(O(ES+S/\log X)=o(S\exp(-C_*W))\). In particular no small-progression transfer error is being multiplied by the new high number of events. This proof is unconditional with the previously proved unconditional prime-support sieve. Dropping its extra saving gives the same conclusions with \(t_0\) omitted from Y and Z.

Crucially, these are now **superlinear even in the original exponent scale**, not only in the core length:
\[
  Y=X(\log X)^{1-o(1)},\qquad
  Z=X^{5/3}(\log X)^{5/3-o(1)},\qquad
  S\exp(-O(W))=X(\log X)^{-o(1)}.
\]
This follows from \(P_0+W=O(JU/\log U)=o(U)\). For fixed J the respective lower cutoffs can be written \(X\log X\exp(-O(U/\log U))\) and \((X\log X)^{5/3}\exp(-O(U/\log U))\), absorbing the positive factor \(t_0\) in lower bounds. More generally for any fixed \(\epsilon>0\), setting \(J=\lfloor c\log U\rfloor\) with a sufficiently small fixed \(c>0\) (depending on the fixed data and \(\epsilon\)) preserves, by the same proof, \(Y\ge X(\log X)^{1-\epsilon}\), \(Z\ge X^{5/3}(\log X)^{5/3-\epsilon}\). Indeed \(P_0\le O(Ac U)\), \(W\le O_\alpha(c U)\), and the constants in the LLL, anchor cost and subtraction are independent of c; choose c so their combined loss in logarithmic scale is less than \(\epsilon U\) and \(C_*W<U/2\). The same AC0 error comparisons then hold and \(S/\log X\) remains negligible. This latter option gives a menu growing on the full \(\log\log\log X\) scale with small fixed coefficient, while the \(J=o(\log U)\) option achieves exponents \(1-o(1),5/3-o(1)\).

Under the named Dedekind ERH, once J contains its fixed \(K_0\), the unchanged seed of §9.1 yields actual tame intensity \(\gg U/t_0\asymp U/\log U\to\infty\) in the full avoided menu, exactly as in §12. All ordinary cutoffs above and removal of small native primes remain unconditional, with this ERH assumption only for lower intensity. Nonordinary owners with \(p>P_0\) outside the tame menu, and ordinary square owners outside both new horizons, remain uncontrolled. These advances therefore do not establish a fixed-shift squarefree-infinitude theorem.

## 14. Many anchor residues: near-\(X\log X\) ordinary cutoffs for slowly growing entire tame menus

For the independent fixed shift with known seed of §9, one can improve the original-exponent endpoints by retaining many classes of anchors instead of a single seed class. This is an **ordinary-square** theorem; it does not clear every small native nonordinary square owner.

Fix \(0<\alpha<1/3\), \(0<\eta<1\). Use \(L=\log X,\ U=\log L\), a function \(f=f(U)\to\infty\) with \(f=o(\log U)\), and
\[
 P_0=\lfloor\exp(U/f)\rfloor,\quad M=\operatorname{lcm}(1,\ldots,P_0)^2,
 \quad D=\exp(L^\alpha).
\]
Let \(J=J(U)\ge1\) be an integer (possibly tending to infinity) with \(Jf=o(U)\), and set \(W=Jf\). For every prime supporting the original fixed shift keep \(d=\operatorname{ord}_p(a)\), \(h=(d,M)\), \(r=d/h\), \(K=(p-1)/r\). There exists a fixed \(C_*>0\) depending only on the fixed data such that, for \(C_1>C_*\) fixed and \(E=\exp(-C_1 W)\), at least
\[
                           X\exp(-O(W))
\]
actual integers \(n\in[X,2X]\) simultaneously avoid **all** tame contacts with \(p>P_0,\ r\le D,\ K\le J\), and have no ordinary square owner with
\[
                    p\le Y_*=E X\log X
       \quad\text{or}\quad
                    p\operatorname{ord}_p(a)\le Z_*=(E X\log X)^{5/3}.
                                                                    \tag{20}
\]
The statement is unconditional. These cutoffs are measured in the original interval \(X\), not merely the core length: \(Y_*=X(\log X)^{1-o(1)}\) and \(Z_*=X^{5/3}(\log X)^{5/3-o(1)}\). Under the stronger optional growth restriction \(Jf=o(\log U)\) they are respectively \(X\log X/(\log\log X)^{o(1)}\) and \((X\log X)^{5/3}/(\log\log X)^{o(1)}\), still with a growing entire \(K\)-menu if \(J\to\infty\) slowly.

Under the named Dedekind ERH of §9.1, if \(J\) includes its corresponding fixed seed index \(K_0\) (using \(a,-c\) as the two rational bases), the avoided tame menu has actual reciprocal intensity \(\gg f(U)\) on **every** anchor residue used here. This is a conditional lower-intensity assertion, not a hypothesis for the avoidance theorem.

**Many ordinary-clean anchor residues.** Choose a sufficiently large fixed cutoff \(P_1\), independent of \(X\), and put \(M_1=\operatorname{lcm}(1,\ldots,P_1)^2\). On the residues \(t\bmod M\) with \(t\equiv n_0\bmod M_1\), all prime squares for \(p\le P_1\) are cleared by the known squarefree seed and the order divisibility. For a fixed odd ordinary prime \(p>P_1\), put \(r_1=d/(d,M_1)\). If its square phase is soluble on the \(M_1\)-anchor it has one core class of period \(p r_1\); moreover
\[
 p\mid(-c)^{r_1}-a^{n_0r_1}\ne0,\qquad
                 r_1\gg_{a,c,n_0}\log p.
\]
For \(p\le P_0\) the original square period divides M, so among the residues \(t\equiv n_0\bmod M_1\) its unsafe fraction is exactly \(1/(p r_1)\) when soluble and zero otherwise. The total of these fractions for ordinary \(p>P_1\) is \(O_{a,c,n_0}(1/\log P_1)\), uniformly in \(P_0\). Choose \(P_1\) so this is \(<1/2\). Thus a fixed positive fraction \(\omega\ge1/(2M_1)\) of all residues modulo M clear **every ordinary** square prime \(p\le P_0\), and also all primes \(p\le P_1\). This uses the fixed-seed conditional tail, not an assumption of convergence for native Wieferich owners. No clearing of native nonordinary primes \(P_1<p\le P_0\) is asserted.

**Uniform good tame voids on the residue classes.** For each representative \(0\le t<M\) use the consecutive core interval \(n=t+Mu\in[X,2X]\) of length \(S_t=X/M+O(1)=X^{1-o(1)}\). Its target is \(-c/a^t\), but the CRT void bounds of §§2,6 depend only on the moduli and prime forms \(p=Kr+1\), not on the phase labels or target height. In the selected menu \(K\le J<P_0\) the compressed orders are automatically rough by the saturation argument (and \(r=1\) would force \(p=K+1\le J+1<P_0\)). Each pair \(K,r\) determines a prime and at most one soluble core class on this residue. The growing-menu sieve bound (10) therefore holds uniformly for all \(t\): with \(t_0=\log P_0\sim U/f\), \(R=1+\log\log D/t_0\ll f\), it is
\[
          m_g^{(t)}\ll W f_1(g)/g,\qquad f_1(g)=g/\varphi(g)
\]
for all squarefree rough g, including \(g=1\). This is exactly the prime-form bound and the elementary sum \(\sum_{K\le J}f_1(K)\ll J\) of §6. Since \(W^2/P_0=o(1)\) (indeed \(W=o(U)\) while \(P_0=\exp(U/f)+O(1)\)), the original trimmed LLL proof §§2,6 applies: for each t there is a retained good list \(G_t\) of CRT void probability
\[
                  \beta_t\ge\exp(-C W)
\]
and the full selected list has void probability \((1-o(1))\beta_t\) or greater. All constants and errors are uniform in t. The complete lists have at most \(O(JD)=D^{O(1)}\) records, and the ordinary and conditional AC0 transfers of §§1,4 apply uniformly to each core interval with error of the displayed shapes there, since \(\log S_t\sim L\), with \(\alpha<1/3\) strict.

**Average the conditional ordinary-square cost, not the phases.** For every ordinary prime \(p>P_0\) supporting \(a^n+c\), the original square owner has one residue \(w_p\bmod p d\). The phase is soluble on the \(t\)-anchor exactly when \(t\equiv w_p\bmod h\) with \(h=(d,M)\), because \(p\nmid M\); if soluble it has one residue on the core of period \(T=pr\). Exactly \(M/h\) of the M classes \(t\) admit it. The conditional LLL upper bound of §5 on the \(G_t\)-void for this phase is at most
\[
 \frac1{pr}\exp\!\left(C' W\sum_{\substack{q\mid pd\\q>P_0\\q\ {\rm prime}}}\frac1q\right).
\]
Indeed the good-list dependency weights are uniformly \(O(W/q)\), and for \(q>P_0\) divisibility in \(T=pr\) is equivalent to divisibility in \(pd\), as \(q\nmid M\). Define \(V_t\) to be the sum of these explicit upper bounds over **all** soluble ordinary phases \(p>P_0\) on this anchor (not merely the low ranges). Averaging nonnegative terms over the M residues gives the exact factor \(1/h\):
\[
 \frac1M\sum_{t\bmod M}V_t
 \le\sum_{\substack{p>P_0\\\text{ordinary supporting}}}
        \frac1{pd}\exp\!\left(C' W\sum_{\substack{q\mid pd\\q>P_0\\q\ {\rm prime}}}\frac1q\right).
                                                                    \tag{21}
\]
Thus the average has the **true uncompressed period**, even though some individual \(r\)'s may be small. For these true periods, \(d\gg_a\log p\), since \(p\mid a^d-1\). Hence the total uninflated mass is \(O(1/t_0)\), and for any nontrivial squarefree rough g the corresponding divisor weight \(\sum_{g\mid pd}1/(pd)\ll1/\varphi(g)\) by exactly the Brun–Titchmarsh and largest-prime split of (7), with true \(d\) in place of compressed \(r\). Expanding the exponential in (21) as a product over the rough prime divisors of \(pd\), the extra term is bounded by
\[
 \ll \prod_{q>P_0}\left(1+\frac{\exp(C'W/q)-1}{q-1}\right)-1
                       =O(W/P_0)=o(1)
\]
because \(W/P_0=o(1)\). Thus \(\frac1M\sum V_t\le\epsilon_X\to0\) for an explicit uniform upper bound \(\epsilon_X\). Discard at most \(\sqrt{\epsilon_X}M\) residues with \(V_t>\sqrt{\epsilon_X}\) by Markov. At least \(\omega M/2\) ordinary-clean residues remain for large X. The convergence of (21) justifies all sums; in particular these retained residues also have \(\sum_{p\text{ soluble}}1/T\le V_t=o(1)\).

For each retained residue t, remove all ordinary phases with \(P_0<p\le X^{1-\eta}\) from its \(G_t\)-void. Conditional CRT cost is at most \(V_t\beta_t=o(\beta_t)\). The joint transfer (5) summed over these at most \(O(X^{1-\eta})\) phase records has error
\[
                   O(D^{-1} V_t)+X^{-\eta+o(1)}=o(\beta_t),
\]
uniformly: the first term uses the preceding bound on \(\sum1/T\); the second uses \(S_t=X^{1-o(1)}\) and the strict AC0 exponent condition. Consequently the actual full selected tame void after this square removal has at least \(\exp(-C_* W)\) proportion on each retained core interval (increase \(C_*\) to absorb fixed factors). We did not divide by or approximate an individual actual rare phase probability in (21); it is an average of explicit CRT conditional upper bounds. The retained intervals are disjoint as integer exponent sets. Summing over their \(\ge\omega M/2\) residues gives at least a fixed multiple of \(X\exp(-C_* W)\) actual exponents, since all \(S_t=X/M+O(1)\) uniformly.

**Direct final large-prime subtraction at the original scale.** The true square phase of an ordinary \(p>X^{1-\eta}\) in the entire exponent interval has period \(p d\) and at most \(1+X/(p d)\) hits. The number of distinct primes \(p\le Y_*\) is \(O(Y_*/\log Y_*)=O(E X)\), without any assumption on their wild phase. If \(p>Y_*\) but \(pd\le Z_*\), then \(d\le Z_*/Y_*=(E X\log X)^{2/3}\); the usual rank-two collision product for the actual tame support of independent \(a,-c\) bounds the log prime mass by \(O(E X\log X)\), and each remaining prime costs \(\gg\log X\). Thus these are also \(O(E X)\) primes. For the recurring part even the sum over all ordinary primes \(p>X^{1-\eta}\) is \(O(X/\log X)\) using \(d\gg\log p\). The total number of rows lost is therefore at most \(O(E X+X/\log X)=o(X\exp(-C_* W))\), because \(C_1>C_*\) and \(W=o(U)\). Subtract on the original interval from the previously established actual union of void rows. This proves (20). Unlike a single anchor, this step uses all retained residues, so its endpoint involves \(X\) rather than \(X/M\).

For the intensity claim under ERH, repeat §9.1 with the fixed independent bases \(a,-c\), not with the potentially moving target \(-c/a^t\). The fixed field and index \(K_0\) there produce rough \(r\le D\) and \(p=K_0r+1\) with both orders exactly \(r\), and harmonic mass \(\gg U/t_0\asymp f(U)\). The order \(r\) is coprime to \(M\), so \(h=1\) and \(\langle a^M\rangle=\langle a\rangle\) modulo every such prime. Therefore \(-c/a^t\in\langle a^M\rangle\) for **every** residue t: each of these fixed primes supplies an actual tame-phase record on every core interval. If \(J\ge K_0\), the records are all in the chosen entire menu. The lower-sieve and order-deficiency deletion estimates of §9.1 apply to this \(t_0\) exactly as in §12. This proves the genuinely unbounded intensity of the menus on all retained residue classes.

The many-residue theorem clears ordinary owners to (20) and preserves the original fixed-shift arithmetic, but gives no bound on high private wild phases outside (20) and does not clear all native nonordinary squares. If one separately assumes convergence of the native-square-owner reciprocal target-order sum \(\sum 1/\operatorname{ord}_{p^2}(-c/a^{n_0})\), the initial positive-fraction argument also clears every native square \(p\le P_0\): on the fixed \(M_1\)-anchor the compatible core period is a multiple of that target order, so its square-phase fraction is bounded by the reciprocal target order and the tail can be made \(<1/2\) together with the ordinary tail. This extra convergence is not asserted and does not control high native owners.


## 15. Polynomial index menus with small anchor cost and superlinear original-scale ordinary horizons

The high polynomial index theorem of §10 can also be combined with the stronger original-scale ordinary endpoints of §13.2 when the anchor gcd is not too large. The key is a tilted local lemma that handles the uniform dyadic error in (13), rather than requiring its discarded-neighborhood mass to tend to zero at the larger anchor of §10.

Fix the independent shift and squarefree seed of §9, or the original two signs with the common seed \(n_0=1\). Write \(L=\log X,\ U=\log L,\ D=\exp(L^\alpha)\) with \(0<\alpha<1/3\). Let \(J\ge1,\ H_0\ge1\) be integer functions (possibly fixed) with
\[
 B_0=J+1+\log(2H_0)=o(\log U).
\]
Choose a sufficiently large fixed A, set
\[
 P_0=\left\lceil A B_0 U/\log U\right\rceil,\quad
 t_0=\log P_0,\quad W=B_0(1+U/t_0),\quad
 M=\operatorname{lcm}(1,\ldots,P_0)^2,\quad n=n_0+Mu,
\]
and take the actual length \(S=X/M+O(1)\) core interval. Thus \(W\asymp B_0 U/\log U=o(U)\), \(W/P_0\ll 1/A\), \(P_0=o(U)\), \(t_0\sim\log U\). We may take \(H_0=U^{o(1)}\); for example \(H_0=\exp(\sqrt{\log U})\) and \(J=\lfloor\sqrt{\log U}\rfloor\) qualify.

Under the named Dedekind ERH, all actual tame contacts through \(b\le D\) in the following union can be avoided simultaneously on an actual fraction \(\exp(-O(W))\) of these rows:

* The entire menu \(K\le J\), with no h restriction.
* All \(K\le b^\tau\) with \(h\le H_0\), for any fixed \(0<\tau<1/3\).
* Any fixed finite collection of sparse K-menus as in §11.1, also restricted to \(h\le H_0\).

Here \(K=ih,\ b=d/h,\ h=(d,M)\) as before, and no exact target-order condition is imposed. On these same rows all small native square owners \(p\le P_0\) and all ordinary square owners up to the original-scale superlinear horizons
\[
     p\le Y=E S\log S\, t_0=X(\log X)^{1-o(1)}
 \quad\hbox{or}\quad
     pd\le Z=(E S\log S)^{5/3}t_0
                =X^{5/3}(\log X)^{5/3-o(1)}                       \tag{15a}
\]
can be removed, where \(E=\exp(-C_1W)\) for a sufficiently large fixed constant \(C_1\). In particular the number of remaining original rows is at least \(X(\log X)^{-o(1)}\). The arithmetic input ERH is needed here for the polynomial and sparse menus, not for the small or ordinary square screens. The special seed of §3, or the general seed Kummer class of §9.1 if present in these menus, gives unbounded actual tame intensity under ERH. This is not an unrestricted high-prime squarefree result.

### 15.1. Arithmetic dyadic weights

All the listed compatible compressed ranks b are \(P_0\)-rough and exceed \(P_0\). Indeed \(h\le K\le J<P_0\) in the first menu and \(h\le H_0<P_0\) in the others; a small prime divisor of b would force \(h>P_0\) by saturation as in §6, and \(b=1\) is impossible for large \(P_0\) since the fixed seed is nonzero. Ignore the fixed prime divisors of the base or shift. Denote the first (dense J) list by \(\mathcal A_1\), and the union of the polynomial and sparse lists by \(\mathcal A_2\), using any assignment of overlapping records to one list to avoid duplication.

For \(\mathcal A_1\), the full divisor bound (10), uniform in J, gives \(m_g^1\ll W f(g)/g\) for rough squarefree \(g\ge1\). For \(\mathcal A_2\), we retain the improvement in the dyadic main term from the smaller h menu. Put \(F=1+\log(2H_0)\le B_0\). We have
\[
 \sum_{h\le H_0} f(h)/\varphi(h)
       =\sum_{h\le H_0} f(h)^2/h\ll F
\]
uniformly. To see this, expand \(f(h)^2=\prod_{q\mid h}(1-1/q)^{-2}\) as a sum over its squarefree divisors with multiplicative local coefficients \(O(1/q)\). Thus \(\sum_{h\le Y} f(h)^2\ll Y\prod_q(1+O(1/q^2))\ll Y\), and partial summation proves the bound.

Consequently, the proof of (13), including its split-field and sieve estimates, now gives uniformly for squarefree rough \(g\le2B\) the weighted dyadic bound
\[
 m_g^2(B)\ll \frac{F f(g)^2}{t\,t_0 g}+B^{-\kappa_0},
       \qquad t=\log B,\quad B<b\le2B,                             \tag{15b}
\]
where \(\kappa_0>0\) is fixed, depending only on the exponents and the fixed finite collection of menus. In fact the h sum no longer costs \(O(t_0)\), but \(O(F)\), and every i sum and the factors for \(g\mid b\) are unchanged. The number of K and factorization pairs used for the error is no greater than in §10 or §11.1, and \(\sigma\) and the exponent slack there can be chosen fixed. Thus all constants are independent of the functions \(J,H_0\) and of the sufficiently large A. In particular \(m_1^2\ll F(1+U/t_0)\ll W\), by summing dyads from \(P_0/2\) to D. The number of records of the whole union is \(D^{O(1)}\).

### 15.2. Tilted weights absorbing the dyadic error

Use any fixed \(0<\kappa<\min(\kappa_0,1)\), and reduce \(\kappa_0\) if necessary so that \(\Delta=\kappa_0/2<1\). On each rough prime \(q>P_0\) put
\[
             z_q=Wq^{-1+\gamma}+q^{-\Delta},
                        \qquad\gamma=1/t_0 .
\]
The weights on every event E of modulus b are
\[
       x_E=b^{-1}\exp\left(H\sum_{q\mid b}z_q\right),
\]
where H is a sufficiently large fixed constant to be specified independently of X and the anchor multiplier A. We prove
\[
                 \sum_{E:q\mid b_E}x_E\ll z_q,\qquad
                 \sum_E x_E\ll W,                               \tag{15c}
\]
with constants that can be chosen independently of H and A once A is sufficiently large relative to H and the arithmetic constants. This allows the required local-lemma choice of H.

For the estimates write \(z_{\max}=\sup_{q>P_0}z_q\), so \(z_{\max}\le eW/P_0+P_0^{-\Delta}\) for large X (the powers of q are decreasing). For every fixed H, choose A so large that uniformly for large X,
\[
       H z_{\max}\le 1/2,\qquad
       2Hz_{\max}/\kappa\le 1,\qquad
       2H\big(e^2W/P_0+e P_0^{-\Delta}\big)\le \kappa/8.           \tag{15d}
\]
Since \(W/P_0\) is bounded by a constant multiple of \(1/A\) and the powers tend to zero, these choices are possible. Put \(a_q=\exp(Hz_q)-1\le2H z_q\). The Euler product weighted by \(f(q)^2/q\) has logarithm
\[
 \ll_H \sum_{q>P_0} (Wq^{-1+\gamma}+q^{-\Delta}) f(q)^2/q
 \ll_H W P_0^{-1+\gamma}/\log P_0
               +P_0^{-\Delta}/\log P_0=o(1).
\]
The last step uses the elementary prime upper bound and partial summation (uniformly for \(\gamma\le1/2\)), and \(P_0^\gamma=e\). It follows that this product is at most 2 eventually, independently of the fixed H. On \(\mathcal A_1\), expand the product \(\prod_{q\mid b}(1+a_q)\) and use its full-divisor bound, exactly as in §13.1. With q distinguished, this gives \(\sum_{E\in\mathcal A_1:q\mid b_E}x_E\ll W/q\le z_q\), and without q gives \(\sum_{E\in\mathcal A_1}x_E\ll W\). Constants are uniform, since the factor \(e^{Hz_q}\le2\) and the Euler product are bounded by absolute constants by (15d).

For \(\mathcal A_2\), distinguish a prime q. For squarefree rough g coprime to q, split contributions of its dyads according to whether \(qg\le B^\kappa\). In this small-divisor regime, summing (15b) only for \(B\ge(qg)^{1/\kappa}\) gives
\[
 m_{qg}^{2,{\rm sm}}\ll W f(qg)^2/(qg).
\]
Indeed the main terms sum to \(O(F(1+U/t_0))\) times the displayed divisor weight, and the error sum \(O((qg)^{-\kappa_0/\kappa})\) is absorbed as \(\kappa_0/\kappa>1\). Consequently the small-divisor contribution to the q-tilted mass is at most
\[
 e^{Hz_q}\sum_{\substack{g\ {\rm rough,\ squarefree}\\(g,q)=1}}
                 \Big(\prod_{r\mid g}a_r\Big)m_{qg}^{2,{\rm sm}}
                   \ll W/q ,
\]
using the product bound just proved.

For the remaining contribution with \(qg>B^\kappa\), first take the dyads with \(q>B^{\kappa/2}\). Here \(q\le b\le2B\) and \(B<q^{2/\kappa}\), and the whole tilt of a single record satisfies
\[
 e^{H\sum_{r\mid b}z_r}\le(2B)^{H z_{\max}/t_0}
                            \le 2 q^\gamma
\]
by the second of (15d). We may bound all q-records in these dyads, not only the large-divisor expansion terms. Summing (15b) at g=q over \(q/2\le B<q^{2/\kappa}\) gives \(O(F/(t_0 q)+q^{-\kappa_0})\), since \(\sum_{t=\log B}1/t=O_\kappa(1)\) on this range and the errors form a geometric series. Multiplying by \(2q^\gamma\), this is \(O(z_q)\): \(F/t_0\le W\), and \(\gamma\le\kappa_0/2\) eventually.

For the remaining dyads \(q\le B^{\kappa/2}\), a divisor with \(qg>B^\kappa\) must have \(g>B^{\kappa/2}\). Use the Rankin exponent \(\varsigma=1/t_0\), which **decreases with the anchor**. Since the functions \(r^{-1+\gamma+\varsigma}\) and \(r^{-\Delta+\varsigma}\) are decreasing for large X,
\[
 \sup_{r>P_0} a_r r^\varsigma
 \le2H\big(e^2W/P_0+eP_0^{-\Delta}\big)\le\kappa/8
\]
by the third of (15d). Each b in the dyad then satisfies
\[
 \sum_{\substack{g\mid b,\ g>B^{\kappa/2}\\
                              g\ {\rm squarefree}}}
           \prod_{r\mid g}a_r
    \le B^{-\kappa/(2t_0)}
                         \prod_{r\mid b}(1+a_r r^\varsigma)
    \le B^{-\kappa/(4t_0)} .
\]
For the last inequality take logarithms, use \(\omega(b)\le\log(2B)/t_0\), and bound \(\log(2B)\le2\log B\) for large B. This bound is uniform even in the initial dyads \(B\ge P_0/2\). Thus the remainder of the q-tilted mass is bounded by
\[
            \ll \sum_{B\ge q^{2/\kappa}}
                        B^{-\kappa/(4t_0)}
                 \left(\frac{F}{t\,t_0 q}+B^{-\kappa_0}\right)
            \ll F/(t_0 q)+q^{-2\kappa_0/\kappa}\ll z_q.
\]
The possible additional factor \(e^{Hz_q}\le2\) from distinguishing q is absorbed. The main sum here is uniformly bounded after factoring \(F/(t_0q)\), by comparison with \(\int_v^\infty e^{-\kappa t/(4t_0)}dt/t\), where \(v\gg_\kappa\log q\gg t_0\); the error sum is geometric. This completes the first of (15c). Its constants depend only on the arithmetic constants of (15b), \(\kappa,\kappa_0\), and the finite menu assumptions, not on H or A satisfying (15d).

For the total x-weight of \(\mathcal A_2\), use the same expansion without a distinguished q. The terms \(g\le B^\kappa\) sum by \(m_g^{2,{\rm sm}}\ll W f(g)^2/g\) and the product bound, giving \(O(W)\) (including \(g=1\)). The terms \(g>B^\kappa\) are bounded per record by the just-proved Rankin estimate (using its weaker threshold \(B^{\kappa/2}\)), hence by 1, and so cost at most the original total intensity \(O(W)\). This proves the second of (15c).

### 15.3. Full actual void and simultaneous ordinary squares

Let C be a fixed constant for the first of (15c), which was independent of H and A after imposing (15d). Choose H at least \(2C\); then choose A sufficiently large to ensure (15d). Since b is rough and \(P_0\to\infty\), the weights satisfy \(x_E\le b^{-1+Hz_{\max}/t_0}<1/2\) uniformly. The neighbor x-weight of E is at most \(C\sum_{q\mid b_E}z_q\) by (15c), so
\[
            x_E\prod_{F\sim E}(1-x_F)
              \ge b_E^{-1}\exp((H-2C)\sum_{q\mid b_E}z_q)
              \ge b_E^{-1}.
\]
The LLL applies to the **entire** combined list without trimming and gives \(\beta\ge\exp(-O(W))\) using the second of (15c). Its conditional bound for any additional ordinary phase of period T is \(T^{-1}\exp(2C\sum_{q\mid T,q>P_0}z_q)\). Expanding this product and using the unrestricted divisor estimates (7) shows its total conditional cost at all ordinary phases is
\[
                      O(1/t_0)+
                   O(WP_0^{-1+\gamma}/\log P_0+P_0^{-\Delta}/\log P_0)
                       =o(1).
\]
The same AC0 transfer as §§1 and 4 applies to the whole union of \(D^{O(1)}\) events, and the conditional ordinary errors through \(p\le X^{1-\eta_0}\) for fixed \(0<\eta_0<1\) remain \(O(D^{-1}/t_0)+X^{-\eta_0+o(1)}=o(\beta)\). The small-prime square seed screen is exact.

Finally \(\log M=O(P_0)=o(U)\), \(W=o(U)\), and the anchor is of precisely the small-parameter type needed in §13.2. The unconditional Kummer support sieve on this anchor gives \(O(Y/(\log Y\,t_0))=O(ES)\) possible supporting primes through Y in (15a), since \(P_0=U^{1+o(1)}\) is much smaller than its effective allowed range at prime scale \(S^{1/3}\). Above Y, the rank-two marker count with \(d\le Z/Y\) gives \(O((Z/Y)^{3/2}/\log Y)=O(ES)\) other possible ordinary owners with period at most Z. The recurring incidence loss from \(p>X^{1-\eta_0}\) is again \(O(S/\log X)\), since every actual compressed phase modulus is \(\gg\log p\) by the compatible target marker. Subtracting \(O(ES+S/\log X)=o(S\exp(-C_*W))\), with \(C_1>C_*\) sufficiently large and \(C_*\) fixed from the void bound, proves (15a). Their asymptotics in the original exponent follow from \(P_0+W=o(U)\).

This enlarges the original-scale simultaneous ordinary horizons to cover a polynomial-growing index family in the tame screen whenever h is subpower in U, not just a small logarithmic compressed menu. The high compressed gcd branch outside this h range and unrestricted large rough residual indices and native/ordinary high singleton owners remain uncontrolled here.

For any fixed \(\epsilon>0\), the same proof also allows \(B_0\le c\log U\) with sufficiently small fixed \(c>0\) (depending on the fixed data, menu exponents and \(\epsilon\)). Then \(H_0\le U^c<P_0\) eventually upon choosing \(c<1\), and \(P_0,W=O(cU)\) with constants independent of c. Conditions (15d) and the uniform tilted estimates are unchanged since \(W/P_0\) has the same bound and \(t_0\sim\log U\). The only additional endpoint requirements are \(S/\log X=o(S\exp(-C_*W))\) and small logarithmic loss from \(P_0+W\). Choose c sufficiently small that \(C_*W<U/2\) eventually and the combined losses in \(\log Y\) and \(\log Z\) are at most \(\epsilon U\). This yields \(Y\ge X(\log X)^{1-\epsilon}\), \(Z\ge X^{5/3}(\log X)^{5/3-\epsilon}\) for all large X, still with the same selected tame menus and ordinary screens, so in particular a sufficiently small fixed power \(H_0=U^{c'}\) is permitted.

## 16. Growing all-prime seed screen in the many-anchor theorem

The many-anchor theorem of §14 also permits a growing cutoff of **all** small square primes, including native nonordinary primes, without assuming native reciprocal convergence. Keep its parameters \(U,f,P_0,M,W=Jf\) and fixed squarefree seed \(a^{n_0}+c\). Choose any \(P_1=P_1(X)\to\infty\) with \(P_1\le P_0\) and \(W+P_1=o(U)\), and let \(M_1=\operatorname{lcm}(1,\ldots,P_1)^2\). Then its conclusion holds with the additional requirement that no prime \(p\le P_1\) divides the shifted value at square depth, and with endpoints
\[
 Y=X\log X\,E,\qquad Z=(X\log X\,E)^{5/3},
 \qquad E=\exp(-C_1(W+P_1)),
\]
for a sufficiently large fixed \(C_1\). These are \(X(\log X)^{1-o(1)}\) and \(X^{5/3}(\log X)^{5/3-o(1)}\), while the number of surviving actual exponents is at least \(X\exp(-O(W+P_1))\). If \(W+P_1=o(\log U)\), the closer endpoints \(X\log X/(\log\log X)^{o(1)}\) and \((X\log X)^{5/3}/(\log\log X)^{o(1)}\) remain valid. The complete growing tame menu and its optional generic ERH intensity lower bound are unchanged. All avoidance conclusions here are unconditional.

Since \(M_1\mid M\), among the residues \(t\bmod M\) with \(t\equiv n_0\bmod M_1\), **all** squares for primes \(p\le P_1\) are cleared exactly by the seed. For an odd ordinary supporting prime \(p>P_1\), put \(h_1=(d,M_1)\), \(r_1=d/h_1\), where \(d=\operatorname{ord}_p(a)\). The square phase is soluble on this \(M_1\)-seed anchor precisely when \(w_p\equiv n_0\bmod h_1\), where \(w_p\) is its original unique square residue mod \(pd\), since \(p\nmid M_1\). Whenever soluble, its core period is \(p r_1\) and
\[
            p\mid(-c)^{r_1}-a^{n_0r_1}\ne0,\qquad
            r_1\gg_{a,c,n_0}\log p.
\]
The constant is independent of the growing \(P_1\). For \(p\le P_0\) the original square period divides \(M\); hence its unsafe fraction among these seed residues equals \(1/(p r_1)\) when soluble and zero otherwise. The sum of the fractions for ordinary \(p>P_1\) is \(O(1/\log P_1)=o(1)\). Thus a \(1-o(1)\) fraction **within the \(M_1\)-seed class** clears all \(p\le P_1\) and every ordinary \(p\le P_0\).

The key gain is to average the explicit upper weights \(V_t\) of §14 **only within this seed class**, instead of over all \(t\bmod M\). Recall \(h=(d,M)\), \(r=d/h\); we have \((h,M_1)=h_1\). The \(t\)-core square phase is soluble exactly when \(t\equiv w_p\bmod h\). Thus among \(t\equiv n_0\bmod M_1\), its compatibility fraction is zero if the \(M_1\)-seed phase is insoluble and otherwise is exactly \(h_1/h\) by CRT. Averaging its weight \(1/(pr)\) over these seed residues therefore gives exactly \(1/(p r_1)\) for soluble seed phases. Moreover for any prime \(q>P_0\), \(q\mid pd\) iff \(q\mid p r_1\), since all prime factors of \(M_1\) are at most \(P_0\). Consequently the conditional upper weights satisfy
\[
 \frac{M_1}{M}\sum_{\substack{t\bmod M\\t\equiv n_0\bmod M_1}}V_t
 \le
 \sum_{\substack{p>P_0\ {\rm ordinary}\\
                 \text{soluble on the }M_1\text{ seed}}}
 \frac1{p r_1}\exp\!\left(C'W\sum_{\substack{q\mid p r_1\\q>P_0\\q\ {\rm prime}}}
                                                 \frac1q\right).
\]
For these periods the total uninflated reciprocal mass is \(O(1/t_0)\), \(t_0=\log P_0\), using \(r_1\gg\log p\) uniformly. Each nontrivial rough squarefree divisor g has weighted mass \(\sum_{g\mid pr_1}1/(pr_1)\ll1/\varphi(g)\): if \(p\nmid g\) then \(g\mid r_1\mid p-1\) and Brun–Titchmarsh gives the same bound as (7), while if \(p\mid g\) it is the largest prime factor and costs \(O(1/g)\). Expanding the inflation over rough squarefree divisors as in (21) costs \(O(W/P_0)=o(1)\). Hence the displayed average is \(O(1/t_0+W/P_0)=o(1)\), **without a factor \(M_1\)**.

By Markov, discarding only an \(o(1)\) fraction *within the seed class* leaves \(V_t=o(1)\) uniformly on the retained classes. Intersect with the preceding ordinary-clean classes; at least \(\gg M/M_1\) residues remain. For each, the same uniform tame void and conditional AC0 transfers of §14 remove ordinary \(p\le X^{1-\eta}\) at negligible cost relative to the selected tame void. Summing their actual core-row counts gives at least \(X\exp(-O(W))/M_1=X\exp(-O(W+P_1))\) actual rows. Here \(\log M_1=O(P_1)\), and \(M_1\le M=X^{o(1)}\), so the length and uniform transfer error estimates on each individual core interval are unchanged.

For the direct final high ordinary-prime subtraction on the original exponent interval, the rounding counts in the enlarged ranges are \(O(E X)\) by prime counting and the rank-two marker bound using \(Z/Y=(E X\log X)^{2/3}\). Recurring cost is \(O(X/\log X)\), as in §14. Both are negligible relative to the preceding actual void mass, choosing \(C_1\) sufficiently large and using \(W+P_1=o(U)\). The fixed Kummer seed giving the optional unbounded tame intensity under ERH supplies phases on every retained anchor and needs no change. This establishes the growing all-prime seed screen, with no asserted clearing of native nonordinary primes beyond \(P_1\). Higher ordinary private phases outside the stated endpoints remain unresolved.

## 16.1. Polynomial and sparse bounded-\(h\) menus on the many-anchor rows

Under the named Dedekind ERH, the preceding many-anchor theorem with its growing all-prime seed screen extends to the entire polynomial bounded-\(h\) and sparse bounded-\(h\) menu union of §15, while retaining the original-exponent endpoints of §16. This requires a uniform check of the arithmetic estimates when the residue \(t\bmod M\) changes, but not a new equidistribution hypothesis on its actual phases.

Keep \(L,U,f,P_0,t_0,M,D,P_1,M_1\) as in §§14 and 16, with \(f\to\infty\), \(f=o(\log U)\), and suppose \(J,H_0\ge1\) are integer functions with
\[
   F=1+\log(2H_0),\qquad W=(J+F)(1+U/t_0),\qquad W+P_1=o(U),
   \qquad P_1\le P_0,\ P_1\to\infty.
\]
For each residue \(t\bmod M\), include all actual compatible tame records of modulus \(r=d/h\le D\) in the union
\[
  K\le J;\qquad h\le H_0,\ K\le r^\tau\quad(0<\tau<1/3\ \text{fixed});\qquad
  h\le H_0,\ K\text{ in any prescribed finite collection of §11.1 sparse menus}.
\]
Here \(h=(d,M)\), \(i=(p-1)/d\), \(K=ih\). The sparse menu hypotheses, including the strict cardinality exponents, are exactly those in §11.1. Then at least \(X\exp(-O(W+P_1))\) actual exponents in \([X,2X]\) avoid this entire tame union and every square prime \(p\le P_1\), and have no ordinary square owner with
\[
  p\le X\log X\,E\quad\text{or}\quad
  p\operatorname{ord}_p(a)\le(X\log X\,E)^{5/3},
  \qquad E=\exp(-C_1(W+P_1))
\]
for a sufficiently large fixed \(C_1\). In particular these are the original \(X(\log X)^{1-o(1)}\) and \(X^{5/3}(\log X)^{5/3-o(1)}\) endpoints; if \(W+P_1=o(\log U)\), the losses relative to \(X\log X\) and its \(5/3\) power are only \((\log\log X)^{o(1)}\). The growing dense menu \(K\le J\) and the ordinary-square part use no ERH; the extra polynomial/sparse menus use precisely the splitting-field ERH of §15. There is no native nonordinary square exclusion beyond \(P_1\) except through the selected tame menus.

First, \(J,H_0<P_0\) eventually: \(Jf=o(U)\), \(Ff=o(U)\), \(t_0\sim U/f\), hence \(\log H_0=o(t_0)\). As in §15.1 every listed modulus \(r\) is \(P_0\)-rough and exceeds \(P_0\). A small prime divisor of \(r\) forces \(h>P_0\) by the saturation argument; this is impossible when \(h\le K\le J\) or \(h\le H_0\). The case \(r=1\) cannot occur at \(p>P_0\) in these menus, since then \(p=K+1\) with \(K\le J\) or \(K\) bounded in the polynomial/sparse menu at rank 1. In particular this does not require a bound on the height of the moving representative \(t\).

For a soluble phase in the \(t\)-core \(n=t+Mu\), replace \(v\) in the §15.1 splitting estimates by \(v_t=-c/a^t\). The field is
\[
         F_t=\mathbb Q(\zeta_K,a^{1/i},v_t^{1/K}).
\]
The same proof of (16) gives \([F_t:\mathbb Q]\gg_{a,c} iK\varphi(K)\), **uniformly in \(t\)**, because the chosen rational-valuation minor of \(a,v_t\) is exactly the fixed nonzero minor of \(a,-c\): subtracting \(t\) times the valuation vector of \(a\) from the second column does not change its determinant. All ramification support is confined to primes dividing \(acK\). With the auxiliary cyclotomic factors of §7.1 (from \(g\mid r\) and the sieve terms), the fields are subfields of the fixed-base superfield
\[
          \mathbb Q(\zeta_{2Kgj},a^{1/K},|c|^{1/K}),
\]
since \(v_t^{1/K}\) is a root of unity times \(|c|^{1/K}a^{-t/K}\). Its logarithmic root discriminant is the uniform \(O_{a,c}(\log(2Kgj))\) of §9; in particular the factor \(a^{-t/K}\) causes no extra discriminant or height cost. The disjoint cyclotomic-factor argument of §7.1 depends only on the same fixed ramification support, and the omission factors of the rough sieve are unchanged. Thus every arithmetic estimate of §15.1 applies for all \(t\) with the **same** constants. For the \(K\le J\) list we obtain \(m_g^1\ll W f_1(g)/g\) for rough squarefree \(g\ge1\), where \(f_1(g)=g/\varphi(g)\); for the extra bounded-\(h\) lists the dyadic estimate (15b) holds with the present \(F,t_0\) and some fixed \(\kappa_0>0\). In particular its main term costs only \(O(F)\) in the \(h\)-sum as before, and the fixed strict exponents in the polynomial/sparse menus make the uniform error power-saving regardless of \(t\). The total intensity is \(O(W)\), and the total number of records for each t is \(D^{O(1)}\).

Now use exactly the tilted weights and bounds (15c)–(15d) of §15.2 with
\[
 z_q=W q^{-1+1/t_0}+q^{-\Delta},\qquad
 x_E=r_E^{-1}\exp(H\sum_{q\mid r_E}z_q),\qquad \Delta=\kappa_0/2.
\]
The proof there needs \(t_0\to\infty\), \(P_0^{1/t_0}=e\), the stated dyadic estimates, and (15d). These conditions hold here with the constants fixed uniformly: \(W=o(U)\) and \(P_0=\exp(U/f)+O(1)\gg U^2\) give \(W/P_0=o(1)\), so (15d) holds eventually for the fixed choice of \(H\). The same per-record Rankin exponent \(1/t_0\) and the dyadic splitting in §15.2 give \(\sum_{E:q\mid r_E}x_E\ll z_q,\ \sum_E x_E\ll W\) on every t. Thus the full selected list obeys the LLL without trimming, giving uniform \(\beta_t\ge e^{-O(W)}\) and the conditional cost of an extra phase of core period \(T\) is at most \(T^{-1}\exp(C\sum_{q\mid T,q>P_0}z_q)\).

Retain the \(M_1\)-seed residues in §16, which clear all squares through \(P_1\), and a \(1-o(1)\) fraction of which clear the ordinary squares through \(P_0\). Apply the restricted-residue averaging of §16 to the new explicit conditional cost, with the very same exact compatibility fraction \(h_1/h\) and true period \(p r_1\). For soluble seed phases \(r_1\gg_{a,c,n_0}\log p\), and the rough divisor estimates with true periods \(p r_1\) remain valid. The average cost is at most
\[
 O(1/t_0)+O\left(\prod_{q>P_0}\left(1+\frac{\exp(C z_q)-1}{q-1}\right)-1\right)
 \ll \frac1{t_0}+
        \frac{W P_0^{-1+1/t_0}}{\log P_0}
        +\frac{P_0^{-\Delta}}{\log P_0}=o(1).
\]
Here \(z_{\max}=o(1)\), and the prime sums are precisely those in §15.2. Thus Markov discards only an \(o(1)\) fraction within the seed class even for this larger menu; no factor \(M_1\) appears. The same conditional AC0 transfer, summed over the ordinary low-prime phase records, and the same direct original-exponent subtraction at high ordinary primes as in §16 prove the asserted \(X\exp(-O(W+P_1))\) row count and endpoints, since \(W+P_1=o(U)\).

Finally the generic fixed seed \(K_0\) of §9.1 using \(a,-c\) again supplies actual tame phases on every retained \(t\)-core with exact \(h=1\) and common order \(r\): these phases lie in the polynomial \(K\le r^\tau\) menu for sufficiently large \(r\), since \(H_0\ge1\). Its ERH harmonic intensity lower bound \(\gg f(U)\) therefore holds uniformly on all the cores used here, even if \(J<K_0\). The unrestricted high compressed-\(h\) or residual-index branches, native squares beyond \(P_1\), and ordinary squares beyond the stated endpoints remain unresolved.

## 17. High compressed ranks with a lower tail of small-prime factors: superlinear tame horizons

We give a different extra family which extends the **tame** rank horizon itself beyond the original exponent scale. It concerns a lower tail in the number of small prime factors of the actual compressed rank, not every high rank. It includes sparse polynomial residual-index shapes under the named Dedekind ERH, and a growing dense small-index family unconditionally. The following useful degree argument simplifies the divisor-dependent splitting bound and also covers repeated prime factors.

### 17.1. Uniform abelian intersection and divisor-enlarged splitting degree

Keep a fixed multiplicatively independent rational pair \(a,v=-c/a^{n_0}\) as in §9. Let \(K=ih\) and
\[
          F=\mathbb Q(\zeta_K,a^{1/i},v^{1/K}),\qquad
          C=\mathbb Q(\zeta_K),\qquad H=\operatorname{Gal}(F/C).
\]
The same statements hold for a moving \(v=-c/a^t\) with constants fixed by \(a,c\), as in §16.1. The field F is normal over \(\mathbb Q\), and H embeds in the product of two cyclic root-of-unity groups \(\mu_i\times\mu_K\) by its action on the two radical generators. Consequently \(H/H^2\) has order at most four. Complex conjugation inverts H: it sends each radical to itself times a root of unity in C (also when v is negative, using an appropriate complex radical), and sends each such root of unity to its inverse. If \(\sigma\in H\), comparison on both radical generators gives \(\overline{\phantom x}\sigma\overline{\phantom x}^{-1}=\sigma^{-1}\). Thus \(H^2\) is contained in the commutator subgroup of \(\operatorname{Gal}(F/\mathbb Q)\). The maximal abelian subfield of F over \(\mathbb Q\) contains C and has relative degree at most four over C.

In particular, for **every** integer \(s\ge1\), with no coprimality requirement,
\[
 [F\,\mathbb Q(\zeta_{Ks}):F]\ge\frac{\varphi(Ks)}{4\varphi(K)}
                                  \ge\frac{\varphi(s)}4.           \tag{17a}
\]
Indeed the intersection \(F\cap\mathbb Q(\zeta_{Ks})\) is abelian over \(\mathbb Q\), hence is contained in the indicated maximal abelian subfield. The final inequality follows prime by prime from \(\varphi(Ks)\ge\varphi(K)\varphi(s)\). This includes prime-power s even when its primes already divide K.

For an actual tame record \(p=Kb+1\) with \(s\mid b\), p splits in F and also in \(\mathbb Q(\zeta_{Ks})\), so it splits in the compositum of (17a). By (12) or (16) its degree is \(\gg_{a,c}iK\varphi(K)\varphi(s)\). Additional squarefree sieve cyclotomic moduli j supported on primes outside \(acKs\) contribute the exact disjoint factor \(\varphi(j)\), since the old fields are unramified outside \(acKs\). The fixed-radicand superfield \(\mathbb Q(\zeta_{2Ksj},a^{1/K},|c|^{1/K})\) gives \(\log\) root discriminant \(O_{a,c}(\log(2Ksj))\) uniformly, by the same root-discriminant tower as §9. This proof does not use any unverified independence among actual phase residues.

### 17.2. Counting a lower tail of small-prime factors

Fix \(0<\delta<1,\ 0\le\eta<\delta\), and define, for large \(b\), the count of prime factors **with multiplicity**
\[
 \Omega_{\le z(b)}(b)=\sum_{q\le z(b),\ q\ {\rm prime}}v_q(b),
       \qquad z(b)=\exp((\log b)^\delta).
\]
Consider all actual compatible tame contacts for which
\[
                 \Omega_{\le z(b)}(b)\le \eta\log\log b .
                                                                    \tag{17b}
\]
Put \(\xi=\delta-\eta(1+\log(\delta/\eta))>0\) for \(\eta>0\), with \(\xi=\delta\) when \(\eta=0\). Under (17b) the dyadic count of phase records \(B<b\le2B,\ t=\log B\) satisfies
\[
                N(B)\ll G B/t^{1+\xi}+B^{1-\kappa_1}                \tag{17c}
\]
for all large dyads \(B>D/2\), with a fixed \(\kappa_1>0\), in the following menus, counted together if desired.

* Unconditionally for all \(K\le J\), where \(J\) is at most a fixed power of \(U=\log\log X\); here \(G=J\).
* Under named Dedekind ERH for all \(K\le b^\tau,\ 0<\tau<1/3\) fixed, and any fixed finite collection of the sparse-index menus of §11.1. **There is no bound on h separately and no roughness requirement on b**. Here \(G=1+t_0,\ t_0=\log P_0\), where the anchor is the fixed seed progression of §13 or §15. For the union with the unconditional \(K\le J\) family take \(G=1+J+t_0\).

Constants may depend on the fixed data, exponents and sparse-menu uniform bounds, but not on the dyads or J. When using these estimates below we need only \(B\) up to a fixed power of X and the small anchors of §13.2/15, where \(t_0\sim\log U\).

To prove (17c), put \(z_B=\exp(t^\delta)\) and factor \(b=s r\) with s the entire \(z_B\)-smooth part (including multiplicities) and remaining r \(z_B\)-rough. Since \(z_B\le z(b)\), (17b) implies
\[
 \Omega(s)\le k=\lfloor\eta\log t+O(1)\rfloor,\qquad
         \log s\le k t^\delta=O(t^\delta\log t)=o(t).
\]
In the case \(\eta=0\) take \(s=1\). In particular the number of possible s is \(B^{o(1)}\), and its complementary factor r in the band has size \(B/s=B^{1-o(1)}\).

We need the following uniform truncated sum for \(\eta>0\), with \(f(m)=m/\varphi(m)\). Take \(y=\eta/\delta<1\). By nonnegativity, Euler factors and the prime reciprocal asymptotic,
\[
\begin{split}
 \sum_{\substack{s\ {\rm smooth\ to}\ z_B\\\Omega(s)\le k}}\frac{f(s)^2}{s}
 &\le y^{-k}\prod_{q\le z_B}
             \left(1+\frac{y f(q)^2}{q-y}\right)\\
 &\ll_{\delta,\eta}
         \exp\!\big(k\log(1/y)+y\log\log z_B\big)
 \ll_{\delta,\eta} t^{\eta(1+\log(\delta/\eta))}.
\end{split}
\]
Here \(\log(1+y f(q)^2/(q-y))=y/q+O_{\eta,\delta}(q^{-2})\), and \(\log\log z_B=\delta\log t\). Allowing all s in this sum only enlarges the count. For \(\eta=0\) the sum equals one.

For the dense menu, fix K,s and sieve \(r\) and \(Ksr+1\) on the interval \(B/s<r\le2B/s\). Sift r up to \(z_B\) and the prime form up to \((B/s)^{\epsilon_0}\) for small fixed \(\epsilon_0>0\). The first threshold is subpower in \(B/s\). The same two-form upper sieve as §2 has main product \(O(f(Ks)/(t\log z_B))\); when a prime divides Ks its root omission only costs \(f(Ks)\) times an absolute convergent correction. The dyadic count is therefore \(O(B f(Ks)/(s t^{1+\delta}))\), plus the usual power-saving normalized error (with \(B/s=B^{1-o(1)}\)). Summing s and \(K\le J\), using \(f(Ks)\le f(K)f(s)\), \(\sum_{K\le J}f(K)\ll J\), and the just-proved s sum, gives (17c), absorbing \(B^{o(1)}\) choices in its power-error term.

For the polynomial and sparse menus, fix \(h,i\) and s, and use (17a). As in §7.1 the prime interval has size \(KB\); the \(\log\) root discriminants are \(O(\log B)\) uniformly. Sift r for primes up to \(z_B\), omitting primes dividing \(acKs\); for a sieve prime q not in that set, \(q\mid r\) is exactly \(p\equiv1\bmod q\). Thus a dimension-one upper Rosser sieve has local weights \(1/(q-1)\), and its product is \(O_{a,c}(f(Ks)/\log z_B)\), by the same Mertens comparison as §7.1. The upper-sieve level \(B^\sigma\) is an arbitrarily small fixed power of B; \(\log z_B=o(\log B)\), so the sieve coefficient is uniformly bounded, and its terms cost at most \(B^\sigma\) Chebotarev errors. The main count per \(h,i,s\) is
\[
       \ll \frac{B f(Ks)}{i\,\varphi(K)\,\varphi(s)\,t^{1+\delta}}.
\]
The \(i\)-sum using \(f(i)/(i\varphi(i))\) converges. The h sum over all \(h\mid M\) of \(f(h)/\varphi(h)\) is \(O(t_0)\) as in §7.1, without a small-h assumption. Using \(f(Ks)\le f(i)f(h)f(s)\), the remaining s factor is \(f(s)/\varphi(s)=f(s)^2/s\). This proves the main term.

For error terms, even after summing all s choices, the normalized total is \(O(B^{-1/2+3\tau/2+\sigma+o(1)})\) for the polynomial menu, or \(O(B^{-1/2+t'/2+\rho'+\sigma+o(1)})\) for each sparse menu with its fixed parameters \(t',\rho'\) satisfying \(t'+2\rho'<1\) in §11.1. Indeed the number of s is \(B^{o(1)}\), and the number of h,i pairs has exactly the bound used there; each split prime error is \(O(\sqrt{KB}(\log B)^C)\). Choose \(\sigma>0\) small enough for all strict margins. Repetitions between the menus only enlarge our bound. This establishes (17c) without relying on the overall distribution of nonrough ranks or assuming that \(\Omega\) has a typical value. 

### 17.3. Direct removal on the actual small-anchor void, at superlinear rank horizons

Start with the small anchor and genuine actual void of §13.2, or under ERH the enlarged small-\(h\) void of §15, and let \(S=X/M+O(1)\), \(W=o(U)\), \(P_0=O(W)\), as in those results. Its number of surviving rows, including all the established ordinary-square screens and all square owners at primes \(p\le P_0\), is at least \(S\exp(-C_* W)\) for fixed \(C_*\) (enlarge constants if needed). Set \(E=\exp(-C_1W)\) with \(C_1>C_*\) sufficiently large, and
\[
               B_{\max}=\frac{E S(\log S)^{1+\xi}}G .
                                                                    \tag{17d}
\]
In each of the menus in §17.2, **every compatible tame event with \(D<b\le B_{\max}\) satisfying (17b) is simultaneously absent on a subset of these same rows of the same lower order of magnitude**, without any extra conditioning on its actual phase.

Indeed (17c) summed over dyads with \(b>D\) gives total harmonic cost
\[
 \sum 1/b \ll G(\log D)^{-\xi} + D^{-\kappa_1}
         \ll G L^{-\alpha\xi}+D^{-\kappa_1}=o(e^{-C_* W}).
\]
This uses \(G\le U^{O(1)}\) and \(W=o(U)\), hence \(e^{-C_*W}=L^{-o(1)}\). The count of records through \(B_{\max}\) is \(O(G B_{\max}/(\log B_{\max})^{1+\xi}+B_{\max}^{1-\kappa_1})=O(ES)+o(S\exp(-C_*W))\); the dyadic main sum has that bound by splitting at \(\sqrt{B_{\max}}\) and geometric summation. Each actual core phase occupies one residue mod b and has at most \(1+S/b\) hits. Thus the total actual number removed by this added tail is \(o(S\exp(-C_*W))\), by the preceding two bounds. In particular this step does not pay a joint AC0 approximation error at every high endpoint and does not assume equidistribution over a large modulus. It applies even to \(b>S\). The original simultaneous ordinary owners and smaller tame lists remain cleared.

Because \(\log S\sim L\), \(S=X L^{-o(1)}\), \(E=L^{-o(1)}\) and \(G=L^{o(1)}\), the rank horizon (17d) is
\[
                 B_{\max}=X(\log X)^{1+\xi-o(1)} .
\]
This is superlinear in the original exponent X and is **a tame rank horizon**, not merely a true ordinary lifted-period or prime-height horizon. For example take \(\delta=1/2,\ \eta=1/10\); then \(\xi=0.5-0.1(1+\log 5)>0.23\). In the polynomial/sparse case the high tail is covered even for h not in the restricted small-h low-rank union of §15. Every native/common nonordinary square contact in the stated high tame tail is absent as well, since a square hit necessarily has its corresponding compatible tame phase. If h is unrestricted we do not assert the whole low-rank \(b\le D\) menu outside §15; the extra family here starts explicitly above D. High ranks of typical or higher small-prime-factor count, arbitrary residual indices and the remaining actual high singleton square owners are still uncontrolled. This is a rigorous tail restriction, not fixed-shift squarefree infinitude.

## 18. All-height arithmetic rank and phase screens on the actual original-scale void rows

The simultaneous screens of §§14,16 and 16.1 admit a further direct deletion based on actual multiplicative relations, without any upper bound on the prime height. In particular the ordinary cutoff \(p\le Y\) and true lifted-period cutoff \(pd\le Z\) need not be treated as the only exclusions at \(p>Y\).

Keep any of those original-exponent void conclusions with total surviving mass at least \(X\exp(-C_*B_*)\), where \(B_*=W\) in §14 or \(B_*=W+P_1\) in §§16–16.1 and \(B_*=o(U)\), \(U=\log\log X\). Take the cutoffs \(Y=E X\log X\), \(Z=(E X\log X)^{5/3}\) there, increasing the fixed constant in \(E=\exp(-C_1B_*)\), \(C_1>C_*\), if necessary. Recall \(d=\operatorname{ord}_p(a)\) and that \(a,|c|\) are multiplicatively independent. For \(p>Y\) define
\[
 j(p)=\left\lfloor\log_2\left(\frac{\log p}{\log Y}\right)\right\rfloor,\quad
 \omega_p=1+j(p),\qquad
 B(p)=\frac{E X\log p}{\omega_p^2}.
\]
The original tame phase \(k_p\) is its least nonnegative exponent with \(a^{k_p}\equiv-c\bmod p\), when soluble. Define its relation-lattice shortest height
\[
 \lambda_p=\min\{\max(|x|,|y|):(x,y)\ne(0,0),\
                           a^x(-c)^y\equiv1\bmod p\}.
\]
For any fixed finite collection \(\mathcal W\) of signed nonzero rational numbers \(w\ne\pm1\) (e.g. the fixed target \(-c\), or any fixed nontrivial rational monomial in \(a,-c\)), one may additionally require on the very same actual void rows that there be **no ordinary square owner \(p>Y\)** satisfying any of
\[
 \begin{gathered}
   d^{3/2}\le B(p),\qquad \lambda_p^3\le B(p),\qquad
   k_p^2\le B(p),\\
   (\operatorname{ord}_p w)^2\le B(p)\quad(w\in\mathcal W).          \tag{18a}
 \end{gathered}
\]
As always ignore the finitely many primes at which a specified rational is not a unit; none lies above \(Y\) for large \(X\). Thus the same actual number lower bound \(X\exp(-O(B_*))\) persists with these genuine order/phase-height restrictions simultaneously. The count and deletion of (18a) are unconditional; any ERH assumption for a selected tame menu in the underlying void theorem remains unchanged. In particular this removes low-rank and low-phase private ordinary witnesses even when \(p\) is superpolynomial in \(X\), and at polynomial prime heights the factor \(\omega_p\) is bounded in terms of the height exponent, rather than growing as a logarithmic loss.

**Proof.** On the height band
\[
                L_j=2^j\log Y\le\log p<2L_j,\qquad j\ge0,
\]
each condition of (18a) guarantees a nonzero integer marker from a corresponding family whose total logarithmic product is \(O(E X L_j/(j+1)^2)\). For \(k_p\), use the actual absolute tame first-phase values \(a^k+c\) for \(0\le k\le (2E X L_j/(j+1)^2)^{1/2}\), taking integer floors. These values are nonzero by independence, including the fixed \(k=0\) (as \(|c|>1\)). The log sum is \(O(T^2+1)\) for \(k\le T\), and the finitely many fixed initial marker primes can be ignored at \(p>Y\). For the direction order use the cleared numerators of \(w^k-1\) for positive integers \(k\) in the same range, with the same log sum bound. For \(\lambda_p\) use all nonzero exponent-pair markers \(a^x(-c)^y-1\) with sup height at most \((2E X L_j/(j+1)^2)^{1/3}\), after clearing denominators. There are \(O(T^2)\) such pairs and each marker has log height \(O(T)\), so the product log mass is \(O(T^3)\). Independence makes each nonzero-vector numerator nonzero. For \(d\) use the rank-two collision product of §9: since \(-c\in\langle a\bmod p\rangle\) at any actual tame contact, a box of \(O(d)\) exponent pairs of side \(O(\sqrt d)\) supplies a nonzero relation and total marker log mass \(O(d^{3/2})\) (take the whole uniform box corresponding to the band upper cutoff). Fixed implicit constants in these marker products have no effect on the following count.

Every such prime costs at least \(L_j\) in the log mass of the corresponding product, hence there are \(O(E X/(j+1)^2)\) possible primes in the band. The marker parameters here all tend to infinity uniformly in \(j\) in the nonempty height range, since \(2^j/(j+1)^2\) is bounded below by a positive constant and \(E X\log Y\to\infty\). Summing over all bands, even without imposing the automatic bound \(p^2\le |a^n+c|\), gives \(O(EX)\) possible primes in the finite union of (18a).

An ordinary actual square owner has at most \(1+X/(pd)\) hits on the original exponent interval. For \(p>Y>X^{1-\eta}\) the total recurring weight is \(O(X/\log X)\) even if summed over all such primes, using \(d\gg\log p\) and the prime reciprocal-log tail. Thus the total row loss is \(O(E X+X/\log X)=o(X\exp(-C_*B_*))\), by increasing \(C_1>C_*\) as needed. This is a count of actual rows with such square witnesses, not an assumption of independence or equidistribution of wild lifts.

The same marker count allows deletion of native nonordinary square owners satisfying (18a) **if** their original period \(d\) exceeds \(X\), since each such prime then costs at most \(O(1)\) rows. For example this condition is automatic at \(\log p>C_2\sqrt X\) with a sufficiently large fixed \(C_2\): the pointwise rank-two collision relation gives \(\log p\ll\sqrt d\) for supporting primes. There is no corresponding general assertion for smaller native periods; the above \(1+X/(pd)\) recurring bound is specific to ordinary primes.

### A compressed-rank refinement on the growing seed class

For §§16–16.1 suppose \(M_1=\operatorname{lcm}(1,\ldots,P_1)^2\) and all retained rows satisfy \(n\equiv n_0\bmod M_1\). Every soluble square owner (in particular ordinary ones) has \(v_0=-c/a^{n_0}\in\langle a^{M_1}\bmod p\rangle\), where this tame cyclic group has order \(r_1=d/(d,M_1)\). One may add to (18a) the compressed-rank cutoff
\[
                 \sqrt{M_1}\,r_1^{3/2}\le B(p),                    \tag{18b}
\]
and the compressed square-period cutoff for ordinary primes
\[
              p r_1\le (E X\log X)^{5/3}/M_1^{1/3}.               \tag{18c}
\]
The period in (18c) is that on the \(M_1\)-seed core, not the true absolute-exponent modulus \(pd\).

For a cutoff \(R_1\ge M_1\), use an anisotropic rank-two collision box for \(a^{M_1},v_0\), with sides \(A=\lceil\sqrt{R_1/M_1}\rceil\), \(B=\lceil\sqrt{R_1M_1}\rceil\) (inclusive endpoints). There are more than \(R_1\) points, so every prime supporting these two generators in a subgroup of size \(r_1\le R_1\) divides a cleared numerator of a nonzero relation from the corresponding difference box. There are \(O(AB)=O(R_1)\) markers, each having log height \(O(M_1A+B)=O(\sqrt{M_1R_1})\) because \(a,v_0\) are fixed and independent. Their total log mass is therefore \(O(\sqrt{M_1}\,R_1^{3/2})\), uniformly in \(M_1\). Here \(M_1=\exp(O(P_1))=(\log X)^{o(1)}\) under the assumptions of §§16–16.1, so the band cutoffs \(R_1=(2EX L_j/((j+1)^2\sqrt{M_1}))^{2/3}\) are indeed \(\ge M_1\) for large \(X\). This proves the same \(O(EX)\) total possible-prime count for (18b). For (18c), below \(Y\) the original endpoint already handles a square owner, and above \(Y\) the compressed rank satisfies \(r_1\le(EX\log X)^{2/3}/M_1^{1/3}\); the same anisotropic product gives \(O(EX\log X)\) log mass and \(O(EX)\) primes. All recurring row costs can again use the true absolute period \(pd\), not the compressed period, so the final subtraction is valid.

These are simultaneous arithmetic exclusions for specified actual order, phase and relation-height thresholds, with no upper prime height. They leave arbitrarily large ordinary square owners with long tame orders and long first phases, notably the unrestricted generic early wild phase branch. No fixed-shift squarefree-infinitude conclusion follows.

## 19. Weighted marker deletion for all tame phase heights, including native square owners

The geometric sparse-direction argument in [the companion note](shifted-power-geometric-sparse-relation-tail.md) and the preceding ordinary all-height screens admit a unified actual **tame** deletion with no upper rank or prime-height cap. Here the threshold is scaled to the true compressed period, so the same argument applies at native nonordinary primes with short periods as well. It does not assume that all actual high-rank primes have a sufficiently short relation.

Fix the independent base and shift with a fixed squarefree seed \(a^{n_0}+c\), \(a\ge2\), \(v=-c/a^{n_0}\), on a fixed seed core \(n=n_0+Mu\in[X,2X]\) of length \(S=X/M+O(1)\). Suppose \(P_0\to\infty\) and we have an actual surviving set with at least \(S\exp(-C_* W)\) rows from one of the fixed-seed void theorems (for example §13.2 or §15 with \(W=o(U)\)). We will delete further actual tame contacts \(p>P_0\), with no restriction on \(K,h,b\) or on their prime heights. Choose \(E=\exp(-C_1W)\) for fixed \(C_1>C_*\) so large that \(E=o(\exp(-C_* W))\); in the cited anchors \(W\to\infty\). Any additional assumptions in the underlying void theorem remain unchanged; the new support count is unconditional.

For an actual compatible tame prime put as before \(d=\operatorname{ord}_p(a),\ h=(d,M),\ b=d/h\) so \(\langle a^M\rangle\) has order b and contains v. Over all \(p>P_0\) outside the fixed rational support define
\[
 j_p=\left\lfloor\log_2(\log p/\log P_0)\right\rfloor,\quad
 \omega_p=1+j_p,
 \qquad
 k_b=
 \begin{cases}
 0&b\ge S,\\
 1+\lfloor\log_2(S/b)\rfloor&b<S,
 \end{cases}
 \qquad \chi_b=1+k_b .
\]
At a dyadic boundary choose either consistent assignment; all bounds below are uniform. Define the arithmetic threshold
\[
             T(p,b)=\frac{E\min(b,S)\log p}{\omega_p^2\chi_b^2}.
                                                                    \tag{19a}
\]
Then one may simultaneously remove **every** actual tame phase whose prime satisfies at least one of the following constraints, and still retain \(\gg S\exp(-C_*W)\) rows (with harmless adjustment of the constant):
\[
\begin{gathered}
       \lambda_p^3\le T(p,b),\qquad
       l_p^2\le T(p,b),\qquad (l'_p)^2\le T(p,b)\quad\text{if it exists},\\
       (\operatorname{ord}_p w)^2\le T(p,b)\quad(w\in\mathcal W).
                                                                    \tag{19b}
\end{gathered}
Here \(\lambda_p=\min\{\max(|x|,|y|):(x,y)\ne(0,0),\
a^x v^y\equiv1\bmod p\}\); \(l_p\) is the least **absolute** integer exponent with \(a^{l_p}\equiv v\bmod p\) (either representative of a tie); \(l'_p\) similarly satisfies \(v^{l'_p}\equiv a\bmod p\), when soluble. These are full uncompressed tame logarithms, not formal arbitrary residues of the core parameter. The set \(\mathcal W\) is any fixed finite collection of nonzero rationals different from \(\pm1\), including e.g. v or any nontrivial fixed monomial in \(a,v\). Finitely many primes where these numbers fail to be units can be omitted at \(p>P_0\) for large X. A zero log would imply a congruence involving the fixed nonzero numerator of \(v-1\) or \(a-1\), so it too is absent for large \(P_0\). Signs and fixed independent bases cause no change in the proof.

More generally for a moving nonzero integer direction \((u,w)\) of sup height \(H\ge1\) and its tame order \(m=\operatorname{ord}_p(a^u v^w)\ge1\), one may delete every compatible prime for which **some** such direction satisfies
\[
           H^3m^2(1+\log_2 H)^2(1+\log_2 m)^2\le T(p,b).
                                                                    \tag{19c}
\]
For sparse predetermined direction sets, the \(H^3 m^2\) log-budget can be replaced by the sharper corresponding total height from the companion note. Every condition clears actual native square contacts as well as ordinary ones, since every square hit is a tame hit. In particular there is no need to approximate the square lift or to bound the number of square phases of a native prime.

**Weighted markers and actual row count.** For a fixed pair of dyads, write \(L_j=2^j\log P_0\le\log p<2L_j\). For \(b<S\) write \(B_k=S/2^{k-1}\) for \(k\ge1\), with \(B_k/2<b\le B_k\) up to the consistent choice at endpoints, indexing k by \(k_b\); for \(b\ge S\) use the single interval with effective size \(B_0=S\). These dyads label \(\omega,\chi\) up to absolute factors only. On each such pair
\[
       T(p,b)\ll Q_{j,k}:=\frac{E B_k L_j}{(1+j)^2(1+k)^2}
\]
where a fixed absolute factor covers the bin convention. For \(b\ge S\) use \(k=0\) and \(B_0=S\), uniformly regardless of how large b is. If \(Q_{j,k}\) is too small for a positive integer threshold in (19b,c), the corresponding union is empty. Otherwise each listed admissible prime divides one of finitely many nonzero integer markers whose product has log absolute size \(O(Q_{j,k})\). For \(\lambda_p\) use all nonzero directions of height at most \(O(Q_{j,k}^{1/3})\); their number is quadratic in the height and each log numerator is \(O_{a,c,n_0}(\text{height})\), so the product costs \(O(Q_{j,k})\). For \(l_p,l'_p\) enumerate signed integers of absolute size at most \(O(\sqrt{Q_{j,k}})\) in \(a^l-v\), \(v^l-a\), and for each fixed \(w\) enumerate the same positive range of powers in \(w^l-1\). Here the logarithmic sum is \(O(Q_{j,k})\); fixed zero-exponent markers contribute a bounded amount and can be omitted at \(p>P_0\). Independence ensures every nonzero relation marker is nonzero and that the direct/reverse-log markers are nonzero even over \(\mathbb Q\). Numerators are understood after clearing the rational denominators.

Each selected prime has log p at least \(L_j\). Thus there are at most
\[
          O\left(\frac{E B_k}{(1+j)^2(1+k)^2}\right)
\]
such primes in this dyad pair. Each supporting prime has at most one actual tame phase on the fixed core with period b, and that phase has at most \(1+S/b\ll S/B_k\) actual hits in its prescribed b band (at most \(O(1)\) if \(b\ge S\)). The total number of removed rows is therefore
\[
    O\left(\sum_{j,k\ge0}\frac{E S}{(1+j)^2(1+k)^2}\right)=O(E S).
\]
This argument uses only the nonzero product log budget and actual phase count, not any distribution hypothesis for phases. It is valid after any preceding deletion, by counting over the whole core interval. Since \(E=o(\exp(-C_*W))\), it removes only an \(o(1)\) fraction of the preceding void.

For (19c), further partition \(H,m\) into dyads \(2^u\le H<2^{u+1}\), \(2^w\le m<2^{w+1}\). If the inequality is ever met in the chosen bins, then \(2^{3u+2w}\ll Q_{j,k}/[(1+u)^2(1+w)^2]\). The marker product over all directions of height less than \(2^{u+1}\) and exponents up to \(2^{w+1}\) has log cost \(O(2^{3u+2w})\) by the moving-direction calculation in the companion note. Thus the same four-way sum with two additional squared denominators costs only \(O(E S)\). This proves the simultaneous result for all moving directions, rather than just a fixed finite list of them.

A variant on the original **many-anchor seed class** of §16 replaces M by \(M_1\), \(S\) by \(S_1=X/M_1+O(1)\), b by \(r_1=d/(d,M_1)\), and uses \(p>P_1\) in the height weights. All preceding many-anchor rows belong to this single \(M_1\)-progression and number at least \(X\exp(-O(W+P_1))\); this is at least \(S_1\exp(-C_*'(W+P_1))\) with a fixed enlarged constant. Use \(E=\exp(-C_1'(W+P_1))\) and the same direct count on that larger core. Thus the all-native deletion applies to those actual many-anchor void rows as well. It does not assert that the full high tame classes have bounded weighted marker budgets.

The resulting cutoffs interpolate near the earlier strict power thresholds: for instance with \(b=X^{\beta+o(1)}\) for fixed \(0<\beta<1\) and \(p=X^{A+o(1)}\) for fixed \(A>0\), \(\chi_b=O(\log X)\) and \(\omega_p=O(\log\log X)\) on the small anchors. Then \(T(p,b)=b(\log X)^{-1-o(1)}\) in that polynomial-size range, so relation height and early phase cutoffs approach \(b^{1/3-o(1)}\) and \(b^{1/2-o(1)}\), respectively, with specified logarithmic losses. For \(b\ge S\), the rank-size factor in (19a) is simply S and there is no compressed-period penalty. At superpolynomial p heights the threshold uses the actual logarithm of p, subject only to the explicit dyadic weights. These are genuinely private-phase arithmetic restrictions for all heights and all true periods, not an exclusion of arbitrary private square owners with large relation and phase heights. Fixed-shift squarefree infinitude remains open.

### 19.1. The square-only (or fixed higher-depth) period refinement

If one wants to remove only actual prime-power owners, rather than their whole first-level tame classes, fix \(e\ge2\). At a prime with any soluble depth-e contact on the seed core let
\[
             T_e=\operatorname{ord}_{p^e}(a^M).
\]
The exact congruence \(a^{Mu}=v\bmod p^e\) then has one core residue modulo \(T_e\). Replace b everywhere in the dyadic period weights and in \(\min(b,S)\) of (19a) by \(T_e\), while keeping the same first-level nonzero marker tests (19b,c) modulo p. The proof is identical: the marker union counts the possible primes in each log-prime and true-period band, and the **depth-e** row cost is at most \(1+S/T_e\). Thus the same \(O(E S)\) deletion holds. There is no requirement on p being ordinary. For an ordinary odd \(p>P_0\), \(T_e=p^{e-1}b\), so the square-only threshold can be much larger than the tame threshold when b is small relative to S. At a native square prime this definition uses its exact (possibly uninflated) period, not a presumed ordinary lift. One may also require the marker tests themselves to hold modulo \(p^e\), defining the corresponding shortest relation, first phase or direction order at that depth; every marker is still nonzero over \(\mathbb Q\) and now divisible by \(p^e\). The same proof then permits multiplying the arithmetic threshold by e, since each distinct prime costs at least \(eL_j\) in the marker budget. This assertion is for any fixed finite collection of depths; it does not claim a bound for arbitrary unselected shapes of the actual square owners.

### 19.2. Simultaneous varying square depths without a depth penalty

The square-only refinement with the unmultiplied threshold actually holds simultaneously for **all** depths \(e\ge2\), including varying e. Indeed in each fixed pair of log-prime and true-period bins, count a prime p just once if there is any eligible depth e in that bin with the unmultiplied marker condition (whether the marker is tested modulo p or modulo \(p^e\)). The latter tests imply the corresponding nonzero marker congruence modulo p, so the same product and distinct-prime bound applies to their union. For this prime choose the smallest eligible depth in the bin. Every higher depth contact lies in the unique core phase at this smallest depth, since reduction of the congruence from higher to lower powers gives that phase. Its period belongs to the given bin, hence the **whole** union at this p in the bin has at most the same \(O(1+S/T_e)\) actual row count. Summation over the log-prime and true-period bins gives \(O(E S)\) as before, without an additional sum over depths. This observation gives the simultaneous union bound for the unmultiplied threshold; the factor-e enlargement in §19.1 remains a fixed-depth assertion unless an additional summable depth weighting is used.

## 20. The logarithmic exponent-two tame horizon for almost-prime compressed ranks

The lower-factor-count tail in §17 can reach the endpoint \(\delta=1\) in its logarithmic saving, using a slightly smaller sifting height and paying an explicitly controlled error for the number of small-factor components. Keep its fixed seed, small anchor, and same residual-index menus, including all h under named Dedekind ERH. This again concerns the high tail \(b>D\), not unrestricted low-rank records outside the selected void. The extra result is unconditional for the dense \(K\le J\) menu and conditional on exactly the stated ERH for the extra polynomial/sparse menus.

Fix \(0<\eta<1\) and let \(\epsilon>0\) be a sufficiently small fixed constant depending on the strict margins of the chosen menus. For large b put
\[
 z(b)=\exp\left(\epsilon\frac{\log b}{\log\log b}\right),
 \qquad \Omega_{\le z(b)}(b)\le \eta\log\log b,\qquad
 \xi=1-\eta(1-\log\eta)>0.
\]
The actual high tail under this condition has dyadic weighted count
\[
 N(B)\ll \frac{G B(\log t)^{1-\eta}}{t^{1+\xi}}+B^{1-\kappa},
 \qquad t=\log B,\quad G=J\ {\rm or}\ 1+J+t_0
                                                                    \tag{20a}
\]
with fixed \(\kappa>0\). Indeed for \(B<b\le2B\) take the common lower sifting limit \(z_B=\exp(\epsilon t/\log t)\), and s the full \(z_B\)-smooth part of b. The actual condition bounds \(\Omega(s)\le\eta\log t+O(1)\), so \(s\le B^{\epsilon\eta+o(1)}\) and the number of possible s is at most this. Now \(b/s=B^{1-O(\epsilon)}\) and the sifting height is subpower on the complementary variable. Equation (17a) is valid even when s shares K. All lower-sieve and split-prime main terms in §17.2 are therefore unchanged except for this \(z_B\) and the new truncated harmonic s-sum. For \(y=\eta\), the same Euler-product Rankin estimate gives
\[
 \sum_{\substack{s\ z_B{\rm -smooth}\\\Omega(s)\le\eta\log t+O(1)}}
          \frac{f(s)^2}{s}
 \ll_{\eta,\epsilon}
 t^{\eta(1-\log\eta)}(\log t)^{-\eta},
\]
since \(\log\log z_B=\log t-\log\log t+O(1)\). Multiply this by \(B G/(t\log z_B)\). The total split-prime error exponent under ERH is at most \(1/2+3\tau/2+\sigma+\epsilon\eta+o(1)\) for the dense polynomial menu, and \(1/2+t'/2+\rho'+\sigma+\epsilon\eta+o(1)\) for a sparse menu of parameters \(t',\rho'\) as in §11.1. Choose \(\epsilon,\sigma\) sufficiently small for every strict margin. In the unconditional dense \(K\le J\) menu, the usual two-form sieve error similarly remains power-saving after summing \(B^{\epsilon\eta+o(1)}\) choices, because \(B/s\) is a fixed power of B up to constants. This establishes (20a); the fixed h-sum is not assumed.

By direct dyadic integration from \(D\) the high tail harmonic cost is \(O(G L^{-\alpha\xi}(\log L)^{1-\eta})\), negligible relative to the actual small-anchor void. Set
\[
       B_{\max}=\frac{E S(\log S)^{1+\xi}}
                      {G(\log\log S)^{1-\eta}},
       \qquad E=\exp(-C_1W)
\]
as in §17.3, with \(C_1>C_*\). The endpoint count of actual phase records through \(B_{\max}\) is \(O(ES+B_{\max}^{1-\kappa})\), using geometric dyadic summation as before. The exact core count \(1+S/b\) therefore removes the whole high tail under the new condition at negligible cost on those same actual rows, including native tame squares, without a square-lift hypothesis. The original scale horizon is \(X(\log X)^{1+\xi-o(1)}\).

There is a particularly clean critical corollary for a fixed integer \(J_0\ge0\). Require at most \(J_0\) prime factors **with multiplicity** below \(b^\epsilon\), with \(\epsilon>0\) sufficiently small. This includes all prime or fixed-almost-prime compressed ranks, but is not confined to them. In a dyad use \(z_B=B^\epsilon\), so \(s\le B^{\epsilon J_0}\), with at most that many choices. The sifting height is now a small fixed power of B; choose \(\epsilon\) small relative to the sieve level \(\sigma\) so the fundamental-lemma upper constant is bounded and the two-form analogue also holds. The truncated s sum is
\[
             \sum_{\Omega(s)\le J_0,\ s\ z_B{\rm -smooth}}
                       f(s)^2/s \ll_{J_0} (1+\log t)^{J_0}.
\]
For example expand over ordered prime factors with multiplicity and bound the local weight by a fixed multiplier times the product of \(1/q\) (for repeated primes this only enlarges \(f(s)^2\)); summing over at most \(J_0\) factors gives the displayed estimate. Taking \(\epsilon J_0\) small enough for the Chebotarev or elementary sieve error margin, the dyadic bound is \(O(G B(1+\log t)^{J_0}/t^2+B^{1-\kappa})\). The harmonic tail is \(O(G(1+U)^{J_0}/L^\alpha)\), again negligible. The same actual row subtraction now reaches
\[
      B_{\max}=\frac{E S(\log S)^2}{G(1+\log\log S)^{J_0}}
                =X(\log X)^{2-o(1)}.                            \tag{20b}
\]
Every compatible high tame contact of the stated index menus with that bounded small-factor count is removed on the same actual small-anchor void rows, including native square owners. For \(J_0=0\) the component s is 1. The extra statement (20b) is not a full near-quadratic prime-height theorem, and it does not control all b of typical small-factor count or unrestricted high indices. No fixed-shift solution follows.
