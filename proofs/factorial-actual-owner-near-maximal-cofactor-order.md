# Near-maximal Carmichael order of actual factorial power cofactors on a power-saving prime bank

1 January 2027. AI-assisted proof note. This strengthens the polynomial-height pointwise half-order theorem in proofs/factorial-square-cofactor-multibase-capacity.md on a density-one prime bank. The new bound approaches the largest possible unit order modulo the entire factorial, with an explicit sublinear log-defect. The good bank is independent of the physical row, shift, and owner depth. It is not an owner rarity theorem, even for squareowners.

## Theorem

Fix C>1. Uniformly for X large and X≤P≤X^C, there is a subset E(X,P) of the primes in [P,2P] with

    #E(X,P) ≪_C P X^(−1/9).                                    (1)

For every p in this interval outside E and every physical integer X≤n≤2X with p>n, one has

    log ord_F(p) ≥ log F − theta(n) − O_C(X^(8/9)),            (2)

where F=n!/|c| for any fixed nonzero signed integer c (n sufficiently large depending c), theta(n)=Σ_{q≤n, q prime}log q. Here p is a unit modulo F. The exceptional bank may be taken simultaneously for every fixed c (and for any divisors |c| of n! for which this notation is defined; see loss monotonicity below). In particular, for any actual prime power depth r≥1 with p^r | n!+c, define the normalized genuine cofactor

    s=sgn(c), S=F+s, Q=S/p^r∈Z_(>0).

Then

    log ord_F(Q) ≥ log F − theta(n) − O_C(X^(8/9)).            (3)

The constant in the cofactor bound can depend on c. It holds simultaneously for arbitrary r at this owner, not just r=2 or exact v_p(S), and does not assume any special cofactor representation. In particular log ord_F(Q) ≥ (1−o(1))log F. More sharply the ratio to the maximal possible order lambda(F) is ≥exp(−o(n)); equivalently

    log ord_F(Q)= log F − theta(n)+o(n) = log F − n+o(n).      (4)

The existing pointwise result for every prime p in the polynomial range has only the lower exponent half; the new bound is almost full but deletes a power-saving prime exceptional set. No inference on density of actual owner rows is made, since this thin prime set could still support many original contacts.

## 1. Elementary reverse-Wieferich inventory using products of two prime bases

For an odd prime q≤2X and interval of primes p∈[P,2P], count those satisfying

    p^(q−1)≡1 mod q².

Let M be their number. They are automatically q-units. The product of each unordered pair of distinct such primes also satisfies the congruence. By unique prime factorization these binom(M,2) products are distinct positive integers ≤4P². The roots of x^(q−1)=1 mod q² number exactly q−1: each of the q−1 nonzero residues mod q is a simple root and lifts uniquely. Consequently the number of positive such integers up to 4P² is at most

    (q−1)(4P²/q²+1) ≪ P²/q,

since q≤2X≤2P. Thus binom(M,2)≪P²/q and in all cases

    M ≪ P/√q.                                             (5)

This counts prime bases p, not arbitrary integers. It is more useful at q near X than the one-variable lift count O(P/q+q). It requires no character sum or distribution of Wieferich primes.

## 2. Exact local primary-order loss, averaged only over exterior prime candidates

At any physical pair n,p with p>n let e_q=v_q(F). Since c is fixed, for sufficiently large n the support of F is all primes q≤n. (For variable divisors c, restrict to q with e_q≥1; replacing theta(n) by the support sum is possible but unnecessary.) For odd q≤n write w_q(p)=v_q(p^(q−1)−1)≥1. Ordinary LTE gives

    v_q(ord_(q^e_q)(p)) = max(0,e_q−w_q(p)).

The loss relative to exponent e_q−1 is exactly L_q(p,n)=min(e_q−1,w_q(p)−1), nonnegative. For low q≤Y=X^(4/9),

    Σ L_q(p,n) log q
       ≤ Σ w_q(p) log q
       ≤ (log p) Σ_(q≤Y) (q−1)
       ≪_C Y² log P/log Y ≪_C X^(8/9),                     (6)

where prime bases q are odd, and physical p>n ensures the valuation is well-defined. This is pointwise, using only the height of the nonzero integer p^(q−1)−1 and Chebyshev. For high q>Y, a nonzero L_q requires w_q≥2. Also e_q≤v_q(n!)≤n/(q−1)≤4X/q. Define the owner-free dominating excess weight for every prime p∈[P,2P],

    B(p)=4X Σ_(Y<q≤2X,q odd prime) (log q)/q · 1_(p^(q−1)≡1 mod q²).

