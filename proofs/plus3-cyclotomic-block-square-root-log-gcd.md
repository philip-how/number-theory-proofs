# Elementary uniform square-root logarithm bound for fixed-shift cyclotomic-block contact

This supersedes both the previous half-norm and Corvaja–Zannier subpower bounds, without any external theorem. Fix integer B>1, nonzero integer c with B, |c| multiplicatively independent. For all k,j,n≥1,
 G=gcd(Φ_j(B^k), B^n+c) ≤ 2 (B |c|)^{ceil√(kj)}.
More generally, if a positive integer G coprime to Bc satisfies B^D≡1 mod G and B^n≡-c mod G, then
 log G ≤ log 2 + ceil√D log(B |c|).                  (1)
One may replace D by ord_G(B), for G>1. All moduli G include full prime-power multiplicity.

## Proof

Set D=kj in the cyclotomic application, since Φ_j(X) divides X^j−1. The constant coefficient of Φ_j is ±1, so G is coprime to B; any prime dividing both c and G would also divide B. Thus G is coprime to Bc. The two congruences in (1) hold.

Consider the lattice L={(a,b)∈Z²:a+nb≡0 mod D}, of index D. Put M=ceil√D. Among the (M+1)² distinct points (i,l) with 0≤i,l≤M, two have the same residue i+nl mod D, because (M+1)²>D. Their difference (a,b) is nonzero, belongs to L, and |a|,|b|≤M. Hence B^a(-c)^b≡1 mod G.

Write a=a_+−a_-, b=b_+−b_- with nonnegative parts. Clearing denominators shows G divides the integer
 U=B^{a_+}(-c)^{b_+}−B^{a_-}(-c)^{b_-}.
This is nonzero: otherwise absolute values give B^a |c|^b=1, contradicting multiplicative independence and nonzero (a,b). The triangle inequality yields
 G≤|U|≤2(B |c|)^M.
This proves (1) and the claim.

## Uniform relative improvement

For x=B^k, log Φ_j(x)≥φ(j)log(x−1). If x=2, use log Φ_j(2)=φ(j)log 2+O(1), uniformly j, from Φ_j(x)=∏_{d|j}(x^d−1)^{μ(j/d)} and
 |log Φ_j(x)−φ(j)log x|≤Σ_{d≥1}|log(1−x^{-d})|=O(1).
Thus log Φ_j(B^k)=kφ(j)log B+O(1) uniformly k,j. The elementary bound φ(j)≥√(j/2) follows from p^{a-1}(p−1)≥p^{a/2} for p≥3 and a≥1, and 2^{a-1}≥2^{a/2}/√2. For j→∞, stronger φ(j)/√j→∞ follows directly: for a≥1, p^{a/2−1}(p−1)≥(p−1)/√p→∞ as p→∞, and the ratio for fixed p grows with a; all other factors are ≥1 except p=2 factor ≥1/√2. Thus kφ(j)/√(kj)=√k·φ(j)/√j tends to infinity as kj→∞. Consequently
 gcd(Φ_j(B^k),B^n+c)=Φ_j(B^k)^{o(1)}
uniformly n and **all** k,j with kj→∞. In particular, for each η>0 and sufficiently large kj, no actual ordinary/square/higher-power contact p^h of B^n+c dividing Φ_j(B^k) can occupy fraction η of its logarithmic size.

## Exact asymmetric rectangle version

For any integers A,C≥0 with (A+1)(C+1)>D, the same pigeonhole gives |a|≤A, |b|≤C, hence
 G≤2 B^A |c|^C.
Choosing A≈sqrt(D log|c|/log B), C≈sqrt(D log B/log|c|) yields
 log G≤sqrt(4D log B log|c|)+O_{B,c}(1).
For example choose A=ceil sqrt(D log|c|/log B), C=ceil sqrt(D log B/log|c|); product exceeds D and the stated error is bounded by log2+logB+log|c|.

## Scope

The central claim (1) is the familiar elementary rank-two multiplicative-order lattice gap, restated as an exact full-modulus cyclotomic bound. It is not a closure of arbitrary singleton owners: a very large order D (up to p^h) is permitted. It is useful specifically when a proposed actual divisor is concentrated in a cyclotomic block, or when a family shares a small common modulus for its orders. No novelty claim for the elementary lattice step itself.
