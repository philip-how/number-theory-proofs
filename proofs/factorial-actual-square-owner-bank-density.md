# Actual factorial repeated-prime banks: a counting-scale sufficient criterion for power-freeness
AI-assisted partial result, 30 December 2026. No abc or GRH. The hypothesis is an upper bound on a bank of **actual** exterior owner primes, not an unconditional assertion of that upper bound. The theorem gives a direct implication for arbitrary surviving singleton owners, not just cofactor profiles.

Fix any nonzero squarefree signed integer c and integer e≥2. Choose a fixed n0≥3, n0>2|c|, so n!+c>1 for n≥n0. Define
 W_e(Y)=#{prime p≤Y : p^e | n!+c for at least one integer n≥n0},
 B_e(X)=#{n0≤n≤X : n!+c is not e-free}.
All owners in these rows are exterior p>n: if p≤n and p∤c there is no divisibility, while for p|c squarefreeness gives v_p(c)=1 and n>2|c| gives v_p(n!)≥2, so v_p(n!+c)=1. Finitely many earlier nonzero shifted values add only finitely many bank primes and do not affect any conclusion. Zero earlier shifted values, if any, are simply omitted. Let
 A_e=limsup_(Y→∞) W_e(Y)(loglog Y)^2/log Y ∈[0,+∞].
Then
                   limsup B_e(X)/X ≤ min(1, 2A_e/e).                  (1)
For A_e=+∞ the statement is tautological. Thus A_e<e/2 gives lower natural density of e-free rows at least 1−2A_e/e>0. At square depth e=2 the sufficient threshold in (1) is A_2<1, and eventual nonsquarefreeness requires A_2≥1. In particular a subcritical o(log Y/(loglog Y)^2) actual bank implies density-one e-freeness. No bound on p relative to n is imposed except actual divisibility, and no cofactor assumptions or matching of owners are used.

A second sufficient condition is
            Σ_(p in actual e-owner bank) (loglog p)^2/log p <∞,        (2)
where any bounded initial prime set is ignored. Under (2), even the sum of reciprocals of all non-e-free rows converges; hence e-free rows have natural density one.

## 1. Uniform physical contact and gap bounds

Let M_e(p;X) be the number of n∈[n0,X] with p^e|n!+c. All such n<p. Order them n_1<⋯<n_m. Every pair of consecutive hits with gap h=n_(i+1)−n_i gives
 p^e | P_h(n_i)−1,       P_h(T)=∏_{j=1}^{h}(T+j).
Indeed (n_i+h)!=n_i! P_h(n_i) and n_i!≡(n_i+h)!≡−c modp^e, a unit since p>n0>|c|. The positive marker P_h(n_i)−1 is nonzero and <X^h, so
                h > e log p / log X.
Summing the consecutive gaps within [n0,X] gives
          M_e(p;X) ≤ 1+X log X/(e log p)                             (3)
for p with at least one contact.

There is also the classical elementary contact bound
          M_e(p;X) ≪ X^{2/3},                                      (4)
absolutely, already valid at ordinary depth. Proof: for m≥2, at least (m−1)/2 consecutive gaps are ≤2X/(m−1), since their sum is ≤X. For any fixed positive h, the polynomial P_h(T)−1 is monic of degree h in F_p[T], hence has at most h distinct roots modp. All starts n_i are distinct physical integers <p, so they are distinct residues; there are therefore at most h adjacent pairs of gap h for this p. Sum over h≤floor(2X/(m−1)) to obtain (m−1)/2 ≤ O((X/(m−1))²), yielding (4), with m=0,1 harmless. This is the standard factorial-fibre argument (e.g. Garaev–Luca–Shparlinski, arXiv:math/0403422, Thm12, as used in the earlier repository note factorial-low-cofactor-residue-profiles.md). At any interval T≤n≤2T the same proof uses length T and distinct n<p, giving M_e(p;[T,2T])≪T^{2/3} and ≤1+T log(2T)/(e log p). The constant e only helps gap bound (3).

## 2. Proof of (1), including the constant 2/e

Assume finite A=A_e, and fix an arbitrary ε>0. Put V(u)=W_e(exp u). By definition of the limsup, V(u)≤(A+ε)u/(log u)^2 for all sufficiently large real u. Every owner for a row ≤X has
 p^e≤X!+|c|, so log p≤U=(1/e)log(X!+|c|)∼X logX/e.
Let u0=X^{1/3} log X, which tends to infinity and is smaller than U for large X. Consequently log u0=(1/3+o(1))log X and log U=(1+o(1))log X.

Sum actual contact incidences over the bank; this bounds B_e(X) from above even if a row has several distinct e-th-power owners. For log p≤u0, (4) gives aggregate
 O(X^{2/3}V(u0))=O_{A,ε}(X/log X)=o(X).
