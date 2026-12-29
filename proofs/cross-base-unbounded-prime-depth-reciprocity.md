# Cross-base reciprocity for unbounded individual prime depths

*AI-assisted proof note. This strengthens the preceding [cross-base eventual-squarefree obstruction](cross-base-reciprocal-squarefree-obstruction.md). It requires neither an eventual squarefree condition nor any uniform bound on valuations, and does not even require bounded valuations at 2. Its conclusion concerns arbitrary recurring prime powers, not the existence of infinitely many wholly squarefree terms of one fixed shift. No remaining Erdős #1102 property P case is claimed solved.*

Fix positive integers a,b≥2, with no coprimality hypothesis, and ε∈{−1,+1}. For an odd prime p∤x put

    d_x(p)=ord_p(x),    s_x(p)=v_p(x^{p−1}−1)≥1.

An **unbounded contact prime** for x^n+εy is an odd p∤x for which, for every h≥1, there are infinitely many positive n with p^h|x^n+εy. Equivalently there is a contact modulo p^h for every h (periodicity supplies infinitely many positive n at each depth). Such a prime necessarily does not divide y.

**Theorem 1.** If a^n+εb has no unbounded contact prime, then b^m+εa has infinitely many distinct odd unbounded contact primes p∤ab with

    s_a(p)>s_b(p).

Each can attain every exact depth h≥s_b(p) on an infinite arithmetic progression of positive reciprocal exponents m. In particular, at least one of the two reciprocal families has an odd unbounded contact prime. If one lacks all such primes, the other has infinitely many distinct ones.

The absence assumption is a condition prime by prime. The bound on valuations at one prime may depend arbitrarily on that prime; there is no hypothesis of any common bound. The prime 2 is excluded from the assumption as well as the conclusion. Ordinary eventual k-freeness for any fixed k≥2 implies this absence assumption, and in that case the selected reciprocal primes all have 1≤s_b(p)<k. Thus the two reciprocal families cannot both be eventually power-free at any two fixed exponents, even if those exponents differ.

## 1. Exact local principal-depth inequality

We use the standard odd-prime lifting formula

    ord_{p^h}(x)=d_x(p) p^{max(h−s_x(p),0)}.

Indeed p does not divide (p−1)/d_x(p), so s_x(p)=v_p(x^{d_x(p)}−1) by LTE. The order formula follows by applying LTE again to multiples of d_x(p). Units modulo p^h form a cyclic group for odd p.

If a tame contact a^n≡−εb mod p exists, then d_{−εb}(p)|d_a(p) and s_{−εb}(p)=s_b(p). If s_b(p)≥s_a(p), the order of −εb modulo p^h divides the order of a modulo p^h for **every** h, by the lifting formula. Cyclicity then supplies a contact a^n≡−εb mod p^h at every depth, contradicting the absence assumption. Consequently every odd tame contact in the original family has

    s_b(p)<s_a(p).                                      (1)

Moreover its exact valuation is s_b(p), independently of the exponent in the tame class. To see this, compare (a^n)^{p−1} and b^{p−1}. The first is 1 mod p^{s_a}, the second differs from 1 at exact depth s_b. Since a^n≡−εb mod p and −ε disappears when raised to p−1, the derivative of the (p−1)-power map is a unit at this residue; equivalently use the factorization of the difference of powers. Hence

    v_p(a^n+εb)=v_p(a^{n(p−1)}−b^{p−1})=s_b(p).

Consider the inverse rows F_r=b a^r+ε for every positive integer r. They are positive and coprime to ab. If odd p|F_r, then a^{−r}≡−εb mod p, a tame original contact. Thus (1) holds, and by the same comparison (now (b a^r)^{p−1}−1),

    v_p(F_r)=s_b(p).                                    (2)

This exact depth depends on p and not on the row. If the original family is eventually k-free, or eventually k-free at all primes p∤a, then no p^k can divide any F_r, since such a contact transfers to n≡−r mod ord_{p^k}(a) and recurs arbitrarily late. In that special case s_b(p)≤k−1 in (2).

Conversely, suppose p satisfying (1) has a reciprocal tame contact b^m≡−εa mod p. The order divisibility proof with bases exchanged applies because s_a>s_b; this contact lifts to every depth. At depth h≥s_b the lifted order of b increases by a factor p from h to h+1. Exactly one of the p exponent classes above a contact class hits the next depth; the other p−1 have exact valuation h. Such classes contain infinitely many positive exponents. This proves the asserted high-depth recurrence whenever the reciprocal tame condition holds.

## 2. Main finiteness contradiction without a uniform depth bound

Let S consist of all odd primes p∤ab with s_b(p)<s_a(p) and a reciprocal tame contact. We prove S infinite. Suppose otherwise.

Take an odd prime r and an odd factor p|F_r. Write d=d_a(p). If r∤d there exists an odd inverse m of −r modulo d (if d even, all inverses are odd; if d odd, adjust its parity). Since b≡−ε a^{−r} mod p, it follows that b^m≡−εa mod p. Thus p∈S. Every odd factor outside S must satisfy r|d|(p−1), so it is 1 mod r.

The factor of F_r supported on odd primes in S is bounded independently of r by the fixed product ∏_{p∈S}p^{s_b(p)}, using (2). There is no assumption that these s_b(p) have a common bound over all primes: this product is finite precisely because S is assumed finite. The factor at 2 need not be bounded over all prime r either. We deal with it by fixing suitable reduced congruence classes.

Put A=ab+ε≥3. For any fixed positive odd r_0, and any fixed modulus D with gcd(r_0,D)=1, choose K so that v_2(F_{r_0})<K. If ab is odd, a is an odd unit and a^r modulo 2^K is determined by r mod 2^K. Thus for all r≡r_0 mod lcm(D,2^K), v_2(F_r)=v_2(F_{r_0}). If ab is even then all F_r are odd and this stabilization is automatic. The congruence class is reduced, because r_0 is odd and prime to D. Dirichlet gives infinitely many arbitrarily large primes r in the class.

On this class include the full even part of F_r with its S-supported part, forming

    A_r=2^{v_2(F_{r_0})} ⋅ ∏_{p∈S, p|F_r} p^{s_b(p)}.

It is positive and bounded in the chosen class. Since all remaining factors are 1 mod r, Fermat's little theorem gives

    A_r≡F_r≡A (mod r).

Therefore for every sufficiently large prime r in the chosen class,

    A_r=A.                                               (3)

The choice of class and r_0 was arbitrary subject to the preceding coprimality conditions.

### Every odd prime factor of A has order at most two

Let p be any odd prime divisor of A, and let d=d_a(p). For every reduced residue z mod d, choose a positive odd integer r_0≡z mod d (if d is odd, choose the representative odd). Apply the stabilization argument with D=d and this r_0. Equality (3) implies p|F_r for all sufficiently large primes in the resulting class, since p divides A. In particular p lies in S, and its valuation in A equals s_b(p) by (2). Since p|F_1=A as well, p|F_r is equivalent to a^{r−1}≡1 mod p. Hence z must be 1 mod d. Thus every reduced residue class mod d is the identity, giving d=1 or 2.

Using (1) and the exact valuation in A, this yields

    p^{v_p(A)+1} | a²−1                                (p odd, p|A).   (4)

### The extra 2-adic factor

If ab is even, A is odd and no further argument is needed. If ab is odd, put t=v_2(A)=v_2(F_1)≥1. Apply the stabilization argument separately at r_0=3 (with D=1). Equality (3) forces v_2(F_3)=t, since its left side has exactly the stabilized even exponent. Both F_3 and F_1 then have exact valuation t, so their difference is divisible by 2^{t+1}. The exact identity

    F_3−F_1=ab(a²−1)

with ab odd shows

    2^{t+1} | a²−1.                                    (5)

This step does not assume any bound on v_2(F_r) over arbitrary r.

### Contradiction

Multiplying (4) and (5) over the distinct primes of A gives

    A rad(A) | a²−1.

In particular a²≡1 and ab≡−ε mod A, which imply b≡−εa mod A. If ε=+1 this requires ab+1|a+b, impossible since a,b≥2 give ab+1>a+b. If ε=−1 it requires ab−1|a−b. Since ab−1>|a−b|, we must have a=b. But then A=a²−1>1, so the extra factor rad(A) in the divisibility is impossible. Thus S is infinite.

This proves Theorem 1, including the minus-sign diagonal a=b and all common-factor cases. No distribution assumption about Wieferich primes, Artin membership, or the wild phases occurs.

## 3. A uniform avoidance class and nested exact-depth banks

The preceding contradiction also identifies a fixed reduced class of prime r in which any finite S-supported product cannot equal A, even without assuming S finite.

For each odd p|A=F_1, (1)–(2) hold. Either there is such a p_0 with d_0=d_a(p_0)>2, or v_2(F_3)≠v_2(F_1). Indeed if neither occurs then (4)–(5) follow directly, yielding the same impossible divisibility.

In the first case choose a positive odd r_0≡−1 mod d_0, reduced modulo d_0, and stabilize the even valuation by adjoining 2^K with K>v_2(F_{r_0}). Write D_0=lcm(d_0,2^K), and retain the class r≡r_0 mod D_0. Then p_0 never divides F_r there, because p_0|F_1 and r is not 1 mod d_0. In the second case take r_0=3 and D_0=2^K, K>v_2(F_3), so every row has even valuation different from that of A. In either case the class is reduced, its even valuation is fixed, and for every r in that class the integer supported on any subset of odd factors of F_r together with its even part cannot equal A.

Now let r be a sufficiently large prime in this class or any reduced refinement of it. Define the actual reciprocal contact factors

    V_r = ∏_{p odd, p|F_r, r∤d_a(p)} p^{s_b(p)}.

Every factor p lies in the set S from §2, now known infinite. All other odd factors of F_r are 1 mod r. If C=2^{v_2(F_{r_0})}, then C V_r≡A mod r but C V_r≠A by the avoidance property. For r>A, positivity forces

    C V_r ≥ A+r.                                       (6)

In particular in every reduced refinement of the avoidance class, infinitely many distinct p must occur among the V_r at growing prime r: otherwise their fixed depths (2) make V_r bounded, contrary to (6).

Inductively select a new odd prime p dividing V_r at a prime r in the current reduced class, then enlarge its modulus by d_a(p) and keep the residue of that r. This is still reduced because r∤d_a(p). All earlier chosen tame contacts in F_r are preserved. Repeat to obtain arbitrarily many distinct p_i and a common reduced class of prime r on which all p_i divide F_r.

At any finite stage take a prime r in the final class larger than all p_i. Choose an odd integer m inverse to −r modulo lcm(d_a(p_i),p_i over i); include an extra parity modulus if necessary to make a common reduced class of such odd m. Then b^m≡−εa mod every p_i and p_i∤m. At this contact the valuation is exactly s_b(p_i): the (p_i−1)-power of b^m differs from 1 at depth s_b(p_i) by LTE, while the (p_i−1)-power of a differs at the strictly greater depth s_a(p_i). The same unit-derivative comparison as in §1 gives the valuation assertion for b^m+εa. Since b≡−ε a^{−r} mod p_i, its tame order divides lcm(2,d_a(p_i)); thus the entire chosen reduced m class preserves those tame contacts and nonzero m mod p_i. Dirichlet gives infinitely many **prime** reciprocal exponents m simultaneously with these exact depths s_b(p_i).

