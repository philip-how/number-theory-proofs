# Gaussian Jacobi parity and nonsquare norms of both native Aurifeuillian factors

30 December 2026. elementary Gaussian quadratic reciprocity and Möbius parity. This removes the moving-rank even-depth C=4 pure-factor-square exception in the cyclotomic element classification when m>3. It does not prove that every factor has valuation-one primes or exclude arbitrary repeated owners. The analogous rational recurrence strategy is classical (Granville, Primitive Prime Factors in Second-Order Linear Recurrence Sequences); no priority claim for Euclidean reciprocity or Möbius parity methods.

## 1. Symbol formula

Put b=1+i and A_n=1−b^n for n>=1. A_1=−i is a unit. All A_n odd Gaussian integers. For n>=3 they are primary (≡1 mod (1+i)^3); A_2=1−2i becomes primary on multiplication by −1, a square in Z[i]. For coprime positive k,d, the ideals (A_k),(A_d) are coprime by Euclidean algorithm on n exponents (gcd(A_k,A_d) associate A_gcd, and A_1 unit). The Gaussian quadratic Jacobi symbol (A_k/A_d)_2 is therefore defined; it depends only on ideal of denominator. For d>=2 reduction A_k mod A_d replaces k by k mod d; Gaussian quadratic reciprocity for primary associates is symmetric, so Euclidean algorithm reduces the symbol to (−i/A_s)_2 with s the last divisor before remainder1 (s>=2), unless d=1 when symbol trivially1.

The supplementary law (i/H)_2=(-1)^((N H−1)/4) for odd Gaussian H follows prime by prime since every odd Gaussian prime has norm1 mod4 and i a fourth root of unity. Here −i differs by square−1. N(A_2)=5, N(A_3)=13, N(A_4)=25, and N(A_s)=2^s−2Re b^s+1≡1 mod8 for s>=5 (Re b^s divisible4). Hence reduced symbol −1 precisely for s=2 or3.

Let u be inverse of k modulo d, 1<=u<d. For k mod d not equal to 1 or d−1, the penultimate denominator in canonical regular continued fraction of (k mod d)/d is v=min(u,d−u), by determinant identity of convergents and that penultimate denominator is <d/2. Last quotient s=floor(d/v) (Euclidean algorithm; preceding denominator strictly smaller than v). For k mod d=1 the terminal s=d directly; for k mod d=d−1 and d>=3 terminal s=d−1 directly, which gives the same symbol as using d since d not divisible4: d=3 both signs negative, d>=5 both positive. For d=2 direct symbol negative. Thus symbol −1 exactly when u/d in (1/4,3/4), for d not divisible4 (the only boundary possibility with coprimality is d=4). Equivalently sign exponent floor(4u/d)−floor(2u/d) modulo2. For d=1 this expression even, matching trivial symbol.

Now let N either odd >1 or twice an odd m>1. For any integer u coprime N choose k inverse modN. Cyclotomic Möbius product, ignoring units, gives
 (A_k/Φ_N(b))_2 = (−1)^S(u),
 S(u) ≡ Σ_(d|N) μ(N/d)[floor(4u/d)−floor(2u/d)] mod2.
All symbols defined since each d divides N and k coprime N. Put R=rad(N), D=N/R (odd), write d=D e in nonzero μ terms (e|R). Modulo2 μ(N/d)=μ(R/e)≡μ(e), giving inclusion-exclusion
 S(u) ≡ #{j∈Z: 2u/D<j<=4u/D, gcd(j,N)=1} mod2.   (1)

## 2. Nonvanishing parity, both odd and twice-odd conductors

For odd N=m>1, D odd. If D=1 choose u=(m+1)/2 inverse2. Since 2u=m+1, 4u=2m+2, count parity in interval reduces to difference of counts up to 2 and 1 after reducing endpoints by full periods of length m (φ(m) even); difference1 because 2 coprime m. If D>1, D odd>=3, choose a power of2 u in [D/4,D/2) (endpoints not powers2 as D odd>1). Then u coprime m, and 2u/D in [1/2,1), 4u/D in [1,2), so interval contains exactly integer1. Thus S(u)=1 for all odd m>1.

