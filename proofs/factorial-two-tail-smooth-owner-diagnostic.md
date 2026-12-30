# Preserving the exact low and high factorial valuation tails

AI-assisted proof note, 30 December 2026. Companion to the [smooth finite-menu square-owner compatibility diagnostic](https://github.com/philip-how/number-theory-proofs/blob/30da33374f925f92f9e69db7d90a359393d91233/proofs/factorial-smooth-finite-menu-owner-diagnostic.md). This strengthens its unconditional smooth multiplier by also preserving every small-prime and high-prime valuation outside a genuine middle band. It remains a theorem about perturbed factorials n!u.

For any fixed b with e^(−1/2)<b<1 there is a fixed a=a(b)>0 with the following property. For any fixed finite menu of K shifts c_i and any K distinct primes p_i∈(n,2n] with p_i∤c_i (automatic eventually for fixed shifts), for large n there is u composed entirely of prime factors in (n^a,n^b], with log u=O_(K,b)(log²n), such that p_i²|n!u+c_i for every i. Thus n!u is n-smooth and v_p(n!u)=v_p(n!) exactly for every p≤n^a and every p>n^b. The same holds uniformly for K≤κ loglog n, any fixed κ<1/log4, with log u=O(K log² n) and unit CRT targets. Its weighted valuation-mass asymptotics are unchanged (as in the earlier diagnostic, the number of changed coordinates is polylogarithmic).

Proof. Choose fixed t=1+ρ with 1<t<min(2b,b√e). Set X=n^t, D=n^(ρ/2), y=n^b and z=n^a with a>0 chosen sufficiently small below. The strict inequality log(t/b)<1/2 is the key margin. Let P(z)=∏_(p≤z)p and V(z)=∏_(p≤z)(1−1/p). By the classical dimension-one fundamental lemma of the beta/Rosser sieve (take local density 1/p; see H. Iwaniec, [Rosser's sieve](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf), Theorem 4 and weights construction in §§3–4), for any fixed ε>0 there is s sufficiently large so that, when log D/log z≥s, there are upper and lower Rosser weights λ_d^± supported on squarefree d|P(z), d≤D, |λ_d^±|≤1, and the pointwise inequalities
```
L(m)=Σ_(d|m) λ_d^− ≤ 1_((m,P(z))=1) ≤ U(m)=Σ_(d|m) λ_d^+ ,
Σ_d λ_d^±/d = (1+O(ε))V(z)
```
with actual relative errors at most ε for all large n. This is the ordinary linear-sieve fundamental lemma; the sieve dimension condition follows from Mertens for density 1/p. Choose ε>0 sufficiently small depending on the strict margin 1/2−log(t/b). Choose δ>0 small enough that (1+2ε) log(t/b)+e^γ δ/(t−δ)<1/2−2ε, also δ<t−b. Finally choose a≪min(ρ,δ) so both log D/log z≥s and δ/(2a)≥s. Summing over m≤X and replacing floor(X/d) by X/d at cost O(D), the rough count is at least (1−ε) X V(z)−O(D), and Σ_(m≤X)(U−L)≤2ε X V(z)+O(D).

Let M=∏ p_i². For nonprincipal χ modulo M, the q-vdC lemma of the previous diagnostic gives uniform normalized cancellation for all lengths Y in [n^(1+ρ/2), n^(1+ρ)]. Indeed run that proof with ambient Y instead of X, η chosen below ρ/4; the final good correlation normalized loss is O(n^(−1/2)+n/Y)=O(n^(−ρ/2)), and all step/range conditions are uniform. For fixed K this saves a fixed power n^(−δ_K). For K≤κ loglog n with κ<1/log4, the same tuple counting and Jensen proof gives saving exp(−c (log n)^(1−κ log4)), up to a fixed constant, uniformly (this dominates any fixed negative power of log n). Hence for d≤D, Y=X/d is in that range, and by exchange of sums and multiplicativity,
```
|Σ_(m≤X) χ(m) U(m)| ≤ Σ_(d≤D) |λ_d^+| |χ(d)| |Σ_(v≤X/d)χ(v)|
 = o(X/ log n),
```
since Σ_(d≤D)1/d≪log n. The same conclusion only uses all nonprincipal characters, including imprimitive. Therefore, with R=1_((m,P(z))=1),
```
|Σ_(m≤X) χ(m) R(m)| ≤ o(X/log n)+Σ_(m≤X)(U−L)
 ≤ (2ε+o(1)) X V(z),
```
using Mertens V(z)~exp(−γ)/(a log n) and D=o(X/log n).

Now remove all rough integers with a prime factor greater than y=n^b. Since X<y², each such integer has a unique prime p>y and rough cofactor r≤X/p. Split p at X/n^δ.

For y<p≤X/n^δ, set Y=X/p≥n^δ. The same upper fundamental lemma, now with sieve level Y^(1/2), gives #rough r≤Y at most (1+ε)Y V(z)+O(Y^(1/2))=(1+ε+o(1))Y V(z) uniformly: log(Y^(1/2))/log z≥δ/(2a)≥s. Hence the number removed in this prime range is at most
```
(1+ε+o(1)) X V(z) Σ_(y<p≤X/n^δ) 1/p
 ≤ [(1+ε)log(t/b)+o(1)] X V(z),
```
using ordinary Mertens asymptotic at these fixed power endpoints.

For p>X/n^δ the rough cofactor r≤n^δ, and PNT upper bound π(X/r)≤(1+o(1))X/(r(t−δ)log n) uniformly. Sum over r to get number removed at most
```
(1+o(1)) X/((t−δ)log n) · Σ_(r≤n^δ,(r,P(z))=1) 1/r
 ≤ (1+o(1)) X/((t−δ)log n) · ∏_(z<q≤n^δ)(1−1/q)^−1
 = (1+o(1)) X δ/(a(t−δ)log n).
```
Relative to X V(z) the upper bound is e^γ δ/(t−δ)+o(1). Write B=(1+ε) log(t/b)+e^γ δ/(t−δ)<1/2−2ε by our parameter choices. The sum of the removed counts is ≤(B+o(1))X V(z).

Let S be the remaining smooth-rough set of integers m≤X all of whose prime factors lie in (z,y]. Then |S|≥(1−ε−B−o(1))X V(z), and for every nonprincipal χ,
```
|(1/|S|)Σ_(m∈S)χ(m)| ≤ (2ε+B+o(1))/(1−ε−B−o(1)) ≤ θ<1
```
for a fixed θ depending only on b and chosen parameters, since 3ε+2B<1. All S elements are units mod M because p_i>n>y. Fourier inversion on the product of k=C_b K log n independent samples from S now realizes every unit class modulo M: the nonprincipal coefficients are at most θ^k, so for large C_b the probability of each class is ≥1/φ(M)−θ^k>0. Set the class to a≡−c_i/(n!) mod p_i² by CRT. The resulting product u has all prime factors in (z,y] and logu≤k log X=O_b(K log²n). This proves the claims including exact valuation preservation for primes ≤n^a and >n^b.

No exact valuation assertion at changed primes in the middle band; in particular all exact-once factors p∈(n/2,n] are fully preserved. The threshold b>e^(−1/2) is sufficient for this majority-of-rough-set argument, not claimed optimal for other methods. no assertion F'=n! or about unassigned square owners. This is a structural limitation of arguments based on small prime valuation data and coarse smoothness, not a proof of squarefree recurrence.

## Common multiplier for several comparable rows

The same construction can prescribe exterior bad incidences across rows, not only within one row. Fix 0<ε_0<1. Let any chosen row labels n_j lie in [ε_0 N,N], with one prescribed nonzero shift per incidence (several incidences may use the same row). Assign distinct primes p_i∈(N,2N] to K such incidences, assuming p_i avoids its shift's fixed prime factors. CRT prescribes one reduced class u≡−c_i/(n_{j(i)}!) mod p_i² simultaneously. Apply the theorem's smooth-rough Fourier argument with n replaced by N; it supplies a single u all of whose prime divisors lie in (N^a,N^b], and log u=O_b(K log² N) in the fixed or specified logarithmically growing menu range. For all sufficiently large N, N^b<ε_0 N/2, so every scaled factorial u·n_j! is n_j-smooth and retains its exact valuations at primes ≤N^a and >N^b, including all its exact-once prime factors greater than n_j/2. All chosen rows have the corresponding actual exterior p_i² divisibility; the entire scaled sequence u·m! also obeys the exact factorial recurrence between the rows. For example, this can realize all bad incidences in a consecutive block of O(loglog N) rows with a fixed menu of shifts. No control over unassigned square factors is claimed, and no construction sets u=1.

## Exact-depth extension

The [higher-depth exact assigned-mask extension](factorial-higher-depth-two-tail-owner-masks.md) replaces forced squares by arbitrary fixed exact assigned depths (including zero and simple factors), ensures an assigned prime divides no other label, and supports fixed comparable rows via a slightly wider exterior prime pool. It uses the same middle-band smoothness and exact valuation-tail preservation, extending the character differencing lemma from prime squares to fixed prime powers. No squarefreeness at unassigned primes is asserted.
