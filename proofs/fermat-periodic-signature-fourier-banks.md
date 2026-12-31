# Periodic-signature Fourier banks: logarithmic-power growth of actual primitive companions

31 December 2026. AI-assisted unconditional partial theorem, using finite-field Fourier decomposition and weighted squarefree products of primes in fixed residue classes. Stronger growth in the genuinely nonconstant lower-signature branch of an actual W anchor, not a direct W exclusion.

## Theorem (sign version)

Let fixed even integer B>=2, p an actual odd prime, N=ord_p(B)>2 even, h=v_p(B^N-1)>=2. Write L_p for the normalized principal-unit logarithm as in the mixed-rank transfer theorem. For a sign sigma∈{-1,+1}, let
    F(a)=L_p(B^a+sigma) mod p,  a∈U=(Z/N Z)^×,
using any positive representative. It is well-defined because N>2 and B^N≡1 modp², and for unit a the arguments are p-units. Suppose F is nonconstant. Let χ0 be any nontrivial multiplicative character of U with nonzero finite-field Fourier coefficient of F, and put k0=ord(χ0)>=2, delta=1-1/k0>=1/2. Then there are
    >>_(B,p,N) log X (loglog X)^delta
distinct actual native orders <=X of the same sign (odd order d for minus, twice odd d for plus, odd part coprime N), each supporting a genuine primitive rational prime q' with L_p(q')≠0 mod p. In particular p is ordinary, exact depth one, in each of these prime bases q'. There are at least
    >>_(B,p,N) loglog Y (logloglog Y)^delta
such distinct actual q'≤Y (using order bound X=floor(log_B(Y-1))). Implied constants may be extremely small as they depend on the fixed anchor and finite-field coefficients. No condition on the numerical height p beyond N<p. No assertion that q' is ordinary to the original base B.

## 1. Character expansion and nonzero residue count vector

Since |U|=phi(N)<p, choose finite field F_Q of characteristic p containing all roots of unity needed for characters of U (e.g. exponent divides Q-1). Fourier expansion gives
    F(a)=sum_χ c_χ χ(a).
These characters are a basis by the usual finite abelian character orthogonality (the group order is invertible in F_Q).

Let G={g∈U:χ0(g)≠1}, a nonempty set of residue classes with cardinality delta·phi(N). Let d be squarefree, all of whose prime factors are in G. Then d is odd and coprime N. For minus sign set E(d)=L_p(Phi_d(B)) modp; for plus sign set E(d)=L_p(Phi_(2d)(B)) modp. By cyclotomic product factorization and Mobius inversion, because each divisor of d is a unit modN and odd,
    E(d)=sum_(a|d) μ(d/a) F(a)=sum_χ c_χ prod_(q|d)(χ(q)-1).
If every residue class g in G occurs at least once, the surviving characters are exactly those with χ(g)≠1 for all g∈G. This includes χ0. In terms of counts n_g of prime factors in each residue class, the sum is
    sum_surviving χ c_χ prod_(g∈G)(χ(g)-1)^(n_g).      (1)
Let T=Q-1, a common order for all these nonzero factors. As a function of n_g modT, the product for each surviving χ is a character of (Z/TZ)^G with values in F_Q. These characters are distinct: if χ(g)-1=χ'(g)-1 for every g∈G then χ and χ' agree on G, which generates U. Indeed the complement of any proper subgroup H generates U, since for g0 outside H and any h∈H both g0 and g0 h are outside H, and their quotient is h. Thus the characters in (1) are linearly independent, again by orthogonality because p∤T. Since c_(χ0) is nonzero, there is at least one fixed residue-count vector (b_g modT) for which (1) is nonzero. Every d with all n_g positive and these counts has E(d)≠0.

## 2. A large reciprocal seed mass via a finite product distribution

For Y large take all primes q<=Y^epsilon in G, with a small fixed epsilon>0 to be chosen. Put independent Bernoulli inclusion probability 1/(q+1) on each. Their squarefree product d ranges over a finite set, with probability proportional to 1/d, normalization
    Z_Y=prod_(q<=Y^epsilon,q∈G)(1+1/q)
        ≍_(N,epsilon) (log Y)^delta
