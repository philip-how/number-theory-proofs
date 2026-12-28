# Exact cyclotomic deletion of low-period source primes in actual fixed shifted-power residue banks

This is a necessary condition under eventual powerfreeness or finitely many unbounded-depth contact primes, not a contradiction to that hypothesis. It strengthens the [previously proved finite simultaneous rational and nonsplit ray banks](dyadic-fixed-shift-character-recurrence-local-generation.md) by deleting whole ranges of actual source periods at a polynomial rather than exponential row-height cost. The auxiliary large-prime-order bank remains reliant on the named Yang and Ogarko preprint results, exactly as in the prior bank lemma; the period-deletion argument itself is elementary and applies to any auxiliary bank satisfying the stated hypotheses.

## 1. Actual valuations and a finite-difference filter

Fix odd nonzero c. Write N_n=2^n+c, and start beyond any zero or negative values. Suppose there are only finitely many odd primes having unbounded valuations on N_n; call this finite set U. (Eventual e-powerfreeness for any fixed e>=2 implies U empty, since a single p^e contact repeats on an entire progression.) An odd prime q|c never divides N_n. For q not dividing 2c, put d_q=ord_q(2), s_q=v_q(2^{d_q}-1). If q divides one row, the contact exponents form one class n=n_q mod d_q. On this class write n=n_q+d_q t. If one valuation reaches s_q, dividing the unit relation by 2^{n_q} shows that the target lies in 1+q^{s_q}Z_q. The powers of 2^{d_q} are dense in this principal subgroup, by LTE (finite-level order q^{max(0,k-s_q)}). Thus arbitrarily deep actual positive contacts occur. Otherwise every contact has one constant valuation h_q<s_q, by subtracting two contact rows whose difference is divisible by q^{s_q}. Hence every contact q outside U is base-2 Wieferich and its valuation is exactly h_q times a single period-d_q indicator.

Choose a fixed progression n=r+Lu (u>=0) freezing valuations at all q in U and, if desired, any other finite excluded prime set F. To do so choose any positive r with N_r>0 and set L a common multiple of all orders ord_{q^{v_q(N_r)+1}}(2) at the finitely many odd q not dividing c; q|c and q=2 have valuation zero. The frozen valuations may be zero or positive; all these primes are canceled below. Outside U, along the progression every q either never appears or has valuation h_q times a single period-e_q indicator, where e_q=d_q/gcd(d_q,L)=ord_q(2^L). Define e_q only for q not dividing 2c.

Let S be any nonempty finite set of positive integer periods. Define the divisor-closed set M={m:m|d for some d in S}, P(X)=product_{m in M} Phi_m(X), K=deg P=sum_{m in M} phi(m), and A=lcm(S). Every X^d-1 for d in S divides P in Z[X], while P divides X^A-1. Also P(1)=0. If P(X)=sum_{j=0}^K b_j X^j, form the actual rational row combinations

    B_u = product_{j=0}^K N_{r+L(u+j)}^{b_j}.

These are well-defined nonzero positive rationals. For any scalar sequence f write P(E)f(u)=sum_j b_j f(u+j), where E is the forward shift. By equality of prime valuations,

    v_q(B_u)=P(E)[v_q(N_{r+Lu})](u).

Thus every q in U or F disappears (constant valuations and P(1)=0), and every remaining source q with e_q in S disappears because its valuation sequence is e_q-periodic and X^{e_q}-1 divides P. All remaining support consists of actual base-2 Wieferich contact primes outside U,F whose reduced order is not in S. This is exact support deletion for every u, not a statistical statement. In particular S={1,...,T} deletes ALL reduced orders <=T with degree K=sum_{m<=T}phi(m)=3T^2/pi^2+O(T log(2T)), although A grows exponentially in T. No evaluation at row index A is needed.

## 2. Simultaneous rational auxiliary primes

