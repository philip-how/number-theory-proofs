# Primitive Pell unit of the actual factorial cofactor field on density-one rows

2 January 2027. AI-assisted elementary alternative. The stronger [27 December pointwise primitive-unit theorem](factorial-valuation-residue-mass-primitive-pell.md) also excludes the cube on every sufficiently large nonsquare row by the full odd-valuation logarithmic mass. The following provides an independent prime-support argument, an arithmetic refinement of the actual n!+1 cofactor biquadratic theorem. The distinguished norm-one Pell unit associated with the literal factorial is not an arbitrary power: for every sufficiently large row with nontrivial squarefree cofactor, its exponent is either 1 or 3, and outside O(X^(33/34)) rows in [X,2X] it is exactly the primitive positive norm-one generator. At every exterior even-depth owner its fundamental-unit logarithm has exact half-depth, with no large-owner cutoff. No singleton owner exclusion.

## 1. The actual Pell unit and its odd exponent

Write n!=D A², n!+1=T z² for positive squarefree D,T; assume T>1 in this part. Then D>1 by Bertrand's postulate and all D-primes≤n, whereas every T-prime>n, so D,T independent. Put E=Q√(DT). Its actual positive norm-one unit is

    β=(z√T+A√D)² = 2n!+1+2Az√(DT).

Let ε>1 be the least positive norm-one unit of E (generator of the totally positive norm-one infinite cyclic group); β=ε^m for integer m≥1. If m were even, the positive square root of β would belong to E, being ε^(m/2). But it equals z√T+A√D in the biquadratic Q√T,√D, and simultaneous sign-change of both roots fixes E and negates this nonzero element. Hence m is odd.

Write x=ε+ε^(-1)∈Z, x>2, and P_k the monic integral trace polynomial with P_k(x)=ε^k+ε^(-k); P_0=2, P_1=X, P_(k+1)=X P_k−P_(k−1). The literal factorial identity is

    4n! = P_m(x)−2.

For odd m this polynomial factors

    P_m(x)−2=(x−2) R_m(x)²,    R_m(x)∈Z.

Indeed (ε^m−1)²/ε^m=(ε−1)²/ε times (Σ_(j=−(m−1)/2)^{(m−1)/2} ε^j)². The first factor is x−2 and the symmetric sum is an integer polynomial in x. Consequently the squarefree kernel D of 4n! divides x−2, so x−2≥D. In particular ε>x−2≥D.

The elementary asymptotic

    log D=(log 2+o(1)) n

follows by ignoring primes ≤√n (their cumulative log mass O(√n)) and noting that for q>√n the factorial valuation equals floor(n/q). Its odd values correspond to the disjoint intervals (n/(2j),n/(2j−1)], and PNT on any fixed number of them gives log mass n Σ_(j≤J)(1/(2j−1)−1/(2j))+o(n). The omitted primes q≤n/(2J) have log mass ≤(1/(2J)+o(1)) n; let J→∞. Since log β=log(4n!)+o(1)=(1+o(1))n log n, it follows

    m ≤ (1/log2+o(1)) log n.                                     (1)

In particular m<p for EVERY actual exterior prime p>n when n sufficiently large, independently of any height restriction.

## 2. Excluding odd prime factors at least five

Suppose odd prime ℓ≥5 divides m. Let ε0=ε^(m/ℓ)>1, x0=ε0+ε0^(-1)>2 integer. Then

    4n! = P_ℓ(x0)−2 = (x0−2) C_ℓ(x0)²,

where C_ℓ(X) is the primitive cyclotomic trace polynomial, monic integral of degree (ℓ−1)/2, roots ζ_ℓ^j+ζ_ℓ^(-j) for 1≤j≤(ℓ−1)/2. This factorization follows either from the previous symmetric sum or from Φ_ℓ(t)=t^((ℓ−1)/2) C_ℓ(t+t^(-1)). If rational prime q≠ℓ divides C_ℓ(x0), take in an algebraic closure of F_q a root y of y²−x0 y+1=0. Then Φ_ℓ(y)=0, so y has exact order ℓ because q≠ℓ. Its Frobenius sends y to y or y^(-1) (the two roots of that quadratic), hence q≡±1 modℓ. This includes q=2. Therefore every prime factor of C_ℓ(x0) belongs to {ℓ} or the two progressions ±1 modulo ℓ.

Since x0−2<ε0=β^(1/ℓ), we get

    log C_ℓ(x0)² = log(4n!)−log(x0−2)
               ≥ (1−1/ℓ) log(n!)−O(1)
               ≥ (4/5) log(n!)−O(1).                            (2)

