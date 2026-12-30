# Rational low-degree profiles in composite pure Kummer fields

This elementary integrality lemma complements the [growing-degree polynomial profile theorem](pure-kummer-growing-degree-polynomial-profile.md). It removes the integer-coefficient premise for rational power-basis polynomials of small degree, for arbitrary irreducible binomial exponents including composite and wild exponents, without requiring the natural order to be maximal.

## Interpolation lemma

Let c be a nonzero integer, n≥2, T^n+c irreducible over Q, θ^n=−c, and let 1≤k<n, gcd(k,n)=1. Suppose γ=P(θ^k) is integral over Z, where

    P(T)=Σ_(t=0)^d b_t T^t ∈ Q[T],   0≤d<n.

If d≥1 define L(d,n)=2d(1+log_2 d)/n. For any rational prime p and any coefficient,

    v_p(b_t) ≥ −floor(t k v_p(c)/n + L(d,n)).

Here v_p(0)=+∞. If p∤n the L term may be replaced by zero. In particular provided L<1 all coefficients are integral at every p∤c, and the constant coefficient is an integer. If d k max_(p|c) v_p(c)/n+L<1 all coefficients are integers.

To prove this, fix an extension of v_p to the algebraic closure of Q_p, normalized by v_p(p)=1. Choose a primitive n-th root of unity ζ. Because T^n+c is irreducible and k is coprime to n, the n elements θ^k ζ^j are exactly the conjugates of θ^k. For 0≤j≤d let x_j=θ^k ζ^j. Every value P(x_j) is an algebraic integer, hence has nonnegative valuation. Lagrange interpolation reads

    P(T)=Σ_(i=0)^d P(x_i) ∏_(j≠i)(T−x_j)/(x_i−x_j).

All x_j have valuation λ=k v_p(c)/n≥0. In the numerator polynomial of the i-th summand, the coefficient of T^t has valuation at least (d−t)λ. Its denominator has valuation

    dλ + S_i,   S_i=Σ_(j≠i) v_p(1−ζ^(j−i)).

Thus v_p(b_t)≥−tλ−max_i S_i by the ultrametric inequality. Since b_t is rational, its valuation when nonzero is an integer, giving the stated floor once S_i is bounded.

For p∤n every nontrivial n-th root of unity has nontrivial reduction and S_i=0. Otherwise write n=M p^e, p∤M. For 0<h<n the valuation of 1−ζ^h vanishes unless M|h: the prime-to-p part has nontrivial reduction if M∤h, while all p-power roots of unity reduce to 1. If h=M u then 0<u<p^e and ζ^h has exact order p^(e−v_p(u)); consequently

    v_p(1−ζ^h)=p^v_p(u)/φ(p^e),

the standard cyclotomic uniformizer valuation (from Φ_{p^j}(1)=p and conjugate equality). The same valuation holds for −h. For any integer H≥1,

    Σ_(u=1)^H p^v_p(u)
       ≤ Σ_(v=0)^floor(log_p H) p^v floor(H/p^v)
       ≤ H(1+log_p H).

The differences on the two sides of i produce H_1=floor(i/M), H_2=floor((d−i)/M), with H_1+H_2≤d/M. The zero-length side contributes zero. Bounding each log by log_p d proves

    S_i ≤ d(1+log_p d)/(M φ(p^e))
        ≤ 2d(1+log_2 d)/n.

This proves the lemma. If d=0 integrality of the rational number b_0 directly gives b_0∈Z.

## Actual divisor corollary

Fix integers a≥2 and |c|>a. Suppose n→∞ through exponents for which T^n+c is irreducible, and γ=P(θ^k) is a nonzero proper integral divisor of a−θ with its absolute norm coprime to nac, where P∈Q[T], deg P=d≤n^(1/3)/(log n)^2 and k is coprime to n. If

    dk max_(p|c) v_p(c) ≤ n/2,

then the interpolation lemma implies P∈Z[T] for all sufficiently large n, uniformly in k and every coefficient. Here L=o(1), and the maximum is well-defined because |c|>a≥2. In particular this holds for k=1 without any extra premise. Since a positive power of θ cannot divide γ with the stated norm support, P(0)≠0. Apply the growing-degree profile theorem: either γ=±1, or k=1 and P is up to sign cyclotomic with indices in its fixed finite set. At a=2,c=3 all nonunits in this range are exactly the profile ±(1+θ+θ²)^J of norm 7^J, including composite n. If an actual owner p≠7 with p∤6n has a proper principal class power among its actual depths, then no generator in the rational natural power basis can have degree ≤n^(1/3)/(log n)^2. This does not require n prime or the power order Z[θ] to be integrally closed at n.

The general lemma also proves the rational coefficient denominators of small degree d=o(n/log n) are supported only at primes dividing c, even for arbitrary k. It does not remove the possible c-power denominators for large dilations and does not cover arbitrary wrapped or dense representations. No fixed-shift squarefree-infinitude conclusion follows.

AI-assisted research note; no independent human or formal verification is claimed.
