# Joint local-root inventory: actual factorial cofactor orders through exponential and n loglog n owner heights

1 January 2027. AI-assisted partial proof. This is a second generic high-tail necessary order restriction, complementary to the adaptive prefix theorem factorial-actual-cofactor-high-tail-adaptive-prefix-order.md. Rather than bounding each local Wieferich depth separately, it uses a product modulus recording *joint* large local primary loss on a small growing prime bank. That makes it informative even when log p is comparable to n or much larger. It is an unconditional original-row density statement for arbitrary actual owners, not an exclusion of them.

## Theorem (global joint loss and actual owner cofactor)

Fix a finite menu of fixed nonzero integer shifts c and ε>0 with 2/3+ε<1. There is a fixed small η=η_ε>0 such that, on all original rows n∈[X,2X] except O_(c,ε)(X^(2/3+ε)) of them, simultaneously for EVERY actual exterior prime-power divisor p^r|n!+c with p>n and r≥1, the following holds.

Put F=n!/|c|, s=sgn(c), Q=(n!+c)/(|c|p^r). For each odd prime q≤η log X let w_q(p)=v_q(p^(q−1)−1); at q=2 put w_2(p)=v_2(p²−1). Then

    Σ_(q≤η log X prime) min(v_q(F),w_q(p)) log q
         ≤ log p + O_ε(n),                              (1)

and in particular

    log ord_F(Q) ≥ n loglog n − log p − O_(c,ε)(n).       (2)

This is uniform even in arbitrary actual prime height; all p satisfying p^r|n!+c automatically have log p=O(Xlog X). In particular for any fixed κ>0 and all actual owners p≤exp(κ n), the order is at least exp(nloglog n−O_(c,ε,κ)(n)), and for any fixed δ>0 it is at least exp((δ−o(1))nloglog n) at all actual owner heights p≤exp((1−δ)nloglog n). Earlier adaptive prefix analysis was nontrivial for j/log p→∞; (2) reaches logarithms comparable to nloglog n by using only the small growing joint bank. Neither says such owners cannot occur.

In fact the same retained original rows satisfy, for EVERY integer j≤n sufficiently large for |c| to divide j!, and EVERY divisor D|j!/|c|,

    log ord_D(Q) ≥ Σ_(q≤η log X prime) v_q(D)log q − log p − O_ε(n)

(with a harmless fixed-menu constant). Here the n-scale error means tiny prefixes may yield a vacuous statement; the useful full-row result (2) is the main scope.

## 1. Coarsened joint local-depth profiles

Write Y=floor(η log X) and use all rational primes q≤Y, including 2. For large X these are all below n and all actual p are units at q. For every such q let E_q=v_q(floor(2X)!), universal cap independent of the actual row and shift. Define K0=floor(loglog X)≥2, and integer grid step

    d_q=max(1,floor(E_q/K0)).

For large X, uniformly q≤Y, E_q≫X/log X≫K0 (indeed floor(2X/q) is a lower bound), so d_q between E_q/(2K0) and E_q/K0. For any prime base p>X define w_q as above (for odd q=p never occurs because q≤Y<X). Put

    b_q(p)=min(E_q,w_q(p)),   a_q(p)=d_q floor(b_q(p)/d_q).

These are nonnegative integer depths, rounded down. The total rounding error is uniformly

    Σ_(q≤Y) (b_q−a_q)log q
       ≤ (1/K0) Σ_(q≤Y) E_q log q
       ≪ X log Y/K0 = O_η(X).                           (3)

The elementary bound on the partial factorial mass used here follows from E_q≤2X/(q−1) and Σ_(q≤Y) log q/(q−1)=log Y+O(1). For completeness this last estimate follows from the log(floor Y)! identity and Legendre floor error O(π(Y)log Y)=O(Y) by Chebyshev, as checked in the adaptive prefix note §4.

At each q, a_q has at most 2K0+1 possible values. Thus the number of all possible coarsened profiles is at most

    (2K0+1)^π(Y) = exp(O(η log X logloglog X/loglog X))
                 = X^o(1),

using Chebyshev π(Y)≪Y/log Y. All implied constants here are fixed once ε,η are chosen. Profiles need not be genuinely attainable; counting all of them is harmless.

Associate to each profile a the integer modulus R(a)=Π_(q≤Y)q^(a_q). If p has that profile, then at every q with a_q>0 its reduction modulo q^(a_q) satisfies p^(q−1)=1 (q odd) or p²=1 (q=2). CRT gives a root set modulo R(a) of size at most

    4 Π_(q≤Y odd, a_q>0)(q−1) ≤ 4 exp(theta(Y)).

The odd factor has exactly q−1 roots, independent of a_q, because the nonzero mod-q roots lift simply. At q=2, x²=1 mod 2^a has at most four roots at any positive a: for a≥3 the consecutive even factors x−1,x+1 have one valuation exactly one and hence the other must be ≥a−1, giving the four congruence classes; a=1,2 are trivial. At a_q=0 there is no restriction. In particular if R(a)>P, there are at most 4 exp(theta(Y)) INTEGER p in [1,P] at those roots, since the representatives in that length interval are distinct modulo R. No prime distribution or product tuple argument is needed for this joint version: one takes the entire joint root modulus larger than the height.

