# Rough joint-order mean with polynomial savings; actual small simple-cofactor mass concentration
1 January 2027. A genuinely stronger reciprocal-order estimate restricted to rough moduli. Its application forces large logarithmic mass in very small prime factors of an actual polynomially small nonprivate cofactor. This is not an exclusion of all large square owners.

## 1. Rough rank-k joint-order average
Fix k multiplicatively independent rational generators a_i (modulo sign), support-coprime moduli, and D(m)=lcm_i ord_m(a_i). Let a=1+1/k. Fix 0<ν<1 and
    0<λ<ν/(a+ν).
Then
    Σ_{2≤m≤x, P^−(m)>exp((log x)^ν)} 1/D(m) ≪ x^(1−λ).
More strongly, for λ' chosen strictly between λ and ν/(a+ν), each fixed exponent fibre of such rough m has O(x^(1−λ')) terms. No density hypothesis on joint prime orders or GRH.

Proof: use the global rank-k prime inventory from the [rank-sensitive reciprocal mean](rank-sensitive-joint-order-reciprocal-average.md), O(H^a/log H) primes q with H≤D(q)<2H, and D(q)|q−1. Put L=log x, Y=exp(L^ν). Choose σ=1−λ' (<1, >1/2 since λ'<ν/(a+ν)<1/2). The choice of λ' permits fixed θ>a/σ and fixed t' such that
    t=θ(1−σ) < t' < ν.
Indeed a(1−σ)/σ<ν. In the Rankin bound for fixed D(m)=n≤x, permissible primes q must satisfy q>Y and D(q)|n. The Euler correction from squared prime powers sums O(1), since 2σ>1. Split first-order sum by q≤D(q)^θ or q>D(q)^θ.

For low-height prime q>Y, its exact order d=D(q)≥Y^(1/θ). As q≡1 modd,
    Σ_{D(q)=d,q≤d^θ} q^(−σ) ≪ d^(−1+t)
