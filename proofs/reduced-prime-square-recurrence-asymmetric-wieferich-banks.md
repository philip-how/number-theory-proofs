# Reduced-prime square recurrence or asymmetric Wieferich banks

*AI-assisted research note related to Erdős #1102. This is a prime-index recurrence alternative and a necessary Wieferich-count condition, not a fixed-shift squarefree-infinitude theorem.*

Fix multiplicatively independent integers a,c≥2 and a sign ε∈{−1,+1}. Let

    F_n=a^n+ε c,       G_m=c^m+ε a

for positive indices, interpreted at all sufficiently large indices when a minus sign is present. For an odd prime p∤ac write

    d_a=ord_p(a),       s_a=v_p(a^{p−1}−1)≥1,
    d_c=ord_p(c),       s_c=v_p(c^{p−1}−1)≥1.

Here a base is ordinary at p when its native depth s is 1, and Wieferich when s≥2.

Say p admits a **reduced tame contact** of the first family when there is a residue u mod d_a with gcd(u,d_a)=1 and a^u≡−ε c mod p. This is exactly the existence of a tame contact along a reduced prime-index arithmetic progression. For such a p the reciprocal family also has a reduced tame contact, by odd inverse exponents (§1).

Partition these primes into

* R: both bases ordinary, or both bases Wieferich;
* A: precisely one base ordinary, the other Wieferich.

Let R(X), A(X) count their distinct primes at most X. With natural iterated logarithms log_j for sufficiently large arguments, define

    f(X)=(log_2 X)^3/[log_3 X (log_4 X)^3].

**Theorem.** Unconditionally,

    R(X)+A(X) >>_{a,c} f(X).                               (1)

A prime of R has a reduced square-contact exponent class modulo ord_{p²}(a) for F_n, and likewise modulo ord_{p²}(c) for G_m. In particular each such prime gives square-divisible rows in a positive relative proportion of prime indices in each family.

A prime of A has exact valuation one at every sufficiently large PRIME exponent in its respective tame contact class, in both families. It cannot give a reduced square-contact phase at prime indices in either direction. However, in the direction whose base is ordinary it gives infinitely many actual exact-depth-two contacts at semiprime indices pℓ, where ℓ runs over primes in a fixed reduced residue class and is eventually larger than p.

Consequently, if the lower relative density of nonsquarefree prime-index rows in either one of the two families is zero (in particular if that family is eventually squarefree on prime indices), then R is empty and the asymmetric Wieferich bank satisfies A(X)>>_{a,c} f(X). This is a condition on the prime-index subsequence only, not eventual squarefreeness along all integer indices. Conversely if W_a(X)+W_c(X)=o(f(X)), with W_x(X) the number of Wieferich primes at most X to base x, then R(X)>>_{a,c} f(X), even counting only primes ordinary for both bases. Thus under this explicit counting hypothesis there are infinitely many distinct recurrent prime-square witnesses on prime indices in each family, and the lower relative density of nonsquarefree prime-index rows in each is positive. No such upper bound for Wieferich primes is asserted here.

For a=2 and any fixed positive odd integer c>1, multiplicative independence holds. Both signs are covered. The bound (1) uses the rank-two entropy method of §§8,10 of [the cross-base unbounded-contact note](cross-base-unbounded-prime-depth-reciprocity.md), explicitly credited below; its new scope here is the forward reduced-prime-contact partition, rather than merely the joint union of unbounded-contact primes at arbitrary integer exponents.

## 1. Exact local classification, including the semiprime phases

Fix a reduced tame contact p and choose an odd representative u of its reduced exponent class modulo d_a; this is possible since a reduced class modulo an even d_a is odd, while for odd d_a parity can be adjusted. Choose an odd inverse v of u modulo d_a. Then c^v≡(−ε)^v a^{uv}≡−ε a mod p. Because d_c divides 2d_a and v is odd and prime to d_a, v is reduced modulo d_c. This proves reciprocal reduced tame membership.

For x prime to p the order-lifting formula is

    ord_{p^h}(x)=d_x p^{max(h−s_x,0)}.

It follows either from LTE applied to x^{d_x}−1 or directly from principal units. Units mod p^h form a cyclic group for odd p. For both directions, the sign −ε has no effect on native depth because p−1 is even.

If both bases are ordinary, the tame contact lifts to p² with exactly one exponent class mod d_a p: the subgroup of a has order d_a p, and the target −ε c has tame order dividing d_a and wild order p. Its exponent residue modulo p is nonzero. Indeed writing Q_p(x)=(x^{p−1}−1)/p mod p, a square contact gives n Q_p(a)=Q_p(c) mod p and both sides' base quotients are units modulo p. This phase is reduced since its tame part is reduced. The same argument applies reciprocally. If both bases are Wieferich, each is a prime-to-p-order root of unity modulo p²; reduction modulo p is injective on that subgroup, so the tame equality already lifts to p². The period mod p² is just the tame order, again reduced in both directions.

