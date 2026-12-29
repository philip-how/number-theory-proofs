# Reciprocal square-free truncations at actual true singleton rows
AI-assisted partial result, 29 December 2026. This strengthens the [maximal reciprocal owner-erasure theorem](dyadic-plus3-owner-erasing-maximal-reciprocal-gcd.md) by controlling **all** reciprocal repeated primes below an explicit growing bound, not just repeated primes inherited from the original row. It does not establish squarefree infinitude for either fixed sequence.

## 1. Statement

Take either (a,b)=(2,3),(3,2),(4,3),(3,4). Let r>a+b be an odd prime and suppose the actual integer
    A=a^r+b=p²∏_{q∈C}q
has exactly one repeated prime p, of exact depth two, with distinct other primes C. Thus p,r are distinct, p≥5, and none of the primes dividing A divides ab. Write d_q=ord_q(a) for q∤ab. Call p ordinary if v_p(a^(p−1)−1)=1. There is an absolute constant c>0 such that the following reciprocal prime progressions exist:
    
* Native owner, r|d_p. Put R=c r² log r. There are infinitely many prime t>R for which B=b^t+a has no square divisor q² with q≤R, p∤B, and every original q∈C with r∤d_q occurs at exact depth one in B; all other original primes are absent.
* Nonnative ordinary owner, r∤d_p. Put m=min(r,p), R=c m² log m. There are infinitely many prime t>R for which B has no square divisor q² with q≤R, v_p(B)=1, every q∈C with r∤d_q and p∤d_q occurs at exact depth one, all other original primes are absent. This realizes the maximal depth-one inherited bank from the earlier theorem.
* Nonnative owner of either type, r∤d_p. Pick any maximal prime-power divisor l^j∥d_p with l^j>2. Put R=c min(r² log r,l^(j+1) log(2l)). There are infinitely many prime t>R for which no q² with q≤R divides B, p∤B, exactly those original q∈C with r∤d_q and l^j∤d_q occur, each at depth one. This is the exact inherited bank for that erasure coordinate. The cutoff may be small if all l^j are small; one may choose the best coordinate, not necessarily the one maximizing inherited cofactor product.

All statements concern the actual unnormalized integers A and B. The exceptional primes 2,3 divide ab and cannot divide either A or B. No ordinary-prime, supporting-factor, or squarefree-kernel conjecture is used. Constants may be decreased without affecting the conclusions.

## 2. Two exact local observations

Since r>a+b, Fermat gives A≡a+b≠0 mod r. Thus r∤A; in particular p≠r.

For odd t and q∤ab, the reciprocal contact equation is equivalent to (-b)^t=a mod q^h. If t is a prime >q, it is coprime to every order modulo q^h (these orders divide (q−1)q^(h−1)). Consequently a and -b must generate the same subgroup modulo q^h if that contact occurs; their orders are equal. At any q with rt≡1 mod ord_{q^h}(a), such a reciprocal contact is then equivalent to the original a^r≡−b mod q^h: one direction follows by raising (-b)^t=a to r and using the equal order, and the other follows by raising a^r=-b to t. In particular for q≤R, t>R, imposing this inverse at h=1 and/or h=2 transfers the corresponding original absence or multiplicity exactly through depth 2. If q has original h=0 only the tame order is needed; if h=1 use h=2.

For a q whose d_q is divisible by a designated prime power L, and t prime >q, potential reciprocal tame contact requires equal orders of a and -b modulo q. If these orders are unequal there is no such contact. If equal, there is exactly one possible t class modulo d_q (a is a fixed power of -b, both generators); it is invertible modulo d_q. Hence forbidding its reduction modulo L prohibits the contact altogether. This costs at most one unit residue modulo L per such q.

Original prime q with r|d_q must be absent from every odd reciprocal row, even without t>q: from a^r=-b modq, ord_q(-b)=d_q/r<d_q, so (-b)^t cannot have order d_q. An original q with r∤d_q and t inverse r modulo d_q uniquely has reciprocal tame contact, and if t not inverse r modulo some divisor of d_q then contact is impossible. These apply to every original q, even q>R and q>t.

## 3. The counting reserve

We use the standard Brun–Titchmarsh inequality
    #{q≤R prime:q≡1 mod H} ≤ 2R/(φ(H) log(R/H))  (R>H).
