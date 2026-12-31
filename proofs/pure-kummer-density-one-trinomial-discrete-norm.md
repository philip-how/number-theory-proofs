# Density-one arbitrary trinomial supports: discrete sparse norm convergence

This is complementary to the [short modular relation obstruction](pure-kummer-sparse-trinomial-short-relation-resultant.md). It reaches the generic square-root relation scale **in density over exponent pairs**, with polynomially growing coefficient heights, by directly controlling the very small samples of the original sparse resultant. No assertion about all exponent pairs or arbitrary coefficient heights is made.

## 1. Statement

Fix coprime integers 2≤a<c and any 0<ζ<1/6. Run n through sufficiently large prime exponents, so T^n+c is irreducible, θ^n=−c, K=Q(θ). In fact choose a prime q|c and let e=v_q(c)>0. For prime n>e, all roots have q-adic valuation e/n. The nonzero constant term of any monic rational factor of degree d has valuation de/n, an integer, forcing n|d and hence irreducibility. For all but
```
O_(c,ζ)(n^(5/3+2ζ) log(2n)+n^(3/2))
                                                               (1)
```
of the ordered exponent pairs 0<k<l<n, simultaneously for *every* triple A,B,C of nonzero integers of height M=max(|A|,|B|,|C|)≤n^ζ, the element
```
γ=A+B θ^k+C θ^l
```
cannot be a proper integral divisor of a−θ with norm coprime to nac. This covers density one among all such pairs (the exceptional count is o(n²)). In particular the norm bound is uniform at growing coefficient heights. The proof is unconditional.

We prove a stronger norm estimate: on the retained supports, after dividing the log absolute norm by n,
```
(1/n) log |N γ| = m_2(A+B c^(k/n) U+C c^(l/n) V)+o(1)           (2)
```
uniformly in the coefficient triples, where m_2 is the ordinary two-variable logarithmic Mahler measure on the unit torus. This is not a generic torsion logarithmic equidistribution assertion for arbitrary hypersurfaces; the two-angle linear solve for this particular trinomial is essential.

## 2. Counting an exceptionally small conjugate

Use the conjugates θ_j=c^(1/n) exp(iπ(2j+1)/n), 0≤j<n. For a fixed coefficient triple consider bad pairs (k,l) for which
```
|A+B θ_j^k+C θ_j^l| < n^(-3)
                                                               (3)
```
for at least one j. We claim O_c(n^(5/3) log(2n)) bad pairs, **uniformly over all nonzero integer coefficients** (no height bound in this claim).

For odd prime n there is one real conjugate j=(n−1)/2. For that root, fix k and a parity of l. Its value as a function of l is a fixed constant plus ±C c^(l/n), monotone with derivative of magnitude at least log(c)/n. Thus for n sufficiently large at most one l of each parity can satisfy (3). This gives O(n) such pairs.

At all other conjugates, t=2j+1 is invertible mod 2n. Let i,h be residues tk,tl modulo 2n in [0,2n), and x=π i/n,y=π h/n. Necessarily sin(y−x)≠0: otherwise t(l−k)≡0 or n mod2n, and invertibility and odd t would give l−k≡0 or n mod2n, impossible. Its absolute value is at least sin(π/n)≫1/n. Solving the real two-by-two system for the two signed amplitudes in (3) gives
```
c^(k/n) = −A sin y/(B sin(y−x)) + O_c(n^(-3)/|sin(y−x)|),
c^(l/n) =  A sin x/(C sin(y−x)) + O_c(n^(-3)/|sin(y−x)|).
                                                               (4)
```
The errors are uniform since |B|,|C|≥1. The main terms must both be positive and bounded away from zero, since the true amplitudes lie in [1,c] and the errors are O(n^-2). Thus i,h uniquely determine k,l among the integer range, for sufficiently large n, by taking logs (the allowable error in k,l is O_c(1/n)<1/2). Once k,l are known there is at most one t because k is invertible mod n and t is the unique odd lift of its residue modulo n in [1,2n). Consequently each valid phase pair corresponds to at most one bad triple (k,l,j).

The first equation in (4) gives the necessary fractional-part condition
```
|| n f(i,h)|| ≤ C_c/n,
f(i,h)= log_c |A sin(π h/n)/(B sin(π(h−i)/n))|,
                                                               (5)
```
where ||·|| is distance to the nearest integer. We can ignore h=0,n because then the main term in the first equation would vanish. For every other fixed h the dependence on the nonzero coefficient ratio A/B is a constant addend in f.