For N=2m with m odd>1, write D=m/rad(m) again. Group the Möbius product into pairs of divisors d,2d with d|m. Since μ(2m/(2d))=μ(m/d) and μ(2m/d)=−μ(m/d), the parity exponent is
 Σ_(d|m) μ(m/d) [floor(4u/d)−floor(2u/d)+floor(2u/d)−floor(u/d)]
 ≡ #{j∈Z: u/D<j<=4u/D, gcd(j,m)=1} mod2.    (2)
Here u is coprime 2m; the d=1 term uses the established trivial A_1 formula and the d=2 formula (valid for odd u), so grouping legitimate. We count coprimes to m, not 2m, precisely because grouping removed the factor2. Changing u to u+m changes the count by 3φ(rad(m)), even (since m>1 odd): endpoints translated by m/D=rad(m) and 4rad(m), and coprimality periodic with that period. Thus one may select u coprime m and replace by odd lift if necessary (same parity of count).

If D>1 choose the same power of2 u in [D/4,D/2). Then u/D in [1/4,1/2), 4u/D in [1,2), so (2) counts exactly integer1. If D=1 (squarefree m) and 3∤m, choose u=1, interval (1,4] contains 2,3,4 all coprime m, count3 odd. If 3|m and m>3, then at least two distinct odd primes divide m, so φ(m) divisible4. Choose u=(m−1)/2 (odd lift if needed). Number of coprime integers up to u is φ(m)/2, even, by pairing j and m−j. Number up to 4u=2m−2 is 2φ(m)−1, odd (only coprime integer omitted from two periods is 2m−1). Thus (2) is odd. Sole excluded m=3 corresponds N=6, for which Φ_6(b)=i unit. This proves nonvanishing for all specified conductors, with no need for auxiliary CRT or prime-power restrictions.


## 3. From Gaussian symbol to rational nonsquare, and native application

For N odd>1 or N twice odd>2, the ideals (Φ_N(b)) and its conjugate are coprime. Dyadic prime absent (b≡0 and Φ_N(0)=1). If odd Gaussian prime Q of rational characteristic q divides Φ_N(b), then b modQ has exact order N/q^v where q^v||N (allow v=0), because in characteristic q the reduction Φ_(q^v M)(X) for q∤M is Φ_M(X)^φ(q^v) for v>=1, and Φ_M roots have exact order M. This order has dyadic valuation<=1. But bar b=−i b, and −i has exact order4 in odd characteristic, so bar b has order with dyadic valuation exactly2. Therefore Φ_N(bar b) cannot vanish modulo Q. Inert rational q cannot divide Φ_N(b) either because its ideal is conjugation-invariant. Thus every rational prime norm factor comes from exactly one of its two split Gaussian ideals, and the rational norm is square only if all Gaussian ideal exponents even. Then every Gauss quadratic Jacobi symbol with coprime numerator would be1.

Section2 gives a numerator A_k with symbol−1 via (1) for all N under consideration except6. Thus both N(Φ_m(b)) and N(Φ_m(−b))=N(Φ_(2m)(b)) (m odd>1) are nonsquare rational integers, except possibly second factor at m=3 (indeed unit). This proves arbitrary moving-rank C4 norm nonsquare for m>3, without height hypotheses or transcendence. The [exact element-factorization theorem](native-cyclotomic-element-factorization.md) combined with this removes the even-depth C4 pure-factor-power exception: for all sufficiently large odd m, every actual native owner P of even depth h has a relevant irreducible factor norm nonsquare, hence that factor cannot be supported solely on P with exponent h, and the class-order lower bound >Jh applies including C4. Odd-depth pure-factor-power exceptions remain. No generic owner exclusion.