by the prime reciprocal Mertens theorem in fixed reduced arithmetic progressions (ordinary PNT suffices, by fixed-modulus error and partial summation). The counts n_g across classes are independent. Each n_g modT converges to the uniform distribution: for any nontrivial complex T-th root lambda, the characteristic expectation is the product of 1-u_q+u_q lambda, u_q=1/(q+1), over primes of its class, whose absolute value tends to zero since |1-u+u lambda|²=1-2u(1-u)(1-Re lambda) and sum u_q diverges. Also n_g=0 has probability tending to zero because that sum diverges. Consequently the probability all counts are positive and have the fixed nonzero residue vector is >=c>0 for large Y (e.g. half T^(-|G|)), independent of epsilon once fixed.

The expected log d is sum log q/(q+1) over these primes <= C epsilon log Y by elementary Mertens over all primes. Choose fixed epsilon small enough that C epsilon<c/2. Markov's inequality then shows the additional condition d<=Y retains probability at least c/2. Thus
    sum_(squarefree d<=Y with E(d)≠0 and all above conditions) 1/d
        >> (log Y)^delta.                              (2)

## 3. Actual primitive seed extraction and disjoint rays

Exclude the finitely many d<=N. We can exclude all d with any nonnative factor in the indicated Phi layer at finite total reciprocal cost. For odd nonnative prime q, cyclotomic LTE says the index is ord_q(B) q^a (a>=1). Since d is squarefree odd, this forces a=1 and d=q ord_q(B) for minus, or d=q ord_q(B)/2 for plus (the latter order necessarily even). Each q contributes at most one such d per sign. Since ord_q(B)>=log(q+1)/log B, their total reciprocal mass is bounded by
    2 log B sum_q 1/[q log(q+1)] < infinity
by Chebyshev or prime summation. Prime 2 is absent since B even. Hence removing all these exceptional d from (2) preserves its growth.

For each remaining d, the nonzero E(d) and actual prime factorization give an actual native prime q_d of order d or2d with L_p(q_d)≠0 mod p. Its size is <=B^d+1, and q_d>d>N, so q_d∤N and q_d≠p (p has even order N, could not have minus odd order, or plus order2d>N). Distinct d give distinct q_d. These satisfy all hypotheses of the prior [actual companion-ray transfer](fermat-actual-companion-ray-transfer.md) at s=1<h. Every block of f=ord_N(q_d)<=phi(N) consecutive ray indices j contains an active native prime from rank d q_d^j or2d q_d^j respectively. The possible imprimitive prime q_d occurs exactly once; any other imprimitive prime would divide d and require q_d^j dividing its order <=that prime-1<q_d, impossible already for j>=1. Thus extraction succeeds on every selected index without a d-dependent cutoff.

Rays from distinct d are disjoint at all indices: q_d is the largest prime divisor of odd part d q_d^j because q_d>d; equality of these odd parts forces q_d=q_d', hence d=d' by exact native order and then j=j'. For d<=Y=c0 log X with c0 sufficiently small depending B,N, log q_d<=2d log B and log(2d)=o(log X). Thus the number of j>=1 with the relevant native order <=X is >=log X/(8d log B)>=2phi(N) for large X. The block-density lower bound yields >=log X/(16 phi(N)d log B) active native ranks. Summing over (2) proves the announced Omega(log X (loglog X)^delta) estimate. The corresponding prime q' divides B^rank±1 with exponent at most rank, giving the stated actual prime-height count (if plus use B^rank/2+1, and the looser bound B^rank+1 suffices).

## 4. Actual base-two prime-rank dichotomy

For B=2, N=2r with r>=5 an odd prime, if both unit-sign functions F_- and F_+ are constant modp, then the entire lower full-order signature profile is zero modulo p. Indeed F_-(1)=L_p(1)=0, so F_-=0; write F_+=C. Every even nonzero exponent modulo N is of the form 2a with a odd coprime N (choose parity by adding r), and factorization gives L_p(2^(2a)-1)=F_-(a)+F_+(a)=C. All odd exponents except r correspond to F_-=0, and at exponent r one has 2^r-1≡-2 modp², hence L_p=0. Thus the full pattern on 1,...,N-1 is zero for odds, C for evens. In particular L_p(3)=C, L_p(7)=0, and L_p(63)=C by exponent 6<N. But 63=3²·7, so additive L gives L_p(63)=2C; hence C=0. Mobius inversion forces all lower C_d=L_p(Phi_d(2)) modp zero for d<N.