Partition i∈[0,2n) with nonzero denominator into dyadic bands |sin(π(h−i)/n)| in [s,2s], 1/n≲s≤1. There are O(log n) bands and O(1) intervals per band, each with length O(ns) (for s bounded below this just means O(n), and for small s it follows from the simple sine zeros). On each real interval the second derivative in the real index i of m n f(i,h), for positive integer Fourier mode m, is
```
(m π²/(n log c)) csc²(π(h−i)/n) ≍_c m/(n s²).
```
Hence the classical van der Corput second derivative estimate (if λ≲|F''|≲λ, length L, then sum bound O(L sqrtλ+1/sqrtλ), with fixed comparison constants; e.g. [Mayrand, Senécal & St-Amant, Theorem 4.5](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/5A6D23B43284DC7F32119620C9E43A91/S0305004121000712a.pdf/asymptotics_of_sloshing_eigenvalues_for_a_triangular_prism.pdf)) gives
```
|Σ_band e^(2π i m n f(i,h))| ≪_c sqrt(mn)+s sqrt(n/m)
```
per interval. The bound is valid even when its right side exceeds the length. Summing all intervals is O_c(log(2n) sqrt(mn)) for m≥1. All constants are uniform in h and the integer coefficients.

Apply the classical Erdős–Turán discrepancy inequality to the fractional parts of n f(i,h) in this domain. With cutoff H=floor n^(1/3), the number lying within C_c/n of an integer is at most
```
O_c(1+n/H+Σ_(1≤m≤H) (log(2n) sqrt(mn))/m)
                            =O_c(n^(2/3) log(2n)).
```
(The two small intervals near zero and one may be counted separately.) There are fewer than 2n possible h. By uniqueness of the phase-pair lift and the O(n) real case, the number of pairs admitting (3) is O_c(n^(5/3) log(2n)), as claimed.

For uniform exclusion over all coefficient triples, it is important not to union the nonreal phase counts over C. Fix the signed ratio A/B instead. The first equation of (4) alone determines k uniquely, because its positive main term and error bound depend only on the fixed ratio and the absolute uniform error O_c(n^-2). Then i≡tk mod n and prime n with 0<k<n determine t mod n, hence its unique odd lift in [1,2n). In the nonreal case t is a unit mod n; h≡tl mod n then determines l uniquely in (0,n). The second equation of (4) only filters the resulting pair. Thus for each signed ratio A/B, each admissible phase pair (i,h) contributes at most one pair (k,l) even when C is allowed to vary over all nonzero integers. Condition (5) and its discrepancy estimate depend only on A/B. There are O(n^(2ζ)) possible signed ratios with |A|,|B|≤n^ζ. The nonreal exceptional count after the union is therefore O_c(n^(5/3+2ζ) log(2n)). At the real conjugate we use the earlier O(n) estimate for each triple, costing O(n^(1+3ζ)); for ζ<1/6 this is absorbed in the former bound. On all remaining pairs, for every such triple,
```
min_j |A+B θ_j^k+C θ_j^l|/M ≥ n^(−3−ζ).
                                                               (6)
```
This is a mean-free, pointwise-in-each-retained-pair small-value bound; we do not assume cancellation of the small values.

## 3. Discrete torus measures for large relation supports

Let D be the shortest positive L1 length |u|+|v| of a nonzero integer relation uk+vl≡0 mod n. For prime n and any fixed nonzero vector of length <n, the relation has at most n solutions (k,l) mod n, because at least one coefficient is invertible mod n. Thus there are O(n L²) pairs with D≤L. Delete all such pairs for L=floor n^(1/4), at a cost O(n^(3/2)). This completes the deletion count (1).

For each retained pair, consider the probability measure μ on the two-torus with n equally weighted samples
```
(U_j,V_j)=(exp(iπ(2j+1)k/n),exp(iπ(2j+1)l/n)).
```
The Fourier coefficient of every nonconstant integer character (u,v) with |u|+|v|<D vanishes, by geometric summation over j. Uniform Haar measure ν has the same Fourier coefficients there. Put R=floor n^(1/4)/4. Every trigonometric polynomial of bidegree at most R has equal integrals against μ and ν. For any Lipschitz function g on the torus, convolving with the tensor product of the degree-R Fejér kernels gives such a polynomial with sup error O(Lip(g) log(2R)/R). Indeed the first circular-distance moment of the normalized Fejér kernel is O(log(2R)/R), by its usual O(min(R,1/(R x²))) bound, and tensorization adds the two errors. Therefore
```
|∫g dμ−∫g dν| ≤ C Lip(g) log(2R)/R.                         (7)
```
This estimate is uniform in all retained support pairs.

