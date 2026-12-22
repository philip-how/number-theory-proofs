# Nonzero compressed absolute lift certificates for actual factorial squares

AI-assisted proof note, 22 December 2026. The construction computes an exact absolute lift criterion using only ordinary factorial residues modulo p and squarefree representatives of those residues. It is not a distribution theorem for the criterion or a prime-square exclusion.

Fix c≠0, and p>n with p∤c and n!≡−c mod p. For dyadic primes P≤p≤2P and a pool exponent A>2, we first construct squarefree small-prime-supported lifts of every unit, except for a controlled exceptional set.

## Uniform distinct-prime representations at ordinary depth

Let B=(log P)^A, S the primes up to B, M=|S|≍B/log B. Set moment j=ceil(2 log(2P)/log B)+1. The jth power of the character sum over S has integer-product coefficients a_m≤j! by unique factorization, and sum of their squares ≤j! M^j. Apply the primitive multiplicative large sieve for moduli up to 2P (as in [Smooth numbers in arithmetic progressions to large moduli, Lemma 3.4](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A)). With B^j≥(2P)², the number of bad primes for which any nonprincipal character has |Σ_{q∈S}χ(q)|>M(log P)^(−δ) is at most

    O(j! (B/M)^j (log P)^(2jδ)) = P^((2+4δ)/A+o(1))

for fixed δ>0. Here log j!≤(2/A+o(1))log P and j log(B/M)=o(log P). Choose δ<(A−2)/4 so the exceptional exponent is <1.

For each good p, let ρ=(log P)^(−δ), k=ceil(K log P/loglog P) for fixed K with Kδ>1. For a nonprincipal character, the elementary symmetric coefficient of degree k of the χ(q)'s is the coefficient in ∏_{q∈S}(1+χ(q)z). On the complex circle |z|=R=k/(Mρ), this product has magnitude at most exp(k+O(MR²)), since its logarithmic modulus is bounded by |z||Σχ(q)|+O(MR²). We have R=o(1), MR²=o(1) and k²/M=o(1), by A>2+2δ. Cauchy's coefficient formula and Stirling's estimate now give

    |e_k(χ(q):q∈S)| / binom(M,k)
                  ≤ ρ^k exp(O(log k + k²/M + MR²))
                  ≤ P^(−Kδ+o(1)).

By multiplicative character orthogonality every prescribed unit modulo p is represented by some product of exactly k distinct primes from S, since the principal term binom(M,k)/(p−1) dominates the total nonprincipal error. Each lift divides L=∏_{q≤B}q and has size at most B^k=P^{AK+o(1)}. For context, Munsch and Shparlinski's [2018 paper on smooth square-free numbers in arithmetic progressions](https://arxiv.org/abs/1710.04705) proves related all-prime and almost-all-prime residue representation results at larger smoothness ranges. The elementary large-sieve moment argument here is sufficient for the polylogarithmic smoothness and explicit exceptional estimate needed below; no priority claim is intended.

## The true absolute lift, computed from ordinary residues

Choose t_0=1, t_n=−c, and for each 0<i<n choose a positive squarefree lift t_i|L of the ordinary prefix residue i! mod p, using the preceding construction. They are all units modulo p. Define the rational carries

    λ_i=(i t_{i−1}−t_i)/(p t_i),   1≤i≤n.

The numerator before division by p is an integer multiple of p, so λ_i∈Z_(p). The ratios telescope exactly over Q:

    ∏_{i=1}^n (1+pλ_i)=∏ i t_{i−1}/t_i = −n!/c.

Hence the actual criterion is

    p² | n!+c   if and only if   Σ_i λ_i≡0 mod p.

No unknown square-depth prefix normalization enters the definition. All carries are computed using ordinary prefix congruences and the chosen small representatives.

