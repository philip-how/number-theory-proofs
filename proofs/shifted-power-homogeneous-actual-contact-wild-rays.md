# Actual contact rays from a shifted square owner via homogeneous prime-power layers

AI-assisted partial theorem, 29 December 2026. Unlike a pure primitive factor of a single base-power layer, every extracted prime here is a genuine contact prime for at least one of the two fixed reciprocal plus families. The theorem gives exact wild-digit transmission from an actual owner to infinitely many such fresh contacts. It is not a squarefree-infinitude theorem.

## 1. Genuine shifted contacts in every homogeneous layer

Fix coprime a,b≥2 (in particular any of (2,3),(3,2),(4,3),(3,4)), and an odd prime t>a+b. Let
    x=−a, y=b^t, w=y/x.
For each k≥1 put m=t^(k−1), φ=(t−1)m, and form the positive integral homogeneous factor
    F_k=x^φ Φ_(t^k)(w)
       =∑_(j=0)^(t−1) y^(jm) x^((t−1−j)m)
       =(y^(t^k)−x^(t^k))/(y^(t^(k−1))−x^(t^(k−1))).
The expression is positive because the odd exponent powers of x are negative and those of y positive; no denominator is zero. Also F_k>1, as y>|x| need not hold but y=b^t>|x| for t>a+b, and the quotient is at least (y^(tm))/(2 y^m)>1.

Every prime P dividing F_k is coprime to ab. Moreover t cannot divide F_k: y−x≡a+b modt≠0 by Fermat, and reducing the quotient modulo t gives (y−x)^{(t−1)t^(k−1)}≠0. At any remaining prime P the homogeneous cyclotomic equation implies
    ord_P(w)=t^k,
since P≠t and the roots of Φ_(t^k) in residue characteristic prime to t have exact order t^k. In particular P≡1 modt^k, all such primes are fresh across distinct levels k (the ratio w is fixed), and they escape every fixed finite prime bank.

Crucially each such P is an **actual shifted-power contact prime**. In the cyclic group F_P^*, the ratio y/x has t-power order, so outside the t-primary part of F_P^*, the components of x and y=b^t coincide. Raising to t is an automorphism on all these other primary components, so the components of x and b generate the same subgroup at every prime order factor other than t. The t-primary components have comparable orders, because this primary group is cyclic of prime-power order. Consequently either x∈⟨b⟩ or b∈⟨x⟩ (or both).

In the first case b^n=x=−a modP for some positive integer n, giving an actual contact in b^n+a. In the second x^n=b for some positive n, and n may be chosen odd: if the order of x is even, x and b have the same nontrivial 2-primary generated subgroup, so the discrete logarithm is odd; if the order is odd, adding the order adjusts parity. Thus a^n=−b for some odd n, an actual reciprocal contact in a^n+b. The same parity argument also makes the forward exponent n odd if desired. At least one containing subgroup has t-primary order at least t^k, because the ratio b^t/x has t-order t^k. Therefore the supplying family may be chosen so that its true base order is divisible by t^k.

This actual-contact property comes from using the **same prime t** for the source exponent and the homogeneous cyclotomic layer, not a generic fresh primitive prime of one base alone.

## 2. Mixed wild transmission from an actual high square owner

Now suppose q>t is an actual square owner of y−x=b^t+a, with exact h=v_q(y−x)≥2, and write
    T=(y−x)/q^h,    z=w−1=q^h T/x.
At the odd prime q, use the additive principal logarithm on q-local units
    L_q(v)=log_q(v^(q−1))/(q−1).
For p-adic principal units 1+u it is the ordinary logarithm, with valuation v_q(u) when u≠0. All x,y,t,F_k are q-units: for F_k, reduction w=1 gives F_k≡t x^φ≠0 modq.

The following centered expansion is exact through the second contact digit:
    L_q(F_k) ≡ c₀+c₁ m+c₂ m² mod q^(2h+1),                  (1)
where
    c₀=L_q(t),
    c₁=(t−1)L_q(xy)/2,
    c₂=(t²−1)(log_q w)²/24.                                 (2)
Indeed F_k=t x^φ S with
    S=(1/t)∑_(j=0)^(t−1) (1+z)^(jm).
Let μ=m(t−1)/2. Binomial expansion through z² gives S=1+μ z+[E((jm)²)−μ]z²/2 modulo q^(3h), where E is the uniform average over j=0,…,t−1. Its logarithm is
    log_q S ≡ μ(z−z²/2)+Var(jm)z²/2
             ≡ μ log_q w + m²(t²−1)(log_q w)²/24
             mod q^(2h+1).
