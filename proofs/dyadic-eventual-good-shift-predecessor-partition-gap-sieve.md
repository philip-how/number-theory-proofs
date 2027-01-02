# Prime-predecessor partition gaps give a stronger sieve for eventual-squarefree shifts

2 January 2027. AI-assisted proof using two named recent preprint theorems, not independently reproved here. This concerns the opposite-direction global count of shifts whose powers are eventually ALL squarefree. It does not establish squarefree infinitude for any fixed shift or close Erdős #1102.

## Statement

Let S(X) be the set of integers 1≤c≤X such that 2^n+c is squarefree for all sufficiently large n. For every ε>0,
```
#S(X) ≪_ε X^(0.73325+ε).
```
For an arbitrary starting exponent n0≥0, X,T≥2, put Q=min(√X,√T). The number of shifts with no ordinary prime-square witness p²|2^n+c, p≤Q, anywhere in n0<n≤n0+T is
```
≪ (X+Q²) log(2Q) / Q^0.5335 .
```
In particular T=X^a (0<a≤1 fixed) gives exponent 1−0.26675a+ε. The same bounds hold for signed shifts in an interval of comparable length.

**Final strengthened bound (Section 5):** using Ogarko's local determinant profile directly, rather than only its averaged density consequences, the all-scale exponent improves to 0.70325+ε, and the finite-block exponent to 1−0.29675a+ε. Sections 1–4 give a separate proof from the two reported density theorems alone.

## 1. A partition obstruction with positive density