Fix a scale Q and growth exponent gamma=.502. Use the prior ordinary large-prime-order bank (from the named Yang and Ogarko results) to select B >> Q^gamma auxiliary ordinary primes p_i in a common dyadic subband of [Q/R,Q], such that q_i=P^+(p_i-1) divides d_{p_i}, q_i >> Q^gamma, and all q_i are distinct. The count B follows Brun--Titchmarsh grouping: there are >>Q/log Q primes in a good dyad and at most O_R(Q^{1-gamma}/log Q) primes per fixed q_i. Select exactly B=floor(c_0 Q^gamma) for fixed sufficiently small c_0>0. All q_i are odd, smaller than every p_j, and are private: q_i divides no other d_{p_j}, since q_i q_j>>Q^{2gamma}>Q. For Q large compared with the fixed L and excluded primes, q_i does not divide L, p_i does not divide Lc, p_i not in U or F, and p_i contacts no actual row (ordinary contact would be unbounded). Put e_i=ord_{p_i}(2^L), so q_i|e_i, and D=sum_i e_i <= BQ.

Choose any S as above with gcd(A,q_i)=1 for every i. Let h_i>=1 arbitrary. We claim that the reductions of the first D+max_i e_i filtered values B_u, indexed 0<=u<D+max_i e_i, generate the full finite product G=product_i (Z/p_i^{h_i}Z)^*. In particular the same finite set of actual source primes occurring in these B_u (all reduced periods outside S) generates G for every choice of heights simultaneously.

Proof by prime-order character detection. If a subgroup in a finite abelian group is proper, its quotient has a nonzero homomorphism to additive F_ell for some prime ell. Let chi=(chi_i) be such a nonzero character tuple, and define f_i(u)=chi_i(N_{r+Lu}), f(u)=sum_i f_i(u). The filtered value evaluates as chi(B_u)=P(E)f(u).

First suppose the tuple consists entirely of tame characters (each factors through F_{p_i}^*). Each f_i is e_i-periodic, so f and P(E)f obey the monic recurrence with characteristic polynomial C(X)=product_i (X^{e_i}-1), of degree D. If P(E)f vanishes on the first D rows, it vanishes for all nonnegative u. Since P divides X^A-1, this forces f(u+A)=f(u) for all u.

Choose i with chi_i nonzero. Set H=A times product_{j!=i} e_j times (e_i/q_i). It is divisible by A and all e_j for j!=i; gcd(H,q_i)=1, because q_i is private, q_i does not divide A, and q_i occurs to the first power in e_i (q_i^2>>Q). Thus f(u+tH)=f(u), and only f_i can vary. Meanwhile 2^{r+L(u+tH)} cycles exactly through a nonzero coset of the subgroup of order q_i modulo p_i. The multiplicative-character values on x+c cannot be constant on this coset: completion by the indicator characters of the subgroup bounds the absolute sum of the nontrivial multiplicative character over the coset by sqrt(p_i) (ordinary Jacobi-sum bound, p_i does not divide c). The coset has q_i>sqrt(p_i) elements and no zero of x+c since p_i is a noncontact. This contradicts constancy. The argument works even when ell=q_i or ell divides A or e_i, since it uses integer polynomial divisibility and a monic recurrence, not division by a period.

Now suppose at least one character has a nontrivial wild component at p_i. Then ell=p_i, and every other factor is trivial in the rational case: dyadic p_j ensures p_i does not divide p_j-1, and p_i!=p_j. A prime-order wild character factors through mod p_i^2 and its restriction to 1+p_i Z is a nonzero F_{p_i}-linear multiple of the first principal digit. As p_i is ordinary and does not divide L, set eta=(2^{Le_i}-1)/p_i mod p_i, which is nonzero. On putting x=2^{r+Lu} mod p_i, the first difference g(u)=(E^{e_i}-1)f(u) is

    g(u)=lambda eta x/(x+c),

where lambda in F_{p_i}^* after choosing the nonzero character. In particular g is e_i-periodic and nonconstant on every private q_i coset, since c!=0 mod p_i and all denominators are nonzero. If P(E)f vanishes throughout the stated prefix, P(E)g vanishes on the first D rows, so monic recurrence forces it identically zero. Therefore g is A-periodic. Varying by H as before contradicts nonconstancy. This proves the claim for every h tuple.

Any source prime in the selected filtered values divides some actual N_{r+L(u+j)} with u<D+max e_i and 0<=j<=K. Thus its logarithmic height is O_c(r+L(BQ+K)). The constants r,L are fixed by c and the finite frozen set, independent of S,Q,heights. For S={1,...,T}, choose T<c_1 Q^gamma with c_1>0 small enough that T<min q_i; then all hypotheses hold and T^2=O(Q^{2gamma})=o(Q^{1+gamma}). The source prime height cost is O_{c,F}(Q^{1+gamma}) as in the unfiltered bank, even after deleting every reduced period <=c_1 Q^gamma. In contrast freezing all those periods by one progression would use a modulus growing exponentially with T. At least B distinct actual Wieferich source primes outside the deleted set are required, since the full auxiliary product contains B independent quadratic characters.

