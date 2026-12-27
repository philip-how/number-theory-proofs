# A nearly linear logarithmic global target-rank cutoff and complementary smooth and one-large-factor profiles

*AI-assisted proof note. All conclusions concern new prime divisors of actual values of one fixed affine-exponential menu with a common squarefree anchor on prime-offset rows. They do not exclude arbitrary high-rank square owners or prove fixed-shift squarefree infinitude.*

## 1. Statement and antecedent

Retain the hypotheses and notation of the [largest tame-rank coordinate sieve](dyadic-anchor-largest-tame-rank-corridor.md), including its global base and normalized-target rank conclusions, and the [signed CRT prime-offset theorem](dyadic-anchor-all-zero-weighted-crt-sieve.md). Thus the fixed menu is F_i(n)=A_i a_i^n+B_i, a_i≥2, A_iB_i≠0; n0 is a common nonzero squarefree anchor, with the fixed coefficient/base exceptions and any prescribed anchor-safe progression treated as there. For nonroot normalized rational target u_i=−B_i/(A_i a_i^{n0})≠±1, set d=ord_p(u_i) at a new prime divisor p outside those exceptions. Put x=log X,z=log x. Choose sufficiently small fixed positive constants in the order described below.

In addition to all the prime-height, base/direction-rank, ordinary-square and primitive-residue corridors of the cited largest-coordinate theorem, one can ensure all the following for every sufficiently large X on at least N exp(−C x/z)/log N actual prime-offset rows n=n0+Lr≤X, L≤X^ε, N=floor((X−n0)/L), r prime in (N/2,N]:

1. Every new prime divisor with nonroot target has

       d > T = c x/(sqrt(z) log z).

   If only the original corridors and this new global cutoff are required, an alternative choice gives d>c x/sqrt(z), with a still-valid but slightly weaker conditional residue upper bound (see §6).

2. Fix any B>0 and let s_B=max(0,1−1/B), A_B=2/(1+s_B). For sufficiently large fixed C_B, every such new divisor of target rank whose largest prime factor satisfies P⁺(d)≤z^B has

       d > S_B = x^{A_B} exp(−C_B z/log z).

   In particular B=1 gives the exponent 2, and B=2 gives 4/3, both with the displayed subpower loss. A fixed finite list of these profiles may be imposed simultaneously.

3. Fix η'>0, take a sufficiently small fixed b>0 and b'>0, and put q=P⁺(d), k=d/q. No new divisor has simultaneously

       q ≥ sqrt(x),     1≤k≤b sqrt(z),
       q ≤ b' x z/[k² (log(k+2))^{1+η'}].

   Thus, for example, all prime target ranks q through a constant times xz are excluded, at arbitrary owner height, and genuinely composite target ranks with bounded cofactor have the same larger order of cutoff. The restriction is on the actual normalized target order, not the original base order or order of a moving rational.

4. For every multiplicatively independent base-target pair a_i,u_i, the original base rank and chosen-direction rank cutoff can be increased by a factor z^{2/3}: the base exceeds V=c_a x^{4/3} z^{2/3}, and each selected direction rank exceeds V/D0. This uses the new prime target-rank floor in item 3.

Root-of-unity normalized targets are simply omitted from the additional inventories; the antecedent's original results for them are unchanged. Neither new primes of arbitrary target rank nor ordinary singleton/high nonordinary square owners are excluded.

## 2. A valuation-selection lemma with partial residue deletion

For every fixed nonroot rational u_i and integer d≥2, the primes of exact rank ord_p(u_i)=d divide the nonzero numerator of u_i^d−1. The sum of their log p is O_i(d); allowed primes are coprime to all fixed data. For each considered tuple (i,p,d), assign it to one chosen prime q|d. The eventual offset r will be a prime greater than every rank in the finite inventory (all ranks considered here are polynomial in x).

