# Actual p² wild signature: harmonic progression transform and polynomial-profile obstruction

28 December 2026. AI-assisted research note; no priority claim. Unconditional arithmetic profile restriction, not an arbitrary square-owner exclusion.

Let r>3 prime, p native prime ord_p(2)=2r, p=1+r n (n=2t). Put η=2^(-2) modp, primitive rth root. For every z=1..r−1 define the actual integer/rational-unit Fermat quotient
    W(z)=Q_p(1−2^(−2z)) in F_p,
where Q_p(u)=(u^(p−1)−1)/p modp for units modp². Let q=Q_p(2). The square owner condition p²|2^r+1 is exactly q=0 by LTE (p∤2r).

Define finite logarithm L_p(X)=Σ_(j=1)^(p−1) X^j/j in F_p[X]. Binomial expansion modp² gives
    (1−x)^p ≡ 1−x^p−p L_p(x) modp².
Taking x=2^(−2z), q_p(x)=−2z q, hence the exact actual-depth identity
    L_p(η^z)=−(1−η^z) W(z)+2z q η^z.                 (1)
At a true square owner the derivative drift term vanishes. Also W(r−z)=W(z) at a true W prime, since η is the actual rth root modp² and Q_p(η)=0. For an ordinary prime there is a nontrivial correction:
  η lift x0=2^(−2), x0^r=1+p u with u=−2r q/(p−1) modp=2r q modp.
  1−x0^(r−z)=(1−x0^(−z))−pu x0^(−z). Using Q_p(a+pb)=Q_p(a)−b/a gives W(r−z)=W(z)+2zq+2r q/(η^z−1). Thus evenness for all z is an exact depth detector (ordinary q≠0 cannot make 2z+2r/(η^z−1)=0 for all z; see below if needed). Identity (1) itself is exact for every actual native p.

The additive exponent Fourier transform of (1) reads
    H_k = (1/r)Σ_(z=0)^(r−1) η^(−kz) L_p(η^z)
        = Σ_(1≤j≤p−1,j≡k modr) 1/j,
because H_{p−1}=0 gives the z0 term0. For k=1..r−1,
    H_k=Σ_(ell=0)^(n−1) 1/(k+r ell).
All this is in F_p, unlike tame order-r signatures living in F_r.

## Polynomial profile gives a genuine pointwise owner-height obstruction

Suppose a true W p's actual wild W(z) agrees on representatives 1≤z≤r−1 with a polynomial P(z)∈F_p[Z] of degree d. Then
    r−2 < (2d+3)(n+1),
so in particular p=rn+1 > 1+r[(r−2)/(2d+3)−1].
This is unconditional; it excludes actual square owners of prescribed bounded-degree wild phase at height below a constant times r² (for fixed d). It does not cover arbitrary high indices or imply wild polynomial shape automatically.

Proof: Let S_P(u)=Σ_(z=1)^(r−1) P(z)u^z. On nontrivial rth roots u this is a rational function whose numerator and denominator have degrees at most d+1, with denominator dividing (1−u)^(d+1). Indeed apply differential operators (u d/du)^j to (1−u^r)/(1−u)−1 for j≤d representing P, then set u^r=1. Differentiating a term with denominator degree ≤j+1 yields degree ≤j+2; factors u^r resulting from derivative of numerator reduce to1 at evaluation, so inductively numerator degree≤j+1 after common denominator. For q=0, (1) gives H_k=−(S_P(η^(−k))−S_P(η^(1−k)))/r for k=2..r−1. Thus H_k=N(η^(−k))/D(η^(−k)) where N,D degrees ≤2(d+1), D nonzero away from u=1,η^(-1).

Put T(X)=∏_(ell=0)^(n−1)(X+r ell) over F_p. It has distinct simple roots, since n<p. H_k=T'(k)/T(k) for 1≤k≤r−1; no denominator vanishes there because integers k+r ell∈[1,p−2]. Then
    U(k)=T'(k)D(η^(−k))−T(k)N(η^(−k))=0