## 3. Nonsplit ray-bank extension

The same operator applies in the previous binomial-field setup: theta^m=-2/c, Kfield=Q(theta) of degree m (Eisenstein at 2 for reciprocal polynomial after clearing denominators), beta_t=1-2^t theta, Norm beta_t=1+2^{mt+1}/c. Choose t=t0+Lu freezing ideal valuations at the fixed finite excluded rational primes, including ramified primes and all primes where unbounded actual norm contact was possible. Under the finite-U hypothesis, every nonexcluded rational contact has constant depth h_q<s_q. For each prime ideal over it, the valuation on beta_t is periodic with period e'_q=ord_q(2^L): at good unramified q with q not dividing the field discriminant or 2c, equality of 2^t mod q^{s_q} on each tame phase forces equality of beta_t modulo q^{s_q}, and each ideal valuation is <= the rational norm valuation h_q<s_q. Thus periodicity is exact even when several residue components are present. (The discarded ramified/denominator primes are fixed and frozen.) Form B'_u=product_j beta_{t0+L(u+j)}^{b_j}. Its ideal support has no frozen primes and no source q with e'_q in S. This does not require that each prime ideal contact has just one phase; periodicity suffices.

Use the previous nonsplit auxiliary bank for which p_i good (unramified, squarefree polynomial reduction), q_i>m sqrt(p_i)+m, and q_i private. The full tame proof is identical: on the private coset, the nonzero residue-ring character cannot be constant by the prior function-field Dirichlet character bound <=m sqrt(p_i), including nonprincipal imprimitive characters. If ell=p_i supports nontrivial wild character at i and possible tame characters at other factors, set g=(E^{e_i}-1)f. The other components are e_j-periodic; component i is a nonzero F_{p_i}-linear functional of eta theta x/(1-theta x), where x=2^{t0+Lu}, eta!=0. It is nonconstant on the private q_i coset by the previously proved distinct-pole argument of degree <=m. Hence g has the monic recurrence of degree D. Vanishing P(E)f on D+max e_i rows forces P(E)g identically zero; consequently g A-periodic, contradicted by variation along H holding others constant. Thus the filtered actual elements still generate the full product (O_K/p_i^{h_i}O_K)^*, and their ideal classes generate the corresponding finite ray-kernel as in the previous note. Log rational source prime height O(m(r+L(BQ+K))), or O(m Q^{1+gamma}) for fixed frozen progression and T<c_1Q^gamma. The same growing-degree range m<=Q^{gamma-1/2-eta} and gcd(m,L*)=1 from the earlier growing-degree theorem survives the filter, with field-specific support banks and no assertion of simultaneous field uniformity.

The proof relies on the earlier nonsplit character estimate and distinct-pole lemma, not a new independent analytic estimate. Scope: real fixed shifted-power arithmetic with exact deletion of all low source periods; none of these residue-generation necessities by itself contradicts the hypothesized finite unbounded-contact source pool or proves squarefree infinitude.

## 4. Unconditional directed owner-to-owner principal-unit generation

No ordinary auxiliary prime density theorem is needed for this section. Keep the fixed progression and finite-U hypothesis of §1. Let p be an actual contact prime outside U,F, with contact phase u=u_p mod e where e=ord_p(2^L). Let h be its constant positive valuation, and write s*=v_p(2^{Le}-1). Then h<s* (indeed h<s_p). Put k=s*-h>=1. Take any finite period set S containing e, whose least common multiple A is coprime to p. Use the same P and B_u from §1. Write P(X)=(X^e-1)R(X), with R in Z[X].

Normalize the actual rows at p by

    U_p(u)=N_{r+Lu}/p^{v_p(N_{r+Lu})}.

Each is a p-adic unit. Since the valuations of rows are e-periodic at p, the step ratio is

    U_p(u+e)/U_p(u) = N_{r+L(u+e)}/N_{r+Lu}
      = 1 + 2^{r+Lu}(2^{Le}-1)/N_{r+Lu}.

