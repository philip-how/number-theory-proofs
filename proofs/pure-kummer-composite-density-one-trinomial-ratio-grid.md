# Density-one trinomial norm convergence at arbitrary irreducible composite exponents

This extends the [prime-exponent density-one norm theorem](pure-kummer-density-one-trinomial-discrete-norm.md) to all exponents for which the binomial field has the indicated full degree. The nonprimitive conjugates are counted on smaller phase grids, and a coefficient-ratio union with a divisor-conditioned discrepancy argument retains the same height range as in the prime case. No generic square-owner exclusion is asserted.

## 1. Statement

Fix coprime integers 2≤a<c and 0<ζ<1/6. Let n→∞ through arbitrary integers for which T^n+c is irreducible over Q, and write θ^n=−c and K=Q(θ). For example, irreducibility holds whenever there is a rational prime q|c with gcd(n,v_q(c))=1: all roots have q-adic valuation v_q(c)/n, so a monic rational factor's degree must be divisible by n. In particular this hypothesis holds for every n when c=3.

For each n there is an exceptional set of pairs 0<k<l<n, of cardinality
```
O_(c,ζ,ε)(n^((12+12ζ)/7+ε))                                  (1)
```
for every ε>0. One may alternatively use the bound
```
O_(c,ζ)(n^(5/3+3ζ) log(2n)+n^(3/2) log(2n)).                 (1a)
```
Thus for every fixed ζ<1/6 the exceptional set has size o(n²), by choosing ε sufficiently small in (1). Simultaneously for every retained pair and all nonzero integer coefficients A,B,C with height M=max(|A|,|B|,|C|)≤n^ζ (writing γ=A+B θ^k+C θ^l),
```
(1/n) log |N_(K/Q)(A+B θ^k+C θ^l)|
  = m_2(A+B c^(k/n) U+C c^(l/n) V)+o(1),                       (2)
```
uniformly in these coefficients and supports. Here m_2 is the ordinary two-variable logarithmic Mahler measure. Consequently no such trinomial can be a proper integral divisor of a−θ whose norm is coprime to nac.

## 2. Small samples on reduced phase grids

Use the n conjugates θ_j=c^(1/n) exp(iπ(2j+1)/n), 0≤j<n. Call a support bad for a fixed triple if some j satisfies
```
|A+B θ_j^k+C θ_j^l| < n^(-3).                                   (3)
```
Write t=2j+1, d=gcd(t,n), N=n/d, t'=t/d. Since t is odd, d is odd and t' is a unit modulo 2N. Let i,h∈[0,2N) be the residues t'k,t'l modulo 2N and x=πi/N, y=πh/N. We count support pairs, not their multiplicities over j.

### 2.1. Collinear phases

If sin(y−x)=0, the two nonconstant terms lie on the same real line in C. Rotate by exp(−ix). The imaginary part of the resulting trinomial is −A sin x. If sin x≠0, then |A sin x|≥sin(π/N)≫1/N, contradicting (3) for large n. For N=1 there are only real phases; the same conclusion holds. Thus x,y are integer multiples of π, which implies N|k,l since t' is a unit mod N. Write k=Nu, l=Nv. Because t' is odd, exp(ix)=(−1)^u and exp(iy)=(−1)^v, independently of t'. For a fixed k and a parity of v, the trinomial is a fixed real constant plus ±C c^(v/d), strictly monotone as a function of v, with derivative of magnitude at least log(c)/d. For large n, at most one such v can satisfy (3). There are at most d choices of k, hence O_c(d) bad pairs for this d and triple. Summing over odd d|n costs at most
```
O_c(Σ_(d|n) d)=O_c(n log(2n)),
```
using Σ_(N|n) 1/N≤Σ_(N≤n)1/N. This includes any real conjugate and does not assume n is odd.

### 2.2. Noncollinear phases and the all-triples union

