# Actual factorial cofactor orders at arbitrary subexponential owner heights, simultaneously across factorial prefixes

1 January 2027. AI-assisted partial proof. This is a direct actual-row order restriction at highly superpolynomial exterior prime owners, not an arbitrary prime-bank statement. It extends the polynomial-height reverse-Wieferich order method of the companion near-maximal cofactor order note to arbitrary growing height cutoffs with logarithm below the physical prefix length. The new variable local lift threshold counts prime bases globally up to the huge height, avoiding any loss proportional to the number of magnitude dyads. No generic square-owner rarity is implied.

## Theorem (self-adaptive height and prefix)

Fix a finite menu of nonzero integer shifts c, and ε>0 with 2/3+ε<1. For large X, outside O_(c,ε)(X^(2/3+ε)) actual physical rows n∈[X,2X], the following holds simultaneously for EVERY actual exterior prime-power divisor p^r | n!+c, p>n prime, r≥1, and EVERY integer prefix j with

    10 log p ≤ j ≤ n.

Set F_j=j!/|c| (integer for large X), s=sgn(c), and Q=(n!+c)/(|c|p^r), the genuinely normalized positive cofactor from the FULL row n. Then

    log ord_(F_j)(Q)
       ≥ j log[(j/log p) log(j/log p)] − O_(c,ε)(j).     (1)

The exceptional set is independent of the actual owner height, depth and prefix, and all constants are uniform. In particular, (1) applies at the full row to every actual owner with log p=o(n) simultaneously on that density-one row set. For example:

- If p≤exp(n^α) for fixed 0<α<1, then
      log ord_(F_n)(Q) ≥ (1−α)n log n + n loglog n − O_(c,ε,α)(n).
- If p≤exp(n/(log n)^A) with fixed A>0, then
      log ord_(F_n)(Q) ≥ A n loglog n + n logloglog n − O_(c,ε,A)(n).
- If log p=o(n) with arbitrarily slowly growing n/log p, then the order is at least exp(n log(n/log p)−O(n)), hence still superexponential in n on the per-n path. (The sharper extra loglog term is in (1).)
- At polynomial owner heights p≤n^C, (1) recovers log F_n−O_(c,ε,C)(n), and for prefixes j≫log p it works even when j/log p grows too slowly to be a fixed positive power of log X.

A more precise cutoff statement at the same retained n,p,j: put W=j/log p and let Y≈W log W with an absolute sufficiently small constant if needed. For every integer D dividing F_j, one has

    log ord_D(Q) ≥ Σ_(q≤Y prime) v_q(D) log q − O_(c,ε)(j).     (2)

This may be vacuous for a small D or one supported at larger primes, but captures high order in every actual prefix smooth submodulus at once. It is not an assertion of maximal order at each local prime. We prove (1) and (2) with an explicit auxiliary cutoff comparable to W log W.

## 1. Global reverse-Wieferich inventory with variable local depth

Fix integer M≥4, and later small δ>0, with 1/M+δ<ε. Let L≥log(2X) be a height parameter and P=exp(L). Count prime bases p in the ENTIRE interval [X,P], not separately in dyads of p. For each odd rational prime q≤4X put

    J_q = max(2, ceil(M L/log q)).

Call p bad at q when p^(q−1)≡1 mod q^J_q, equivalently w_q(p)=v_q(p^(q−1)−1)≥J_q when p≠q. If p=q the congruence is false, so it never counts. There are exactly q−1 roots of x^(q−1)=1 mod q^J_q: the q−1 nonzero residues modulo q have simple derivative and each lifts uniquely by Hensel, for even arbitrarily growing depth.

Let B_q be the number of bad PRIME bases in [X,P]. Every product of M distinct such primes also satisfies the congruence and is at most P^M≤q^J_q by construction. Such a product is a q-unit, so cannot equal q^J_q. Distinct unordered prime tuples give distinct positive integers by unique factorization, and since their sizes are below q^J_q their residues are distinct. Therefore

    binom(B_q,M)≤q−1, hence B_q≤O_M(q^(1/M)).              (3)

This includes B_q<M trivially. The result is independent of how large P is; we do not need to sieve through P or numerically enumerate any primes there. The only role of L is to set the local depth. This is a finite exact counting argument valid with growing J_q.

