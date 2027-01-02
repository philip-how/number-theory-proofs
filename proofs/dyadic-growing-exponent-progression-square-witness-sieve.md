# Uniform ordinary square witnesses on growing arithmetic progressions of exponent rows

2 January 2027. AI-assisted consequence of the [ordinary prime predecessor partition-gap sieve, §5](dyadic-eventual-good-shift-predecessor-partition-gap-sieve.md), using Ogarko v2 local determinant profile and the named PD prime-predecessor law as stated inputs. This is a global estimate for **absence of all ordinary square witnesses** on progressions, not squarefree-infinitude for a fixed shift.

## Theorem

Fix B>0 and ε>0. Let X,T≥2, Q=min(√X,√T), and let 1≤v≤Q^B be an integer. Let r be any integer with 0≤r<v. The number of shifts 1≤c≤X for which there exists a length-T consecutive block of indices j (positive exponents r+vj) having no ordinary prime-square witness p²|2^(r+vj)+c, p≤Q, satisfies
```
≪_(B,ε) (X+Q²) log(2Q)/Q^(0.5935−ε).
```
The exceptional shift set is covered by one common sieve set, independent of the starting index of the block. In particular the same estimate applies to shifts for which 2^(r+vj)+c is squarefree for every sufficiently large j, with Q=√X and ignoring a finite block restriction.

If T=X^a with fixed 0<a≤1 and κ<0.148375a, then outside O_(a,κ,ε)(X^(1−0.29675a+2κ+ε)) shifts, **every** exponent progression of step 1≤v≤X^κ, every phase r mod v, and every block of T consecutive positive-exponent indices therein contains some ordinary square witness p≤X^(a/2). This is power-saving for ε sufficiently small. For eventual-squarefree progressions the same union bound holds using a=1.

All statements remain true with c=f(t) and t∈[1,X] for any fixed nonconstant integer polynomial f whose root multiplicities have gcd one. (Only the implied constants and eventual threshold depend on f.) For a varying squarefree polynomial of degree d≤Q^(0.0935−δ) with fixed δ>0, log|lc(f) Disc(f)|=o(Q), the conclusions likewise hold with ε chosen sufficiently small relative to δ.

## Proof

From the predecessor partition-gap proof §5, for every sufficiently large Q there are ≫Q/log Q ordinary odd primes p∈[a0 Q,Q] with ord_p(2)≫Q^0.5935, where a0>0 is fixed. Delete p|v; there are O_B(log Q) possibilities. For any fixed η>0, the additional primes with gcd(v,p−1)>Q^η are contained in the union over all divisors d|v, d>Q^η, of p≡1 mod d. Only d≤Q matter, and the elementary integer count in each congruence class is ≤Q/d+1≤2Q/d. The divisor bound τ(v)=Q^o(1) holds uniformly for v≤Q^B. The total removed is O(Q^(1−η)τ(v))=o(Q/log Q), uniformly in v for fixed B,η. Thus the surviving prime bank still has ≫Q/log Q primes.

At each surviving prime p the base 2^v is ordinary, because p∤v and LTE gives exact valuation 1 of (2^v)^(p−1)−1. In addition its order w_p is
```
ord_p(2^v)=ord_p(2)/gcd(v,ord_p(2)) ≫ Q^(0.5935−η).
```
Modulo p, the shifts c for which -c∈2^r⟨2^v⟩ form one nonzero coset of size w_p. At an ordinary p the lifts modulo p² of the subgroup of powers of 2^v exhaust the inverse image of this subgroup mod p. Consequently such c has p²|2^(r+vj)+c along a complete exponent-index residue class mod pw_p≤p²≤T. Every length-T block of integer j therefore contains this witness. This argument holds for every c in the residue class mod p, irrespective of its lift mod p², and for every allowable starting index. The same coset exclusion is necessary for eventual-ALL-squarefree progressions. 

Hence shifts that can avoid these witnesses on any one block are contained in a single sieve set occupying at most p−w_p classes mod p for every selected p. Finite Parseval and Cauchy give
```
Σ_{a=1}^{p−1}|Σ_{c∈S} exp(2πiac/p)|² ≥ |S|² w_p/(p−w_p).
```
Sum over selected p and apply the ordinary additive large sieve to fractions a/p with spacing Q^-2. As in the predecessor proof, the total weights are ≫Q^(0.5935−η)/log Q, giving |S|≪(X+Q²)log(2Q)/Q^(0.5935−η). Let η=ε (or smaller). For T=X^a, Q=X^(a/2), and v≤X^κ, use fixed B≥2κ/a. There are Σ_{v≤X^κ} v=O(X^(2κ)) possible progression phases; union over these only, not over starting indices, and absorb the log and η loss into X^ε. The threshold κ<0.5935a/4=0.148375a follows.

For c=f(t), use multiplicative character orthogonality for membership in the coset 2^r⟨2^v⟩, the principal contribution and the Weil character bound exactly as in the [polynomial-shift family sieve](dyadic-eventual-good-polynomial-shift-family-sieve.md). The phase merely multiplies characters by unit complex numbers; there are ≥w_p−O_d(√p) forbidden parameter classes. For fixed f, or varying f satisfying the stated discriminant and degree constraints (choose η<δ), this is ≥w_p/2 for all sufficiently large Q outside o(Q/log Q) bad primes. Apply the same sieve to t. No hypothesis on the absolute size of f(t) is needed.

This proof does not show there is a squarefree row, let alone infinitely many squarefree rows for any individual fixed shift. It strengthens the opposite-direction ordinary-square-witness theorem on growing progression families.