For absolute c sufficiently small, the number of primes q≤R with q≡1 mod s at each prime s≥5 is <s/8 whenever
    R≤c s² log s.                                              (1)
Indeed if s≥4√R the trivial bound R/s≤s/16 suffices. Otherwise R/s>s/16. For all large s, log(R/s)≥(1/2)log s and φ(s)=s−1≥s/2; the displayed inequality then bounds the count by 8R/(s log s)≤8c s. Decrease c to handle the finitely many remaining small primes by making R<s there.

Similarly for prime l and j≥1,
    #{q≤R prime:q≡1 mod l^j}<l/8
    whenever R≤c l^(j+1) log(2l).                              (2)
Put H=l^j. If R/H≤l/16 use the trivial bound. Otherwise log(R/H)≥(1/2)log l for all large l, φ(H)≥H/2, hence BT bounds the count by 8 R/(H log l)≤16 c l. For the finitely many small l choose c so that c l log(2l)<1; then R<H and the count is zero for **every** j. In particular if l<5 the count is zero. Choose one c satisfying both (1),(2). These estimates count all candidate primes q, whether or not they ever have a contact.

## 4. Native and ordinary downgrade

First suppose r|d_p. In the finite bank q≤R, q∤ab, put all q with r|d_q in the first exceptional set. Each possible reciprocal contact there rules out one t residue modulo r, as in §2. There are fewer than r/8 such primes by (1). Choose any nonzero t mod r outside this forbidden set. At every other low q, impose inverse r modulo d_q for original h=0, or modulo ord_{q²}(a) for h=1, except q=r where only the tame order is imposed (original r is absent). These moduli are prime to r, since the only added wild factor in a q² order is q. For every original q∈C with r∤d_q, including those >R, impose rt≡1 mod ord_{q²}(a), which is also prime to r because q≠r. The original native owner and all native companions are automatically absent by §2. Thus all inverse constraints are compatible, and none conflicts with the chosen residue mod r. Include t odd. The combined congruences specify a reduced class (any inverse r residue mod its modulus is a unit, and the chosen t modr is nonzero). Dirichlet yields infinitely many primes t>R, and even t larger than every original prime if desired. All q≤R either absent or exact once by §2, and all prescribed inherited contacts have exact depth one by the same inverse equation (or by taking t larger than every original prime). This proves the native case.

Now suppose r∤d_p, p ordinary. The actual p² relation implies b ordinary as well: Fermat quotients satisfy Q_p(b)=rQ_p(a) modp, and r≠p. The order of a modulo p² is p d_p. Impose inverse r modulo d_p, but choose t modp nonzero and different from r^{-1}. Then p occurs at depth one, not depth two: a^r=-b modp², so a^{rt-1}=1 modp² would be precisely the reciprocal p² equation, and its p-part fails. This holds for every t obeying the CRT, even when p>R.

In the low bank q≤R other than p, assign primes with r|d_q to the first exceptional set, and remaining primes with p|d_q to the second. The first set forbids fewer than r/8 residues modulo r; the second fewer than p/8 residues modulo p, by (1). Choose a unit residue of t modr outside the first set; choose a unit residue modp outside the second set and different from r^{-1}. There are such choices (p≥5). Add the inverse constraints modulo d_q for all other low q originally absent, and modulo ord_{q²}(a) for those originally exact once. They avoid r,p: if q=r it is originally absent so no lifted order is used; if q=p it was already handled. For q=r with p|d_r it was assigned to the p-exceptional set, not an inverse constraint. For every original q∈C with r∤d_q and p∤d_q add rt≡1 modulo ord_{q²}(a), also coprime rp because q≠p,r.
All inverse moduli are prime to rp, so CRT is reduced and compatible with the two independent residue choices and t odd. Dirichlet gives primes t>R and larger than all original primes. Every low exceptional q is absent; every other low q≠p is absent or exact once by §2; p is exact once. Original q with r|d_q are automatically absent; original q with r∤d_q but p|d_q are absent because t modp is not inverse r, and the complete eligible bank is transferred exactly. This proves the ordinary downgrade.

## 5. Complete tame erasure, including nonnative common-Wieferich owners

