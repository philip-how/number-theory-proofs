# Exact relative norms of actual polynomial factorial cofactors: leading-height threshold at arbitrary owner heights

Private 07:30 pass. This replaces the resultant-sensitive local Hensel stage by an exact norm when the root-field subgroup condition holds. Fix nonzero signed c, degree m≥2 and an actual exterior owner p>n with e≥2 arbitrary, and
\[
 p^e f(Y)=n!+c,\qquad f\in\mathbf Z[T],\quad \deg f=m,\quad a_m\ne0.
\]
Write \(A=p^e a_m\), \(G(T)=p^e f(T)-c\); separability assumed in the Galois setup below, and \(G(Y)=n!\).

## 1. Exact relative norm, including reducible G

Let L be the splitting field of G, and let F⊂M⊂L be intermediate fields, with H=Gal(L/F) and K=Gal(L/M). Assume K contains every stabilizer in H of each root of G; equivalently every element of H outside K acts without fixed points on the m roots. This condition was used in the earlier local split sieve when K normal of prime index. Here no normality, cyclicity or prime-degree hypothesis is required.

For one root \(\alpha_i\) from each H-orbit, let \(E_i=F(\alpha_i)\). The subgroup condition gives \(M\subset E_i\) for every i. Also \(A\alpha_i\) is integral over Z: the monic polynomial \(A^{m-1}G(T/A)\) has integral coefficients. Thus multiplication of the orbit products gives
\[
 \prod_i N_{E_i/F}(AY-A\alpha_i)
   =A^m\prod_{\alpha:G(\alpha)=0}(Y-\alpha)=A^{m-1}n!.
\]
All factors nonzero because \(G(Y)=n!\ne0\); norm transitivity and multiplicativity imply the exact identity
\[
 A^{m-1}n!\in N_{M/F}(M^\times).                 \tag{1}
\]
Moreover \([M:F]\mid [E_i:F]\) for each i and \(\sum_i [E_i:F]=m\), so \([M:F]\mid m\). This step handles irreducible or reducible G (separability ensures distinct roots and orbit sizes as counted). When G irreducible over Q, F=Q, any subfield M⊂Q(α) is allowed (using conjugate root fields: **if M is not normal over Q**, M need not lie in every conjugate root field literally, but with irreducible G only a single orbit representative is needed; (1) then follows directly for a chosen α and subfield M of that chosen E). More generally it is enough for each orbit to admit one representative α_i whose field contains the same M; the all-stabilizers condition is a clean sufficient condition, automatically equivalent to this weaker formulation when M/F is Galois. In particular any fixed quadratic subfield of an irreducible root field qualifies.

The key difference from Hensel screening: (1) uses the actual equality \(G(Y)=n!\), and imposes prime-ideal norm valuations even when q divides the polynomial discriminant, resultant, or integral-generator index.

## 2. Exact residue-degree constraint on the leading coefficient

For any finite prime \(\mathfrak q\) of F, let
\[
 g_{\mathfrak q}=\gcd_{\mathfrak Q|\mathfrak q} f(\mathfrak Q/\mathfrak q)
\]
for M/F. Since norm ideal valuations are sums \(f(\mathfrak Q/\mathfrak q)v_\mathfrak Q(z)\), (1) implies
\[
 g_{\mathfrak q}\mid v_\mathfrak q(A^{m-1}n!).
\]
For rational q unramified in F, q≤n so q≠p, the latter valuation is \( (m-1)v_q(a_m)+v_q(n!)\). The integer \(g_\mathfrak q\) divides \([M:F]\) by the fundamental degree formula \(\sum e f=[M:F]\), hence divides m. Consequently
\[
 v_q(a_m)\equiv v_q(n!)\pmod {g_\mathfrak q}.       \tag{2}
\]
Taking \(g_q=\operatorname{lcm}_{\mathfrak q|q}g_\mathfrak q\), also divisor of m, gives (2) modulo \(g_q\). This is a necessary condition for every such q, not a sufficient norm criterion.

If M/F is Galois, at q unramified in F and at an unramified prime \(\mathfrak q\) of M/F the number \(g_\mathfrak q\) equals its Frobenius order. Thus for \(q\in(n/2,n]\), q∤a_m, all such \(\mathfrak q|q\) split completely in M/F since \(v_q(n!)=1\). There is no exceptional resultant support. If ramification is present the gcd norm condition still holds, although Frobenius splitting language is not used.

Example f quadratic: \(f(T)=aT²+bT+d\), \(D_0=b²-4ad\), \(H(U)=D_0U+4ac\), \(D=\operatorname{sf}_{\pm}(\operatorname{disc}G)=\operatorname{sf}_{\pm}(p^{e\bmod2}H(p^e))\). With \(\delta=e\bmod2,\ W=p^{(e+\delta)/2}(2aY+b)\), actual identity
\[
 W²-D Z²=4a p^\delta n!
\]
follows by writing \(p^\delta H(p^e)=D Z²\). If D≠1 this is a genuine norm in \(\mathbf Q(\sqrt D)\) even without subgroup language. For every odd q≤n inert in it, \(v_q(a)\equiv v_q(n!)\pmod2\) (q≠p; also q≠2), regardless of Z. This proves the same top-prime exclusion for any quadratic cofactor with nontrivial discriminant class.