This is a simultaneous heterogeneous-depth bank. If the original family is eventually k-free for fixed k, then s_b(p_i)∈{1,...,k−1}; an infinite nested choice has infinitely many primes of one fixed such depth, giving arbitrarily large simultaneous equal-depth banks along prime reciprocal exponents at that depth. It is not asserted that the common depth is ≥2. Nor may one increase these depths simultaneously without further compatibility: requiring m divisible by p_i to increase the relative depth can conflict with another selected tame congruence if p_i|d_b(p_j).

The same construction works in a prescribed reduced reciprocal class m≡v mod N whenever the fixed avoidance class for r is compatible with r≡−v^{−1} mod N. Start with the combined reduced class and include N in the final inverse calculation. For example every N coprime to D_0 and every reduced v is allowed. Discard the finitely many p|N when selecting new primes; then each chosen p individually has exact arbitrarily high-depth contacts in this progression as well, by ordinary exponent lifting beyond its base depth. We make no claim for reciprocal classes incompatible with the avoidance class.

## 4. Quantitative growth, even with unbounded varying local depths

Under the absence hypothesis, a and b must be multiplicatively independent. Otherwise write a=g^u,b=g^v with integer g≥2 and positive u,v (compare the prime valuation vectors). At each odd p|F_r, p∤g and LTE gives

    s_a(p)=s_g(p)+v_p(u),    s_b(p)=s_g(p)+v_p(v).

Inequality (1) implies p|u, so all odd prime factors of all inverse rows belong to one finite set, each with its fixed valuation (2). Restrict r to any fixed class with stabilized even valuation as above. Then F_r would be bounded as r→∞ along that class, contrary to b a^r+ε→∞.

Let S(X) count the primes of S at most X. With log_j denoting the j-fold iterated natural logarithm for sufficiently large arguments, we obtain

    S(X) ≫_{a,b} log_2 X ⋅ log_3 X / log_5 X.           (7)

This is the same quantitative lower bound as in the preceding eventual-squarefree proof, despite the absence of a uniform valuation bound. Here we additionally use the prime number theorem in fixed reduced classes and Brun–Titchmarsh, both unconditional.

For large T, take prime r∈[T/2,T] in the fixed reduced avoidance class of §3. Let Z_T count the distinct p appearing in all V_r in this interval. Every p≤b a^T+1. If Z_T≥sqrt(T)/(log T)^2, the claimed eventual lower bound is immediate. Otherwise discard all rows containing a factor p of V_r with d=d_a(p)>sqrt(T); each such p can hit at most sqrt(T)+1 integer rows up to T, since its tame class is unique. Thus only O(T/(log T)^2) rows are discarded. The PNT in the fixed class leaves ≫T/log T prime rows, all factors of whose V_r have d≤sqrt(T). By (6), the sum of log V_r over those rows is ≫T.

Each p occurring in V_r has a reduced tame contact class modulo d, since r is prime and r∤d. For d≤sqrt(T), Brun–Titchmarsh bounds the number of its hits at prime r≤T by O(T/(φ(d)log T)) (for d=1 use the PNT). Its exact weight in log V_r is s_b(p)log p, giving

    T ≪ (T/log T) ⋅ Σ_{p in distinct bank, d≤sqrt(T)} s_b(p) log p / φ(d).       (8)

We now bound the variable-depth weight via a stronger version of the rank-two product argument. Write s=s_b(p). Since s_a>s, both a and b modulo p^s satisfy X^{p−1}=1. The subgroup of such roots reduces bijectively to F_p^×, by odd-prime lifting or by uniqueness of the prime-to-p-order root lift. Its subgroup generated by a,b therefore has order at most 2d, because b≡±a^{-r} mod p. Choose (L+1)^2>2d with L=floor(sqrt(2d)). Among a^i b^j modulo p^s, 0≤i,j≤L, two distinct pairs collide. Their corresponding positive integers differ by multiplicative independence. Their nonzero difference has absolute value ≤(ab)^L, hence

    s log p ≪_{a,b} sqrt(d).                            (9)

In particular d≫(log p)^2, and the usual totient bound φ(d)≫d/log log(3d) gives

    s log p/φ(d) ≪ log log(3d)/sqrt(d) ≪ log_3 p/log p

for sufficiently large p (use the eventual decrease of the intermediate function in d), with bounded weight for smaller p. Sort the Z distinct primes increasingly; the j-th is at least j and log_3 p/log p ultimately decreases. Splitting the first sqrt(Z) terms from the rest bounds their total weight by O(Z log_3 Z/log Z). Thus (8) forces Z_T log_3 Z_T/log Z_T≫log T. Substituting a sufficiently small constant multiple of log T⋅log_2 T/log_4 T gives asymptotic to that constant times log T, and the left-hand function is ultimately increasing. It follows that Z_T≫log T⋅log_2 T/log_4 T. Choose T a sufficiently small fixed multiple of log X so b a^T+1≤X, proving (7).

For any fixed compatible reciprocal progression from §3, make the same refinement at the beginning and discard the finitely many primes p|N; the identical quantitative lower bound holds for the individual unbounded contacts on that progression. We assert no positive relative prime density or stronger power-height count here.

## 5. Exact lifted transfer and the remaining prime-rank obstruction

There is a separate direct reciprocity valid without the absence hypothesis. If p∤ab, v_p(b^m+εa)=h≥1, and

    gcd(m,ord_{p^{h+1}}(b))=1,

choose an odd inverse s of m modulo this order, additionally p∤s. When p divides the order this last condition is automatic; when p does not, adjust s by the least common multiple of 2 and the order, which for odd p is prime to p. At p=2 odd parity alone suffices. Write a=−ε b^m+k p^h with p∤k. Expansion gives

    a^s+εb ≡ s(−ε b^m)^{s−1} k p^h (mod p^{h+1}),

because b^{ms}≡b mod p^{h+1} and s is odd. Thus v_p(a^s+εb)=h exactly, and it recurs along the exponent period. The same argument transfers unbounded contacts when suitable inverse residues exist separately at all depths.

In particular, if the original family is eventually k-free, then on a sufficiently large prime reciprocal exponent r, any odd p∤ab with v_p(b^r+εa)≥k must have r|d_b(p). Indeed p=r can occur only if r divides the fixed integer b+εa (the diagonal a=b, ε=−1 is already excluded under original eventual k-freeness by multiplicative dependence in §4); otherwise r is coprime to p. If also r∤d_b, then r is coprime to the lifted order and the exact-depth transfer contradicts the eventual k-free hypothesis. Hence such remaining p are 1 mod r. The reciprocal contact gives a≡(−ε b)^r mod p^k and r|I_p(a), where I_p(a)=(p−1)/d_a(p) (the tame order of a divides 2d_b/r). Thus the remaining square/power witnesses are genuine prime-rank obstructions. No argument here excludes them.

## 6. Joint inverse exponent progressions with no odd unbounded prime

The necessary support result for reciprocal progressions also has a version without uniform k. Let u mod M and v mod N be reduced, with uv≡1 mod gcd(M,N), and suppose neither a^n+εb on n≡u mod M nor b^m+εa on m≡v mod N has an odd prime p∤its base which recurs at all depths on that progression. Put L=lcm(M,N).

Then necessarily every odd prime factor of ab+ε divides L. More precisely, for every sufficiently large prime r_0 satisfying r_0≡−u mod M and r_0≡−v^{-1} mod N, the entire part of F_{r_0} supported on primes dividing 2L equals ab+ε.

For proof take any odd p|F_r with p∤L at a prime r in the compatible reduced class. Its inverse tame contact −r lies in the original class. If s_b≥s_a, arbitrary lifts of a contact on that class exist: vary by lcm(d_a,M), which is prime to p, and the p-primary order computation of §1 applies. Hence s_b<s_a. If r∤d_a, choose odd inverse m of −r modulo lcm(d_a,N); it belongs to v mod N for all sufficiently large r. The reciprocal tame contact then similarly lifts to arbitrarily high depths in that class (p∤N), contradiction. Thus all odd factors outside L are 1 mod r.

Fix one sufficiently large prime r_0 in this compatible class larger than every prime dividing 2L. For each p|2L with p∤a, put t_p=v_p(F_{r_0}) (finite since F_{r_0}>0) and adjoin the period ord_{p^{t_p+1}}(a) to L. For p|a the valuation is always zero because F_r coprime a, so no period is needed. The enlarged congruence class r≡r_0 mod the lcm of these periods and L is still reduced: each period divides p^{t_p}(p−1), and the prime r_0 is larger than p. It stabilizes all these finitely many valuations at t_p, including zeros. Along arbitrarily large prime r in the refined class the 2L-supported product is thus a fixed positive integer A_0. All other factors are 1 mod r, so A_0≡ab+ε mod r for infinitely many unbounded primes. Equality follows, proving the necessary support and the more precise assertion. This does not assume any global bound on the finitely many local valuations. If an eventual k-free hypothesis is imposed on the original progression, the inverse rows on r≡−u mod M are also k-free, and this equality further implies ab+ε is k-free. The prior squarefree version is k=2. 

## Scope

For a=2 and any fixed b≥2, either 2^n±b has an odd prime recurring to arbitrarily high powers, or the **reciprocal base-b family** b^m±2 has infinitely many distinct primes with arbitrarily high exact recurrence. There is no hypothesis that the original translating integer or the bases are coprime. This is a dichotomy between two genuinely different bases, rather than a proof that the first alternative always holds. It does not settle whether either fixed family has infinitely many entirely squarefree values, and neither of the two fixed-shift property P cases of Erdős #1102 is claimed solved.

## 7. The finite-unbounded-prime strengthening

The hypothesis of Theorem 1 can be weakened further. This section gives the following unconditional assertion, including the quantitative conclusion of §4.

**Theorem 2.** Suppose the set U of odd unbounded contact primes for a^n+εb is finite, not necessarily empty. Then there are infinitely many distinct odd primes p outside U that are unbounded contact primes for b^m+εa, all with p∤ab and s_a(p)>s_b(p). Each recurs at every exact depth h≥s_b(p). Their count up to X is ≫_{a,b} log_2 X⋅log_3 X/log_5 X, with the implicit constants now allowed to depend on the finite set U and the fixed avoidance class below. The corresponding nested simultaneous exact-depth-one-or-higher banks on prime reciprocal exponents persist. Consequently, for every a,b≥2 and either sign, **at least one of the two reciprocal fixed families has infinitely many distinct odd unbounded contact primes**. This is stronger than saying that at least one has an unbounded contact prime.

For every odd p|F_r outside U, the depth comparison (1)–(2) of §1 remains valid: if s_b≥s_a at the tame inverse contact, p would belong to U. Let S now denote the odd primes p outside U with s_a>s_b and a reciprocal tame contact. They all have the arbitrary exact-depth recurrence of §1. We first suppose S finite and derive a contradiction.