Fix l^j∥d_p with l^j>2, r∤d_p; l≠r. As p is a tame prime-to-r contact, p∤B follows if rt is not 1 modulo l^j. We impose inverse r modulo l^(j−1) (vacuous at j=1) but require t not congruent inverse r modulo l^j. At j=1 among the nonzero residues modl there are l−2 such choices; at j>1 all l lifts of the inverse lower digit are units and l−1 are allowed. If l=2, j>1 since l^j>2.

Assign low primes q≤R with r|d_q to the first exceptional set, and remaining q with l^j|d_q to a second exceptional set (omit the original p, which is already erased). They forbid <r/8 and <l/8 respective residues modulo r and l^j by (1),(2); the second count is zero at small l. These forbidden classes are actual reciprocal contact phases as in §2. For each q in neither set other than p, impose inverse r modulo d_q if originally absent, or modulo ord_{q²}(a) if originally exact once. When q=r, it is originally absent and its tame d_r is used unless it is assigned to the second set. The analogous inverse mod ord_{q²}(a) is imposed for all original q∈C eligible for complete erasure (r∤d_q,l^j∤d_q), including q>R.
All these inverse moduli avoid r and have l-adic valuation at most j−1 **except** when j=1 and q=l is originally exact once. In that one case replace its inverse mod ord_{l²}(a) by inverse mod d_l, and handle depth separately:
Since at q=l the original valuation is exactly one and r≠l, if b is ordinary then a reciprocal tame contact has exactly one potential square-lift class modl, given t mod d_l (the d_l class is fixed). Forbid that single class. If b is Wieferich then its powers cannot produce a square contact there: original depth one forces a ordinary (both Wieferich and actual tame contact would imply depth at least two), and a reciprocal tame contact with b native and a ordinary has exactly depth one. The latter follows by raising (-b)^t/a to l−1: its first digit is tQ_l(b)−Q_l(a)=-Q_l(a)≠0. If q=l is originally absent, tame inverse alone suffices. If q=l is assigned to the first exceptional set, that already prohibits contact. This exceptional lifted-order issue never arises for l=2,3, which divide ab.
Choose a nonzero t modr outside all its forbidden residues, and choose t mod l^j among the noninverse lifts just described outside the <l/8 forbidden residues plus the possible one square digit when j=1. Such a choice exists: for l≥5 the smaller of l−1 and l−2, minus <l/8 and one, is positive; for l=2,3 there are no second-set forbidden residues or extra square digit. All other inverse constraints have l-adic depth ≤j−1 and are therefore compatible with this choice. Include t odd, which is automatic if l=2 and j>1 and otherwise adds only a compatible inverse congruence at 2.
The CRT defines a reduced class: every chosen residue is a unit, inverse constraints agree, and the modr constraint is independent. Dirichlet gives infinitely many primes t larger than R and all original factors. At every low prime, the prescribed absence or depth one holds as in §2 or the exceptional q=l argument. The original owner p is absent by the chosen noninverse digit; original q with r|d_q or l^j|d_q are absent, exactly the eligible other original factors transfer at depth one. This proves the complete erasure claim.

## 6. Selective downward closure: arbitrary ordinary cutoff with a bounded common-Wieferich budget

The preceding Brun–Titchmarsh cutoff need not limit the treatment of ordinary primes. Keep an original true singleton as in §1, and use one of its three allowed reciprocal operations (native erasure, ordinary downgrade, or complete tame erasure). Let R₀ denote that operation's cutoff from §1, with the same c. In every case keep all the low-prime constraints in §§4–5 for q≤R₀, and the entire eligible inherited bank at its original exact depths. We will extend the reciprocal cleanliness much further without requiring a bound on the number of ordinary primes.

Call q∤ab common-Wieferich if
    Q_q(a)=Q_q(b)=0,    Q_q(u)=(u^(q−1)−1)/q modq.
Choose any finite set W of **additional common-Wieferich primes greater than R₀** which should also have no square contact. Let
    w=∑_{q∈W}log q.
Write M for the least common multiple of the inverse moduli rt≡1 prescribed for the eligible original cofactor bank (including q>R₀), and also for the retained owner p's tame order in the ordinary downgrade. For complete tame erasure use the special q=l,j=1 rule from §5, so its lifted l² order is not included in M. Include parity in M. We may include further inverse moduli prime to r and to the freed coordinate (or having l-adic valuation ≤j−1 in tame erasure) if desired; include their contribution in the actual log M below.

Set
    L=log M+w+log r+I log l,                                  (3)