If precisely one base is ordinary, consider a prime n in the reduced tame phase of F_n, n≠p. Comparing the (p−1)st powers of a^n and −ε c, LTE gives depths s_a and s_c because n is prime to p. Their difference has exact depth min(s_a,s_c)=1 since the depths are unequal. The quotient of that difference by F_n is a p-adic unit, by the derivative of X^{p−1} at a unit residue as the two arguments agree mod p. Hence v_p(F_n)=1. This works reciprocally too. In the direction of the ordinary base x, with other base y Wieferich, the exact p²-contact exponent satisfies k≡0 mod p (Q_p(y)=0 and Q_p(x)≠0); in the direction of the native base there is no square contact at all. This proves that A is precisely the reduced tame bank with no reduced square phase for prime indices.

For actual semiprime square contacts orient an A prime in its ordinary-base direction x, and take the reduced tame class k≡u_x mod d_x. At depth two the exponent condition is this tame class together with k≡0 mod p. Put k=pℓ, so ℓ≡p^(-1)u_x mod d_x is reduced. At depth three the target belongs to the subgroup of x (its principal p-part can be arbitrary, since x is ordinary), and there is exactly one exponent class mod d_x p² lifting the contact. Hence for k=pℓ exactly one residue of ℓ mod p gives depth at least three. Choose any different nonzero residue mod p, possible since p≥3. CRT gives a reduced class of ℓ modulo d_x p, and Dirichlet gives infinitely many primes ℓ in it. They are distinct from p for sufficiently large ℓ and give exact depth two. This proves the semiprime claim without any assumption about squarefreeness of other factors.

## 2. Actual reduced-prime-row product

Set D=ac+ε>0, A_0=a+ε c≠0 (independence excludes a=c), and C=∏_{p|a}p^{v_p(c)}. The part of F_n at primes dividing a is exactly C for large n. The integer D is coprime to ac. Take primes n in the fixed reduced class

    n ≡ −1 mod M,
    M=lcm(2, ord_{p^{v_p(D)+1}}(a) for p|D).

For every such sufficiently large prime n, the identity

    F_n ≡ ε a^(−1)D mod p^{v_p(D)+1}  (p|D)

stabilizes the exact D-parts. In particular the 2-part, whether it lies in C or D or is absent, is fixed. Primes dividing c but not a cannot divide F_n. Since n is large prime and F_n≡A_0 mod n, n cannot itself divide F_n.

Define the full nonrank product of the remaining prime factors by

    V_n=∏_{p|F_n, p∤CD, n∤ord_p(a)} p^{v_p(F_n)}.

Every selected p is odd, prime to ac, and has reduced tame contact: n is prime and n∤d_a. It belongs to R or A. Every prime outside CD V_n in the factorization of F_n has n|d_a, hence is 1 modulo n, including its higher powers. Therefore

    CD V_n ≡ F_n ≡ A_0 mod n,       CD V_n ≠ A_0.        (2)

The inequality follows because C≥1, D>|a+ε c| for a,c≥2, and V_n≥1. This is an actual integer-product constraint, with the prime-index exceptional rank n removed completely. It also shows that V_n is nontrivial for large n.

## 3. Entropy count on the reduced bank

We give the details ensuring that the earlier entropy method applies to this bank, without an assumption of all-index eventual squarefreeness, or any bound on individual valuations.

Take primes n∈[T/2,T] in the fixed reduced class of §2, for large T. Their number is >>_{a,c}T/log T by the prime number theorem in arithmetic progressions. Let Z be the number of distinct prime factors of the products V_n over these rows. Each prime is at most a^T+c and belongs to R or A. If Z≥√T/(log T)² the claimed bound is immediate; assume otherwise.

### 3.1. Pruning and height

For every bank prime of tame order d=d_a>√T, delete rows hitting its unique tame class. Each such prime touches at most √T+1 integer rows up to T. For a remaining bank prime write s=min(s_a,s_c).

If s_a≠s_c, every prime row hit n has depth exactly s by the same unit-derivative comparison as §1: n≠p, so the two powered units have unequal native depths s_a,s_c. No layers of greater depth occur.

If s_a=s_c=s, both units are prime-to-p-order roots modulo p^s. Tame equality lifts uniquely through that modulus. Beyond that native depth the target still belongs to the cyclic subgroup generated by a: its tame order divides d, and its principal order modulo p^h is the same p-power as that of a, since the native depths are equal. Thus each greater depth s+j is one class modulo d p^j. Delete rows in the first such class with d p^j>√T; this costs at most √T+1 rows per prime and removes every higher layer as well. The retained greater-depth phases, when they contain a retained prime row, are reduced since n∤d and n≠p.

