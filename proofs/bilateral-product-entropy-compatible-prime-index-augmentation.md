# Actual bilateral product entropy and compatible prime-index augmentation in both reciprocal families

1 January 2027. Strengthens the 03:26 bilateral-part logmass estimate to a genuine BILATERAL source count of cubic iterated-log order, using (and crediting) the integer-product occurrence entropy mechanism of the earlier cross-base-unbounded-prime-depth-reciprocity.md §§10–11. The distinction is that the product here consists ONLY of primes genuinely contacting BOTH fixed reciprocal families: the earlier joint unbounded-source bank may include private ordinary sources. Thus huge private rank-drop factors cannot supply the required bilateral entropy. This yields a new conditional arbitrary-size simultaneous exact-depth ordinary portfolio on TRUE PRIME exponents in BOTH fixed reciprocal families, in any compatible reduced progression pair, without requiring their prior harmonic mass or GRH. No claim that the native sparsity hypothesis is proved, and no fixed-shift squarefree-infinitude conclusion.

## 1. Bilateral-only integer-product count

Fix coprime independent a,b>1 and sign sigma. The original and reciprocal shifts are F_n=a^n+sigma b and G_t=b^t+sigma a. Use signed A=−sigma a. For an odd prime row r, actual contact in the original has A^r=b mod l. Apart from fixed primes dividing 2ab and l=r (absent at large r since boundary a+sigma b is nonzero), the bilateral criterion A∈<b> holds iff r is coprime to d_A(l)=ord_l(A), since b=A^r and their cyclic-group index is gcd(r,d_A). Otherwise r|d_A, hence l≡1 modr. This is exactly the signed reciprocal/private quotient theorem in the single-color case. Likewise in the plus-sign inverse-coefficient row b a^s+1 at prime s we have A^(−s)=b, and the same criterion with s: bilateral iff s∤d_A, private otherwise l≡1 mods. Include any fixed 2-adic factor in the bilateral product as a frozen fixed exception.

Let R be primes r∈(X,2X] in any FIXED REDUCED AP (positive density), such that the positive actual bilateral prime-power part B_r of the chosen row is never equal to its fixed Fermat congruence anchor C0. Here C0=a+sigma b for the forward row, and C0=ab+1 for the plus inverse row; take absolute row values if finitely many initial signs irrelevant. Every private factor is 1 modr, so

    B_r≡C0 modr,    B_r−C0≠0.

This modulus/mismatch is the only extra input below. The multiple sign cases and compatible AP witness are proved in §3. Define T=log X,U=loglog X,V=logloglog X, and G(X)=T³/(U V³).

For any fixed positive fraction eta of the R rows, the actual bilateral source bank in just that subset has

    ≫_(a,b,AP,eta) G(X)

distinct genuine bilateral contacts l. Indeed the conclusion also holds for distinct sources with d_l=ord_l(a)>c_(a,b,AP,eta) T²/V² for sufficiently small fixed c. Thus it is not merely a count of global reciprocal-family primes unrelated to the original prime rows.

### Proof (adaptation of actual product occurrence entropy)

Let J count all distinct bilateral source primes in that subset. If J≥sqrt X/(log X)^2, the count is immediate, even with the high-rank threshold (low ranks have only O(polylog X) distinct candidates by the inventory below). Otherwise delete, for each l, the rows of its first valuation layer whose full exponent period exceeds sqrt X; if its tame order already exceeds sqrt X, delete all contacts at that l. Actual tame contacts of either the forward or plus inverse row lie in a single class modulo d_l. The native baseline is s_l=min(v_l(a^(l−1)−1),v_l(b^(l−1)−1)); higher layers have moduli d_l l^j when nonempty by exact order lifting. At the inverse row the exponent sign merely negates the tame/lift class. The first-crossing deletion costs each l O(sqrt X+1) integer rows, containing all deeper hits. Total o(X/logX); in our fixed positive-density subset retain Q≫_(AP,eta) X/logX rows.

Rank-two collision modulo l^s_l gives s_l log l≪_(a,b)sqrt(d_l), since a and ±b lie in one cyclic tame subgroup (or with the sign factor of size≤2) and their powers reduce injectively at this native depth. On retained layers d_l≤sqrt X and extra j has d_l l^j≤sqrt X, so every source contributes logarithmic weight O_(a,b)(X^1/4+log X)=O(X^1/4). Thus pointwise

    log B_r ≪ (1+J) X^(1/4)

(including fixed palette). Any fixed actual value B=v can occur only for distinct prime divisors r of nonzero integer v−C0, hence at most O((1+J) X^(1/4)/log X) rows. Dividing by Q, max atom probability O((1+J)X^(−3/4))≤O(X^(−1/4)). Shannon entropy ENT(B)≥(1/4−o(1))T.

