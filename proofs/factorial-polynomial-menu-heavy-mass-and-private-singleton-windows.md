# Heavy exterior-prime mass for arbitrary polynomial-shift menus and actual singleton privacy at root-X width

1 January 2027. Unconditional extension of the [selected-heavy-row theorem](factorial-heavy-row-exterior-prime-mass-tail.md) and [offset improvement](factorial-heavy-row-offset-constant.md). Uniform over all signed polynomial-height labels, not only a fixed shift. Actual exact-once private high mass below is conditional on the stated original singleton profile, not on abc and not a singleton exclusion.

## 1. Selected polynomial-menu incidence

Fix B>0. A label is (n,c), X≤n≤2X integer, 0<|c|≤(2X)^B, with positive n!+c for large X. Let
    M_r(n,c;Y)=Σ_{X<q≤Y, q prime, q^r|n!+c} log q
for integer r≥1. No need to omit primes dividing c. The additional prime support at q≤X costs at most log|c|=O_B(log X), since q≤n dividing n!+c must divide c.

Take any K selected labels with pairwise distinct normalized shifts c/n!. Order them by nondecreasing physical row, with arbitrary tie ordering. For labels (i,c_i),(j,c_j), i≤j, any prime q shared at depth r satisfies
    q^r | c_j−R c_i ≠0,    R=j!/i!,
simply by subtracting R(i!+c_i) from j!+c_j. No need for q∤c_i. The marker log height at most
    (j−i+B)log(2X)+log2
also holds for same-row pairs (R=1). Distinct normalized shifts ensure nonzero.

Partition the selected-order list into blocks of at most s labels, with one offset modulo s as in the checked offset addendum. The first occurrence of each prime in each block costs at most (K/s+2)θ(Y) overall, where θ(Y)=Σ_{q≤Y}log q. Subsequent shared occurrences charge a preceding occurrence pair, each pair using at most (1/r)log|marker| log prime mass. Average the pair-gap term over the s offsets: for each consecutive selected gap g_i≥0, the expected coefficient of g_i in within-block pair distances is at most (s²−1)/6, including partial end blocks. Their gaps telescope to n_K−n_1≤X. The additional pair constant B log(2X)+log2 contributes at most K(s−1)(B log(2X)+log2)/(2r) for EACH offset, because a group of u≤s labels has u(u−1)/2≤u(s−1)/2 pairs. Therefore some deterministic offset gives the exact selected-label bound

    Σ_selected M_r
    ≤ (K/s+2)θ(Y) + (s²−1) X log(2X)/(6r)
       + K(s−1)(B log(2X)+log2)/(2r).                         (1)

This applies also when K exceeds X by arbitrarily many same-row shifts.

## 2. Heavy-tail count uniform across all polynomial shifts

Call a label heavy if M_r≥η X log X, and take any set of K heavy normalized-distinct labels. Put Z=θ(Y)/(η X log X). If Z<1 there are no heavy labels. Otherwise choose s=ceil(3Z/2). Divide (1) to give

    K(1−Z/s−(s−1)(B log(2X)+log2)/(2rη X log X))
       ≤ 2Z +(s²−1)log(2X)/(6rη log X).

In particular if (Z+1)/(rη X)=o(1), then
    K <<_B Z + (Z+1)^2/(rη),
and when Z→∞ the leading coefficient of Z² is (9/8+o(1))/(rη), since s/Z→3/2 and 1−Z/s→1/3. The condition holds uniformly, for example, Y≪X^(3/2)log X, η≫X^(−1/4) with η X^(1/4)→∞, fixed r≥1 (and also moving r≥1). Thus the previous quadratic heavy-tail exponents remain valid for ALL polynomial shift labels selected simultaneously. To count actual labels rather than normalized classes, every normalized value can occur at O_B(1) rows, at most one label per physical row: equal normalized c/n! at distance h imply factorial ratio at least X^h, at most (2X)^B since shifts are nonzero integers. Hence choose a heavy representative per normalized class and multiply the bound by a constant O_B(1). The sharp 9/8 coefficient pertains to normalized-distinct counting, while the all-label density/height exponents are unchanged.