Consequently for an actual native prime-rank W owner with a nonzero first lower full-order signature there is at least one sign satisfying the theorem, giving at least square-root-logarithmic-power growth in the active companion rank count. In the genuinely zero branch, the earlier cubic height floor and mixed-rank all-layer transfer apply instead. No assertion that either branch is impossible.

Scope: This argument combines genuinely fixed lower signatures with actual native prime extraction; the finite-field Fourier step is exact and there is no random assignment of prime orders. The random finite product is only a device to count reciprocal mass. It yields ordinary cross-base contacts at p, not depth-one in original base B. If all extracted q' in a branch were W for base B, it would instead force a large asymmetric W bank; excluding that W alternative remains the central obstacle. No priority claim.

---

## Appendix: General periodic gcd-coset Fourier growth and universal superlog mixed rays

31 December 2026. Companion to the independently audited periodic-signature Fourier bank and mixed-rank depth-one transfer. This gives the same log-power growth for any non-gcd-dependent periodic profile, no odd-sign restriction on native orders, and an unconditional superlog count even in the zero/gcd-dependent branch. No original-base ordinary conversion or squarefree-infinitude result.

## 1. General gcd-coset Fourier extension

Fix even B>=2, actual p odd, N=ord_p(B)>2 even, h=v_p(B^N-1)>=2. By the audited mixed-rank decomposition at s=1, for every positive n,
    L_p(B^n-1)=F(n modN)+1_{N|n}L_p(n/N) modp,        (1)
where F(z)=L_p(B^z-1) for z nonzero modN and F(0)=L_p(B^N-1).
For each divisor d0|N define on U=(Z/N)^×
    G_(d0)(a)=sum_(b|d0) μ(d0/b) F(b a modN).

Suppose F is not solely a function of gcd(z,N). Then some G_(d0) is nonconstant. Indeed the unit orbits on Z/N are exactly the gcd classes: any residue z of gcd a|N has z≡a u modN for a unit u, by extending its unit modN/a to a unit modN using CRT (prime powers dividing N but not N/a may be chosen arbitrarily among units). Thus some F(a u) varies with u. By ordinary divisor Mobius inversion F(a u)=sum_(d0|a)G_(d0)(u), so at least one transform is nonconstant.

Fix such d0; expand G_(d0) over multiplicative characters of U in finite characteristic p field. Take any active nontrivial χ0 of order k0>=2, delta=1-1/k0>=1/2. For squarefree m composed of primes in G={g∈U:χ0(g)≠1}, all m odd coprime N. At rank d=d0 m, the periodic Mobius convolution of (1) is exactly
    sum_(a|m) μ(m/a) G_(d0)(a).
The additive term can occur only if d0=N; then its value is zero for m with at least two distinct prime factors (see audited mixed-rank decomposition, since m is not a prime power). Thus the nonzero residue-count-vector construction and weighted finite Euler product proof from the audited Fourier note applies verbatim to these m:
    sum_(m<=Y/d0, E_1(d0 m)≠0 under the chosen counts) 1/m
       >>_(p,N,d0) (log Y)^delta.
We may remove m=1 and prime m (total reciprocal mass O(loglog Y)) without affecting the power-log growth. Multiplying by fixed factor 1/d0 gives the same bound for reciprocal sum over seed ranks d<=Y.

Remove all imprimitive exceptions at finite reciprocal cost. For any odd nonnative prime q in Phi_(d0 m)(B), d0 m=ord_q(B) q^u for u>=1. If q|d0 then m divides ord_q(B)<=q-1<=N-1, so only finitely many such m. Otherwise q|m squarefree, u=1, and d=q ord_q(B). Hence for each such q the reciprocal rank cost is <=log B/[q log(q+1)], which sums. Prime 2 absent because B even; p not among these ranks because its native/imprimitive ranks N p^u have no unit prime factors in m (indeed p≡1 modN excluded from G). For all remaining large d, choose a true native seed prime q>d>N with L_p(q) nonzero modp from additivity and E≠0. All seeds q distinct by exact order d, and q∤N.

