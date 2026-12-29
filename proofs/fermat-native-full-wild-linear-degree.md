# Linear degree floor on the full actual native wild interpolant, including prime rank

29 December 2026. AI-assisted exact arithmetic observation. It concerns the full order-2r profile, not only its even exponent subgroup. No generic square-owner exclusion.

Let r>1 and p be an odd prime with ord_p(2)=2r and p²|2^r+1. Define the *full* wild profile
    T(z)=Q_p(1−2^z),     z=1,…,2r−1,
and let P∈F_p[Z] be the unique polynomial of degree ≤2r−2 interpolating it on the physical integer representatives. If T is not identically zero, then
    deg P ≥ r+1.
Moreover deg P is even. In particular on odd prime ranks this rules out every nonzero full polynomial profile of degree ≤r, with no fixed-degree or small-index assumption. For p below the cubic-log rank-one threshold, T cannot vanish identically by the established Teich ratio theorem, hence this is an unconditional pointwise linear degree floor for any genuine p² contact in that height range.

Proof. At an actual native square owner 2^r≡−1 modulo p², all powers of 2 are Teich modulo p², and Q_p(2)=0. The exact identities
    T(2r−z)=T(z),
    T(z)+T(z+r)=T(2z)      (1≤z≤r−1),
hold by multiplicative additivity of Q_p and (1−2^z)(1+2^z)=1−2^(2z). Also T(r)=Q_p(1−2^r)=Q_p(2)=0. The reflection implies the polynomial identity P(2r−Z)=P(Z), since it holds at 2r−1 distinct points and deg P≤2r−2; P is therefore even about center r, and any nonconstant actual degree is even.

Put L(Z)=P(Z)+P(Z+r)−P(2Z). By the norm identity L vanishes at 1,2,…,r−1. In addition L(0)=P(r)=0 and L(r)=P(r)=0, using the exact base-2 quotient T(r)=0 even though P(0) and P(2r) were not prescribed. Thus L has r+1 distinct roots 0,…,r. If D=deg P≤r, then deg L≤D and L must vanish identically. For nonconstant P of leading coefficient a, the coefficient of Z^D in L is a(2−2^D), so 2^(D−1)=1 in F_p. The exact order 2r of 2 and 0≤D−1≤r−1 then force D=1, inconsistent with reflection. A constant P has P(r)=0, hence zero. This proves the claimed linear degree floor, and for even r the evenness refines it to D≥r+2. No assertion is made that an actual nonzero full wild profile has low degree, so squarefree infinitude remains open.

This result is stronger than the divisor norm restrictions for the order-r subgroup alone: even if r is prime, the full order-2r group has the divisor2, whose residue order 2r is exactly known from the actual native condition. The full rather than even-only interpolant is essential.
