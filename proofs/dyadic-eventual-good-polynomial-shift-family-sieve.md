# Large-order ordinary-prime sieve along polynomial shift families

2 January 2027. AI-assisted corollary of the [prime-predecessor partition-gap theorem](dyadic-eventual-good-shift-predecessor-partition-gap-sieve.md), using its named Ogarko v2 ordinary-prime density and Poisson–Dirichlet prime-predecessor inputs. This does not prove squarefree infinitude for a fixed shift.

## 1. Polynomial parameter sieve

Fix a nonconstant polynomial f ∈ Z[t]. Suppose the gcd of multiplicities of its distinct complex roots is 1 (in particular any squarefree f). Let S_f(X) count 1≤t≤X for which 2^n+f(t) is squarefree for every sufficiently large positive n. Then
```
S_f(X) ≪_(f,ε) X^(0.70325+ε).
```
This holds uniformly at all scales by using the local determinant profile (Ogarko v2, Proposition 7.1) as in Section 5 of the predecessor partition-gap theorem. For length T≥2 exponent intervals starting at any n0≥0, the number of parameters with no ordinary p² square witness anywhere in the block, p≤Q=min(√X,√T), is ≤C_f (X+Q²) log(2Q)/Q^0.5935. The result is uniform over the starting exponent. Signed f is allowed and integer zeros may be included in the count (there are only finitely many, and they cannot be eventual-good).

Proof: take the ≫Q/log Q odd ordinary primes p∈[Q/K,Q] with ω=ord_p(2)≫Q^0.5935 from the partition-gap theorem. Exclude the finitely many primes of bad reduction, meaning a leading coefficient or squarefree-product discriminant prime; reduction then preserves the multiplicities of distinct roots over the algebraic closure. In particular -f modulo p cannot be a constant times an mth power over F_p-bar for any m>1. Let H=⟨2⟩⊂F_p^×, k=(p−1)/ω, and extend all multiplicative characters to zero by zero, including the principal one. Character orthogonality gives
```
B_p = # {t mod p : -f(t)∈H}
    = k^(-1) sum_{χ^k=1} sum_{t mod p} χ(-f(t)).
```
The principal contribution is (p−r_p)/k, where r_p≤deg f is the number of zeros in F_p. By the classical Weil multiplicative character sum bound, every nonprincipal contribution has absolute value ≤(deg f−1)√p, since the polynomial is not an mth power over the algebraic closure, for m=ord χ. Consequently B_p≥ω−O_f(√p)≥ω/2 for sufficiently large p. Each such residue provides an actual p² witness for every corresponding integer parameter in some exponent class modulo pω, as the ordinary prime lifts H to its full inverse image. This proves the residue exclusion for an eventual-good parameter and for any length-T block if p≤√T.

Use the additive large sieve on the parameter t itself (not on f(t)): occupancy at most p−B_p classes forces sum of squared nontrivial Fourier coefficients mod p at least |S|² B_p/(p−B_p), by Parseval and Cauchy. Summing on the selected primes and applying spacing Q^−2 yields |S|≪_f (X+Q²)log(2Q)/Q^0.5935. Taking Q=√X gives the stated bound for every sufficiently large X. The local ordinary-prime bank is independent of fixed f; fixed degree and finitely many bad primes cost only its eventual threshold.

## 2. Perfect power rays and uniform moving coefficients

The same conclusion holds for f(t)=−(g(t))^h, h≥1 fixed integer, if gcd of root multiplicities of g is 1. Indeed -f(t)∈H iff g(t)∈H'={u∈F_p^×:u^h∈H}; H' is a subgroup containing H. The preceding character estimate applies with H' in place of H, yielding B_p≥|H'|−O_g(√p)≥ω/2. It also holds for f(t)=g(t)^h when h is odd, by replacing g with −g. More generally f=a·g^h for fixed nonzero integer a works on every chosen ordinary prime where -a is in H·(F_p^×)^h, using the nonempty coset of H' determined by -a; in this last form one must separately verify enough such chosen ordinary primes and does not have a universal conclusion. In particular no claim is made for an arbitrary positive even-power ray.

For a squarefree integer polynomial f varying with Q, of degree d≥1, the bounds are uniform, with constant independent of f, under the sufficient conditions
```
d ≤ Q^(0.0935−δ),
log |lc(f) Disc(f)| = o(Q)
```
for fixed δ>0 (as Q→∞; Disc for d=1 is 1). Indeed the first makes (d−1)√p=o(ω) uniformly in the chosen [Q/K,Q] interval. The latter removes only o(Q/log Q) primes there. All error constants can be uniform under specified uniform o(Q) for the log discriminant, or a sufficiently small fixed bound ε_0 Q depending on the selected prime-bank density. No condition on the size of actual f(t) is required. This is a moving-polynomial family sieve, not a fixed-shift squarefree-infinitude result.
