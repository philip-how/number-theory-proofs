# Synchronized actual auxiliary-order contacts on one exponent progression

29 December 2026. AI-assisted research note, no priority claim. The main step is an elementary exact-order contact construction plus ordinary CRT, not a squarefree-infinitude theorem. Conditional square-depth synchronization is stated separately with its explicit Wieferich-count premise.

## 1. The elementary extension with a free reciprocal exponent

In the [exact auxiliary congruence theorem](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-exact-auxiliary-order-congruence-banks.md), with K=0, the small t=1 or2 can be replaced by ANY positive integer h prime to the ordinary auxiliary ℓ, provided ℓ∤v and ℓ∤u−ε2^h v. Indeed for r=ℓ, m=ℓ^j, U=u^ℓ, V=ε2^h v^ℓ, R=U^(ℓ^(j−1)), S=V^(ℓ^(j−1)), the same valuations give

    v_ℓ(R^ℓ−R)≥j+1,  v_ℓ(S^ℓ−S)=j,

while R−S≠0 modulo ℓ by the assumed rational-difference condition. Therefore Φ_m(U,V)≡1 modulo ℓ^j but not ℓ^(j+1). Every rational prime factor has p≡1 modm; the nonzero norm coefficient forces some p with v_ℓ(p−1)=j and ℓ∤v_p(Φ_m(U,V)). The ratio (εu/v)^ℓ /2^h has exact order m modulo p. Since h is prime to ℓ, its log equation shows 2 has full ℓ-primary order, so v_ℓ(d_p)=j for d_p=ord_p2; and the signed original target εu/v belongs to <2> because its ℓ-th power belongs to <2> and the quotient has ℓ-prime-to order. The height is

    p≤(u^ℓ+2^h v^ℓ)^φ(m).

This is the same exact norm proof with no upper constraint on h.

## 2. One more actual contact compatible with any fixed exponent class

Let u,v positive coprime odd, ε=±1. Suppose a positive exponent a with 1≤a≤D represents a prescribed residue class modulo a positive integer D. For example D may be the least common multiple of previously chosen primes' tame or lifted order periods. Choose an odd ordinary auxiliary ℓ satisfying

    ℓ ∤ D u v (2^(a+D) v−εu).                            (1)

The excluded integer is nonzero because 2^(a+D) v is even and u odd. For any desired integer j≥1 put m=ℓ^j, r=ℓ, and choose the positive reciprocal exponent

    h=ℓ a+D.

Since ℓ∤D, h is a unit modulo ℓ. We have h≡r a mod D, and h≡a+D modℓ−1, so u−ε2^h v is a unit modulo ℓ by (1). Apply §1.

The resulting actual source prime p has d_p=ord_p2 with exact v_ℓ(d_p)=v_ℓ(p−1)=j. As ℓ∤D, this p cannot be any previously selected prime whose order divides D. Choose integer s with εu/v≡2^s modulo p. The primitive m-order equation gives

    r s−h ≡ 0 mod d_p/m.

Let g=gcd(D,d_p). Since ℓ∤D, we have g|d_p/m and r is invertible modulo g. Also h≡ra mod D. Hence

    s ≡ a mod g.

The Chinese remainder theorem therefore gives a common exponent progression

    n ≡ a mod D,      n ≡ s mod d_p,

with period lcm(D,d_p), containing infinitely many positive n. On each such n the NEW source p divides the original integer row 2^n v−εu, with the prescribed exact auxiliary ℓ-adic depth j of its order and of p−1. This asserts tame divisibility, not a repeated square at p.

The source size is explicit: h≤2ℓD, so log p≪_(u,v) D ℓ^(j+1). All fixed exclusions other than (1) can be enforced merely by taking ℓ larger than the previously excluded primes, since p≡1 modℓ^j.

## 3. Arbitrarily long synchronized banks, conditional only on auxiliary supply

Let there be a finite menu of positive coprime odd pairs (u_i,v_i), signs ε_i, and desired positive integers j_i, for i=1,...,s. These can repeat or differ. Start from any desired fixed progression n≡a_0 mod D_0 (take a positive representative ≤D_0). At each step apply §2 to the current progression and the new signed target, choosing a fresh ordinary auxiliary ℓ_i satisfying (1) and any prescribed finite lower cutoff.

