# Global divisibility-chain property-P countermodel at nearly the critical relative-error scale

This is a comparison construction, not a solution to the actual factorial problem. It strengthens an independent aspect of the earlier near-full-factorial-divisibility property-P countermodel: the approximating sequence now forms an exact divisibility chain at EVERY step, including between exact-factorial-recurrence blocks. The sacrifice is that we retain growing small-prime congruence data, not the full factorial modulus with a tiny lag. The relative-error exponent is nearly the strongest possible under an exact global divisibility-chain condition.

## Theorem

Let Y_n,H_n be nondecreasing positive integer sequences, both tending to infinity, with Y_n H_n=o(log n). There exists a strictly increasing positive integer sequence B_n, with

    B_n divides B_(n+1) for every n,
    0 <= B_n/n!−1 <= n^(−1+o(1)),
    B_(n+1)/B_n = n+1+n^o(1)         (integer ratio; signed error allowed),

for all sufficiently large n. The exact factorial recurrence B_(n+1)=(n+1)B_n holds on a set of transitions of density one. For every sufficiently large n,

    B_n ≡ n! mod Q_n,
    Q_n=product_(q≤Y_n prime) q^H_n.

Nevertheless for every fixed positive shift c, B_n+c is nonsquarefree at EVERY sufficiently large n, in fact possessing a designated prime of exact valuation 2 which tends to infinity with n. Thus B has property P in the sense of van Doorn–Tao. At each sufficiently large n this holds simultaneously for a number of distinct fixed shifts tending to infinity.

Conversely if A_n|A_(n+1) is any positive integer divisibility chain and A_n/n!=1+o(1/n), then A_n=n! eventually. Indeed the integer quotient A_n/A_(n−1)=n(1+o(1/n))/(1+o(1/(n−1))) equals n+o(1), hence is exactly n for all sufficiently large n. The normalized ratio is then constant and has limit 1. This converse makes the 1/n scale (up to the subpower factor in our construction) critical for the class of exact divisibility chains.

No analogous flexible integer-ratio construction near 2^n is asserted: for exponential base 2, divisibility combined even with relative convergence forces the quotient to be exactly 2 eventually.

## 1. Sparse reserved prime banks and stages

For every sufficiently large integer t choose a bank P_t of exactly t² odd primes in (2^t,2^(t+1)]. By the PNT there are more than enough. These banks are disjoint. Start at a fixed large t_0 so that

    sum_(p in P_t, t>=t_0) 1/p < 1/8.

Writing P_{>=t} for the union of all banks in stages u>=t, we have

    # {p in P_{>=t_0}: p<=x} = O((log(2x))³),
    sum_(p in P_{>=t}) 1/p -> 0.

Let stage t start at N_t=ceil(exp(t^4)) and end at N_(t+1)−1. Throughout this stage the active bank is P_t and future reserved banks are P_{>t}. Earlier banks are released, so their primes may be incorporated into the chain normally. At the start of stage t we will have B_(N_t−1) coprime to every p in P_{>=t}; this is the inductive reservation invariant.

Because n<N_(t+1) in stage t, log n=O(t^4). The assumed Y_nH_n=o(log n) in particular makes Y_n=O(t^4), much smaller than 2^t. Hence all Q_n small-prime factors are disjoint from all active and future reserved banks for sufficiently large t. Also

    log Q_n = H_n sum_(q≤Y_n) log q = O(H_n Y_n) = o(log n)

by the PNT or Chebyshev, uniformly in the stages as n→∞. The given factorial n! is divisible by Q_n for large n because at q≤Y_n, v_q(n!)≥floor(n/Y_n)≫H_n.

Partition each stage into consecutive blocks of length at most t, with a boundary at the stage start, and terminate a block before any next row whose index is divisible by ANY p in P_{>=t}, or at any change of Q_n, or at the maximum block length t, whichever is first. Thus for a block starting at s of length K≤t, each internal index s+j with 1≤j<K is coprime to every reserved prime and Q_n is constant within the block. The start s itself need not be coprime to reserved primes.

## 2. Seed multiplier with all witness residues and no accidental reserve usage

Suppose B_(s−1) is already defined and coprime to P_{>=t}; put r=B_(s−1)/(s−1)!. We maintain r≥1 and r≤2 for large s, with r−1=s^(−1+o(1)). Let W_j=(s+1)...(s+j) for 0≤j<K, W_0=1. Each W_j is coprime to every reserved prime.

Choose distinct primes p_(j,c) from P_t for the Kt labels 0≤j<K, 1≤c≤t. This is possible since Kt≤t². All p_(j,c)>t, hence p_(j,c) does not divide c. At the block start seek one integer multiplier k_s=B_s/B_(s−1) satisfying

    W_j k_s B_(s−1) ≡ −c+p_(j,c)² mod p_(j,c)³     (all labels),
    k_s ≡ 1 mod p         (unused primes p in P_t),
    k_s ≡ 0 mod Q_s.

