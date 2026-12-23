# Logarithmic density of the fixed dyadic squarefree rows

*AI-assisted partial result, 23 December 2026. This applies the classical Davenport--Erdős theorem on sets of multiples to the exact LTE description of the true base-two square owners. The result isolates the density obstruction in the actual Wieferich rank set. In particular no unconditional positivity is claimed.*

For \(s\ge0\), let
\[
 \mathcal F_s=\{m\ge1:m\text{ odd and }2^{2^s m}+1\text{ squarefree}\}.
\]
A relative density is normalized by the odd integers: natural density denominators are the number of positive odds at most \(X\), and logarithmic density denominators are \(\sum_{m\le X,\ m\text{ odd}}1/m\sim\tfrac12\log X\).

For any odd prime \(p\) with \(\operatorname{ord}_p(2)=2^{s+1}d_p\), \(d_p\) odd, call it Wieferich if \(p^2\mid2^{p-1}-1\). Define sets of distinct odd bad moduli
\[
 \mathcal W_s=\{d_p:p\text{ Wieferich of this color}\},
 \qquad
 \mathcal O_s=\{p d_p:p\text{ ordinary of this color}\}.
\]
For a set of odd moduli \(B\), write \(F(B)\) for the set of positive odd integers divisible by none of them.

**Theorem.** All of \(F(\mathcal W_s),F(\mathcal O_s)\), and the actual \(\mathcal F_s\) have a relative logarithmic density, equal to their respective relative **upper** natural densities. Write these logarithmic densities \(W_s,A_s,L_s\), respectively. Then \(A_s\) is also a relative natural density, and
\[
       0<A_s\le1,\qquad
       A_s=1-O(2^{-s}\log(s+2)),
       \qquad
       \boxed{A_s W_s\le L_s\le W_s}.
       \tag{1}
\]
In particular, for every fixed color, positive logarithmic density (equivalently positive upper natural density) of the true squarefree rows is **equivalent** to that of the Wieferich-only avoidance set.

Moreover the set \(\{n\ge1:2^n+1\text{ squarefree}\}\) has logarithmic density and upper natural density equal to the series
\[
                   \sum_{s\ge0}2^{-s-1}L_s .
                   \tag{2}
\]
No equality with a lower or ordinary natural density is asserted for the Wieferich-only or squarefree sets unless separately established.

## 1. Exact residue description

As in the [ordinary-square density note](fermat-ordinary-owner-brun-titchmarsh-density.md), LTE gives the exact square-owner criterion for odd \(m\):
\[
 p^2\mid 2^{2^s m}+1
 \iff
 \begin{cases}
  d_p\mid m &\text{if \(p\) is Wieferich of color \(s\)},\\
  p d_p\mid m &\text{if \(p\) is ordinary of color \(s\)}.
 \end{cases}
\]
Primes of other order colors do not divide the row at all. Thus
\[
                   \mathcal F_s=F(\mathcal W_s\cup\mathcal O_s).
                   \tag{3}
\]
In particular \(1\in\mathcal W_s\) exactly when the Fermat seed \(2^{2^s}+1\) is nonsquarefree; in this case the entire color is nonsquarefree.

## 2. The logarithmic-density reduction

