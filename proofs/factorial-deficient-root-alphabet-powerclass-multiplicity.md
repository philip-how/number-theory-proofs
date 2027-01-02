# Deficient local root alphabet: bounded dyadic multiplicity for rational normalized powerclasses of all fixed degrees ≥3

2 January 2027. AI-assisted proof note. A strengthening of the pointwise/short-block root-code theorem. The genuinely new feature relative to the repository's earlier factorial-growing-normalization-kernel-field-recurrence.md (which already obtained bounded dyadic multiplicity in various fixed degrees) is a uniform elementary Gram proof for ALL r≥3 including quartic r=4, and its direct extension to rational normalizations with log Z=o(X log X). We make no novelty claim for degrees and height ranges already covered.

## Theorem

Fix integer r≥3 and sign σ∈{−1,+1}. Let X be large, Z≥1 with log Z=o(X log X). Consider arbitrary labels X≤n≤2X and positive integers c≤Z, not necessarily divisors of n!, with positive rational normalized values

    n!/c+σ = d u^r,

where d≥1 is a FIXED r-free positive integer (allowed to vary with X), u a positive rational. Here r-free means every prime exponent of d is between 0 and r−1; this is the canonical representative of a rational positive number modulo rational rth powers. Then there are O_r(1) DISTINCT normalized values in this entire dyadic interval, uniformly in d and the labels (as X→∞ with the displayed height condition). If Z≤X^A for fixed A, there are O_(r,A)(1) labels in total, since duplicate normalized values have bounded row span. In the larger height range there are O_r(1+log Z/log X) labels. No equality between different d is required or asserted.

In particular for r=4 this strengthens the earlier logarithmic dyadic result to a bounded one. For fixed c and d, summing dyads gives O_r(log X) occurrences up to X in every r≥3. No corresponding O(1) claim for r=2 is made; the separate short-block sign alignment proof gives log²X there.

## 1. Common block, good local labels, and rational denominator loss

Take a proportional block [N,N+H] within the dyadic interval, with H≤κ_r X for a sufficiently small constant κ_r>0 to be chosen. Put W=log N!, W_+=log((N+H)!), and common weights w_q=v_q(N!) log q for q<=N.

Choose one label per distinct positive u-value, so the differences of any signed representatives (we will not need sign flips here) are nonzero. At a prime q<=N call index i good if a_i(q)=v_q(n_i!)−v_q(c_i)>0; otherwise it is bad. For every good i the normalized value is a q-unit because n_i!/c_i has positive valuation. Thus v_q(d)+r v_q(u_i)=0, and the canonical r-free property forces both valuations zero. At each q choose a good reference maximizing a_i(q) among good indices when any exist. Then for every good i,

    (u_i/u_ref)^r ≡1 mod q^a_i(q).

For odd q use its unique Teichmüller label among the g_q=gcd(r,q−1) roots of unity of order dividing r and q−1. The standard LTE for the principal-unit part gives agreement with that label modulo q^max(0,a_i(q)−v_q(r)). At q=2 assign signs ± for even r, unique label for odd r, with the same depth loss v_2(r) by 2-adic LTE. We do not align signs here. At bad indices assign an arbitrary label from this SAME local alphabet (if no good indices, use an arbitrary one). In particular for odd q≡−1 mod r the entire alphabet, including all bad indices, has size at most g=gcd(r,2)<r.

For two indices i,j whose labels match at q, their difference is divisible in the q-adic sense at least to

    max(0,v_q(N!)−max(v_q(c_i),v_q(c_j))−v_q(r))

if both good. If either is bad, this displayed exponent is zero, since v_q(c_i) or v_q(c_j) is ≥v_q(n_i!)≥v_q(N!); no local condition is needed at all. For bad indices their rational u may not be a q-unit, so formulate integer divisibility after clearing denominators. Write u_i=a_i'/b_i in lowest terms. From d u_i^r=(n_i!+σ c_i)/c_i, if q^t||b_i, t>0, then

    r t ≤ v_q(d)+v_q(c_i) ≤ r−1+v_q(c_i).