All classes are consistent by CRT: W_j B_(s−1) is a unit at its designated p, all p distinct, Q_s disjoint from P_t. Every active p receives a nonzero class for k_s modulo p. Let M_s be the resulting modulus. Its log height obeys

    log M_s ≤ 3 sum_(p∈P_t) log p + log Q_s
             = O(t³)+o(log s) = o(log s),

because s≥exp(t^4). Thus M_s=s^o(1).

Choose k_s in this CRT progression in the interval

    [ceil(s/r), ceil(s/r)+M_s ceil((log s)^5)].

There are asymptotically at least (log s)^5 candidates. The interval lies inside [1,2s] for large s because r≥1 and M_s(log s)^5=s^o(1). We also need to avoid every future reserved prime p in P_{>t}. None divides M_s. If the progression has T candidates, at most T/p+1 are divisible by such p. Only p≤2s can occur; their reciprocal sum is <1/8 and their count is O((log s)^3). The union bound eliminates fewer than T/8+O((log s)^3)<T candidates. Hence a multiplier avoiding all future reserved primes exists. It already avoids all active bank primes by construction.

Define B_s=k_s B_(s−1), and throughout this block set B_(s+j)=W_j B_s. This is an exact recurrence at every internal step and an integer multiplication also at the initial step, so divisibility holds globally. The reservation invariant continues at all rows of the stage. At the next stage releasing P_t cannot hurt the smaller invariant for P_{>=t+1}. At EVERY labelled row in the block we have

    B_(s+j)+c ≡ p_(j,c)² mod p_(j,c)³,

so each shift c<=t has an actual exact-depth-two witness, distinct within the block. The witness primes may be reused in later blocks of the same stage (they never divide B_n itself); all witnesses in stages t→∞ tend to infinity.

Moreover Q_s divides B_s from the multiplier constraint, and remains a divisor throughout the block; Q_n is constant by the partition. Thus B_n≡0≡n! modQ_n for all block rows.

## 3. Relative approximation, global chain, and density-one exact factorial transitions

At the seed, since k_s≥s/r and k_s−s/r=O(1+M_s(log s)^5)=s^o(1),

    B_s/s! = r k_s/s,
    0 <= B_s/s!−1 <= s^(−1+o(1))

uniformly while r≤2. Thereafter the ratio is constant throughout each block because both B and the exact factorial are multiplied by the same W_j. The block length ≤t=o(s) lets us write the same estimate with n in place of s. This proves the approximation inductively (and keeps r≤2). At each boundary s, the old ratio r=1+O(s^(−1+o(1))) then gives k_s=s+O(s^o(1)), while internal multipliers are exactly the intended integers. All multipliers exceed one eventually.

For initial conditions, choose a large first stage t_0 with all estimates above valid. Before its start take an increasing divisibility chain of powers of 2 through N_(t_0)−2. At N_(t_0)−1 choose B to be a multiple of the last such power of 2 and in [F,F+sqrt F] where F=(N_(t_0)−1)!, avoiding every reserved prime. This is possible: the progression of multiples of 2 has exp(Θ(N_(t_0) log N_(t_0))) candidates since the power-of-2 modulus has log O(N_(t_0)), all reserved primes are odd, and the same reciprocal-sum plus number-of-primes bound eliminates a fraction <1/8+o(1). This finite prefix ensures the first reservation invariant and initial ratio (1+O(F^{-1/2})). Small initial indices have no role in the eventual congruences or P assertion.

Finally count potential nonexact transitions, all of which occur at block starts. Fix a large T and ignore the finite prefix through N_T−1. A block of full length t≥T contributes at most one start per T rows. Any other block ends early because the stage changes, Q_n changes, or the next index is divisible by a prime in P_{>=t}⊂P_{>=T}. Through row x there are O((log x)^(1/4)) stage changes and at most O(Y_x+H_x) changes of Q_n, since both sequences are monotone integer sequences. The number of indices divisible by any of the relevant reserved primes is at most

    x sum_(p∈P_{>=T}) 1/p

by counting multiples. Thus the upper density of block boundaries is at most 1/T+sum_(p∈P_{>=T}) 1/p. Both terms tend to zero as T→∞. It follows that the factorial recurrence holds at a density-one set of transitions, even though every fixed positive c is eventually nonsquarefree.

The comparison sequence intentionally omits from its small-prime divisibility some sparse reserved primes that eventually get released; each fixed q-adic modulus is nevertheless retained at all sufficiently large n, and Y_n,H_n may be specified to grow arbitrarily slowly subject to the product condition. In particular this is not a perturbation preserving the huge divisor (n−R_n)! in the earlier complementary construction.

## Scope

The construction keeps exact global divisibility, nearly critical absolute relative accuracy, arbitrarily growing small-prime congruences, and exact factorial recurrence on most transitions. These alone cannot turn moving-translation success or profinite rigidity into a fixed-shift squarefree theorem. Actual factorial additionally prescribes every single quotient exactly; this construction does not. It also does NOT produce a non-P comparison at the same near-full precision or assert any actual n!+c behavior. The sharp converse isolates why even one permitted integer quotient adjustment at the scale above 1/n matters.