For d0<N, N∤d q^j for any j, because d0 proper divisor and m q^j coprime N. Thus (1) contributes only a periodic term at all those ranks. As q^j is periodic modN with period f=ord_N(q)<p, the cyclotomic Mobius sum for d q^j is a periodic first difference across j (q∤d since q>d). In any block of f successive j>=1 its sum is zero. Imprimitive q occurs exactly once, while any other imprimitive t|d is impossible as q>d>=t and q^j would divide ord_t(B)<=t-1. If all native factors within a block had L_p zero modp, each layer signature would instead equal L_p(q), and total f L_p(q)≠0. Hence every block contains an actual active native companion at rank d q^j. This is the same periodic-log transfer argument without requiring odd d, because the p-unit condition comes simply from N∤d q^j.

If d0=N, then q≡1 modN, periodic difference is zero in every layer, and the additive part at N m q^j is also zero because m q^j is mixed. Subtracting the imprimitive q shows every j>=1 supports an active actual primitive q' in this case. No additional hypothesis.

Rays from distinct seed orders d are disjoint because q>d is their largest prime divisor. For d<=c log X with c sufficiently small depending N,B, each ray contributes >>log X/d active ranks <=X since q<=B^d and block length f<=phi(N). Summing the weighted seed lower bound yields
    >>_(B,p,N,d0) log X (loglog X)^delta
distinct actual native orders <=X admitting p-ordinary prime bases. At prime height Y' similarly >>loglog Y' (logloglog Y')^delta actual q'<=Y', by native bound q'<=B^rank. These are true companions in fixed base B with p ordinary at the varying companion base, not proof they themselves are ordinary in B.

## 2. Universal superlog mixed-rank count, including gcd-dependent zero branch

For any actual W anchor as above, the audited mixed-rank depth-one transfer constructs for each auxiliary prime ell≡1 modN, ell≡1+p modp², ell>B^N a native q_ell of order N ell, with L_p(q_ell) modp nonzero. Every layer N ell q_ell^j has aggregate E_1 zero (periodic cancellation across q_ell≡1 modN and mixed additive term). Aside from q_ell, no imprimitive factors occur even for j=1: a nonnative t≠q_ell would divide N ell and require q_ell^j|ord_t(B), impossible since q_ell>N ell>=t. Hence every j>=1 extracts an actual active primitive q' of that rank.

All rank rays N ell q_ell^j across distinct ell are globally disjoint because q_ell>N ell is their largest prime factor, and q_ell's exact native order identifies ell. For ell<=c log X with small c depending B,N, log q_ell<=N ell log B, giving >>_(B,N) log X/ell ranks <=X from that seed. The auxiliary primes comprise the fixed reduced CRT class mod Np², so their reciprocal sum up to c log X is ≍_(p,N) logloglog X. Therefore universally there are
    >>_(B,p,N) log X logloglog X
actual distinct active native orders <=X, and correspondingly
    >>_(B,p,N) loglog Y loglogloglog Y
actual distinct q'<=Y with L_p(q')≠0 modp. This beats the fixed finite ray bank even in the zero/gcd-dependent branch.

For each fixed anchor p, classify every extracted candidate q' as ordinary or W at original base B. The theorem gives an unconditional actual dichotomy in every such ray: either a true original-base depth-one native prime is among the active factors, or there is a W prime q' for which p is nevertheless ordinary in base q' (asymmetric cross-base W profile). If only finitely many W primes of that asymmetric type exist, every sufficiently late layer on all these rays must contain an actual ordinary original-base companion.

Even the weaker hypothetical condition liminf_(Y→∞) #W_B(Y)/loglog Y<infty implies a divergent reciprocal sum of auxiliary ell whose rays supply infinitely many original-base ordinary companions. Indeed let E be the seed set whose rays have only finitely many such ordinary companions (select one active q' per layer deterministically; if no active ordinary factor exists, the selected q' must be W). Each fixed ell in E then contributes at least (1/log q_ell+o(1)) log X W-native orders <=X, or the corresponding lower count divided by loglog Y at prime height Y. Disjointness permits summing any finite subset E0, and log q_ell<=N ell log B. Hence finite liminf of W_B(Y)/loglog Y forces sum_(ell∈E)1/ell finite. Total auxiliary reciprocal mass diverges by Dirichlet Mertens. The claimed conditional ordinary-ray abundance follows.