## 3. Direct original high simple-cofactor privacy in root-X windows

Fix A>0 with A<5/4, Y=X^A, and choose η=X^(−δ) for sufficiently small δ>0 so 2A−2+3δ<1/2 and δ<1/4. If Y≤X the small exterior mass is trivially zero; otherwise θ(Y)≪Y, and the preceding bound for r=1 shows at most
    O_B(X^(2A−2+3δ)/(log X)^2 + X^(A−1+δ)/log X + X^δ)
heavy actual labels in [X,2X], with analogous bounds in [2X,4X] if needed. This is o(√X). Thus all but o(X) integer starts x∈[X,2X] have no heavy label for ANY 0<|c|≤n^B throughout [x,x+H], H=floor(h√(X/m)), with fixed m≥1 and fixed h>0, by the union bound (H+1) times the bad-label count. In this statement thresholds X,η X log X are held fixed when extending to [2X,4X]; running the same incidence inequality with dyad baseline 2X and proportion adjusted by constants leaves all exponents unchanged, while q between X and 2X dividing late rows lies in c and costs O_B(log X). Thus every label in the enlarged selected windows has small exterior prime logmass ≤η Xlog X, for all but negligible starts.

Take any menu of at most m labels per row in a good window, with distinct normalized shifts. Suppose a selected ACTUAL label has an isolated exact exterior square owner p>n, p²||n!+c, and no other repeated exterior primes. Small primes ≤n dividing n!+c all divide c and have total full valuation logmass O_B(log X) except potentially an unusually high matching valuation v_q(n!)=v_q(c), but for q≤X/log³X the factorial margin excludes equality, and for the remaining primes dividing c the next paragraph uses only the true exterior simple mass assumption. Precisely require that the total logmass of actual valuation-one prime factors above its row index is at least (η0−o(1)) X log X for fixed η0>0. This holds for fixed c and moderate p with log p=o(nlogn), normalized cofactor (n!/|c|+sign c)/p² squarefree and positive, taking η0=1. It also holds whenever the actual exterior simple product itself has that lower height, for arbitrary polynomial shifts; no bound on the small-prime full multiplicities is required beyond this explicit condition.

Discard all prime factors ≤Y, costing at most η XlogX+O_B(logX) in exterior simple log weight, by good-window nonheaviness. Discard all primes shared with any other selected label; their total cost at a selected row i is at most
    m log(3X) Σ_(j=x)^(x+H)|j−i|+O_B(m(H+1)log X)
    ≤ (h²/2+o(1)) X log X.
The exact determinant above supplies this bound even with signed moving shifts and repeated primes anywhere in other rows. Consequently the chosen actual label has genuinely private valuation-one prime mass ABOVE Y of at least
    (η0−h²/2−o(1)) X log X.
For any h<sqrt(2η0) this is positive. It holds simultaneously at every eligible actual singleton label in the selected menu, relative to the ENTIRE selected block including any non-singleton labels. In particular fixed shift moderate singleton gives order-√X windows all of whose actual eligible rows have globally private true simple primes exceeding X^(5/4−ε), on density-one starts, with no abc assumption.

More generally Y=o(X^(3/2)log X): choose η→0 sufficiently slowly that the all-label heavy count is o(X), by §2 quadratic bound. Averaging bad-label occurrences over starts shows for all but o(X) starts the number of physical rows containing any bad label in a root-X window is o(H). Thus the same private logmass conclusion holds at every eligible row except those o(H) bad rows, still private against every other selected label (bad labels may remain in the menu for the gcd bound).

These are consequences of explicit assumptions on actual original exterior simple mass; they do not assert that an exact singleton occurs, that every repeated prime is moderate, nor that any original fixed-shift row is squarefree. Earlier effective-ABC private simple mass results do not supply this unconditional profile-based uniform polynomial-menu heavy tail, and are not invoked.
