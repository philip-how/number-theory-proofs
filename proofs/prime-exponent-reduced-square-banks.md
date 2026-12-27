# Exact reduced-prime-exponent square banks for fixed dyadic shifts

*AI-assisted proof and finite certificate, 27 December 2026. Each shift below is a fixed integer, and all exponents witnessing the repeated prime powers can be chosen prime. The finite interval statements are exhaustive, not heuristic. They prove infinitely many nonsquarefree terms for the specified shifts, not squarefree infinitude or property P of Erdős #1102.*

**Theorem 1 (local criterion).** For integers a,b≥2, sign ε∈{−1,+1}, and an odd prime p∤ab, put d_a=ord_p(a), s_a=v_p(a^(p−1)−1), and s_b=v_p(b^(p−1)−1). Then p² divides a^r+εb for infinitely many PRIME exponents r if and only if:

1. the tame congruence a^u≡−εb mod p has a solution u with gcd(u,d_a)=1;
2. the two bases have the same ordinary/Wieferich status at p: either s_a=s_b=1, or s_a,s_b≥2.

The same conditions, and hence this fixed-prime recurrence property, are symmetric under exchange of a,b.

**Theorem 2 (finite banks).** The accompanying exhaustive integer checker proves the following.
* Every fixed positive odd c with 3≤c<10^9, for either sign, admits a fixed ordinary odd prime p≤317 and an infinite reduced progression of prime r for which p² divides 2^r±c. More precisely for the positive shift the cutoff is 277, and for the negative shift it is 317. The prime p can be required to occur at any prescribed exact depth h≥2, by refining the prime progression.
* Every fixed positive odd c with 3≤c<10^7, for either sign separately, admits three distinct ordinary primes at most 479, and one infinite reduced progression of prime r in which all three occur simultaneously at any independently prescribed exact depths h_1,h_2,h_3≥2.
* For every fixed positive odd c with 3≤c<10^7, there are six distinct ordinary primes at most 887, three assigned to the positive shift and three assigned to the negative shift, with one common infinite reduced progression of prime r where all six assigned valuations simultaneously equal any independently prescribed exact depths h_i≥2. In particular both 2^r+c and 2^r−c can have at least three distinct squared prime factors at the same prime exponent r, on an entire reduced prime progression.

The first statement checks 999,999,998 signed odd targets; the second checks 9,999,998 signed targets; the third checks 4,999,999 positive odd shifts. The prime factors can depend on c and sign. All exponent progressions are infinite by Dirichlet's theorem. For a fixed shift and assigned bank their prime exponents have positive relative natural density among primes by the prime number theorem in fixed progressions. There is no assertion of density one or a uniform density lower bound for every shift.

## 1. Proof of the fixed-prime characterization

The tame exponent, if it exists, is one class modulo d_a. If the class is not reduced, the only possible prime exponent in it is a fixed prime divisor of the gcd of its phase and d_a, so infinitely many prime exponents require reduced phase. Suppose the phase is reduced. For any tame hit the equality modulo p lifts to p² precisely when the (p−1)-st powers of a^u and −εb agree modulo p², because their quotient is 1 modulo p and raising a principal unit to the power p−1 is injective modulo p². The sign disappears in these powers.

If s_a≥2 and s_b≥2, the equality holds automatically at every tame hit, so Dirichlet gives infinitely many prime exponents in the already reduced tame class. If s_a≥2>s_b=1, equality is impossible. If s_b≥2>s_a=1, equality requires the exponent to be divisible by p, so at most the single prime exponent p can hit. If s_a=s_b=1, write q_a=(a^(p−1)−1)/p and q_b=(b^(p−1)−1)/p modulo p; both are nonzero. At every exponent u the condition on the (p−1)-st powers is exactly

    u q_a ≡ q_b mod p.

Therefore the square condition is the reduced tame class modulo d_a together with the nonzero residue q_b/q_a modulo p. These are compatible because p∤d_a, and their CRT class modulo p d_a is reduced. Again Dirichlet gives infinitely many prime exponents.

For symmetry of the tame condition, choose a positive odd representative u of its reduced class (if d_a is even, every reduced representative is odd; if d_a is odd, adjust by d_a). Then gcd(u,2d_a)=1. The relation b≡−ε a^u mod p implies d_b|2d_a. Choose an odd inverse v of u modulo 2d_a. Then b^v≡−ε a mod p, and gcd(v,d_b)=1. The converse follows by exchanging the bases. Condition 2 is already symmetric. This proves Theorem 1. It also isolates the obstruction to deriving fixed prime-exponent square recurrences purely from the unconditional reduced prime-factor banks of [this earlier note](prime-exponent-simultaneous-factor-banks.md): without a square recurrence, every reduced tame contact prime has opposite ordinary status for the two bases. The existence of some reduced contact prime is not sufficient. The criterion is about one fixed repeated prime, not possible isolated contacts at varying nonreduced phases.