This last paragraph is a conditional conversion, not an unconditional upper bound for W primes. Even under ordinary-ray abundance, an arbitrary singleton repeated owner can coexist with the depth-one factors, so fixed squarefree infinitude still does not follow.

---

## Appendix: Direct dense primitive-order counts from periodic signature Fourier banks

31 December 2026. AI-assisted unconditional follow-through to the audited sign Fourier and general gcd-coset banks. The structured ray growth theorems remain useful, but a one-large-prime completion gives much larger absolute counts of actual genuine native seeds in the nonconstant periodic-profile branch. No original-base depth-one conversion or fixed-shift squarefree-infinitude conclusion.

## Theorem

Under the sign-version Fourier bank hypotheses (or its general gcd-coset extension), let χ0 be a surviving nontrivial character of order k0, delta=1-1/k0>=1/2, and G the complement of its kernel in the unit group. Then for all sufficiently large X, there are

    >>_(B,p,N) X/(log X)^(1-delta)

distinct native orders <=X (with the corresponding sign and order restrictions) admitting a genuine native prime q with L_p(q) modp nonzero. More strongly the orders can be taken in an interval of fixed upper-to-lower ratio (e.g. [X/2,X] after rescaling by the fixed d0 or 2 sign factor). At actual prime height Y this gives

    >>_(B,p,N) log Y/(loglog Y)^(1-delta)

distinct rational primes q<=Y in which anchor p is ordinary. These counts are direct native seeds, stronger numerically than the previous persistent-ray subfamilies; those rays additionally give structural periodic inheritance.

Proof. Recall the audited Fourier bank: for a squarefree product m of primes in G, if each residue-class count n_g is positive and congruent to a prescribed b_g modulo fixed T, then its actual relevant cyclotomic signature is nonzero. This was proved by finite-field character independence. In the gcd-coset version the rank is d0 m with fixed d0|N, and if d0=N we additionally require m to contain at least two prime factors so the additive native-prime-power term vanishes.