with constant depending σ. Thus their total over d|n is
    ≪ Σ_{d|n,d>Y^(1/θ)} d^(−1+t)
    ≤ Y^(−(t'−t)/θ) Σ_{d|n} d^(−1+t').
The last divisor sigma has log O(L^t' loglog L) = o(L^ν), by the usual smallest-prime-product argument and Mertens bound (all prime factors can be moved to ℓ≤C L for an upper bound). Therefore this entire low contribution is exp(−c L^ν).

For high-height primes q>D(q)^θ and q>Y, joint order dyad H≤D(q)<2H contributes
    ≪ H^a min(H^(−θσ),Y^(−σ))/log H.
Summing H≤Y^(1/θ) and H>Y^(1/θ) separately by geometric series gives O(Y^(a/θ−σ))=exp(−c' L^ν), since a/θ<σ. Fixed small orders cause at most a finite set of primes and can be omitted for Y large. The Rankin Euler product is O(1), uniformly in n. Consequently the fibre count is O(x^σ), and summing 1/n up to x gives O(x^σ log x) ≪x^(1−λ) by the spare choice λ'<ν/(a+ν). This proves the theorem.

Numberfield extension works identically for rough ideal moduli (all prime ideal norms>Y) with k independent S-units, using the [norm collision inventory](rank-sensitive-joint-order-reciprocal-average.md), Section 5 and bounded degree multiplicity per norm. No literature priority claim; main novelty here the polynomial-saving ROUGH sector, stronger than the unrestricted subpower mean.

## 2. Actual rational-residue divisor concentration
Use the setup of the [polynomial-height rational-residue divisor theorem](actual-rational-residue-polynomial-height-factor-mass.md): fixed b≥2, |C|>1 coprime, actual V|b^n+C; any fixed finite rational coefficient menu a,β, aV≡β modn nontrivial. Fix 0<δ<1/5. Suppose V≤n^(1+δ) (so j=(aV−β)/n≤O(X^δ) for X<n≤2X). Choose ν∈(0,1), λ<ν/(3/2+ν), with
    δ/λ < 1−(5/2)δ.
This is possible for any δ<1/5 if ν is sufficiently near1. More explicitly λ exists when δ<2ν/(3+7ν). Then for every fixed ε>0, on density-one rows (indeed power-saving exception count per dyad), every such V has rough RADICAL
    ∏_{q|V, q>exp((log n)^ν)} q  < n^(δ+δ/λ+ε).        (1)
If V squarefree, its full rough part is this radical. Since V≫n, its complementary smooth prime-factor product then has size
    > n^(1−δ−δ/λ−2ε).                                 (2)
The exponent is positive for parameter choices with δ+δ/λ<1 (implied by δ/λ<1−2.5δ). This forces polynomial log mass in primes below exp((log n)^ν), much smaller than the polynomial smoothness cutoff alone.

Proof: shrink a small auxiliary ε0>0 as needed. By preceding polynomial smoothness theorem, all prime factors q|V≤X^(1.5δ+ε0) apart from a power-saving set of n. Let R0=rad V, G=gcd(R0,φ(R0)). Candidate V≤O(X^(1+δ)) with G>X^(δ+ε0) number ≪ X^(1−ε0+o(1)) by Erdős, Luca and Pomerance's [Theorem 11](https://math.dartmouth.edu/~carlp/PDF/gcdnphin14.pdf), the mean of gcd(V,φ(V)) over that candidate range. Each candidate V and fixed coefficients has ≤τ(aV−β)=X^o(1) possible n dividing positive aV−β, so row count still power-saving. Thus strip G≤X^(δ+ε0), giving R=R0/G; for every d|R, gcd(d,D(d))=1 by same argument as prior residue sieve.

Suppose rough radical above threshold Y_X=exp((log X)^ν) exceeds X^(δ+δ/λ+ε1), with ε1>0 chosen small enough below margin in the hypothesis. After deleting G, remaining rough product exceeds X^(δ/λ+ε1−ε0). Choose fixed α with
    δ/λ < α < min(δ/λ+ε1−ε0, 1−2.5δ−2ε0).
Multiply its distinct prime factors until actual squarefree d|V satisfies
    X^α≤d≤X^(α+1.5δ+ε0).
All selected primes exceed Y_X. In this d range d≤X and for any dyadic upper bound U≤O(X^(α+1.5δ+ε0))<X, Y_X≥exp((log U)^ν). The rank-two rough reciprocal-order theorem therefore gives
    Σ_{d in that band, P^−(d)>Y_X} 1/(dD(d)) ≪ X^(−λα) log X
(or absorb the log by a small exponent margin), via dyadic summation. For each d,j≤O(X^δ), d|V implies jn+β≡0 modd, actual A^n=T gives phase mod D(d)=ord_d(A), and gcd(d,D(d))=1. The first congruence fixes mod d/g with g=gcd(d,j)|β bounded. CRT yields O(1+X/(dD(d))) rows per d,j. Additive count ≤X^(δ+α+1.5δ+ε0)=o(X) by power margin. Main ≤X^(1+δ−λα) log X, also power-saving since λα>δ. This excludes the hypothetical rough radical; convert X to n and note Y_n≥Y_X, obtaining (1) for stated ε. If ε was larger than the available margin, prove it with smaller positive ε first. For squarefree V, since V≫n and rough part bounded, smooth part≥c n^(1−δ−δ/λ−ε), giving (2).

## 3. Actual private singleton interpretation and obstruction
For prime r and b=2, fixed odd C>1, on the [mismatch prime progression](fixed-shift-nonprivate-mass-kummer-log-sieve.md), M_r actual full nonprivate part obeys M_r≡2+C modr, M_r≠2+C. At a true private ordinary singleton, M_r is squarefree and consists entirely of simple actual cofactor primes. If M_r≤r^(1+δ), the theorem forces its large polynomial portion (2) to consist only of primes q≤exp((log r)^ν). Thus the remaining small-M possibility is concentrated in very small primes, not spread among rough polynomial-size factors. It does NOT prove those smooth products rare enough: even at Y=exp(L^ν), the generic smooth-number saving exp(−O(L^(1−ν)log L)) is subpolynomial and cannot beat the polynomial candidate inflation X^δ. Nor does the theorem bound arbitrary M_r exceeding the assumed polynomial cap. For a true nonprivate squareowner M_r may include repeated owner p^h; only the rough radical bound is automatic, not simple cofactor mass. No fixed-shift squarefree infinitude follows.
