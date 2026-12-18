# Cofactor chunk noncancellation for the fixed shift +3

*AI-assisted proof note. This gives necessary properties of actual square-divisor cofactors, not a squarefreeness theorem.*


Let p≥5 be a prime with p² dividing 2^n+3, and set Q=(2^n+3)/p²=⌊2^n/p²⌋+1. For a fixed k≥2, write n=km+r with 0≤r<k, and put w=2^m. The polynomial F(T)=2^r T^k+3 is Eisenstein at 3, and F(w)≡0 mod p². Let B_j be the actual integer value of the jth m-bit chunk of the n-bit Q (the remaining r low bits are a suffix), and r_j the least residue of 2^{jm} mod p². If 2^m>p², no full m-bit reciprocal chunk can be all ones: that would need a reciprocal-orbit point above 1−2^(-m)>1−1/p². The terminal +1 to the reciprocal prefix can therefore increment only the last large chunk, by at most 1. Reciprocal chunks themselves are floor(2^m r_j/p²). Thus |B_j−2^m r_j/p²|≤1.

Given integer coefficients c_j let P(T)=Σ c_j T^j, H=max|c_j|, and let u be the least absolute residue of P(w) mod p². For NONCONSTANT P, F and P−u are coprime in Q[T], and they have a common root mod p², so their nonzero integral resultant is a multiple of p². Therefore p²≪_k(H+|u|)^k; in particular |u|≫_k p^(2/k) if H≤c_k p^(2/k) for a sufficiently small effective c_k. It follows that

dist(Σ_j c_j B_j, 2^m Z) ≥ (2^m/p²)|u|−Σ_j|c_j| ≫_k 2^m p^(−2+2/k)−kH.

In polynomial p ranges and fixed k this is an exponential quantitative exclusion of low-height additive cancellation between actual cofactor chunks, even when individual chunks have perfectly generic digits. One also gets distance to a rational grid target a/b by applying the same to bP provided bH≤c_k p^(2/k), then dividing by b. A pure constant P only uses the first chunk, r_0=1, and has the transparent weaker bound based on 2^m/p². For k=2 write P=c_0+c_1T. Exact reduction gives p² dividing the POSITIVE integer 2^r(u−c_0)²+3c_1², since c_1≠0. Thus if 3c_1²<p² then |u|≥2^(−r/2)√(p²−3c_1²)−|c_0|, an explicit stronger constant. This elementary argument concerns genuine p² divisibility and does not use any generic rank transfer.