where I=1 only for complete tame erasure, otherwise the last summand is omitted. The following sufficient reserves are convenient:
    L/log r < r/8,
    L/log p < p/8     for ordinary downgrade,
    L/(j log l) < l/8 for complete tame erasure.                (4)
For small l in the last inequality an alternative is simply that the high tree defined below has no l^j-critical leaf, since the low critical bank is then empty by (2). More generally one may replace any reserve in (4) by the corresponding actual high-tree leaf count <s/8. These are explicit finite arithmetic conditions, not assumptions on the entire shifted-power sequence.

Under these reserves there are infinitely many prime reciprocal indices t which realize the same maximal inherited bank and owner operation, **avoid every repeated prime q≤R₀**, avoid square contact at every q∈W, and avoid every square q² with q≤X and q not common-Wieferich, for **any prescribed finite cutoff X**, without any further restriction on X.

In particular if all common-Wieferich primes R₀<q≤X are included in W, the reciprocal row has no prime square q² with q≤max(X,R₀). This stronger all-type cutoff depends on X only through the common-Wieferich log mass w, not the number of ordinary primes up to X. If W is empty and (4) is satisfied, the arbitrary finite cutoff for noncommon-Wieferich primes is unconditional.

### 6.1. Exact tree and constraint mass

The inverse constraints for low nonexceptional primes q≤R₀ already involve only primes ≤R₀ (a lifted q-order divides q(q−1)). Thus they will not create new large-coordinate dependencies. We treat all of these low primes by the previous finite BT screen, whose forbidden residue counts are <r/8 and, when applicable, <p/8 or <l/8. Those low inverse moduli are not included in M in (3), except to the extent of overlap with the eligible inherited bank.

Make a finite rooted forest with the following root multiset:
* prime factors of M, with multiplicity (one copy would suffice);
* the primes of W, with one copy each;
* r, and also l in complete tame erasure. These final special roots ensure that q=r or q=l is handled if it exceeds R₀, even if not a factor of the inherited modulus.

The total root log weight is L. Visit a node q as follows.
* If q≤R₀, stop: the entire low bank has already been handled. If q|ab, stop because it has no contact. In the ordinary downgrade stop also at the owner p, already handled by its prescribed tame inverse and noninverse wild digit. In complete tame erasure stop at the owner p, already excluded by its noninverse l^j digit. (A native owner has r|d_p and is handled by the next rule.)
* If r|d_q, call the node r-critical and stop. Otherwise, in ordinary downgrade, if p|d_q call it p-critical and stop. In complete tame erasure, if l^j|d_q call it l^j-critical and stop.
* At each remaining node q>R₀, impose inverse r modulo d_q if q is originally absent, inverse modulo ord_{q²}(a) if originally exact once. The only possible exception is q=l,j=1 in tame erasure, where the same special rule of §5 is used, keeping inverse modulo d_l but reserving at most one square digit modl. The q=r case is originally absent, so no wild order at r is imposed. All other q have original depth at most one because the owner has already been handled. Expand this node into the prime factors of d_q, counted with multiplicity. When d_q=1 there are no children.

Finite descent holds because all prime factors of d_q divide q−1 and hence are <q. The sum of the logarithmic weights of the children is log d_q≤log(q−1)<log q. So the sum of the weights of **all terminal leaves**, across the entire finite forest including repeated root trees, is at most L. Every r-critical leaf has q>r and weight≥log r, every p-critical leaf has q>p and weight≥log p, every l^j-critical leaf has q>l^j and weight≥j log l. Consequently their numbers are at most the corresponding quotients in (4). Distinct critical primes occur no more often than leaf occurrences, so repeated trees and shared ancestry cannot invalidate the bound.

At each high critical q which could have reciprocal tame contact at prime t>q, forbid the one unit t phase modulo the corresponding coordinate as in §2. Native original p and any original r-native q require no restriction since they are automatically absent. The total additional forbidden phase count is bounded by the high-tree leaf count, not the total count of primes up to X. At each high noncritical node the imposed inverse moduli have no r factor and no forbidden second-coordinate factor (p in ordinary downgrade, l^j in complete erasure). In particular each added factor of any such modulus is either a prime factor of d_q (a child) or the node q itself from a lifted q² order. The exceptional q=l,j=1 is handled separately, and may add at most one forbidden square digit in total, not one per occurrence in the tree.