If sin(y−x)≠0, then its magnitude is at least sin(π/N)≫1/N. Solving the two-angle real system gives
```
c^(k/n) = −A sin y/(B sin(y−x)) + O_c(N n^(-3)),
c^(l/n) =  A sin x/(C sin(y−x)) + O_c(N n^(-3)).               (4)
```
The more precise error has denominator |sin(y−x)| in place of the factor N; these stated bounds suffice. The constants are uniform since |B|,|C|≥1. Both main terms must be positive and in [1−o(1),c+o(1)] on an admissible phase pair. Taking logs, for fixed A/B and i,h the first equation determines k uniquely because the possible error in k is O_c(N/n²)≤O_c(1/n); likewise the second determines l uniquely if C is also fixed.

For a fixed ratio A/B, exclude h=0,N, since then the first main term would be zero. A necessary condition is
```
||n f(i,h)|| ≪_c N/n²,
f(i,h)=log_c |A sin(πh/N)/(B sin(π(h−i)/N))|.                 (5)
```
Partition i∈[0,2N) with nonzero sine denominator into dyadic bands |sin(π(h−i)/N)|∈[s,2s], where 1/N≲s≤1. There are O(log(2N)) bands, each consisting of O(1) intervals of length O(Ns). On each such real interval the second derivative of m n f(i,h), m a positive Fourier mode, has magnitude comparable (with constants depending only on c) to m n/(N²s²). The classical van der Corput second derivative estimate (an interval of length L and second derivative comparable to λ>0 gives a sum bound O(L sqrt(λ)+1/sqrt(λ))) yields an exponential sum bound
```
O_c(sqrt(mn)+ N s/sqrt(mn))
```
per interval; an interval of length less than one may simply be bounded trivially, with the same stated bound. Summing the bands and using N≤n gives O_c(log(2N) sqrt(mn)). The classical Erdős–Turán discrepancy inequality (interval count error O(J/H+Σ_(m≤H)|S_m|/m) for J samples and Fourier sums S_m), applied to (5), then bounds the number of admissible i for each h by
```
O_c(1+N/H+log(2N) sqrt(nH)).
```
The expected count in the target intervals is only O_c(1), since there are O(N) samples and their target total length is O_c(N/n²). When N≥sqrt(n), use H=max(1,floor((N²/n)^(1/3))) to get O_c(log(2N)(nN)^(1/3)); when N<sqrt(n), the trivial bound O(N) is at most this. There are O(N) possible h. Thus for each fixed d and ratio A/B the number of phase pairs satisfying the necessary condition is
```
O_c(n^(1/3) N^(4/3) log(2N)).                                 (6)
```
For a fixed full coefficient triple, the two equations in (4) uniquely determine both k,l from each phase pair, irrespective of whether multiple conjugates have that phase pair. Summing (6) over odd d|n costs O_c(n^(5/3)log(2n)), since Σ_(d|n) d^(-4/3)≤Σ_(d≥1)d^(-4/3)<∞. Including §2.1 preserves this usual count. The all-triples union over O(n^(3ζ)) triples therefore costs O_c(n^(5/3+3ζ)log(2n)); this proves the first term of (1a).

### 2.3. Improved ratio union via a divisor-conditioned grid

We can avoid the union over C while retaining the same density-one height range as in the prime theorem. Let G≥1 be a real cutoff. Discard supports for which both gcd(k,n)>G and gcd(l,n)>G. The number of k∈(0,n) with gcd(k,n)>G is at most n τ(n)/G by covering multiples of divisors exceeding G. Here τ(n) denotes the positive divisor count. Hence the number of discarded pairs is O(n² τ(n)²/G²).