Let e_q=v_q(L). A necessary condition for a tame contact u_i≡a_i^{Lr} modp, at its assigned coordinate, is

       e_q = v_q(ord_p(a_i)) − v_q(d),

provided the right side is nonnegative. This is because q∤r and v_q(d)>0. Thus each tuple forbids at most one nonnegative exponent e; for that e it has log p≥(e+1)log q, since q^{e+v_q(d)} divides p−1. Distinct forbidden exponents have disjoint assigned tuples (with family multiplicities allowed).

Write B_q for the log-mass sum of assigned tuples. To exclude every such tuple by selecting e≥a prescribed current e_0≥0, the previous consecutive-bad-exponent argument costs an increment

       O(sqrt(B_q/log q)+1).

More generally allow at most m_q≥1 tuples to remain with their one bad value e. If h consecutive exponents from e_0 each retain more than m_q tuples, their disjoint tuple groups have total log mass at least

       m_q log q * h(h+1)/2.

Thus there is an e≥e_0 with increment

       O(sqrt(B_q/(m_q log q))+1)

retaining at most m_q tuples. This is the essential saving: the final analytic prime-offset sieve will remove the remaining residues rather than the valuation choice removing all contacts.

Multiple tuple collections per q can be imposed together. For collections requiring complete exclusion use m_q=1 in the bound (a bad exponent retains at least one); for partially allowed collections use the specified m_q. If h consecutive exponents violate at least one restriction, some collection is violated on at least h/J distinct exponents, where J is the fixed number of collections. The mass argument applies also to nonconsecutive bad exponents, since their increasing e+1 values are at least 1,2,... . Hence a simultaneous exponent is found at cost bounded by a fixed multiple of the sum of the separate bounds. Equivalently, the possible initial bad-run length is no more than the sum of the individual maximal counts of bad exponents above e_0 in the run. This allows all previous exact-exclusion valuation choices, such as the least-prime rank roughness profile, to be preserved without assuming that increasing an already selected allowed valuation is safe.

At a surviving tuple for which u_i can be in the cyclic subgroup generated by a_i^L modulo p, actual contact requires one congruence class r mod ord_p(a_i^L). Because v_q(ord_p(a_i^L))=v_q(d)>0 for any such soluble tuple with e=e_q, this imposes a unique class modulo q. If the necessary valuation failed, the tuple was already excluded. Tuples for which the full multiplicative contact is insoluble need no class. A nonreduced r class modulo q is automatically absent on our large prime offsets; thus at most one forbidden reduced residue class modulo q per retained tuple suffices. This reasoning does not require ord_p(a_i^L)=d: if r divides that order, q is nevertheless different from r because q≤d is small.

## 3. Smooth assigned-rank inventory at almost quadratic logarithmic height

Take a fixed B>0, y=z^B and S=x^{A_B} exp(−C_B z/log z). Include all tuples with 2≤d≤S and P⁺(d)≤y, assigning each to q=P⁺(d). The aggregate mass is

       sum_q B_q ≪ S Ψ(S,y),

where Ψ counts positive integers at most S all of whose prime factors are ≤y. Applying the complete-exclusion version of §2 and Cauchy–Schwarz gives added log-stride cost at most

       O(sqrt(S Ψ(S,y) * sum_{q≤y}log q) + sum_{q≤y} log q)
       ≪ sqrt(S Ψ(S,y) y)+y.                              (3.1)

Here and below q in logarithmic mass sums denotes primes. We give the needed elementary Rankin estimates explicitly.

If B>1, use s=s_B=1−1/B>0 in

       Ψ(S,y)≤ S^s ∏_{q≤y}(1−q^{−s})^{−1}.

For fixed s>0, taking a logarithm gives O_s(1+∑_{q≤y}q^{−s})=O_B(y^{1−s}/log y)=O_B(z/log z), by the prime count and partial summation. Hence Ψ≤S^{s_B}exp(O_B(z/log z)).

