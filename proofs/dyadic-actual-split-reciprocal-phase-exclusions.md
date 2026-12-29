
# Actual split reciprocal-phase exclusions at genuinely large base orders

*AI-assisted partial theorem, 29 December 2026. This concerns a concrete algebraic condition on an ACTUAL discrete-log phase, not an imposed cutoff on its residual index or on prime height. In particular it treats reduced native square owners whose actual direct and reciprocal phases coincide. It does not assert this phase condition for general owners, or prove fixed-shift squarefree infinitude.*

## 1. Elementary exclusion for a split quadratic phase relation

Fix nonzero rational numbers \(a,b\) whose absolute values are multiplicatively independent. Omit primes dividing their fixed numerator/denominator support. An actual contact at an integer exponent \(t\) means \(a^t=b\bmod p\). Write \(d=\operatorname{ord}_p(a)\). In particular this includes every actual square contact, ordinary or native, in a shifted power family by using the appropriate fixed rational target \(b\).

Let \(L_i(t)=A_i+B_i t\), \(i=1,2\), be two fixed nonconstant integer linear forms with nonzero determinant \(A_1 B_2-A_2 B_1\), and fix a positive integer \(K\). Consider the **actual phase relation**

    d | K L_1(t) L_2(t).                             (1)

No condition on \(k=(p-1)/d\) or on prime height will be needed. For any fixed

    1/2 < theta < exp(−1/2),
    2−2theta < beta ≤ 1,                             (2)

there is a positive proportion of exponents \(N/2<t\le N\) on which no actual contact satisfying (1) has

    N^beta ≤ d ≤ N^(2theta).                         (3)

For instance, for genuine strict singletons \(d>N\), this eliminates the phase sector (1) through \(N^{2\theta}\), for \(2\theta\) arbitrarily close to \(2e^{-1/2}>1.213\). It simultaneously applies to any fixed finite list of independent base/target pairs with the same phase condition. For shifted powers \(a^n+c\), take \(t=n-n_0\), \(b=-c/a^{n_0}\), or any other fixed translation; the claim concerns the actual shifted exponent as displayed.

**Counting the favorable parameter set.** For sufficiently large \(N\) and \(N/2<t\le N\), each \(|L_i(t)|\) lies between positive constant multiples of \(N\), and is nonzero. Each form can have at most one distinct prime divisor exceeding \(N^\theta\), since \(\theta>1/2\). All possible such primes lie in \((N^\theta,C_iN]\), with fixed \(C_i\); for large \(N\) they are prime to \(B_i\). Each prime \(q\) in this interval divides the form on a single residue class modulo \(q\). Thus the count on \(N/2<t\le N\) of parameters with at least one such prime factor, by disjointness of the possible prime events and the elementary residue-class count, is

    (N/2) sum_(N^theta<q≤C_iN, q prime) 1/q
          + O(pi(C_iN)+1)
      = (N/2)(log(1/theta)+o(1)).

Here the interval includes all possible prime events; even if some primes near its upper endpoint never divide the form in that interval, their respective residue-class counting errors are included in the total \(O(\pi(C_iN))=o(N)\). Mertens gives the displayed constant. By union subtraction there are at least

    (N/2)(2 log(1/theta)−1+o(1))

parameters having a prime \(q_i>N^\theta\) dividing EACH \(L_i(t)\). The leading constant is positive by (2). The two large primes are distinct, since any common prime divisor divides the nonzero fixed determinant \(A_1B_2-A_2B_1\).

**Actual target-ratio orders.** At a genuine contact \(a^t=b\), define the two FIXED rational targets

    g_i = a^A_i b^B_i,    i=1,2.

Their absolute values are not one by multiplicative independence. Modulo the candidate prime \(p\) we have \(g_i=a^{L_i(t)}\), hence

    e_i=ord_p(g_i) = d/gcd(d,L_i(t)).                (4)

For a contact obeying (1), it follows that \(e_i\mid K L_{3-i}(t)\) (with absolute values for a negative linear form): if \(d\mid K L_1 L_2\), then \(d/\gcd(d,L_i)\mid K L_{3-i}\). In particular, if the large prime divisor \(q_{3-i}\) of \(L_{3-i}(t)\) is NOT a divisor of \(d\), then it is not a divisor of \(e_i\), and by the preceding divisibility

    e_i ≤ |K L_(3−i)(t)|/q_(3−i)
          ≪ N^(1−theta).                            (5)

The statement is about exact orders of two fixed ratios at the actual candidate prime. It does not postulate any independence of phases.

For either ratio \(g_i=C_i'/D_i'\) in lowest terms (signed numerator, positive denominator), every prime with order \(\le H\) divides a member of the nonzero numerator product

    product_(1≤e≤floor H) (C_i'^e−D_i'^e).

Its logarithmic absolute size is \(O(H^2)\) since \(g_i\ne\pm1\). In particular among primes \(p\ge N^\beta\) there are at most \(O(H^2/\log N)\) distinct such primes. This elementary inventory also bounds the bank at unrestricted heights; no upper prime-height bound is needed. In the order window (3), \(p-1\ge d\ge N^\beta\). Take \(H\) a fixed constant multiple of \(N^{1-\theta}\) for (5). Each prime \(p\) with an actual phase modulo \(d\ge N^\beta\) hits at most \(N/d+1\ll N^{1-\beta}+1\) ordinary exponent rows in the whole prefix. Thus the total exceptional row count due to (5), for either ratio and both signed targets if desired, is

    O(N^(3−beta−2theta)/log N)=o(N),                (6)

with the fixed strict gap in (2). In the genuine strict singleton subcase \(d>N\) the one-hit count improves even to \(O(N^{2-2\theta}/\log N)\). These are actual row counts, not just formal reciprocal-period masses.

Delete this exceptional set from the favorable parameter set above. Then every actual contact in (3) satisfying (1) has BOTH large primes \(q_1,q_2\) dividing its exact \(d\); otherwise (5) would apply. Since those primes are distinct and greater than \(N^\theta\), this forces \(d>N^{2\theta}\), a contradiction to (3). This proves the asserted positive-density exclusion.

The same arithmetic (4) works at a native square contact modulo \(p^2\): if \(a\) is native and the square contact exists, the reduction of the cyclic group generated by \(a\) modulo \(p^2\) to that modulo \(p\) is an isomorphism. Therefore the exact ratio orders modulo \(p^2\) are again the integers in (4), and a low ratio-order numerator in (5) actually contains \(p^2\). The proof above only needs the first-depth count and so applies to all such native square owners without weakening. It is not a claim that all reduced native owners satisfy (1).