But the prime log-mass of 4n! restricted to the above permitted primes is at most (.1+2/(ℓ−1)+o(1)) log(n!) ≤(.6+o(1)) log(n!), uniformly over 5≤ℓ≤C log n. Here is the uniform proof. For any prime q, v_q(n!)≤n/(q−1)=n/q+O(n/q²); the total error weighted by log q is O(n). The single exceptional ℓ contributes ≤n log ℓ/(ℓ−1)=O(n), as does the factor4. Small q≤n^.1 contribute at most (.1+o(1))n log n by PNT partial summation. For x≥n^.1 and ℓ≤C log n, the Siegel–Walfisz prime number theorem in progressions is uniform with modulus ≤(log x)^2 (for large n), or use any larger fixed power. For residue ±1 it gives θ(x;ℓ,±1)=x/(ℓ−1)+O_A(x/log^A x) for any fixed A≥2. Partial summation on [n^.1,n] bounds the sum of log q/q in the two progressions by 2 log n/(ℓ−1)+o(log n), uniformly. Multiply by n and use log(n!)∼n log n. This proves the mass upper and contradicts (2) because C_ℓ(x0)² divides 4n!. Thus no prime ℓ≥5 divides m at large n.

## 3. Excluding a factor nine and counting the only imprimitive case

If 9|m, let ε0=ε^(m/9), x0 its trace. The factorization now is

    4n! = P_9(x0)−2 = (x0−2)(x0+1)² C_9(x0)²,
    C_9(X)=X³−3X+1

(the primitive trace polynomial of order nine; Φ_9(t)=t³ C_9(t+t^(-1))). At every prime q≠3 dividing C_9(x0), the same Frobenius argument with a primitive ninth root yields q≡±1 mod9. Since ε0=β^(1/9)→∞, x0∼ε0 and log C_9(x0)²=(2/3+o(1))log(n!). The mass of n! in the two residue classes ±1 mod9, plus the exceptional 3 and factor4, is (2/φ(9)+o(1))log(n!)=(1/3+o(1))log(n!) by the fixed-modulus PNT and the same factorial valuation bound. This again contradicts divisibility. Hence 9∤m.

Together oddness and Section 2 show

    m ∈ {1,3}

for EVERY sufficiently large physical factorial row with T>1.

If m=3, then 4n!=(x−2)(x+1)². If x odd write x=2y+1, giving n!=(2y−1)(y+1)². If x even, x≡2 mod4 is necessary (x≡0 mod4 gives right side 2 mod4), so write x=4y+2 giving n!=y(4y+3)². These are two fixed integer cubic polynomial-factorial equations. Bui–Pratt–Zaharescu, Power savings for counting solutions to polynomial-factorial equations, Theorem 1.1, arXiv:2204.08423 (https://arxiv.org/abs/2204.08423), bounds the number of their rows n≤X by O(X^(33/34)). The case T=1 is the separate exact-square equation n!=z²−1, also O(X^(33/34)) by the same theorem. Therefore outside O(X^(33/34)) rows in [X,2X], the actual unit β is exactly the primitive positive norm-one fundamental Pell generator of Q√(DT). No assumption about finiteness of Brocard solutions is used.

## 4. Consequence for actual owner logs at arbitrary depth

Let p>n be an actual even-depth exterior owner h=v_p(n!+1)=2e≥2. Then p∤D T, v_p(z)=e, A a p-unit, and β is congruent to −1 modulo p. The exact local expansion
    −β=1−2(n!+1)−2Az√(DT)
shows v_p(log β)=e: the second nonconstant term has valuation e, the first 2e, and the p-adic logarithm's higher terms preserve this leading valuation. This holds in both split and unramified inert completions. Since β=ε^m and m∈{1,3}, p>n large implies m p-unit and hence

    v_p(log ε)=e exactly.

This upgrades the previous actual-cofactor Pell unit log upper bound e to an exact fundamental norm-one unit depth, for ALL exterior even-depth p and all sufficiently large n with T>1, not just high owner heights or e=1. If the least fundamental unit has norm −1, ε is its square, so its log likewise has exact depth e (2 is a p-unit). The conclusion does not assert that a literal source S-unit cannot furnish a shallower log in the same character; the ordinary global unit depth, not the entire S-unit lattice depth at higher e, has been computed.

This is a genuine rigidity result for the actual factorial Pell relation: the factorization at primitive cyclotomic trace roots constrains prime support of a huge part of the literal factorial, ruling out all exponents but 1,3 and making 3 a power-saving exceptional case. It does not eliminate z>1 or an exterior isolated repeated owner; original squarefree-infinitude remains open.
