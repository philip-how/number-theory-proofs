# Fixed-cofactor growing-prime rays: native witnesses in every irreducible factor

30 December 2026. Corollary to the [native cyclotomic element-divisor theorem](native-cyclotomic-element-factorization.md) and its [multi-conjugate extension](native-multi-conjugate-factorization.md). Fix a power of two C≥2 and an odd positive integer d. Let r→∞ range over primes r∤d, and set m=d r, N=C m. In K=Q(ζ_N) let α=2−ζ_N. For C≠4, the full element α is irreducible for all sufficiently large r; for C=4 it has the two irreducible Aurifeuillian factors from the preceding theorem. We prove that **every relevant factor norm eventually fails to be a perfect power of any exponent ≥2**, and every rational prime dividing such a norm is native of exact order N. Consequently every repeated native owner p of depth h≥2 has another away-conductor factor-support witness in its own irreducible column, including odd h and both C4 factors. In particular the class-order bound >Jh holds at every such owner for sufficiently large r, with J=floor((1−ε)loglog r/log9), fixed ε>0. The multi-conjugate class-box theorem likewise applies to any distinct-up-to-sign selection meeting its total power bound 2JH. This supplements the fixed-prime-power ray result (fixed r and varying power), and does not cover arbitrarily moving d.

## Fixed polynomial norms

For C≠4 the absolute norm is
 Φ_(C d r)(2)=Φ_(Cd)(2^r)/Φ_(Cd)(2)
by the elementary cyclotomic identity for r∤Cd. Write T=2^((r−1)/2), so 2^r=2T². The right side is a fixed rational polynomial in T of degree at least two, with simple nonzero roots (the roots of Φ_(Cd) are nonzero and simple, and each quadratic preimage under 2T² is simple), and nonzero constant. Its integer values cannot be perfect powers eventually: Schinzel–Tijdeman, Corollary 1 (Acta Arithmetica 31 (1976), 199–204, doi:10.4064/aa-31-2-199-204) gives finite integer solutions with exponent k>2 for rational polynomials having at least two simple zeros; for k=2 use Siegel S-integral finiteness on the normalization of Y²=f(T) with T a power of 2. Above T=0 there are two distinct geometric points (nonzero constant), above infinity at least one, all distinct. Thus removing these points gives at least three geometric punctures, and T,1/T,Y are S-integral for fixed S containing 2 and the fixed coefficient denominator primes. Hence only finitely many T in this ray.

For C=4, after Galois conjugation use α=2−i^ε ζ_m and factors b±v with b=1−ε i (ε=±1) and v=ζ_m^(1/2) its unique odd-order half power. Their absolute norms are |Φ_m(±b)|². Set z=±b in either case, so z^r=c_0 T for some c_0∈{±1±i} determined by r mod8 and z, with the same T as above. Again
 |Φ_(dr)(z)|² = [ Φ_d(c_0 T) Φ_d(bar c_0 T) ] / |Φ_d(z)|².
The denominator is fixed and nonzero because |z|=√2>1. Each fixed numerator polynomial (there are at most four c_0 choices) is rational, degree 2φ(d)≥2, nonzero constant, and all roots simple. Roots from the two factors cannot coincide: c_0/bar c_0=±i has order four and thus is not a quotient of odd-order d-th roots. The same Schinzel–Tijdeman and Siegel S-unit argument proves neither factor norm is a perfect power eventually.

These are the full relevant factor norms and each exceeds one by the earlier irreducible-factor theorem. No assertion about exponent bounds uniform in d or C is required: both are fixed.

## No imprimitive rational prime factors in this ray

If a rational prime q divides Φ_N(2), then q is odd. Let D_q=ord_q(2). Elementary LTE gives v_q(2^j−1)=0 unless D_q|j, and v_q(2^j−1)=w_q+v_q(j/D_q), with w_q=v_q(2^(D_q)−1), otherwise. Möbius inversion of the cyclotomic identity now shows that q|Φ_N(2) only when N=D_q (native), or N=q^a D_q with a≥1 (imprimitive, in which case v_q Φ_N(2)=1). Indeed if N=D_q k, divisors j of N with D_q|j are exactly j=D_q l for l|k; inversion gives ∑_{l|k} μ(k/l)(w_q+v_q(l)), which for k>1 is nonzero precisely at prime-power k=q^a.

In the imprimitive case q divides N=C d r. If q divides the fixed Cd then D_q=N/q^a is divisible by the unbounded prime r, impossible since D_q|q−1. Otherwise q=r (and r∤Cd), so D_r=Cd; this forces r|2^(Cd)−1, impossible for sufficiently large r. Thus every rational prime factor of Φ_N(2), and consequently of every relevant irreducible factor norm, is native. Every such prime splits completely in K and its unique supporting prime ideal in α has residue degree one and its full rational valuation depth.

## Class consequence

If an irreducible factor containing the native prime ideal P of repeated depth h≥2 had no other supporting ideal, its absolute norm would be p^h, a perfect power. The fixed-polynomial norm result excludes this for large r, and the other supporting ideal is away conductor by the preceding paragraph. Apply the exact bounded-power divisor theorem: a principal P^j with 1≤j≤Jh would divide α^J and hence contain the whole irreducible factor column, impossible because P^j omits its witness. The multi-conjugate bounded class relations similarly force the exponent on every witnessed column to remain unchanged. This argument is independent of the actual size of p.

Neither the witness nor the class-order bound excludes a square owner whose class order is sufficiently large. No Erdős #1102 closure follows.