## 2. Weighted exception and transfer to actual original rows

For any dyadic prefix size T lying between 1 and 2X, and the above height parameter L, define for p∈[X,P] prime the nonnegative weight

    B_(L,T)(p)=4T Σ_(q≤2T, q odd prime) (log q)/q · 1_(p bad at q).

At physical prefix j∈[T,2T], with p>n≥j, its factorial valuations satisfy e_q=v_q(F_j)≤v_q(j!)≤j/(q−1)≤4T/q. Thus B_(L,T)(p) dominates the total possible q-primary loss on the bad primes, simultaneously in all such prefixes and all fixed shifts.

Sum over the ENTIRE prime-base interval of this height, using (3) and elementary Chebyshev summation:

    Σ_(p∈[X,P] prime) B_(L,T)(p)
       ≪_M T Σ_(q≤2T) log q/q^(1−1/M)
       ≪_M T^(1+1/M).

The latter bound follows by splitting q into dyadic intervals and θ(u)≪u, then summing a geometric series with ratio 2^(-1/M) (M fixed). Markov discards at most O_M(T^(1/M+δ)) primes having B_(L,T)(p)>T^(1−δ).

To make exceptions simultaneous for actual p of unknown height, take L_i=2^i log(2X), starting i=0 and ending at the first i with L_i≥2X (O(log X) choices). These are dyads in LOGARITHMIC height, not in prime magnitude. For prefix sizes take ordinary dyads T=2^k covering integers 1..2X (O(log X) choices). The union of discarded prime candidates over all (L_i,T) has size O_M(X^(1/M+δ) log²X). The count is uniform despite P_i=exp(L_i) being enormous for the highest scales.

For each discarded prime p and each fixed shift c, count actual original rows n∈[X,2X], n<p, with n!≡−c modp. For large X, c is a p-unit. Sort hits; their consecutive positive gaps sum to ≤X. A gap h gives the exact transfer congruence Π_(i=1)^h(n+i)=1 modp at its starting row. For fixed h its polynomial minus 1 is nonzero monic of degree h and has at most h roots in F_p. All physical starting rows n<p are distinct representatives. Thus consecutive gaps ≤H number O(H²); larger gaps number O(X/H). Choose H≈X^(1/3) for total O(X^(2/3)) hits, uniformly for every p regardless of height. This is the same elementary original-row transfer used in the polynomial-height order note and requires no distribution assumption.

Consequently removing every actual original row having ANY discarded owner prime at ANY depth in the fixed menu costs at most O_(M,c)(X^(2/3+1/M+δ)log² X) rows. Choose M sufficiently large and δ sufficiently small in terms of ε so 1/M+δ<ε with slack; absorb logarithms. On the remaining rows, all actual owner primes that lie in a selected height scale obey EVERY appropriate prefix weight bound. This is why the final exception is an actual physical row exception rather than a generic prime proportion.

## 3. Local orders at the retained actual owner

Fix now such a retained n and actual p^r, and prefix j with 10 log p≤j≤n. In particular log p≤n/10≤X/5, so choose the least L_i≥log p; it exists and satisfies

    log p ≤ L=L_i ≤2 log p.

The first scale obeys the last bound because p≥X and log(2X)≤2logX. Choose T among the prefix dyads with T≤j≤2T. Retention ensures B_(L,T)(p)≤T^(1−δ)≤j.

For every odd q≤j supported by F_j, ordinary LTE gives exact q-primary exponent of ord_(q^e_q)(p) equal to max(0,e_q−w_q(p)), where e_q=v_q(F_j) and w_q(p)=v_q(p^(q−1)−1). Indeed ord_q(p)|q−1 is q-prime and lifting its order q-adically has the stated exponent because its exponent quotient inside q−1 is also a q-unit. The distinct q-primary factors for all local q divide the full order modulo F_j by CRT, and their product divides it because their bases q are distinct. The same holds for any divisor D of F_j with e'_q=v_q(D)≤e_q.

Let V=j/L≥5 and choose

    Y=floor(V log V).

This is ≥2 and ≤j for large X, since log V≤log(2X)≤L. Also Y is comparable with W log W for W=j/log p≥10, since V∈[W/2,W], and the floor loses only an absolute factor. Thus log Y=log(W log W)+O(1).