### Stabilizing the entire finite exceptional support

Let D be any positive modulus and z a reduced residue class modulo D. Choose a sufficiently large PRIME r_0 in this class, larger than every prime in U∪{2}. For each p∈U∪{2} not dividing a, write t_p=v_p(F_{r_0}) (possibly zero), and adjoin the modulus ord_{p^{t_p+1}}(a) to D. If p|a, all F_r are already units there. The lcm of these moduli and D defines a refinement r≡r_0 which is still reduced: each order divides p^{t_p}(p−1), and the prime r_0 is larger than p. The valuations of F_r at U∪{2} are now fixed exactly as those of F_{r_0}. Hence the contribution C of these finitely many primes is bounded on this refinement.

For every odd prime r in the refined class, every odd p|F_r outside U with r∤d_a(p) belongs to S (use the odd inverse of −r as in §2). Such a prime has its fixed exact valuation s_b(p). Hence the product

    A_r = C ⋅ ∏_{p∈S, p|F_r}p^{s_b(p)}

is bounded in this refinement, since S is being assumed finite. The remaining prime factors are all 1 mod r, so A_r≡F_r≡A=ab+ε mod r. Dirichlet gives infinitely many unbounded prime r in the refinement, forcing A_r=A for all sufficiently large such r. This holds for every initial reduced class D,z and every sufficiently large prime r_0 in it; in particular the valuation at each p∈U∪{2} in F_{r_0} must equal its valuation in A, since that valuation was stabilized exactly.

### Divisibility contradiction

For any odd p|A, put d=d_a(p). For every reduced z mod d, use the preceding stabilization with D=d and this z. Equality A_r=A implies p|F_r for all sufficiently large primes r in the refinement; also p|F_1. Thus r≡1 mod d, and hence z=1. This proves d≤2 for every odd p|A, including those in U.

If an odd p|A is outside U, the depth inequality (1)–(2) at F_1 gives p^{v_p(A)+1}|a²−1. If instead p∈U, write t=v_p(A). Choose a sufficiently large odd prime r_0≡−1 mod p, larger than every prime in U∪{2}, and stabilize as above with this r_0. Equality forces v_p(F_{r_0})=t. Since d≤2, p|a²−1. From F_{r_0}−F_1=ab(a^{r_0−1}−1), using p∤ab, odd r_0 and r_0 not 1 mod p, LTE gives

    v_p(F_{r_0}−F_1)=v_p(a²−1).

Both terms on the left have valuation t, so p^t|a²−1. Notice that this step does not assume p is Wieferich to a, and it applies also at d=1.

If A is even, ab is odd. Put t=v_2(A) and choose a sufficiently large prime r_0≡3 mod 4. Stabilization gives v_2(F_{r_0})=t. The difference F_{r_0}−F_1 has valuation v_2(a²−1), because (r_0−1)/2 is odd. Since both F values have exact depth t, their difference has valuation at least t+1. Thus 2^{t+1}|a²−1. Combining these facts gives

    A | a²−1.

Exactly as in §2, for the plus sign this would require ab+1|a+b, impossible. For the minus sign it would require ab−1|a−b, forcing a=b. In that diagonal minus case, however, the original family equals a(a^{n−1}−1); every odd p∤a is an unbounded contact prime by taking n≡1 mod ord_{p^h}(a) for every depth h. This contradicts finiteness of U. We have reached a contradiction in every case, proving S infinite. This is the asserted strengthening of Theorem 1. If both reciprocal families had only finitely many unbounded contact primes, applying it to the first would contradict finiteness for the second; hence at least one must have infinitely many.

### Uniform avoidance and quantitative bound with finite U

We next choose a fixed reduced prime class on which the supported product cannot equal A, allowing us to repeat the quantitative and nested-bank proofs. The following alternatives exhaust the possibilities when U is finite.

* If there is an odd p_0|A with d_a(p_0)>2, choose a large prime r_0 in a reduced class not 1 mod this order (e.g. −1 mod d_a). Include that order in the modulus and stabilize U∪{2} at r_0 as above. Then p_0 never divides F_r in this class, so its supported product cannot equal A.
* Otherwise all odd p|A have d_a≤2. Those outside U satisfy p^{v_p(A)+1}|a²−1. If some p∈U dividing A has v_p(a²−1)<t=v_p(A), choose large prime r_0≡−1 mod p. Its F_{r_0}−F_1 has valuation v_p(a²−1)<t by the same LTE calculation, so v_p(F_{r_0}) differs from t. Stabilize U∪{2}; then the supported product cannot equal A because its p-valuation differs.
* If neither of these alternatives holds, the odd part of A divides a²−1. If A is even and v_2(a²−1)<t=v_2(A), choose large prime r_0≡3 mod 4; its difference F_{r_0}−F_1 has valuation strictly less than t, so v_2(F_{r_0}) differs from t. Stabilizing U∪{2} again creates the required avoidance class.

If none applies, A|a²−1, which has already been shown impossible (minus diagonal incompatible with finite U). Thus we have a fixed reduced class r≡r_0 mod D_0 with U and 2 valuations stabilized, and an avoidance prime/valuation ensuring that the supported product cannot equal A.

For prime r in this class define the variable contact product

    V_r= ∏_{p odd, p∉U, p|F_r, r∤d_a(p)}p^{s_b(p)}.

Its primes all lie in S. If C is the fixed contribution of U∪{2}, then C V_r≡A mod r but C V_r≠A for all prime r in the class. Hence C V_r≥A+r for r>A, and log V_r≥log r−O(1). This argument also holds in every reduced refinement of the class.

Finally a,b are multiplicatively independent under finite U, just as under empty U: if a=g^u,b=g^v, any odd p|F_r outside U must have s_a>s_b, and LTE forces p|u. Thus all inverse factors outside U are in a finite set with fixed depths. Stabilize the U∪{2} valuations at one sufficiently large prime r_0; along all primes in the resulting reduced class F_r would then be bounded, contradiction. The depth-sensitive rank-two estimate (9) is therefore valid for every p in the variable contact product. The proof of §4 with these V_r is unchanged: discard high order rows at d>sqrt(T) when Z_T is small, apply Brun–Titchmarsh to remaining reduced prime contact classes, weigh by s_b logp, and apply (9) modulo p^{s_b}. This yields (7) for S outside U, with the fixed-U constants described in Theorem 2.

Likewise the induction of §3 is unchanged: every reduced refinement of this avoidance class contains infinitely many new distinct p in V_r since otherwise the product is bounded. Enlarge the class by each selected d_a, retain reduction, and at each finite stage invert −r at all d_a and p coordinates. This gives simultaneous exact-depth s_b(p) factors at infinitely many prime reciprocal exponents, as in §3. As before, any prescribed reduced reciprocal class v mod N compatible with r≡−v^{-1} mod N and this fixed avoidance class can be retained; no assertion is made for conflicting classes or arbitrary simultaneous larger-depth lifts.

The finite-U argument does not claim a positive prime density of either contact set, or that the first family always has an unbounded prime. It does not decide the existence of infinitely many wholly squarefree terms for either fixed family.

## 8. An unconditional quantitative joint lower bound

The preceding iterated-log estimate can also be made unconditional if we count the union of the two unbounded-contact prime sets rather than imposing finiteness of one of them.

**Theorem 3.** For every a,b≥2 and sign ε, let J(X) be the number of distinct odd primes p≤X which are unbounded contact primes of at least one of a^n+εb and b^m+εa (as before excluding primes dividing the relevant base). Then, if a,b are multiplicatively independent,

    J(X) ≫_{a,b} log_2 X ⋅ log_3 X / log_5 X.              (10)

If a,b are multiplicatively dependent, then the stronger bound J(X)≫_{a,b}log X/loglog X holds. This has no conditional power-free, finiteness, or density hypothesis.

### Independent bases: universal avoidance class

Retain F_r=b a^r+ε and A=ab+ε≥3. Write U for the odd unbounded contact primes of the original family, now an arbitrary set, and W for those of the reciprocal family. For every odd p|F_r outside U the local proof of §1 still gives s_b<s_a and v_p(F_r)=s_b. At prime r with r∤d_a(p), the odd inverse of −r gives the reciprocal tame contact, so such a p is in W. Hence for any prime r, every odd factor of F_r outside U∪W is 1 mod r. Put

    V_r=∏_{p odd, p|F_r, p∈U∪W}p^{v_p(F_r)},
    A_r=2^{v_2(F_r)}V_r.

For prime r we always have A_r≡F_r≡A mod r, with no bound yet needed on A_r.

We choose a fixed reduced class of prime r for which A_r≠A regardless of U,W, and also stabilize the even valuation. If some odd prime p_0|A has d_a(p_0)>2, choose an odd positive representative r_0 of −1 modulo that order; it is reduced and p_0∤F_r for the entire class r≡r_0. This forces A_r≠A. Otherwise all odd p|A have d_a≤2. If some such p has t=v_p(A)>v_p(a²−1), choose prime r≡−1 mod p, necessarily odd when large. Then, by LTE,

    v_p(F_r−F_1)=v_p(ab(a^{r−1}−1))=v_p(a²−1)<t,

so v_p(F_r)≠t and A_r cannot equal A whether or not p lies in the joint support. In the even case, if t=v_2(A)>v_2(a²−1), do the same with r≡3 mod 4. If none of these alternatives applies, every prime of A has valuation in A at most its valuation in a²−1, and A|a²−1. Together with ab≡−ε mod A this implies b≡−εa mod A. For ε=+ it is impossible because A=ab+1>a+b; for ε=− it forces a=b because A=ab−1>|a−b|, excluded by independence. Thus an avoidance class exists. Choose any positive odd representative of it and refine with a fixed power of 2 as in §2 to stabilize the even valuation C=2^{v_2(F_r)}. The class remains reduced and still has A_r≠A.

For sufficiently large prime r in this fixed class, positivity and the congruence now imply

    C V_r=A_r≥A+r,   log V_r≥log r−O_{a,b}(1).            (11)

Let T be large, X≥b a^T+1 (for the final bound take T a sufficiently small fixed multiple of log X), and take primes r∈[T/2,T] in this class. Let Z be the number of distinct odd primes in the V_r under consideration, so Z≤J(X). Each prime that occurs is coprime to ab, and for it there is one tame inverse contact class modulo d=d_a(p).

### Pruning high lifted moduli

If Z≥sqrt(T)/(log T)^2, the claimed eventual lower bound is immediate. Otherwise we will discard o(T/log T) rows, prime by prime.

First discard every row touched by a bank prime p with d>sqrt(T); its unique tame class hits at most sqrt(T)+1 integer r up to T. Also discard any prime r=p and any row where the fixed tame class mod d is nonreduced. A nonreduced residue class can contain at most one prime r (every such r must equal a prime divisor of the fixed gcd with the modulus), so these latter deletions cost at most two rows per bank prime. In fact r=p is already impossible for large r>A, since F_r≡A modr.

