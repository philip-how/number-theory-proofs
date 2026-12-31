# Direct square-owner exclusion for small-digit polynomial dyadic blocks

31 December 2026. A higher-degree, pointwise actual-owner analogue of the previous dyadic-mantissa carry gap. Unlike low-degree class-generator obstructions, the polynomial here represents the RATIONAL OWNER PRIME itself in a dyadic block base. The crucial exact zero branch is excluded algebraically from the repeated-root property, without logarithmic forms. No generic square-owner exclusion.

## 1. Setup and explicit sufficient exclusion

Let p>3 be any actual square contact p²|2^n+3. Choose integer k≥1 and x=2^k. Suppose the owner has an exact representation
       u p=P(x),    P(X)=X^d+Σ_(i<d) a_i X^i ∈Z[X],    d≥2,
with u≥1 integer, H=max(1,|a_i|), and let B=1+H. Set
       D=2d,  m=ceil(n/k),  s=mk−n∈[0,k−1].
We give explicit incompatible inequalities.

Assume first m<D. If H≤(x−1)/2 and u²≤x/16, no such square contact exists. Indeed P(x)≥x^d/2 by summing the lower-digit geometric series. Thus p²≥x^D/(4u²), whereas the positive integer x^m+3·2^s, divisible by p², is at most x^(D−1)+(3/2)x < x^D/(4u²) under those bounds (D≥4,x≥2). Contradiction.

Now assume m≥D. Put
        C=2^D binom(m−1,D−1).
No actual contact can satisfy the following single sufficient smallness condition:
                u² C B^(m−d+1) ≤ x/32.             (1)
For a convenient more anisotropic version we may instead require both
    C B^(m−d+1) ≤ x/8,     u² C B^(m−D+1) ≤ x/32,
together with x≥2B and H≤(x−1)/2. In what follows the simpler (1) automatically implies these elementary side conditions (B≥2,u≥1,m−d+1≥d+1).

## 2. Exact polynomial remainder and root-free bound

Since p² divides x^m+3·2^s and P(x)^2, let R_m(X) be the unique integer polynomial remainder of X^m modulo the monic P(X)^2, of degree<D. Then
                p² | R_m(x)+3·2^s.                (2)
Every complex root of P has modulus≤B by the elementary Cauchy root bound. Write P(X)^2=Q(X)=Σ_(ℓ=0)^D q_ℓ X^ℓ; its D roots counted with multiplicity have modulus≤B, so |q_ℓ|≤binom(D,ℓ) B^(D−ℓ). The complete homogeneous symmetric expressions h_j in these roots satisfy |h_j|≤binom(j+D−1,D−1) B^j. The polynomial quotient of X^m by Q is the polynomial part of
        X^m/Q(X)=Σ_(j≥0) h_j X^(m−D−j),
obtained by expanding the inverse product at infinity. Thus for each coefficient r_i=[X^i]R_m with 0≤i<D, its terms are −q_ℓ h_(m−D−i+ℓ) for 0≤ℓ≤i with the subscript nonnegative. Since that subscript is ≤m−D,
       |r_i| ≤ 2^D binom(m−1,D−1) B^(m−i) = C B^(m−i).    (3)
This uses repeated roots without any root-separation hypothesis. For x≥2B summing (3) in decreasing powers gives
          |R_m(x)| ≤2 C B^(m−D+1) x^(D−1).         (4)

We also prove that its degree e is at least d, which is the square-specific algebraic input. Since P(x)=u p and p is odd, P cannot be X^d (that would give an odd divisor of a pure power of 2). Hence P cannot divide a pure power X^m, so R_m≠0. From P²|(X^m−R_m), differentiation gives P|(m X^(m−1)−R_m'). Multiply by X and subtract m times the original congruence to obtain
             P | m R_m−X R_m'.
The latter is nonzero and has exactly the same degree e as R_m: since e<D≤m, no coefficient can be killed by the factor m−i. Therefore e≥d≥2. This remains true for arbitrary multiple roots of P.
 
If r_e is its nonzero leading coefficient, |r_e|≥1. Sum all lower terms by (3):
   |Σ_(i<e) r_i x^i| ≤2 C B^(m−e+1)x^(e−1)
                    ≤2 C B^(m−d+1)x^(e−1).
Under the sufficient bounds this is ≤x^e/4. Thus |R_m(x)|≥3x^e/4≥3x^d/4, greater than 3·2^s≤(3/2)x (our bounds force x>2). In particular the integer in (2) is NONZERO. This exact-zero exclusion uses the derivative relation forced by P², not a claim that small coefficients alone rule out an eval root.

On the other hand P(x)≥x^d/2, so p²≥x^D/(4u²). By (4) and the bound u² C B^(m−D+1)≤x/32,
        |R_m(x)+3·2^s| ≤ x^D/(16u²)+(3/2)x
                         < x^D/(4u²) ≤ p²,
where the strict inequality follows from u²≤x/32, D≥4 and x≥2 (indeed x^D/(16u²)≥2x^(D−1)>(3/2)x). This contradicts (2), completing the pointwise exclusion.

## 3. Height consequences in the high owner corridor

For fixed d≥2 consider actual owner sequences with L=log p=o(n), log n=o(L), and monic polynomial dyadic block representations as above, with H,u obeying log H,log u=o(L). If one assumes the potentially compressible regime
   log B ≤ (1−ε) L²/(d² n log2),     log u=o(L/d),
then x~p^(1/d) in logarithmic size: because H=e^o(L) and x^d=P(x)+O(H x^(d−1)), the relation log x=(L+log u)/d+o(1) follows once x≫H. This also follows directly under the displayed regime: for large n, log H=o(L), while P(x)=u p implies (d+1)H x^d≥p, hence log x≥(L−log((d+1)H))/d, so x≫H. Then m=ceil(n/k)=(1+o(1))d n log2/L≫d, and log C=O_d(log m)=o(L/d). The exponent in (1) is
  2 log u + log C + (m−d+1) log B
       ≤ (1−ε+o(1)) L/d < log x.
For sufficiently large n this implies (1), impossible. Thus any actual owner with a monic fixed-degree d dyadic block shape and subexponential coefficient multiplier u must escape
           log(1+H) ≥ (1−o(1)) L²/(d² n log2).        (5)
Here the multiplier condition is log u=o(L/d); a larger u can instead be retained in the exact finite inequality (1). The conclusion is meaningful when L²/n→∞. The previous degree-one carry theorem gives the same leading constant d=1, but its separate exact zero branch required arithmetic classification because a first-degree remainder is not impossible in that case.

The theorem is also uniform for growing d via the explicit (1) and (3), without a hidden polynomial-root or coefficient-height constant. In particular any proposed high owner represented in base 2^k by finitely many small digits, with moderately large gaps k and suitable m,d, must escape these concrete inequalities. Generic owner primes with uncompressed blocks are not excluded; no squarefree-infinitude conclusion.