Total deletions are O(Z(√T+1))=o(T/log T). The retained set has size Q>>_{a,c}T/log T.

Now the subgroup generated by a,c modulo p^s consists of prime-to-p-order units, on which reduction modulo p is injective. Its order is at most 2d, because c belongs to ±<a> modulo p. Pigeonhole a^i c^j, 0≤i,j≤floor(√(2d)), to obtain a nonzero signed exponent pair of size O(√d) giving a relation modulo p^s. Multiplicative independence makes the numerator of this relation minus one nonzero; its logarithmic absolute size is O_{a,c}(√d). As p^s divides it, we have

    s log p <<_{a,c} √d.

For any retained extra layer j, the modulus condition gives j log p≤(log T)/2. Hence every retained product has

    log V_n <<_{a,c} Z T^{1/4}.                         (3)

### 3.2. Lower entropy from actual product congruence

Sample n uniformly on the retained Q prime rows, and write V=V_n. For a fixed product v, (2) says every prime row attaining v divides the same nonzero integer CD v−A_0. By (3), there can be at most O_{a,c}((1+Z T^{1/4})/log T) such primes in [T/2,T]. Consequently

    max_v P(V=v) <<_{a,c} (1+Z T^{1/4})/T <<_{a,c} T^(−1/4),

and the Shannon entropy H(V) is >> log T.

### 3.3. Upper entropy from actual tame-order inventory

As in the cited cross-base note, the number of odd contact primes of either sign with d_a≤Y is O_{a,c}(Y^{3/2}/log(2Y)). For completeness, in d∈(Y/2,Y], pigeonhole the joint subgroup modulo p (size at most 2Y): p divides one of the O(Y) nonzero signed-marker numerators with exponent coordinates O(√Y). Their product has logarithmic size O_{a,c}(Y^{3/2}). Every prime in this range exceeds Y/2. Summing dyadic ranges gives the inventory. For a list of Z distinct bank primes with increasing tame orders d_i it implies d_i >>_{a,c}(i log(2i))^{2/3} and

    ∑_{i≤Z} log(2d_i)/φ(d_i)
      <<_{a,c} 1+Z^{1/3}(log(2Z))^{1/3} log log(3Z),       (4)

by φ(d)>>d/log log(3d) and summation of i^(−2/3).

The full product V is determined by its binary tame-hit variables and, only where native depths are equal, the additional retained higher-depth hit variables. Each tame bit has probability O(1/φ(d)) using Brun–Titchmarsh on its reduced class and the lower bound for Q; each retained j-bit has probability O(1/[φ(d)φ(p^j)]), since d p^j≤√T and its class is reduced. The standard binary entropy bound h(w)≤w log(e/w), with a trivial bound for bounded moduli, gives O(log(2d)/φ(d)) for the tame bit. The total for all additional bits of that prime is at most

    O(∑_{j≥1} log(2d p^j)/[φ(d)φ(p^j)])
       = O(log(2d)/φ(d)).

The equality follows from the geometric series using φ(p^j)=(p−1)p^{j−1}. The bound remains valid if only some layers occur. Entropy is subadditive; no independence is needed. Summing with (4) gives

    H(V) <<_{a,c} 1+ Z^{1/3}(log(2Z))^{1/3} log log(3Z).

Comparing with the lower entropy yields

    Z >>_{a,c} (log T)^3/[log_2 T (log_3 T)^3].

For X large choose T a sufficiently small fixed multiple of log X so that a^T+c≤X. Since Z≤R(X)+A(X), this proves (1).

## 4. Consequences and scope

One prime from R gives a fixed reduced square phase in each direction by §1; the prime number theorem in those fixed progressions gives positive lower relative density of nonsquarefree prime-index rows. Thus zero lower relative density in either direction rules out all R, leaving (1) as a lower bound on the asymmetric bank. Since A(X)≤W_a(X)+W_c(X), under the stated little-o hypothesis (1) forces the asserted lower bound on R even after removing its common-Wieferich members. The direct semiprime construction of §1 then describes actual square recurrence in the opposite alternative as well.

The proof does not establish the required small Wieferich count, exclude first-hit square primes of full exponent rank n, or show squarefree infinitude for a fixed shift. Its lower bound concerns **distinct actual reduced-tame contact primes**, not a density estimate for the whole prime set and not a count of arbitrary symbolic order patterns.

## 5. Every fixed compatible pair of reduced prime-index progressions

Fix M,N≥1 and reduced residues u mod M, v mod N with uv≡1 mod gcd(M,N). Let L=lcm(M,N). Define the restricted reduced tame bank to consist of odd primes p∤acL for which both of the following tame contact classes exist and are reduced:

* n≡u mod M, a^n≡−ε c mod p, as a class modulo lcm(M,d_a);
* m≡v mod N, c^m≡−ε a mod p, as a class modulo lcm(N,d_c).