Use [OpenAI, The Poisson–Dirichlet law for prime predecessors, 24 September 2026](https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026): the decreasing logs of prime factors of p−1, with multiplicity and normalized by log(p−1), converge jointly in every finite dimension to PD(1), over p≤x. Use [Ogarko, More than one third of primes are non-Wieferich, v2, Theorems 1.1 and 1.2](https://arxiv.org/html/2612.36233v2), whose ordinary-prime lower natural density exceeds 0.336767575 and lower weighted density (log p)/p divided by log x exceeds 0.4745826489. No assumption of independence between the two conditions is made.

For α>1/2, a multiset of positive parts of total 1 has no subset sum in [1−α,α] if either:
* one part exceeds α; or
* three distinct indexed parts have every pair sum exceeding α; or
* four distinct indexed parts v,x,y,z satisfy v+min(x,y,z)>α and x+y+z>α.

Indeed, any partition of the parts into two complementary sets assigns the oversized part to one, or assigns at least two of the three marked parts to one, or, in the four-part obstruction, either v shares a set with a leaf or all three leaves lie opposite v. That set has sum>α and the other sum<1−α. The first two events are disjoint (one oversized part and a pair not containing it would sum to >1). There is at most one unordered three-part witness: two different triples would have union at least four, so one can pick disjoint pairs, one from each triple, again impossible. Multiplicities are indexed, so the logic is valid even for repeated prime factors.

For the four-part witness, v is larger than each leaf: if some leaf≥v, the other two each exceed α−v, making total>2α. Every edge (pair) of mass>α must intersect each of the three edges joining v to a leaf, hence every high-mass edge contains v. No oversized part exists (it would coexist with a disjoint subset of this obstruction exceeding α), and no triple witness exists. Moreover the sum of all unmarked parts is at most 1−v−(x+y+z)<1−v−α<α−v, so no unmarked part can be another leaf. The three star edges uniquely determine v, so there is at most one unordered four-part witness. This proves all three events disjoint and lets us count the new event exactly by its ordered integral.

For PD(1) the k-point unordered or ordered moment integrals arise from the GEM stick-breaking representation: size-biased successive distinct components x_1,...,x_k have density ∏_{j=0}^{k−1}(1−Σ_{i≤j}x_i)^(−1) on the positive simplex Σx_i<1. Given the components, the probability of selecting this ordered index tuple is ∏x_i/∏_{j=0}^{k−1}(1−Σ_{i≤j}x_i). Dividing gives the ordered factorial moment measure ∏dx_i/x_i. Thus a part exceeding α has probability −log α, and the probability of the triple event is
```
I_α = integral_{0<x<y<z, x+y>α, x+y+z<1} dx dy dz/(xyz).
```
The ordering counts every witness exactly once. The star probability is similarly
```
J_α = integral_{0<x<y<z<v, x+v>α, x+y+z>α, x+y+z+v<1} dx dy dz dv/(xyzv).
```
Every leaf exceeds α−v > 2α−1 since v<1−α. Thus this event also depends on finitely many ranks and has boundary measure zero. Strict inequalities and continuous densities make all relevant boundaries null. The triple event depends on only finitely many ranks: its smallest part exceeds 2α−1, since both other pair sums exceed α and total≤1. These observations allow the finite-dimensional PD theorem to be applied directly. Let D_α be the set of odd primes p where one of the three obstructions holds for factors of p−1. Then the natural density of D_α is −logα+I_α+J_α. For each such p, no divisor d of p−1 has log d/log(p−1) in [1−α,α].

## 2. Exact lower bounds (integer arithmetic)

Choose grid N=2000, scale M=10^12, α=A/N. Every three-dimensional cell [i/N,(i+1)/N] × [j/N,(j+1)/N] × [k/N,(k+1)/N] with integers 1≤i<j<k, i+j>A, i+j+k+3≤N is in the triple integral domain up to null boundaries. Its contribution is ≥1/((i+1)(j+1)(k+1)). The four-dimensional cells similarly require 1≤i<j<k<l, i+l>A, i+j+k>A, i+j+k+l+4≤N. Their contributions are ≥1/((i+1)(j+1)(k+1)(l+1)). Floor scaled last-coordinate reciprocals and sum via a prefix table, dividing once more by the product of preceding denominators and flooring again for a rigorous lower bound. For −logα use its positive atanh series z=(N−A)/(N+A), summing 12 terms, floored likewise. Reproducible exact Python:
```python
from fractions import Fraction
N, M = 2000, 10**12
pref = [0]
for u in range(1,N+1):
    pref.append(pref[-1]+M//(u+1))
for A in (1067,1187):
    s = cells = star = star_cells = 0
    for i in range(1,(N+2)//3):
        for j in range(i+1,(N-i+1)//2):
            if i+j <= A:
                continue
            lo,hi = j+1,N-i-j-3
            if hi < lo:
                continue
            cells += hi-lo+1
            s += (pref[hi]-pref[lo-1])//((i+1)*(j+1))
    # The triple plus largest part alone suffice for A=1187.
    if A == 1067:
        for i in range(1,(N+3)//4):
            for j in range(i+1,(N-i+2)//3):
                for k in range(max(j+1,A-i-j+1),(N-i-j-5)//2+1):
                    lo,hi = max(k+1,A-i+1),N-i-j-k-4
                    if hi < lo:
                        continue
                    star_cells += hi-lo+1
                    star += (pref[hi]-pref[lo-1])//((i+1)*(j+1)*(k+1))
    z = Fraction(N-A,N+A)
    h = sum(int(M*2*z**(2*m+1)/(2*m+1)) for m in range(12))
    print(A,cells,s,star_cells,star,h,s+star+h)
```
For A=1067, cells=6873702, s=29868301068, star_cells=207234288, star=5233675102, h=628296208235, combined 663398184405/M > 1−0.336767575 = 0.663232425. For A=1187, the triple-only certificate gives cells=1111932, s=4176893863, h=521718064929, combined 525894958792/M > 0.5254173511 = 1−0.4745826489.

## 3. Ordinary primes of order above the square-root barrier

Write ω_p=ord_p(2). The first certificate and union bound give a positive lower natural density of ordinary primes in D_0.5335. For p in D_α, either ω_p<(p−1)^(1−α) or ω_p>(p−1)^α, since ω_p|p−1. The small-order primes below x divide the product of 2^j−1 over j≤x^(1−α), whose log is O(x^(2−2α)). On any fixed proportional terminal interval [x/K,x], they therefore number O(x^(2−2α)/log x). Globally their count is o(x/log x), e.g. split at x^δ with 2−2α<δ<1. Removing them, we get ≫Q/log Q ordinary primes with ω_p≫Q^0.5335 in [Q/K,Q] for all sufficiently large Q, with fixed K large enough (subtract primes below Q/K). No Artin or Wieferich conjecture is invoked.

The second certificate also yields a positive LOWER weighted density of ordinary primes in D_0.5935: by partial summation, every existing natural prime density transfers to the weight (log p)/p normalized by log x. The small-order primes have finite total weight (sum by dyads of O(2^{j(1−2α)})), hence can be removed. Write G for the remaining ordinary large-order set, and w_j=Σ_{2^{j−1}<p≤2^j,p∈G}(log p)/p. For large j the weight of all primes in the box is log 2+o(1) by PNT. Positive lower weighted density implies the lower mean of w_j exceeds some δ>0. Because w_j are uniformly bounded, the indices with w_j≥δ/2 have positive lower density. On those boxes the number of primes in G is ≫2^j/j, each with ω_p≫(2^j)^0.5935.

## 4. Additive large sieve

For an ordinary p, ord_{p²}(2)=pω_p, so the powers of 2 modulo p² are the full inverse image of the ω_p-element subgroup mod p. Every residue c∈−⟨2⟩ mod p has a lift giving p²|2^n+c on an exponent progression modulo pω_p, hence arbitrarily late, and in every block of length≥pω_p. Consequently the shift set S with no such forbidden square witness occupies at most p−ω_p classes mod p. For finite block length T and p≤√T the same residue exclusion holds.

Let S_r=count of shifts in class r. Cauchy and finite Parseval give
```
Σ_{a=1}^{p−1}|Σ_{c∈S} exp(2πiac/p)|²
= pΣ_r S_r²−|S|² ≥ |S|²·ω_p/(p−ω_p).
```
Fractions a/p for p≤Q have mod-one spacing at least Q^−2. The ordinary additive large sieve bounds the sum of the left sides by O((X+Q²)|S|), uniformly over translations of an integer interval of length O(X). By Section 3 there are ≫Q/log Q selected ordinary primes with ω_p≫Q^0.5335, so the sum of their lower-bound weights is ≫Q^0.5335/log Q. Cancel |S| if nonzero. This proves the finite-block statement, and Q=√X proves the eventual count. Log factors absorb into X^ε.

For the good dyadic boxes of Section 3 take Q=2^j and X∈[Q²,4Q²], for which X+Q²≪X. The weight sum now is ≫Q^0.5935/log Q, proving |S(X)|≪X^(1−0.5935/2)log X = X^0.70325 log X on a positive lower proportion of dyadic X intervals. (The good j intervals are disjoint except endpoints.) There is no assertion of this exponent at every scale.

This tightens the earlier [large sieve count](dyadic-eventual-squarefree-shift-large-sieve-count.md) that only exploited the elementary near-square-root typical order. The named preprints are essential dependencies; no priority claim or fixed-shift closure is made.

## 5. Uniform all-scale strengthening using Ogarko's local determinant profile

The preceding weighted-scale bound actually holds at every sufficiently large scale. Use the stronger local input, [Ogarko v2, Proposition 7.1, equations (7.1)–(7.3)](https://arxiv.org/html/2612.36233v2#S7.SS1), not just the two density consequences:
```
F(t)=max(0,min(11t/12−1, t/3, 1−t/12))
I=∫ F(t) dt=50/11−2/35=1728/385
R=1957/576−(169/144)log 2−0.182568−109/2520
Σ_{p Wieferich} F(p/m) log p ≤ (R+o(1))m.
```
Here F is nonnegative, bounded by 4/5, supported in [12/11,12]. The exact constants give R/I<0.5254231: for example use lower bound log 2≥2Σ_{j=0}^{19}3^{−(2j+1)}/(2j+1), and compare rationally. In particular the A=1187 (=2000×0.5935) certificate of Section 2 gives a partition-obstruction natural prime density d≥0.525894958792>R/I.

Since D_0.5935 has a natural prime density, ordinary partial summation and the PNT imply
```
Σ_{p∈D_0.5935} F(p/m) log p = (d I+o(1))m.
```
Indeed this follows for step functions on fixed proportional intervals, hence for the continuous piecewise linear F by uniform approximation. Subtract Proposition 7.1, using F≥0, to get ≥(d I−R−o(1))m ≫m for the same sum over **ordinary** primes in D_0.5935. With m=floor(Q/12), this gives ≫Q/log Q ordinary p≤Q and p≫Q for every sufficiently large real Q. As before remove the small-order primes by the elementary product bound: there are O(Q^(2−2α)/log Q)=o(Q/log Q) for α=0.5935. The remaining primes all have ω_p≫Q^0.5935.

Thus the large-sieve proof of Section 4 at any Q yields the stronger final result
```
#S(X) ≪ X^0.70325 log(2X),
finite block witness-free parameter count ≪ (X+Q²)log(2Q)/Q^0.5935,
Q=min(√X,√T).
```
In particular T=X^a gives exponent 1−0.29675a+ε. This genuinely upgrades the former .70325 positive-lower-log-scale statement to every scale, and uses the determinant inequality before averaging. It still concerns the opposite-direction eventual-ALL-squarefree property, not the fixed-shift infinitude question. Neither named preprint theorem is independently reproved here.