For a fixed d,N, work first on the surviving supports with gcd(k,n)≤G, using the signed ratio A/B alone. Let
```
g=gcd(k,N)=gcd(i,N)≤G .
```
The equality follows from invertibility of t' modulo N. The possible phase indices i are multiples of g, and k is a multiple of g. From (4), the stronger necessary condition for such phases is
```
||(n/g) f(i,h)|| ≪_c N/(g n²).                                (7)
```
To count them we may enlarge the domain to all i=gr, r an integer in [0,2N/g), with nonzero sine denominator; enforcing exact gcd(i,N)=g would only reduce this count. Keep h fixed and partition r into the same sine bands. Their intervals have lengths O(Ns/g), and the second derivative of m(n/g) f(gr,h), now in the real index r, has magnitude comparable to
```
m n g/(N² s²).
```
The exponential sum estimate per interval becomes
```
O_c(sqrt(mn/g)+N s/sqrt(mng))=O_c(sqrt(mn/g)).
```
As before very short intervals are handled trivially; n/g≥1. Erdős–Turán applied to (7) now gives
```
O_c(1+(N/g)/H+log(2N) sqrt((n/g)H)).
```
Here the expected count term is O_c(1). When N²≥ng, choose H=max(1,floor((N²/(ng))^(1/3))); this gives O_c(log(2N)(nN/g²)^(1/3)) per h. When N²<ng the trivial O(N/g) bound is at most this. Summing over h gives the refined phase count
```
O_c(n^(1/3) N^(4/3) g^(-2/3) log(2N)).                         (8)
```
For a fixed admissible phase pair and ratio A/B, (4) determines k uniquely, independent of C. Its congruence t'k≡i mod N has at most g residue solutions for t' mod N; only the invertible ones can contribute. Each such t' determines l uniquely mod N from t'l≡h mod N, and that residue has at most d lifts in (0,n). Different odd lifts modulo 2N cannot add any further l, since all these l lie in this already counted mod-N residue class. Therefore there are at most gd support pairs per phase pair with the fixed ratio, independently of C. Multiplying (8) by gd and summing over g|N, g≤G, then odd d|n, bounds the number of bad pairs for one ratio by
```
O_c(n^(5/3) log(2n) Σ_(d|n)d^(-1/3) Σ_(g|n/d,g≤G) g^(1/3))
  = O_c(n^(5/3) G^(1/3) τ(n)² log(2n)).
```
There are O(n^(2ζ)) possible signed ratios A/B from the height bound. The remaining supports with gcd(l,n)≤G are handled identically by interchanging k,B with l,C and fixing A/C, without needing k<l in this counting argument. The total exceptional count for all triples is thus at most
```
O_c(n^(5/3+2ζ) G^(1/3) τ(n)² log(2n)
    + n² τ(n)²/G² + n^(1+3ζ) log(2n)),                        (9)
```
where the last term accounts for all degenerate phases from §2.1.

Set Δ=1/3−2ζ>0 and G=n^(3Δ/7). The first two terms in (9), ignoring divisor and logarithmic factors, both have exponent 2−6Δ/7=(12+12ζ)/7. Since τ(n)=O_ε(n^ε) for every ε>0, those factors can be absorbed into an arbitrary further power n^ε (using a smaller exponent in the divisor bound). To recall the elementary divisor bound, for sufficiently large primes p one has ν+1≤2^ν≤p^(εν/2), and the finitely many smaller primes each have bounded (ν+1)/p^(εν/2) over ν≥0. Multiplying gives the claim. The collinear term has exponent 1+3ζ<3/2 and is smaller than the main exponent. This proves (1), apart from the additional short relation deletion below.

Under either counting method, on retained pairs every allowed coefficient triple satisfies
```
min_j |A+B θ_j^k+C θ_j^l|/M ≥ n^(−3−ζ).                        (10)
```

## 3. Discrete torus measures for large relation supports

Let D be the shortest positive L1 length |u|+|v| of a nonzero integer relation uk+vl≡0 mod n. For any fixed nonzero (u,v) of length at most L<n there are exactly n gcd(u,v,n) solutions (k,l) modulo n, by taking the kernel size of this homomorphism from (Z/nZ)² to Z/nZ. The identity gcd(u,v,n)=Σ_(b|gcd(u,v,n)) φ(b), with φ Euler's totient, bounds the total over all such vectors by
```
Σ_(0<|u|+|v|≤L) n gcd(u,v,n)
 ≤ C n Σ_(1≤b≤L,b|n) φ(b) (L/b)²
 ≤ C n L² log(2L).
```
Indeed b divides both coordinates and, as the vector is nonzero, b≤L; there are O((L/b)²) nonzero vectors in the resulting smaller diamond. Delete all pairs with D≤L=floor(n^(1/4)), at a cost O(n^(3/2)log(2n)), as included in (1a) and dominated in (1).