On the retained prime rows use the factor valuation vector to encode B. Each tame-hit bit has probability O_(AP,eta)(1/phi(d_l)) and deeper bit j has probability O(1/[phi(d_l)l^j]) by BT through sqrt X, normalized by Q (fixed progression refinements only change constants); nonreduced class absent. Fixed baseline gives no extra entropy beyond tame bit; all higher binary indicators have total entropy O(log(2d_l)/phi(d_l)) by geometric summation. Thus per-source entropy O(Psi(d_l)), Psi(x)=log(2x)/phi(x). (The 2-adic part frozen at fixed depth contributes zero entropy.)

The elementary independent rank-two log-mass collision inventory for actual supporting l of d_l≤Y is O(Y^(3/2)), hence count O(Y^(3/2)/log(2Y)) (dyadic order band, l>d_l). Consequently for any bank of J distinct such primes,

    Σ_l Psi(d_l) ≪ 1+J^(1/3)(log(2J))^(1/3) loglog(3J).

For example split at Z≈(J log(2J))^(2/3): low rank contribution O(sqrt Z loglog(3Z)), high rank each O(log(2Z)loglog(3Z)/Z), using the elementary totient bound. This is exactly the familiar rank-entropy inversion. Comparing with lower entropy forces J≫G(X). To impose the high-rank floor instead, low d≤D0=c T²/V² contribute at most O(sqrt D0 loglog(3D0))≤T/8 for sufficiently small c depending on the AP/subset fraction. The remaining ≥T/8 entropy, with each coordinate O(U V³/T²), gives ≫G(X) qualifying high-rank sources. This proves the assertion on any fixed positive fraction subset.

The same proof handles arbitrary prime depths, including unknown native common-W. It does not use the earlier selection of ordinary, unbounded, or recurrent-square sources: the B part includes all bilateral contacts and no nonbilateral contacts, making the source scope distinct.

## 2. Sparse true bilateral native bank now forces ordinary-both reduced sources

Let W_bilat(Y) count genuine bilateral contact primes l≤Y native to at least one of a,b (Q_l(a)=0 or Q_l(b)=0), rather than all primes native to either base regardless of contact. Assume

    W_bilat(Y)=o(G(log Y)).

This is weaker than the same bound on all native primes, but itself unproved. Any fixed selected source palette can also be omitted. At original prime height X all supporting primes in forward or inverse rows satisfy l≤C a^(2X), so W_bilat of this height is o(G(X)). If a fixed positive fraction of the mismatch rows had no genuinely new ordinary-to-BOTH-bases bilateral source outside the fixed palette, their entire bilateral bank would consist of at most o(G(X)) native contacts plus finitely many palette primes. This contradicts §1 applied to that subset. Thus almost every actual prime row of the mismatch AP has a genuinely new ordinary-both true bilateral factor. In particular there are such primes outside any finite prescribed divisor/exact-depth period bank.

More quantitatively on any positive-density subset, a high-rank ordinary-both source must occur at rank >c_eta T²/V² by the high-rank version and the o(G) native count. With a slowly vanishing constant in this cutoff one obtains a density-one row statement too. The key difference from whole-row prime-index entropy is that rank-drop private factors are not part of the bilateral product at all, and therefore cannot supply this escape.

For merely appending genuine repeated factors with their actual exact depths, one can weaken W_bilat to the count of unilateral-native bilateral primes (exactly one base native). Common-native bilateral tame contacts repeat at least twice in both families and transfer exact displayed depth, as explained below; ordinary-both or common-native would then supply the new repeat. Arbitrary preassigned exact new depths require ordinary-both sources, so retain the stronger native sparseness for that statement.

## 3. Always obtain a bilateral mismatch for any compatible pair of reduced APs

Fix original desired prime exponents n≡u mod M and reciprocal prime exponents t≡v mod N, reduced classes with uv≡1 mod gcd(M,N). Refine original row class to r≡u modM, r≡v^(-1) modN, and odd, all compatible. For an existing selected ordinary bilateral portfolio the refined class may additionally include true exact-depth periods preserving its original exact depths; it is required reduced, and retains the given desired APs. This is our inductive setup.

For minus sign, if a<b the forward anchor a−b is negative, B_r positive hence automatic mismatch. If a>b, exchange the roles of a,b and the desired prime APs; the common portfolio problem is invariant under this exchange. The selected exact-depth profile is transferable to a reduced reciprocal inverse class as in §4, so this exchange can be made consistently (or choose the negative-anchor direction from the outset).

For plus sign, use the forward primes r in the refined reduced class and inverse-coefficient primes s in its negative class (so s≡−u modM,s≡−v^(-1) modN). The anchors are C_+=a+b and C_-=ab+1, with C_->C_+. Select a fixed prime l0 for which v_(l0)(C_-)>v_(l0)(C_+), since the larger integer C_- cannot divide C_+. Here l0∤ab; it may be2. Choose a sufficiently large prime r0>l0 in the forward refined class by Dirichlet. Let t0=v_(l0)(a^r0+b) and D0=ord_(l0^(t0+1))(a). Refine the forward class by r≡r0 modD0, the inverse class by s≡−r0 modD0. Both remain reduced because D0|l0^t0(l0−1) and r0>l0 (also valid at2). Then for every forward row the actual l0 depth is t0; for every inverse row the same depth holds by b a^s+1≡a^(−r0)(a^r0+b) mod l0^(t0+1). At least one differs from its own anchor depth. For an odd l0 present in these large prime rows its actual tame rank is <l0<r,s, hence automatically bilateral; if absent the valuation mismatch is also detected by B. At 2 include its fixed depth in B. Thus on at least one of the two refined reduced classes B never equals its anchor, and §1 applies there. This is the same forward/inverse mismatch device as the prior joint-bank theorem §11.7, now applied to the bilateral part.