It follows that all prime divisors of the final inverse modulus, other than the free axes, are accounted for by the low bank or the finite forest. Every such prime is safe through depth two: a terminal low prime was already treated, a terminal critical prime is made absent, any other visited q is inverse-transferred from original depth at most one or is an erased/downgraded owner. Primes 2,3 are absent automatically. Also every W root is safe by the same rules, independently of whether its own residue was forced by the final modulus.

The CRT choices are now exactly those of §§4–5, with extra forbidden phase counts from the high tree. There are <r/4 total forbidden residues modulo r; in the ordinary downgrade <p/4 modulo p besides its owner inverse residue; in complete tame erasure <l/4 modulo l^j, among its noninverse lifts, besides at most one square digit at q=l,j=1. All these choices exist: for r,p≥5 the unit residue budget exceeds the count, and for l≥5 the l−2 or l−1 allowed lifts exceed the count plus one. If l=2 or3 the low critical count is zero, (4) gives zero high critical leaves, and q=l is absent because l|ab. If q=l,j=1 it is handled once even if rooted more than once. These choices and the inverse constraints specify a single reduced class modulo some finite M*. In the ordinary downgrade M* includes the chosen modp and modr, and in complete tame erasure the chosen modl^j and modr. All actual old bank requirements remain intact.

### 6.2. Free ordinary coordinates do not need their tame order locked

At any q∤ab, for odd prime t distinct from q, reciprocal square contact implies
    t Q_q(b)=Q_q(a) modq.                                      (5)
Indeed (-b)^t=a modq² implies equality of their (q−1)st powers modulo q²; sign is immaterial. Thus if b is Wieferich at q but a is ordinary, reciprocal square contact is impossible. If b is ordinary at q, at most one t digit modq can give a square contact, regardless of the tame phase. This is only a necessary condition and is exactly what is needed here.

All q≤R₀ and all q∈W, as well as all primes dividing M*, are already safe at the selected inverse/exceptional class (the free axes were handled explicitly). For any remaining q≤X that is not common-Wieferich, its own modq coordinate is completely free, and it is not a divisor of M*. If b ordinary choose a nonzero t modq different from the one digit in (5), if that digit is nonzero. There is always a choice because q≥5. If b Wieferich but a ordinary no extra condition is required. These new conditions for distinct primes are independent and consistent with M* by CRT. Crucially it is **not** necessary to maintain the tame inverse at these free primes, or to add any prime factor of their tame order to the constraint modulus.

Take prime t larger than X,R₀ and every original or forest prime; Dirichlet yields infinitely many. Their old data, all low-prime cleanliness, and all W cleanliness survive. Every other noncommon-Wieferich q≤X is safe by (5). This proves the assertion.

### 6.3. Explicit high-owner regimes

In the native case, and in the ordinary downgrade, the inherited inverse modulus obeys
    log M ≤ 2 log A+O(1) ≪ r.
Indeed each retained cofactor q contributes a divisor of q(q−1), of logarithmic size <2log q. In ordinary downgrade the extra d_p contributes ≤log p, and log A=2log p+∑_{q∈C}log q. Thus for all sufficiently large prime r, the native operation satisfies its reserve in (4) for W empty. For the ordinary nonnative owner the same holds when p≥K r/log r for a sufficiently large absolute K, since then p log p≥(K/2)r for large r. Both statements are uniform over the actual factorization, not just over a fixed support. One can also include any W with L satisfying the explicit reserves, for example w=o(r log r) in the native case, and w=o(min(r log r,p log p)) in the high ordinary regime with strict margin in the baseline reserve.

If the common-Wieferich bank is finite for the pair (a,b), then for all sufficiently large r in the native case, or sufficiently large r and p≥K r/log r in the ordinary case, the theorem gives a full arbitrary finite reciprocal square cutoff for every actual true singleton satisfying the hypotheses and all its eligible old factors. This is a conditional consequence of finiteness of common-Wieferich primes, **not** a theorem that such finiteness is known. Without that assumption, the theorem still gives the unconditional all-noncommon-Wieferich cutoff and the unconditional BT full cutoff, or an enlarged full cutoff wherever the actual finite common-Wieferich log budget permits. In neither case does a finite CRT family alone prove a squarefree reciprocal integer; a new repeated prime outside the prescribed cutoff is not controlled.