Partition it into R_{u,v} (both bases ordinary or both Wieferich) and A_{u,v} (asymmetric), as before. For each such fixed compatible pair, with a,c multiplicatively independent,

    R_{u,v}(X)+A_{u,v}(X) >>_{a,c,M,N,u,v} f(X).          (5)

The primes of R_{u,v} give square-divisible rows at a positive relative proportion of prime indices in each specified progression. The primes of A_{u,v} have exact valuation one at prime contacts in either specified progression but give infinitely many exact-depth-two contacts at semiprime indices in the ordinary-base direction **inside its specified progression**. Thus unconditionally, the union of distinct primes with actual recurring squares at prime or semiprime indices in the two specified progressions is >> f(X). At least one fixed direction has infinitely many such primes. If the lower relative density of nonsquarefree PRIME rows is zero in either specified progression (relative to primes of that progression), the restricted bank is entirely asymmetric and A_{u,v}(X)>> f(X). The small-Wieferich-count consequence of the main theorem likewise holds for the specified progressions.

We check the local and product details; the entropy mechanism is the same as §3 and the forward/reflected mismatch of §§11.6–11.7 of the cited cross-base note is explicitly used.

### 5.1. Restricted local square/semiprime phases

At a restricted tame contact, the exponent class is reduced modulo the lcm of its order with M (or N). If both bases are ordinary, the unique nonzero wild residue modulo p can be adjoined to that class by CRT because p∤L and p∤d_a,d_c, keeping it reduced. If both native, the tame equality already supplies the square contact. Thus every R_{u,v} prime has reduced prime-square phases within the required progressions.

For an A_{u,v} prime the exact-one argument at prime indices in §1 still applies. Orient in its ordinary-base direction x, with target y native, and let the specified tame+progression class be k≡w mod E, where E=lcm(d_x,M) or lcm(d_x,N) as appropriate and gcd(w,E)=1. Its square phase requires k≡0 mod p; since p∤E, put k=pℓ with ℓ≡p^(-1)w mod E. This is reduced. Of the nonzero residues modulo p for ℓ, avoid the one giving a depth-three hit. CRT and Dirichlet give infinitely many prime ℓ in the resulting class, producing the claimed exact squares at semiprime k inside that specified progression.

### 5.2. Forward and reflected rows put primes into the restricted bank

Consider either of the following choices of actual row, with prime index r or s in the given reduced class:

    F_r=a^r+ε c,    r≡u mod M,  r≡v^(-1) mod N;
    H_s=c a^s+ε,    s≡−u mod M, s≡−v^(-1) mod N.

The compatibility condition assures both classes exist. The Fermat congruence targets are respectively A_+=a+εc and A_-=ac+ε, nonzero by independence. A prime outside 2acL dividing the row cannot equal the prime row index for large indices, since it would divide the fixed respective nonzero target.

For a forward row, retain only the primes with r∤d_a. The actual original tame exponent r is reduced modulo lcm(d_a,M). An odd inverse m of r modulo lcm(d_a,N) is available since r is prime to both moduli (adjust parity if necessary). It satisfies m≡v mod N and gives c^m≡−ε a mod p because c≡−ε a^r, and m is reduced modulo lcm(d_c,N) since d_c divides 2d_a. Thus the retained prime belongs to the restricted bank.

For a reflected row H_s, retain only the primes with s∤d_a. The tame original contact is −s, reduced modulo lcm(d_a,M) and congruent to u mod M (since a^(−s)≡−ε c). Choose an odd inverse m of −s modulo lcm(d_a,N), giving the required reciprocal contact and reduced residue as above. So this retained prime is also in the restricted bank. Primes discarded solely by a row-index divisor of d_a are congruent to 1 modulo the row index in either construction.

### 5.3. A universal fixed-support mismatch

We first choose one of these row constructions and a fixed reduced refinement so that the nonrank product below has a nonzero congruence difference. For ε=−1, when a<c use the forward row: its constant target A_+=a−c is negative, while the product is positive. If c<a, interchange the two families (and M,u with N,v), so this same sign argument applies. The restricted bank and its partition are symmetric by definition.

For ε=+1, A_-=ac+1>A_+=a+c>0. Some prime p_0 satisfies v_{p_0}(A_-)>v_{p_0}(A_+), since otherwise A_- would divide A_+. It is prime to ac, though it may be 2 or divide L.

Choose a sufficiently large prime r_0>p_0 in the forward reduced class of §5.2, set t=v_{p_0}(F_{r_0}), and let E=ord_{p_0^{t+1}}(a). Both the forward refinement r≡r_0 mod E and reflected refinement s≡−r_0 mod E are compatible with their respective initial classes and are reduced: E divides p_0^t(p_0−1) (also valid for p_0=2), and r_0>p_0. On the forward refinement the p_0-valuation is exactly t. On the reflected refinement,

    H_s ≡ a^(−r_0) (a^{r_0}+c) mod p_0^{t+1},