For a given step the conditions exclude only finitely many auxiliary primes. Thus the construction works for any finite menu whenever an ordinary auxiliary outside each such finite exclusion is available. In particular one may invoke the named infinitude/density consequence of Bachmann's recent base-2 preprint (as stated and extracted in the conductor-two auxiliary note); the individual synchronization step and exact norm proof do not invoke that preprint. Under an infinite ordinary auxiliary supply this produces DISTINCT actual primes p_i and mutually distinct chosen auxiliaries ℓ_i, with the prescribed exact v_(ℓ_i)(ord_(p_i)2)=v_(ℓ_i)(p_i−1)=j_i, all of which divide their respective signed shifted rows at every n in ONE common positive progression refining n≡a_0 mod D_0. The auxiliary prime choices are adaptive, not arbitrary previously prescribed prime names: a candidate auxiliary dividing the period from previous primes cannot be used in this step.

If an ordinary auxiliary lower relative density is supplied, at a fixed step with large current D a fresh ℓ can be taken in (D,C D] for sufficiently large fixed C depending on the target and density constant. Indeed primes >D dividing the fixed excluded product in (1) number O_(u,v)(D/log D), from its logarithmic size O_(u,v)(D), whereas the ordinary count below C D is ≥c C D/log(C D). Take C large enough to dominate this and the primes below D. The source bound then gives D_new≤exp(O_(u,v,j)(D^(j+2))). In the special hypothetical case of finitely many ordinary original actual contacts (for every target in the chosen finite menu), one may fix their union E at the start and forbid all ℓ∈E or ℓ|Duv. Every positive actual row has no other ordinary prime factor, so for those auxiliary choices the last factor of (1) is automatically prime to ℓ. The ordinary logarithmic prime mass then permits ℓ≪_(E,u,v) log(2D) for large D (otherwise the product of all allowed ordinary auxiliaries through a sufficiently large multiple of log D would divide D, impossible). This gives the sharper necessary-bank height D_new≤exp(O_(E,u,v,j)(D(log(2D))^(j+1))). These are upper bounds for the constructive synchronization scale, not claims of optimality.

Under hypothetical eventual squarefreeness of every specified signed family (or even on the initial progression), all such actual factors outside fixed ordinary exceptions are Wieferich and valuation one in the synchronized rows; if eventual SF holds on the initial progression, one must also avoid the finite base-2 ordinary divisors of the fixed initial modulus, since at such primes passage to an exponent progression may forbid the square lift. This conclusion follows from the repeated positive exponent classes and the standard p-adic criterion. In particular the synchronized actual divisibility theorem by itself does not infer square-depth recurrence or a contradiction to eventual squarefreeness.

## 4. Conditional synchronization of arbitrary exact square depths

There is a different extension using the [local-conductor auxiliary transfer](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-ordinary-auxiliary-prime-power-contact-banks.md), whose advantage is the fixed exponent a in §2 rather than the auxiliary-dependent h. Given the current positive class a modulo D, choose auxiliary ordinary ℓ satisfying (1) and ℓ∤2^a v−εu (another fixed nonzero integer). For m=ℓ^j, take β=u−ε2^a v ζ_m. The conductor-two argument of that proof uses only a positive exponent and the rational difference being an ℓ-unit, so it applies unchanged for this fixed a. It produces a genuine actual contact p≤(u+2^a v)^φ(m) with full ℓ-primary order and

    ord_p((εu/v)/2^a)=m.

For distinct auxiliary ℓ with j fixed the source primes are distinct (unique residue order at p); ℓ∤D ensures gcd(D,d_p) divides d_p/m, hence their tame class s is compatible with the existing a modulo D exactly as before. We do not require exact v_ℓ(d_p)=j in this conditional part, only full ℓ-primary order and divisibility by ℓ^j.