## 7. Positive prime frequency with a linear ordinary height cutoff and a square-root target-order cutoff

For a fixed original true singleton and any of the feasible selective closures in §6 or the [weighted low-owner inheritance theorem](dyadic-plus3-weighted-low-owner-inheritance.md), fix the resulting reduced class
    t≡t₀ mod M*
**before** appending the independent wild exclusions at unforced primes. All prescribed inherited/erasure data, all noncommon-Wieferich primes q|M*, the bounded full cutoff R₀ and any protected finite common-Wieferich bank are already safe for every sufficiently large prime t in this fixed class. The modulus M* is fixed as the reciprocal index grows; no growing-source uniformity is asserted.

There are constants c₁,c₂,c₃>0 depending on this fixed class and the fixed bases, such that for every sufficiently large X there are at least
    c₃ X/log X
prime t∈[X,2X] in the prescribed class, with all prescribed data intact, such that
    q²∤ b^t+a
for every noncommon-Wieferich prime q satisfying either
    q≤c₁ X,    or    ord_q(−a)≤c₂ √X.                          (6)
As always q|ab never contacts; the order in (6) is used at q∤ab. Thus the linear cutoff is also ≥(c₁/2)t on these rows and the order cutoff ≥(c₂/√2)√t. The order restriction has no upper bound on q itself. If all common-Wieferich primes have been protected by the fixed admissible closure, (6) screens all primes of either type through those cutoffs. This is not a whole-row squarefree theorem.

### 7.1. Start with a fixed wild sieve

For a fixed z exceeding the prime divisors of M* and the finite protected primes, apply (5) at the finitely many q≤z outside M*. Only q with Q_q(b)≠0 and c_q=Q_q(a)/Q_q(b)≠0 are relevant. Forbid the one nonzero residue t≡c_q modq for each such q. Base-b Wieferich but base-a ordinary has no square by (5); when c_q=0 a prime t>q cannot meet the residue. The common-Wieferich primes have no new restriction here.

By CRT these finitely many constraints specify a union of reduced classes modulo a **fixed** modulus, whose proportion among prime residues satisfying t≡t₀ mod M* equals
    V(z)=∏_{q≤z designated}(1−1/(q−1)) ≫ 1/log z.
The lower bound is Mertens' theorem and convergence of the ratio of the products with local factors 1−1/(q−1) and 1−1/q over q≥5. By the prime number theorem in fixed reduced arithmetic progressions, for all sufficiently large X (threshold may depend on z,M*), the number of surviving primes t∈[X,2X] is at least
    X V(z)/(2 φ(M*) log X).                                    (7)
All noncommon-Wieferich square contacts q≤z are excluded. The entire fixed selective-closure data remain safe.

### 7.2. Uniform convergent ordinary period tail

At a base-b ordinary prime q∤ab whose reciprocal square-contact class is nonempty, let d_q'=ord_q(b) and v_q=q d_q'. This is the exact multiplicative order of b modulo q²; square contact b^t≡−a modq² occurs on a **single** residue modulo v_q. Without assuming contact, put v_q=q d_q' for every q∤ab. Then
    ∑_{q>Z} 1/φ(v_q) ≪ Z^(−1/6)    (Z≥2),                    (8)