If q=p the indicator is zero; this causes no issue and is outside every physical row in any case. B(p) bounds the high-q loss for every physical n in the dyad, all allowed c, because reducing F can only decrease e_q. By (5) and summing Chebyshev's prime log-weight bound over dyads,

    Σ_(p∈[P,2P] prime) B(p)
        ≪ XP Σ_(q>Y) (log q)/q^(3/2)
        ≪ XP/√Y = P X^(7/9).

Markov proves that at most O(P X^(−1/9)) such primes have B(p)>X^(8/9). Define these as E; then (6) and B(p) together bound the total odd-primary local loss by O_C(X^(8/9)) simultaneously for every physical n and shift.

At q=2, p odd for every p in range, and p²≡1 mod8. The 2-primary order of p² modulo 2^e is exactly 2^max(0,e−v_2(p²−1)) by LTE. The order of p is at least this order, so the loss from exponent e_2−1 is at most v_2(p²−1) ≤2log_2 p, safely O_C(log X) in log height. (If e_2=0 ignore this prime.) Across distinct q, each primary order factor from modulus q^e_q divides the full order modulo F, by the CRT; their prime-power bases q are distinct, so their product divides it. The product of q^(e_q−1) over supported q is F/rad F. For fixed c, log rad F=theta(n) for sufficiently large n; more generally it is ≤theta(n). Subtract the just-bounded losses to prove (2).

## 3. Use the actual cofactor identity, all depths, no generic phase model

If p^r|S=F+s, the genuine quotient Q satisfies p^r Q≡s mod F, hence Q≡s p^(−r) mod F, and is a unit. In any finite abelian group ord(x^r)=ord(x)/gcd(ord(x),r). Also ord(s)=1 or 2, so ord(s x)≥ord(x)/2: x=s(sx), hence ord(x) divides lcm(2,ord(sx)). Thus

    ord_F(Q) ≥ ord_F(p)/(2r).

At a genuine p^r dividing positive S, r log p≤log S≤O(n log n), and p>n gives r=O(n), so the loss log(2r)=O(log n) is absorbed into (2). This proves (3) simultaneously for all r. For variable c dividing n!, the same order inequality holds as long as n!/|c|+s>0 and the actual quotient is positive; no fixed-c support equality or asymptotic logF~nlogn is claimed in that extension. For fixed c there is no extra constraint, and normalization equals (n!+c)/(|c| p^r), an integer because p>|c|.

## 4. Near-maximal absolute meaning

Write lambda(F) for the exponent of the finite unit group modulo F. For large n at fixed c it is bounded by

    (1/2)F/rad F ≤ lambda(F)
        ≤ (F/rad F) lcm_{q≤n prime}(q−1).

The lower bound follows because all odd q^e unit groups have q-primary order q^(e−1), and at q=2 the maximal primary order loses at most one factor 2 from 2^(e−1). Their product divides the global exponent up to that factor. The upper bound follows by CRT and the formula for each prime-power unit exponent. The log of the shifted-prime lcm on the right is o(n). Here is the conventional proof, also used in proofs/actual-owner-joint-rank-base-digit-sums.md. Fix arbitrary A>2. All prime powers up to n/A in the lcm cost at most psi(n/A)=O(n/A). The contribution from higher prime powers of exponent at least 2 is O(sqrt(n) log²n) by elementary counting. Each remaining prime ell>n/A dividing some q−1, q≤n prime, has q=k ell+1 for one integer 1≤k<A. The elementary two-linear-form upper sieve bounds these pairs for each fixed k by O_k(n/log²n) (if an elementary parity obstruction occurs there are at most the trivial small exceptions). Their total weight for fixed A is o(n). Let A→∞ after n→∞. Thus log lambda(F)=log F−theta(n)+o(n). The order of any unit divides lambda(F); combine with (3) and PNT theta(n)=n+o(n) for (4). This comparison uses only the standard upper sieve and PNT; the explicit lower bound (2)–(3) uses just elementary products, LTE, and Chebyshev.