## 3. Fixed fields force an explicit exponential leading-height threshold

Fix once and for all F⊂M with [M:F]>1 (actual fields, up to compatible Q-isomorphism), allowing f, p,e,L to move subject to (1). The rational q-unramified values \(g_q\) in (2) have natural Chebotarev densities \(\delta_g\) (\(g\mid m\), or equivalently g divides [M:F]); the finite exceptional primes ramified in the normal closure of M do not affect these densities. Indeed the multiset of prime-ideal residue degrees at F and at M, with the refinement above each F-prime, is determined by the Frobenius permutations on embeddings over Q and restriction maps. Thus \(g_q\) depends only on its normal-closure conjugacy class.

For any fixed integer R≥1, and each fixed k≤R, rational q in \((n/(k+1),n/k]\) satisfy \(q>\sqrt n\) for large n, so \(v_q(n!)=k\). Summing the necessary minimal nonnegative residue in (2) and Chebotarev prime log weights gives
\[
 \log|a_m|\ \ge\sum_{k\le R}\sum_g (k\bmod g)
  \sum_{\substack{n/(k+1)<q\le n/k\\g_q=g}}\log q
 =\left(\sum_g\delta_g\sum_{k\le R}\frac{k\bmod g}{k(k+1)}+o_R(1)\right)n.
\]
Take liminf, then R→∞ (no uniform moving R needed). For each g the inner infinite sum equals \(\log g\): putting \(r_k=k\bmod g\), r_0=0,
\[
 \sum_{k=1}^R r_k(1/k-1/(k+1))
 =H_R-H_{\lfloor R/g\rfloor}-r_R/(R+1)\to\log g.
\]
Therefore every infinite actual family satisfies the necessary threshold
\[
 \boxed{\liminf_{n\to\infty}\frac{\log|a_m|}{n}
              \ge C_{M/F}:=\sum_g\delta_g\log g >0.}       \tag{3}
\]
Positivity: take the normal closure N of M/Q. The transitive action of Gal(N/F) on embeddings of M over F admits a derangement of prime-power order by [Fein–Kantor–Schacher, *Relative Brauer groups II*, J. Reine Angew. Math. 328 (1981), 39–57, Thm1](https://doi.org/10.1515/crll.1981.328.39). For such element all cycles have lengths divisible by its underlying prime. Its full Gal(N/Q) conjugacy class has positive density; a rational prime q with this Frobenius (choosing the place above q to realize the element itself) has a degree-one prime of F because the element lies in Gal(N/F), and the corresponding residue degrees for M/F are those cycles, hence gcd>1. Thus \(g_q>1\) on positive density, proving C>0. In particular top primes alone force \(\omega(a_m)\gg_{M/F}n/\log n\).

For a fixed nontrivial quadratic M/Q, δ₂=1/2 by Chebotarev, so C=(log 2)/2. Hence all large actual quadratic cofactor rows with any prescribed fixed nontrivial discriminant class D and leading coefficient \(\log|a|<((\log2)/2-\epsilon)n\) are excluded, **at every exterior p height and every depth**. More generally a fixed F and nontrivial relative M/F satisfying the subgroup/orbit condition excludes all rows with \(\log|a_m|=o(n)\), independently of arbitrarily large resultants. No constraint on the other coefficients.

This also applies to any fixed nontrivial finite subfield M of an irreducible root field: for F=Q use the one-orbit norm as explained in §1. For fixed several such subfields, apply (2) to each and combine via lcm of the gcds. Chebotarev in their joint normal closure yields coefficient equal to the mean log of this lcm. In particular r independent quadratic subfields (compositum of degree 2^r) force C≥(1−2^{-r}) log2, since any nontrivial Frobenius projection contributes a factor 2. For a fixed Galois M/Q alone, C is the average log order over Gal(M/Q), since the action on embeddings is regular; independent Galois factors of coprime degrees have product orders, and their mean constants add.

## 4. Optional subfield base-change extension

For irreducible root field E=Q(α), take any fixed number field B inside the same algebraic closure and form EB, with r=[EB:E]. Norm transitivity gives \(A^{r(m-1)}(n!)^r\in N_{B/\mathbf Q}((EB)^\times\text{ normed to }B)\), more precisely
\[
 N_{EB/\mathbf Q}(AY-A\alpha)
       =(A^{m-1}n!)^r\in N_{B/\mathbf Q}(B^\times).
\]
Writing \(g_q\) for gcd of residue degrees in B/Q, the necessary congruence is modulo \(h_q=g_q/\gcd(g_q,r)\) at q≤n: \(h_q\mid (m-1)v_q(a_m)+v_q(n!)\). Since \(g_q\mid[B:Q]\mid mr\), h_q|m, so v_q(a_m)≡v_q(n!) mod h_q. For a fixed value r, (3) becomes mean log h_q over Frobenius classes of B. If all possible h_q equal1 this says nothing (e.g. linearly disjoint fields r=[B:Q]); no positivity asserted without some h>1. A finite collection gives the lcm variant. This is not needed for the main relative theorem but clarifies why only genuinely shared or entangled fields force obstructions.

Scope: exact coefficients, heights, actual norms and all depths, but only polynomial cofactor equations with this fixed-subfield or fixed relative-field structure. No assertion that arbitrary actual singletons have it.