so the valuation is also exactly t. Since the two constant target valuations differ, choose the one of these two constructions where t differs from the valuation in its own target. Retain that fixed refined class.

In the chosen construction stabilize all valuations at primes dividing 2acL. This can always be done in a further fixed reduced refinement: on a forward row a prime dividing a has valuation v_p(c) for all large indices, and a prime dividing c but not a has valuation zero; all other fixed valuations are stabilized at a sufficiently large prime row index r_1 greater than those finitely many primes by adjoining their orders modulo one power above the exact valuation. Those orders have prime divisors ≤p<r_1. On reflected rows the primes of ac have valuation zero and the remaining fixed-prime orders stabilize their valuations identically. Let C_0 be the resulting fixed positive product supported on 2acL.

For the selected row construction write Z_n for its actual row value (n the prime row index), B_0 for its constant Fermat congruence target, and

    V_n=∏_{p|Z_n, p∤2acL, n∤d_a(p)} p^{v_p(Z_n)}

(using the swapped base/order if the minus sign construction used the reciprocal forward row). Every bank prime belongs to the restricted bank by §5.2. All excluded non-fixed prime factors are 1 modulo n. We have

    C_0 V_n ≡ Z_n ≡ B_0 mod n,        C_0 V_n ≠ B_0.     (6)

For the minus sign the inequality was the sign argument. For the plus sign the p_0-valuation mismatch persists: if p_0 divides the fixed support it is included exactly in C_0; if it has t=0 it is absent; otherwise, for all sufficiently large prime rows n>p_0 it is in V_n because n∤d_a(p_0) (d_a(p_0)≤p_0−1). Its exact valuation is then included. Thus the inequality also holds in this construction.

### 5.4. Entropy transfer

Weighted valuations and pruning remain valid for the chosen rows. For forward rows these are exactly §3.1. For a reflected H_s=c a^s+ε row the target of a^s is −ε/c, with the same native depth as c and tame membership in the subgroup of a. Since H_s is a unit multiple of a^(−s)+ε c at the odd contact prime, unequal native depths give exact min(s_a,s_c) at prime s≠p by the unit-derivative comparison and LTE for signed exponent −s; equality of the depths gives the same unique higher layer classes with modulus d_a p^j. (LTE here follows for negative exponents as well by dividing by units.) All retained bank primes have the same joint subgroup bound of size at most 2d_a, and the retained extra layer phases are reduced because the row indices are prime, not p and not dividing d_a.

Apply the pruning, actual product-occurrence entropy lower bound, and tame-order inventory and entropy upper bound of §3 to (6). The fixed support C_0 and target B_0 are constant, the row-index progression remains fixed and reduced, and every retained prime is at most a^T+c or c a^T+1 (with swapped bases when appropriate). Thus the same estimates give Z distinct bank primes at height comparable on the logarithmic scale to T, with

    Z >> (log T)^3/[log_2 T (log_3 T)^3],

and Z is no larger than the count of the restricted bank at that height. Taking T a sufficiently small fixed multiple of log X proves (5). The local classification and actual semiprime contact construction of §5.1 establish all claimed sparse-index consequences. No prescribed individual direction is guaranteed to provide square contacts; the lower bound is on the union for the compatible pair.

## 6. Simultaneous square banks or a fixed asymmetric refinement

The compatible-pair result admits a nested-prime strengthening. Start with any compatible reduced pair as in §5, and refine it to a common even modulus L and inverse reduced residues r,r^(-1): take L a common multiple of M,N and 2, and use CRT for r≡u mod M and r≡v^(-1) mod N, choosing an odd reduced lift when necessary.

At any such stage, suppose p belongs to R_{r,r^(-1)} (as always p∤2acL). Its first tame contact in the prescribed class is reduced and compatible with n≡r mod L. Write d=d_a(p). There is a reduced square phase modulo lcm(L,ord_{p²}(a)) by §5.1. Choose a sufficiently large prime n_* in this phase, larger than p and with F_{n_*} nonzero. Let h=v_p(F_{n_*})≥2. Refine the common modulus to

    L'=lcm(L, ord_{p^{h+1}}(a), p, 2)

and the original class to n≡n_* mod L'. This class is reduced: n_* is prime to L and d, and since n_*>p it is prime to p, while the lifted order divides d p^h. It preserves the old class and the exact valuation h at p. Take the reciprocal class m≡n_*^(-1) mod L', preserving the earlier reciprocal class. Because m is odd and prime to p, binomial exact-depth transfer (as in the earlier cross-base note and the odd-depth nonresidue bank) gives v_p(G_m)=h for all sufficiently large prime m in that class: write c=−ε a^{n_*}+b p^h with p∤b, and use n_* m≡1 mod ord_{p^{h+1}}(a). All previous square witnesses and their exact depths persist.