The theorem counts a power-saving exceptional set of candidate primes independent of all rows; by PNT their proportion in [P,2P] is O_C(X^(−1/9) log X). It cannot be promoted to a density-one row result using the presently available contact multiplicity bounds: even P∼X, the exceptional count may exceed X^(8/9), while ordinary/square target multiplicities and arbitrary-window incidence bounds are much too high to control the resulting original row incidences. The arithmetic input in (2) depends only on the rational modular residue and prime ensemble; the actual cofactor conclusion (3) requires real divisibility to define Q but is not a necessary condition special to owner primes alone. No unrestricted squareowner is excluded, and no fixed-shift squarefree-infinitude is claimed.

## 5. Genuine actual-row transfer: near-full order for every polynomial-height owner, with power-saving row exceptional set

There is a stronger scope result with a slightly coarser absolute defect, from using a fixed higher depth cutoff J rather than the square lift alone. Fix C>1, a finite menu of nonzero fixed signed shifts c, and any ε>0. On all integer rows X≤n≤2X except O_(C,c,ε)(X^(2/3+ε)) of them, for EVERY actual exterior prime p with n<p≤n^C and EVERY r≥1 with p^r|n!+c, the normalized actual quotient Q=(n!+c)/(|c|p^r), F=n!/|c|, obeys

    log ord_F(Q) ≥ log F − O_(C,ε)(n),                        (7)

with harmless dependence on the fixed menu. In particular, every actual such owner cofactor has order F^(1-o(1)), and within exp(O(n)) of the maximal possible order lambda(F), on a density-one set of actual rows. Unlike (1)–(3), the exceptional set now consists of original physical factorial rows, not of prime candidates. This is a direct actual-owner consequence, although it is not a squarefree theorem.

Proof: fix α=1/3, Y=X^α and choose a large fixed integer J in terms of C and a small auxiliary η>0. For each odd q∈(Y,2X] and each prime interval [P,2P], X≤P≤(2X)^C, count prime bases p satisfying p^(q−1)≡1 mod q^J. Let M_q(P,J) denote their number. All positive products of m distinct such p satisfy the same congruence, where

    m=floor(J log q/log(2P)).

Take J≥6(C+1)/α, so m≥2 and m≥J log q/(2log(2P)) for large X. Also m≤2J, uniformly on these ranges. Their distinct products are ≤(2P)^m≤q^J, and no product equals q^J because each factor is coprime to q. Hensel gives exactly q−1 possible residues at this depth, so binom(M_q,m)≤q−1. The binomial lower bound (M_q/m)^m when M_q≥m, with the smaller case automatic, gives

    M_q(P,J) ≤ m q^(1/m) ≪_J (2P)^(2/J) ≪_(J,C) X^(2(C+1)/J).

Choose J so 2(C+1)/J<η/2. This is a small absolute-power inventory, rather than the much larger square-lift inventory (5). It is crucial that p's are primes for unique product count.

For low q≤Y the pointwise bound (6) is now O_C(X^(2/3)). For the remaining odd q, cap the local loss at J−1; this capped loss is at most (J−1)theta(n)=O_J(X), even if every q is bad. Any loss beyond the cap requires w_q≥J, so it is bounded by

    B_J(p)=4X Σ_(Y<q≤2X, q odd prime) (log q)/q · 1_(p^(q−1)≡1 mod q^J).

This again dominates simultaneously all physical n in the dyad and all fixed shifts. Summing the just-proved high-depth inventory gives

    Σ_(p∈[P,2P] prime) B_J(p) ≪_(J,C) X^(1+η/2) log X

by Mertens/Chebyshev. Hence at most O_(J,C)(X^(η/2)log X) primes in the interval have B_J(p)>X. The number of exceptional primes in all O_C(log X) dyads covering [X,(2X)^C] is O_(J,C)(X^η) for large X. At any retained p the full local primary-order loss is O_J(X) (including q=2 as before). Thus the analogue of (2) has loss theta(n)+O_J(X)=O_J(X), and the actual identity Q≡s p^(−r) gives the analogue of (7) for all true depths r at such primes.

