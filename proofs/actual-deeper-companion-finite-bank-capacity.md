# Finite-bank capacity and new actual companion primes at deeper wild layers

December 30, 2026. This is a consequence of the [exact deeper companion source shell](actual-companion-deeper-source-shell.md). It uses the exact arithmetic of genuine same-row prime factors, rather than an abstract phase menu. It gives a finite-bank obstruction and a constructive new-companion transfer. It does not exclude arbitrary singleton square owners.

## 1. Setup and capacity theorem

Keep a fixed positive odd c, fixed parity, fixed even class-group annihilator H, and an actual owner p≥5, p∤2c, of depth h=v_p(2^n_*+c)≥1 on a starting row n_*. As before set d=ord_p(2), w=v_p(2^d−1), v=v_p(H), and assume h≥w. The actual exact-depth-h rows considered below have n≡n_* mod 2d, the same parity and orientation. For any fixed integer j≥1, use the deeper modulus
    L=h+v+j.
Call an actual companion q≠p on such a row a marked contributor if its genuine weighted conjugate H-power generator class [barγ_q]^(e_q), e_q=v_q(2^n+c), has nontrivial p-primary order in the local unit quotient modulo p^L. This mark depends on the actual row; a rational q belongs to the marked bank if it is marked on at least one of the rows under consideration.

For every finite set B of primes q≠p, q∤2c, put
    a_q=v_p(ord_q(2)),      A=h−w,
    B_hi={q∈B:a_q>A}.
If this finite bank contains every marked contributor on the actual exact-depth-h rows n≡n_* mod 2d, then
    Σ_(q∈B_hi) p^(−(a_q−A)) ≥ 1−1/p−1/p^j.            (1)
In fact this is already a necessary condition for all marked contributors on a certain explicit refined progression to lie in B. Thus if the sum is smaller, an actual further marked contributor outside B is forced.

In particular, at j=1, if the entire marked bank is finite then it contains at least p−2 distinct actual primes q with p^(h−w+1)|ord_q(2), hence q≡1 mod p^(h−w+1). More generally if every such high-rank q has a_q≥A+b, b≥1, the count is at least p^(b−1)(p−2). If the bank is infinite there are infinitely many distinct actual primes giving the deeper wild contribution, not merely an abstract profinite set. The conclusions hold for *every* starting exact-depth-h contact when h≥w.

## 2. Proof by freezing only the low-rank bank

For each q∈B with a_q≤A let e_q^*=v_q(2^n_*+c), allowing zero. Put
    D=2·lcm(d p^A, {ord_(q^(e_q^*+1))(2): q∈B, a_q≤A})
and consider n=n_*+Dk, k≥0. This makes every low-bank valuation constant and preserves its orientation, if present: the full row remains unchanged modulo q^(e_q^*+1) and the half-exponent modulo q. It is important that the p-adic valuation of this period does not increase. Since for q≠p the order of 2 modulo a q-power is ord_q(2) times a power of q, every low-bank entry in the lcm has p-part at most p^A. Thus v_p(D)=A, d|D/2, and
    v_p(2^(D/2)−1)=w+v_p((D/2)/d)=h
by LTE. Consequently the p-adic parameter k still traverses the entire owner shell: in the selected embedding, X_k=X_* (2^(D/2))^k and η_k=X_k+t range uniformly modulo p^(h+j) over p^h Z_p, with exact depth h on precisely the fraction 1−1/p. This is the same elementary logarithm/exponential bijection proved in the deeper shell note, now with the compressed period of depth h.

Let F be the fixed low-bank contribution at this local modulus (even low-bank primes absent at the starting row have fixed contribution 1). For exact h the quotient of the genuine companion aggregate by F satisfies
    S_h(k)/F = [A_h/F · (1−η_k/(2t))^H].
As k runs modulo p^j, the exact-depth-h values of this quotient are all φ(p^j) distinct members of a fixed coset of the principal-unit shell at depth h+v. They all have the same reduction modulo p. At most one of them is tame at p^L, since the tame subgroup reduces injectively modulo p even after quotienting by global units. It follows that among all k, the exact-depth-h rows for which S_h(k)/F has nontrivial wild order have natural density at least
    (φ(p^j)−1)/p^j = 1−1/p−1/p^j.                    (2)
This quotient is the actual product over all primes outside the low bank. If every marked contributor lies in B, then on every one of these rows some q∈B_hi must divide the actual row. Indeed a product of contributions of p-primary order one again has p-primary order one.

For each q∈B_hi the ordinary contact congruence along the new progression is either insoluble or a single class modulo ord_q(2)/gcd(ord_q(2),D). The latter has p-adic valuation a_q−A>0, so its natural density in k is at most p^(−(a_q−A)). For a finite B_hi the union bound on these progressions gives (1) from (2). There is no exchange of an infinite union with density, and no assumed distribution of the primes q themselves. Applying the conclusion to the finite set of all genuine marked contributors, if finite, yields the stated alternatives. Every counted q then occurs as an actual marked contribution at least once, by the definition of that set.