## 2. Square phases and arbitrary exact-depth simultaneous lifts

For each ordinary prime p>2 to base 2, put d=ord_p(2) and L=p d. By LTE the order of 2 mod p² is L, and the order mod p^j is p^(j−1)d for every j≥1. For a signed target y (take y=c for the negative shift 2^r−c, and y=−c for the positive shift 2^r+c), the checker looks for

    2^u ≡ y mod p²,    gcd(u,L)=1,    0≤u<L.                 (1)

This is an actual square contact, with a reduced phase. The prime cannot divide y since 2^u is a unit. Its entire reduced exponent class gives squares. For each desired exact depth h≥2, a square-contact class lifts uniquely to a contact at p^h modulo p^(h−1)d (the generated subgroup has full inverse image at each step). Among its p lifts modulo p^h d, exactly one is a p^(h+1) contact. Selecting any other gives exact h. Each chosen lift remains relatively prime to its modulus, as the original class modulo p d is reduced and the modulus grows only by powers of p.

For several distinct ordinary primes p_i with phases satisfying (1), the checker additionally requires for every pair i≠j

    u_i ≡ u_j mod gcd(p_i d_i,p_j d_j),
    p_i² does not divide d_j.

The latter condition is automatic for p_i>p_j, so the checker only tests the smaller prime's square against the larger prime's order, as candidates are processed in increasing prime order. For independently chosen exact depths h_i≥2, the pairwise gcd of the final moduli p_i^(h_i)d_i is exactly the gcd of the square moduli p_i d_i: the only increased prime-power factors are powers of the respective distinct primes p_i, and every cross p_i-adic valuation in d_j is at most one. Thus every chosen exact-depth lift remains pairwise compatible. The generalized Chinese remainder theorem gives a single residue class modulo the lcm of the final moduli. It is reduced since each constituent class is reduced. Dirichlet gives infinitely many prime exponents, and all the exact valuations hold on them. This proves all the recurrence conclusions from the finite checker. In particular one can prescribe arbitrary, different higher depths at the six primes assigned across the two signs.

## 3. Finite certificate and its completeness

Use [the accompanying checker](../checks/prime-exponent-square-bank-screen.py). It enumerates every odd prime up to the stated cutoff by trial division and obtains its exact tame order as the first positive exponent for which 2^d=1 mod p. Primes with 2^d=1 mod p² are discarded, exactly the nonordinary primes. For every remaining prime p, it enumerates all exponents 0≤u<pd by exact modular multiplication and records u at residue 2^u mod p² if gcd(u,pd)=1. Uniqueness follows from the exact order pd. This table is the complete list of square phases satisfying (1).

For the single-bank range, the checker partitions every signed odd target y with 1<|y|<10^9 into disjoint blocks. It removes targets whose residues lie in the generated lists, using exact arithmetic progression slicing for the initial small primes and exact integer table lookup for the others. At cutoff 277 the negative targets (positive shifts) have zero survivors, and at cutoff 317 both signs are exhausted. The count check proves that precisely 999,999,998 signed targets were considered.

For the larger simultaneous banks, the checker scans the signed odd targets 1<|y|<10^7 for the triple case; for the six-bank joint case it scans every positive odd 3≤c<10^7. It greedily admits a new prime when its lookup phase is compatible with every previously accepted phase, and its order is not divisible by the square of any previously accepted prime. In the joint case the next target alternates c,−c,c,−c,c,−c, ensuring three assigned square contacts for each sign. A greedy success is already a certificate; no claim about optimality of the greedy procedure is needed. Failed candidates are retained for testing at later primes, and a target is removed only when its bank reaches the prescribed size. Every offered p is distinct from prior assigned primes by increasing prime order. Hence all removed targets have exactly the proved property in §2. The final assertion of zero survivors together with the exact number of targets checked proves Theorem 2.

All numeric arithmetic is integer; NumPy is used exclusively for vectorized integer indexing, congruence arithmetic, and Boolean array operations. No floating-point primality test, probable-prime assumption, or factorization of a shifted exponential is used. The algorithm is deterministic and its modular tests concern the actual fixed integer c, not a statistical model or a moving-shift approximation.

The exact executed checker output is:

    PASS single: 999999998 signed targets, 317 last negative/positive counts: [(271, [1, 2]), (277, [0, 2]), (313, [0, 1]), (317, [0, 0])]
    PASS signed K 3 targets 9999998 max selected prime 479
    PASS joint K 6 targets 4999999 max selected prime 887

Neither the local criterion nor the finite banks prove that every fixed odd shift (outside the stated ranges) has a reduced square contact. Nor do they assert that the repeated-square witnesses cover all sufficiently late rows, or exhibit infinitely many wholly squarefree rows.
