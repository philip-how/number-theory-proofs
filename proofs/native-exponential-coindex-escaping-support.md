# Exponential-height native owners require escaping logarithmic coindex support

2 January 2027. AI-assisted partial theorem using the named primary almost-S-unit gcd theorem of Zheng Xiao [Greatest common divisors for polynomials in almost units and applications to linear recurrence sequences, arXiv:2110.01751v3](https://arxiv.org/pdf/2110.01751), Corollary 3.7 with its Evertse torus-coset refinement. This addresses high-index actual ordinary/Wieferich factors with near-fixed multiplicative coindex support at exponential height, without an analytic prime-distribution hypothesis. It does not exclude the unrestricted escaping-support sector or give fixed-shift squarefree infinitude.

## 1. Statement

Fix an integer A≥2, a finite set S of rational primes containing every prime dividing A, and ε>0. For an odd p∤A write

    D=ord_p(A),     k=(p−1)/D,
    k_{S^c}=∏_{ell∉S} ell^{v_ell(k)}.

There exist δ>0 and D0, depending only on A,S,ε, such that whenever D>D0, p²|A^D−1 (a genuine base-A Wieferich contact), and log p≥εD, then

    log k_{S^c} ≥ δD.                                      (1)

In particular k has a positive fraction of its logarithmic mass outside every fixed S along every sequence of exponential-height true Wieferich owners. This excludes fixed-support coindices and even coindices with a moving exceptional part of size exp(o(D)), at those heights.

There is a useful stronger formulation for ORDINARY as well as Wieferich factors: the same conclusion holds if one replaces p²|A^D−1 by the condition that D has a prime divisor not dividing A. For arbitrary p this latter condition rules out the resonant torus exception. Thus for base two in EVERY fixed dyadic color, all actual prime factors at growing odd ranks d>1 and log p≥εd satisfy (1) with a color-dependent δ, regardless of native depth. For genuine Wieferich owners, no exception for pure dyadic order is needed: the depth-two congruence itself removes it.

## 2. Apply the almost-unit gcd theorem to the actual index

Set u=A^D and v=p−1=Dk. Both are positive integers. In the Wieferich case p² divides u−1, while in every case p divides u−1 by definition of order. Also v+1=p, so

    log gcd(u−1,v+1)=log p≥εD.                           (2)

We have h(u)=D log A and h(v)≤D log A, because p≤A^D−1. Consequently max{h(u),h(v)}=D log A. Let S also denote the set of places of Q consisting of our finite primes and infinity. In Xiao's Definition 1.2 the outside-S height of the pair (u,v) is precisely log v_{S^c}, since u is an S-unit and v is a positive integer. In particular

    h_{S^c}(u,v) ≤ log k_{S^c}+log D,
    h(u,v)=log max{1,u,v}=D log A.

Apply Xiao Corollary 3.7 (or Theorem 1.3), to the two fixed coprime nonconstant polynomials f(X,Y)=X−1 and g(X,Y)=Y+1, which do not vanish at the origin. Take the gcd tolerance ε0=min{1/4, ε/(2 log A)}>0. There exists a fixed almost-unit tolerance δ0>0 and a proper Zariski-closed exceptional subset Z of G_m², such that all almost (S,δ0)-unit pairs outside Z satisfy log gcd(f(u,v),g(u,v)) < ε0 max{h(u),h(v)}. This is strictly below εD.

Choose δ>0 so small that δ<δ0 log A/2. If log k_{S^c}<δD and D sufficiently large, then log D≤δ0 D log A/2, so the pair is an almost (S,δ0)-unit. By (2) it must lie in Z.

The last clause of Xiao's Theorem 1.3 and the proof of Corollary 3.7 explicitly gives the Evertse torus-coset refinement: the exceptional set can be chosen as a (possibly infinite) union of positive-dimensional torus cosets inside a proper Zariski-closed set. In dimension two this entails only finitely many distinct cosets, since each proper positive-dimensional torus coset is an irreducible curve, necessarily equal to one of the finitely many irreducible curve components of the proper closed set containing it. Allowing finitely many isolated points changes nothing. If applying the underlying Evertse theorem requires a further reduction of δ0, do so once after fixing the closed set. The inequalities for almost units remain valid after decreasing δ0. We use the published qualitative result, not an effective cutoff.

Consequently every remaining exceptional pair lies on one of finitely many fixed curves

    u^a v^b = λ,     (a,b)∈Z² nonzero, λ∈Qbar^*.

Indeed the character lattice of a one-dimensional subtorus of G_m² has rank one. A coset containing any rational pair of positive integers has λ positive rational; discard the other cosets.

## 3. Exact p² contact removes the torus exceptions

On any fixed exceptional coset, since u≡1 mod p and v≡−1 mod p, reduction of the monomial relation (also valid for negative exponents because both u,v are p-units) gives λ≡(−1)^b mod p. For p large the denominator of λ is prime to p. Unless λ=(−1)^b as a rational identity, this allows only finitely many p on that coset. But D→∞ forces p≥D+1→∞. Therefore it suffices to handle λ=(−1)^b. Positivity then requires b even and λ=1.

If p is Wieferich for A, our actual u≡1 mod p². Also

    v^b=(p−1)^b≡(−1)^b(1−bp)≡1−bp mod p²

for every fixed even integer b, including negative b. Thus u^a v^b=1 implies p|b. For b≠0 this is impossible at all sufficiently large p; for b=0 the relation is u^a=1 with a≠0 and u>1, likewise impossible.

This removes all exceptional cosets at large D and proves (1). In particular there is no unproved arithmetic assumption on the actual pure-dyadic color or on prime ranks: the extra p-adic digit intrinsic to a Wieferich contact is exactly what destroys the potential resonance.

For general p of actual order D (without the Wieferich hypothesis), the same mod-p argument leaves only u^a v^b=1. If b=0 it is impossible, and if b≠0, every prime factor of v must be among the prime factors of u=A^D. Since D divides v, this forces D to be supported on the prime factors of A. Thus if D contains any outside prime, no exceptions remain. This proves the stronger ordinary-factor formulation. For A=2, the surviving ordinary torus shape necessarily has v a pure power of two, so p is a genuine Fermat-type prime with pure dyadic order, consistent with that restriction.

## 4. Consequences and exact scope

For the homogeneous plus-one family, p|2^(2^s d)+1 at a true native odd rank d means D=2^(s+1)d. The initial log-height threshold log p≥εd therefore implies log p≥(ε/2^(s+1)) D, so the theorem applies uniformly for fixed s. At d→∞ it applies even without Wieferich status, since d>1 odd. The relevant coindex is exactly (p−1)/(2^(s+1)d), not a symbolic rank label.

For every fixed S and every exponential-height threshold, unrestricted high-index square owners must have a moving coindex part whose logarithm is at least a fixed positive constant times D. In particular one cannot realize such a high-index obstruction with a fixed finite-prime multiplicative support, or by adjoining to it only factors with total logarithm o(D). By diagonalizing the finite supports, there is also some nonexplicit function T(D)→∞ such that all these large-height owners have a prime divisor of k exceeding T(D). This last conclusion is only qualitative, not a uniform effective smoothness threshold.

The theorem is pointwise at actual native owners, and is about coindex support rather than squarefree-kernel size. It complements the prior subexponential-size sparse smooth-index sieve, but does not provide a shrinking height ratio ε(D)→0, a quantitative bound for growing S, or a reciprocal-rank summable estimate for the unrestricted high-index sector. A coindex consisting of one large moving prime is not excluded.