Hence v_q(c_i)≥1 and t≤v_q(c_i) (since r−1+C≤rC for integer C≥1). Thus b_i divides c_i. Let b=lcm(b_i,b_j)≤c_i c_j≤Z². The integer b(u_i−u_j) is nonzero; for matched good primes clearing denominators does not spoil the lower local exponent, and at bad primes the required exponent is zero.

Writing M_ij for sum of common weights w_q over matching labels, the total lost weight is at most log c_i+log c_j+log r≤2log Z+log r. Archimedean bound |u_i−u_j|≤2(((N+H)!+1)/d)^(1/r) and the denominator b≤Z² give

    M_ij ≤ W_+/r − log d/r + 4 log Z + log r + O(1)
         ≤ W_+/r + 4 log Z + log r + O(1).                  (1)

All bounds are uniform even when c_i includes primes exceeding N or removes all q-adic factorial depth.

## 2. Deficient alphabet creates a macroscopic common forced Gram mass

For each q<=N use a centered r-simplex block scaled by sqrt(w_q), i.e.

    sqrt(w_q)(e_label−(1/r) 1_r).

Let v_i be the concatenated vector. Its diagonal squared norm is (1−1/r) W; the off-diagonal inner product equals M_ij−W/r, so (1) gives

    <v_i,v_j> ≤ (W_+−W)/r +4log Z+log r+O(1).

Consider primes q≡−1 mod r, odd (discard finitely many small ones). For such q there are at most g=gcd(r,2) distinct local labels among ALL indices. If m indices are present and their counts among these labels are m_j, then their q-block squared sum is

    w_q(Σ_j m_j²−m²/r)
      ≥ w_q m²(1/g−1/r)

by Cauchy–Schwarz, since Σ m_j=m and at most g labels are used. Crucially 1/g−1/r>0 for EVERY fixed r≥3, unlike binary r=2 at odd primes. This lower bound needs no common sign alignment and survives arbitrary bad-index labels.

The ordinary PNT in fixed progressions gives

    Σ_(q<=N,q≡−1 mod r) v_q(N!) log q = (1/φ(r)+o(1)) N log N.

Indeed v_q(N!)=floor(N/q)+ higher powers, replacing the first floor by N/q costs O(N) by PNT, and higher powers cost O(N) via Σ log q/q²<∞. Then partial summation of the fixed progression PNT gives Σ log q/q=(1/φ(r)+o(1))log N. Thus for a positive constant c_r=(1/g−1/r)/φ(r),

    ||Σ_i v_i||² ≥ (c_r+o(1)) m² W.

On the other hand,

    ||Σ_i v_i||² ≤ m(1−1/r)W
                      +m(m−1)((W_+−W)/r+4log Z+O_r(1)).

Choose fixed κ_r>0 small enough, e.g. κ_r<c_r r/8. Because N≥X and H≤κ_r X, W_+−W≤H log(2X+H)≤(κ_r+o(1))W, while log Z=o(W). Hence for large X the off-diagonal bound is <(c_r/2)W. Comparing lower and upper bounds gives m=O_r(1) in the block. Cover [X,2X] by O_r(1) such blocks to obtain the theorem.

For a fixed normalized value (and therefore u), two different rows n_i<n_j imply n_j!/n_i!=c_j/c_i≤Z, while each consecutive factor exceeds X. Thus row span≤log Z/log X, and at any one row c is unique. Restoring labels yields the stated multiplicity. In particular polynomial Z gives a bounded number of labels per dyad.

## Scope

This is an elementary real Gram count, not a class group or sieve theorem. It relies on the precise same canonical r-free representative d, not merely its support or height. For arbitrary isolated squareowners of depth two (r=2), the deficient alphabet argument has no macroscopic force because all odd q have exactly two available root labels. The earlier 2-adic alignment then yields the weaker but powerful O(log²X) dyadic result. The theorem does not prove fixed-shift squarefree infinitude.
