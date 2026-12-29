# Exact divisor-order spectral restrictions on the actual physical wild interpolant

29 December 2026. AI-assisted arithmetic structural result; not an unconditional singleton exclusion.

Let r>3 be odd and p with ord_p(2)=2r and p²|2^r+1. For 1≤z≤r−1 define W(z)=Q_p(1−2^(−2z)); let P be its unique interpolating polynomial over F_p of degree ≤r−2 on those integer representatives. Suppose W is not identically zero. Write D=deg P. Then for every divisor d>1 of r satisfying
    r/d−1>D,                                                       (1)
put f_d=ord_p(d). Each such f_d is odd and the actual nonzero Bernoulli coefficients of P are supported only on even j satisfying j≡1 mod f_d. In particular for any nonempty bank of such divisors with F their least common multiple of orders, F is odd and D≥F+1. The statement is pointwise for the unique actual interpolant and does not require a fixed degree bound D.

Proof. At a true square owner set η=2^(−2) modulo p² of exact order r. For each d|r satisfying (1), m=r/d and the root norm identity gives ∑_(i=0)^(d−1)W(z+im)=W(dz) for 1≤z≤m−1. Comparing polynomials, (1) proves ∑P(Z+im)=P(dZ) identically. The exact physical reflection W(r−z)=W(z) implies P(r−Z)=P(Z), since both sides have degree≤r−2 and agree on r−1 distinct arguments. For every j≤D the Bernoulli polynomial B_j has p-integral coefficients: one may directly use the rational defining recurrence for B_j with denominator j+1, which is <p since D≤r−2<p−1. Expand P(Z)=Σ_(j=0)^D a_j B_j(Z/r), using the monic Bernoulli basis. Reflection sets all odd coefficients zero. The multiplication formula Σ_i B_j((X+i)/d)=d^(1−j)B_j(X) and the norm identity impose (d^(1−j)−1)a_j=0 for every j and every eligible d. Since 1<d≤r<p, a_0=0 for a nonempty bank; any nonzero coefficient has even j≥2, so each f_d divides the odd positive integer j−1. This proves the assertion.

For each divisor 1<d|r there is also the exact lower-order bound
    d^(f_d)−1 ≥ (d−1)p,
because d^(f_d)−1=kp with positive k≡−1 mod d (as p≡1 mod r). Consequently any nonzero actual interpolant obeys the uniform lower bound
    D ≥ min(r/d−1, 1+ceil(log_d((d−1)p+1))).
Indeed if (1) fails then the first term is the lower bound; otherwise D≥f_d+1 and f_d≥the indicated logarithmic ceiling.

A stronger degree floor is unconditional on the order parity: if ord_p(d) is even, then necessarily D≥r/d−1, since otherwise the norm identity would force this order odd. In particular if p≡3 mod4 and r has a prime divisor q≡3 mod4, quadratic reciprocity gives (q/p)=−1 since p≡1 modq. Thus ord_p(q) is even and D≥r/q−1. For one fixed q this is a linear degree barrier, not merely a fixed-degree profile exclusion. When p lies below the cubic-log rank-one threshold, W cannot be identically zero (by the prior finite-log ratio theorem); this degree floor is then unconditional for every true native square contact with these specified congruence properties.

Finally, independent of profile, the exact norm formula identifies the effect of *many* divisor subgroups: whenever several satisfy (1), active Bernoulli indices are multiples of all corresponding orders shifted by one, and hence have spacing 2F (since F is odd and j even). In particular if F≥D−1 there is at most one active index, necessarily j=F+1; the actual profile is then a scalar multiple of that Bernoulli polynomial. This can be combined with the actual base-2 equalities W(1)=W((r−1)/2) and W((r−3)/2)=2W((r−1)/2) to impose explicit Bernoulli anchor equations, as in the composite-resultant notes. No restriction asserted here makes an arbitrary actual native owner impossible.

## Fixed-degree necessary restriction on the entire rank factorization

For nonzero W of fixed bounded degree D on unbounded odd composite r, the harmonic recurrence gives p≫_D r². If the least prime factor q remains bounded then q is eligible in (1) and p divides the bounded positive integer q^(D−1)−1, impossible. Thus q→∞. Every prime factor q_i|r is then eligible since r/q_i≥q; each lies in the group of (D−1)-st roots of unity modulo p, and all positive divisor monomials of r² do too.

Every proper divisor of r² is ≤r²/q<p for large r, so all such divisors are distinct modulo p. If r² had the same residue as a proper divisor b>1, cancelling b (a unit) would give r²/b≡1 modp, impossible because 1<r²/b≤r²/q<p. If b=1, then p|(r−1)(r+1), impossible since p≥2r+1. Thus *every* divisor of r² gives a distinct group element. The following necessary restriction results:
    τ(r²)=∏_(q^e||r)(2e+1) ≤ D−1.
In particular any fixed-degree phase with D≤26 forces collapse W=0 on ranks with at least three distinct prime factors, since then τ(r²)≥27. More generally a nonzero fixed-degree profile requires Ω(r)≤floor((D−1)/2) eventually: q≤r^(1/Ω(r)) and p≤q^(D−1)−1 from the norm identity, versus p≫_D r². If 2Ω(r)>D−1 then the exponents are separated by a fixed positive amount (D is bounded, Ω integer) and contradiction follows for large r. These constraints substantially reduce the finite support patterns of a putative fixed-degree polynomial profile; they do not force an arbitrary profile to have fixed degree.
