# Exact local multiplicative independence and Hall matchings of actual simple factorial cofactors

*AI-assisted research note, internally checked, 27 December 2026.* Unconditional structural theorem for actual shifted factorial cofactor profiles, independent of reciprocal transfer and named global height inputs. No unrestricted singleton-square exclusion or squarefree infinitude.

Fix nonzero integer b and f∈Z[T] nonzero (constant f includes fixed rational shifts after clearing b). Set S_n=|b n!+f(n)| for all sufficiently large n; unit shift s=±1 is the main case. In a short physical block I=[X,X+H], with X a large positive integer and H>=1, consider any selected actual rows n where

    S_n = W_n T_n,   W_n,T_n positive integers,
    log W_n <= W_X,

and T_n is squarefree. For distinct-simple-prime conclusions take W_n to contain the FULL repeated-prime-power part, and optionally any additional simple primes one wants to omit (e.g. every simple q<=Y); then every prime dividing T_n has exact valuation one in S_n. The proof of independence itself uses no squarefree condition; it enters the entropy bounds. A genuine singleton p² owner with p<=X^C has W_n=p² and log W_n=O(log X).

Let integer L>=1 satisfy

    L=o(X),   L(H+1)(log(2X+2H)+W_X)=o(X log X),   H<=X.     (1)

All asymptotic statements uniform over selected rows, provided these fixed block bounds hold.

## 1. Exact bounded-height multiplicative independence of adjacent cofactor ratios, with anchor

Order any nonempty subset of m selected rows as n_1<...<n_m. For integer coefficients u=(u_0,...,u_(m-1)) in [0,L]^m consider the positive rational product

    P(u) = T_(n_1)^u_0 * prod_{i=1}^{m-1}(T_(n_(i+1))/T_(n_i))^u_i.

Then all (L+1)^m such products are distinct.

Proof: if two products equal, write d_i for the differences of the corresponding exponents (|d_i|<=L) and expand the quotient as prod_{i=1}^m T_(n_i)^e_i. For m>=2,

    e_1=d_0-d_1, e_i=d_(i-1)-d_i (2<=i<m), e_m=d_(m-1),

and for m=1 use e_1=d_0. Thus |e_i|<=2L, sum e_i=d_0, and the map d→e is invertible over integers by back substitution. Write U_n=1+f(n)/(b n!), positive for large n. Exactly

    T_n = |b| n! U_n / W_n.

Taking real logarithms of the relation yields

    0 = d_0 log(|b| n_1!)
        + sum_{i=1}^{m-1} d_i log(n_(i+1)!/n_i!)
        - sum_{i=1}^m e_i log W_(n_i)
        + sum_{i=1}^m e_i log U_(n_i).                  (2)

The factorial ratios telescope in size; their weighted sum of absolute logs is <= L H log(X+H). The W sum has absolute size <=2L m W_X, and log U_n=O_f,b(X^d/X!) uniformly (d=deg f, H<=X). The total of the latter three terms is o(X log X) by (1), while if integer d_0 neq 0 then its main term has absolute size >=(1-o(1))X log X by Stirling. Thus d_0=0.

Now isolate the near-one quotient exactly:

    Q=prod U_(n_i)^e_i
      = [prod W_(n_i)^e_i] *
        [prod_{i=1}^{m-1}(n_i!/n_(i+1)!)^d_i].          (3)

For positive rationals, logarithmic height h(a/b)=log max(a,b) after reduction obeys h(AB)<=h(A)+h(B), h(A^k)=|k|h(A). Therefore numerator and denominator of the rational Q in lowest terms each have log height <=2L m W_X+L H log(X+H)=o(X log X). On the other hand |log Q|<=O_{b,f}(L m X^d/X!)=exp(-X log X+O_f(X)), using L=o(X), H<=X. For large X, |Q-1|<=2|log Q|. If Q neq 1, its reduced denominator yields |Q-1|>=exp(-o(X log X)), contradiction. Hence Q=1.