and the same bound holds for ∑1/v_q. To see this, in a dyad Y<q≤2Y split at d_q'≤Y^(1/3). Those primes divide the product of b^j−1 over 1≤j≤floor(Y^(1/3)), of log size O_b(Y^(2/3)), so there are O_b(Y^(2/3)/log Y) such primes. Each contributes O(1/Y) to 1/φ(v_q) since φ(v_q)=(q−1)φ(d_q'). All others have d_q'>Y^(1/3) and φ(d_q')≥√(d_q'/2) (immediate from prime powers), so each contributes O(Y^(−7/6)), and there are at most 2Y integers in the dyad. Summing the dyadic bounds proves (8). No assumption about the distribution of contact phases or simultaneous Wieferich primes is made.

### 7.3. Remove low-period hits by Brun–Titchmarsh

For every base-b ordinary q>z with v_q≤X^(1/2) and an actual square-contact class, intersect its one residue modv_q with the one fixed class modulo M*. If incompatible there are no hits. Otherwise the intersection is one class modulo H=lcm(M*,v_q)≤M* X^(1/2). If the intersection is not reduced it contains no prime t∈[X,2X] for large X: every prime factor of H is either a fixed prime of M* or at most q≤v_q≤X^(1/2). If reduced, the Brun–Titchmarsh inequality on an interval of length X gives at most
    2X/(φ(H) log(X/H)) ≪ X/(φ(v_q) log X)
such primes, for X large compared with fixed M*. Here φ(H)≥φ(v_q) by divisibility. We ignore the small wild sieve restrictions for this upper bound. Hence the total low-period square hits among the surviving primes (even without restricting q by (6)) are at most
    C X z^(−1/6)/log X
by (8). Choose the fixed z sufficiently large in terms of M* and the bases that this is ≤ X V(z)/(8 φ(M*)log X), possible since V(z)≫1/log z. This choice is made before taking X to infinity.

### 7.4. High-period hits: only actual candidate counts matter

For base-b ordinary q with v_q>X^(1/2), the inequality v_q=q d_q'<q² implies q>X^(1/4). Each possible square-contact class contains at most X/v_q+1 integers t∈[X,2X], whether or not prime or in the selected progression. Summing the main parts over **all** such q gives
    X ∑_{q>X^(1/4)} 1/v_q ≪ X^(1−1/24)=o(X/log X)
by (8). Only the rounding terms +1 have to be restricted to the targeted q in (6).

For q≤c₁ X the number of primes is O(c₁ X/log X) for fixed c₁>0 and all large X, by Chebyshev's bound. For e_q=ord_q(−a)≤c₂√X, every such q divides the product of the nonzero integers (-a)^j−1, 1≤j≤floor(c₂√X), of log absolute size O_a(c₂² X) for sufficiently large X and fixed c₂>0. In this high-period bank each q>X^(1/4), so the number of distinct such primes is O_a(c₂² X/log X), with no height restriction. Thus the entire high-period removal at the two cutoffs costs at most
    o(X/log X)+C'(c₁+c₂²) X/log X.
Choose c₁,c₂>0 small enough, depending on the fixed M*,z and bases, that this is ≤X V(z)/(8 φ(M*)log X) for large X.

Subtracting both low- and high-period removals from (7) leaves ≥X V(z)/(4 φ(M*)log X) primes, yielding c₃>0 and (6). Finally every noncommon-Wieferich prime either is base-b ordinary (treated by the period argument or finite wild sieve) or is base-b Wieferich and base-a ordinary (cannot make a reciprocal square by (5)). This establishes the claimed linear-height and square-root-order ordinary screen with positive relative prime frequency.

This argument uses only PNT in fixed progressions, Brun–Titchmarsh, Mertens, Chebyshev, and exact local period facts. The small fixed z is deliberately chosen before X grows. Sifting all q≤X^δ by their wild digits alone would unnecessarily lose another log X in the prime count and would not exploit the exact tame period in (8).

## 8. Native rank height and strict first hits in the surviving prime rows

On every prime t in the family of §7, any actual noncommon-Wieferich square owner q necessarily has b ordinary, and
    q>c₁ X,    e_q=ord_q(−a)>c₂√X.
Its actual tame contact b^t=-a modulo q implies e_q=d'_q/gcd(d'_q,t), where d'_q=ord_q(b). Thus d'_q≥e_q and the full ordinary square period qd'_q>c₁c₂ X^(3/2)>2X for all large X. In particular the t in [X,2X] is the strict first positive square hit for its q in that prefix, and the same q cannot own any other row in [1,2X].

If this owner is native to t, namely t|d'_q, primality of t forces d'_q=t e_q and hence
    q−1≥d'_q=t e_q>c₂ t√X≥(c₂/√2)t^(3/2).
This improves the linear height cutoff specifically for native repeated ordinary primes in the actual retained prime rows. It imposes no upper bound on their heights or ranks.

If the fixed common-Wieferich bank is fully protected and every reciprocal row in the surviving set is nonsquarefree, there must therefore be at least c₃ X/log X distinct, genuinely occurring noncommon-Wieferich square owner primes across that set, all with the stated height and target-order lower bounds. One can select an owner for each such row, with no collisions by the strict first-hit result. The same argument applies to any nonsquarefree subcollection, with its cardinality replacing c₃ X/log X. This is a necessary actual-owner supply, not a contradiction: those primes can be arbitrarily large, and the possible high first hits are the main remaining gap.