Restrict the q-primary product to odd primes q≤Y. At a good q (w_q<J_q), the loss from exponent e_q is ≤J_q; at a bad q it is bounded by e_q. Therefore

    log ord_(F_j)(p)
       ≥ Σ_(q≤Y odd) e_q log q
            − Σ_(q≤Y odd) J_q log q − B_(L,T)(p).       (4)

The same inequality with e'_q in the first term holds for ord_D(p); if some e'_q=0 the subtraction of J_q remains a harmless overestimate. Since J_q log q≤M L+2log q, Chebyshev π(Y)≪Y/log Y and θ(Y)≪Y give

    Σ_(q≤Y) J_q log q ≪_M Lπ(Y)+θ(Y) ≪_M j.

Indeed Y≤V log V, log Y comparable to log V, and L V=j. Total bad excess ≤j. No separate bound at q=2 is needed because we simply omit its order contribution; its possible factorial valuation weight is O(j), absorbed. This works even when log p is near j/10; in that case the order lower bound may be weak or vacuous but remains valid.

## 4. Factorial mass in this adaptive bank

Elementary Legendre with its floor truncation gives

    v_q(j!) = j/(q−1) + O(log j/log q)

uniformly for q≤j. To verify the uniform error, at most floor(log j/log q) nonzero floor terms each differ by less than one from j/q^k; the infinite tail after that last term is <q/(q−1)≤2. Hence summed error over q≤Y is O(π(Y)log j)=O(j), using Y≤j and Chebyshev π(j)≪j/log j.

Also the elementary log-factorial identity at K=floor(Y) and the same floor estimate give

    Σ_(q≤Y) log q/(q−1)= log(K!)/K + O(π(K)log K/K)
                        = log Y+O(1).

This is a self-contained Mertens-type estimate and needs no PNT in varying progressions. Removing q=2 costs j log2+O(log j)=O(j), and the fixed normalization |c| removes at most log|c|. Consequently

    Σ_(q≤Y odd) v_q(F_j)log q ≥ j log Y−O_c(j).        (5)

Substitution into (4) gives log ord_(F_j)(p)≥j log(W log W)−O_(M,c)(j). For an arbitrary divisor D, the same inequality with Σ_(q≤Y)v_q(D)logq in place of j log Y follows; omitting q=2 costs at most O(j) since D|F_j. The cutoff Y is the explicit adaptive value above, comparable to W log W.

## 5. Transport through the genuine factorial cofactor

For large n and j≥10 logp>10logX, |c| divides each factorial j!,n!, and F_j|F_n. Because p>n>|c|, divisibility p^r|n!+c gives the positive integral Q=(n!+c)/(|c|p^r) and exact relation

    p^r Q=F_n+s, so Q≡s p^(−r) mod F_j

with s=±1. The same congruence holds modulo every D|F_j. In a finite unit group ord(x^r)≥ord(x)/r, and multiplication by s of order ≤2 can decrease order by a factor at most 2 (since x=s(sx) and ord(x) divides lcm(2,ord(sx))). Hence ord(Q)≥ord(p)/(2r) in each such modulus. Since r log p≤log(n!+c)=O(nlog n) and p>n, r=O(n), so log(2r)=O(log n)=O(j) under the prefix restriction. Equations (1) and (2) follow simultaneously for all depths and divisors. For D=1 use the trivial unit group of order one.

Finally the displayed examples follow by the monotonicity of W log W for W≥10: at full j=n and log p≤n^α, W≥n^(1−α), hence log(W log W)≥(1−α)log n+loglog n+log(1−α). At log p≤n/(log n)^A use W≥(log n)^A. When p≤n^C, log(WlogW)≥log n−O_C(1), matching the polynomial-height full-scale order lower bound. When W→∞ arbitrarily slowly the leading j log W eventually dominates the O(j) error.

The distinction from the companion polynomial-height prefix theorem is the global moving cutoff J_q depending on q and log height, so the prime exception inventory remains O(q^(1/M)) even up to exp(o(n)) or exp(Θ(n)) candidate heights; the order bound is self-adaptive in the actual p and all prefixes j≥10 log p. This is a generic actual-quotient necessary condition in the entire height region, not a proof that such owners are absent. In particular nothing prevents a genuine cofactor from having this very large order. No original fixed-shift closure claimed.