For B≤1, use s=1/log z. For q>sqrt(y), q^{−s}≤exp(−B/2), so the corresponding logarithmic product is O_B(π(y))=O_B(z/log z). The remaining q≤sqrt(y) each cost O(loglog z): for any q≥2, 1−q^{-s}≥1−2^{-s}≫1/log z for large z. Their total O(sqrt(y)loglog z)=o(z/log z). Moreover S^s≤exp(O(z/log z)). Thus here Ψ≤exp(O_B(z/log z)) as s_B=0. These bounds remain true uniformly with S decreased from x^{A_B}.

In both cases (3.1) is bounded by

       O_B(S^{(1+s_B)/2} exp(O_B(z/log z)) z^{B/2}+z^B).

Since A_B(1+s_B)/2=1, choosing fixed C_B sufficiently large makes this o(x). All assigned primes q≤z^B are already in the original stride for large X. Complete-exclusion valuation choices rule out every such target rank before any analytic residue sieving. A finite list of B adds only finitely many o(x) costs. The proof includes arbitrary prime height p throughout.

## 4. A nearly linear global cutoff by partial valuation selection

Set T=c x/(sqrt(z) log z). For each tuple with 2≤d≤T, assign it to q=P⁺(d). All assigned q≤T<Z=ζ x are already present in the original stride. At q≤z² use complete exclusion: this subset of tuples is covered by the Rankin estimate of §3 with y=z² and S=T, and its total extra cost is o(x) (or simply include it in that already stronger smooth-rank collection).

At q>z² we ordinarily allow up to

       m_q=floor(η_0 (q−1) log q / z)

remaining tuples, with fixed 0<η_0≤1/32. This is ≥1 for all large X and is at least a fixed multiple of q log q/z. Ignore the one possible Page exceptional coordinate discussed below. The crude but uniform assigned mass bound is

       B_q ≪ sum_{d≤T,q|d} d ≪ T²/q.

Using §2, the aggregate added log-stride cost on these primes is

       ≪ sum_{z²<q≤T} [sqrt(B_q log q/m_q)+log q]
       ≪ T sqrt(z) sum_{z²<q≤T} 1/q + T
       ≪ T sqrt(z) log z = O(c x).

The reciprocal prime sum bound here is Mertens' estimate, or elementary prime partial summation; loglog T=O(log z). Therefore sufficiently small c leaves the stride ≤X^ε with room for all previous selections.

At each q>z², retain the at most m_q tuples, compute their actual one-residue exclusions after all stride exponents have been chosen, and put them into the low sieve as described in §2. The added weights obey

       w_q^{new} ≤ m_q/(q−1) ≤ η_0 log q/z,
       sum_q w_q^{new} ≤ η_0 ϑ(T)/z ≪ T/z = o(x/z).

These q are below Z, disjoint from the antecedent's low-coordinate primes above Z. The only exception within our new profiles will be the extra rank profile in §5 whose overlap can be combined as stated there. The key difference from the previous global target-rank freeze is that a prime q already dividing the stride is a perfectly valid analytic residue coordinate for r: completions of gcd(r,q)=1 are automatic, but r can still range among all reduced residue classes. The analytic proof uses orthogonality at local coprime moduli, not coprimality between a low coordinate prime and the already fixed multiplier L.

## 5. Larger rank cutoff for one-large-factor target orders

Take η'>0 and fixed small b,b'>0. For allowed pairs q,k where q≥sqrt(x), 1≤k≤b sqrt(z), and

       q ≤ U_k=b' x z/[k²(log(k+2))^{1+η'}],

consider tuples i,p,d=kq with exact rank d and q=P⁺(d). All ranks are O(xz), hence below the future prime offset; all q are ≤x^20 for large X. Apart from a possible Page coordinate, no extra valuation selection is needed for these tuples: if the contact is soluble and q divides d, then q divides ord_p(a_i^L) (irrespective of q|L). The single residue class modulo q can simply be added to the low sieve. At q where d or the base rank makes a contact insoluble, there is nothing to add.