Assume as explicit additional inputs a positive lower relative ordinary auxiliary prime density (e.g. the named density consequence of Bachmann's cited preprint) and the sparse global Wieferich counting hypothesis

    W_2(X) = (log X)^(o(1)) in the upper-bound sense,
    i.e. for every δ>0, W_2(X)=O_δ((log X)^δ).          (2)

For this fixed step a,D and fixed j, the injective auxiliary construction has ≫_{u,v,a,j} (log X)^(1/j)/loglog X distinct actual source primes ≤X, by taking ℓ≤(log X/log(u+2^a v))^(1/j) and deleting the finitely many excluded auxiliaries. By (2) these cannot all be Wieferich. In fact there are infinitely many ordinary source primes, so choose one p>D and also exceeding any previous prime cutoff. For a finite assigned maximum J=max_i j_i, the weaker hypothesis W_2(X)=o((log X)^(1/J)/loglog X) is sufficient for every step; the j=1-only version needs just o(log X/loglog X).

At such an ordinary p, tame contacts lift to every exact positive valuation e. More explicitly, ord_(p^h)(2)=d_p p^(h−1), the target εu/v belongs to the full inverse image of its tame subgroup at each depth, and there are p−1 possible exponent classes modulo d_p p^e of exact valuation e above the unique class modulo d_p p^(e−1) giving valuation at least e. Choose any of them. Because p>D, gcd(D,d_p p^e)=gcd(D,d_p), so the new lifted class is compatible with the existing progression modulo D. Replace D by lcm(D,d_p p^e) and choose a positive representative of the resulting class. All previous exact-depth conditions remain true.

Repeating gives the following conditional simultaneous square-bank theorem: for any fixed finite signed rational target menu, any initial exponent progression, any prescribed positive depth e_i for each chosen factor (in particular every e_i≥2), any positive auxiliary ranks j_i, and any finite lower prime cutoffs, there exist distinct ordinary primes p_i with distinct adaptive ordinary auxiliary ℓ_i (full ℓ_i-primary order and ℓ_i^(j_i)|ord_(p_i)2), and one common recurring positive exponent progression on which EVERY assigned exact valuation v_(p_i)(2^n v_i−ε_i u_i)=e_i holds. The condition (2) is an unproved global upper bound; the actual source injection is unconditional but does not by itself prove any source ordinary. This conditional square-bank result uses no Artin primitive-root or generalized Riemann hypothesis. It addresses simultaneous recurring nonsquarefree terms, not fixed-shift squarefree infinitude.

## 5. Conditional synchronization with EXACT auxiliary depth

The elementary variant in §2 can also supply ordinary sources with the exact auxiliary depth v_ℓ(d_p)=j under a slightly stronger quantitative upper-bound hypothesis (the subpower-logarithmic hypothesis (2) is sufficient for both). The key is the simplified h=ℓ a+D choice in §2, with a,D fixed throughout this step.

For each ordinary ℓ in a band Y<ℓ≤2Y, excluding the fixed divisors in (1), §2 gives a source p with

    ord_p((εu/v)^ℓ / 2^(ℓ a+D))=ℓ^j,
    v_ℓ(d_p)=v_ℓ(p−1)=j,
    log p≪_(u,v) D ℓ^(j+1).

A given source p can serve at most two distinct auxiliaries in this dyadic band. Indeed suppose it serves three distinct ℓ_1,ℓ_2,ℓ_3 and write εu/v≡2^s modulo p. The first two order equations imply

    ℓ_i(s−a)−D ≡ 0 mod ℓ_3,   i=1,2,

because ℓ_3|d_p and the ratio for i has order a power of ℓ_i≠ℓ_3. Since ℓ_3∤D by (1), s−a is a unit modulo ℓ_3. Consequently ℓ_3 divides ℓ_1−ℓ_2, impossible for a nonzero difference of magnitude <Y. In a fixed ratio band [Y/R,Y] the same equations with any chosen auxiliary ℓ_3 show that all other serving auxiliaries are congruent modulo ℓ_3≥Y/R, so multiplicity ≤floor(R)+2.

Given the named positive lower relative ordinary auxiliary density, there is a sufficiently large fixed ratio R such that [Y/R,Y] has ≫_R Y/log Y ordinary auxiliaries for large Y after deleting the finite exclusions. The bounded collision multiplicity and source height yield ≫_(u,v,a,D,j) (log X)^(1/(j+1))/loglog X distinct EXACT auxiliary-depth actual sources p≤X. Hence if W_2(X)=o((log X)^(1/(j+1))/loglog X) there are infinitely many ordinary such sources, and a fortiori if (2) holds. (For a finite menu take the maximal j among the requested ranks.) Choose an ordinary p>D; its tame class is compatible with a modulo D by §2. Lift to any prescribed positive exact target valuation e and combine via CRT with the previous D, as in §4. Repeating gives the entire conditional simultaneous square-bank theorem of §4, now additionally with the EXACT v_(ℓ_i)(ord_(p_i)2)=v_(ℓ_i)(p_i−1)=j_i at each adaptive auxiliary. The exact source condition costs one smaller power of log X in this global sparsity comparison, but the actual elementary construction and its order exactness remain unconditional given the chosen ordinary auxiliary.
