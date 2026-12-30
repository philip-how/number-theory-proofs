# Extension: exact assigned exterior depths with a common middle-band multiplier

AI-assisted proof note, 30 December 2026. This extends the fixed-square congruence diagnostics to arbitrary fixed assigned depths at distinct exterior primes and ensures that an assigned prime belongs to at most its own label. It is still a theorem about perturbed factorials n!u, not the original factorial.

Fix b∈(exp(−1/2),1); let a=a(b)>0 be supplied by the [two-tail smooth owner diagnostic](https://github.com/philip-how/number-theory-proofs/blob/11654ebf58d810fa87906ac6f8356c344bd3612c/proofs/factorial-two-tail-smooth-owner-diagnostic.md). Fix a number K of distinct labels (n_i,c_i), with positive integer rows n_i∈[N−H_N,N], H_N=o(N/log N), and fixed nonzero integer shifts c_i; distinct labels means the design never repeats both the same row and the same shift. Fix integers h_i≥0, independent of N. For all sufficiently large N one may choose distinct primes p_i∈(N,2N] and one positive integer u, every prime factor of u in (N^a,N^b], with log u=O_(b,K,h_i)(log²N), such that
```
v_(p_i)(n_i!u+c_i)=h_i for every i,
v_(p_i)(n_j!u+c_j)=0 for j≠i.
```
In particular h_i=2 prescribes an actual owner of exact depth two, h_i=1 prescribes a simple factor, and h_i=0 keeps the assigned prime disjoint from all labels. Each n_i!u remains n_i-smooth and has exactly the original factorial valuations at primes ≤N^a or >N^b, including all exact-once high primes. The common multiplier preserves the scaled factorial recurrence between every pair of rows. No assertion excludes exterior square factors at unassigned primes.

## 1. Character cancellation for fixed prime-power moduli

The q-van der Corput lemma from the [previous smooth diagnostic](https://github.com/philip-how/number-theory-proofs/blob/30da33374f925f92f9e69db7d90a359393d91233/proofs/factorial-smooth-finite-menu-owner-diagnostic.md) remains valid for M=∏_(i≤K)p_i^(f_i) with p_i∈(N,2N] distinct and fixed positive exponents f_i. Write F=Σ_i f_i fixed for this section.

For every nonprincipal Dirichlet character χ mod M, every ambient Y∈[N^(1+ε),N^C] for fixed C>1+ε>1, and interval I of length at most Y, its sum is O_(F,ε,C)(Y N^(−δ)) for some δ>0. To see this, write χ=∏χ_i by CRT and let p_i^b be the conductor of χ_i (b≤f_i, b=0 denotes principal). On p_i-adic units the component agrees with its character of conductor p_i^b. For b≥2 its restriction to principal units has the exact form
```
χ_i(1+p_i z)=e_(p_i^(b−1))(A_i log_p(1+p_i z)/p_i),
```
where e_q(w)=exp(2πi w/q), the argument is reduced modulo p_i^(b−1), log_p is the ordinary principal-unit p-adic logarithm, and A_i is a unit mod p_i (otherwise the conductor would be smaller). This follows from the log isomorphism on principal units for odd p_i. We may assume p_i>2F. Thus on a unit x,
```
χ_i(x+p_i h)/χ_i(x)=e_(p_i^(b−1))(A_i Σ_(ℓ=1)^(b−1) (−1)^(ℓ−1) p_i^(ℓ−1) h^ℓ/(ℓ x^ℓ)).
```
The omitted logarithm terms vanish modulo p_i^(b−1): for j≥b, valuation of p_i^(j−1)/j is j−1−v_(p_i)(j)≥b−1 since p_i>b. Denominators in the retained terms are units. This is a polynomial in h of degree ≤b−1.

Use multiplicative differences Δ_d f(x)=f(x+d) overline(f(x)). On units, the r successive differences with steps p_i h_1,…,p_i h_r are given by the additive r-fold finite difference of this polynomial (the constant χ_i(x) cancels for r≥1), evaluated at h=0 and exponentiated. Consequently r≥b kills the component identically on units. For a tame nonprincipal component (b=1) a single p_i-step difference kills it; principal components are already one on units. These statements remain true after arbitrary pre-existing shifted linear factors and conjugations, because applying the same finite differences to each shifted x separately gives the same cancellation wherever all arguments are units.

At exactly r=b−1 for a wild component b≥2, only the leading term survives. The r-fold difference of h^r is r!∏h_ν, so the final phase is
```
e_(p_i)( A_i (−1)^(b−2)(b−2)! (∏_(ν=1)^(b−1) h_ν) x^(−(b−1)) ).
```
The coefficient is a unit whenever 1≤h_ν<p_i, since p_i>2F.

Select one nonprincipal surviving component χ_j, conductor p_j^b. Use f_i successive p_i-step van der Corput differences for each i≠j, killing all unwanted characters. In total these use r_0=Σ_(i≠j) f_i≤F−1 steps. Set parameter H=floor(N^η) for fixed 0<η<min(1,ε)/2; each base step is some p_i, and total shift range O_F(H N)=o(Y). The finite-interval iteration, proved in the previous diagnostic, bounds the 2^r-th power of the normalized original sum by O_F(H^−1+the normalized average of r-fold correlations), for any fixed number r of such steps. In the killed components the zero masks exclude O_F(Y/N+1) points on each final interval, because at most O_F(2^r) linear shifts occur per prime.

For the surviving component, subset sums of the first r_0 shifts are pairwise distinct modulo p_j except for O_F(H^(r_0−1)) tuples (none bad if r_0=0): any different subsets give a linear congruence nonzero in one step coefficient ±p_i mod p_j, fixing at most one corresponding h in [1,H). For a tame survivor b=1 stop here. Its complete sum modulo p_j is that of a multiplicative character of a rational function with distinct linear factors and exponents ±1, hence O_F(√p_j) by Weil, since the function is not a power of order equal to the character order. For a wild survivor b≥2, take b−1 additional p_j-step differences. At the good earlier tuples the just-derived formula applies separately at every shifted x+s, producing an additive phase over F_(p_j) with rational function C Σ_s (±1)/(x+s)^(b−1), C a nonzero residue from the product of the additional h values and factorial coefficient. All poles are distinct and have order exactly b−1<p_j. Therefore the rational function is not of Artin-Schreier form g^p−g+constant; Weil gives complete-sum bound O_F(√p_j) again. The final number of differencing steps is ≤F−1. Omitting zero masks, the remaining function is periodic modulo p_j. Full periods plus trivial leftover bound gives sum O_F(Y/√N+N), and masks add O_F(Y/N+1). In the bad earlier tuples use the trivial bound O(Y), with proportion O_F(1/H). Thus the normalized average of correlations is O_F(N^−1/2+N/Y+H^−1), yielding a fixed power saving after ≤F−1 differences since Y≥N^(1+ε). If no differences are used (one surviving tame component only), direct periodic completion suffices. This proves the lemma including imprimitive characters and uniformity in ambient lengths.

## 2. Middle-band smooth multiplier for the new modulus

The two-tail smooth-owner diagnostic used only such uniform character cancellation for lengths Y∈[N^(1+ρ/2),N^(1+ρ)] with t=1+ρ∈(1,min(2b,b√e)), and the polynomial bound on the finite modulus group size. Replace its M=∏p_i² by the present M≤(2N)^F; the rough-character approximation via the same dimension-one fundamental sieve is unchanged, as is the majority argument keeping only prime factors in (N^a,N^b]. Every retained integer is a unit mod M. Thus all nonprincipal Fourier coefficients of the uniform distribution on the middle-band smooth-rough sample set have modulus ≤θ<1 uniformly, with θ depending only on the fixed b and parameter choices. Taking C_(b,F) log N independent samples realizes every specified unit class u modulo M (error θ^k<1/φ(M)). Their product has the stated prime support and logarithmic height O_(b,F)(log² N). No GRH is needed. Here a=a(b) can be exactly the previous choice, because only the strength of power cancellation changes, not the sieve levels or smooth-majority estimates.

## 3. Avoiding CRT label collisions and assigning depths

For distinct labels (n_i,c_i),(n_j,c_j), equality of the forbidden roots −c_i/(n_i!) and −c_j/(n_j!) mod an exterior prime p>N occurs only if p divides the nonzero integer
```
c_i · ∏_(k=n_i+1)^(n_j) k − c_j       (if n_i≤n_j),
```
or the analogous reversed expression. The integer is nonzero for large N: at equal rows the shifts differ, and at distinct rows the product tends to infinity while shifts are fixed nonzero. Its logarithmic height is O((H_N+1)log N), so it has at most O(H_N+1) distinct prime divisors exceeding N by the elementary product bound. The finite union over all pairs therefore forbids o(N/log N) primes in the pool (N,2N] (including the bounded H_N case), and PNT leaves enough primes to choose all p_i distinct and avoid all collisions. Also p_i∤c_j n_j! for every j eventually.

For h_i≥1 set f_i=h_i+1 and prescribe modulo p_i^(f_i)
```
u ≡ (p_i^(h_i)−c_i)/(n_i!).
```
This is a unit class and forces v_(p_i)(n_i!u+c_i)=h_i exactly. Modulo p_i the chosen class is −c_i/(n_i!), and differs from every other label's forbidden class by construction, so none of those other labels has a factor p_i. When h_i=0 set f_i=1 and prescribe any unit modulo p_i avoiding all finitely many forbidden classes (possible since p_i≫K); then every label has depth zero at this prime. The classes combine by CRT to one reduced residue mod M. Apply Section 2 to realize it by u with the stated prime support and size. Because each n_i∼N and N^b<n_i/2 eventually, u is n_i-smooth and preserves both valuation tails and all high exact-once factors; the same u on all rows preserves scaled recurrence. This proves the claimed exact assigned-prime mask.

The window width restriction is only for choosing distinct exterior primes with no cross-label coincidences; for any finite row menu and owner primes already known to avoid those coincidences, the same CRT-plus-middle-band multiplier works whenever rows are comparable to N. No claim is made that unassigned primes occur only once, nor that u=1. In particular this cannot settle squarefree recurrence for actual shifted factorials.

## 4. Wider prime pool for arbitrary comparable rows

The theorem also applies to any fixed finite collection of distinct labels with rows ε_0 N≤n_i≤N for fixed ε_0>0, without the short-window hypothesis, if owner primes may be chosen in (N(log N)²,2N(log N)²]. Indeed each cross-label forbidden integer now has log height O(N log N), hence at most O(N) prime divisors in that pool. The pool has ≫N log N primes by PNT, so the finite union still leaves distinct eligible p_i.

The uniform character lemma remains power-saving for these p_i=N^(1+o(1)): finite step ranges H p_i=N^(1+η+o(1)) remain o(Y), each residue-field period remainder is O(N^(1+o(1)))=o(Y) with a fixed power saving for Y≥N^(1+ε), and the complete Weil contribution normalized by the length is O(p_i^(−1/2)). Tuple collision counts and all unit masks are as before. The modulus size is N^(F+o(1)), so the same rough-smooth character bias and Fourier sampling produce the desired middle-band multiplier of log height O(log²N). As N^b<ε_0 N/2 eventually, the exact valuation tails, each row's smoothness and the scaled factorial recurrence all continue to hold. This gives exact assigned masks across arbitrary fixed comparable row menus, with exterior owners at the stated wider height scale.