Every source l found in the inverse class is an actual tame contact of the original at signed exponent k=−s; if bilateral, k is coprime to d_l and respects the whole desired original refined residue class (because s is in its negative class). This supplies the same reduced tame phase needed for augmentation as if the source had come from an actual forward row.

## 4. Exact reduced compatible augmentation and bilateral prime-index transfer

For a genuinely new ordinary-both source l∤D (D the fixed current frozen modulus; exclude also the finite fixed palette), let k be its actual signed prime tame exponent r or −s from §3. Bilateral means gcd(k,d_A)=1 and hence gcd(k,d_l)=1. The source tame residue k mod d_l agrees with our current original reduced class modulo gcd(D,d_l), because k belongs to that class (forward positive or inverse signed).

Choose any desired exact repeat depth e≥2. Ordinary base a gives its unique square/higher lift classes; choose a suitable exact e class n_e modulo d_l l^e (and parity consistent). The mod-l digit satisfies
    n_e Q_l(a)=Q_l(b) mod l,
hence n_e is nonzero mod l since both digits nonzero. Its tame phase is reduced because gcd(k,d_l)=1. Thus this full lift class is reduced. Since l∤D, gcd(D,d_l l^e)=gcd(D,d_l), and CRT retains the whole existing reduced profile simultaneously. Dirichlet supplies infinitely many positive PRIME n in the new reduced class. All existing exact selected depths remain fixed, and the new l has exactly e. This uses the usual reduced prime-index lift and compatibility argument already present in the prior harmonic global square-mass note; the novelty lies in forcing a fresh eligible actual source without that mass premise under the stated native sparseness.

For a common-native bilateral source (if using only unilateral-native sparsity), actual forward or inverse tame hit has exact depth h≥2. Transfer its signed exponent class at modulus ord_(l^(h+1))(a) to the original positive class (r or −s corresponding). This class is reduced because source row prime k coprime d_l and k≠l. It is compatible with current D because the signed actual row already meets both congruences. CRT+Dirichlet preserves its actual exact new depth h, though arbitrary prespecified e need not be possible.

Now let n be any eventual large odd PRIME in the updated original refined class, with all selected bilateral primes q at their desired actual exact depths h_q≥2. At each q we have v_q(A^n−b)=h_q. Because n prime, bilateral tame condition forces n∤ord_q(A), and n≠q for large rows; thus n is invertible modulo ord_(q^(h_q+1))(A) and modulo q. Choose odd PRIME t in the combined reduced inverse class
    n t≡1 mod lcm(N,2, all q, all ord_(q^(h_q+1))(A)).
This is possible by Dirichlet (n belongs to v^(-1) modN and remains reduced at each relevant q). Then t≡v modN. For each q, A^(nt)≡A mod q^(h_q+1), and exact LTE (t coprime q) gives v_q(b^t−A)=v_q(b^t−A^(nt))=h_q. Therefore every selected actual repeated prime appears with IDENTICAL exact depth in the reciprocal actual prime row G_t. Both original and reciprocal rows can be made arbitrarily large.

Under the bilateral native o(G(logY)) hypothesis, iterate §3–4 for arbitrarily many finite selected ordinary primes, always refining the original AP and preserving all exact depths. At every step §2 gives a new qualifying actual source outside the current frozen modulus and palette. We obtain arbitrarily many common ordinary square owners with ANY chosen finite prescribed exact depths ≥2 on actual prime-exponent rows in BOTH fixed reciprocal families, in ANY fixed compatible reduced AP pair u,v. Under unilateral-native sparsity only, same statement for arbitrary repeated-prime COUNT with actual preserved exact depths (ordinary or common-native), not arbitrary preassigned depths.

## Scope

The core product entropy method and forward/inverse anchor mismatch device are credited to the previous joint unbounded-bank proof (cross-base-unbounded-prime-depth-reciprocity.md §§10–11), and the reduced lift/prime-index CRT is familiar. The new combination applies that method to the actual BILATERAL part alone, so private first-hit factors cannot account for the count, and thereby yields ordinary-both reduced source augmentation conditional only on actual bilateral native sparseness, without assuming a harmonic mass lower bound for eligible primes. It proves recurrence of many repeated factors (bad rows) in both families, not squarefree infinitude and not generic exclusion of an original private square owner.

For the parity refinement when both bases are odd, refine the selected progression at one sufficiently large prime to freeze its 2-adic valuation using the order modulo the next power of 2. This is the frozen 2-part used in the entropy argument.