For log p>u0, the first-contact '1' terms of (3) cost at most V(U)=O_{A,ε}(X/log X)=o(X), whether or not each bank prime actually occurs below X. Remaining terms are bounded by
                    (X log X/e) Σ_(u0<log p≤U, p in bank) 1/log p.
Stieltjes partial summation (or ordinary Abel summation in variables u_p=log p) gives
 Σ 1/log p = V(U)/U−V(u0)/u0+∫_(u0)^U V(t)/t² dt
          ≤ (A+ε)/(log U)^2 +(A+ε)(1/log u0−1/log U)
          = (2(A+ε)+o(1))/log X.
Therefore B_e(X)≤ (2(A+ε)/e+o(1))X. Take limsup and let ε→0. Together with B_e(X)≤X this gives (1), without any imported large-prime cutoff. The constant comes from the physical fibre exponent 2/3 (transition log p~X^{1/3}log X) and the actual depth-e gap, not a heuristic model. Any separate improved physical bound O(X^{1−γ}) with fixed 0<γ<1 would replace the leading 2 by 1/γ−1 in (1) by choosing u0=X^γ log X. We do not claim that such an improved bound is available.

### Local-scale strengthening
For a large X keep U=(1/e)log(X!+|c|), u0=X^(1/3)log X, and set
 A_X = sup_{u0≤u≤U} V(u)(log u)^2/u .
Then uniformly
                     B_e(X)/X ≤ (2/e+o(1)) A_X.                    (6)
Indeed the preceding summations use only V(u0) and V(t) for t∈[u0,U], all bounded by A_X t/(log t)^2. The low-prime and first-contact terms are O(A_X X/log X); partial summation contributes (2/e+o(1))A_X X. All error constants in these geometric expressions are independent of A_X; if A_X=0 there are no bank primes ≤exp U and B_e(X)=0. Thus every large X with bad-row proportion at least δ>0 contains a bank-count scale Y=exp(u), u0≤u≤U, with W_e(Y)(loglog Y)^2/log Y≥eδ/2−o(1) (supremum can be approximated if needed). This is stronger than a bare limsup restriction under eventual badness, requiring such a high-inventory scale in every sufficiently large specified window.

### Stronger finite covering-bank version
For each X, let S_X be any subset of the non-e-free physical rows n0≤n≤X. Choose any finite distinct prime bank C_X consisting of actual owners of rows in [n0,X], such that every row of S_X has at least one p^e owner in C_X. For example, choose just one owner per row of S_X and deduplicate the choices. Let V_X(u)=#{p∈C_X:log p≤u}, and put A_X^phys=sup_{u0≤u≤U} V_X(u)(log u)^2/u. Then uniformly over these choices,

              |S_X|/X ≤ (2/e+o(1)) A_X^phys.                         (7)

The proof of (6) applies unchanged: sum M_e(p;X) only over C_X, which counts at least one incidence per row of S_X, and in all three summations replace V by V_X. All the cutoff and error terms are independent of the choice of bank. Thus the necessary high-inventory scale under eventual non-e-freeness is already realized within the rows up to X, even for any chosen covering subbank, rather than depending on unseen future rows. This stronger finite statement also requires no count hypothesis.

## 3. Proof of (2) implies harmonic sparsity

Write u=log p for a sufficiently large owner prime. Any hit n has p^e≤n!+|c|, so n≥u/(2log u) for large u: otherwise log(n!+|c|)≤n log n+O_c(1)≤u/2+O_c(1)<e u. Also n<p, but it suffices to sum upper bounds to infinity. Consider dyadic windows [T,2T] starting at T0=u/(4log u), doubling T each time (rounding endpoints, or overlapping inclusive boundaries, only increases the upper bound). This covers all possible n. For T≤u³, (3) restricted to this window gives total reciprocal-hit weight ≤1/T + log(2T)/(e u). There are O(log u) such windows, log(2T)≪log u in this range, and the geometric sum of 1/T is O(log u/u). Their total is O((log u)^2/u). For T>u³, (4) gives weight O(T^{−1/3}), whose geometric tail is O(1/u). Hence uniformly for each such prime
   Σ_(n≥n0, p^e|n!+c) 1/n ≪ (log u)^2/u = (loglog p)^2/log p.         (5)
Finitely many small p each have finitely many hits because n<p. By nonnegative summation, the reciprocal sum over non-e-free rows is bounded by Σ_p Σ_hits 1/n, which is finite under (2). This implies natural density zero: for arbitrary M and X>M, the number of bad rows in (M,X] divided by X is at most their tail reciprocal sum over n>M. Let X→∞ and then M→∞. Thus e-free rows have density one.

Scope: W_e counts all actual owner primes over all admissible factorial indices, not all primes with abstract congruence order or arbitrary smooth neighboring values. No upper bound of the required strength is known here. (1) and (2) are direct sufficient criteria and necessary actual-bank restrictions for eventual failure, obtained by combining physical contact bounds with logarithmic counting. They do not settle #1102 because arbitrary many actual first-contact primes remain possible.