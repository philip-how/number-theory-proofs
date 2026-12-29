
# Summably thin native-coordinate exclusions give a linear strict-singleton demand

*AI-assisted partial theorem, 29 December 2026. The result is about actual fixed shifted powers and a conditional native-square-contact inventory. It strengthens the near-linear-exponent ordinary-owner demand in [the conditional survivor sieve](dyadic-conditional-survivor-sieve-native-cover.md), §6, under a different native-coordinate hypothesis. The result is not an unconditional fixed-shift squarefree-infinitude theorem.*

Fix integers \(a\ge2\), \(c\ne0\), with \(\gcd(a,c)=1\), and write \(F(n)=a^n+c\) for positive exponents. Omit any finitely many rows with \(F(n)=0\). Suppose \(n_0\ge1\) is a squarefree seed, meaning \(|F(n_0)|\) is a nonzero squarefree integer. We may prescribe any fixed exponent progression through \(n_0\); denote its step by \(H_0\ge1\).

An odd prime \(p\nmid a\) is ordinary to \(a\) when \(s_a(p)=v_p(a^{p-1}-1)=1\), and native (for this note) when \(s_a(p)\ge2\). Count only actual square-contact primes, i.e. those satisfying \(p^2\mid F(n)\) for at least one positive exponent \(n\). Denote the distinct native square-contact count up to height \(X\) by \(Z(X)\). If a prime divides \(a\) or \(c\), it cannot divide a row, by coprimality. The prime \(2\) is handled by the finite anchor.

For a native square-contact prime \(p\), set \(d_p=\operatorname{ord}_p(a)\). Since \(s_a(p)\ge2\), its true square period is exactly \(d_p\). Its square hits form precisely one residue class \(n\equiv r_p\bmod d_p\). Every such square class, viewed relative to the seed, is nonzero: \(r_p-n_0\not\equiv0\bmod d_p\).

## 1. Coordinate-summability hypothesis and the individual result

Choose a fixed integer \(P_0\ge3\) and a fixed positive integer \(H\) divisible by \(H_0\), with all prime factors at most \(P_0\). Require that \(H\) freeze the seed's avoidance of \(2^2\) and of every ordinary prime square \(p^2\) for \(p\le P_0\). Such a period can always be constructed after taking \(P_0\) at least the largest prime factor of \(H_0\): for \(p\nmid a\), use \(\operatorname{ord}_{p^2}(a)\mid p(p-1)\) (at 2 use its order modulo 4), and no condition is needed for primes dividing \(a\). Enlarging \(H\) by these periods introduces no prime factor above \(P_0\). Additional native classes can be frozen if their periods or off-phase cylinders permit this; we will not need to freeze all native primes.

Use the actual exponent rows \(n=n_0+H t\), \(t\ge1\). For a native square-contact prime \(p\), ignore it if it has no hits on these rows. Otherwise its actual parameter hits form a single residue class
\[
        t\equiv r'_p\bmod s_p,\qquad s_p=d_p/\gcd(d_p,H).
\]
This class excludes \(0\) since the seed is squarefree, and hence \(s_p>1\).