Here Var(jm)=m²(t²−1)/12, and q>t≥7 ensures every displayed small denominator is a q-unit; omitted terms in the log have valuation ≥3h≥2h+1. Combining the prefactors gives (1), because φ L_q(x)+μ log_q w=φ L_q(xy)/2.

In particular v_q(c₂)=2h exactly: q>t and both primes odd give q∤t²−1, and log_q w has valuation h. Let s=min(v_q(c₀),v_q(c₁),2h), with the valuation of zero taken as infinity. Divide (1) by q^s and reduce modq, obtaining a nonzero polynomial in m of degree at most two. Let D=ord_q(t). Because 1<t<q, D≠1; D≠2 because t≡−1 modq would require q=t+1, an even number >2. Thus D≥3, and as k runs through a complete set of residues modD, m=t^(k−1) takes D distinct nonzero residues. At most two are roots of that nonzero polynomial. Therefore a proportion at least 1−2/D≥1/3 of all levels k satisfy
    v_q L_q(F_k)=s≤2h.                                       (3)
When s<2h the polynomial is at most linear and at most one residue can fail; if the linear coefficient also vanishes after dividing it is constant nonzero.

At each successful level, factor F_k into rational primes. By additivity of the principal logarithm,
    L_q(F_k)=∑_(P|F_k) v_P(F_k)L_q(P).
Equation (3) implies that at least one actual supporting prime P has
    v_q(P^(q−1)−1)=v_q L_q(P)≤s≤2h.                          (4)
All P here are genuine forward or reciprocal shifted-contact primes by §1, and their ratio orders distinguish different levels. This gives infinitely many distinct fresh actual contacts with bounded cross-Wieferich depth at the genuine high square owner q, even if q is common-Wieferich to both original bases.

In the ordinary-owner case, h≥2 implies both original bases are ordinary at q: the actual relation y≡x modq² and t coprime q give Q_q(a)=tQ_q(b), so either both digits are nonzero or both zero. Their local logarithms then have valuation one, and their difference has valuation h≥2. Hence L_q(xy)=2 L_q(x)+log_q w has valuation exactly one. The coefficient c₁ thus has valuation one (q∤t−1), c₀ has valuation at least one, and c₂ has valuation 2h. Therefore s=1, the reduced polynomial is genuinely linear with nonzero coefficient, and a proportion at least 1−1/D≥2/3 of all levels have
    v_q L_q(F_k)=1.
At each such level there is a genuine fresh shifted-contact prime P with v_q(P^(q−1)−1)=1. This is an unconditional full first principal-unit source at the actual ordinary high owner, not merely a possible prime of a pure base-power layer.

Equation (1), together with z=q^h T/x, also identifies the exact owner cofactor in the linear and quadratic terms: log_q w=q^h T/x modq^(h+1), and c₂/q^(2h)≡(t²−1)(T/x)²/24 modq. The quadratic term is what prevents simultaneous cancellation of the two linear logarithms at common-Wieferich owners; no nonzero first-digit assumption is needed.

## 3. A same-level directional band at the source prime (ordinary case)

Independently of q, if a is ordinary at the source prime t (that is v_t(a^(t−1)−1)=1), then every level F_k contains a prime P in the exact source-index band
    v_t(P−1)=k,
and each such P is necessarily an actual reciprocal contact a^n+b with n odd.

To see this, let ω be the t-adic Teichmüller lift of w reduced modt. It is not 1 since w≡−b/a modt and t>a+b. For m=t^(k−1),
    w^m = ω exp(m L_t(w)),
    w^(tm) = ω exp(tm L_t(w)).
Here raising the root of unity ω to any t-power fixes it, and L_t(w) has valuation at least one. Expanding the two unit expressions w^(tm)−1 and w^m−1 at ω−1, taking their ratio log, and using v_t(m L_t(w))≥k gives
    L_t(F_k)
       ≡(t−1)m [L_t(x)+ ω/(ω−1) L_t(w)] modt^(2k).
Since L_t(w)=t L_t(b)−L_t(x), the bracket equals
    [t ω L_t(b)−L_t(x)]/(ω−1).
The first numerator term is divisible by t² while L_t(x) has exact valuation one by the ordinary assumption. Thus v_t L_t(F_k)=k (the remainder has depth 2k>k). Every P|F_k is 1 modt^k and t∤F_k by §1. Additivity implies some P has v_t L_t(P)=k, equivalently v_t(P−1)=k. At such a P the t-primary part of F_P^* has order exactly t^k; b^t has t-primary order ≤t^(k−1), while b^t/x has t-primary order t^k. Necessarily x has t-primary order t^k. Outside this part their generated primary subgroups agree as in §1, so b∈⟨x⟩ and P is a reciprocal plus contact with an odd exponent.