It remains to remove physical rows with a contact at one of these few excluded primes, not merely to assert that they are uncommon as arbitrary primes. Here is a simple self-contained count. Fix one excluded p and one shift c. Sort all physical hits X≤n≤2X, n<p, with n!≡−c modp (for X large c is a p-unit). The consecutive gaps h between hits sum to at most X. Every gap h gives the ratio congruence ∏_{j=1}^h(n+j)≡1 modp at its starting row, and for fixed h the monic polynomial ∏_{j=1}^h(T+j)−1 has at most h roots in F_p. Physical starts n<p are distinct residues. Thus for any H≥1, the number of gaps of size ≤H is ≤Σ_{h≤H}h=O(H²), and the number of longer gaps is ≤X/H. Optimize H=floor(X^(1/3)) to get O(X^(2/3)) hits per excluded prime, independent of prime height. In particular the bound applies a fortiori to all actual repeated contacts, without a bound on depth. Union over O(X^η) excluded primes and the finite menu yields O(X^(2/3+η)) physical rows; choose η<ε. This proves (7). No new large sieve or analytic result enters this row transfer.

The difference between (2) and (7) matters: (2) attains the baseline theta(n) plus sublinear log defect on a dense prime bank, but that prime bank's exception is too large for this simple owner transfer. (7) permits a fixed multiple of n in the defect, via a higher lifting threshold, and in exchange applies to all actual polynomial-height owner primes and all actual depths on all but a power-saving set of original rows. Neither statement says that any actual cofactor must have smaller order than these bounds, so neither settles isolated squareowner rarity or Erdős #1102.


## 6. Explicit harmonic defect constant and actual-row exception tradeoff

The O(n) defect in (7) can be quantified much more sharply by retaining the precise local factorial exponents. Fix any integer M≥4 and put J=floor(MC)+1, so J>MC strictly. For every ε>0 with 2/3+1/M+ε<1, all but O_(C,M,c,ε)(X^(2/3+1/M+ε)) physical rows in [X,2X] have, simultaneously at every actual owner n<p≤n^C and every actual depth r,

    log ord_F(Q) ≥ log F − (H_(J−1)+o(1)) n,                 (8)

where H_k=Σ_{j=1}^k 1/j is the ordinary harmonic number. The little-oh depends only on the fixed parameters; the exceptional set and inequality are uniform over the actual primes and depths. In particular M=4 gives H_floor(4C), a constant close to 2.083 when C is just above one. Taking M large reduces the exponent of the row exceptions toward 2/3 at logarithmic cost in this coefficient.

Choose small fixed ζ∈(0,1/4) so J(1−ζ)>MC. For prime bases p in [P,2P], X≤P≤(2X)^C, and lower valuation primes q>X^(1−ζ), the product of M distinct p satisfying w_q(p)≥J is ≤(2P)^M<q^J for large X by the strict exponent margin. It lies in the q−1 root subgroup modulo q^J, so their number is ≤M q^(1/M)≤O_M(X^(1/M)). This makes no uniformity assumption on w, only the counting of products. Use this for the high-q interval, and on the lower interval X^(1/3)<q≤X^(1−ζ) use the high threshold J_low from §5 chosen so its corresponding inventory is O(X^η) with η<1/M. The pointwise small q≤X^(1/3) loss is O(X^(2/3)). Define the high-w excess weights as in §5, with cutoff J or J_low on the two respective intervals. Their sum over candidate prime bases in a dyad is O(X^(1+1/M)log X) by Mertens. For any fixed δ∈(0,ε/2), discard p where this total weight exceeds X^(1−δ). There are O(X^(1/M+δ)log X) such primes per dyad. Sum over O(log X) height dyads and transfer each discarded p to at most O(X^(2/3)) actual n via the elementary ratio-gap count in §5; choose δ small enough to absorb all logarithms in ε. Thus the asserted original-row exceptions suffice, and on every remaining actual owner the combined excess loss is O(X^(1−δ))=o(n).

The remaining capped loss at intermediate q≤X^(1−ζ) is ≤J_low theta(X^(1−ζ))=o(n), and very small q was handled pointwise. At q>X^(1−ζ)>sqrt(2X), e_q=v_q(F)=floor(n/q) (fixed c has no such prime divisor for large X), and the excess after subtracting one baseline primary factor is capped by min(e_q−1,J−2). The sum of their log weights is at most

    Σ_{j=1}^{J−2} Σ_{q≤n/(j+1)} log q
         = n Σ_{j=1}^{J−2} 1/(j+1) + o(n)
         = (H_(J−1)−1)n+o(n),

by PNT and fixed J. The factor e_q−1 is understood only for supported primes, hence nonnegative. Add the baseline theta(n)=n+o(n), the negligible 2-primary correction, and the logarithmic cofactor power-factor loss of §3. This gives (8). The estimate does not assert matching upper bound at this coefficient, since the more precise (4) already holds on most of the prime bank; the tradeoff is between sharper possible defect and coverage of actual physical rows. No generic owner excluded.


