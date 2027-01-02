# Explicit harmonic defect for actual joint rational-owner orders

2 January 2027. Sharpening the global high-loss rank/pivot theorem, especially for bounded aggregate logarithmic height. Keeps arbitrary supports and arbitrary distinct retained physical rows. The main point is separate numerator/denominator height scales and a negligible weighted exceptional loss. Necessary order restriction only.

## Statement

Fix a finite menu of nonzero signed shifts c and L_0=lcm |c|. Fix epsilon>0 and an integer M>=2 with 1/M<epsilon. Fix any kappa>0. Outside O_(c,epsilon,M,kappa)(X^(2/3+epsilon)) physical rows n in [X,2X], for any reduced positive rational a=A/B!=1 whose prime constituents genuinely divide n_p!+c_p for retained rows n_p and satisfy p>n_p, suppose

    h=log(AB)<=kappa log X.

The retained source rows may differ arbitrarily. For every integer common prefix j<=min n_p with j comparable to X (more precisely j>=delta X for any fixed delta>0), write F_j=j!/L_0. Then uniformly

    log ord_(F_j)(a) >= log F_j - (H_L+o(1)) j,             (1)

where L=floor(M kappa)+1 and H_L=sum_(r=1)^L 1/r is the harmonic number. The o(1) is uniform given all fixed parameters including delta. There is no separate exponent/support constraint other than the exact reduced height. A sign multiplier costs O(1). The same for signed cofactor monomials after net cancellation and with a common prefix of all genuine source rows. If kappa<1 the candidate family is empty; otherwise the result applies. One can use h<=kappa log n for any dyad n since this is h<=(kappa+o(1))log X and the constant L below is unchanged.

## Proof

We spell out the changes to the global high-loss rank argument. Let the numerator and denominator have independent bounds A<=exp(U), B<=exp(V), with U,V>=0 (not both zero). Cover all nonzero log sizes by geometric scales starting at log X, ratio 1+1/loglog X, through the first >=2X. Include the zero bound separately, since A=1 or B=1 is permitted. There are O(log X loglog X) scales for each bound, and all nonzero sizes are at least log X because every constituent p>X. Thus for any actual candidate choose a bound pair with

    U+V <= (1+o(1))h,

and use prefix dyadic scales T<=j<2T. There are X^o(1) combinations total.

For each pair and odd q define G=M(U+V)+log 2 and J_q=max(2,ceil(G/logq)+1). Take all nontrivial reduced positive rational candidates within the bounds, all constituent primes >X, and the local bad family A_q with q-unit numerator/denominator and a^(q−1)=1 mod q^J_q. If d independent signed exponent vectors are chosen from A_q, products of M distinct basis rationals are distinct. Their numerators are <=exp(MU) and denominators <=exp(MV), even before cancellation. Their nonzero cross-differences are <=2 exp(M(U+V))<q^J_q, so they have distinct residues, all among q−1 roots by Hensel. Therefore the local bad rank is <=M q^(1/M), including d<M.

For each scale define W(a)=4T sum_(q<=2T, odd) logq/q 1_(a in A_q). Let B be global-bad candidates with W(a)>T/log X. A basis of the span of B consists of global-bad candidates, and its members lying in any A_q are independent, so their number is <=M q^(1/M). Summing W over this basis gives

    dim(span B) * T/log X <= 4T M sum_(q<=2T) q^(1/M) logq/q
                           <= T X^(1/M+o(1)).

Hence dim(span B)<=X^(1/M+o(1)). Choose an injective coordinate projection on this span (nonsingular column minor of a row basis matrix); its coordinate prime set E hits every global-bad candidate. Union these sets over all X^o(1) scales. Discard every physical original row where an E constituent is an actual exterior factor of any fixed shifted factorial. For each fixed p and shift c, at most O(X^(2/3)) such rows occur by the elementary factorial gap polynomial count: each gap g<=K has at most g starts, larger gaps at most X/K, take K=ceil X^(1/3). Thus the exceptional row count is O(X^(2/3+1/M+o(1))), within the claim. A rational from arbitrary retained rows avoids all pivot coordinates, so W(a)<=T/log X=o(j).

For the chosen actual rational let e_q=v_q(F_j), w_q=v_q(a^(q−1)−1) at odd q. LTE gives exact q-primary local order exponent max(0,e_q−w_q). The total lost log weight relative to log F_j is bounded by the sum of local min(e_q,w_q)logq, since distinct primary powers multiply into a divisor of global order. For bad q, the full log loss is at most W(a)=o(j), using e_q<=j/(q−1)<=4T/q. At 2, LTE on a^2 gives lower bound on 2-primary order exponent max(0,e_2−v_2(a^2−1)); the loss log-weight is <=log |A^2−B^2|<=2h=O(log X)=o(j), since positive A/B!=1 and the denominator is odd. (If e_2=0 there is no loss.)

For nonbad odd q<=X^alpha, with alpha<1 fixed, we have w_q<J_q and J_q logq<=G+2logq=O(log X). Hence all such capped losses total O(X^alpha log X)=o(j). Choose alpha in (1/2,1) sufficiently close to 1 that M kappa/alpha<L (possible since L>M kappa even when M kappa is integer). For all q>X^alpha at sufficiently large X,

    G/logq <= (M kappa+o(1))/alpha < L.

Thus nonbad w_q<J_q implies w_q<=max(1,ceil(G/logq))<=L. As q²>j for q>X^alpha and large X, e_q<=floor(j/q). The sum of these losses is consequently at most

    sum_(q<=j) min(floor(j/q),L)log q
      = sum_(r=1)^L theta(j/r)
      = (H_L+o(1))j

by the prime number theorem (L fixed and j>=delta X). Add the o(j) contributions from bad q, low q, and 2. This gives the asserted lower bound (1) uniformly. The finite lcm only decreases local e_q; every relevant j is large enough that L_0|j!.

The signed actual cofactor reduction follows from p^r Q=n_p!/|c_p|+sgn(c_p), so modulo F_j each cofactor equals a sign times p^(-r). Net exact rational height applies regardless of preliminary cancellation. A sign costs at most factor two in order because (-a)^2=a^2.

## Scope

The earlier adaptive theorem already implies an O(j) defect when h=O(log X) and j comparable to X. Here the independent numerator/denominator scales and negligible global bad loss make its constant explicit as H_(floor(M kappa)+1). For general h the same separate height scale construction can replace 2MH_0 by M(U+V) in the adaptive cutoff, without changing the exponent statement; this is a constant improvement, not an additional unrestricted owner exclusion.