Each selection adjoins a new prime p to the modulus, excluding it from subsequent restricted banks. Iterating supplies the following unconditional alternative, within some common-modulus refinements of the prescribed pair:

* For every j there exist j distinct primes and exact depths at least two, attained **simultaneously at prime indices in BOTH directions** on a pair of inverse reduced progressions.
* Or the process halts at a fixed inverse reduced pair for which R_{r,r^(-1)} is empty (outside the modulus, as in the definition). Then its asymmetric bank A_{r,r^(-1)} has count >> f(X) by (5) and supplies the semiprime exact-square recurrences of §5 in at least one direction.

This is an alternative: if arbitrary-length simultaneous square banks have already been obtained, the first conclusion suffices; otherwise any sequential selection must eventually halt and produce the second. We make no assertion that the two alternatives are mutually exclusive.

Under the explicit hypothesis W_a(X)+W_c(X)=o(f(X)), equation (5) guarantees >> f(X) ordinary-both primes in R in every fixed compatible pair. Thus the process can continue as long as desired, and every selected exact depth can moreover be taken to be two. Indeed for a prime ordinary for both bases, in the original compatible reduced tame phase the square-contact condition fixes a nonzero residue of n modulo p. Because p∤L and p∤d_a, adjoin this residue to the old class, and choose one of its lifts modulo p² avoiding the single class giving p³-contact. CRT preserves a reduced residue modulo lcm(L,d_a p²), which contains ord_{p³}(a). Dirichlet supplies prime n_* in that class, with exact h=2. The reciprocal inverse construction then preserves the exact two in both families.

Thus the small-Wieferich-count hypothesis gives, for every prescribed compatible pair and every j, arbitrarily late prime indices of BOTH families with j simultaneous exact-depth-two prime factors. This strengthens the individual-contact count under that hypothesis; it does not conclude anything about squarefreeness of other rows, and the hypothesis itself is not proved.

## 7. Primitive-rank square cutoff under the absence of a reduced square phase

Here is a direct additional consequence of the local partition. It concerns actual prime-square owners at prime indices; the cutoff mechanism is the same as in the [earlier reciprocal prime-row cutoff note](cross-base-reciprocal-prime-row-cutoff.md), credited here, which applies on the reciprocal side under absence of recurring squares at arbitrary original indices.

For large prime r and any odd p∤ac with p^h|F_r, h≥2, necessarily p≠r since F_r≡a+εc mod r and a+εc≠0. If r∤d_a(p), then the actual square phase is reduced modulo ord_{p²}(a), since this order divides p(p−1), with its other factors dividing d_a. Hence p belongs to R. In the remaining case r|d_a, put k=(p−1)/r. The actual equality a^r≡−ε c mod p^h gives at tame depth

    ord_p(−ε c)=d_a/r | k,
    (−ε c)^k ≡ a^{p−1} mod p^h.

The first assertion follows from the order of the rth power (r is prime and divides d_a). The second is its literal lifted power congruence. As k divides p−1 it is prime to p, and LTE gives v_p((−ε c)^k−1)=s_c. Thus

    min(s_a,h)=min(s_c,h),       p^{s_c}|(−ε c)^k−1.

In particular a rank-r square owner also cannot be asymmetric: it is ordinary for both bases or Wieferich for both.

Uniformly for T large, 1≤K<T/3 and any integer S≥1, the number of prime row indices r∈[T,2T] having such a rank-r owner p≤rK+1 with s_c≥S is

    O_c(K²/(S log T)).                                      (7)

Indeed each candidate p divides the integer product of |(−ε c)^k−1| over 1≤k≤floor K, to depth at least S in one factor. These integers are nonzero since c≥2, and their total logarithmic size is O_c(K²). Every candidate p is >T (as p≡1 mod r), while p−1≤2TK<T². Thus p−1 has at most one prime divisor r in [T,2T]. Counting the distinct candidate primes by their contribution of at least S log T gives (7) and bounds the number of touched rows as well.

In particular if R is empty, ALL odd square owners p∤ac at sufficiently large prime rows in the original family fall under this rank restriction. Taking K=T^{1/2}/ω(T) with arbitrary slowly diverging ω gives o(T/log T) prime indices touched by square owners up to p≤rK+1. Equivalently, for every fixed 0<δ<1/2, all but O_{c,δ}(T^{1−2δ}/log T) prime rows have no such square owner through p≤r^{3/2−δ} (use K=O(T^{1/2−δ})). This is a direct cutoff under the prime-index-only absence of a reduced square phase, weaker than imposing the original all-index eventual-squarefree hypothesis. It does not exclude arbitrary large isolated rank-r square owners. For the dyadic odd shifts p=2 is never an owner and p|c cannot divide the row; for general a,c the statement expressly excludes p|2ac.