Finally the exact logarithmic relation among U_n is impossible with nonzero e at these heights: for r=min index with e_r neq 0, f(r) neq 0, and for all j>=r in the block,

    |log U_(j+1)|/|log U_j| <= (1+O_f,b(1/X))/(j+1)
                               <= (1+o(1))/X.

This follows by the leading term of the fixed polynomial f, |f(j+1)/f(j)|=1+O_f(1/j), and log(1+z)=z(1+O(|z|)) for real z near zero, of either sign. Thus sum of later absolute log terms with |e_j|<=2L is at most |log U_r| * 2L * [(1+o(1))/X]/[1-(1+o(1))/X]=o(|log U_r|). The first term has modulus >=|log U_r| since integer e_r nonzero, impossible. Therefore e=0 and d=0. This proves injectivity. The adjacent-ratio telescoping is important: it costs LH log X, not LH² log X even if selected rows have gaps.

## 2. Rank and Hall deficiency of the actual simple-prime supports

For a subset of m rows as above, let P be the union of prime divisors of their squarefree T_n, d_P=|P|, and k_q the number of those rows divisible by q (1<=k_q<=m). Write a_i(q)=v_q(T_(n_i))∈{0,1}. The q-valuation of P(u) equals

    u_0 a_1(q)+sum_{i=1}^{m-1} u_i [a_(i+1)(q)-a_i(q)].

Its interval of possible integers has width at most L[a_1(q)+sum |a_(i+1)-a_i|]<=2L k_q, because each index with a_i=1 can contribute to at most two adjacent boundaries (and initial contribution is included by treating a_0=0). Thus by injectivity,

    (L+1)^m <= prod_{q∈P} (2L k_q+1).                  (4)

Stronger, if r is the rational rank of the prime incidence matrix (a_i(q)) with columns rows n_i and row coordinates q, projection onto some r linearly independent coordinate rows determines all coordinates. The anchor/ratio exponents map invertibly to column coefficients; equality in the selected r coordinates would imply equality of all valuations, hence equality of products, hence equality of u. Therefore (4) holds also with the product over those r selected primes. In particular

    r <= d_P,
    r >= m log(L+1)/log(2L m+1).                      (5)

Weighted entropy refinement: for any chosen independent coordinate basis B of size r, and also for B=P with d_P replacing r, one has

    m log(L+1) <= |B| log(2L+1) + sum_{q∈B}log k_q.    (6)

This detects primes appearing on many rows as the only possible entropy loss. In unit shifts, two distinct actual rows with same q|T (hence q|S) at distance h obey q|prod_{j=1}^h(n+j)-1. Thus gaps h>=log q/log(X+H), so k_q<=1+H log(X+H)/log q. For general fixed polynomial, q divides D f(n)-f(n+h), nonzero at large n, log size <=h log(X+H)+O_f(log X); hence h>=log q/log(X+H)-O_f(1). When q≥exp(X^theta), fixed theta>0, this gives k_q<=1+O_f(H log X/X^theta). For any prime interval one may insert these occurrence bounds directly in (4)/(6). In particular if all retained primes exceed exp(X^theta), and H=X^alpha, L=X^beta, the denominator log in (5) can be replaced by (beta+max(alpha-theta,0)+o(1))log X. This weighted entropy refinement needs the corresponding W bound for omitted primes; no density assertion at exponential floor is made.

For exact Hall statement, let M be the number of profile rows in the block and construct bipartite graph from these M rows to their simple primes in T_n. Every nonempty subset S of m rows satisfies (5) since (1) is uniform; in particular its neighbor count d_P >= lambda m where

    lambda = log(L+1)/log(2L(H+1)+1).

The Hall deficiency max_S(m-d_P) is an integer at most floor((1-lambda)M). Add that many dummy right vertices joined to every row, apply Hall's theorem to match all rows, then delete dummy matches. A single injective assignment of distinct exact-once primes covers at least M−floor((1-lambda)M) profile rows in each such block. This is a local matching, not a global assignment across different blocks.