For each retained pair, consider the probability measure μ on the two-torus with n equally weighted samples
```
(U_j,V_j)=(exp(iπ(2j+1)k/n),exp(iπ(2j+1)l/n)).
```
The Fourier coefficient of every nonconstant integer character (u,v) with |u|+|v|<D vanishes, by geometric summation over j. Uniform Haar measure ν has the same Fourier coefficients there. Put R=floor(floor(n^(1/4))/4). Every trigonometric polynomial of bidegree at most R has equal integrals against μ and ν. For any Lipschitz function g on the torus, convolving with the tensor product of the degree-R Fejér kernels gives such a polynomial with sup error O(Lip(g) log(2R)/R). Indeed the first circular-distance moment of the normalized Fejér kernel is O(log(2R)/R), by its usual O(min(R,1/(R x²))) bound, and tensorization adds the two errors. Therefore
```
|∫g dμ−∫g dν| ≤ C Lip(g) log(2R)/R.                         (11)
```
This estimate is uniform in all retained support pairs.

Normalize the polynomial by its coefficient height:
```
P(U,V) = (A+B c^(k/n)U+C c^(l/n)V)/M.
```
Its coefficient maximum is in [1,c], so its modulus is uniformly O_c(1) and uniformly Lipschitz. An elementary sublevel estimate suffices here: ν{|P|≤ε}≪ ε (and in particular ≪ ε^(1/2)) for 0<ε≤1. Write P=a₀+b₀U+c₀V. If both |b₀| and |c₀| are less than 1/4, then |a₀|=1 by the normalization, so |P|>1/2 and the claimed bound follows. Otherwise, say |b₀|≥1/4, fix V, and vary U around the unit circle. When the sublevel set is nonempty, choose any U₀ in it; all other U in it have |U−U₀|≤2ε/|b₀| by the triangle inequality. For ε≤1/8 the resulting arc has normalized length O(ε), uniformly in V. For larger ε the probability bound 1 suffices. Integrating in V proves the estimate; the case |c₀|≥1/4 is identical with the two variables exchanged. For 0<ε≤1/2, use a Lipschitz cutoff equal to one on |P|≤ε, zero on |P|≥2ε, linear between, in (11). Its Lipschitz constant is O_c(1/ε). This bounds the discrete sublevel mass by
```
μ{|P|≤ε} ≤ C_c (ε^(1/2)+log(2R)/(R ε)).                     (12)
```
In particular we have not invoked any deep equidistribution theorem for a singular function on this discrete set.

For fixed T>1, g_T=max(log|P|,−T) is Lipschitz O_c(e^T), so its discrete and continuous integrals differ by O_c(e^T log(2R)/R). The discarded continuous log tail is O_c(e^(−T/2)), by integrating the Haar sublevel estimate. The discarded discrete tail has the exact layer-cake bound
```
∫_(T)^((3+ζ)log n) μ{|P|<e^(−t)} dt
```
by (10). On [T,(log R)/2], use (12), giving O_c(e^(−T/2)+log(2R)/sqrt R). On the rest of the range simply bound the sublevel mass by its value at ε=R^(-1/2), which is O_c(R^(-1/4)+log(2R)/sqrt R). This contributes o(1) because the interval has length O(log n) and R is a positive power of n. Therefore, fixing T then sending n→∞ and finally T→∞, uniformly over all retained pairs and allowed triples,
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

## 5. Rational coefficients: density-one normalized integral basis

The following result also holds for every fixed support size r≥2. Let c≥2 be a fixed integer, and let n run through the full-degree binomial fields as above. For all but O_(c,r)(n^(r−2) log(2n)) of the increasing supports
```
0=m_1<m_2<...<m_r<n
```
the following equivalence holds for every rational coefficient vector:
```
γ=Σ_i b_i θ^(m_i) is an algebraic integer
    iff b_i D_(m_i)∈Z for every i,
D_m=∏_(p|c) p^(floor(m v_p(c)/n)).                            (13)
```
In particular for squarefree c all retained rational sparse coefficients of any integral γ are themselves integers. The count is independent of the heights and denominators.

