# Primitive Pell unit for both literal fixed factorial shifts n!±c

2 January 2027. AI-assisted elementary partial result. This is an alternative Chebyshev–cyclotomic prime-support proof, not an improvement over the [27 December pointwise primitive-unit theorem](factorial-valuation-residue-mass-primitive-pell.md). The latter excludes the cube on every sufficiently large nonsquare normalized row using the full odd-valuation logarithmic mass. Here the prime-support argument alone gives the exponent set {1,3} and a direct polynomial-factorial power-saving exceptional set. Generalizes the audited n!+1 actual cofactor Pell rigidity to every fixed positive integer c, both signs. Normalization by the literal fixed divisor c resolves even-exponent and T=1 cases cleanly; it does not introduce an arbitrary multiplier or vary c. For all sufficiently large rows with nontrivial normalized squarefree cofactor the exponent is 1 or 3; outside O_c(X^(33/34)) rows on [X,2X] it is exactly 1. At every genuine exterior even-depth owner, the fundamental norm-one logarithm has exact half-depth in both signs. No squarefree-infinitude result.

## 1. Fixed normalization and the actual product quadratic

Let c≥1 be fixed, s∈{+1,−1}, n large, N=n!+s c>0. Put F=n!/c, an integer divisible by every q≤n for sufficiently large n: for q|c the factorial valuation eventually exceeds its fixed exponent, and for other q≤n the divisibility is automatic. Write

    F = D A²,          F+s = T z²

with D,T positive squarefree. D is the squarefree kernel of n!/c, differs from the squarefree kernel of n! only at primes of the fixed c, and has log D=(log2+o(1))n by the same factorial odd-valuation prime-mass proof. In particular D>1. Every prime of T exceeds n because F+s is coprime to all primes≤n. If T>1, D and T are distinct independent squareclasses and gcd(D,T)=1.

In the unnormalized notation n!=D0 A0² and N=T0 z0², with c=c0 w0² squarefree part c0, we have D≡D0 c0 modulo rational squares, T0=c0 T (since q≤n valuations of N equal v_q(c)), and DT≡D0 T0 modulo squares. Thus the product quadratic is exactly the prior unnormalized actual field, and

    β=(A√D+z√T)²
      =(A0√D0+z0√T0)²/c
      =2F+s+2Az√(DT)

is its actual positive norm-one unit: conjugate product ((F+s)−F)²=s²=1. The expression is integral, as is its conjugate. Assume T>1 and let ε>1 generate the totally positive norm-one unit group of E=Q√(DT). Then β=ε^m, m≥1.

The exponent m is odd: otherwise the positive square root of β belongs to E, but A√D+z√T is negated by the simultaneous sign-change in Q√D,√T fixing E. This also shows E has no unit of norm −1 (otherwise the positive norm-one generator is a square in E and every β would be a square in E). The case T=1 is genuinely different and handled separately below, not silently excluded.

Let x=ε+ε^(-1)>2 integer, and P_j the integral monic trace polynomial with P_j(x)=ε^j+ε^(-j). We have

    P_m(x)−2s = 4F.

For odd m, write R_m(X)=Σ_(j=−(m−1)/2)^{(m−1)/2} ε^j as an integer polynomial in X=ε+ε^(-1). The standard identity P_m(X)−2=(X−2) R_m(X)² implies also P_m(X)+2=(X+2)R_m(−X)² because P_m is odd for m odd. Thus

    4F = (x−2s) R_m(s x)².

The squarefree kernel D of 4F divides x−2s. Since x−2s≤ε+3, we have ε≥D−3, yielding

    m ≤ (1/log2+o(1)) log n,

using logβ∼log(4F)∼n log n and logD∼(log2)n. In particular p>n implies p∤m for any actual exterior owner at sufficiently large n, already independent of the finer exponent classification.

## 2. Exact exponent exclusion via literal prime support

Suppose odd prime ℓ≥5 divides m. Let ε0=ε^(m/ℓ), x0=ε0+ε0^(-1). Let C_ℓ be the primitive cyclotomic trace polynomial with roots ζ_ℓ^j+ζ_ℓ^(-j), monic integral degree (ℓ−1)/2. Then

    4F=P_ℓ(x0)−2s=(x0−2s) C_ℓ(s x0)².

For every prime q≠ℓ dividing C_ℓ(s x0), a root y of y²−s x0 y+1=0 in algebraic closure F_q is a primitive ℓth root of unity, and its Frobenius sends it to y or y^(-1). Hence q≡±1 modℓ. This remains valid in characteristic2 if q≠ℓ. Since x0−2s≤ε0+3 and ε0=β^(1/ℓ),

    log C_ℓ(s x0)² ≥ (1−1/ℓ)log F−O(1) ≥ (4/5+o(1))log(n!).