Normalize the polynomial by its coefficient height:
```
P(U,V) = (A+B c^(k/n)U+C c^(l/n)V)/M.
```
Its coefficient maximum is in [1,c], so its modulus is uniformly O_c(1) and uniformly Lipschitz. An elementary sublevel estimate suffices here: ν{|P|≤ε}≪ ε (and in particular ≪ ε^(1/2)) for 0<ε≤1. Write P=a₀+b₀U+c₀V. If both |b₀| and |c₀| are less than 1/4, then |a₀|=1 by the normalization, so |P|>1/2 and the claimed bound follows. Otherwise, say |b₀|≥1/4, fix V, and vary U around the unit circle. When the sublevel set is nonempty, choose any U₀ in it; all other U in it have |U−U₀|≤2ε/|b₀| by the triangle inequality. For ε≤1/8 the resulting arc has normalized length O(ε), uniformly in V. For larger ε the probability bound 1 suffices. Integrating in V proves the estimate; the case |c₀|≥1/4 is identical with the two variables exchanged. For 0<ε≤1/2, use a Lipschitz cutoff equal to one on |P|≤ε, zero on |P|≥2ε, linear between, in (7). Its Lipschitz constant is O_c(1/ε). This bounds the discrete sublevel mass by
```
μ{|P|≤ε} ≤ C_c (ε^(1/2)+log(2R)/(R ε)).                     (8)
```
In particular we have not invoked any deep equidistribution theorem for a singular function on this discrete set.

For fixed T>1, g_T=max(log|P|,−T) is Lipschitz O_c(e^T), so its discrete and continuous integrals differ by O_c(e^T log(2R)/R). The discarded continuous log tail is O_c(e^(−T/2)), by integrating the Haar sublevel estimate. The discarded discrete tail has the exact layer-cake bound
```
∫_(T)^((3+ζ)log n) μ{|P|<e^(−t)} dt
```
by (6). On [T,(log R)/2], use (8), giving O_c(e^(−T/2)+log(2R)/sqrt R). On the rest of the range simply bound the sublevel mass by its value at ε=R^(-1/2), which is O_c(R^(-1/4)+log(2R)/sqrt R). This contributes o(1) because the interval has length O(log n) and R is a positive power of n. Therefore, fixing T then sending n→∞ and finally T→∞, uniformly over all retained pairs and allowed triples,
```
∫log|P| dμ−∫log|P| dν=o(1).
```
Restore the common log M to both sides. The discrete integral is (1/n)log|N γ| by irreducibility, proving (2).

## 4. Exclusion of actual proper divisors

As in the short-relation theorem, Jensen gives a uniform η_(a,c)>0 such that for all the present nonzero integer triples and exponent pairs,
```
m_2(A+B c^(k/n) U+C c^(l/n) V) ≥ (l/n)log a+η_(a,c).
```
Indeed for l/n≥δ use the lower bound log|C|+(l/n)log c; for l/n<δ and M≥2 use log M≥log 2. For M=1 and l/n tending to zero the measure approaches m_2(1+U+V)>0 by continuity, and the latter is positive since Jensen gives mean log^+|1+U|. Choosing fixed small δ covers all cases. Coefficient signs are irrelevant by rotations and overall multiplication.

Thus on retained supports log|Nγ|≥l log a+ηn/2 for all sufficiently large n, simultaneously over the allowed triples. Suppose γ were a proper integral divisor of a−θ with norm coprime to nac, and put G(T)=A+B T^k+C T^l. For each rational prime q dividing Nγ we have q∤nc, so q does not divide the discriminant of T^n+c and hence does not divide the index of Z[θ] in O_K. In the factorization of q in O_K, exactly one prime P with θ≡a mod P can divide a−θ: it corresponds to the simple linear factor T−a of T^n+c mod q. It is unramified and has residue degree one. All valuations of γ above q are thus zero except v_P(γ)=v_q(|Nγ|). Since v_P(θ−a)≥v_P(γ), the polynomial identity G(θ)−G(a)∈(θ−a)O_K implies v_P(G(a))≥v_P(γ), and on rational integers v_P=v_q. Therefore |Nγ| divides G(a).

The nonvanishing of G(a) also follows from the retained-support condition. If G(a)=0, then a^k|A, hence k≤log_a M. Moreover |C|a^(l−k)=|B+A/a^k|≤2M, giving l−k≤log_a(2M). In particular the nonzero relation (u,v)=(l,−k) would have length k+l=O(log n), contradicting D>floor(n^(1/4)) for sufficiently large n. Thus 0<|G(a)|≤3M a^l. Divisibility by |Nγ| contradicts the preceding lower bound since log M≤ζ log n. This proves (1).

The theorem gives a genuine density-one restriction on arbitrary three-point supports, including typical long modular relations. It need not exclude a particular support: the exceptional set could contain the actual square-owner generators. Nor does it remove the polynomial coefficient-height bound simultaneously over all triples. It does not solve either fixed-shift squarefree-infinitude question.

AI-assisted research note; no independent human or formal verification is claimed.