## 7. Optimized product-inventory cap, allowing more than one representative per residue

The strict requirement J>MC in §6 is unnecessary. Fix any integer M≥4 and any integer J≥2 for which

    a_* = max(1/M, C−(J−1)/M) < 1/3.                       (9)

For every ε>0 with 2/3+a_*+ε<1, outside O_(C,M,J,c,ε)(X^(2/3+a_*+ε)) physical rows, all actual polynomial-height owner cofactors (every actual r and fixed menu) satisfy

    log ord_F(Q) ≥ log F − (H_(J−1)+o(1))n.                (10)

To see this, consider the same high band q>X^(1−ζ). Products of M distinct bad prime bases satisfying w_q≥J are unique positive integers ≤(2P)^M and lie in the q−1 Teichmuller roots modulo q^J. A single residue now can be represented at most (2P)^M/q^J+1 times. Thus if B of the prime bases are bad, then

    binom(B,M) ≤ (q−1)((2P)^M/q^J+1)
                ≪_M q+ P^M/q^(J−1),
    B ≪_M q^(1/M)+ P/q^((J−1)/M).

Consequently B ≪_(C,M,J) X^(a_*+ε/4) for all high-band q, after choosing ζ sufficiently small so ζ(J−1)/M<ε/4. This bound remains valid when the second exponent C−(J−1)/M is negative, since a_*≥1/M>0. Use the same J_low as §6 to get arbitrarily small fixed-power inventory below the high band; Markov at X^(1−δ) for δ sufficiently small (e.g. δ<ε/4), sum over height dyads, and transfer exceptional p to physical original rows by the elementary O(X^(2/3)) gap count. The number of rows discarded is O(X^(2/3+a_*+ε)), as claimed. The capped-loss PNT calculation of §6 then proves (10) unchanged, because only the threshold J on the high band enters that calculation. Prime bases q in (n/2,n] contribute zero EXTRA loss (e_q=1), which is exactly respected by min(e_q−1,J−2) and the harmonic sum. All q≤n still contribute the one baseline primary loss in the lower bound.

For given C, the smallest J permitted by (9) is obtained with M=4: indeed M≥4 is necessary for 1/M<1/3, and C−1/3>0. Choose

    J=floor(4(C−1/3))+2 = floor(4C−4/3)+2.

Then a_*<1/3 strictly, including at equality boundaries of the floor expression, and the sharpened absolute defect coefficient on a density-one set of physical rows is H_(floor(4C−4/3)+1). For 1<C<13/12 this equals H_3=11/6, improving the H_4 coefficient of §6. For larger M one can trade off the row exceptional exponent against the chosen cap J by (9), without any claim the resulting coefficient is optimal among other methods. In particular this proof does not give an extra-loss cap J=3 at C just above one, since M=3 has a_*=1/3 at best and the simple physical gap transfer provides no strict power saving there. The conclusion continues to be a necessary order restriction on actual cofactors, not a generic owner exclusion.


## 8. Multiscale actual cofactor transport down to polylogarithmic factorial prefixes

A full-factorial order bound alone is not informative at a much smaller factorial modulus. The same high-order inventory admits growing lift thresholds and yields a simultaneous prefix theorem for the same genuine cofactor. This is a separate multiscale conclusion from the fixed-J sharp full-scale constant in §§6–7.

Fix C>1, A>1 and ε>0, and a finite menu of fixed nonzero shifts c. On all rows n∈[X,2X] except O_(C,A,c,ε)(X^(2/3+ε)), simultaneously for EVERY actual prime power p^r|n!+c with n<p≤n^C and EVERY integer prefix

    (log X)^A ≤ j ≤ n,

put F_j=j!/|c| and retain the SAME actual normalized cofactor Q=(n!+c)/(|c|p^r) from full row n. Then uniformly

    log ord_(F_j)(Q) ≥ log F_j − (1+o(1))j [log(log X/log j)+O_(C,A,ε)(1)].    (11)

In particular ord_(F_j)(Q)≥F_j^(1−1/A−o(1)) for all such prefixes. For every range where log j/loglog X tends to infinity, (11) has exponent 1−o(1) relative to F_j, genuinely near-maximal order at every mesoscopic factorial prefix. The exceptional original rows are independent of j and of the owner depth. This is again a necessary condition, not an exclusion.

