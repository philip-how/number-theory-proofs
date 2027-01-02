# Segmented local-root inventories: the near-linear transition for arbitrary actual factorial-owner rational combinations

2 January 2027. This complements the adaptive global-rank/pivot systole and the joint small-bank theorem. It strengthens the order bound when a rational's aggregate logarithmic height is comparable to its requested prefix or only a subpolynomial factor below it. It also extends the sharp single-bank height-loss bound to short prefixes, with error O(j) rather than O(X). All statements are unconditional actual-original-row necessary constraints, not squarefree conclusions.

## Theorem

Fix a finite menu of nonzero signed shifts c, put L_0=lcm_c |c|, and fix epsilon>0. There are sufficiently small positive constants kappa and eta depending only on epsilon with the following property. Outside O_(c,epsilon)(X^(2/3+epsilon)) original physical rows n in [X,2X], take any reduced positive rational a=A/B≠1, every constituent prime p of AB an actual prime divisor of n_p!+c_p with p>n_p for some retained row n_p and menu shift c_p. There is no support-size or source-row-count restriction. Put H=log(AB). Take any integer prefix j≤min_(p|AB)n_p sufficiently large that L_0 divides j!, and any D|j!/L_0.

1. If H≤j, then for Y=floor(min(X^kappa,(j/H)log X)), one has

       log ord_D(a) ≥ sum_(q≤Y prime) v_q(D)log q − O_(c,epsilon)(j).

   In particular

       log ord_(j!/L_0)(a)
         ≥ j log[min(X^kappa,(j/H)log X)] − O_(c,epsilon)(j).         (1)

   This remains useful at H=j (order logarithm at least j loglog X−O(j)), where the usual adaptive expression (j/H)log(j/H) is vacuous. When H=j/(log X)^b for fixed b≥0 at j comparable to X, (1) yields (b+1)j loglog X−O(j), versus b j loglog X+O(j logloglog X) at b>0 from the individual local cutoff. The prior global-rank theorem should still be used in lower-height regimes where its adaptive cutoff is larger.

2. Fix also a constant C>0. Outside a possibly enlarged set of the same exceptional order, if H≤C j log j, then for Y_0=min(j,floor(eta log X)) one has

       log ord_D(a)
         ≥ sum_(q≤Y_0 prime) v_q(D)log q − H − O_(C,c,epsilon)(j).

   In particular

       log ord_(j!/L_0)(a)
         ≥ j log[min(j,eta log X)] − H − O_(C,c,epsilon)(j).          (2)

   The loss coefficient of H is exactly one. Here j may be much shorter than X, and the error remains O(j), even if H>j. For j comparable to X it recovers the sharp high-tail joint root bound through logarithmic rational heights approaching j loglog j.

The assumptions on H imply j→∞, since H≥log X. A sign costs at most log 2 in the logarithmic order. For actual normalized cofactors, exact congruences transport any nontrivial signed monomial to the rational having its net owner-prime exponents; take j also within every input source row. All theorem statements may be required on a common retained set after taking unions of their exceptional sets.

## 1. Bank partitions and uniform coarse grids

Take a sufficiently small fixed h>0 from epsilon, and choose kappa≤h/2 with kappa<1. For each prefix scale T a power of two with T≤2X, partition the odd primes q≤min(X^kappa,2T) into consecutive greedy banks, each having total weight sum_(q in bank) log q≤h log X. Complete each bank as far as the next prime fits and then start the next bank. Every prime in the list has log q≤kappa log X≤(h/2)log X. Hence each nonfinal bank has total weight greater than (h/2)log X. For any real cutoff Y≤min(X^kappa,2T), the number of banks intersecting q≤Y is at most

    1+2 theta(Y)/(h log X) = O_h(1+Y/log X).                    (3)

This is true even for a partial final bank in the prefix.

Set E_q=v_q(floor(2T)!), K=ceil(log X), d_q=max(1,floor(E_q/K)). For a q-unit candidate rational a, put w_q=v_q(a^(q−1)−1), b_q=min(E_q,w_q), and a_q=d_q floor(b_q/d_q). At most 2K+1 rounded levels occur at each q. To see this, when E_q<K the grid is step one and E_q+1≤K+1. When E_q≥K, floor(E_q/K)≥E_q/(2K), so the quotient is ≤2K. For E_q<K the downward rounding error vanishes; otherwise it is ≤E_q/K. Therefore on the entire list of primes the rounding loss is

    sum_q (b_q−a_q)log q ≤ (1/K) sum_q E_q log q
                          ≤ log(floor(2T)!)/K = O(T),         (4)

as T≤2X. This improves the rounding budget enough that even polynomial cutoffs can be handled.

In a bank of m distinct primes the product is at least m!, so m!≤exp(h log X), implying m≤3h log X/loglog X for large X (for fixed h, use log m!≥m log m−O(m)). Consequently the number of rounded profiles in one bank is ≤(2K+1)^m≤X^(3h+o(1)). Given a profile, let R=product_(q in bank) q^a_q. There are at most product_(q in bank)(q−1)≤exp(h log X) allowed CRT root residues modulo R, since each positive depth has exactly q−1 simple-root lifts of x^(q−1)=1 and depth zero is unrestricted.

If the reduced candidate bounds are A≤H_A and B≤H_B, and the profile has R>H_A H_B, distinct rational candidates have distinct residues mod R: the nonzero integer cross-numerator AB'−A'B has absolute value ≤H_A H_B<R and both denominators are units. Thus for each bank the number of such bad rational candidates, summed over all profiles, is ≤X^(4h+o(1)). All candidate rationals below use constituent primes greater than X, so are units at the listed q automatically. This count needs neither support restrictions nor a rank argument.