for consecutive k=2..r−1. U is a sum of exponential polynomials Σ_(j=0)^(2d+2) P_j(k) η^(−jk), deg P_j≤n. It satisfies the constant-coefficient recurrence with characteristic ∏_(j=0)^(2d+2)(Z−η^(−j))^(n+1), order (2d+3)(n+1) and nonzero constant coefficient. If r−2 is at least this order, its consecutive zero block forces U(k)=0 for all integer k, forward and backward. By CRT modulo pr choose k≡0 modp and k≠0,1 modr. Then T(k)=0 while T'(k)≠0 and D(η^(−k))≠0, contradiction. This proves bound.

For constant P, H_k=0 for every k=2..r−1 since S_P(u)=−P both roots. Then T' polynomial has r−2 distinct zeros so n−1≥r−2, hence stronger exact p≥1+r(r−1).

Robust extension: if W(z) differs from degree-d P at s exceptional z, H_k also has a sum of at most s exponential terms c_z η^(−kz)/r, where c_z=−(1−η^z)(W(z)−P(z)). After multiplying D, U involves at most (2d+3)(s+1) distinct exponent frequencies, each coefficient degree≤n. Same recurrence argument with CRT gives r−2 < (2d+3)(s+1)(n+1), so p must exceed r²/[(2d+3)(s+1)] up to linear r. This is a wild-profile exclusion of concrete actual p² contacts. Evenness and drift identity distinguish the square depth, but profile bound alone does not force an arbitrary p W signature to be low-degree; no generic exclusion.

Remark: for ordinary p the extra Fourier drift has simple rational expression in η^(-k), so a similar low-degree bound can be proved there. The actual-depth identity and evenness are the new square-vs-ordinary readouts; the polynomial recurrence is a direct arithmetic constraint rather than a proof of generic square-depth elimination.
**Evenness detector proof.** at ordinary q≠0, equality W(r−z)=W(z) for z=1 and2 would imply η=1−r and η²=1−r/2 modp. Squaring the first and comparing gives r(2r−3)=0 modp, impossible since p≥2r+1, r>3. Thus these two paired equalities alone characterize true p² depth among actual native p. The depth distinction is exact even if other wild moments have arbitrary values.

## Modular validation

[Checker](../checks/fermat-wild-harmonic-recurrence.py) verifies the finite-log identity, exact two-pair detector, and harmonic Fourier transform on 12 ordinary actual base-2 native factor cases (prime ranks 5 through 61, p≤100,000), and 12 corresponding Teichmüller-lifted bases a≡2 mod p with a^(p−1)≡1 mod p². The latter are true zero-drift general-base checks, **not** base-2 Wieferich examples. Both branches passed. The recurrence obstruction is the algebraic proof above.


## Exact all-depth two-pair detector

This strengthens the first-digit evenness test to every actual depth. Let a be any integer with ord_p(a)=2r, where r>3 need not be prime, p≥2r+1. Put x=a^(-2) in Z_p, Δ=x^r−1, h=v_p(Δ)=v_p(a^r+1)≥1. For z=1,2 define
    R_z=(1−x^(r−z))/(1−x^z).
Both denominators are units since x has exact order r modulo p. As a rational p-adic identity,
    R_z=−x^(−z)(1−Δ/(x^z−1)).
Since r divides p−1 and p is odd,
    R_z^(p−1)=(1+Δ)^(−z(p−1)/r)(1−Δ/(x^z−1))^(p−1).
The exponent in the first factor is an integer, possibly negative. First-order binomial expansion is valid mod p^(h+1), since Δ² has valuation 2h≥h+1. Hence
    R_z^(p−1)−1 ≡ −(p−1)Δ[z/r+1/(x^z−1)] mod p^(h+1).
All brackets are p-integral. If both brackets vanish modulo p, the residue η=x modp satisfies η=1−r and η²=1−r/2, which forces r(2r−3)≡0 modp, impossible since p≥2r+1 and r>3. Therefore at least one bracket is a unit and the exact depth is
    v_p(a^r+1)=min_{z=1,2} v_p(R_z^(p−1)−1).
This also works for composite r>3. In particular the two paired tests characterize every depth using integer arithmetic modulo any prescribed p-power, not just the square-depth case. This is a direct equivalence; no exclusion of the owner itself is inferred.