For each such remaining native owner, select one prime \(\ell_p\) dividing \(s_p\) on whose prime-power component the parameter phase is nonzero. More precisely, put \(e_p=v_{\ell_p}(r'_p)+1\), choosing any integer representative of the phase at that prime, so \(e_p\le v_{\ell_p}(s_p)\). Enlarge its forbidden class to the cylinder
\[
        t\equiv r'_p\bmod \ell_p^{e_p}.
\]
The enlarged cylinder still avoids \(0\), and contains every actual hit of this prime in the parameter progression. The choice can depend arbitrarily on the actual prime's contact phase.

For each prime \(\ell\), let \(D_\ell\subseteq\mathbb Z_\ell\) be the union of the selected cylinders at \(\ell\), and denote its Haar measure by \(\sigma_\ell\). Put \(\rho_\ell=1-\sigma_\ell\). The following is the **coordinate-summability hypothesis** for this fixed anchor:

    sigma_ell < 1 for every ell;
    sum_ell sigma_ell < infinity;
    p rho_p > 1 for every ordinary p>P0.                 (1)

An empty union has measure zero. The last condition is automatic for sufficiently large \(p\) given summability; it is stated explicitly to avoid a possible incompatibility at one of the finitely many small unfrozen ordinary primes. No condition of this kind is needed for native or otherwise inactive primes, or for \(p\le P_0\) already frozen.

Assume (1) and also the actual count condition
\[
                            Z(X)=o(\log X).               \tag{2}
\]
Then there is a constant \(\kappa>0\) and a constant \(\delta_*>0\) such that for all sufficiently large \(N\), at least \(\delta_*N\) of the actual rows \(n=n_0+Ht\), \(1\le t\le N\), avoid **every native square owner**, as well as every ordinary prime square with \(p\le\kappa N\log N\). The constants may depend on the fixed anchor and the native cylinder assignment. No condition is imposed on the ordinary square owners above this cutoff.

Consequently, if \(F(n)\) is nonsquarefree for all sufficiently large \(n\) in the prescribed progression through \(n_0\), then for all large \(N\) there are \(\gg N\) **distinct genuine ordinary square owners**
\[
             p>\kappa N\log N,
\]
each hitting an actual exponent \(n\le n_0+HN\) in that progression and each having true square period \(p\,\operatorname{ord}_p(a)>n_0+HN\) for large \(N\). They are strict singletons in the full positive-exponent prefix through \(n_0+HN\), not just in the selected progression. Each independently recurs at every arbitrarily high prime power in that same progression by ordinary lifting. Equivalently the individual ordinary square-contact prime bank in the progression has count \(\gg\log X\) through height \(X\), with this lower bound already supplied by primes \(p\gg \log X\log\log X\).

In particular if the distinct ordinary square-contact count in the progression is \(o(\log X)\) along an unbounded sequence of heights, under (1)–(2) the fixed family has infinitely many entirely squarefree values in the progression. Neither the count premises nor (1) are asserted unconditionally for arbitrary independent \(a,c\).

## 2. Positive joint local measure after conditioning on native coordinates

Use normalized Haar measure on \(\widehat{\mathbb Z}=\prod_\ell\mathbb Z_\ell\) for the integer parameter \(t\). Condition on avoiding every coordinate union \(D_\ell\). Since each \(\rho_\ell>0\) and \(\sum_\ell(1-\rho_\ell)<\infty\), this event has positive measure
\[
                    C_{\mathrm{nat}}=\prod_\ell\rho_\ell>0.
\]
Its conditional law is the product, over primes \(\ell\), of Haar measure on \(\mathbb Z_\ell\setminus D_\ell\) individually normalized. This follows first for a finite product of coordinate events and then for all coordinates by their decreasing intersection and the positive convergent product. Thus each conditional coordinate is independent of the others; no independence between original native owner classes has been presumed.

For an ordinary square-contact prime \(p>P_0\), the true square period on the original exponent is \(p d\), \(d=\operatorname{ord}_p(a)\mid p-1\). Since \(p\nmid H\), any compatible contact on the anchor has compressed period
\[
                       p\,d/\gcd(d,H).
\]
The tame part \(d/\gcd(d,H)\) has all prime factors strictly less than \(p\). Once the lower-prime coordinates have been fixed, either the tame condition fails and there is no square hit, or there is exactly one forbidden residue of the parameter modulo \(p\). This is the standard ordinary wild-lifting coordinate, using \(\operatorname{ord}_{p^2}(a)=p d\).

Process ordinary primes \(p>P_0\) in increasing order under the coordinate-conditioned product law. All earlier restrictions involve only primes less than \(p\), because their own tame factors divide \(q-1\) and their wild factor is \(q<p\). Thus the conditional distribution at the current coordinate remains its independently normalized allowed law. The Haar measure of a residue modulo \(p\) inside that allowed set is at most \(1/p\) before normalization, so its conditional probability is at most \(1/(p\rho_p)\). Even allowing the lower-prime coordinates to choose which residue is forbidden cannot increase this upper bound. By (1) a positive fraction remains at this step. Therefore the Haar measure \(\delta(Y)\) of the event avoiding **all assigned native cylinders**, and ordinary square contacts with \(p\le Y\), satisfies
\[
 \delta(Y)\ge C_{\mathrm{nat}}\prod_{\substack{P_0<p\le Y\\p\ {\rm ordinary}}}
                             \left(1-\frac{1}{p\rho_p}\right)
          \gg_{\rm fixed\ data}\frac1{\log Y}.             \tag{3}
\]
To justify the last comparison, summability gives \(\rho_p\to1\). For sufficiently large primes the difference between
\(\log(1-1/(p\rho_p))\) and \(\log(1-1/p)\) is bounded in absolute value by \(O(\sigma_p/p)\), whose sum converges. All finitely many remaining factors in (3) are strictly positive by (1). Hence the product is bounded below by a positive constant times the Mertens product over all primes (including nonordinary primes in that comparison can only decrease the lower bound).

On adding more ordinary exclusions, the loss in the **unconditioned** Haar measure from primes \(p>Y\) is at most
\[
 R_H(Y)=H\sum_{p>Y,\,p\nmid a}\frac1{p\operatorname{ord}_p(a)}
                         \ll_{a,H}\frac1{\sqrt Y\log Y}.    \tag{4}
\]
Indeed the single compatible compressed square class has density at most \(H/(p d)\). The elementary dyadic sum bound is proved in [fixed exponential menu ordinary sieve, §4](fixed-exponential-menu-ordinary-square-sieve.md): primes \(p\in(X,2X]\) of order at most \(D\) divide \(\prod_{j\le D}(a^j-1)\), of logarithmic size \(O_a(D^2)\), and the complementary estimate uses the prime count \(O(X/\log X)\); the dyadic summation gives (4). We use only the unweighted tail with the fixed \(H\). It holds independently of the native conditioning.

The events defining \(\delta(Y)\) decrease as \(Y\) increases. Their limit \(\delta=\lim_Y\delta(Y)\), the joint avoidance measure of all native cylinders and all ordinary contacts, obeys \(0\le\delta(Y)-\delta\le R_H(Y)\) by the finite union bound followed by monotone convergence. Comparing (3) and (4) at a sufficiently large **fixed** \(Y\) proves
\[
                              \delta>0.                    \tag{5}
\]
This does not yet assert the same density for actual integer rows with unbounded moduli.

## 3. Transfer of the native union to actual rows and linear-log ordinary cutoff

Let \(\mathcal F\) be a fixed finite list of selected native cylinders from the global assignment. Write \(D_{\ell,\mathcal F}\) for the corresponding finite union at each \(\ell\), with density \(\sigma_{\ell,\mathcal F}\). By approximating the union at each prime, then using summability over primes, for any fixed \(\epsilon>0\) we may choose \(\mathcal F\) so that
\[
              \sum_\ell(\sigma_\ell-\sigma_{\ell,\mathcal F})
                       <\epsilon.                          \tag{6}
\]
For instance enumerate all owners and take an increasing finite prefix. For each \(\ell\), the indicator of its finite union increases pointwise to that of \(D_\ell\); monotone convergence at that prime and summability of the full densities give (6).

Fix \(Y\) large, independent of \(N\), with \(R_H(Y)<\epsilon\). Among \(1\le t\le N\), first retain those avoiding the finite list \(\mathcal F\) and ordinary contacts for \(p\le Y\). These conditions are periodic with a fixed finite modulus, and their Haar measure is at least \(\delta\) because they are weaker than the full local avoidance event. Thus at least \(\delta N-O_{\mathcal F,Y,H}(1)\) integer parameters survive.

For the actual rows in this prefix there is a fixed \(C_0>0\) such that every prime square owner is at most \(\exp(C_0 N)\), since \(n\le n_0+HN\) and \(p^2\le|F(n)|\). For each \(\ell\), form \(D_\ell(N)\) from \(\mathcal F\) together with all assigned native cylinders of compatible owners \(p\le\exp(C_0N)\). This is a finite union, contained in \(D_\ell\) and containing \(D_{\ell,\mathcal F}\). Prime-power residue cylinders for one prime are nested or disjoint; deleting the contained cylinders leaves a disjoint union, with at most one class per originating cylinder. Hence for integer parameters in \([1,N]\),
\[
 \#\{t\in D_\ell(N)\setminus D_{\ell,\mathcal F}\}
   =N\bigl(\mu_\ell(D_\ell(N))-\sigma_{\ell,\mathcal F}\bigr)
       +O(m_\ell(N)+m_{\ell,\mathcal F}),                 \tag{7}
\]
where \(m_\ell(N)\), \(m_{\ell,\mathcal F}\) are the corresponding counts of originating cylinders (before deleting contained ones). Here “\(t\in D\)” means the embedded integer lies in the stated \(\ell\)-adic cylinder union. To verify (7), count each disjoint residue class with an additive \(O(1)\) rounding error, and subtract the count for the smaller union, which is contained in the larger. This remains valid for arbitrarily large prime-power moduli or if a newly included larger cylinder contains earlier ones; no relative rounding or uniform distribution in long progressions is presumed.

All surviving parameters from the previous finite screen avoid \(D_{\ell,\mathcal F}\) for every \(\ell\). By the union bound, summing the upper version of (7), the additional losses from all the relevant actual native owners are at most
\[
           \epsilon N+O\bigl(Z(\exp(C_0N))+|\mathcal F|\bigr)
                         =\epsilon N+o(N),              \tag{8}
\]
using (6) and (2). The count in the error is the number of actual eligible native primes, not the sum of their moduli. In particular this argument also allows nested or overlapping cylinders with repeated assignments; it is the small density of the one-coordinate union differences, not an assumed sum of the densities of all separate native contact classes, that is essential. At this stage every surviving actual row is free of native square owners of any height.

Finally take \(K(N)=\kappa N\log N\) for a fixed small \(\kappa>0\). Each compatible ordinary square-owner class for \(Y<p\le K(N)\) removes at most \(NH/(p d_p)+1\) integer parameters (its actual compressed period is at least \(p d_p/H\)). The total further loss is bounded by
\[
              NR_H(Y)+\pi(K(N))
                   \le\epsilon N+(\kappa+o(1))N
\]
by (4) and the prime number theorem. Choose \(\epsilon\) and \(\kappa\) each smaller than \(\delta/8\). Combining the three estimates leaves at least \(\delta N/2\) genuine parameters for all sufficiently large \(N\), proving the first conclusion of §1.

Under eventual nonsquarefreeness, each of these late rows has some ordinary square owner with \(p>K(N)\). Since \(a\) and \(c\) are fixed, such a prime is at most \(\exp(C_0N)\), and its true square period is \(p d_p\ge p>K(N)>n_0+HN\) for large \(N\). In particular it cannot hit any other positive exponent in this prefix. Choosing one actual owner per surviving row therefore gives \(\gg N\) distinct ordinary primes. Also for all large \(N\) these primes do not divide \(H\); the tame-plus-wild period lifting by \(p\) at every higher depth then supplies arbitrarily high contacts in the same fixed progression, using a step that preserves that progression at the current depth but whose relative \(p\)-exponent increases by one. More explicitly, at depth \(j\ge2\), from a contact in the progression, its whole class modulo \(\operatorname{lcm}(H,p^{j-1}d_p)\) stays there; the next depth has exactly one of its \(p\) lifts. Exact depth \(j\) is also attained by each other lift. The chosen prime is therefore an individual unbounded-contact prime in the progression. Take \(N\) comparable to \(\log X\) and sufficiently small in terms of \(C_0\), so every such owner is at most \(X\). This proves the claimed linear-log lower bound from genuine strict singletons.

## 4. A simpler order-support sufficient condition

There is a useful way to verify the coordinate hypothesis without already selecting an anchor. For the original seed \(n_0\), put
\[
                 b=-c/a^{n_0}\in\mathbb Q^\times.
\]
At a native square-contact prime \(p\) with phase \(r_p\bmod d_p\) we have \(a^{r_p-n_0}=b\bmod p\), so
\[
        \tau_p=\operatorname{ord}_p(b)
                   =\frac{d_p}{\gcd(d_p,r_p-n_0)}.
\]
Since square hits are precisely the tame class for a native owner and the seed is squarefree, \(\tau_p>1\). Define \(q_p=P^+(\tau_p)\), the largest prime factor of this actual target order. Selecting the \(q_p\)-coordinate in the original shifted parameter \(n-n_0\) gives a forbidden cylinder at that prime of density
\[
           q_p^{-1-v_{q_p}(r_p-n_0)}\le 1/q_p,           \tag{9}
\]
because \(v_{q_p}(r_p-n_0)<v_{q_p}(d_p)\).

Suppose the actual native square bank satisfies the explicit summability condition
\[
                    \sum_{p\ {\rm native\ square\ contact}}1/q_p<\infty.
                                                                  \tag{10}
\]
This alone implies (1) on an appropriate fixed anchor. Choose \(K\ge3\), including all prime factors of \(H_0\), sufficiently large that the sum in (10) over \(q_p>K\) is below \(1/4\). There are only finitely many assigned primes \(p\) with \(q_p\le K\), since each contributes at least \(1/K\) to (10). For each of these finitely many primes impose the single prime-power divisibility
\(q_p^{\,1+v_{q_p}(r_p-n_0)}\mid H\).
It forces parameter \(n-n_0=Ht\) to miss that nonzero cylinder, hence avoids its native square class altogether. This uses only the assigned cylinder's modulus, not the full order \(d_p\). Also make \(H\) a multiple of \(H_0\) and the square periods for \(2\) and ordinary primes \(p\le K\), as in §1. Every prime factor of this \(H\) is at most \(K\).

For the other compatible native primes, \(q_p>K\) is coprime to \(H\), so substitution \(n-n_0=Ht\) permutes the \(q_p\)-adic residue digits. The assigned cylinder in \(t\) is still nonzero and has exactly the density in (9). Indeed if the original square phase is attained then \(Ht\equiv r_p-n_0\bmod d_p\), and the chosen prime power of \(q_p\) is unchanged under compression since \(q_p\nmid H\). Consequently the total of the \(\sigma_\ell\) is bounded by the selected tail sum \(<1/4\); the assigned support at \(\ell\le K\) is empty, and all \(\rho_\ell>3/4\). Taking \(P_0=K\) proves every assertion of (1), without any circular need to enlarge the anchor by new large prime factors. This is why freezing only the offending **coordinate** powers, rather than the complete native periods, matters.

Combining (10) with (2) therefore gives the individual strict-singleton result of §1. One simple sufficient situation for both hypotheses is
\[
 Z(X)=O((\log X)^\alpha),\qquad
 q_p\ge(\log p)^\eta\ \text{for all sufficiently large native square contacts},
 \qquad 0\le\alpha<1,\quad \eta>\alpha.
\]
Indeed (2) follows immediately and partial summation (or dyadic blocks in \(\log p\)) gives convergence of \(\sum_p(\log p)^{-\eta}\) from this count. To check via dyadic blocks, at \(2^j\le\log p<2^{j+1}\) the count is \(O(2^{\alpha(j+1)})\) and each summand is at most \(2^{-\eta j}\), giving a convergent geometric series. In particular a finite native square bank is an immediate special case of (2) and (10).

For an odd positive shift \(c>1\) of base \(2\), every actual native square contact is a **common** Wieferich prime for bases \(2,c\), since raising \(2^n\equiv-c\bmod p^2\) to \(p-1\) gives \(c^{p-1}\equiv1\bmod p^2\). Thus in particular for \(c=3\) the count assumption can be supplied by a suitably sparse full common-Wieferich prime count, and the finite-common-Wieferich case supplies both assumptions immediately. No conjectural upper bound for that set is asserted, and (10) is a condition on genuine actual target orders at the relevant contacts. The general coordinate-union hypothesis (1) is also useful when (10) fails due to many duplicated or nested cylinders; it is their union measures rather than the sum over owners that enters the proof.

These conclusions give a conditional individual obstruction to eventual nonsquarefreeness and quantify a genuinely large ordinary-unbounded-contact requirement if a native coordinate bank is summably thin. An arbitrary native bank can fail (1) or (10) by concentrating in fixed small prime-power directions, and arbitrary high ordinary singleton owners remain possible. Neither named fixed-shift case of Erdős #1102 is unconditionally resolved.

## 5. A complexity variant and a stronger strict-singleton demand with no native-count assumption

First, the count condition (2) can be replaced throughout §§1–3 by a potentially weaker coordinate-complexity condition. For each \(X\), take the unions of assigned cylinders contributed by compatible native owners \(p\le X\), and at each coordinate keep only the distinct minimal disjoint cylinders representing that union (delete duplicates and contained cylinders). Let \(M_{\rm cyl}(X)\) denote their total count over the coordinates. It suffices that \(M_{\rm cyl}(X)=o(\log X)\). Indeed in §3 the minimal-cylinder count after adjoining the fixed finite prefix is at most \(M_{\rm cyl}(\exp(C_0N))+|\mathcal F|\); the rounding estimate (7) can use these minimal counts instead of the number of originating owners. This changes (8) to the same bound with \(M_{\rm cyl}\) in place of \(Z\). Thus a large actual native bank is harmless for that argument if the coordinate projection unions have small enough finite complexity.

There is also a stronger alternative that assumes **only** the coordinate measure condition (1), and makes no assumption on the count or complexity of the actual native bank. It cannot clear every native square owner, but it forces the remaining ones to have genuine singleton periods on a positive fraction of rows, as follows.

**Theorem.** Under (1), for each fixed \(0<\alpha<1/2\), there exist constants \(\kappa,\delta_1>0\) such that for all sufficiently large \(N\) there are at least \(\delta_1N\) actual parameters \(1\le t\le N\) on which:

* every ordinary square owner has \(p>\kappa N\log N\);
* every native square owner either has \(d_p>N^{1+\alpha}\), or its assigned cylinder has exponent \(e_p=1\) and coordinate prime \(\ell_p>(H+1)N\).

In particular every remaining square owner is a strict singleton in the full positive-exponent prefix through \(n_0+HN\). For the second native alternative this is because \(d_p\ge s_p\ge \ell_p>(H+1)N>n_0+HN\), and the square period is \(d_p\). For the first it follows directly for large \(N\). Hence, if the fixed family is eventually nonsquarefree even just in the specified progression, there are \(\gg N\) distinct individually actual strict-singleton square-contact primes through \(n_0+HN\), and therefore \(\gg\log X\) distinct such primes up to height \(X\) for all large \(X\), with either the native or ordinary type or a mixture. In particular:

* if the actual ordinary square-contact count is \(o(\log X)\) along an unbounded height sequence, the actual native bank on that sequence has \(\gg\log X\) distinct primes that are strict singletons in exponent prefixes of size comparable to \(\log X\), with the indicated period and coordinate alternative;
* if, instead, the native count is \(o(\log X)\), this yields the same linear-log lower bound in the ordinary direction as §1 (there are then \(\gg N\) ordinary strict singletons), as expected.

These are individual owner-pressure implications under (1), without any global native-bank count restriction. If both actual square-contact counts are \(o(\log X)\) along the same height sequence, the assumed eventual failure in the progression is impossible. The claims do not rule out a large mixed singleton bank.

**Proof.** Fix any \(0<\beta<1/2\), choose \(2\beta<\gamma<1\), and take
\[
       \max(1/2+\alpha,\,1-\beta)<\theta<1 .
\]
This choice is possible since \(\alpha,\beta<1/2\) and \(\beta>0\). We will count parameters having a prime factor \(Q>N^\theta\), necessarily unique because \(t\le N\). The argument uses only ordinary prime factors of the integer parameter \(t\); \(Q\) is not a hypothesized square owner.

As in §§2–3, let \(\delta>0\) be the full joint local measure obtained under (1), irrespective of actual native count. Put \(c_\theta=\log(1/\theta)>0\). Take a sufficiently small fixed \(\epsilon>0\), choose the finite native prefix \(\mathcal F\) to satisfy (6), and choose the fixed ordinary cutoff \(Y\) with \(R_H(Y)<\epsilon\). Their joint finite screen has density \(\delta_{\mathcal F,Y}\ge\delta\) and a fixed modulus \(D_0\) in the parameter \(t\). For sufficiently large \(N\), every \(Q>N^\theta\) is coprime to \(D_0\). The actual count in the screen with \(Q\mid t\) is \(\delta_{\mathcal F,Y}N/Q+O_{D_0}(1)\) by CRT (summing the fixed allowed classes modulo \(D_0\)). These events over primes \(N^\theta<Q\le N\) are disjoint. Therefore by Mertens and \(\pi(N)=O(N/\log N)\), the screen contains
\[
            (c_\theta\delta_{\mathcal F,Y}+o(1))N
                         \ge (c_\theta\delta+o(1))N            \tag{11}
\]
rows with such a prime factor \(Q\).

We next remove certain native cylinders on that screen **without** reference to the actual native count. Recall that every assigned cylinder is of the form \(t\equiv a_0 \ell^h\bmod\ell^{h+1}\) with \(a_0\not\equiv0\bmod\ell\), so at any fixed \(\ell\) it specifies the exact valuation \(v_\ell(t)=h\) and the first nonzero digit. Distinct such cylinders at one coordinate are disjoint, unless identical. In particular the total density summed over every assigned cylinder not already represented in \(\mathcal F\), after discarding duplicates, is precisely \(\sum_\ell(\sigma_\ell-\sigma_{\ell,\mathcal F})<\epsilon\). Equivalently one can use the disjoint minimal-union representation; this first-nonzero-digit structure ensures no subtraction difficulty.

Remove first all such remaining **exponent-one cylinders** with coordinate \(q\le(H+1)N\). There are finitely many distinct ones at these coordinates. A cylinder of modulus \(q\) hits at most \(N/q+1\le(H+2)N/q\) integers \(t\le N\). Summing their densities gives total losses at most \((H+2)\epsilon N\).

For exponent at least two, remove all remaining cylinders with coordinate \(q\le N^\beta\). For those with modulus \(q^e\le N^\gamma\), the total number of distinct cylinders is at most \(N^\gamma \sum_\ell\sigma_\ell\), since each has density at least \(N^{-\gamma}\) and the densities at each coordinate add. Their rounding therefore costs \(o(N)\); their tail main mass is at most \(\epsilon N\). For the others, \(q^e>N^\gamma\), and an actual parameter in the cylinder is divisible by \(q^{e-1}>N^\gamma/q\). For each fixed \(q\le N^\beta\), the union of all such conditions is contained in divisibility by the smallest such power of \(q\), so the number of hits in \([1,N]\) is at most \(qN^{1-\gamma}\). Summing even over all integers \(q\le N^\beta\) costs \(O(N^{1-\gamma+2\beta})=o(N)\). Thus this entire removal is bounded by \(\epsilon N+o(N)\), irrespective of the count or height of any actual native primes.

Remove ordinary contacts for \(Y<p\le\kappa N\log N\) as in §3, costing at most \(\epsilon N+(\kappa+o(1))N\) for a sufficiently small fixed \(\kappa>0\). Choose \(\epsilon,\kappa\) small enough relative to \(c_\theta\delta\) and the fixed factor \(H+2\). A fixed positive proportion of (11) remains. Every native owner at a remaining row therefore either has \(e_p=1,\ q_p>(H+1)N\), or \(e_p\ge2,\ q_p>N^\beta\), where now \(q_p=\ell_p\) denotes its actually assigned coordinate, not necessarily the largest target-order prime.

We will delete a final density-zero exception on these same parameter rows. Put \(b=-c/a^{n_0}\), whose absolute value is not one by the original coprimality and \(n_0\ge1\). At any actual native contact \(a^{Ht}=b\bmod p\), the exact order of \(b\) is
\[
          \tau_p=d_p/\gcd(d_p,Ht).
\]
Suppose the large prime factor \(Q>N^\theta\) of \(t\) divides \(d_p\), and \(d_p\le N^{1+\alpha}\). Then \(\tau_p\le d_p/Q\). In a dyadic order block \(D/2<d_p\le D\) with \(D\ge Q>N^\theta\), every such candidate prime divides the nonzero integer product of the numerators of \(b^j-1\) for \(1\le j\le D/N^\theta\). Their total logarithmic height is \(O_b((D/N^\theta)^2)\), and \(p\ge d_p+1>N^\theta\) gives only
\[
                   O_b(D^2/[N^{2\theta}\log N])
\]
candidate primes in the block. This uses only the actual contact and fixed rational target, not any prime-height cutoff. Each actual native square owner in the block has parameter period \(d_p/\gcd(d_p,H)\ge d_p/H\); it can hit at most \(O_H(N/D+1)\) parameter rows. Summing over dyadic blocks up to \(N\) and then up to \(O(N^{1+\alpha})\) gives a total row cost
\[
       O_{a,b,H}(N^{2-2\theta}+N^{2+2\alpha-2\theta})=o(N),
\]
where the logarithmic denominator can be dropped and the block sums are geometric. This discards every possible inclusion \(Q\mid d_p\) for the stated moderate-order range; no native bank count bound was used.

On any of the remaining rows, every actual native \(d_p\le N^{1+\alpha}\) has \(Q\nmid d_p\), whence
\[
                  \gcd(d_p,Ht)\le Ht/Q\le H N^{1-\theta}.
\]
If its residual assigned cylinder had \(e_p\ge2,\ q_p>N^\beta\), then its exact first-nonzero-digit description would imply \(q_p\mid t\), and \(q_p\mid s_p\mid d_p\). Thus \(q_p\mid\gcd(d_p,Ht)\), contradicting \(q_p>N^\beta>H N^{1-\theta}\) for sufficiently large \(N\). The only possible native contacts in the moderate-order range therefore have exponent-one assigned cylinder and \(q_p>(H+1)N\). All other native contacts have \(d_p>N^{1+\alpha}\). This establishes the asserted alternatives on at least a fixed positive fraction of the parameter rows (11).

The distinct-prime demand and its height conversion follow by choosing one actual square owner per sufficiently late survivor, observing that every chosen owner has true full square period greater than the full prefix, and using \(p\le\exp(C_0N)\). In the mixed case the sum of the two type counts is at least the survivor count; if one type has \(o(\log X)\) primes through the corresponding large heights, the other supplies a positive proportion of these distinct strict singletons. This proves the theorem.

In particular the order-support summability condition (10) by itself supplies the local hypothesis for this mixed strict-singleton theorem, regardless of the size of the complete native bank. For the assignment in §4 the coordinate \(q_p\) of each residual native owner is the indicated largest prime factor of its fixed-target order, so the moderate-order alternative has this explicit prime-direction interpretation. The large-period alternative and the ordinary high-prime alternative still allow uncontrolled actual singleton owners. Neither alternative is claimed impossible.

### 5.1. Superlinear period gain from the same coordinate tail

The native alternative in §5 admits a further growing period gain without any new hypothesis. Let
\[
                  S_N=\sum_{q>N,\ q\ {\rm prime}}\sigma_q,
\]
which tends to zero by (1), and choose any \(B(N)\to\infty\) such that \(B(N)\le N^\alpha\) and \(B(N)S_N\to0\). This is always possible, for example by taking a sufficiently slowly growing function bounded above by \(\min(N^\alpha,S_N^{-1/2})\) (interpret the latter as infinite when \(S_N=0\)).

After the proof of §5, also eliminate all assigned exponent-one cylinders whose coordinate prime \(q\) lies in
\[
                       (H+1)N<q\le N B(N).
\]
Each such distinct cylinder hits at most one positive parameter \(t\le N\). Its density is \(1/q\ge1/[N B(N)]\), so their total number is at most \(N B(N) S_N=o(N)\), by summing their densities at each coordinate; duplicates do not count twice. The additional deletion therefore preserves a positive fraction of the same actual rows. Every remaining native owner with \(d_p\le N^{1+\alpha}\) has an exponent-one assigned cylinder with \(q>NB(N)\), and so \(d_p\ge q>NB(N)\). Every other native owner already has \(d_p>N^{1+\alpha}\ge NB(N)\). Consequently the true native square period satisfies \(d_p/N\to\infty\) uniformly among all native square owners of these survivor rows, with the explicit lower bound \(NB(N)\). In the moderate-order branch, the assigned coordinate itself exceeds \(NB(N)\).

If in addition the known coordinate tail has \(S_N=O(N^{-\eta})\) for a fixed \(\eta>0\), one may take \(B(N)=N^\xi\) for any \(0<\xi<\min(\alpha,\eta)\), giving a fixed superlinear period gain. This conclusion is about actual remaining owner periods and still permits both kinds of arbitrarily large singleton witnesses. It is independent of any actual native-prime count hypothesis.