Consider p∈U among the remaining bank primes. Since p has a tame contact and is unbounded in the original family, necessarily s_b(p)≥s_a(p). Indeed if s_b<s_a, comparison of (p−1)-th powers at every original tame contact gives exactly s_b, as in §1. Put s=s_a(p). The inverse target −ε/b belongs to <a> at every depth because −εb does and is its inverse. Every tame inverse hit has valuation at least s: both b and a are prime-to-p-order roots modulo p^s and the tame equality lifts uniquely through that modulus. For each j≥1 the condition p^{s+j}|F_r is one residue class modulo d p^j. This follows from the ordinary lifting formula with native depth s. When d≤sqrt(T), let j_0≥1 be the first integer with d p^{j_0}>sqrt(T). Discard every r in this one class modulo d p^{j_0}; all greater-depth hits are included in it. This costs at most sqrt(T)+1 rows per such prime. If p∉U, the valuation of every tame inverse hit is instead exactly s_b(p), already by §1, and no extra-depth deletion is needed.

The total deletions are O(Z(sqrt(T)+1))=O(T/(log T)^2)=o(T/log T). The prime number theorem in the fixed reduced class leaves ≫_{a,b}T/log T primes r, and (11) gives total log V_r mass ≫_{a,b} T on these remaining rows.

### Upper bound for the mass of one distinct prime

For any retained bank prime d≤sqrt(T), write s=min(s_a,s_b). If p∉U, the weight of a tame hit is exactly s log p. If p∈U, its valuation is at least s=s_a and its remaining extra layers j≥1 can only occur at j<j_0, with modulus d p^j≤sqrt(T). The base reduced class modulo d contains at most O(T/(φ(d)log T)) primes r≤T by Brun–Titchmarsh (PNT if d=1). For each retained extra layer the class modulo d p^j is also reduced if it has a retained prime hit: any nonreduced prime hit there would be either in a nonreduced base class or r=p, both already discarded. Thus its number of retained hits is O(T/(φ(d)φ(p^j)log T)), because p∤d. The sum of 1/φ(p^j) for j≥1 is p/(p−1)^2≪1, and each extra valuation layer costs only log p. Consequently the total retained logmass from p, in both cases, is

    ≪ T/(φ(d)log T) ⋅ s log p.                         (12)

As in §4, both a and b are prime-to-p-order roots modulo p^s since s is the minimum of their native depths. Their joint subgroup modulo p^s reduces injectively to the tame subgroup of order at most 2d, because b∈±<a> at this inverse contact. The rank-two collision argument using multiplicative independence gives s log p≪_{a,b}sqrt(d). Therefore s log p/φ(d)≪log_3 p/log p for sufficiently large p, with bounded contribution from small primes.

Sum (12) over the Z distinct primes. The same sorted-prime estimate as §4 gives

    T ≪ (T/log T) Z log_3 Z/log Z.

Thus Z≫log T⋅log_2 T/log_4 T. Since Z≤J(X), take T comparable to log X with b a^T+1≤X to obtain (10). The discarded high-layer rows were controlled by their first crossing modulus, not by any speculative bound on their valuations. The proof uses no distribution hypothesis on either unbounded set and does not assume one of them finite.

### Dependent bases: a direct primitive-factor construction

Write a=g^u, b=g^v with integer g≥2 and positive integers u,v. For the minus sign take arbitrarily large odd primes r>max(g+1,uv). The integer (g^r−1)/(g−1)>1 is odd and has an odd prime divisor p. No prime factor dividing g−1 can occur, since the quotient is r mod such a prime, and r>g−1. Also p=r is impossible by Fermat's little theorem and the denominator being nonzero mod r. Hence d_g(p)=r; in particular p≡1 mod r and p>r. For every h the lifted order of g is r p^j for some j≥0, and both r and p are prime to uv. Thus the congruences u n≡v and v m≡u modulo this lifted order are solvable at every depth. Both fixed families (a^n-b) and (b^m-a) have unbounded contacts at these odd primes. Distinct r yield distinct p, and p≤g^r. Taking primes r up to a sufficiently small fixed multiple of log X gives ≫log X/loglog X such primes.

For the plus sign put t=min(v_2(u),v_2(v)) and H=g^{2^t}. For each sufficiently large odd prime r>max(H+1,uv), take a prime divisor p of the odd integer (H^r+1)/(H+1)>1. It cannot divide H+1, since this quotient reduces to r upon substituting H≡−1 (the alternating r-term geometric sum). It cannot equal r, because Fermat's little theorem gives quotient 1 mod r when the denominator is invertible. It is odd and prime to H. The order of H mod p divides 2r but does not divide r and is not 2, so equals 2r. Since H=g^{2^t}, this forces d_g(p)=2^{t+1}r. In particular p>r and p∤uv. For every depth h the order D_h of g mod p^h is 2^{t+1}r p^j with j≥0. Its half-power g^{D_h/2} is −1 by cyclicity and the unique element of order 2.

If v_2(u)≥v_2(v)=t, the congruence

    u n≡v+D_h/2 (mod D_h)

is solvable: the right-hand side is divisible by 2^{t+1}, whereas gcd(u,D_h)=2^{min(v_2(u),t+1)} because r,p∤u. This gives g^{u n}≡−g^v mod p^h at every h. If v_2(v)≥v_2(u)=t, the same calculation with u,v exchanged gives reciprocal unbounded contacts. In a tie both work. Thus at least one family has such contacts for all these distinct p, and which direction we may use is fixed by u,v, not by h or p. Since p≤H^r and the tame orders 2^{t+1}r are distinct, the same count with r up to a fixed multiple of log X proves the stronger dependent-case lower bound.

Theorem 3 supplies a quantitative **joint** count; it does not choose which independent-base family supplies most of the primes (Theorem 2 gives the stronger directed conclusion when one unbounded set is finite). Unbounded prime-power recurrence is complementary to, not a resolution of, fixed-shift squarefree infinitude.

## 9. Attribution and comparison with equal multiplicative-order results