Proof: choose a fixed α with 0<α<(1−1/A)/2. Cover all prefixes by O(log X) dyadic intervals [T,2T] with T≥(log X)^A/2 and T≤2X, and prime owner heights by O_C(log X) dyads [P,2P] with X≤P≤(2X)^C. Fix an integer M≥4 sufficiently large in terms of ε, and a small δ>0 with 1/M+δ<ε. For a given pair of dyads choose the (possibly growing) integer depth cutoff

    J=ceil(M log(2P)/(α log T))+1.

For every odd prime q∈(T^α,2T], products of M distinct prime bases in [P,2P] with w_q(p)≥J satisfy the root congruence modulo q^J, and their size is ≤(2P)^M<q^J. Thus their number is at most q−1, giving O_M(q^(1/M))=O_M(T^(1/M)) such bad prime bases. The argument is uniform in the growing J: only the exact Hensel root count q−1 is used. For q≤T^α, the elementary height loss in any physical prefix j≤n with p>n is bounded uniformly by

    O_C(log X · T^(2α)/log T)=o(T).

The little-oh is uniform across T≥(log X)^A/2, because A(1−2α)>1. The local correction at q=2 is O_C(log X)=o(T) as well. The high-q excess weight, beyond the cap J−2, is dominated by

    4T Σ_(T^α<q≤2T, q odd prime) (log q)/q · 1_(p^(q−1)≡1 mod q^J).

Its total over prime bases in the height dyad is O_M(T^(1+1/M)log T). Discard primes where it exceeds T^(1−δ). This discards O_M(T^(1/M+δ)log T) primes per scale pair. The union over all scale pairs has size O_(C,A,M)(X^(1/M+δ)log³ X). For every discarded p and every fixed c, the actual original row n!≡−c modp has O(X^(2/3)) physical hits n∈[X,2X], p>n, by §5. Choosing M,δ with slack below ε therefore removes at most O_(C,A,c,ε)(X^(2/3+ε)) original rows with any discarded actual owner; there are no restrictions on the range of j left after this union. No generic statement about exceptional prime contacts is assumed.

Fix a retained p at a retained original row and any prefix j from its scale. The remaining odd-primary loss relative to q^(e_q−1), e_q=v_q(F_j), is at most the capped sum of min(e_q−1,J−2) log q plus o(j). Since e_q≤j/(q−1), support condition e_q≥k implies q≤1+j/k. Add the baseline theta(j) and bound the cap sums by

    theta(j) + Σ_{k=2}^{J−1} theta(1+j/k)
        ≤ (1+o(1))j H_(J−1)+O(J).

Here J≪_(C,A,M) log X/log j, so j/J→∞ uniformly because j≥(log X)^A, A>1. The upper prime number theorem bound is therefore uniform for every argument 1+j/k above j/J. Also J=o(j) and H_(J−1)≤1+log(J−1)≤log(log X/log j)+O_(C,A,M)(1). This proves the bound of (11) first for ord_(F_j)(p). For the actual cofactor Q, F_j divides F_n since j≤n and |c| divides j! for j sufficiently large. Hence Q≡s p^(−r) mod F_j, and ord_(F_j)(Q)≥ord_(F_j)(p)/(2r), exactly as before. The loss log(2r)=O(log n)=o(j), proving (11). All these bounds are simultaneous in r. Dividing by log F_j∼j log j and using log j≥A loglog X gives the claimed exponent. If log j/loglog X→∞, the right hand log-defect ratio tends to zero.

The same calculation applies to EVERY positive divisor D of F_j at the same actual cofactor: its local exponents e'_q≤e_q only decrease the excess losses, and its baseline is log rad D≤theta(j). Thus the more detailed estimate

    log ord_D(Q) ≥ log D − log rad D − (1+o(1))j[log(log X/log j)+O_(C,A,ε)(1)]

holds simultaneously for D|F_j (degree-one group for D=1). The displayed bound is useful when log D is comparable to j log j; it can of course become vacuous at tiny D. This does not assert that any cofactor has the maximum local order at each prime or that its full modulus order is cyclically generating the entire unit group. The new scope is the nested actual congruence transport of near-full global primary order over all these moduli, rather than an artificial near-factorial recurrence. No unsupported fixed-shift squarefree conclusion is drawn.