This guarantees a directional reciprocal witness in every level in that source-ordinary case, in addition to the wild-depth witness from §2 on a positive periodic set of levels. **The two witnesses need not be the same prime.** No simultaneous directional and wild conclusion at an individual prime is inferred from the two aggregate logarithms.

The theorem is a necessary structural consequence at genuine shifted square owners. It produces new actual tame contact primes with explicit source-rank and cross-Wieferich information; it does not ensure they are repeated themselves or bound the original high owner.

## 4. Unconditional fixed-width source-index band; square-capable factors

The directional proof of §3 also yields a bounded source-index band **without** the hypothesis that a is ordinary at t. Keep x=−a,y=b^t,w=y/x and the nontrivial t-adic Teichmüller root ω of w. Set
    K = [ω L_t(y) − L_t(x)]/(ω−1).
We claim K≠0 by the unconditional p-adic linear independence theorem of Baker–Brumer (A. Brumer, [On the units of algebraic number fields](https://doi.org/10.1112/S0025579300003703), Mathematika 14 (1967), 121–124, Theorem 1).

Indeed x and y are multiplicatively independent modulo roots of unity, since their absolute values are powers of the coprime integers a,b≥2. The logarithms of x^(t−1),y^(t−1) in 1+t Z_t are rational-linearly independent: an integer relation would have logarithm zero and, by injectivity of the principal logarithm on 1+t Z_t for odd t, would give x^A y^B a root of unity, forcing A=B=0. Thus Baker–Brumer gives algebraic-linear independence of these two logarithms, and also of L_t(x),L_t(y) obtained by dividing by t−1. The coefficients 1 and ω (a root of unity, algebraic over Q) make ω L_t(y)−L_t(x) nonzero. The denominator ω−1 is a t-unit.

Write s=v_t(K), a finite integer ≥1 depending on a,b,t. The expansion of §3, with no ordinary assumption, says
    L_t(F_k) ≡ (t−1)t^(k−1) K mod t^(2k).
For all k>s−1 the leading term has valuation k+s−1<2k, so
    v_t L_t(F_k)=k+s−1.
Every prime P dividing F_k is 1 modt^k; hence v_t L_t(P)=v_t(P−1)≥k. Additivity implies that some actual contact prime P in **every sufficiently large level** satisfies
    k ≤ v_t(P−1) ≤ k+s−1.                                    (7)
This gives a genuine fixed-width band of source-prime indices on an actual reciprocal contact ray, even if t itself is Wieferich to one or both bases. For s=1 the band is exact k and P is necessarily a reciprocal plus contact by the direction argument of §3. For s>1 we assert only the supplying direction from §1, not that the same P is reciprocal or has the q-wild bound from §2. The bound on s need not be effective for the statement here; its finiteness follows from the named unconditional theorem.

Finally every **repeated** factor P of a homogeneous layer F_k is necessarily a square-capable shifted-contact prime in at least one of the two fixed reciprocal plus families. Indeed P≠t and ord_P(w)=t^k by §1. If v_P(F_k)≥2, then w^(t^k)≡1 modP² (the other cyclotomic factors are P-units, and multiplication by x^φ is a P-unit). Raising to P−1 gives t^k Q_P(w)=0 modP, hence Q_P(w)=0. As w=b^t/(-a), this is
    Q_P(a)=t Q_P(b) modP.
Both Fermat quotients must therefore be nonzero or both zero, since P≠t. Take an actual positive odd plus-contact exponent in one supplying direction, guaranteed by §1. If both bases are ordinary at P, the base's order modulo P² is P times its tame order, and varying along the tame contact class makes its principal digit run through all P digits exactly once. Thus a square lift exists (and can be chosen odd, by keeping or adjusting parity of the lifted period), with arbitrarily large positive exponents in its periodic class. If both bases are Wieferich, both units modulo P² are their Teichmüller lifts, so the true tame congruence lifts automatically to modulus P², again recurring at arbitrarily large positive odd exponents. This proves the claimed square-capability.

Consequently, **if infinitely many** homogeneous levels F_k have a repeated prime, infinitely many distinct genuine shifted square-contact primes occur in the union of the two fixed plus families, with a supplying tame base order divisible by t^k at each such level. No assertion that the F_k are nonsquarefree infinitely often is made. The square-contact implication is one-way; an exact-once homogeneous factor can also be square-capable, but mixed-status exact-once factors need not be.