For the restricted bank of §5, the analogous implication of R_{u,v}=∅ applies only to sufficiently large prime rows in the compatible **forward** class r≡u mod M, r≡v^(-1) mod N, and only to odd square owners p∤2acL (L=lcm(M,N)). Indeed a nonrank owner outside that fixed support would give reduced reciprocal tame membership by §5.2 and, by its actual square contact and §5.1, would belong to R_{u,v}. Thus under this restricted absence all such exterior square owners satisfy the same quantitative cutoff. No assertion excludes square factors at primes dividing 2acL: these fixed-support primes may recur at square depth, even if the restricted R-bank is empty. In particular, a prime divisor of L is not ruled out by the hypothesis.


## 8. Higher-power sparse-index costs and the dependent-base reduced bank

Let a,c≥2, ε∈{−1,+1}, F_n=a^n+εc, G_m=c^m+εa, and let p be odd with p∤ac. Write d_b=ord_p(b) and s_b=v_p(b^(p−1)−1). Fix any compatible reduced progression pair u mod M, v mod N as before, take L=lcm(M,N), and suppose p∤L admits the restricted reduced tame contact in these two progressions. Write H≥2 for a required power depth.

### 8.1. Exact local cost of a prescribed depth

At any tame contact in base x, target y (either orientation of the fixed pair), the unit derivative of T↦T^(p−1) implies

    v_p(x^n+εy)=v_p(x^(n(p−1))−y^(p−1)).

Indeed x^n≡−εy mod p, and the quotient on factoring the difference of (p−1)st powers is a p-unit. By LTE the first powered unit has depth s_x+v_p(n), while the second has depth s_y. When these depths are unequal, the displayed valuation is exactly their minimum.

If s_a=s_c=s, the tame equality lifts modulo p^s by injectivity of reduction on the prime-to-p-order subgroup. At all higher levels the target is in the subgroup of the base: its tame order divides that of the base, and both have equal principal order p^(max(h−s,0)) modulo p^h. The exponent class solving modulo p^(s+1) has a nonzero p-digit, by comparing the first nonzero principal-unit coefficients. Thus the square or higher-power phase at any prescribed depth is reduced, and for every h≥s one can take infinitely many prime exponents of exact depth h in each specified progression. At h=s choose a nonzero p-digit avoiding the single higher phase; p≥3 leaves at least one choice. At h>s retain the previous nonzero digit and avoid the single next lift. CRT with the fixed progression is valid since p∤L; reduced residues give Dirichlet primes. No contact at exact depth less than s is possible.

If s_a≠s_c, every tame contact at sufficiently large prime exponents (distinct from p) has exact depth min(s_a,s_c) in either direction. Consequently a reduced prime-index phase with depth at least H exists in both directions exactly when the native depths are equal or min(s_a,s_c)≥H. If unequal with s=min(s_a,s_c)<H, put t=max(s_a,s_c) and orient the family with the smaller native base depth s. The opposite orientation has only depth s at every tame contact, irrespective of the exponent's p-valuation.

In the smaller-depth orientation define k=min(H,t)−s≥1. For a contact at depth at least H it is necessary that v_p(n)≥k if H≤t, and that v_p(n)=k if H>t. These assertions follow from the minimum formula and LTE, because when H>t the two powered native depths must match exactly to permit cancellation beyond t. These valuations are attained with arbitrarily large indices of the specific form n=p^k ℓ, ℓ prime distinct from p, and with exact prescribed depth H, as follows. Let n≡w mod E=lcm(d_x,M) (or lcm(d_x,N) in the other orientation) denote the required reduced tame progression.

* If H<t, impose ℓ≡p^(−k)w mod E and ℓ not divisible by p. The depths H<t give exact H.
* If H=t, use that same tame progression and exclude the single nonzero residue of ℓ modulo p matching the first nonzero principal-unit coefficients; the remaining nonzero digits give exact H.
* If H>t, the target belongs to the subgroup generated by the base at all depths (its native depth is larger and its tame order divides that of the base). The unique lifted exponent class modulo d_x p^(H−s) for depth H has p-adic valuation t−s=k. Divide its wild residue by p^k to obtain a unit class for ℓ modulo p^(H−t). Choose one of the p refinements modulo p^(H−t+1) except the single refinement producing depth H+1. The resulting ℓ has exact H contact in conjunction with its reduced class p^(−k)w mod E.