Fix a residue g0∈G. We first choose SMALL squarefree m with m<=X^epsilon, for fixed 0<epsilon<1/2, every class count positive, and counts congruent b_g-1_{g=g0} modulo T. The weighted finite-product construction of the previous theorem applies without change to this modified target vector and upper product cutoff X^epsilon: use primes in G up to (X^epsilon)^epsilon' for a sufficiently small fixed epsilon'>0, and independent inclusion probabilities 1/(q+1). Its normalization is ≍_(p,N,epsilon,epsilon') (log(X^epsilon))^delta ≍(log X)^delta by fixed-AP Mertens, the modified count vector has fixed positive probability by finite Fourier/independence, and Markov on log m retains a positive fraction with m<=X^epsilon. Consequently

    sum_(admissible small m<=X^epsilon) 1/m >> (log X)^delta.

For each such m append a prime ell≡g0 mod N with

    X/(2m)<ell<=X/m.

The fixed-modulus prime number theorem uniformly supplies >>_N X/(m log X) such primes, since their lower endpoint is >=X^(1-epsilon)/2 and tends polynomially to infinity. For large X each ell exceeds m because epsilon<1/2, so ell is distinct from all factors of m, and is the largest prime factor of d=m ell. The resulting d lie in (X/2,X], are squarefree and contain only primes in G. Their counts hit the actually nonzero signature vector b_g, since adding ell increments exactly g0. The count-weight construction kept every n_g positive; d has at least two factors since m is nonempty. Every pair (m,ell) produces a distinct d because its largest prime recovers ell and then d/ell=m. Thus summing gives

    # such d in (X/2,X] >> X/(log X)^(1-delta).        (1)

For the plus-sign rank 2d rescale X by 2; for gcd-coset ranks d0 d rescale by d0, which is fixed. These ranks have nonzero actual cyclotomic signature modulo p.

Discard imprimitive exceptions at negligible counting cost. In the sign version a nonnative odd q must satisfy d=q ord_q(B) (minus) or d=q ord_q(B)/2 (plus), because d is odd squarefree. In the gcd-coset version, imprimitive q|d0 cannot occur for large d because the unbounded variable part d then divides ord_q(B)<=q-1 with q fixed; otherwise q|d implies its valuation in the squarefree variable part is one, and d0 d=q ord_q(B). Prime 2 is absent as B even; p cannot appear in any of these ranks since its native/imprimitive orders are N or N p^a, and the variable primes in G exclude p (p≡1 modN). In every nontrivial imprimitive exception we have q ord_q(B)<=2X up to fixed harmless rescaling. Because ord_q(B)>=log(q+1)/log B, this forces q=O_B(X/log X): split q<sqrt X and q>=sqrt X, in the latter case log(q+1)>=0.5log X. Prime counting bounds their number by O_B(X/log²X), and each q determines at most one rank per sign or fixed d0. This is negligible relative to (1), since delta>0. The actual nonzero log signature on every retained layer then supplies a genuine native prime q with nonzero L_p modulo p by additive prime factorization. Distinct retained ranks give distinct q by exact native order. Their height is bounded by B^rank+1, so replacing X by floor(log_B(Y-1)) gives the asserted actual prime count. As before these q are ordinary as varying prime bases at the fixed p, not necessarily ordinary to the original B.

## Universal direct seed count

Even without nonconstant profile, the mixed-rank theorem gives for every auxiliary prime ell in a single reduced CRT class (ell≡1 modN and ell≡1+p modp², ell>B^N) a genuine active native prime q_ell of order N ell. Hence fixed-modulus PNT directly implies >>_(p,N) X/log X distinct active orders <=X at every anchor, and >>_(B,p,N) log Y/loglog Y actual primes q_ell<=Y. The prior superlog mixed rays give additional structure, but are not needed for this unconditional absolute seed count. The nonconstant Fourier branches improve the universal count by a positive power of log X.

These stronger order counts do not prove original-base ordinariness of the companions. They sharpen the actual cross-base obstruction: absent sufficiently many depth-one companions, the fixed base B must have a comparably large asymmetric W bank where p remains ordinary in the prime bases q. No fixed-shift closure and no priority claim.

---

## Appendix: Near-linear active order growth on rough shifted prime ranks

31 December 2026. Small exact corollary of the audited direct dense Fourier seed theorem, relevant to hypothetical eventual +1 prime-rank failure.

At an actual W anchor p with base B and even order N, h>=2, the unit-sign functions F_sigma(a)=L_p(B^a+sigma) modp are even in a on (Z/N)^*. Indeed the exact reflection log identity at h gives F_sigma(N-a)-F_sigma(a) divisible by p^(h-1), which is zero modp. Thus their finite-field Fourier coefficients at odd characters (χ(-1)=-1) vanish by the substitution a→-a; p odd makes 2 invertible.

Take B=2 and native order N=2r for an odd prime r>=5, so U≅F_r^*. If r≡3 mod4, an even multiplicative character has order dividing (r-1)/2 (the even characters form the annihilator of {±1}). Let K>=2 be any fixed integer. There are infinitely many primes r≡3 mod4 with (r-1)/2 divisible by no prime <=K: impose r≡-1 mod each odd prime <=K, and r≡3 mod4, by CRT and Dirichlet. These are reduced classes, and for odd q<=K, r-1≡-2 nonzero modq. The quotient is odd by r≡3 mod4. Every nontrivial even character then has order>K.

Consequently at any actual native W anchor on such r, either the full lower first-wild profile is zero (both sign functions constant, as proved in the audited Fourier-bank dichotomy, and the previous cubic anchor-height floor applies), or some sign is nonconstant and has a nontrivial even active character of order k>K. The direct dense Fourier theorem then supplies

    >>_(p,r,K) X/(log X)^(1/k) >= c_(p,r,K) X/(log X)^(1/K)

distinct actual same-sign native orders in a comparable dyadic interval <=X, each with a primitive prime q at which the fixed anchor p is ordinary in base q. At actual prime height Y the count is >=c log Y/(loglog Y)^(1/K). For fixed r the constants may depend on its anchor p, as in the direct theorem.

If all sufficiently large prime ranks r of 2^r+1 were nonsquarefree, then each such r (excluding r=3) would have an actual native W prime of order 2r, by LTE at the fixed squarefree seed 3. Thus on an infinite subset of those forced W anchors there must be either zero lower profiles (with the cubic height restriction), or the nonconstant alternative above for arbitrarily large prescribed K. This is a dichotomy restricting hypothetical failure, not a contradiction: the active primitive q may themselves be ordinary or W in base 2, and the near-linear order count does not by itself preclude either. No priority claim.
