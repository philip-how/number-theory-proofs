# Sharper selected-row prime-mass tail constant by shifted grouping

1 January 2027. Addendum to exact heavy-row heavy-row exterior mass theorem. Same original fixed shift, same unconditional selected-row incidence; replace the elementary worst-case group-gap factor 1/4 by average 1/6, yielding a smaller constant. No generic square-owner exclusion.

Let E={n_1<...<n_K}⊂[X,2X], and fix integer s>=1 as in the parent theorem. Partition the ordered selected rows into consecutive groups by boundaries at an index congruent to a chosen offset mod s. The first/last groups may contain fewer than s rows. There are at most K/s+2 nonempty groups. The first prime charges therefore cost <=(K/s+2)θ(Y) for every offset.

For each adjacent selected gap g_i=n_{i+1}−n_i, its contribution to the sum of all within-group pair gaps is g_i times the number of pairs whose separating gap is g_i within that group. If the position d of the gap modulo s relative to the boundary is 0, the gap is a boundary and the coefficient is zero. Otherwise this coefficient is <=d(s−d) (exact in complete s-groups; partial-end groups only decrease it). Averaging over the s offsets gives expected coefficient
    (1/s) Σ_{d=0}^{s-1} d(s−d) = (s²−1)/6.
Total selected gaps sum to n_K−n_1<=X. Hence some deterministic offset has total within-group pair gap sum <=(s²−1)X/6. Applying the unchanged actual shared prime marker bound for every pair gives
    Σ_{n∈E} M_r(n;Y)
      <= (K/s+2)θ(Y) + ((s²−1)/(6r)) X log(2X).
This is valid for every selected set, including arbitrary heavy-row subsets.

If every selected row has M_r>=η XlogX and Z=θ(Y)/(η XlogX), choose s=ceil(3Z/2) when Z>=1 (otherwise trivial absence of heavy rows if Z<1). Then
    K(1−Z/s) <= 2Z + (s²−1)/(6rη) *log(2X)/log X.
When Z→∞, s/Z→3/2 and 1−Z/s≥1/3, giving the sharpened asymptotic
    K <= (9/(8rη)+o(1)/(rη)) Z² + 6Z.
For fixed η,r and critical Y~C X^(3/2)log X this improves the heavy-row count coefficient to 9 C²/(8r η³). Every quadratic tail and direct actual singleton simple-support consequence of the parent theorem remains valid. This is a sharper constant from a random-offset averaging argument, not a new generic mean exponent.