In every case p∤E, so CRT and Dirichlet provide infinitely many ℓ in the required reduced class. This proves an exact sparsity cost for arbitrarily late indices: in the asymmetric case with s<H, the smallest possible bound on Ω(n) for infinitely many such contacts is k+1, and it is attained by prime-power times prime as above. Necessity follows because the required p^k divides n, and at most k prime factors counted with multiplicity would leave only the single integer p^k. In particular k+1≤H. The opposite (larger-native-base) orientation cannot even attain the required depth H.

### 8.2. Unconditional global higher-power sparse recurrence

For the multiplicatively independent pair, let R_H and A_H partition the same restricted reduced tame bank into primes with either equal native depths or min≥H, and the rest, respectively. In the existing compatible-pair theorem the total bank has count

    R_H(X)+A_H(X) ≫ f(X)=(log_2 X)^3/[log_3 X (log_4 X)^3].

The proof's count is for the tame bank and therefore is unchanged. Section 8.1 converts every member to an actual recurring p^H divisor on prime indices in both directions (R_H), or on indices p^k ℓ of Ω at most H in one direction (A_H). Thus for every fixed H the joint count of distinct recurring p^H witnesses at indices of Ω at most H on any prescribed compatible pair is ≫f(X). In particular the conclusion is unconditional and concerns sparse indices, not all-integer recurrence alone. If the lower relative density of non-H-power-free prime-index rows is zero in one prescribed progression, R_H is empty: a single R_H prime gives a fixed reduced phase with positive relative density by PNT in progressions. Then A_H(X)≫f(X). The asymmetry is quantified by the exact local cost above. This extends the H=2 square/semiprime case, not a proof that any fixed shift has infinitely many fully H-power-free values.

### 8.3. Dependent bases: a stronger prime-index bank in both directions

Now suppose a and c are multiplicatively dependent integers ≥2. Write a=g^A, c=g^B with integers g≥2, A,B≥1. For either sign and every fixed compatible reduced pair as above there are

    ≫_{a,c,M,N,u,v} log X

distinct odd primes p≤X, outside acL, admitting reduced tame contacts in both specified progressions, with s_a=s_c. Thus each such prime has unbounded recurring depth on PRIME indices in both progressions. This is a reduced-phase version of the earlier [dependent-base unbounded-contact count](cross-base-unbounded-prime-depth-reciprocity.md#118-dependent-bases-an-individual-bound-in-every-fixed-progression), which treats arbitrary indices.

Indeed the compatibility of u,v permits a reduced residue n≡u mod M, n≡v^(−1) mod N. Refine it by imposing odd n and gcd(n,B)=1: for each prime divisor of B already in L the residue is a unit, and for each other prime choose a nonzero digit by CRT. This gives an entire fixed reduced progression of integers n, not an assumption that the generating n is prime. For each sufficiently large n in this class let k=An−B>0 and take, by the classical Bang–Zsigmondy primitive-divisor theorem, a prime p of exact g-order D=k for ε=−1, or D=2k for ε=+1. The finite exceptional orders are irrelevant. Since p≥D+1 and D→∞, eventually p is odd and prime to gAB L. Then g^k≡−ε mod p, so a^n≡−εc. Moreover gcd(n,D)=1 because n is odd and gcd(n,B)=1, and d_a divides D, making the forward tame class reduced.

Choose an odd inverse m of n modulo lcm(d_a,N), enlarged to include 2 if necessary. Since n is a unit modulo those moduli and n≡v^(−1) mod N, m≡v mod N, and c^m≡−εa mod p; d_c divides 2d_a, giving a reduced reciprocal tame class. Both contacts lie in the specified progressions. Native depths satisfy s_a=s_c=s_g by LTE and p∤AB. In particular Section 8.1 applies regardless of ordinary/Wieferich status. Distinct n give distinct orders D and therefore distinct p. Since p≤g^D−1≤exp(2An log g), all sufficiently large n up to a small fixed multiple of log X supply distinct p≤X. There are ≫log X such n in the fixed progression, proving the claim.

As a corollary, for dependent bases every fixed compatible progression pair can be further refined to inverse reduced prime-index progressions bearing any desired finite number of simultaneous distinct p^H divisors in BOTH directions, unconditionally (and exact depths at least H). First refine to a common even modulus and inverse residues. Choose a new bank p outside the common modulus using the preceding count, choose an exact depth h≥max(H,s_a) in the reduced prime solver, and enlarge the common modulus by p, 2 and ord_(p^(h+1))(a). Its reduced prime class has exact depth h. The inverse class has the same valuation by the signed binomial transfer as in the preceding nested-bank theorem (prime exponents p-units, inverse modulo lifted order). Iterate; old classes and depths persist and new bank primes are distinct. Arbitrary preassigned exact depth H at primes with s_a>H is not claimed.

These dependent results require neither a Wieferich upper bound nor a finite computation. They demonstrate prime-index nonsquarefreeness/power-divisibility, not that all sufficiently large prime indices are bad, and not the original fixed-shift squarefree infinitude.