For a refined bound on a particular frozen progression one may replace each p-weight on the left by the exact density of the ordinary q-contact class (zero if insoluble); this is no larger than the displayed p-weight. The theorem does not assume q is ordinary in its own lifting sense.

## 3. Constructive extension at the first deeper digit

At j=1, suppose a given finite B has at most p−3 high-rank primes. On the progression from §2, among the p residue classes k mod p, at most one fails exact depth h, at most one among the remaining classes has tame quotient S_h(k)/F, and each high-bank q can occur in at most one k class (because its period contains p). There are at most p−1 excluded classes altogether. Hence some k∈{0,...,p−1} gives an actual exact-h row whose outside-low-bank aggregate has nontrivial wild order and in which no high-bank prime occurs. Some genuine marked contributor must therefore lie outside B. No knowledge of the factorization of the new row is used to guarantee its existence; factoring that row may remain difficult.

If there are no high-bank primes, the same argument excludes at most two classes, so one can choose k∈{0,1,2}. If B contains all actual marked contributors of the starting row, k=0 cannot be a successful new-contributor row. Starting with a bank consisting only of genuine marked primes (or the empty bank), repeating this extension with the enlarged bank, keeping the original starting row if desired and freezing newly listed low primes even when absent there, either generates an arbitrarily large distinct actual marked bank or reaches at least p−2 distinct high-rank marked primes. This is an existence alternative, not a computationally efficient method of finding or factoring the new row.

For example at an ordinary exact-depth-two contact p∤H, one has w=1, h=2, A=1, v=0 and L=3. If all actual companions of the starting row have v_p(ord_q(2))≤1, take B to be the entire set of those companions. Then D above satisfies
    D≤2 d p ∏_(q|M_*,q≠p) q^(e_q^*+1)
      ≤2p² C·rad(C),    C=M_*/p².
At most two steps suffice to give a further exact-depth-two row with a new marked companion q outside the entire initial factor list, because the source quotient varies and is forced non-tame at one of the exact contact classes. The new row lies in [n_*, n_*+4p² C rad(C)]. If the starting p² is the sole repetition then C is squarefree and this upper bound is n_*+4p² C². We make no claim that the new row is likewise singleton. Its new companion is an actual prime, possibly repeated there, and its contribution has nontrivial p-primary order modulo p³ at the original p. If the marked bank on all exact-depth-two rows of this fixed-p progression is finite, (1) forces at least p−2 distinct actual marked q with p²|ord_q(2). This contrasts with looking only at the true depth-two modulus, where the source has a single fixed class.

The bound uses no generic rarity assumption for Wieferich primes, no squarefree or near-square cofactor assumption, and no prime-exponent density input. It concerns the genuine local residues of actual companion factors, and a fixed-p arithmetic progression can contain several repeated primes; it does not prove fixed-shift squarefree infinitude.

The finite-bank obstruction also has a reciprocal-rank refinement. If b=v_p(n_*)<A, every row in the frozen progression satisfies v_p(n)=b since its step is divisible by p^A. At each high-bank q that actually hits such a row, ord_q(−c)=ord_q(2)/gcd(ord_q(2),n) because 2^n≡−c mod q. Hence v_p(ord_q(−c))=a_q−b≥A+1−b. One may disregard high-bank q that never hit this progression in (1), so the capacity lower bound applies to those meeting this stronger reciprocal-rank restriction as well. No such claim is made when b≥A.

## 4. A fixed-shift specialization: high-rank bank obstruction disappears for +1

Now take c=1. If p is an actual divisor of 2^n+1, then d=ord_p(2) is even, d|2n, and d does not divide n. Since 2^n−1 is a p-unit, LTE applied to 2^(2n)−1 gives
    h=v_p(2^n+1)=w+v_p(n).
Thus every attainable exact depth is h≥w, and v_p(n)=A for the actual exact-depth-h contact rows. For every genuine companion q|2^n+1, ord_q(2)|2n, giving
    v_p(ord_q(2))≤v_p(n)=A.
Consequently no actual high-rank q of §1 can appear on any such row. The finite-bank alternative (1) is impossible. There are infinitely many distinct genuine marked companion primes for each fixed p,h as above and every fixed L>h+v. More precisely, after freezing any finite bank of actual companions on the refined progression of §2, at least fraction 1−1/φ(p^j) of the exact-depth-h rows contain a marked contributor outside that bank. An arbitrary finite list can be handled by ignoring its high-rank entries, which cannot occur on these rows. In the two parity fields Q(i), Q(√−2), take H=2; p≥5 makes raising natural generators to H preserve their p-primary orders, so these are also statements about the natural uncompensated companion generators.

This result already concerns one fixed shift and arbitrarily many actual, arithmetically restricted companions. A companion is not asserted to be an additional square divisor.

## 5. A stronger +1 transfer on prime multipliers of a fixed seed