Choose η small enough from the absolute Chebyshev bound theta(Y)≤C0 Y that C0 η<ε/4, decreasing η further if desired. Then the count per large profile is ≤X^(ε/4+o(1)), and union over all rounded profiles remains ≤X^(ε/4+o(1)) integer bases p, for any bound P, however large (we later use only prime bases).

## 2. Height adaptivity, uniformly over all possible actual primes

Take height limits P_k=exp(kX), for k=1,...,K_max with K_max=ceil(10 log(2X)). Every actual p with p^r|n!+c and n≤2X has log p≤log(n!+c)≤O(Xlog X)≤K_max X for large X, so is contained in one such scale. For each k discard every prime p∈[X,P_k] whose rounded profile modulus R(a(p)) exceeds P_k. The count from §1 is ≤X^(ε/4+o(1)) per k, and union over O(log X) k costs still ≤X^(ε/4+o(1)) (less than X^(ε/2) eventually).

At any nondiscarded p up to this full height, choose k minimal with p≤P_k. By its survival R(a(p))≤P_k, so

    Σ_(q≤Y) a_q(p)log q = log R(a(p))
           ≤ log P_k ≤ log p+X.

Together with (3) this gives

    Σ_(q≤Y) min(E_q,w_q(p)) log q ≤ log p+O_η(X).       (4)

No assertion about hypothetical p>the chosen height union is needed, and no use of a height scale per dyad of prime magnitudes. The number of additive log-height scales is just O(log X).

## 3. Transfer exceptions to literal original factorial rows

For each excluded prime p and each fixed shift c, the number of n∈[X,2X], n<p satisfying n!≡−c mod p is O(X^(2/3)) uniformly in p. Here is the same elementary argument as in the previous actual cofactor order work. For large X the shift is a p-unit. Sort the hit rows, whose consecutive positive gaps sum ≤X. A gap h between them implies Π_(i=1)^h(n+i)−1≡0 modp; this is a nonzero monic degree h polynomial. Physical starting rows are pairwise distinct residues because n<p, so for fixed h at most h gaps. Short gaps h≤H contribute O(H²), longer contribute O(X/H); choose H≈X^(1/3). Adding the first hit gives the stated bound. It covers all true square or higher hits by reduction.

The union over discarded primes and the finite shift menu therefore removes at most O_(c,ε)(X^(2/3+ε)) physical original rows. At every other original row, every actual owner prime (every depth) is nondiscarded. Since v_q(F)≤E_q, inequality (4) gives (1). It also holds with v_q(D) in place of v_q(F) for any divisor D of F, as decreasing cap decreases the sum. This is a genuinely actual-row statement, not merely a rarity estimate for prime bases.

## 4. Turn local loss into genuine cofactor order

For each odd q in the support of any modulus D|F, LTE gives the q-primary part of the order of p modulo q^(e_q), e_q=v_q(D), with exponent max(0,e_q−w_q(p)). At q=2, since p is odd, the order of p² modulo 2^e is exactly 2^max(0,e−w_2), by ordinary 2-adic LTE applied to p²≡1 mod 8. Thus the order of p has at least that 2-primary factor. Multiplying the distinct supported local primary factors via CRT gives

    log ord_D(p)
       ≥ Σ_(q≤Y prime) [e_q−min(e_q,w_q(p))]log q
       ≥ Σ_(q≤Y prime) e_q log q − log p − O_η(X).      (5)

This also covers D=1 with trivial order. The actual normalized cofactor satisfies Q≡s p^(−r) mod F, from p^r Q=F+s. Therefore mod every D|F its order is at least ord_D(p)/(2r), using the elementary finite-group powering order identity and the sign of order at most two. For any genuine owner r=O(n) because p>n and r log p≤log(n!+c). The additional logarithmic loss is O(log n), absorbed into O(n).

For D=F, Legendre floor estimate summed over q≤Y gives

    Σ_(q≤Y) v_q(F)log q
        = n Σ_(q≤Y) log q/(q−1) + O(π(Y)log n+log|c|)
        = n log Y + O_c(n)
        = n loglog n + O_(c,η)(n),

using n∈[X,2X] and the elementary factorial identity already noted after (3). This proves (2). If j!/|c| integer for j≤n it divides F, and any divisor D of it is included in (5); this proves the stated prefix/divisor form.

The key saving relative to single-prime root inventories is that the TOTAL joint capped local loss has to fit roughly log p, not an independent log p per small q. The growing bank has product X^(small fixed exponent), and coarse rounding has only X^o profile cost with O(n) error, which is why the original row transfer still has a power-saving exception. For p≤exp((1−δ)nloglog n), (2) forces a genuinely huge order even though earlier adaptive log-height formula becomes vacuous when log p≫n. Nothing forbids a genuine cofactor from having this order, and no unrestricted fixed-shift owner exclusion follows.