One can ensure that the rational sum S_0=Σλ_i is nonzero, without affecting this criterion. If c<0, all ratios 1+pλ_i are positive and their product is n!/|c|>1 for large n. AM–GM gives Σ(1+pλ_i)>n and thus S_0>0. For c>0, if S_0 happens to vanish, choose a positive squarefree lift u>1 of −1 mod p (the preceding construction provides it) and replace t_{n−1} by t_{n−1}u². This preserves every ordinary prefix residue; only carries at n−1 and n change. Writing a=(n−1)t_{n−2}/t_{n−1}>0 and b=n t_{n−1}/t_n<0, the change in S_0 is

    [(u^(−2)−1)a+(u²−1)b]/p < 0.

Thus the new sum is nonzero. The denominator D=|c|L³ clears all carry denominators, including the modified label, and p∤D. Put C=D S_0, now a nonzero integer. The certified absolute square condition is exactly p|C. Each adjusted lift is at most P^{O_A(1)}, so |S_0|≤P^{O_A(1)} for n<p, and the prime number theorem gives log D=O_c(B). Consequently

    C≠0,  log |C|=O_{A,c}((log P)^A).

The nonzero certificate is quasipolynomial in p, rather than factorial height; its denominator is built from polylogarithmic primes. If p is arbitrary rather than good, the all-prime smooth-squarefree representative theorem of Munsch–Shparlinski (Theorem 1.1 of the cited paper) yields the same construction with log |C|=O_ε(p^(1/(4sqrt(e))+ε)) for sufficiently large primes, where e is the base of natural logarithms.

## Transfer to actual factorial rows

For any fixed polynomial exterior prime ceiling p≤n^M_0, choose A>6M_0 and δ sufficiently small that η=(2+4δ)/A<1/(3M_0). The exceptional count per prime band above is P^{η+o(1)}. On each dyadic factorial-row interval [X,2X] and at a fixed p>X, the number of ordinary contacts n<p with n!≡−c mod p is O(X^(2/3)). To see this, among consecutive contact rows any gap h implies the degree-h polynomial product of the h successive integers minus one vanishes modulo p at its start. At most h such gaps of given length can occur, since the starts lie in an interval of length at most p and p∤c. Count gaps h≤X^(1/3) by summing h, and larger gaps by the interval length divided by X^(1/3). Summing bad prime labels over dyadic bands costs O(X^(2/3+M_0η+o(1)))=o(X).

Thus on density-one rows, every actual polynomial-height exterior square owner has the stated nonzero absolute lift certificate, with log height O((log n)^A). The proof neither assumes nor establishes randomness of the remaining numerator mod p; C varies with p and the actual row and the selection of representatives. In particular a product bound over a single common fixed C is not available, so this is an exact compression theorem and not a bound on the number of actual square owners.

## Stronger universal denominator of near-logarithmic height