It is in 1+p^k Z_p for every u. On a contact phase it has exact principal depth k, while off the contact phase it has depth s*=k+h>k. Define g(u) in F_p by the first depth-k digit of this ratio, i.e. (U_p(u+e)/U_p(u)-1)/p^k mod p. This is an e-periodic sequence supported on the single contact phase, with a nonzero constant there. Indeed, on any phase the numerator 2^{r+Lu} mod p is unchanged by step e. On the contact phase the denominator N/p^h is a unit and changes by a multiple of p^{s*-h}=p^k on step e; hence its residue is unchanged.

Every B_u equals the same product of normalized U_p(u+j)^{b_j}, because the p valuations cancel exactly. Using P=(X^e-1)R, it is also the product of step ratios (U_p(u+j+e)/U_p(u+j))^{[X^j]R}. Consequently B_u is in 1+p^k Z_p for every u, and its first depth-k digit is R(E)g(u), since multiplying units at depth k adds their first digits and this holds also for negative integer exponents.

The polynomial X^A-1 is squarefree over F_p because p does not divide A. Since P divides X^A-1, P is squarefree modulo p. Therefore R is coprime to X^e-1 modulo p, and a Bezout identity implies R(E) is invertible on e-periodic F_p sequences. In particular R(E)g is nonzero and e-periodic. There is some 0<=u<e for which B_u has EXACT principal depth k at p. Notice the source prime p itself is absent from B_u, as are all other sources with reduced period in S and all frozen primes.

For finitely many actual bounded-depth owners p_i outside U,F, require e_i=ord_{p_i}(2^L) in S and gcd(A,product_i p_i)=1, and set k_i=v_{p_i}(2^{Le_i}-1)-h_i. For every B_u, simultaneously B_u in 1+p_i^{k_i}Z_{p_i}. For each i one of the first max_i e_i filtered values has exact principal depth k_i at p_i. LTE, or the cyclic structure of the principal units at an odd prime, implies that this element generates the full subgroup 1+p_i^{k_i} mod p_i^{H_i} for any H_i>k_i. Those subgroups have pairwise coprime orders (powers of distinct p_i); a subgroup of their product projecting surjectively on each factor is the full product. Hence the first max e_i filtered values generate the simultaneous full principal-unit product, for any choice of heights H_i>k_i, using no auxiliary prime distribution result. The underlying rational prime source heights are bounded by O_c(r+L(K+max_i e_i)). This is a local statement on the filtered rational row values; it does not assert each underlying source prime individually lies in these deep principal-unit subgroups.

### Directed owner escalation

Take a single actual bounded-depth source p outside U,F and set S={1,...,p-1}. Its reduced order e divides p-1 and hence belongs to S; A=lcm(1,...,p-1) is coprime to p. The exact-depth filtered B_u found above has all prime support at actual bounded-depth contact primes q outside U,F with reduced order e_q>p-1. Thus each such q>p, since e_q divides q-1. Furthermore at least one such source q in this rational product satisfies

    v_p(q^{p-1}-1) <= k=v_p(2^{Le}-1)-h.

For otherwise every prime factor in its numerator and denominator would have (p-1)st power 1 modulo p^{k+1}, forcing B_u^{p-1}=1 modulo p^{k+1}, contrary to exact v_p(B_u-1)=k and p-1 prime to p. The chosen q satisfies log q=O_c(r+L p^2), since K=sum_{m<p}phi(m)=O(p^2), u<e<p. If p does not divide L, then k=s_p-h. In particular for a squarefree contact at a base-2 Wieferich prime of exact native depth s_p=2, after excluding p|L, there must exist a strictly larger actual Wieferich contact prime q with e_q>=p and p ordinary to base q, that is v_p(q^{p-1}-1)=1.

There is at least one bounded-depth contact outside any fixed frozen set under finite U: otherwise all actual positive rows on the fixed progression would have only the frozen constant valuations and hence be equal, contradiction to their strictly increasing values. Iterating the preceding explicit step gives an infinite directed chain of actual base-2 Wieferich contact primes p_1<p_2<... outside U,F, with

    e_{p_{i+1}} >= p_i,
    log p_{i+1} <= C_{c,r,L} p_i^2,
    v_{p_i}(p_{i+1}^{p_i-1}-1) <= v_{p_i}(2^{L e_{p_i}}-1)-h_{p_i}.

