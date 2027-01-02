# Prime-square residue sieve on polynomial exponent subsequences

2 January 2027. AI-assisted extension of the [uniform progression square-witness sieve](dyadic-growing-exponent-progression-square-witness-sieve.md). Uses the same named Ogarko v2 local determinant-profile and Poisson–Dirichlet law through the [ordinary-prime order bank](dyadic-eventual-good-shift-predecessor-partition-gap-sieve.md), §5. This is a count of shifts lacking ordinary square witnesses, not a fixed-shift squarefree-infinitude theorem.

## Theorem

Fix any nonconstant integer polynomial P of positive leading coefficient, B>0, and ε>0. Let X,T≥2 and Q=min(X^(1/4),√T). For integers 1≤v≤Q^B and arbitrary 0≤r<v, consider exponents r+vP(j). The number of 1≤c≤X that lack an ordinary prime-square witness p²|2^(r+vP(j))+c, p≤Q, on at least one block of T consecutive integer j with positive exponents is
```
≪_(P,B,ε) (X+Q^4) log(2Q)/Q^(0.5935−ε).
```
The upper-bounding sieve set is independent of the starting index. In particular the count of shifts that are squarefree at all sufficiently large j is O_(P,B,ε)(X^(0.851625+ε)) using Q=X^(1/4), uniformly for v≤X^(B/4). For T=X^a with 0<a≤1/2 the exponent is 1−0.29675a+ε, and for a≥1/2 it is 0.851625+ε. For P(j)=j the stronger prime-modulus sieve is available; the prime-square moduli below handle general polynomial exponents.

## 1. Polynomial image size modulo arbitrary integers

For fixed P of degree d≥1 and every η>0,
```
# {P(j) mod m : j mod m} ≫_(P,η) m^(1−η),  m≥1.
```
Proof. For every sufficiently large prime ℓ (larger than 2d and outside the contents of the leading coefficient and derivative), P mod ℓ is nonconstant and its derivative nonzero. At least ℓ−d+1 input residues have nonzero derivative, and any one output has at most d inputs, so at least (ℓ−d+1)/d≥ℓ/(2d) outputs have a simple preimage. For each such output, each lift of that output to ℓ^k has a preimage by Hensel; thus the image size is ≥ℓ^k/(2d). For the finitely many smaller/bad primes ℓ choose once and for all integer u with P′(u)≠0, and let h=v_ℓ(P′(u)). Every target z≡P(u) mod ℓ^(2h+1) has a preimage in Z_ℓ by the generalized simple-root Hensel inequality v_ℓ(P(u)−z)>2v_ℓ(P′(u)). This gives ≥ℓ^(max(k−2h−1,0)) outputs mod ℓ^k, a fixed proportional factor independent of k. CRT multiplies the local image sizes; (2d)^ω(m)=m^o(1). This proves the estimate uniformly.

## 2. Large sieve modulo p²

Choose the ordinary prime bank p∈[a0Q,Q] with ω_p(2)≫Q^0.5935 for every sufficiently large Q. As in the progression theorem, remove p|v and gcd(v,p−1)>Q^η for fixed η>0, losing only o(Q/log Q) primes uniformly in v≤Q^B. For surviving primes let w=ord_p(2^v)≫Q^(0.5935−η), m=ord_(p²)(2^v)=p w≤p²≤T. 

P(j) taken modulo m has at least ≫m^(1−η) outputs. Distinct such period residues yield distinct values of −2^r(2^v)^P(j) modulo p². Thus at least
```
B_p ≫ (p w)^(1−η) ≫ Q^(1+0.5935−3η)
```
shifts mod p² are forbidden: each occurs on a complete periodic residue class j mod m, because P is an integer polynomial. Every block of T consecutive j contains that class. These exclusions hold independently of its starting index, and also for eventual-good shifts. Negative intermediate exponents could be interpreted modulo p² by inversion; the theorem itself only counts positive exponents. 

Let S be any candidate set occupying at most p²−B_p classes mod p². Parseval and Cauchy now give
```
Σ_{a=1}^{p²−1}|Σ_{c∈S} exp(2πiac/p²)|² ≥ |S|² B_p/(p²−B_p).
```
Fractions a/p² with different p or numerators are distinct modulo one (including fractions that reduce to denominator p), and spaced at least Q^-4. The additive large sieve bounds their total squared sums by O((X+Q^4)|S|). Since ≫Q/log Q primes have weight B_p/(p²−B_p)≫Q^(0.5935−1−3η), divide and obtain the stated bound with ε>3η. Choose η accordingly. An extra factor O(X^(2κ)) suffices to union all v≤X^κ,r mod v when T is fixed polynomial size and v lies in the stated polynomial-Q range. No prime-modulus exclusion is claimed in the nonlinear exponent case.

The fixed-shift property P side of Erdős #1102, asking for squarefree infinitude, is not settled by any of these absence-of-ordinary-square-witness estimates.