## 2. Segmented order theorem (1)

Use joint logarithmic height scales H_0=2^i log X from i=0 up to the first ≥2X, and all prefix scales T above. Any H≤j≤2X fits H≤H_0<2H and T≤j<2T. At a selected pair of scales consider the finite family of reduced candidates a=A/B≠1 with log(AB)≤H_0 and constituent primes >X. Both A and B are at most exp(H_0).

For each bank call a candidate bad there if its profile modulus R>exp(2H_0). By Section 1 at most X^(4h+o(1)) distinct rationals are bad in that bank. Put

    m_bank=sum_(q in bank) E_q log q,
    W(a)=sum_banks m_bank * 1_(a bad in bank).

This weights any bad bank by its full local primary mass, regardless of which q individually contribute. Summing over all candidates,

    sum_a W(a) ≤ X^(4h+o(1)) sum_banks m_bank
               ≤ X^(4h+o(1)) log(floor(2T)!)
               = T X^(4h+o(1)).

Thus at most X^(4h+o(1)) candidates have W(a)>T. For each of these candidates select ONE constituent prime of AB. Take the union E of all selected primes over all O((log X)^2) scale pairs. It still has size ≤X^(4h+o(1)). We choose h small so 4h<epsilon with slack.

Discard original physical rows n in [X,2X] at which some p∈E has an exterior contact n<p, n!≡−c mod p for any fixed menu member c. Each p,c has O(X^(2/3)) such rows, uniformly, by the elementary gap argument: consecutive gaps h' force the nonzero monic polynomial product_(i=1)^h'(n+i)−1 mod p to vanish at a distinct physical start; at most h' starts per gap size, so gaps ≤R_0 contribute O(R_0^2) and larger gaps O(X/R_0), taking R_0≈X^(1/3). Hence the discarded rows have the claimed total O_(c,epsilon)(X^(2/3+epsilon)) size.

For a rational from retained rows, every constituent avoids E. At the selected scales it is therefore not among candidates with W(a)>T, since such a candidate would have a selected constituent contradicting the retention of its physical source row. Thus its total bad-bank loss satisfies W(a)≤T.

Take the stated Y=floor(min(X^kappa,(j/H)log X)). Because H≥log X, Y≤j≤2T, so Y is within the partitioned list and the prefix modulus. Since H≤j, the second argument of the minimum is at least log X; the first is eventually larger, so Y≥2. At any good bank log R=sum a_q log q≤2H_0<4H. For any subset of its primes, the capped loss min(v_q(D),w_q(a)) is at most b_q (because v_q(D)≤E_q), which equals a_q plus its rounding error. The sum over all good banks intersecting q≤Y is therefore ≤4H times their number plus the global O(T) rounding loss (4). Every bad-bank loss is bounded by W(a)≤T. By (3),

    total loss through odd q≤Y ≤ O_h(H(1+Y/log X)+T)=O_h(j),

because H≤j and Y≤(j/H)log X. Omit q=2 at cost O(j). The local order exponent from LTE at each odd q is max(0,v_q(D)−w_q(a)), and their distinct primary orders multiply into a divisor of the global order. This yields the divisor bound. For D=j!/L_0, Legendre and Chebyshev give sum_(q≤Y) v_q(D) log q=j log Y+O_c(j), yielding (1), with flooring costing only O(1) in log Y. The same proof applies simultaneously at all chosen prefixes and divisors.

## 3. Single short-prefix bank with exact coefficient of H

Use a separate listing for each prefix scale T: the odd primes through min(2T,floor(eta log X)). Choose eta so small that Chebyshev's theta(floor(eta log X))≤h log X. Then this entire set is one bank in the sense of the profile/count estimates of Section 1. The rounded profile grid still uses E_q=v_q(floor(2T)!) and K=ceil(log X); rounding loss is O(T) by (4).

Now use separate additive logarithmic height bounds A≤exp(kT), B≤exp(lT), with k,l integers from 0 through ceil(4C log(2X))+2. These cover every H≤C j log j because j<2T and log j≤log(2X); for each A/B choose the least k,l covering it and get

    (k+l)T ≤ H+2T.

Call a candidate bad if its one bank's modulus R>exp((k+l)T). At every scale triple T,k,l, the same profile count and rational injection prove that at most X^(4h+o(1)) candidate rationals are bad. There are polynomially many in log X scale triples, so selecting one constituent prime per bad rational and pruning its actual physical rows by the same gap count still removes O_(C,c,epsilon)(X^(2/3+epsilon)) rows. All rationals from retained rows are nonbad at their selected scales, hence

    sum_(q≤min(2T,floor(eta log X)), q odd) min(E_q,w_q(a))log q
          ≤ log R+O(T) ≤ H+O(T).

Restrict to Y_0=min(j,floor(eta log X)) and replace each cap E_q by v_q(D); the sum can only decrease. Distinct local primary factors again give log ord_D(a) at least the retained mass minus H+O(j), including omission of the 2-component at O(j). This proves the divisor inequality in (2). Since H≥log X and H≤C j log j, j→∞ uniformly, so Y_0→∞. Legendre yields the claimed full-prefix expression (2).

## Scope

The segmented profile method adds a logarithmic-transition range to the global adaptive rank result. It handles all actual exterior-factor rational combinations, with no restriction on how many retained original rows supply constituents, and does not use independence of their prime phases. Both estimates remain necessary order conditions only; no contradiction is derived for an unrestricted prime-square owner.