For sufficiently large chain primes p_i not dividing L, the last bound is s_{p_i}-h_{p_i}. Under eventual squarefreeness, one may simply use L=1, r beyond the threshold, h_p=1, and therefore the last bound is s_p-1. This chain imposes actual cross-base local arithmetic between successive owners, not just a size or rank inequality. It does not rule out the hypothetical chain: no theorem presently forces a larger source q to be Wieferich relative to an earlier one. In particular it does not settle eventual squarefreeness or squarefree infinitude.
## 5. Arbitrarily high rank sources at one fixed owner: allow p-primary deletion

Still with no auxiliary prime distribution theorem, retain an actual bounded-depth owner p, e,h,k as in §4. Now let S be any finite period set containing e, with A=lcm(S), without requiring gcd(A,p)=1. Put a=v_p(A/e)=v_p(A), since e divides p-1. The factorization P=(X^e-1)R still shows B_u in 1+p^k Z_p for every u. We claim that one of the first e p^{a+1} filtered values has principal depth in [k,k+a].

Indeed write X^A-1=P(X)C(X) in Z[X]. If all B_u for u>=0 were 1 modulo p^{k+a+1}, the multiplicative C(E) combination of the B_u would be 1 modulo this modulus. But that combination is U_p(u+A)/U_p(u), exactly the A-step actual row ratio (normalization is unchanged because e divides A). On its contact phase it has exact depth k+a: the numerator difference has depth v_p(2^{LA}-1)=v_p(2^{Le}-1)+v_p(A/e) by LTE, and the denominator N has depth h. This is a contradiction.

To reduce to a short finite prefix, note that for any u, step M=e p^{a+1} preserves its contact phase and

    U_p(u+M)/U_p(u) = 1 + 2^{r+Lu}(2^{LM}-1)/N_{r+Lu}

has depth at least k+a+1, by the same LTE calculation at contacts and an even larger depth off contacts. Thus U_p, and therefore B_u, is periodic modulo p^{k+a+1} with period M. If the first M values were all 1 at this modulus, all values would be, contrary to the previous argument. This proves the claimed depth interval. It avoids evaluating the exponentially large A-step row; that step is used only as an exact algebraic contradiction to global vanishing.

In particular let S={1,...,T}, for arbitrary T>=e, even T>=p. Then a=floor(log T/log p), M=e p^{a+1}<=epT, and K=sum_{m<=T}phi(m)=O(T^2). For each such T there is an actual bounded-depth base-2 Wieferich source prime q outside U,F with

    e_q>T,    log q=O_c(r+L(T^2+epT)),
    v_p(q^{p-1}-1)<=k+floor(log T/log p).

The last inequality follows exactly as in §4: the filtered B_u has depth <=k+a, and would have greater depth after raising to p-1 if every source factor did. For fixed p, this supplies arbitrarily high rank actual sources q with a logarithmically growing bound on their cross-base depth at the *fixed* owner p. It is stronger than the increasing-owner chain in the particular fixed-p direction, though its depth bound grows.

For several owners p_i with e_i in S, let a_i=v_{p_i}(A), k_i as before, and take the first max_i (e_i p_i^{a_i+1}) filtered values. Their image is contained in the product of principal groups of depths k_i. At each p_i one value has exact depth j_i between k_i and k_i+a_i (where j_i is the minimum over the whole prefix). The subgroup generated in any finite product modulo p_i^{H_i} projects onto 1+p_i^{j_i}, by cyclic principal-unit structure; these projections are of pairwise coprime orders. Hence the generated subgroup contains the full product of depths k_i+a_i, simultaneously at arbitrary heights H_i, and is contained in the full product of depths k_i. For S={1,...,T}, all sufficiently large T exceed the fixed e_i and the source prime log-height bound is O_{c,r,L,p_i}(T^2). This is exact principal-unit generation by actual high-period source combinations, without a primality density assumption.

A bounded-depth variant for arbitrary T is also immediate from §4: take S consisting of all 1<=d<=T coprime to p, with T>=e. Then A is coprime to p, so one filtered B has exact depth k, and every surviving source q either has e_q>T or p|e_q. Consequently either infinitely many actual source q have cross-depth <=k at p, or at least one actual source q with p|e_q has cross-depth <=k. In fact if no such p-divisible-period witness exists, arbitrary T forces arbitrarily high rank witnesses of cross-depth <=k, not merely the logarithmic-depth bound. Neither alternative is contradicted by existing results.