Fix any positive integer n₀ and write M₀=2^n₀+1. Mark a finite nonempty set of its odd prime factors p_i≥5, with true depths h_i=v_(p_i)(M₀) (these may be square or higher contacts). Use one parity field E, fixed even class annihilator H, and the corresponding orientations and generators. Consider the actual rows
    M(r)=2^(n₀ r)+1,    r prime, r≡1 mod4,
omitting the finitely many r dividing M₀ or 2n₀. Every prime q in the seed M₀ occurs in M(r) at its exact seed depth by the odd-power LTE identity, since r≠q. Its orientation is unchanged: the real coordinate X in η=X+t is multiplied by 2^(n₀(r−1)/2), which is 1 modulo q because 2^n₀≡−1 mod q and (r−1)/2 is even. This holds for both parities of n₀. Thus the complete seed contribution at each marked p_i is fixed. Remove it and denote the genuine aggregate of *all* other prime factors of M(r) by T_i(r) in the p_i-local quotient. The exact global product for η shows
    T_i(r) = [ (barη_r/barη_1)^H ],                    (3)
with no unknown source multiplier: at the seed r=1 the outside-seed aggregate is the identity.

The ratio in (3) is a principal unit, because r≡1 mod4 fixes X modulo p_i and barη_1 is a unit. More precisely,
    X_r−X_1 = X_1 ( (2^(2n₀))^((r−1)/4) −1 ),
    v_(p_i)(X_r−X_1)= h_i+v_(p_i)(r−1),
using LTE and v_(p_i)(2^(2n₀)−1)=h_i. As barη_r−barη_1=X_r−X_1, the unique principal-unit representative of T_i(r) has the exact valuation
    v_(p_i)(T_i(r)−1)=h_i+v_(p_i)(H)+v_(p_i)(r−1).      (4)
Consequently its p_i-primary order at every modulus p_i^(h_i+v_(p_i)(H)+j_i), j_i≥1, is exactly p_i^max(0,j_i−v_(p_i)(r−1)). This formula uses the actual factorization and is not an assumption about p-adic randomness of the individual primes.

If r≠1 mod p_i, then at least one actual q outside the seed contributes a local class with
    λ_(p_i)([barγ_q]^(e_q)) ≤ h_i+v_(p_i)(H).
Here λ is the invariant principal-unit depth defined in the deeper-shell note. Indeed if every such contribution had greater λ, the product would as well, contrary to (4). This single q then has p_i-primary order at least p_i^j_i at *every* deeper level j_i≥1, not only at a specified modulus. Equivalently λ_(p_i)([barγ_q]) + v_(p_i)(e_q) ≤ h_i+v_(p_i)(H), with the convention that λ=∞ if the principal unit is trivial. When H=2 it is also the same bound for the weighted natural generator up to the irrelevant factor H in the principal logarithm (p_i≥5). The selected q may differ among the marked p_i; if there is only one outside-seed prime factor of the row, its actual contribution must meet all these simultaneous bounds.

By CRT and the prime number theorem in fixed arithmetic progressions, the prime r≡1 mod4 with r not≡1 mod any p_i have relative density exactly
    ∏_i (p_i−2)/(p_i−1)>0
among primes r≡1 mod4. Removing the finitely many excluded prime multipliers does not affect this. Every such prime r therefore supplies an actual marked outside-seed contributor for each p_i. One can also prescribe v_(p_i)(r−1) at several finite levels by fixed congruences, and (4) gives the exact resulting aggregate order. No prime distribution in varying moduli is needed.

Every outside-seed prime q on these rows has r|ord_q(2): otherwise the order divides 2n₀, since it divides 2n₀r; then 2^n₀ is ±1 modulo q, and its odd power being −1 forces 2^n₀≡−1, contrary to q outside the seed. Such a q is private to its prime multiplier r among these rows. Indeed for distinct primes r,r' outside the seed parameter one has gcd(2n₀r,2n₀r')=2n₀, and a common q would have order dividing 2n₀, the same impossibility. Thus for each marked p_i, the prime multipliers r up to R give ≫_(n₀,{p_i}) R/log R distinct actual outside-seed q supporting this wild-depth bound. Each q≤2^(n₀r)+1, so choosing R=floor(log₂(Y−1)/n₀) gives
    ≫_(n₀,{p_i}) log Y / loglog Y
distinct such genuine primes q≤Y, with their private prime multiplier dividing ord_q(2). At the same time v_(p_i)(ord_q(2))≤v_(p_i)(n₀)=h_i−w_i. This strengthens the infinite-bank conclusion for this fixed shift by quantitative and prime-rank information. For a single fixed p with any attainable h≥w, one can use n₀=(ord_p(2)/2)p^(h−w), which has exactly that depth by LTE. No separate seed-factor existence assumption is needed.

Even this quantitative statement makes no assertion that the private marked q is a repeated factor. For h_i=2, on a row where p_i is the sole repetition the outside-seed marked companion is necessarily exact-once (provided other marked seed factors do not themselves force multiple repetitions). The actual existence of singleton rows or squarefree rows is not established.