But its literal prime log-mass is bounded by that of 4F, which divides 4n!. Uniformly for 5≤ℓ≤C_1 log n, the log-mass of n! supported on ℓ and the two classes ±1 modulo ℓ is at most (.1+2/(ℓ−1)+o(1))log(n!)≤(.6+o(1))log(n!). Indeed v_q(n!)≤n/(q−1)=n/q+O(n/q²), total weighted error O(n); the single ℓ contributes O(n). Primes q≤n^.1 contribute at most (.1+o(1))n log n by PNT partial summation. For larger q the standard Siegel–Walfisz prime number theorem in progressions at moduli ≤C_1 log n (hence ≤(log x)^2 throughout x≥n^.1 for sufficiently large n) and partial summation bounds the sum log q/q in the two classes by 2 log n/(ℓ−1)+o(log n), uniformly. This contradicts the lower mass. Thus no ℓ≥5 divides m.

If 9|m, use ε0=ε^(m/9), x0 its trace. The identity
    4F=P_9(x0)−2s=(x0−2s)(s x0+1)² C_9(s x0)²,
    C_9(X)=X³−3X+1
uses the primitive trace polynomial of order9 (Φ_9(t)=t³ C_9(t+t^(-1))). For any q≠3 dividing C_9(s x0), the same Frobenius argument with a primitive ninth root gives q≡±1 mod9. Since ε0=β^(1/9)→∞, x0∼ε0, so log C_9(s x0)²=(2/3+o(1))log F. But the mass of 4n! at these two residue classes, plus 3, is (1/3+o(1))log(n!) by the fixed-modulus PNT and factorial valuation estimate. Contradiction.

We have proved for all sufficiently large n with T>1, in BOTH signs,

    m ∈ {1,3}.

## 3. Power-saving exceptional rows, and exact normalized squares

If m=3 then

    n!=(c/4)(x−2s)(s x+1)².

Equivalently, 4n!=c(x−2s)(s x+1)². Bui–Pratt–Zaharescu, Theorem 1.1, arXiv:2204.08423 (https://arxiv.org/abs/2204.08423), applies directly to this fixed integer polynomial and fixed multiplier 4, bounding the number of rows n≤X by O_c(X^(33/34)). This does not require resolving all such Diophantine solutions.

If T=1, then F+s=z² and n!=c(z²−s), a fixed integer quadratic-factorial equation, with the same O_c(X^(33/34)) bound. For s=−1 this case is actually impossible for large n since F divisible by8 and F−1≡7 mod8 is not a square. In unnormalized notation T=1 corresponds exactly to T0=c0 (the normalized cofactor is a square), including unnormalized T0=1 when c is square. These rows have been treated separately; no even-exponent or field-degree assumption is imposed on them, and no Brocard finiteness is assumed.

Consequently outside O_c(X^(33/34)) rows in [X,2X] the actual normalized cofactor is nonsquare and β is exactly ε itself. This holds for both signed fixed shifts, and simultaneous statements for a finite fixed menu follow by union.

## 4. Exact actual owner logarithm

Let p>n divide N=n!+s c at even depth h=2e≥2; p∤c. Then F+s=N/c, v_p(z)=e, p∤A D T. For T>1, E unramified at p and all sqrt radicals are p-units in every completion. Since
    β=2(F+s)−s+2Az√(DT),
we have
    (−s)β=1−2s(F+s)−2sAz√(DT).
The deviation is of exact valuation e (first nonconstant term depth2e, second depthe). Removing the Teichmuller sign, logarithm preserves this leading valuation. Thus v_p(log β)=e in all split or inert completions. As β=ε^m and m∈{1,3} (indeed the earlier log bound suffices to make m a p-unit), the ACTUAL fundamental positive norm-one generator satisfies

    v_p(log ε)=e exactly

for every exterior even-depth owner at every height on all sufficiently large rows with nonsquare normalized cofactor, in both signs. This result concerns the ordinary global unit, not the minimum depth over arbitrary literal S-units, which may be shallower.

## Scope and sharpened class capacity

The literal cofactor product quadratic has regulator R_E=log ε=(1+o(1)) n log n/m, since no norm −1 unit exists in the nonsquare case as above. In particular R_E≫n log n uniformly. The real quadratic class formula with L(1,χ)≪log discrim then yields
    h(E) ≪ sqrt(DT) log(2DT)/(n log n) ≪ sqrt(DT).
This removes the extra logarithmic-factor loss in high-owner class-prime bounds in the actual product quadratic. It does not itself contradict an actual owner, and no squarefree-infinitude theorem follows.