For H=X^alpha, log W_n<=X^gamma, L=floor X^beta with alpha,beta>0, gamma>=0, alpha+beta+gamma<1, condition (1) holds (the gamma=0 case with polynomial W_n also works since log W_n=O(log X)). Then lambda=beta/(beta+alpha)+o(1), and (5) yields that same lower fraction of full rational rank in every subset. As alpha is chosen small compared to beta, this fraction is arbitrarily close to 1. Unlike the earlier independent T_n products, there is no requirement beta+2alpha<1, thanks to telescoping adjacent ratios.

For blocks of length H with H log(2H)=o(log X), choose any fixed admissible beta>0. From (5),

    m-r <= m log(2m+1)/log(L+1)=o(1)

uniformly m<=H+1. Since r is an integer <=m, full rational rank r=m and full Hall matching follow for every subset. In fact H<=c log X/loglog X suffices for fixed c<beta: the displayed bound has limsup at most c/beta<1. Thus these actual simple cofactors in all such short blocks are multiplicatively independent over all integer exponents, not merely bounded ones (full rational rank), and each row admits a distinct simple prime. For polynomial W, beta may be any fixed value below 1, so c<1. For log W<=X^gamma, gamma<1 fixed, c<1-gamma is possible.

## 3. Polynomial-height singleton and large-simple-prime application

For actual singleton exact-depth-two rows p_n²|S_n with no other repeated primes and p_n<=X^C, choose W_n=p_n². Then log W_n=O_C(log X), so the above applies to every subset of such profile rows in each block, without any density assertion that the profile itself holds. In particular in blocks of length c log X/loglog X (fixed c<1) these simple cofactors have FULL multiplicative rank and admit a simultaneous matching to distinct simple prime factors. This is actual squarefactor information independent of ordinary-prime matching.

To make the assigned primes large, fix 1<a<3/2, choose Y=(2X)^a and W_n=(full repeated prime-power part)*prod_{q<=Y, v_q(S_n)=1}q. The [elementary published small-factor mass theorem](factorial-truncated-prime-power-mass-and-transfer.md) gives total ordinary logarithmic mass for base primes <=Y over n∈[X,2X] of O_{b,f}(X Y^(2/3)log^(1/3)X+Y+XlogX). Thus for every fixed gamma>2a/3 with gamma<1, all but o(X) of these ambient rows have low simple-factor log mass O(X^gamma) by Markov; for example exceptional count O(X^(1+2a/3-gamma)log^(1/3)X) plus lower-order terms. On these ambient good rows that also have a polynomial-height singleton owner (or more generally full repeated log mass O(X^gamma)), log W_n=O(X^gamma), and T_n consists exactly of simple primes above Y>=n^a. Constants in W bound are harmless in (1).

Now apply the LOCAL theorem to every block inside [X,2X], considering only selected good profile rows in that block. For alpha+beta+gamma<1, the same local rank/matching fraction beta/(beta+alpha) holds for distinct exact-once primes >n^a. In blocks of length c log X/loglog X, c<1-gamma, obtain FULL rank and matching to distinct such large simple primes for every subset of good profile rows. The density-one statement is about the low-factor-mass exceptional set in the ambient dyad; it does not say the singleton owner profile has positive density or that most rows in every particular short block satisfy it.

## Provenance and scope

Convariance's Dec 2026 theorem (https://hexagonmath.org/pdf/2612.01395v1, Proposition 3.2/Lemma 4.1) uses multiplicative independence of near-one full ratios 1+f(n)/n! on a density-one retained large index set and counts prime valuation vectors for ordinary-prime matching. Here the distinct products are of ACTUAL SIMPLE cofactors, with repeated and unwanted factors removed. The short block anchor+ratio telescoping and exact small rational height of the remaining repeated parts allow near-one independence with elementary first-term dominance, without a separate phase/Taylor-order argument. Weighted squarefree-incidence entropy and Hall yield local matching for exact-once primes, not merely ordinary factors. No use of Convariance's proof is required.

These local matchings can reuse primes in different blocks; no global matching or squarefree-infinitude claim. Full rational rank of simple cofactors does not mean independence modulo squares and does not prohibit each selected row from having its own unrelated repeated prime. The structural hypothesis log W=o(X) is essential to the short near-one height argument; it is satisfied by polynomial-height singleton owners but not established for all actual owners.