The good-prime spectral bound above actually gives a much smaller common prime support for all good primes in a dyadic band. Keep S with B=(log P)^A and every nonprincipal character at each good p satisfying |Σχ(q)|≤|S|ρ, ρ=o(1). Choose m=ceil(C_0 log P) distinct random members of S without replacement. For any such p and nonprincipal χ, the real parts of its values on S lie in [−1,1] with mean at most ρ. The standard bounded-sampling concentration inequality (Hoeffding's inequality for sampling without replacement) bounds the probability that their sum on the sample is above m/2 by exp(−c m) for an absolute c>0 once ρ<1/4. There are O(P²) pairs (p,χ), so taking a sufficiently large absolute C_0 gives by union bound one common set T for which the real sum is at most m/2 for every pair. Distinct sampling is possible since |S|≫log P.

Use all 2^m squarefree subset products from T. For each good p and nonprincipal χ the normalized Fourier coefficient has absolute value

    |∏_{q∈T}(1+χ(q))|/2^m
       ≤ exp(−(1/4)Σ_{q∈T}(1−Re χ(q))) ≤ exp(−m/8).

Here |1+z|/2=sqrt(1−(1−Re z)/2) for |z|=1. Increase C_0 if necessary to make this less than P^(−2). Every unit modulo every good p therefore occurs as a subset product, by character orthogonality and dominance of the principal term. Let L_T=∏_{q∈T}q. Its common log height is only O_A(log P loglog P), rather than O((log P)^A).

Choose all prefix lifts from the divisors of this single L_T and the same nonzero adjustment (a lift of −1 exists, so the adjusted denominator divides |c|L_T³). This gives, at every actual ordinary contact in the good band, a nonzero integer C with

    p²|n!+c  ⇔  p|C,      log|C| = O_{A,c}(log P loglog P).

The same common denominator works for all good primes in the band, although the lift sequence and C themselves generally vary. The earlier exceptional-prime to actual-row transfer is unchanged; hence for any fixed polynomial owner ceiling, log|C|=O_{M_0,c}(log n loglog n) for every actual owner on density-one rows. The numerator is now of height n^{O(loglog n)} rather than exp((log n)^A). This does not give a common numerator independent of p or remove the isolated-square obstruction.

For a fixed polynomial ceiling n^{M_0}, the common denominator can be made common across **all prime heights** within a dyadic row block X≤n<2X by applying the initial moment argument once with P=(2X)^{M_0} to all primes X≤p≤P. Every member of the prime pool is still less than p; the large sieve covers all such moduli, and the exception count and simultaneous thinning argument are unchanged. One L_T and D=|c|L_T³ then suffice for every good ordinary prefix contact in the entire polynomial range on that dyadic row block. Also, the order log L_T≍log P loglog P is essentially optimal for a universal squarefree divisor representation of every unit modulo a good p comparable to P: if L_T has m prime factors, at most 2^m distinct divisors represent units, forcing m≥log_2(p−1). Even the product of the smallest m distinct primes has log height at least Σ_{j≤m}log(j+1)=Ω(m log m). This explains why the common support construction achieves the natural size scale. The nonzero certificate itself remains dependent on the actual prime and row.

## Moderate superpolynomial owner-height range

The same common-support argument extends beyond all fixed polynomial cutoffs while keeping the actual-row exception density zero. Fix 0<β<1, write L=log X, use a prime ceiling P=exp((log(2X))^(1+β)), and choose pool B=exp(b L^β log L) for fixed b>6(1+β). Then B<X for large X. Use a moment j=ceil(2log P/log B)+1∼(2/b)L/log L over all prime labels X≤p≤P. As in the initial moment proof the number of labels failing the fixed relative threshold 1/4 is bounded by O(16^j j!(B/|S|)^j). Its log is at most

    (2(1+β)/b+o(1)) L,

because log j!∼(2/b)L and j log(B/|S|)∼(2β/b)L. The strict choice of b makes this X^{1/3−ε} for some ε>0. The fixed-prime factorial-contact bound therefore removes o(X) rows. The common random thinning to m=O(log P) primes works with threshold 1/4 as before, and the log height of the universal denominator and of the adjusted nonzero numerator is

    O_b(L^(1+2β) log L).

All pool primes have subpolynomial size in n. Thus every actual exterior prime up to exp((log n)^(1+β)) on density-one rows has this exact absolute criterion, with the same denominator across the entire dyadic row block and prime range.

There is also an endpoint covering any fixed a<1/12 at prime ceiling P=exp(a (log(2X))²/loglog(2X)). Choose a constant h with 2a<h<1/6, moment j=ceil(h L/log L), and take B=floor(P^(2/j)) so B=X^(2a/h+o(1))<X. Rounding has negligible logarithmic effect. The normalized large-sieve moment bound at relative threshold 1/4 has log

    log j! + j log(B/|S|) + O(j+1) = (2h+o(1))L < L/3,

using B^j≤P² with negligible rounding loss. Again the actual-contact transfer excludes o(X) rows and the simultaneous common thinning works (the pool is much larger than (log P)²). The resulting nonzero numerator has log height O((log n)³/loglog n). In this endpoint range the pool support is polynomial in n but strictly below n; every selected prime is therefore a unit modulo each applicable exterior owner. These are further exact compression ranges, not estimates for the frequency of a zero absolute carry digit.