## 2. The involutive reduced phase: exclusion nearly through the square of the exponent

Take \(L_1(t)=t-1\), \(L_2(t)=t+1\), \(K=1\). Then for a genuine contact \(a^t=b\bmod p\), condition (1) is precisely

    t²≡1 mod d.

This automatically gives \(\gcd(t,d)=1\), so the phase is reduced and \(b\) also has order \(d\); the reciprocal phase \(b^s=a\) is \(s\equiv t^{-1}\equiv t\bmod d\). Equivalently the ACTUAL same exponent gives both \(a^t=b\bmod p\) and \(b^t=a\bmod p\). For a native square owner this equivalence holds modulo \(p^2\) as well. The fixed auxiliary ratios in (4) are now \(b/a\) and \(ab\).

In this special split quadratic case we can take any \(\theta<1\) for a positive-density result on ordinary rows, not merely \(\theta<e^{-1/2}\), using the unconditional [Teräväinen, On binary correlations of multiplicative functions, Theorem 1.11](https://doi.org/10.1017/fms.2018.10). That published theorem states that for every fixed \(1/2<\theta_0<1\) a positive lower asymptotic density of integers \(m\) have simultaneously exactly one prime factor \(>m^{\theta_0}\) in \(m\) and exactly one \(>m^{\theta_0}\) in \(m+1\); equivalently both largest prime factors exceed \(m^{\theta_0}\). Apply it at \(t=2m+1\). The integers \(t-1=2m\) and \(t+1=2(m+1)\) then have the same two indicated large prime factors, which are distinct. For a fixed \(\theta<\theta_0\), the positive lower density lets us discard all \(m<\epsilon N\) for some sufficiently small fixed \(\epsilon>0\) and still retain \(\gg_{\theta_0}N\) such \(t\le N\). Their large prime factors exceed \(N^\theta\) for large \(N\), because \(m\ge\epsilon N\). This gives the favorable set required in the proof of §1, possibly on a larger proportional subinterval than \([N/2,N]\); the inventory and actual phase estimates (4)–(6) use the whole prefix and so are unchanged.

Consequently, for every fixed \(0<\epsilon<1\) there is a positive lower density of actual integer exponents on which **no** involutive reduced phase contact (ordinary or native) satisfies

    N^epsilon ≤ d ≤ N^(2−epsilon),   d|t²−1.          (7)

Choose \(1-\epsilon/2<\theta<\theta_0<1\) with \(\theta>1/2\), and \(\beta=\epsilon\) in the preceding count. Then \(\beta>2-2\theta\) and \(N^{2-\epsilon}<N^{2\theta}\); all contacts in (7) would lie in the excluded interval. Since \(d\mid t^2-1\le N^2\) for this specific phase, the remaining HIGH-order sector has \(d>N^{2-\epsilon}\), not arbitrary moderately long order. This is an actual order restriction close to the full quadratic maximum, independent of the numerical residual index or of any upper cutoff on prime height. It gives no restriction for the generic reduced phase where \(t^{-1}\not\equiv t\bmod d\).

## 3. The elementary phase exclusion on the SAME dense exact low-order profile

The elementary version of §1 admits a simultaneous dense-profile statement with both signed shifts \(2^n\pm3\), squarefree reference \(n_0=2\) and \(t=n-n_0\), and in fact any fixed finite menu of the independent pairs and squarefree references for which the same joint profile sieve applies. Use the profile construction in [§12.2 of the high-index contact note](dyadic-reduced-bounded-index-contact-screen.md) with cutoff \(U\to\infty\) in its stated polylogarithmic range. The pinned exponent modulus is \(F=L^{o(1)}\), \(L=\log N\), the full multiplier length \(Y\asymp N/F\), its finite good-sieve product \(P\), and its comparison error \(E\le L^{\eta}\) for any sufficiently small fixed \(\eta>0\) by reducing the profile's upper cutoff constant as needed. The main quantity \(M=YP\) is \(N L^{-o(1)}\). In particular for every fixed \(\varepsilon_0>0\) we can use odd/even Bonferroni cutoffs of order \(O_{\varepsilon_0}(1+\mu)\), with relative truncation tail at most \(\varepsilon_0 P\) in the independence main terms (factorial decay as in the profile proof), and thus full sieve count between \((1\pm\varepsilon_0)M+O(E)\). Increasing the cutoff constant merely requires a smaller fixed upper constant in the allowed range for \(U\) to retain any desired \(\eta\).

For every \(q>N^\theta\) prime, \(q\le C_iN\), we have \(q\nmid F B_i\) and \(q\) is outside the support of the good sieve primes (all at most \(U\)). The condition \(q\mid L_i(t)\) is one AP on the multiplier variable with period \(q\), and every good sieve prime acts bijectively on its free parameter. Thus the **same odd and even Bonferroni counts**, exactly as used for compatible periods coprime to all good sieve primes, give

    #(profile survivors with q|L_i(t))
          = (1+O(epsilon_0)) M/q + O(E).            (8)

We may discard the finitely many \(t\) where a form vanishes or where the fixed large-prime disjointness estimate is not true, which costs \(O(1)\). More precisely the forms on \(1\le t\le N\) have absolute values at most \(C_iN\); if two distinct primes \(>N^\theta\) divided a nonzero value it would exceed that bound. Also the sum over the entire allowed range of \(q\)'s and all such residue classes is legitimate even when \(Y/q<1\), because (8) has the additive error rather than a spurious relative AP asymptotic.

Summing (8) over \(q>N^\theta\) up to \(C_iN\) gives favorable density at least \((1-\varepsilon_0)\log(1/\theta)M-o(M)\) for each form, since the additive errors total \(O(\pi(C_iN)E)=o(M)\) if \(\eta<1\). At the same time the full survivor count is at most \((1+\varepsilon_0)M+O(E)\). By choosing the fixed \(\varepsilon_0>0\) sufficiently small relative to the strict gap in (2), we obtain at least

    [2(1−epsilon_0)log(1/theta)−(1+epsilon_0)+o(1)] M

survivors in the intersection for both forms. This is a fixed positive fraction of \(M\). This counting is on the actual profile rows, not an asserted positive intersection between two unrelated dense sets.

The exceptional ordinary exponent rows (6) are \(O(N^{1-\delta_1})\) for some fixed positive \(\delta_1\) since \(\beta>2-2\theta\), so deleting them on this profile costs \(o(M)\) by \(M=N L^{-o(1)}\). All earlier first-post-plateau and quantified density-zero high-index/semismooth exceptions whose costs are \(o(M)\) can still be deleted (including the appropriate sectors that were proved on the full profile with \(o(M)\) weighted cost). For the first-post-plateau bank of §12.2(54) choose its fixed margin \(0<\delta<1\) and profile error exponent \(\eta<\delta/4\); its weighted and additive losses remain \(o(M)\). The full low-order profile remains exact, counting against the same squarefree seed. This proves simultaneously for the two signed shifts the exclusion (3) for the actual split-phase contacts satisfying (1), on at least \(N L^{-o(1)}\) distinct rows of this exact low-order profile. We do not assert one can additionally delete an arbitrary union of older fixed-fraction rough-index banks: such a union would have to fit inside the displayed positive margin.

For the involutive phase \(d\mid t^2-1\), this gives the elementary order range through \(N^{2\theta}\), including genuine high-order native singletons \(d>N\), on the same dense survivor construction. We have not used a uniform version of Teräväinen's theorem for these growing progressions, so the larger range (7) is only an ordinary positive-density statement. In both cases the condition \(d\mid t^2-1\) is an explicit assumption on the **actual reduced phase**, not a consequence of reducedness alone.

Neither a generic reciprocal-phase relation nor any of the split quadratic conditions is established for unrestricted native square owners. They isolate a concrete actual phase sector; arbitrary reduced/native high-order owners and the fixed-shift squarefree-infinitude problem still remain open.

## 4. A small actual reciprocal mismatch suffices; exact involution is not necessary

The preceding proof has a useful genuine relaxation. Let the actual BASE order be \(d=\operatorname{ord}_p(a)\) at a tame contact \(a^t=b\bmod p\), and define its split-phase defect

    e=d/gcd(d,L_1(t)L_2(t)).                         (9)

The two linear forms are as in §1. There is **no** assumption that \(e\) is fixed, or that \(d\) divides a fixed multiple of their product. For fixed \(\kappa\ge0\) impose only the actual condition \(e\le N^\kappa\) on the prefix. Now replace (2) by

    1/2<theta<exp(−1/2),   2(1−theta+kappa)<beta≤1.   (10)

On the same elementary positive proportion of ordinary exponents as in §1, and the same dense-profile variant as in §3, there is no actual contact satisfying (9)'s bound and the order window \(N^\beta\le d\le N^{2\theta}\). This replaces the exact split-quadratic condition (1) by a small varying order defect. It also includes (1) for any fixed \(K\) by taking an arbitrarily small positive \(\kappa\).

To prove it, note that \(d\mid e L_1(t)L_2(t)\), so (4) becomes \(e_i\mid e L_{3-i}(t)\). If the indicated large prime \(q_{3-i}>N^\theta\) is absent from \(d\), then it is absent from \(e_i\) as well (because \(e_i\mid d\)), and

    e_i ≤ |e L_(3−i)(t)|/q_(3−i) ≪ N^(1−theta+kappa).

Use this enlarged target-order cutoff in the same fixed rational numerator inventory. Counting each actual prime with order \(d\ge N^\beta\) at most \(N/d+1\) times gives the exceptional row count

    O(N^(3−beta−2theta+2kappa)/log N).

This is \(o(N)\) by (10), and in fact a negative power of \(N\) relative to \(N\), hence \(o(M)\) on the same dense profile. If both distinct indicated large primes are present in \(d\), their product forces \(d>N^{2\theta}\) as before. The favorable-set counts in §§1 and 3 make no reference to \(e\) and are unchanged. This proves the relaxed assertion.

For \(L_1(t)=t-1,\ L_2(t)=t+1\), the actual defect (9) has a direct reciprocal interpretation:

    e = ord_p(b^t/a).

Indeed \(b^t/a=a^{t²-1}\bmod p\), so its order is \(d/\gcd(d,t^2-1)\). At a native square owner the same identity and exact order hold modulo \(p^2\), because \(b\) lies in the lifted cyclic subgroup of order \(d\). Thus the condition says that the **actual same-index reciprocal mismatch** \(b^t/a\) has comparatively small multiplicative order, not necessarily that it equals one.

On ordinary exponent rows in this special involutive geometry we may again use the published Teräväinen consequence of §2 for any \(1/2<\theta<1\), taking a slightly larger \(\theta_0\) in his theorem. We obtain the following explicit direct high-order constraint: for any fixed \(\kappa<1/2\) and any fixed \(0<\epsilon<1\), on a positive lower density of integer exponents there is NO actual strict singleton satisfying

    N<d≤N^(2−epsilon),    ord_p(b^t/a)≤N^kappa.       (11)

Choose \(\theta<1\) sufficiently close to one that \(2\theta>2-\epsilon\) and \(2(1-\theta+\kappa)<1\); the genuine singleton count is the previous proof with \(\beta=1\). This holds with no dependence on the prime height or its base residual index. A genuine reduced native square owner in this actual period window, at one of these exponents, must therefore have reciprocal mismatch order \(>N^\kappa\) also modulo \(p^2\). Reducedness alone does not imply a small mismatch; this result places a meaningful additional condition on every actual owner in that sector. More generally the lower endpoint \(N^\beta\) is possible for any \(\beta>2\kappa\) by choosing \(\theta\) sufficiently close to one with the same constraints.

On the same dense profile of §3, the elementary relaxed version is available for any \(\kappa<e^{-1/2}-1/2\) in the genuine singleton case, choosing \(\theta>\kappa+1/2\) within (10). This retains the low-order profile and admissible \(o(M)\) first-lift/high-index deletions as before. It is not a claim that Teräväinen's larger \(\theta\) range applies uniformly to these growing pins.

One may likewise apply the argument to higher-degree actual phase conditions \(d\mid K\prod_{j=1}^r L_j(t)\) when the part of the actual order left over after any chosen two nonproportional linear factors meets (9)'s bound. The theorem concerns this genuinely two-directionally dominant order structure, not arbitrary split higher-degree polynomials. In particular the remaining factors may vary freely subject to the actual residual bound; their numerical polynomial degree alone is not asserted to supply it.

This strengthens the phase/order obstruction without converting generic reducedness into an involutive or low-defect assertion. Unrestricted high native square owners and fixed-shift squarefree infinitude remain open.

## 5. Irreducible polynomial phase relations and a prime-support sieve

For higher-degree phase conditions there is a different useful mechanism. Instead of requiring that two selected linear factors dominate the actual order, suppose most of the BASE order divides the value of a fixed polynomial whose possible prime divisors omit a positive Chebotarev class. This is automatic in a suitable nontrivial cyclotomic component of an actual multiplicative phase cycle. We can count genuine high-order singletons in this sector without a Kummer divisor certificate, without a restriction on the number of small prime directions, and even for extremely large sparse numerical residual indices.

Let \(P(X)\in\mathbb Z[X]\) be a fixed nonconstant polynomial, with positive degree and nonzero leading coefficient. Assume that its root-having primes (primes \(\ell\) outside a fixed finite exceptional set for which \(P(X)\) has a root in \(\mathbb F_\ell\)) have natural Chebotarev density \(\delta_P<1\); in particular this hypothesis holds for every irreducible polynomial of degree at least two over \(\mathbb Q\). Indeed outside the fixed ramified primes and the discriminant/leading primes, having a root is equivalent to Frobenius fixing a root in the finite permutation action of the splitting-field Galois group. For an irreducible polynomial this action is transitive on at least two roots, so the average number of fixed roots equals one by Burnside, while the identity fixes more than one; some group element then has no fixed root. Thus the complement has positive density. The fixed-field Chebotarev theorem and partial summation give the required Mertens product for root-lacking primes:

    sum_(ell≤x, P has no root mod ell) 1/ell
           = (1−delta_P) loglog x + O_P(1).           (12)

For an irreducible polynomial this follows directly from the usual fixed-field effective prime-count asymptotic (any possible exceptional zero for this FIXED field contributes an integrable error); no field varies with \(N\). A reducible polynomial with a rational linear factor does not meet this hypothesis, and even one without a linear factor need not meet it, so we do not assume it merely on degree grounds.

At an actual tame contact \(a^t=b\bmod p\) as in §1, let \(d=\operatorname{ord}_p(a)\), \(k=(p-1)/d\) and define the actual polynomial-phase defect

    u=d/gcd(d,P(t)),      s=d/u.

We may discard the finitely many integer zeros \(P(t)=0\). Thus \(s\mid P(t)\), and every prime dividing \(s\) outside the fixed exceptional set must be a root-HAVING prime of \(P\). Notice that this is a genuine arithmetic condition on the actual phase \(t\) relative to its order \(d\); no independent sampling of orders is assumed.

Fix \(L=\log N\), \(D=N L^B\) with \(B\ge0\), and let \(\mathcal I_N\) be any finite numerical index class with inventory

    sum_(k∈I_N) G(k)^2 ≤ L^(nu+o(1)),
    G(k)=k/phi(k),

as in §15 of the high-index contact note. Let \(V_N\ge1\) be a numerical defect bound with

    1+log V_N ≤ L^(omega+o(1)),     0≤omega<1.         (13)

This permits bounded or arbitrary polylogarithmic defects when \(\omega=0\), and for instance \(V_N=\exp(L^\omega)\) otherwise. Consider the actual true singleton sector

    N<d≤D,   k∈I_N,   u≤V_N.                          (14)

The number of affected actual exponent rows through \(N\) is at most

    N L^(B+nu+omega−2+delta_P+o(1)).                 (15)

In the genuine near-long variant \(d\ge N L^{-\sigma}\) with fixed \(\sigma\ge0\), the exponent in (15) increases by \(\sigma\). In particular any strict negative exponent is a density-one exclusion, and can be deleted from the SAME dense survivor rows of the previous high-index note if those are being used. This has no number-of-prime-factors restriction on \(d\) or \(s\).

**Proof.** For each numerical \(u\le V_N\), \(k\in\mathcal I_N\), the potential prime is on the linear form

    p=k u s+1,   1≤s≤X=D/u.

Uniformly in \(u\), by (13) we have \(\log X=(1+o(1))L\). Every actual prime in (14), or the near-long version, satisfies \(p\ge d\ge N L^{-\sigma}\). Thus it cannot itself be one of the small sieve primes \(\ell\le X^{1/100}\), irrespective of the magnitude of the coefficient \(ku\).

Use the dimension-two upper fundamental lemma exactly as in §15: for each prime \(\ell\le X^{1/100}\) not dividing \(2ku\) or the fixed finite polynomial exceptional support, exclude the unique zero of the prime form \(ku s+1\). At a root-LACKING prime of \(P\), exclude also \(s\equiv0\bmod\ell\), since \(s\mid P(t)\) at any actual candidate. The roots are distinct. Actual interval residue counts have error bounded by \(2^{\omega(r)}\) at squarefree modulus \(r\), with the same negligible level-\(X^{1/4}\) error sum as §15, uniformly in the linear coefficient. Ordinary Mertens for the one-root exclusions and (12) for the additional root give an upper sieve product of order at most
\((\log X)^{-1-(1-\delta_P)}\).
Omitting primes dividing \(ku\) costs at most \(O_P(G(ku)^2)\) by the convergent ratio between the omitted two-root local factors and the square of the one-root inverse factor, and omitting the fixed exceptional support costs only a constant. Consequently the actual candidate count per \(u,k\) is bounded by

    O_P( D G(ku)^2 / [u L^(2−delta_P)] ).

Use \(G(ku)\le G(k)G(u)\) and sum. The elementary squarefree-divisor expansion used in (65) gives \(\sum_{u\le V_N}G(u)^2/u\ll1+\log V_N\), so the sum over \(u,k\) is at most the right-hand side of (15). Every candidate prime with an actual contact has its single residue class modulo the actual \(d\); it hits at most one row in the block if \(d>N\), and at most \(O(L^\sigma+1)\) in the near-long variant. The candidate count therefore gives the stated actual row count. Neither phase independence nor knowledge of the first-hit distribution has been assumed.

If one uses the dense profile of §12.2 and wishes to bound the actual COMPRESSED period \(d/gcd(d,F)\) rather than \(d\), the displayed cutoff \(D\) may be applied to that period with the same fixed strict exponent gap. Indeed \(F=L^{o(1)}\) so the original period bound becomes \(N L^{B+o(1)}\), which merely changes the \(o(1)\) in (15). Likewise a defect condition on that compressed period implies the original defect bound up to a factor at most \(F\): the gcd of the larger period \(d\) with \(P(t)\) contains the gcd of the smaller period, and hence the original defect is at most \(F\) times the compressed defect. Its logarithmic cap still has form (13), also when \(\omega=0\). The true singleton (or actual near-long) requirement continues to refer to \(d\), not to pretending that a shorter compressed period can only hit once.

**Actual cyclotomic phase cycles.** Take \(P=\Phi_m\), for any fixed integer \(m\ge3\). Outside primes dividing \(m\), a root of \(\Phi_m\) exists precisely when \(\ell\equiv1\bmod m\), so \(\delta_P=1/\varphi(m)\). If the actual exponent phase satisfies \(d\mid\Phi_m(t)\), then \(t^m\equiv1\bmod d\) and \(\gcd(t,d)=1\) (as \(\Phi_m(0)=1\)). In particular it is a genuinely reduced cycle phase. Modulo a native owner prime square the same phase identities hold in the actual group of order \(d\). Two especially concrete cases are:

- \(d\mid\Phi_3(t)=t^2+t+1\). Then the actual contact \(a^t=b\) sits in a directed cycle of three FIXED rational bases
  \(a^t=b,\ b^t=(ab)^{-1},\ ((ab)^{-1})^t=a\pmod p\).
  Indeed \(a^{t^2+t+1}=1\), and substitution of the actual phase gives the last two identities. The same cycle is valid modulo \(p^2\) at a native square contact.
- \(d\mid\Phi_4(t)=t^2+1\). Then \(b^t=a^{-1}\pmod p\) (and modulo \(p^2\) at a native owner), the negative reciprocal phase. This differs from the split involutive sector \(t^2-1\) in §§2–4; it forces every odd prime divisor of \(d\) to be \(1\bmod4\).

In the cycle sector true singleton contacts with \(d\le N L^B\) and \(k\) from a numerical inventory exponent \(\nu\) are negligible whenever \(B+\nu+\omega<2-1/\varphi(m)\), even allowing the actual polynomial-phase defect \(u=d/\gcd(d,\Phi_m(t))\) in the range (13). For unrestricted numerical \(k\le(\log p)^A\), the inventory exponent is \(\nu=A\) since such candidates with \(d\le D\) have \(\log p\le2L\), and \(\sum_{k\le X}G(k)^2\ll X\) as before. Thus in the \(m=3,4\) cases we can for instance take any \(1<A<3/2\) with a strict margin for \(B,\omega\), including prime base indices with no small Kummer divisor. For a fixed prime-support index class of size \(r\) and \(k\le\exp(L^\mu)\), we may take \(\nu=\mu r\), allowing the much higher sparse residual indices discussed in §15. These improvements follow from the actual polynomial phase condition rather than a separate prior assumption on the small prime directions of \(d\).

One must not replace \(\Phi_m(t)\) by \(t^m-1\) in this sieve without further work: a linear component \(t-1\) may supply arbitrarily many prime factors of the actual \(d\), completely removing the root-support saving. The polynomial defect explicitly measures the actual residual away from the designated irreducible cyclotomic component. Neither this specific cycle component nor a small polynomial-phase defect is claimed for an arbitrary reduced phase. This is an additional actual high-order sector and not a fixed-shift squarefree-infinitude theorem.

### 5.1. A macroscopic polynomial-supported component

The upper bound has a useful variant without the logarithmic defect cap (13). Instead assume the actual polynomial-supported part \(s=\gcd(d,P(t))\) satisfies \(s\ge N^\eta\) for some fixed \(\eta>0\); all other bounds are unchanged. For every pair \((u,k)\) to be counted there must then be \(u\le D/N^\eta\), and \(X=D/u\ge N^\eta\). The proof of (15) applies with \(\log X\ge\eta L\), so its uniform per-pair bound is still \(O_{P,\eta}(D G(ku)^2/[uL^{2-\delta_P}])\). Sum over this enlarged defect class using

    sum_(u≤D/N^eta) G(u)^2/u << 1+log D << L.

The result is (15) with \(\omega=1\), namely at most \(N L^{B+\nu-1+\delta_P+o(1)}\) affected true singleton rows. The near-long bound incurs a further \(L^\sigma\) as before. In particular a strict logarithmic power saving still holds when \(B+\nu<1-\delta_P\) (or \(B+\nu+\sigma<1-\delta_P\), respectively), even with a defect as large as an arbitrary fixed power \(N^\kappa\), \(0\le\kappa<1\), since for true singletons \(s=d/u>N^{1-\kappa}\). In each case the same dense profile consequence holds for actual periods with this strict exponent margin; for near-long periods, a fixed \(\kappa<1\) still gives a macroscopic component \(s\ge N^\eta\) with any \(0<\eta<1-\kappa\).

## 6. Negative reciprocal mismatch can be screened at polynomial height without an index inventory

There is a different arithmetic argument in the specific negative reciprocal sector \(P(t)=t^2+1\), requiring neither the numerical index restriction nor the restriction \(d\le N L^B\) in §5. It relies on a large-prime result for this fixed quadratic.

Alexandru Pascadi, *Large sieve inequalities for exceptional Maass forms and the greatest prime factor of \(n^2+1\)*, Forum of Mathematics, Pi 14 (2026), [DOI 10.1017/fmp.2026.10025](https://doi.org/10.1017/fmp.2026.10025), Theorem 1.1 and especially its proof in §§6.1, 6.3, gives the weighted estimate described in §6.1:
\[
 \sum_{t\asymp X}\sum_{\substack{q\mid t^2+1\\q>X^{1.3}\\q\ \mathrm{prime}}}\log q
 \gg X\log X.
\]
Here one may restrict to a fixed smooth interval supported in \((X,2X)\) by the actual strict margin in (6.20) and the final computation. The weighted estimate, rather than just the theorem's conclusion for infinitely many integers, is what we use. More explicitly, the Chebyshev total of the large-prime sum \(S(x)\) is \(X_{\rm wt}\log x+O(x)\) in the paper's notation, where \(X_{\rm wt}\asymp x\) is the mass of the fixed nonnegative smooth weight. The final sieve computation bounds the portion up to the slightly larger exponent \(1.30008\) by \((1-\varepsilon)X_{\rm wt}\log x\) for some fixed \(\varepsilon>0\), via (6.20). Dyadic partition boundary factors are absorbed by the strict gap between \(1.3\) and \(1.30008\). Their difference gives the displayed estimate for rows \(X<t\le2X\) after dropping the bounded nonnegative weights. Thus, since each such row contributes at most \(\log(t^2+1)\ll\log X\), there are \(\gg X\) rows in \((X,2X]\) with a prime \(q\mid t^2+1\) satisfying \(q>X^{1.3}\). No claim of uniformity in a growing arithmetic progression is needed or made here.

Fix constants \(0\le\kappa<0.3\), \(0<\alpha<0.3\), and \(0.7+\kappa<\beta\le1\). At an actual contact \(a^t=b\bmod p\) let \(d=\operatorname{ord}_p(a)\), and define the actual negative reciprocal mismatch order
\[
 u=\operatorname{ord}_p(b^t a)
   =\frac d{\gcd(d,t^2+1)}.
\]
The equality follows by substituting the actual contact into \(b^t a=a^{t^2+1}\). Then for a positive proportion of rows \(X<t\le2X\), simultaneously for every actual contact prime \(p\), it is impossible to have
\[
 X^\beta\le d\le X^{1+\alpha},\qquad u\le X^\kappa. \tag{19}
\]

Indeed choose any of the rows supplied by Pascadi's bound. As \(q>X^{1.3}>X^{1+\alpha}\), \(q\nmid d\), and hence
\[
 s=\gcd(d,t^2+1)\mid(t^2+1)/q,\qquad
 d=u s\le X^\kappa(4X^2+1)/X^{1.3}
 \ll X^{0.7+\kappa}.
\]
This contradicts the lower bound in (19) for sufficiently large \(X\). The argument excludes all possible actual order primes in this sector on the very same rows; it does not need to count, truncate or model the primes \(p\) themselves. For native square contacts as defined in §1 the lifted subgroup has order \(d\) and the same mismatch identity holds modulo \(p^2\). Thus (19) excludes those contacts as well, even though there is no cap on \(p\) or its index \(k\).

For example, for every fixed \(0<\varepsilon<0.3\), there is an ordinary positive lower density of exponent rows \(t\) on which one has no genuine negative reciprocal contact with actual base order \(t<d\le t^{1.3-\varepsilon}\), even allowing mismatch order \(u\le t^{0.3-\varepsilon}\). To deduce the row form from (19), take \(\alpha=0.3-\varepsilon/2\), \(\kappa=0.3-\varepsilon/2\), and any \(\beta\) between \(0.7+\kappa\) and \(1\), and absorb factors \(2\) and the fixed powers of \(2\) for \(X<t\le2X\). Positive lower density follows by applying the dyadic lower bound in the last full dyadic interval, or directly with \(X=Y/2\) to each sufficiently large prefix \([1,Y]\).

The argument applies with the same elementary deduction to any fixed quadratic \(P\) for which one already knows a positive-proportion largest-prime bound \(q>X^{1+\lambda}\) with a fixed \(\lambda>0\), replacing \(0.3\) by \(\lambda\) and \(0.7\) by \(1-\lambda\). We invoke the published quantitative input only for \(t^2+1\) here. Nothing ensures that these special positive-proportion rows intersect another separately constructed positive-proportion screen, or that arbitrary actual reduced/native contacts have a small negative reciprocal mismatch. No fixed-shift squarefree recurrence follows from this sector alone.

## 7. Full phase cycles with a linear/nonlinear split

### 7.1. Full prime-length cycles without requiring an irreducible-component phase

The macroscopic-component condition in §5.1 is in fact automatic, outside a power-saving set of high-order rows, in a useful mixed linear/nonlinear case. Fix a nonconstant integral linear form \(A(t)=A_0+B t\) and a fixed polynomial \(C(t)\) satisfying the root-support hypothesis (12) with density \(\delta_C<1\). Suppose the actual full phase defect satisfies
\[
 e=d/\gcd(d,A(t)C(t))\le N^\kappa,\qquad 0\le\kappa<1/2,
\]
where \(t\le N\) and \(d>N\) (or \(d\ge N L^{-\sigma}\) in the near-long case). The upper period cutoff \(d\le D=N L^B\) and index inventory from §5 may also be imposed, but are not needed for the following first step.

Let \(s_C=\gcd(d,C(t))\), and \(g=a^{A_0}b^B\), a fixed rational whose absolute value is not one by the original independence assumption. We have
\[
 \operatorname{ord}_p(g)=d/\gcd(d,A(t))\quad\hbox{and}\quad
 d/\gcd(d,A(t))\mid e\,s_C.
\]
The second assertion follows at every prime by comparing valuations: if \(v(d)=D_0,\ v(A(t))=A_1,\ v(C(t))=C_1\), then \(\max(D_0-A_1,0)\le\max(D_0-A_1-C_1,0)+\min(D_0,C_1)\). Ignore the fixed polynomial zeros. Fix \(0<\eta<1/2-\kappa\). If \(s_C<N^\eta\), the exact order of \(g\) is at most \(N^{\kappa+\eta}\). Every such actual prime \(p\ge d\) divides the nonzero integer product of the numerators of \(g^j-1\) for \(1\le j\le N^{\kappa+\eta}\); its log height is \(O_g(N^{2(\kappa+\eta)})\). Hence there are only \(O_g(N^{2(\kappa+\eta)}/L)\) candidate primes \(p\ge N L^{-\sigma}\), and each actual prime hits at most \(O(L^\sigma+1)\) rows. The resulting power-saving row count is negligible on both ordinary and the earlier dense-profile rows.

On all remaining actual contacts the polynomial-supported component \(s_C\ge N^\eta\) is macroscopic, and §5.1 applies with polynomial \(C\), regardless of the possible large actual component from \(A\). With the stated period and index bounds, therefore, there are only \(o(N)\) affected true singleton rows when \(B+\nu<1-\delta_C\), and likewise for the near-long rows if \(B+\nu+\sigma<1-\delta_C\). Both exclusions have strict logarithmic power savings and hence transfer to the same dense profile. The argument did not assume that the full order is supported on the nonlinear factor.

In particular, for an odd prime integer \(r\), take \(A(t)=t-1\) and \(C(t)=\Phi_r(t)\). This treats the actual full prime-length cycle phase \(t^r\equiv1\bmod d\), or even the small global defect \(e=d/\gcd(d,t^r-1)\le N^\kappa\) for any fixed \(\kappa<1/2\). The numerical-index exclusion threshold is \(B+\nu<1-1/(r-1)\) (with the further \(\sigma\) cost for near-long rows). Thus the full cycle phase need not lie inside the individual cyclotomic component; in this sector the macroscopic part is forced by the actual independent fixed-rational ratio order. The same result holds for native lifted contacts by the exact lifted subgroup identification. No assertion is made that a generic reduced phase has such a bounded cycle or defect.

### 7.2. Two linear factors and a nonlinear component, including full fourth cycles

There is a positive-proportion analog when the full phase relation contains two distinct linear factors rather than just one. Use the independent nonconstant affine forms \(L_1,L_2\) of §1 and the fixed polynomial \(C\) of §7, and consider the actual full-phase defect

    e=d/gcd(d,L1(t)L2(t)C(t)) ≤ N^kappa.

Fix \(0\le\kappa<\exp(-1/2)-1/2\). Fix small \(\eta>0\) with \(\kappa+\eta<\exp(-1/2)-1/2\). If \(s_C=\gcd(d,C(t))<N^\eta\), local valuation comparison as in §7 gives

    d/gcd(d,L1(t)L2(t)) | e s_C,

so the actual split phase has defect at most \(N^{\kappa+\eta}\). Choose \(\theta<\exp(-1/2)\) with \(\theta>1/2+\kappa+\eta\) and \(\beta<1\) with \(\beta>2(1-\theta+\kappa+\eta)\). The §4 split-defect screen gives a positive fraction of the ordinary rows, or of the SAME dense-profile rows of §3, on which no such actual low-\(s_C\) contact has base order \(N^\beta\le d\le N^{2\theta}\). In particular this covers all actual near-long orders \(N L^{-\sigma}\le d\le N L^B\) with fixed \(B,\sigma\ge0\), for large \(N\).

For the complementary branch \(s_C\ge N^\eta\), §5.1 with polynomial \(C\) and the same numerical-index inventory gives a quantified density-zero row set whenever \(B+\nu+\sigma<1-\delta_C\). This is negligible even on the SAME dense profile. Subtracting it from the preceding positive-proportion rows proves actual avoidance of the FULL phase sector, including its allowed defect, on a positive fraction of these rows.

In the special ordinary (not growing-profile) case \(L_1(t)=t-1,L_2(t)=t+1\), the stronger Teräväinen input from §2 permits \(\theta\) arbitrarily close to one. Thus the allowed global defect exponent can be any fixed \(\kappa<1/2\). Taking \(C(t)=t^2+1=\Phi_4(t)\), this screens the full fourth-cycle sector, with global defect order

    d/gcd(d,t^4−1) ≤ N^kappa,

on a positive fraction of ordinary rows for \(\kappa<1/2\), \(B+\nu+\sigma<1/2\); and on a positive fraction of the dense-profile rows for \(\kappa<\exp(-1/2)-1/2\) with the same logarithmic budget. In particular we need neither the exact negative reciprocal phase nor a prescribed macroscopic part of the actual order in \(\Phi_4(t)\). At native contacts these conditions and deductions hold in the actual lifted cyclic subgroup. Again the full bounded cycle is itself a specific actual phase condition, not an automatic consequence of reducedness.

## 8. Macroscopic split-phase support: include or omit the large linear primes

The previous split-defect bounds can be substantially strengthened for actual near-long and moderately superlinear base orders by using the large prime factors in the opposite direction. Keep the two fixed linear forms of §1, and let \(q_i>N^\theta\) be their distinct large prime factors on the same favorable rows constructed there (or in §2 or §3).

Suppose only that an actual contact has base order \(N^\beta\le d\le N^\Lambda\), with \(0<\beta\le1\), and assume
\[
 \theta>\Lambda-\beta/2.
\]
If \(q_i\mid d\) for even one of these two primes, then the fixed rational \(g_i=a^{A_i}b^{B_i}\), whose absolute value is different from one, has actual order
\[
 \operatorname{ord}_p(g_i)=d/\gcd(d,L_i(t))
       \le d/q_i\le N^{\Lambda-\theta}.
\]
The numerator-product inventory used in §1 now bounds the number of possible primes \(p\ge N^\beta\) by \(O(N^{2(\Lambda-\theta)}/\log N)\) when \(\Lambda\ge\theta\); otherwise inclusion is already impossible. Each prime has at most \(N^{1-\beta}+1\) actual rows. Thus the set of rows having any such inclusion has cardinality
\[
 O(N^{1-\beta+2(\Lambda-\theta)}/\log N)=o(N)
\]
with a strict polynomial saving. It is also negligible on the dense profile of §3. The estimate requires no polynomial-phase or defect condition and is uniform in the choices of the actual prime, order, and residue index.

Remove these exceptional rows. On every remaining favorable row, for EVERY actual contact in this order range, neither \(q_1\) nor \(q_2\) divides \(d\). Consequently its actual split-phase supported component is bounded:
\[
 \gcd(d,L_1(t)L_2(t))
     \mid L_1(t)L_2(t)/(q_1q_2),\qquad
 \gcd(d,L_1(t)L_2(t))\ll N^{2(1-\theta)}.             \tag{20}
\]
Here divisibility can be interpreted using absolute values; both removed primes are distinct and do not divide the actual order. This directly controls the size of the actual polynomial-supported part without assuming any defect bound.

For example, suppose the actual split- or global-phase defect is \(u=d/\gcd(d,L_1(t)L_2(t))\). If \(u\le N^\kappa\) and
\[
 2(1-\theta)+\kappa<\beta,\qquad
 \Lambda-\beta/2<\theta ,
\]
then (20) contradicts \(d=u\gcd(d,L_1L_2)\ge N^\beta\).

**Consequences.**

1. For actual near-long periods \(N L^{-\sigma}\le d\le N L^B\) with fixed \(B,\sigma\), the same proof works whenever \(\theta>1/2\): the ratio-order inventory is \(N^{2(1-\theta)+o(1)}\) and the multiplicity is only \(O(L^\sigma+1)\). Taking \(\theta\) arbitrarily close to \(\exp(-1/2)\) in §1 or §3, the permissible actual split-defect bound now becomes \(u\le N^\kappa\) for any fixed \(\kappa<2\exp(-1/2)-1\), improving the dense-profile defect threshold \(\exp(-1/2)-1/2\) in §4. The order-support estimate (20) itself holds on the same positive fraction of rows, without any defect assumption.
2. In the involutive case \(L_1=t-1,L_2=t+1\), the ordinary positive-proportion Teräväinen input from §2 permits any fixed \(\theta<1\). Thus for any fixed \(\epsilon>0\) and \(0<\alpha<1/2\), there are at least \(cN\) ordinary rows \(c'N<t\le N\), for fixed positive constants \(c,c'\), on which every actual contact with \(N\le d\le N^{1+\alpha}\) satisfies \(\gcd(d,t^2-1)\le N^\epsilon\). Choose \(\theta\) close enough to one that both \(\theta>1/2+\alpha\) and \(2(1-\theta)<\epsilon\); fixed constants are absorbed in the strict exponent margin. Equivalently, for every fixed \(\kappa<1\) this entire order sector has no actual same-index reciprocal mismatch order \(u=\operatorname{ord}_p(b^t/a)\le N^\kappa\), on a suitable ordinary positive fraction of rows. This allows a mismatch as large as essentially the full scale of the true singleton threshold while imposing NO index or prime-height bound. It trades the upper endpoint of §4 (which approached \(N^2\)) for the much larger permitted mismatch at near-long and moderately superlinear orders. The same facts hold for the lifted native subgroup. No simultaneous growing-progression version of Teräväinen is claimed.
3. The mixed two-linear/nonlinear full-phase result of §7.2 improves correspondingly. If \(s_C=\gcd(d,C(t))<N^\eta\) and the full defect \(e\le N^\kappa\), the split defect is at most \(e s_C\le N^{\kappa+\eta}\). Use the near-long result of item 1 or item 2 in this branch; the macroscopic branch still uses §5.1 and the same strict density-zero estimate \(B+\nu+\sigma<1-\delta_C\). Hence the full fourth-cycle sector \(d/\gcd(d,t^4-1)\le N^\kappa\) admits \(\kappa<1\) on ordinary positive-proportion rows and \(\kappa<2\exp(-1/2)-1\) on the same dense-profile rows, whenever \(B+\nu+\sigma<1/2\). Likewise the general two-affine-form mixed sector uses the latter defect threshold, with \(C\)'s corresponding root-support density budget.

The other high-order contacts need not have a macroscopic split-phase supported component. Neither this direct component bound nor its consequences prove fixed-shift squarefree infinitude.

**Single-linear factor variant.** The inclusion argument also works for a single fixed affine form \(A(t)\). For any fixed \(1/2<\theta<1\), the Mertens residue-class count in §1 (or its dense-profile version §3) supplies a proportion \(\log(1/\theta)+o(1)>0\) of ordinary rows with a prime \(q>N^\theta\) dividing \(A(t)\), and a positive fraction of the SAME dense-profile rows by taking their Bonferroni tolerance sufficiently small. No intersection of different large-prime events is needed. For near-long orders, the inclusion \(q\mid d\) is negligible by the same numerator-product argument. Thus on the resulting positive fraction of rows every actual near-long contact has \(\gcd(d,A(t))\ll N^{1-\theta}\).

Apply this with the mixed linear/nonlinear setup of §7.1 and any fixed global defect exponent \(0\le\kappa<1\). Choose \(\theta>\max(1/2,\kappa)\). Since \(d\mid e\,\gcd(d,A(t)C(t))\) and \(\gcd(d,A C)\mid\gcd(d,A)\gcd(d,C)\) (by valuations), an actual contact with \(e\le N^\kappa\) and \(d\ge N L^{-\sigma}\) must have
\[
 \gcd(d,C(t))\ge d/[e\,\gcd(d,A(t))]
      \gg N^{\theta-\kappa} L^{-\sigma}.
\]
It therefore has a macroscopic nonlinear component, and §5.1 counts away all such near-long contacts, with strict density-zero cost, if \(B+\nu+\sigma<1-\delta_C\). This gives a positive fraction of ordinary rows or of the SAME dense-profile rows avoiding the full odd prime-cycle defect sector for any \(\kappa<1\), including \(1/2\le\kappa<1\). The previous §7.1 remains stronger in its density conclusion when \(\kappa<1/2\): almost all rows in place of the present positive fraction.

**A direct reduction of arbitrary nonreduced contacts.** In this single-linear argument take \(A(t)=t\), so the fixed ratio is simply \(b\), and the supported component is the actual drop \(h=\gcd(d,t)\). For any fixed \(0<\alpha<1/2\) and \(\epsilon>0\), choose \(\theta>\max(1/2+\alpha,1-\epsilon)\) with \(\theta<1\). On a positive fraction of ordinary rows, or of the SAME dense-profile rows, with a prime \(q>N^\theta\) dividing \(t\), any actual contact with \(N\le d\le N^{1+\alpha}\) and \(q\mid d\) has target order \(\operatorname{ord}_p(b)=d/h\le N^{1+\alpha-\theta}\). Its candidate bank is negligible by the fixed-target numerator product, exactly as in the proof of (20) with \(\beta=1\) and \(\Lambda=1+\alpha\). After its removal, every such actual contact has \(h\mid t/q<N^{1-\theta}<N^\epsilon\). The near-long lower bound \(d\ge N L^{-\sigma}\) also works, since it only introduces a polylogarithmic multiplicity. This is an unconditional restriction on the actual drop of ALL contacts in the stated order range on these rows, without assuming any algebraic phase polynomial.

There is also a quantitative subpower version. Fix \(0<\zeta<1\), and let \(H=\exp(L^\zeta)\). For sufficiently large \(N\), count rows with a prime \(q>N/H\) dividing \(t\) on \(N/2<t\le N\). The events for distinct such primes are disjoint, and the ordinary row count, by residue classes and the fixed-field effective Mertens estimate for rational primes, is
\[
 (N/2)\sum_{N/H<q\le N,\ q\ {\rm prime}}1/q+O(N/L)
   \sim (N/2)L^{\zeta-1}.
\]
Indeed \(\log\log N-\log\log(N/H)=-\log(1-L^{\zeta-1})\sim L^{\zeta-1}\), and the classical prime number theorem error after partial summation is negligible on this interval. On the dense profile of §3 the analogous lower count is \(\gg M L^{\zeta-1}\) by Bonferroni rounding: each such \(q\) is coprime to the pin and all good sieve primes; choose the profile's small constant so that its additive error \(E\le L^\delta\) for some fixed \(\delta<\zeta/2\). The total rounding error is then \(O(N E/L)=o(M L^{\zeta-1})\) since \(M=N L^{-o(1)}\); disjointness again justifies summing the individual residue classes. The positive-relative main factor follows by choosing fixed Bonferroni tolerance less than \(1/2\), as in §3.

If such a large prime \(q\) divides an actual base order \(N L^{-\sigma}\le d\le N^{1+\alpha}\), \(0<\alpha<1/2\), the target order is at most \(d/q\le N^\alpha H=N^{\alpha+o(1)}\). The fixed-target numerator inventory and the actual row multiplicity therefore give only \(N^{2\alpha+o(1)}\) affected rows, negligible even compared with \(M L^{\zeta-1}\). On the remaining \(\gg N L^{\zeta-1}\) ordinary rows, or \(\gg M L^{\zeta-1}\) dense-profile rows, every actual contact in this order range thus satisfies
\[
             h=\gcd(d,t)\le H=\exp(L^\zeta).
\]
The lifted native contacts obey the same bound. The subpower-support conclusion and ordinary/dense row counts are unconditional. In the shrinking-fraction variant we may only delete additional exceptional banks of size \(o(M L^{\zeta-1})\) (not arbitrary earlier \(o(M)\) banks). These conclusions do not themselves exclude small nontrivial \(h\), or the reduced \(h=1\) branch.