To prove necessity, use the [arbitrary sparse support integrality bound](pure-kummer-rational-sparse-support-integrality.md) with a primitive n-th root of unity ω:
```
v_p(b_i) ≥ −floor(m_i v_p(c)/n + Σ_(j≠i) v_p(1−ω^(m_j−m_i))).
```
For p∤n the sum vanishes. For p|n its only nonzero terms are those where the additive order D of the exponent difference modulo n is a pure p-power; such a term equals 1/φ(D)≤2/D. Write e=v_p(c). The floor can exceed floor(m_i e/n) only if at least one term in the sum is ≥δ_i/(r−1), where
```
δ_i=1−{m_i e/n}>0.
```
Thus a bad ordered pair of support exponents must have difference of pure p-power additive order
```
D≤2(r−1)/δ_i.                                                (14)
```

If p∤c or m_i=0, the threshold δ_i is 1. Only finitely many orders D≤2(r−1) can qualify, uniformly in n and p. Each difference with specified order has only φ(D) possible residues mod n. Their total number is bounded in terms of r. If both exponents are nonzero, choose the first exponent in O(n) ways and the second in O_r(1) ways; choose the remaining r−3 nonzero exponents freely. If one exponent is zero, the other has O_r(1) choices and the remaining r−2 nonzero exponents are free. These contributions are O_r(n^(r−2)), with the first case absent if r=2.

For p|c and m_i>0, the prime p belongs to a fixed finite set. If the partner m_j is another nonzero exponent, fix m_i=m. The number of differences of qualifying p-power additive orders is at most 2(r−1)/δ_i, since the sum of φ(p^j) over 1≤j≤J equals p^J−1. With g=gcd(e,n), n'=n/g, the residues of em mod n over 0≤m<n are g times each residue modulo n', each with multiplicity g. Consequently
```
Σ_(0≤m<n) (1−{em/n})^(-1)
  = g n' Σ_(1≤u≤n') 1/u = O(n log(2n)).
```
Choosing all other nonzero exponents freely now gives O_r(n^(r−2) log(2n)) supports.

If the partner exponent equals zero, write m_i/n=u/D in lowest terms, with D a pure p-power divisor of n, as forced by (14). Then δ_i=(D−(eu mod D))/D, where the residue is in [0,D). Inequality (14) implies
```
D−(eu mod D) ≤ 2(r−1).
```
For each D the congruences eu≡D−b mod D with 1≤b≤2(r−1) give at most 2(r−1)gcd(e,D)≤2(r−1)e possible numerators u. There are O(log(2n)) possible prime-power orders for this p. Choose the remaining r−2 exponents freely. This bounds these supports by O_(c,r)(n^(r−2) log(2n)). Summing over p|c yields the claimed exceptional count, while p∤c and p∤n were already handled.

Outside the exceptional set every floor in the sparse integrality inequality equals floor(m_i e/n), so b_i D_(m_i) is an integer. Sufficiency in (13) follows directly: θ^m/D_m is an algebraic integer, since at every finite prime above p its valuation divided by v_P(p) is m v_p(c)/n−floor(m v_p(c)/n)≥0 (and is zero at primes not dividing c). An integer linear combination of these elements is integral.

For r=3, this adds only O_c(n log(2n)) exceptional pairs to the norm theorem, below either leading bound in (1) or (1a). When c is squarefree, the main theorem therefore applies without modification to any nonzero rational coefficient triple of absolute height at most n^ζ whenever γ is integral. In particular the actual divisor exclusion now covers rational sparse representations for all irreducible exponents, without any assumption gcd(c,n)=1. For general fixed c the normalized basis result still holds, but the divisor-exclusion gap in §4 is not asserted for arbitrary rational coefficients with these denominators.

AI-assisted research note; no independent human or formal verification is claimed.