The classical [Davenport--Erdős theorem](https://www.renyi.hu/~p_erdos/1936-04.pdf), §2 and Theorem 1 (or their elementary 1951 proof), states that a set of positive multiples of any set of positive integers has logarithmic density equal to its lower natural density and equal to the increasing limit of the ordinary densities of its finite partial unions. By taking complements, a set of integers avoiding all such divisibilities has logarithmic density equal to its upper natural density and equal to the decreasing limit of its finite avoidance densities. To restrict to odd integers, add 2 to the forbidden list, apply this theorem among all positive integers, and multiply all three densities by 2. Thus the relative logarithmic density of \(F(B)\) always exists and is
\[
                 \mu(B):=\lim_{T\to\infty}\mu(B\cap[1,T]),
                 \tag{4}
\]
where the right-hand densities are finite periodic computations among odd integers.

For any two finite odd-modulus lists \(B,C\), the independent prime-power valuation coordinates in a uniform odd residue modulo the least common multiple make both avoidance events decreasing. The product-measure association bound proves
\[
       \mu(B\cup C)\ge\mu(B)\mu(C).
       \tag{5}
\]
Here association for decreasing functions of independent ordered variables follows by induction from the one-variable covariance identity \(2\operatorname{Cov}(f(X),g(X))=\mathbb E[(f(X)-f(X'))(g(X)-g(X'))]\) for independent copies. The inequality extends to arbitrary lists by (4).

The earlier ordinary-owner theorem proves convergence of \(\sum_{b\in\mathcal O_s}1/b\), with sum \(O(2^{-s}\log(s+2))\), natural density of \(F(\mathcal O_s)\), and the stated bound for \(A_s\) by the union estimate. Also all \(b\in\mathcal O_s\) exceed one; iterating (5) and using reciprocal summability proves
\[
               A_s\ge\prod_{b\in\mathcal O_s}(1-1/b)>0 .
\]
Apply (3)--(5) with the two exact bad lists to get (1), including the upper bound from inclusion.

For (2), the subset of exponents \(n=2^s m\) with \(m\in\mathcal F_s\) has logarithmic density \(2^{-s-1}L_s\) and the same upper natural density, by dilation and the relative normalization. For each finite collection of colors the logarithmic densities add disjointly. The remaining colors \(s\ge S\) lie in the multiples of \(2^S\), which have both natural and logarithmic density \(2^{-S}\). This proves existence of the global logarithmic density with the series value. The global upper natural density is at most the sum of the first \(S\) upper densities plus \(2^{-S}\); let \(S\to\infty\). Since upper natural density is at least logarithmic density when the latter exists (by elementary partial summation), equality follows.

## 3. A necessary rough-rank abundance for zero density

Suppose that the Fermat seed of color \(s\) is squarefree, so that every rank \(d_p\in\mathcal W_s\) exceeds one. If \(L_s=0\), then \(W_s=0\) by (1). In fact, for every fixed finite prime set \(P\), the list
\[
           \mathcal W_s(P)=\{d\in\mathcal W_s:\gcd(d,\prod_{\ell\in P}\ell)=1\}
\]
already has its set of multiples of relative natural and logarithmic density one among odd integers (it is a Behrend list in this relative sense). To prove this, discard \(2\) from \(P\) if present. If the avoidance set of \(\mathcal W_s(P)\) had positive logarithmic density, then (5) shows that its intersection with the finite coprimality condition \(\gcd(m,\prod_{\ell\in P}\ell)=1\) would still have positive logarithmic density. This intersection avoids every rank in the original \(\mathcal W_s\), contradiction. The assertion about the density of multiples follows because their lower natural density and logarithmic density are one.

In particular
\[
           \sum_{d\in\mathcal W_s(P)}\frac1d=\infty
           \quad\text{for every finite \(P\)}.
           \tag{6}
\]
Indeed a convergent sum over distinct moduli strictly greater than one would give positive logarithmic avoidance density by the product bound above. Thus a zero-density color with a squarefree seed requires arbitrary rough genuine Wieferich owners in the strong sense (6), not just an unbounded supply of Wieferich primes.

Every rank \(d_p\) satisfies \(p\le2^{2^s d_p}+1\) and hence \(d_p\gg_s\log p\). Consequently (6) also forces
\[
 \sum_{\substack{p\ {\rm Wieferich,\ color}\ s\\
       \gcd(d_p,\prod_{\ell\in P}\ell)=1}}\frac1{\log p}=\infty.
 \tag{7}
\]
The converse implication from (7) is not asserted. Contrapositively, if the global Wieferich count were \(O(\log x/(\log\log x)^{1+\epsilon})\) for some fixed \(\epsilon>0\) (a hypothesis, not a known bound), then partial summation would give convergence of \(\sum_{p\ {\rm Wieferich}}1/\log p\). Every fixed color with squarefree seed would then have positive relative natural density by the summable-rank argument from the ordinary-square note. The same conditional conclusion holds under a summable reciprocal-order condition for the true Wieferich ranks directly.

Equation (1) also shows that any proof that the true rank list in a squarefree-seed color is not Behrend is sufficient to establish infinitely many fixed \(2^n+1\) squarefree rows; it is not necessary to establish full reciprocal summability. No such unconditional non-Behrend theorem is proved here, so the fixed-shift question remains open.


## 4. Zero density would force arbitrarily many independent actual square contacts

*Added 23 December 2026, after the [near-logarithmic low-index exclusion](fermat-near-log-index-W-density.md). This is a further necessary density obstruction, not its disproof.*

The following consequence strengthens the single-owner interpretation of the zero-density alternative. Suppose a finite set \(S\) of colors has squarefree seeds and \(L_s=0\) for every \(s\in S\). Then, for every prescribed positive integer \(N\), rank threshold \(T_0\), and finite set of primes \(P_0\), a set of relative natural density one among odd \(m\) satisfies all of the following jointly:

* In every color \(s\in S\), the actual number \(2^{2^s m}+1\) has at least \(N\) distinct rational Wieferich square owners \(p_i\) with odd ranks \(d_i>T_0\), where \(\operatorname{ord}_{p_i}(2)=2^{s+1}d_i\).
* The chosen ranks are squarefree, coprime to every prime in \(P_0\), and pairwise coprime across **all** the chosen contacts, including across colors. The actual owners are distinct rational primes, and no chosen \(p_i\) divides any other chosen rank.
* Every chosen owner has high index
\[
      \frac{p_i-1}{2^{s+1}d_i}>
      \log d_i\,\exp(-64\sqrt{\log\log d_i\,\log_3 d_i})
\]
(with the rank threshold increased if needed to make the expression defined). Its valuation is exactly its native Wieferich depth
\[
            v_{p_i}(2^{2^s m}+1)
           =v_{p_i}(2^{2^s d_i}+1)\ge2,
\]
i.e. not augmented by \(p_i\mid m/d_i\).

In particular the number of such independent genuine square contacts would diverge in probability, without claiming any growth rate. If the global logarithmic squarefree density in (2) were zero, these conclusions would apply to **any** finite selection of squarefree-seed colors simultaneously.

**Pruning lemma.** More generally, suppose a list \(B\) of odd moduli greater than one is Behrend (relative density of multiples equal to one), and \(\mathcal D\) is any divisor-closed set of positive odd integers of positive relative logarithmic density. Then \(B\cap\mathcal D\) remains Behrend. Indeed \(\mathcal D=F(\mathbb N_{\rm odd}\setminus\mathcal D)\), since an odd integer in \(\mathcal D\) has all odd divisors in it. Thus \(F(B\setminus\mathcal D)\) contains \(\mathcal D\), and has positive logarithmic density. If \(F(B\cap\mathcal D)\) also had positive logarithmic density, association (5) and the Davenport--Erdős limit would give positive logarithmic density for \(F(B)\), a contradiction. Thus the multiples of \(B\cap\mathcal D\) have logarithmic and lower natural density one, and consequently natural density one. In particular, requiring ranks to be squarefree and coprime to any finite list of primes is admissible: that divisor-closed set has positive natural density by the elementary product for squarefree and coprimality conditions. Deleting any fixed finite set of ranks likewise preserves the Behrend property, because the avoidance set of the deleted finite list has positive density.

For each \(s\in S\), (1) and the near-logarithmic low-index theorem prove that the list of ranks of true high-index Wieferich owners of that color is Behrend. All its ranks exceed one by squarefree seeds. Retain only squarefree ranks and those coprime to the finitely many required primes, using the pruning lemma. Retain ranks above an arbitrarily large threshold \(T\ge T_0\), using finite deletion.

Let \(\varepsilon>0\). The proof of the [ordinary-owner Brun--Titchmarsh estimate](fermat-ordinary-owner-brun-titchmarsh-density.md), specifically the order-fiber reciprocal bound (5) there, actually sums all primes of the designated exact order, not just ordinary primes. As in its bound (1), for any fixed color,
\[
 \sum_{\substack{p:\operatorname{ord}_p(2)=2^{s+1}d_p\\ d_p>T}}
                     \frac1{p\,d_p}
 \ll_s \frac{\log(s+2)+\log\log(3T)}{2^s T}.
 \tag{8}
\]
Thus the relative upper natural density of odd \(m\) for which any such \(p\,d_p\mid m\) is at most twice the series in (8), using the uniform bound for finite counts of odd multiples. Choose \(T\) so large that the sum over the finitely many colors is below \(\varepsilon/2\). Outside these exceptional rows every contact with \(d_p>T,\ d_p\mid m\) has \(p\nmid m/d_p\); hence LTE gives its native depth exactly.

We now construct \(N|S|\) finite sublists of ranks in succession, with one sublist for each requested contact. If \(S\) is empty the statement is vacuous, so assume it is nonempty. For the next prescribed color, begin with its Behrend high-index rank list. Require ranks to be squarefree, coprime to \(P_0\), and coprime to all prime factors of all previously selected ranks and all previously selected rational owners; this is a finite set of forbidden primes, so the pruned list is still Behrend. Further require each rank to exceed \(T\) and every previously selected rank and owner, a finite deletion. By the finite CRT limit of this Behrend list, there is a finite sublist whose multiples have relative density greater than \(1-\varepsilon/(2N|S|)\). For each rank in it choose one actual high-index Wieferich prime owner of this color, and proceed to the next sublist.

The intersection of the multiples sets of the \(N|S|\) finite sublists is periodic and has relative natural density greater than \(1-\varepsilon/2\) by the union bound on their complements. In each row of this intersection choose one rank from every sublist and its designated owner. The construction gives pairwise coprime ranks, and all the other roughness conditions. No two owners can coincide because the exact order fixes both its dyadic color and its odd rank. An earlier owner cannot divide a later rank by the imposed coprimality, while a later owner exceeds its own rank, which exceeds every earlier rank, so it cannot divide an earlier rank either. Removing the exceptional intrinsic-extra-depth rows from (8) leaves relative lower natural density at least \(1-\varepsilon\), with LTE ensuring the claimed native depth. Since the event in the assertion is fixed by \(S,N,T_0,P_0\) (not by \(\varepsilon,T\), or the sublists), letting \(\varepsilon\downarrow0\) proves its relative natural density one.

If the global logarithmic density in (2) is zero, every nonnegative \(L_s\) is zero, which gives the last assertion on squarefree-seed colors. Even this strong multiple-contact consequence does not prove a contradiction for true high-index Wieferich owners; the fixed-shift squarefree-infinitude question remains open.


## 5. Removing exceptionally deep true Wieferich owners

*Added 23 December 2026. This applies the published one-base instance of [Jaswal, Theorem 1.4](https://arxiv.org/pdf/2612.21348) to the actual rank-height relation. The result only removes extremely deep owners and does not constrain native depth two.*

Write \(h_p=v_p(2^{p-1}-1)\). If \(p\) is an actual owner of color \(s\) and rank \(d_p\), LTE gives
\[
              h_p\log p\le\log(2^{2^s d_p}+1)\ll_s d_p .
              \tag{9}
\]
For every fixed \(\eta<1/3\), the distinct odd ranks of true prime owners satisfying
\[
                        h_p\ge\frac{p^{2/3}}{(\log p)^\eta}
                        \tag{10}
\]
have summable reciprocals. The same holds at the logarithmic boundary if instead
\[
              h_p\ge\frac{p^{2/3}(\log\log p)^\rho}{(\log p)^{1/3}},
              \qquad \rho>2/3
              \tag{11}
\]
(with sufficiently large primes understood; any finite initial conditions are harmless).

Indeed the one-base case of Jaswal's theorem states, uniformly over dyads \(P<p\le2P\) and large depth \(H\) at the fixed base 2,
\[
                   \sum_{h_p\ge H}\log p
                     \ll P \sqrt{\frac{\log(2+H)}{H}} .
\]
For (10) the dyadic threshold is \(H\asymp_\eta P^{2/3}(\log P)^{-\eta}\), so the number of such primes in the dyad is \(\ll_\eta P^{2/3}(\log P)^{\eta/2-1/2}\). Each corresponding rank has \(d_p\gg_s H\log P\) by (9). Consequently the dyadic reciprocal sum, even counting ranks with multiplicity, is
\[
                 \ll_{s,\eta}(\log P)^{-3/2+3\eta/2}.
\]
The exponent is less than \(-1\) exactly when \(\eta<1/3\), proving summability over dyadic \(P\). For (11), put \(H\asymp_\rho P^{2/3}(\log P)^{-1/3}(\log\log P)^\rho\); the same calculation gives the summable dyadic bound
\[
                 \ll_{s,\rho}(\log P)^{-1}(\log\log P)^{-3\rho/2}.
\]
The reciprocal tails of either list tend to zero (and, more explicitly, for \(d_p>T\) they are \(O_{s,\eta}((\log T)^{-1/2+3\eta/2})\) and \(O_{s,\rho}((\log\log T)^{1-3\rho/2})\), respectively, since \(p>2^{s+1}d_p\)). The corresponding rank-multiples avoidance sets therefore have natural density and are positive whenever all ranks under consideration exceed one, by the summable-tail and product arguments above.

Consequently, in any squarefree-seed color of zero logarithmic squarefree density, one can require the residual actual Wieferich owners not only to have the high index of §4 but also to lie **below** either of the depth thresholds (10) and (11): the list of these remaining owner ranks alone must still be Behrend. Indeed each removed list has positive logarithmic avoidance density and finite CRT association preserves positivity on their intersection if the remaining list were also avoidable with positive logarithmic density. The multiple-contact conclusion of §4 likewise applies with this additional bound on the chosen native depths by starting its finite sublist construction from the now-pruned Behrend list. No estimate here rules out a single true owner of native depth two, which remains the central unresolved case.