For a fixed q, by the numerator bound and log p≥log q∼z, the added weight is

       ≪ sum_{k≤b sqrt(z)} k/z ≪ b²,

uniformly over q. For the total weight, sum q first for each k and use log U_k∼z uniformly over k≤b sqrt(z) (whenever the interval above sqrt(x) is nonempty). Thus

       λ_added ≪ sum_{k≤b sqrt(z)} (k/z) * U_k/z
               ≪ b' x/z * sum_{k≥1} 1/[k(log(k+2))^{1+η'}]
               ≪_{η'} b' x/z.

Both small constants may be chosen so that this maximum weight, plus the antecedent's weights and §4's new weights on any overlapping q, is at most 1/4, and the total fits the analytic margin in R. Any q requiring a modulus q² already in the antecedent is handled by lifting first-depth forbidden residues to the units modulo q², preserving their proportions. No assumption on probable rank distribution or true residual index is used.

All the new primes selected here are ≥sqrt(x), so their overlap cost in an external modulus M is bounded by M^{C/z}, even when q divides L. This is the same order of factor as in the antecedent. The §4 weights have the same overlap property by their explicit bound proportional to log q/z.

## 6. Preserving the Page argument and the rest of the prime sieve

Choose the original small-prime stride and fixed Page conductor f_* exactly as in the antecedent, with the original complete freezes for factors of f_* above Z and their descending closures and all fixed local requirements. In addition, if there is a Page conductor, choose any prime factor q_* of f_*. If q_* could be a selected coordinate of the new §4 or §5 collections, require **complete**, rather than partial, valuation exclusion of all their tuples assigned to this one q_* and do not add it to either new residue sieve.

This costs o(x). For the §4 part the complete-exclusion cost is O(T sqrt(log q_*/q_*)+log q_*) with q_*>z², hence o(x); if q_*≤z² it is already handled completely. For the §5 part, B_{q_*}≪q_* b² z and q_*≤O(xz), so cost O(sqrt(q_* z log q_*)+log q_*)=o(x). Every q_* needing valuation adjustment is already in the base stride: when q_*≤Z this follows from the small-prime freeze, and when Z<q_*≤x^20 it follows from the original Page freeze. In every case the selected q_* is absent from the antecedent low sieve (which uses only q>Z and omits all f_* factors), and absent from the new low sieve. If the exceptional conductor does not exist, no adjustment is needed. It suffices to omit this **one** factor, since the exceptional primitive conductor then cannot divide any low-modulus product. The other new low primes are allowed to share factors with f_*; total omission of all f_* prime factors, stronger than needed, was a convenient feature of the antecedent construction.

All valuation choices described in §§2–6 are made simultaneously, with prior exact-exclusion requirements from the normalized-target and least-prime roughness extensions retained. Their log-stride costs add by §2. The fixed old costs O(ζ x+τ^{3/2}x+σx)+o(x) and new O(c x)+o(x) fit below εx by choosing constants with fixed margins. The only augmented exponents occur at existing stride primes (new §5 residue coordinates require no augmentation except q_*), so all old complete freezes remain valid, no new large stride prime is introduced, and no other p|L avoidance condition is changed.

Now run the old analytic sieve with the final L, adding the new residue sets as above. All local moduli are still prime powers q or q² with q≤x^20, combined into one union per q. The total low weight is O((sqrt(κ)+τ^{3/2}+b' +o(1))x/z) with fixed data-dependent constants (as in the old base/direction extension), and the maximum ≤1/4 by taking constants small. There is still a deterministic even R a sufficiently small positive constant times x/z, R≥2000 λ, D=∏(1−w_q)≥exp(−R/1000), T_analytic=exp(100Rz), 2T_analytic≤N^{1/1000}. The coefficient factorization, Bonferroni truncation, and weighted zero-sum bounds of §§2–6 of the signed CRT proof apply verbatim: the inputs are the coprime low prime-power moduli, size bounds, weights, and exclusion of the sole Page conductor; no L-dependent character argument occurs. In particular large contributing conductors still involve at least sqrt(x)/(40z) low prime factors, each with ratio w_q/(1−w_q)≤1/3.

For the external residue upper bound, dropping low primes dividing M gives

       log(D_M/D) ≤ 2∑_{q|M} w_q ≪ (log M)/z.

Indeed all contributions from q≥sqrt(x) are bounded by a constant per prime and log q≥z/2, while the smaller new contributions from §4 are at most η_0 log q/z per q. Therefore the conditional upper bound remains

       O(D N M^{C_1/z}/φ(M)+N exp(−35Rz)),  M≤exp(Rz),

with a possibly larger fixed C_1. Every subsequent large-direction and ordinary-rank tail estimate depends only on C_1/z=o(1), as in the antecedent. The near-linear ordinary cutoff and primitive-residue diagonal exclusion follow unchanged by choosing C' sufficiently large relative to the new fixed R constant, with no need for a uniform PNT error over external M. The true low-sieve log-weight remains (1+o(1))DN/2, and the appended removals cost o(DN). This proves all stated coexistence conclusions, including the original global rank and prime-height corridors. We do not claim that every separate optional high-residual-index extension in other notes is unchanged without its own audit.

For the alternate stronger universal cutoff T=c x/sqrt(z), use m_q=floor(η_0(q−1)) in §4. The added log-stride cost becomes

       ≪ T ∑_{q≤T} sqrt(log q)/q +T
       ≪ T sqrt(log T)=O(c x),

by prime partial summation. The added low weight ≪T/log T=o(x/z) and maximum ≤η_0 are still acceptable, and all Page and other arguments are identical. The only analytic change is that low primes now start above z², giving D_M/D≤M^{C_1/log z} instead of M^{C_1/z}. This exponent still tends to zero. The subsequent high direction tail at q>x^20 remains o(1); the ordinary rank dyadic bound W^{−1/2+2C_1/log z}loglog(3W)/log W is uniformly summable from W≥Y and gives o(1) for large X; all raw intermediate and high counts are unaffected. Thus the stronger cutoff can be used whenever only the original row conclusions (rather than the sharper quantitative conditional residue estimate) are needed. It is not necessary to impose both alternative versions.

## 7. Improved independent-base and direction cutoffs

The preceding new prime-rank profile gives absence of every new prime divisor with target rank a prime q in [sqrt(x),U_1], U_1=b' x z/(log3)^{1+η'}. Combined with the universal cutoff T (which exceeds sqrt(x)), all prime target ranks q≤U_1 are absent on the retained rows.

For an independent pair a_i,u_i, consider prospective new prime contacts p with original base order d_a=ord_p(a_i)≤V=c_a x^{4/3}z^{2/3}. The short-relation argument of §9 of the prior largest-coordinate sieve gives a finite nonzero numerator product of logarithmic mass O_i(V^{3/2}) divisible by every such prime. Indeed for u_i in the subgroup of a_i, the (H+1)^2 values a_i^j u_i^k, 0≤j,k≤H=ceil(sqrt V), have a collision mod p; the corresponding nontrivial rational relation has numerator log height O_i(H). Multiplicative independence makes each such numerator nonzero.

As V<Z² and V<Y, all prime-power coordinates q≤Z or frozen q|L in d_a are completely absorbed. The surviving order ord_p(a_i^L) is 1 or a single prime q>Z not dividing L. On a contact r>N/2>V, the normalized target rank equals this surviving order. Rank one would be an anchor divisor; a prime q≤U_1 is already excluded by the new combined low constraints. For every prospective remaining prime of surviving rank q>U_1 with matching target rank q, select its unique reduced r class modulo q and add it to the low sieve. This is done before counting the low sieve, using the already final stride; no later feedback or change in L occurs. Such q are ≤V<x^20 and q∤f_* by the original Page freeze.

Every such p≥q+1>U_1 has log p≥log U_1, so their number is O_i(V^{3/2}/log U_1). Charging at most one reduced class per p now gives total extra low weight

       ≪ V^{3/2}/(U_1 log U_1)
        = O_i(c_a^{3/2}/b' * x/z).

For any fixed q the separate numerator u_i^q−1 bounds its p count by O_i(q/log q), so its additional individual weight remains O_i(1/z). Thus choosing c_a sufficiently small after b' preserves the analytic conditions, including the Page omission, overlap bound and all previous cutoffs. This removes all actual new contacts with base rank ≤V. It is immaterial if a prime p is much larger than V.

For the original fixed direction bank, use cutoff V/D0 for these independent families. The logarithmic inventory of candidate base-order prime factors is O(V²), still polynomial in x. The low total remains O(1) by Mertens through V³, the maximum O(1/Z), and the high external-modulus and raw tail counts are negligible by the same formulae of the antecedent with this slightly larger polylogarithmic inventory. The original exact gcd argument forces every selected direction rank >V/D0: a smaller direction rank would imply base rank ≤V. Families with dependent base/target pairs retain the previous cutoffs. All weights in this additional step have q>Z, hence the preceding analytic estimates are unchanged except for increasing the fixed R weight constant by O(c_a^{3/2}/b') within the chosen margin.

## 8. Updated necessary moderate-rank owner inventory

For the primary cutoff T=c x/(sqrt(z) log z), the moderate actual simultaneous-nonordinary branch of the [unrestricted square-owner inventory](dyadic-unrestricted-square-owner-inventory.md) now requires ≫T distinct owner primes whenever it supplies a positive fixed proportion of the surviving rows. The ordinary high and large surviving-order branches there are unchanged. Here is the only change needed in that proof.

For a moderate p with D_p=ord_p(a_i^L)≤P=exp(Rz), r>N/2>P gives d=D_p exactly. The conditional per-prime multiplier D_p^{C_1/z}/φ(D_p) is O(1/T). To see the missing loglog factor is harmless, first suppose d≤T z^{1/4}. The previously retained least-prime roughness profile (with δ=1/10) implies

       P^−(d) > (σ x/d)^{5/3} ≥ z^{5/12}

for sufficiently large x. Since log d=O(z), the sum of reciprocals of prime factors of d above z² is O(1/z). The sum for z^{5/12}<q≤z² is O(1) by Mertens' theorem (the difference of the two loglog endpoints is bounded). Hence d/φ(d)=O(1), and d^{C_1/z}=O(1) on this range. For d>T z^{1/4}, the bound O(d^{−1+C_1/z}loglog(3d)) is decreasing at large d and at the lower endpoint is O((log z)/(T z^{1/4}))=o(1/T). The multiplier claim follows. All remaining inventory arguments, including the subpower weighted simultaneous-W summability condition, apply because the primary conditional upper bound still has the exponent C_1/z. No claim of the same improved moderate-inventory floor is made for the alternative stronger global cutoff with weaker overlap estimate.

## 9. Scope

The near-linear global normalized-target rank floor is at arbitrary prime height and coexists with the quadratic-loglog-squared all-prime divisor-free corridor and the near-linear ordinary square-free corridor on the same actual rows. Smooth target ranks admit a higher logarithmic cutoff, and actual prime and small-cofactor target ranks extend to log X loglog X. The proof deliberately separates a stride exponent from the remaining prime-offset residue, permitting residue selection even at some already frozen stride primes. It does not assert a lower bound on a fully unrestricted squarefree cofactor or resolve any remaining fixed-shift squarefree-infinitude case.