A classical theorem of Schinzel and Wójcik already gives infinitely many equal-tame-order primes for any two fixed nontrivial rationals. See A. Schinzel and J. Wójcik, [*On a problem in elementary number theory*](https://doi.org/10.1017/S0305004100070912), Math. Proc. Cambridge Philos. Soc. 112 (1992), 225–232, and the discussion in P. Pollack, *Two variants of a theorem of Schinzel and Wójcik on multiplicative orders*, §1, [paper](https://www.pollack-math.net/SchinzelWojcik.pdf). Pollack also explains the prime-exponent product mechanism in related settings. The qualitative unconditional assertion of infinitely many distinct **joint** unbounded-contact primes in Theorem 2 is already a consequence of the rational Schinzel–Wójcik theorem together with the local order-lifting comparison, as follows.

Apply that theorem to the rational numbers \(a\) and \(\beta=-\varepsilon b\), both outside \(\{0,\pm1\}\), omitting \(p=2\) and the fixed support of \(ab\). At each such equal-order odd prime put \(d=\operatorname{ord}_p(a)=\operatorname{ord}_p(\beta)\). In the cyclic subgroup of order \(d\) there is a reduced exponent \(t\bmod d\) with \(a^t=\beta\). Let \(m\) be an odd inverse of \(t\bmod d\); if \(d\) is even every inverse is odd, while for odd \(d\) parity can be adjusted. Then
\[
       a^t\equiv-\varepsilon b,\qquad
       b^m=(-\varepsilon\beta)^m\equiv-\varepsilon a\pmod p.
\]
This supplies both required tame contacts, regardless of the potential factor of two difference between the actual orders of \(b\) and \(-b\). If \(s_b(p)\ge s_a(p)\), the first tame contact lifts to every depth; if \(s_a(p)\ge s_b(p)\), the second does, by §1. At equality both lift. Consequently every equal-order prime given by Schinzel–Wójcik is in the joint unbounded-contact set, proving its qualitative infinitude by this earlier theorem.

In particular this note does not claim priority for the underlying qualitative infinitude of equal-order primes or the prime-exponent argument used to establish it. The additional quantitative estimate in Theorem 3, the strict native-depth directional conclusion under the finite-\(U\) hypothesis, and the explicit common reduced progression / exact-depth refinements are the statements tracked here; the Schinzel–Wójcik deduction above by itself gives neither their numerical lower bounds nor the particular simultaneously realized reduced prime-exponent classes. It likewise supplies no fixed-shift squarefree-infinitude assertion.

## 10. An entropy constraint and a stronger quantitative reciprocal-prime bound

There is an additional information constraint in the actual prime-row products \(V_r\): a given value of the product can occur on relatively few prime rows. Using the elementary entropy bound for its divisibility indicators, rather than estimating its mean logarithmic size, yields a stronger quantitative theorem.

Write \(\log_j\) for iterated natural logarithms, for sufficiently large arguments. If \(a,b\) are multiplicatively independent positive integers, the unconditional joint count \(J(X)\) of Theorem 3 satisfies

    J(X) >>_(a,b) (log_2 X)^3 / [log_3 X (log_4 X)^3].      (13)

The same stronger estimate holds for the directed reciprocal bank outside the finite original set \(U\) in Theorem 2 (with constants depending on the fixed avoidance class, as there). It applies in every fixed reduced refinement used in the constructions of §§3 and 7. In particular it applies to the directed ordinary-to-\(b\), Wieferich-to-\(a\) reciprocal contact bank under the eventual-squarefree hypothesis. The result concerns **distinct primes**, not merely a count with multiplicity. The dependent-base case of Theorem 3 already has its stronger elementary bound.

### 10.1. Rank-two prime inventory by the actual tame order

We first record the familiar elementary small-subgroup counting mechanism in the precise form needed here. For any \(Y\ge2\), let \(N_{a,b}(Y)\) count odd primes \(p\nmid ab\) such that
\[
 d=\operatorname{ord}_p(a)\le Y,\qquad b\bmod p\in\pm\langle a\bmod p\rangle.
\]
Then
\[
        N_{a,b}(Y)\ll_{a,b}Y^{3/2}/\log(2Y).             \tag{14}
\]

Indeed consider a dyadic range \(D/2<d\le D\). The subgroup generated by \(a,b\) has order at most \(2d\le2D\). By pigeonholing the powers \(a^i b^j\), \(0\le i,j\le\lfloor\sqrt{2D}\rfloor\), we find a nonzero integer pair \((i',j')\) in the difference box with \(|i'|,|j'|\le\sqrt{2D}\) and \(a^{i'}b^{j'}\equiv1\bmod p\). Multiplicative independence means that every one of these nonzero pairs yields a nonzero integer numerator of \(a^{i'}b^{j'}-1\) in lowest terms. Form the product of all such numerators. There are \(O(D)\) factors, each of logarithmic absolute size at most \(O_{a,b}(\sqrt D)\). Their total logarithmic absolute size is \(O_{a,b}(D^{3/2})\). Every prime in this dyadic range divides the product and is at least \(d+1>D/2\). Thus the count is \(O_{a,b}(D^{3/2}/\log(2D))\) for \(D\ge4\); bounded smaller \(D\) causes only a fixed finite bank, since \(p\mid a^d-1\). Summing dyadically gives (14). No depth restriction and no restriction on \(p\) other than the stated contact condition is needed.

Consequently, for any list of \(Z\) such distinct primes, arranged by nondecreasing actual tame order \(d_i\), we have
\[
 d_i\gg_{a,b} (i\log(2i))^{2/3}
\]
for all sufficiently large \(i\). To check this inversion, the first inequality \(i\ll d_i^{3/2}/\log(2d_i)\) gives \(d_i\gg i^{2/3}\), then \(\log(2d_i)\gg\log(2i)\), and substitution gives the stated bound. Using \(\varphi(d)\gg d/\log\log(3d)\), and the eventual decrease of \(\log(2d)\log\log(3d)/d\), we obtain
\[
 \sum_{i=1}^{Z}\frac{\log(2d_i)}{\varphi(d_i)}
 \ll_{a,b} 1+Z^{1/3}(\log(2Z))^{1/3}\log\log(3Z).      \tag{15}
\]
Indeed each sufficiently late term is at most a constant times
\(i^{-2/3}(\log(2i))^{1/3}\log\log(3i)\), and the sum of \(i^{-2/3}\) up to \(Z\) is \(O(Z^{1/3})\). Finitely many small \(d\) have uniformly bounded total cardinality by (14). 

### 10.2. Actual product entropy is large

Use the unconditional setup of §8, including its fixed reduced avoidance class, constant \(C=2^{v_2(F_r)}\), \(A=ab+\varepsilon\), prime bank \(U\cup W\), and exact product \(V_r\). In particular
\[
      C V_r\equiv A\bmod r,\qquad C V_r\ne A.         \tag{16}
\]
Take primes \(r\in[T/2,T]\) in that class. Let \(Z\) be the number of distinct odd primes in the products \(V_r\) over these rows; each is at most \(b a^T+1\). If \(Z\ge\sqrt T/(\log T)^2\), the desired lower bound is immediate. Otherwise perform exactly the deletions of §8 (high tame order, nonreduced tame class, prime-exponent collision \(r=p\), and first crossing of lifted modulus above \(\sqrt T\)). Their total cost is \(O(Z(\sqrt T+1))=o(T/\log T)\). Hence the retained prime row set \(\mathcal R_T\) has size \(Q\gg_{a,b}T/\log T\) by the prime number theorem in the fixed class. In any fixed reduced refinement the same conclusion holds with its own fixed constant.

For every retained prime \(p\) put \(d=d_a(p)\le\sqrt T\) and \(s=\min(s_a,s_b)\). By the rank-two collision modulo \(p^s\) in §8, \(s\log p\ll_{a,b}\sqrt d\). If \(p\notin U\), its valuation in \(F_r\) is exactly \(s\) whenever it hits. If \(p\in U\), each retained hit of exact depth \(s+j\) with \(j>0\) satisfies \(d p^j\le\sqrt T\), by the deletion of the first crossing class. Thus in the latter case the additional logarithmic weight \(j\log p\le(\log T)/2\). In both cases the logarithmic weight of one prime in any retained product is \(O_{a,b}(T^{1/4})\). We have the pointwise upper bound
\[
          \log V_r\ll_{a,b} Z T^{1/4}\qquad(r\in\mathcal R_T).       \tag{17}
\]

Choose \(r\) uniformly at random from this finite retained set and write \(V=V_r\) for the resulting positive integer-valued random variable. Each fixed value \(v\) of \(V\) can occur only for prime divisors \(r\in[T/2,T]\) of the nonzero integer \(Cv-A\), by (16). The number of these distinct primes is at most \(\log|Cv-A|/\log(T/2)\), which by (17) is \(O_{a,b}((1+Z T^{1/4})/\log T)\). Dividing by \(Q\) yields
\[
    \max_v \mathbb P(V=v)\ll_{a,b} (1+Z T^{1/4})/T
                            \ll_{a,b} T^{-1/4}.
\]
Here \(Z<\sqrt T/(\log T)^2\), and the addition of 1 also covers bounded products. The Shannon entropy in natural logarithms therefore satisfies
\[
          H(V):=-\sum_v\mathbb P(V=v)\log\mathbb P(V=v)
               \ge -\log\max_v\mathbb P(V=v)\gg\log T.        \tag{18}
\]
This directly uses the **same actual integer product** at every occurrence; just assigning a compatible set of prime residues without the integer congruence (16) would not give this restriction.

### 10.3. Entropy upper bound from individual layers

On the other hand, factorization determines \(V\) from the finite collection of binary variables indicating the tame hits for the retained bank primes, and for \(p\in U\) the additional bits indicating each retained hitting depth \(s+j\), \(j\ge1\), i.e. valuation at least \(s+j\). No bits of higher \(j\) are needed after the exact first-crossing deletion. At a tame hit the base valuation \(s\) is fixed. Entropy is subadditive for any finite collection of jointly distributed variables, and taking a deterministic function does not increase entropy. These standard finite entropy inequalities follow from the chain rule and the fact that conditioning reduces entropy. Thus \(H(V)\) is bounded by the sum of the entropies of these binary variables; independence is neither needed nor assumed.

The probability of one tame bit is \(O_{a,b}(1/\varphi(d))\), by Brun–Titchmarsh in its one reduced residue class modulo \(d\le\sqrt T\), divided by \(Q\gg T/\log T\) (for \(d=1\), use the prime number theorem upper bound). For an additional retained \(j\)-bit the probability is \(O_{a,b}(1/[\varphi(d)\varphi(p^j)])\) by the reduced class of modulus \(d p^j\le\sqrt T\), since \(p\nmid d\).

For any binary variable with success probability \(w\le\min(1,C_1/M)\) for a fixed constant \(C_1\), its entropy \(h(w)\) satisfies \(h(w)\ll_{C_1}\log(2M)/M\) for \(M\ge1\). This follows from \(h(w)\le w\log(e/w)\) and monotonicity of \(w\log(e/w)\) on \((0,1]\); for bounded \(M\), use \(h(w)\le\log 2\). In particular the tame bit contributes \(O(\log(2d)/\varphi(d))\). For all additional bits at that prime, use the upper bound
\[
 \sum_{j\ge1}\frac{\log(2d p^j)}{\varphi(d)\varphi(p^j)}
  \ll \frac{1}{\varphi(d)}
     \left(\frac{\log(2d)}{p-1}+
           \frac{p\log p}{(p-1)^2}\right)
  \ll \frac{\log(2d)}{\varphi(d)}.
\]
Here \(\varphi(p^j)=p^{j-1}(p-1)\), with convergent geometric sums, and \(\log p/p\) is bounded. The infinite sum only upper bounds the finite list of retained bits. The constants for the probability bound, and hence the binary-entropy estimate, are uniform over the retained bank and the depth layers.

Therefore the contribution of each distinct prime is at most \(O_{a,b}(\log(2d)/\varphi(d))\). Summing and using (14)–(15) for this actual contact bank (all its primes have \(b\in\pm\langle a\rangle\) by their inverse-row tame contact) gives
\[
 H(V)\ll_{a,b} 1+ Z^{1/3}(\log(2Z))^{1/3}\log\log(3Z).        \tag{19}
\]
Together (18)–(19) imply
\[
 Z\log(2Z)(\log\log(3Z))^3\gg(\log T)^3.
\]
The left-hand function is eventually increasing; substituting a small constant times \((\log T)^3/[(\log_2 T)(\log_3 T)^3]\) gives a quantity of order at most that constant times \((\log T)^3\). We conclude
\[
                   Z\gg\frac{(\log T)^3}{\log_2 T\,(\log_3 T)^3}.
\]
Each bank prime is at most \(b a^T+1\); choosing \(T\) comparable to \(\log X\) and sufficiently small in terms of \(a,b\) ensures \(b a^T+1\le X\). This proves (13).

### 10.4. Directed finite-\(U\) version

Under the finite-\(U\) hypothesis of Theorem 2 use the constant \(C\) that includes its stabilized exceptional finite support and the 2-adic part, and the actual directed product of §7 over primes outside \(U\). The same exact congruence and avoidance (16) apply. These primes all have \(s_a>s_b\), and every retained tame hit has the fixed valuation \(s=s_b\). Thus the high tame-order deletion from §4 suffices (there are no extra high-layer columns) and the same pointwise bound (17) follows from \(s\log p\ll\sqrt d\). The product-occurrence lower entropy (18) and tame-bit upper entropy (19) are unchanged. In particular (13) holds for this directed bank, including if it is restricted as in §7 to any one fixed compatible reduced reciprocal progression. This implication also holds under eventual squarefreeness, where the fixed depths of the directed primes are all one on the corresponding inverse rows.

The argument is an entropy refinement of the exact integer-product constraints, not a distribution assumption about Wieferich primes or the phases of the unbounded contact primes. It proves a stronger quantitative lower bound for the joint union, and in the finite-\(U\) case for the specified reciprocal direction. It does not produce an odd unbounded contact in a prescribed single family unconditionally, assert simultaneous higher-depth compatibility of arbitrarily many selected distinct primes, or decide any fixed-shift squarefree-infinitude problem.

## 11. Quantitative propagation on fixed inverse progressions from one local contact

The exact integer-product entropy argument extends to prescribed reduced exponent progressions when there is one suitable local witness. In particular, a compatible generous prime in the sense of the equal-order literature gives such a witness of arbitrarily high depth and allows that depth to be retained simultaneously with newly forced reciprocal primes.

Fix positive integers \(M,N\), reduced residue classes \(u\bmod M\) and \(v\bmod N\), and assume \(uv\equiv1\bmod\gcd(M,N)\). Set \(L=\operatorname{lcm}(M,N)\) and define the compatible reduced row class

    r ≡ −u (mod M),      r ≡ −v^(-1) (mod N).           (21)

Let \(U_M\) be the set of odd primes \(p\nmid ab\) for which \(a^n+\varepsilon b\) has contacts at every depth on \(n\equiv u\bmod M\); and \(W_N\) the analogous set for \(b^m+\varepsilon a\) on \(m\equiv v\bmod N\). These are unbounded-contact sets of the individual progressions. We will only count primes outside \(2L\).

Retain \(F_r=b a^r+\varepsilon\) and \(A=F_1=ab+\varepsilon>0\). Assume there exist an odd prime \(p_0\nmid abL\) and a fixed reduced refinement of (21) such that, for every prime \(r\) in that refinement, \(p_0\mid F_r\) and its inverse valuation differs from that in \(A\):
\[
               v_{p_0}(F_r)\ne v_{p_0}(A).              \tag{22}
\]
The refinement and \(p_0\) are fixed, independent of the prime-row scale \(T\). This is a concrete local witness condition, not a hypothesis that the prime bank is already infinite.

For multiplicatively independent positive \(a,b\), write \(J_{M,N}(X)=\#\{p\le X:\ p\in U_M\cup W_N,\ p\nmid 2L\}\). Then under (22) we have
\[
   J_{M,N}(X)\gg
      \frac{(\log_2 X)^3}{\log_3 X(\log_4 X)^3}.        \tag{23}
\]
If \(U_M\) is finite, the same quantitative lower bound holds for \(p\in W_N\setminus U_M\), \(p\nmid2L\). The constants may depend on the two fixed progressions, the witness refinement and, in the directed case, the fixed finite set \(U_M\). Thus this extends the quantitative joint and directed implications to specified progressions under one local arithmetic certificate.

### 11.1. The exact inverse-product argument on the refinement

For any sufficiently large prime \(r\) in (21), take an odd \(p\mid F_r\), \(p\nmid 2L\). We have the original tame contact at \(n=-r\) in the prescribed original progression. The following claims are the local comparison of §1 with the progression condition retained.

* If \(s_b(p)\ge s_a(p)\), the contact at \(n=-r\) lifts to every depth in the original progression. Indeed the tame class modulo \(d_a(p)\) is compatible with \(u\bmod M\), and stepping by \(\operatorname{lcm}(d_a(p),M)\) preserves both. This step is prime to \(p\), as \(p\nmid M\) and \(d_a(p)\mid p-1\). The cyclic-group lifting formula (or LTE applied to the resulting step) therefore attains every higher principal phase just as in §1. Hence \(p\in U_M\).
* If \(p\notin U_M\), we must instead have \(s_b(p)<s_a(p)\), and every actual inverse contact in \(F_r\) has exact valuation \(s_b(p)\).
* In the latter case, if additionally \(r\nmid d_a(p)\), choose an odd inverse \(m\) of \(-r\bmod\operatorname{lcm}(d_a(p),N)\); this is possible since \(r\) is a sufficiently large prime in the reduced class (21). Then \(m\equiv v\bmod N\), and \(b^m\equiv-\varepsilon a\bmod p\). Since \(p\nmid N\) and \(s_a>s_b\), lifting as in the first claim for the base \(b\) yields every higher contact in the reciprocal progression. Thus \(p\in W_N\).

It follows that all odd factors outside \(2L\) and \(U_M\cup W_N\) have \(r\mid d_a(p)\), hence \(p\equiv1\bmod r\). In the directed case with finite \(U_M\), all factors outside \(2L\cup U_M\) that satisfy \(r\nmid d_a\) belong to \(W_N\setminus U_M\).

For the joint case choose one sufficiently large prime \(r_0\) in the witness refinement. Stabilize the valuations of \(F_r\) at the finite primes dividing \(2L\) by adjoining their periods at one depth beyond the valuations at \(r_0\). As previously, at primes dividing \(a\) valuations are already zero; every other adjoined period divides \(p^j(p-1)\) with fixed \(p<r_0\), so the refined class retaining \(r_0\) is reduced. Denote the fixed supported product by \(C\). For each prime \(r\) in this final class let \(V_r\) be the full part of \(F_r\) supported on \(U_M\cup W_N\) outside \(2L\). The omitted factors are all \(1\bmod r\), hence \(C V_r\equiv F_r\equiv A\bmod r\).

For sufficiently large \(r\), the witness \(p_0\mid F_r\) has \(r\nmid d_a(p_0)\), and the above claims ensure \(p_0\in U_M\cup W_N\). Consequently its exact valuation in \(C V_r\) is the one in (22), and \(C V_r\ne A\). We have the identical product identity and avoidance (16).

If \(U_M\) is finite, stabilize its primes along with the primes of \(2L\) in the fixed product \(C\). Replace \(V_r\) by the product of actual factors outside this finite support with \(r\nmid d_a(p)\), each raised to its fixed valuation \(s_b(p)\). Then its primes are in \(W_N\setminus U_M\) outside \(2L\). All remaining prime factors are \(1\bmod r\); the witness \(p_0\) is retained, either in \(C\) if it is in \(U_M\), or in \(V_r\) otherwise. Again (16) holds on this final reduced class and every further reduced refinement.

### 11.2. Entropy and common exact-depth-one-or-higher refinements

The prime-row pruning and actual valuation columns of §8 apply to this new product without modification. For a joint bank prime outside \(2L\), the contact being in \(U_M\) is equivalent at a hitting row to \(s_b\ge s_a\), by the first two claims. Thus it has native base depth \(s=s_a\) and higher hitting columns of moduli \(d_a p^j\); if it is not in \(U_M\), its exact depth is \(s=s_b\). The native rank-two bound \(s\log p\ll\sqrt{d_a}\) and the distinct-prime rank inventory (14) refer only to its actual inverse-row contact and are unchanged. The same pruning chooses a fixed reduced prime row progression of cardinality \(\gg T/\log T\), and the exact integer difference \(C V_r-A\ne0\) controls the number of occurrences of each value \(V_r\). All hypotheses of the entropy proof in §§10.1–10.3 are now fulfilled. This gives (23) for the joint restricted bank, with the same upper height bound \(p\le b a^T+1\). In the directed case only fixed-depth tame bits are needed, just as in §10.4. 

Moreover assume \(U_M\) finite. In every fixed reduced refinement of the final class, arbitrarily many new distinct primes occur in the directed products \(V_r\). One can use (23) or simply \(CV_r\ge A+r\) as in §7, since a finite bank of fixed depths would make \(V_r\) bounded. Thus the nested selection in §7 proceeds within the witness refinement: choose a new \(q\) occurring in \(V_r\) at a large prime \(r\), then fix the residue of that \(r\) modulo \(d_a(q)\), which preserves the reduced class because \(r\nmid d_a(q)\). This can be iterated any finite number of times. The final prime row may be chosen larger than all selected primes, and the odd inverse \(m\) of \(-r\) modulo their orders and prime coordinates, also including \(N\), gives a reduced class of prime reciprocal exponents \(m\equiv v\bmod N\) on which their valuations in \(b^m+\varepsilon a\) are exactly \(s_b(q)\). Indeed \(m\) remains a unit modulo each such \(q\), while \(s_b(q)<s_a(q)\); the exact valuation follows as in §3. All compatibility is imposed within one progressively refined row class.

### 11.3. A compatible generous prime supplies the witness and a retained high depth

Here is one natural source of the local witness (22), related to the generous-prime terminology of Pollack cited in §9. Suppose
\[
 p_0\ {\rm is\ odd},\quad p_0\nmid abL,\qquad
 \operatorname{ord}_{p_0}(a)=\operatorname{ord}_{p_0}(-\varepsilon b)=d_0,
 \quad s_a(p_0)=s_b(p_0)=s,
\]
and that the inverse tame class
\[
                 a^{r_*}\equiv-\varepsilon/b\bmod p_0
\]
is compatible with (21) modulo \(d_0\). This inverse tame class is reduced modulo \(d_0\), since its target has order \(d_0\). Combined with the reduced class (21), it is therefore a reduced class modulo \(\operatorname{lcm}(d_0,L)\). The two signed base elements \(a\) and \(-\varepsilon b\) generate the same closed local cyclic subgroup at every depth: this follows immediately from equality of their tame orders and of their native principal depths. In particular we have the analogue of a generous prime for this signed pair.

For every integer \(H\ge s\), the inverse contact \(a^r=-\varepsilon/b\bmod p_0^H\) is attained. For \(H>s\), the local phase is a unit modulo \(p_0\): compare \((p_0-1)\)-th powers at depth \(s+1\), writing
\[
 a^{p_0-1}=1+c_a p_0^s\bmod p_0^{s+1},
 \quad b^{p_0-1}=1+c_b p_0^s\bmod p_0^{s+1},
\]
where both coefficients are nonzero modulo \(p_0\). The inverse contact forces \(r c_a\equiv-c_b\bmod p_0\), hence \(p_0\nmid r\). For any \(H\ge s\), the \(p_0\) exponent lifts of a contact class from modulus \(\operatorname{ord}_{p_0^H}(a)=d_0 p_0^{H-s}\) to the next depth include exactly one higher contact class. The other \(p_0-1\) yield exact depth \(H\). When \(H>s\) all these lifts are units modulo \(p_0\); at \(H=s\) exclude also the one residue \(0\bmod p_0\), leaving at least \(p_0-2\ge1\) choices. Hence for every \(H\ge s\) there is a reduced class modulo \(d_0 p_0^{H+1-s}\) with exact depth \(H\) in \(F_r\). It retains the fixed inverse tame phase. As \(p_0\nmid L\), the chosen class is compatible with (21) and gives a reduced refinement of it.

Choose any \(H\ge s\) with \(H>v_{p_0}(A)\). The exact-depth class just constructed is a witness for (22). Therefore (23) holds, with constants allowed to depend on this fixed choice of \(H\) and refinement. In particular if \(U_M\) is finite it gives the directed reciprocal conclusion on the same fixed progression.

In this directed case \(p_0\in U_M\) and \(p_0\in W_N\) (its tame contacts are compatible with both progressions and the depths are equal), so \(p_0\) is part of the stabilized support, not one of the newly selected primes. Preserve its exact depth \(H\) in the prime-row class during the nested selection of §11.2. At its final inverse step additionally include \(\operatorname{ord}_{p_0^{H+1}}(a)\) in the modulus. The final prime \(r\) is larger than \(p_0\) and all selected \(q\), so this enlarged inverse modulo all required periods and prime coordinates is again reduced. Thus \(m\) can be chosen odd, inverse to \(-r\) modulo this enlarged modulus, with \(m\equiv v\bmod N\).

The exact inverse contact at \(p_0\), expressed with \(\beta=-\varepsilon b\), is \(\beta=a^{-r}+c p_0^H\bmod p_0^{H+1}\) with \(p_0\nmid c\). Since \(-rm\equiv1\bmod\operatorname{ord}_{p_0^{H+1}}(a)\), a first-order expansion and \(p_0\nmid m\) give \(\beta^m-a\) of exact valuation \(H\). Because \(m\) is odd this is equivalent to exact valuation \(H\) in \(b^m+\varepsilon a\). All these conditions persist throughout the final reduced class of \(m\), which has infinitely many prime representatives.

Consequently, under the finite-\(U_M\) hypothesis and one compatible generous prime \(p_0\), an arbitrarily prescribed high exact reciprocal depth \(H>v_{p_0}(A)\), \(H\ge s\), at \(p_0\) can be retained simultaneously with arbitrarily many new distinct strict-native-depth reciprocal contacts at their own exact depths \(s_b(q)\), along infinitely many prime exponents in the specified progression. This is not an assertion of the existence of a generous prime for arbitrary independent rational inputs, nor of arbitrarily many mutually compatible high-depth primes. In particular it does not contradict eventual squarefreeness in general: a generous prime in a compatible progression is itself already an unbounded original contact, excluded by that stronger hypothesis. The unrestricted reduced/native singleton and the individual fixed-shift squarefree question remain open.

### 11.4. A finite-order certificate and the residual local obstruction

The witness criterion can also be satisfied by an absent prime of \(A\), or a mismatched valuation in the fixed support. More precisely the same proof of (23), including its finite-\(U_M\) version, works if any one of the following alternatives replaces (22):

* An odd prime \(p_0\mid A\), \(p_0\nmid2L\), is absent from every \(F_r\) on some fixed reduced refinement of (21). Then it is absent from both \(C\) and \(V_r\), so \(CV_r\ne A\).
* There is a prime \(p_0\mid2L\) at which an exact valuation different from \(v_{p_0}(A)\) can be attained at some sufficiently large prime \(r_0\) in (21), or on a reduced refinement. Stabilize the fixed support at this \(r_0\). The resulting \(C\) has the different valuation and \(V_r\) is coprime to this support, again giving \(CV_r\ne A\).

Thus there is a completely finite certificate in some progression pairs. For odd \(p_0\mid A\) outside \(2L\), put \(d_0=d_a(p_0)\), which is defined because \(p_0\nmid ab\). A contact in \(F_r\) requires \(r\equiv1\bmod d_0\), since \(p_0\mid F_1\). Let \(R_0\bmod L\) denote the compatible class (21) and set \(g=\gcd(d_0,L)\). The number of reduced residues modulo \(d_0\) compatible with \(R_0\) is \(\varphi(d_0)/\varphi(g)\), by the surjectivity of reduction on unit groups. If any such residue is different from \(1\bmod d_0\), impose it to obtain the absent-prime witness above. In particular, if \(d_0\nmid 2L\), the quotient of totients is larger than one and this certificate works: for \(g\mid d_0\) equality \(\varphi(d_0)=\varphi(g)\) requires \(d_0=g\) or \(d_0=2g\) with \(g\) odd, as is seen from the prime-power formula for \(\varphi\).

Equivalently, if the quantitative lower bound (23) fails for the specified progression pair, all of these local witness mechanisms must fail. For every odd \(p_0\mid A\) outside \(2L\), one necessarily has \(d_a(p_0)\mid2L\) and the fixed reduced row class forces \(r\equiv1\bmod d_a(p_0)\). Every other odd prime outside \(abL\) that admits an inverse tame contact in some reduced refinement of (21) must in fact divide \(A\): otherwise the positive valuation is different from its zero valuation in \(A\), supplying (22) after fixing a sufficiently large prime row and stabilizing the contact valuation. At each such compatible reduced tame contact one also necessarily has \(s_a\ne s_b\) and \(\min(s_a,s_b)=v_p(A)\). Indeed the reduced tame phase implies equality of the orders of \(a\) and \(-\varepsilon b\); equal native depths give the generous witness of §11.3. If the native depths are unequal, choose a sufficiently large prime row \(r\) in that compatible reduced class, also \(r\ne p\). The exact inverse valuation is \(\min(s_a,s_b)\): for \(s_b<s_a\) this is the comparison in §1, and for \(s_a<s_b\) the \((p-1)\)-power of \(b a^r\) differs from 1 at the exact depth \(s_a\), since \(r\) is a unit modulo \(p\). The same unit-derivative comparison then gives the stated exact valuation. If it differs from \(v_p(A)\), a refined class of (21) stabilizing that valuation gives (22). This proves these necessary conditions for failure of the quantitative estimate, not their sufficiency; no assertion of generic absence of this residual local case is made.

### 11.5. Unconditional quantitative propagation in all progressions through exponent one

For every fixed \(M,N\ge1\), the compatible pair \(u=v=1\) has row class \(r\equiv-1\bmod L\). In this case multiplicative independence of positive \(a,b\) alone supplies a witness, so (23) is unconditional for these two prescribed progressions. If \(U_M\) is finite, the same directed quantitative conclusion holds for the reciprocal progression \(m\equiv1\bmod N\). No generous prime is assumed.

To see this, use the finite arithmetic alternatives from the universal avoidance argument of §8:

* If some odd \(p\mid A\) has \(d_a(p)>2\), impose \(r\equiv-1\bmod d_a(p)\). This is compatible with \(r\equiv-1\bmod L\) and makes \(F_r\) avoid \(p\), since \(p\mid F_1\) and \(-1\ne1\bmod d_a(p)\). If \(p\mid2L\), this is a valuation mismatch in the fixed support; if \(p\nmid2L\), it is the absent-prime witness of §11.4.
* Otherwise all odd \(p\mid A\) have \(d_a(p)\le2\). If some such prime has \(t=v_p(A)>v_p(a^2-1)\), impose \(r\equiv-1\bmod p\) and odd parity. This is again compatible with the inverse row class. Then \(F_r-F_1=ab(a^{r-1}-1)\) has exact valuation \(v_p(a^2-1)<t\) by LTE, since \(p\nmid ab\) and \(r\not\equiv1\bmod p\). Hence \(v_p(F_r)=v_p(a^2-1)<v_p(A)\). For \(p\mid2L\) this is a fixed-support witness; otherwise a zero valuation gives the absent-prime witness and a positive valuation gives (22).
* If \(A\) is even and \(t=v_2(A)>v_2(a^2-1)\), impose \(r\equiv-1\bmod4\). Here \(a,b\) are odd, and \((r-1)/2\) is odd, hence \(v_2(F_r-F_1)=v_2(a^2-1)<t\), which produces the analogous mismatch in the fixed support.

If none of these alternatives applies, all prime valuations of \(A\) are at most those of \(a^2-1\), so \(A\mid a^2-1\). Since \(ab\equiv-\varepsilon\bmod A\), it follows that \(b\equiv-\varepsilon a\bmod A\). For the plus sign this is impossible because \(A=ab+1>a+b\); for the minus sign it forces \(a=b\) because \(A=ab-1>|a-b|\), also excluded by multiplicative independence. Thus one of the three alternatives always applies. The corresponding congruence is a fixed reduced \(-1\) class modulo a positive integer \(D_*\) (including parity if needed), compatible with \(-1\bmod L\) for every \(L\). In a positive mismatch case outside \(2L\), select any sufficiently large prime in the resulting class and refine if necessary to stabilize its valuation; the displayed LTE computation already fixes it in the given class.

Apply §§11.1–11.2 with the resulting fixed certificate. In fact the same result holds for every compatible reduced pair \(u,v\) whose inverse row class (21) is also compatible with this fixed \(-1\bmod D_*\) witness. The allowed progression pairs therefore include all \(u=v=1\) and their stated compatible refinements. The proof again concerns the joint union of restricted unbounded-contact prime sets, or a directed subset if the original restricted set is finite; it does not assert that one prescribed direction always supplies an unbounded prime.


One consequence is that at least one fixed direction has infinitely many distinct unbounded-contact primes in **every** fixed exponent progression through \(1\). Indeed, if \(U_M\) is infinite for every \(M\), the original direction has this property. Otherwise fix a modulus \(M_0\) with finite \(U_{M_0}\): the directed conclusion just proved forces \(W_N\setminus U_{M_0}\) to be infinite, with the quantitative lower bound, for every fixed \(N\). Thus in one fixed direction the unbounded phases accumulate profinitely at exponent \(1\) across distinct primes. This does not require the seed itself to have any repeated prime divisor, and it rules out simultaneous eventual power-freeness (at any two fixed power thresholds) on two progressions through \(1\). All statements are for each fixed modulus separately; no uniform growing-modulus rate is asserted.

### 11.6. Minus-sign case: every compatible reduced progression pair unconditionally

For the minus sign \(\varepsilon=-1\) and multiplicatively independent positive integers \(a,b\), the quantitative joint bound (23) is unconditional for **every** compatible reduced pair \(u\bmod M,\ v\bmod N\) with \(uv\equiv1\bmod\gcd(M,N)\). None of the local witnesses of §§11.1–11.5 is required. As usual, if \(U_M\) is finite this gives the same lower bound for \(W_N\setminus U_M\).

Indeed first suppose \(a<b\); use the forward rows
\[
                 G_r=a^r-b>0
\]
for sufficiently large prime \(r\) in the reduced class \(r\equiv u\bmod M,\ r\equiv v^{-1}\bmod N\). These two conditions are compatible by hypothesis. For an odd prime \(p\mid G_r\) outside the fixed support \(2Lab\), the tame original contact is directly \(n=r\), in its prescribed progression. If \(s_b\ge s_a\), it lifts there to arbitrary depths, because the \(\operatorname{lcm}(d_a(p),M)\) step is coprime to \(p\). Hence \(p\in U_M\). Otherwise a hit has the fixed exact valuation \(s_b<s_a\). If in this latter case \(r\nmid d_a(p)\), invert \(r\) modulo \(\operatorname{lcm}(d_a(p),N)\) to produce \(m\equiv v\bmod N\) with \(b^m=a\bmod p\). The tame contact lifts at every depth in the reciprocal progression because \(s_a>s_b\) and \(p\nmid N\). Thus \(p\in W_N\). Every remaining prime outside \(2Lab\) and the joint bank satisfies \(r\mid d_a(p)\), hence is \(1\bmod r\).

Stabilize the valuations at the fixed support \(2Lab\). If \(p\mid a,b\), its valuation in \(G_r\) is \(v_p(b)\) for every sufficiently large \(r\) since \(r v_p(a)>v_p(b)\); if \(p\) divides exactly one of \(a,b\), the valuation is zero. For the other fixed support primes stabilize exactly at one sufficiently large prime row as in §11.1 to retain a reduced refinement. Let \(C>0\) be the resulting supported product and \(V_r\) the full part of \(G_r\) supported on \(U_M\cup W_N\) outside \(2Lab\). Fermat now gives the decisive sign contrast:
\[
       C V_r\equiv G_r\equiv a-b\bmod r,\qquad
       C V_r>0>a-b.
\]
Thus the exact integer product is automatically different from its fixed congruence target. There is no need to find a prime that distinguishes the valuations or tame factors of the product.

The pruning of §8 and entropy argument of §10 apply to these forward rows: at primes in \(U_M\) that hit, the first native depth is \(s=s_a\) and the additional layers have periods \(d_a p^j\); at other bank primes the valuation is fixed \(s=s_b\). Here \(p\nmid L\), so first-crossing pruning and reduced prime-row handling are identical. Also \(b\in\langle a\rangle\bmod p\) at each actual forward contact, so the rank-two bounds on \(s\log p\) and the inventory (14) hold. The integer whose distinct prime row divisors bound each product occurrence is now \(C V_r-(a-b)\ne0\), with the same logarithmic size bound used in (17)–(18). Hence (13) holds for the joint restricted bank outside this fixed support, and therefore for \(J_{M,N}(X)\). Prime height remains bounded by \(a^T+b\), sufficient for the same iterated logarithmic conversion.

If \(a>b\), interchange the two families for the argument: use \(G_r=b^r-a\) on \(r\equiv v\bmod N,\ r\equiv u^{-1}\bmod M\), and its negative constant \(b-a\). The joint count of the two specified progression sets is unchanged by this interchange. Independence excludes \(a=b\). In either case, if the original restricted set \(U_M\) is finite, subtracting it from the quantitative joint bound proves the stated directed lower bound for the reciprocal restricted set \(W_N\setminus U_M\). The prime-row sign proof here does not additionally assert that every prime in that directed lower bound can be chosen with the strict native order comparison or with nested simultaneous exact-depth properties in a swapped argument; the asserted directed conclusion is the distinct-prime count.

The result is specific to the minus sign and the compatible reduced exponent progressions. It concerns a union of unbounded-contact sets (or one resulting infinite set if the other is finite), not a fixed individual squarefree-infinitude theorem.

### 11.7. Plus sign: the forward and reflected inverse rows remove the remaining witness condition

The corresponding unconditional result also holds for the plus sign for **every** compatible reduced pair \(u\bmod M,\ v\bmod N\). The key is to compare two different fixed congruence targets, whose local valuations cannot all agree.

For \(\varepsilon=+1\), use the positive forward rows \(G_r=a^r+b\) along prime \(r\equiv u\bmod M,\ r\equiv v^{-1}\bmod N\), and the positive inverse rows \(F_s=b a^s+1\) along prime \(s\equiv-u\bmod M,\ s\equiv-v^{-1}\bmod N\). The latter class is the negative of the former. The two fixed Fermat congruence targets are
\[
                  A_+=a+b,\qquad A_-=ab+1>A_+.
\]
Choose a prime \(p_0\) with \(v_{p_0}(A_-)>v_{p_0}(A_+)\); one exists because \(A_-\) cannot divide \(A_+\). In particular \(p_0\mid A_-\) and \(p_0\nmid ab\); the prime is allowed to be 2 or to divide \(L\).

Choose one sufficiently large prime \(r_0>p_0\) in the forward reduced class. Put \(t=v_{p_0}(G_{r_0})\) and \(D=\operatorname{ord}_{p_0^{t+1}}(a)\). Refine the forward class with \(r\equiv r_0\bmod D\), and the inverse class with \(s\equiv-r_0\bmod D\). Both refined classes are compatible and reduced: the original forward/inverse classes are negatives of each other, and \(D\mid p_0^t(p_0-1)\) (also at 2, by Euler's theorem), so \(r_0>p_0\) is coprime to \(D\). On every row of the forward refinement we have \(v_{p_0}(G_r)=t\). On every row of the inverse refinement,
\[
      F_s=b a^s+1\equiv a^{-r_0}(a^{r_0}+b)
                                    \pmod{p_0^{t+1}},
\]
and hence \(v_{p_0}(F_s)=t\) as well. Since the target valuations differ, at least one of these two refined prime-row constructions has a fixed valuation mismatch against its own congruence target.

On the inverse side, this is exactly an allowed witness of §§11.1 and 11.4: if the mismatched valuation is zero outside \(2L\), the prime dividing the target is absent; a positive mismatched valuation outside \(2L\) is retained in the joint bank at sufficiently large prime rows; and a mismatch within \(2L\) is stabilized in the fixed supported product.

On the forward side use the same prime-row proof as §11.6 with \(G_r=a^r+b\), now fixed target \(a+b\). At an odd \(p\mid G_r\), \(p\nmid2Lab\), the actual original tame contact lies in its prescribed progression. If \(s_b\ge s_a\) it is unbounded there; otherwise the valuation is exactly \(s_b<s_a\). In the latter case with \(r\nmid d_a(p)\), take an odd inverse \(m\) of \(r\bmod\operatorname{lcm}(d_a(p),N)\); then \(m\equiv v\bmod N\) and \(b^m\equiv-a\bmod p\). This supplies an unbounded reciprocal contact on that progression. Thus outside the joint bank and the finite support \(2Lab\), all factors are \(1\bmod r\). Stabilize the finite support as in §11.6: the common prime factors of \(a,b\) have fixed valuation \(v_p(b)\) for sufficiently large \(r\), factors dividing just one have zero valuation, and remaining fixed support primes are stabilized at a sufficiently large prime row in the refinement. Let \(C\) be this supported part and \(V_r\) the part supported on the joint bank outside \(2Lab\). Then \(CV_r\equiv a+b\bmod r\). The forward mismatch forces \(CV_r\ne a+b\): if \(p_0\) is in the fixed support it is included exactly in \(C\); if its valuation is zero it is absent; and if its valuation is positive outside that support then every sufficiently large prime \(r\) has \(r\nmid d_a(p_0)\) and the preceding local argument puts \(p_0\) in the joint bank, so its exact valuation is included in \(V_r\).

In either selected construction the actual nonzero integer product difference supplies (16), and hence the full rank-two entropy bound (23) by §§10–11. The two progressions are the same specified ones, independent of which construction supplied the mismatch. Subtract the finite set \(U_M\) if it is finite to obtain the directed reciprocal distinct-prime lower bound for \(W_N\setminus U_M\), just as in §11.6. When the inverse construction supplies the witness, its stronger strict-depth and nested directed conclusions also hold in the finite-\(U_M\) case as in §11.2; the joint and directed numerical bounds themselves need no choice of direction for the witness.

Thus, for multiplicatively independent positive integers \(a,b\), the quantitative joint lower bound
\[
   J_{M,N}(X)\gg
       \frac{(\log_2 X)^3}{\log_3 X(\log_4 X)^3}
\]
holds unconditionally for **both signs and all fixed compatible reduced exponent progression pairs**, with the same directed bound outside a finite original restricted set. There is no local witness or generous-prime hypothesis in this final joint result. This still does not force a prescribed one of the two individual families to have unbounded contacts, nor imply infinitely many wholly squarefree values of either family.


### 11.8. Dependent bases: an individual bound in every fixed progression

If \(a,b>1\) are multiplicatively dependent positive integers, write \(a=g^A,\ b=g^B\) with \(g\ge2\), \(A,B\ge1\). In this case for EITHER sign and for any fixed nonempty exponent progression \(n\equiv u\bmod M\), the original unbounded-contact set in that progression has
\[
                  \#\{p\le X:\ p\in U_M\}\gg_{a,b,M}\log X.
\]
No reduction condition on \(u\) or compatibility condition with a reciprocal progression is needed. The same conclusion holds separately for the reciprocal family by exchanging \(a,b\).

Indeed take every sufficiently large positive \(n\equiv u\bmod M\), and write \(k=An-B>0\), which increases strictly as \(n\) increases. The classical Bang–Zsigmondy primitive-divisor theorem for \(g^d-1\) supplies an odd prime \(p\) of order \(d=k\) for the minus sign, or \(d=2k\) for the plus sign, for all sufficiently large \(k\) (the finite exceptional cases are irrelevant). In the latter case \(g^k\equiv-1\bmod p\) by exact order \(2k\); in the former \(g^k\equiv1\bmod p\). Thus \(p\mid a^n+\varepsilon b\). Since \(p\ge d+1\) grows without bound, omit finitely many \(k\) to ensure \(p\nmid gABM\). LTE then gives \(s_a(p)=s_b(p)=s_g(p)\), and the actual tame contact lifts to every depth in this same exponent progression by varying \(n\) along steps \(\operatorname{lcm}(d_a(p),M)\), prime to \(p\). The selected primes for distinct \(n\) are distinct by their exact orders of \(g\). Each satisfies \(p\le g^{2k}\); hence all sufficiently large \(n\le c_{a,b}\log X\) in the progression give such primes \(\le X\), for a fixed sufficiently small \(c_{a,b}>0\). This proves the bound in each direction individually, in contrast to the general independent-base joint assertion.

### 11.9. A profinite covering consequence for the individual banks

Let $\mathcal U=\widehat{\mathbf Z}^{\times}$, the compact group of compatible reduced residue classes at all finite moduli. Write $S_a\subseteq\mathcal U$ for the set of $x$ such that the prescribed original exponent progression $n\equiv x\pmod M$ has infinitely many distinct unbounded-contact primes for every fixed $M$. Define $S_b$ analogously for the reciprocal direction. These are closed subsets: their complements are the unions of the open residue-class cylinders with a finite unbounded-contact bank. The quantity in (23) is not required to be uniform as the modulus varies.

For either sign and multiplicatively independent $a,b$, the preceding all-compatible theorem gives the exact covering
\[
             S_a\cup S_b^{-1}=\mathcal U.
\]
Indeed if $x\notin S_a$, choose a fixed modulus $M$ for which the original bank at $u=x\bmod M$ is finite. For every fixed $N$, the reciprocal residue $v=x^{-1}\bmod N$ is compatible, so the directed bound (23) supplies infinitely many distinct reciprocal primes in that progression, even after excluding the finite original bank. Thus $x^{-1}\in S_b$. The same reasoning applies to every $y$ in the open residue cylinder $y\equiv u\bmod M$; its reciprocal cylinder lies in $S_b$, and the quantitative bound applies separately in every further reduced refinement of it.

In particular at least one of the two closed sets has Haar probability measure at least $1/2$ (inversion preserves Haar probability), and at least one contains a nonempty open cylinder. More explicitly, either $S_a=\mathcal U$, or any finite-bank cylinder in its complement gives such a reciprocal cylinder contained in $S_b$. Thus one fixed direction has infinitely many distinct unbounded-contact primes on every reduced progression refining some fixed reduced residue class. This is a profinite statement about individual unbounded-contact banks; it does not give simultaneous fixed-prime compatibility across all refinements, a modulus-uniform count, or squarefree infinitude. The dependent-base case has $S_a=S_b=\mathcal U$ by §11.8.

### 11.10. Quantitative individual-bank coverage along a shared subsequence

The profinite consequence admits a simultaneous quantitative subsequence form. Put \(f(X)=(\log_2 X)^3/[\log_3 X(\log_4 X)^3]\). For any sequence of heights \(X_i\to\infty\), one can extract a single subsequence \(Y_i\) for which, in each fixed reduced residue progression of either family, its count of distinct unbounded-contact primes divided by \(f(Y_i)\) converges in the compact extended interval \([0,\infty]\). Indeed the collection of pairs of family and reduced residue progression is countable; use successive convergent subsequences and a diagonal extraction, after discarding finitely many small heights where needed. Counting or excluding the finite primes dividing the corresponding modulus gives the same limits since \(f(Y_i)\to\infty\).

Define \(S_a(Y),S_b(Y)\subseteq\widehat{\mathbb Z}^{\times}\) by requiring, at each fixed modulus, that the associated individual normalized limit be strictly positive (allowing \(+\infty\)), for the original and reciprocal families respectively. These sets are closed by the same cylinder argument as §11.9. For multiplicatively independent \(a,b\), every compatible progression pair obeys the joint lower bound (23); the joint count is at most the sum of the individual counts. Consequently if one of the normalized limits is zero then the other is strictly positive. It follows that
\[
             S_a(Y)\cup S_b(Y)^{-1}=\widehat{\mathbb Z}^{\times}.
\]
In particular at least one of these two closed sets has Haar measure at least one half. Also one direction has a nonempty reduced cylinder such that **every** fixed reduced refinement of it has at least \(c f(Y_i)\) distinct unbounded-contact primes for all sufficiently large \(i\), along the same subsequence \(Y_i\). The positive constant and cutoff may depend on the refinement. If the original set is not the whole unit group, take a cylinder where its normalized limit is zero; all compatible reciprocal cylinders have strictly positive limits by (23), even counting only primes outside that original cylinder's bank, whose count is \(o(f(Y_i))\) along this subsequence. Otherwise all original cylinders meet the assertion. The dependent-base case satisfies the stronger full-height bound of §11.8 in every progression.

This is a common-height quantitative individual-bank conclusion, not a uniform growing-modulus estimate or an individual squarefree-infinitude theorem. A related full-height directed implication follows directly from (23): if the original count of a fixed reduced progression is \(o(f(X))\) as \(X\to\infty\), every reciprocal compatible class has \(\gg f(X)\) unbounded-contact primes outside that original bank on the full height scale, even if the original bank is infinite.
