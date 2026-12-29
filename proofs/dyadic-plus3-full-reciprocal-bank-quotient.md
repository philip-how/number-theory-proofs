# Exact reciprocal transfer of the full nonnative factor bank and owner-order quotient

AI-assisted partial theorem, 29 December 2026. This is an exact arithmetic relation between two actual fixed-shift rows, extending the [single exact-depth companion transfer](dyadic-plus3-prime-index-exact-reciprocal-companions.md) and its common-period inverse choice. It gives collective and pointwise high-owner constraints, including a genuinely fresh reciprocal wild-order requirement in the full-transfer case. No arbitrary singleton owner exclusion or fixed-shift squarefree-infinitude claim.

In this note “r-divisible tame order” means exactly r|ord_q(a), not the term “native” sometimes used elsewhere for a base-Wieferich prime.

## 1. Full simultaneous transfer at exact depth, and the maximal reciprocal gcd

Let a=2 or 4, r>a+3 an odd prime, and A=a^r+3. For every prime q|A write h_q=v_q(A)>0 and d_q=ord_q(a). Every q is >3 and q≠r (since A≡a+3 modr). Partition the exact row factorization as
    P=∏_{q|A, r∤d_q} q^{h_q},
    J=∏_{q|A, r|d_q} q^{h_q},
so A=P J and gcd(P,J)=1. Call P the transferable bank and J the r-divisible-order bank.

First, NO prime q|J can divide any reciprocal plus row B_t=3^t+a with t odd. Indeed −3=a^r modulo q, and if r|d_q then ord_q(−3)=d_q/r<d_q since r is prime. The reciprocal tame contact would give (−3)^t=a, impossible by this strict subgroup order.

For each q|P, the orders of 2 and 3 modulo q^{h_q+1} are prime to r. For 2 this follows because ord_q(2) divides 2d_q and every higher order multiplies by a power of q≠r. For 3 likewise ord_q(−3) divides d_q (in fact equals it here), so ord_q(3) divides 2d_q and the same lift reasoning applies. Choose an odd PRIME t in the single reduced inverse progression
    r t ≡1 mod L, where
    L=lcm(4(a+3), all q|P, all 2 ord_{q^{h_q+1}}(2),
                          all ord_{q^{h_q+1}}(3)).
When P=1 the corresponding lcm over no primes is 1. Because r>a+3 and r∤d_q for every transferred q, we have gcd(r,L)=1. Dirichlet supplies infinitely many such t, and we may take t>a+3 and as large as desired.

Every transferred q has q∤t, and a^(rt)≡a mod q^(h_q+1). LTE for the difference of t-th powers of −3 and a^r gives exact valuation h_q+v_q(t)=h_q, so
    v_q(B_t)=h_q          for every q|P.
Consequently gcd(A,B_t)=P exactly on the chosen progression: every q|J is absent, and every q|P transfers with its entire exact depth. For arbitrary odd t the gcd divides P, by the first paragraph. We have therefore identified the maximum reciprocal gcd over odd prime t:
    max_{t odd prime} gcd(a^r+3,3^t+a)=P,
and the maximum is attained with exact depths on an explicit reduced prime progression.

All transferred primes also preserve their prime-index Legendre symbols:
    (q/t)=(q/r).
Indeed t≡r^{-1} modq and t≡r mod4, so reciprocity gives equality. If ((a+3)/r)=-1, then ((a+3)/t)=-1 as well (a+3 is 5 or7 and t is inverse modulo 4(a+3)); all q|J satisfy q≡1 modr, so (P/r)=-1 and thus (P/t)=-1. Since B_t≡a+3 modt, its fresh-factor quotient B_t/P has Legendre sign +1 modulo t. This is a collective compatibility of the companion-selection rule, not a claim that fresh factors are all quadratic residues individually.

An effective bound for some reciprocal prime t>a+3 follows from Linnik: log L=O_a(1+log P), since for each transferred q the orders at q^{h_q+1} both divide (q−1)q^{h_q}, and the additional factors q and 2 cost at most O(log q) per q. If necessary adjoin one prime ℓ>a+3 not dividing L, require t≡1 modℓ so no prime t≤a+3 qualifies. The smallest such ℓ is O_a(1+log L) by the elementary lower Chebyshev bound (otherwise all eligible smaller primes divide L). The progression remains reduced and its log modulus is O_a(1+log P). Linnik gives a prime t≤exp(O_a(1+log P)) in it.

## 2. Matching orientations and integral/fractional reciprocal quotients

The shifted rows at these odd prime exponents have the same imaginary quadratic field in their norm descriptions. The full exact-depth transfer above matches each chosen prime's orientation as well.

### Even original exponents n=2r, a=4

Work in E=Q(s), s=√−3 (class number one, units μ6). Set
    η=2^r+s,          N_E η=A=4^r+3,
    k=(t−1)/2,        ξ=2+(-1)^k3^k s,   N_E ξ=B_t=3^t+4.
For a carried q|P, let mathfrak q be its prime above q dividing η. It is unique because η−barη=2s is a q-unit difference; v_mathfrak q η=h_q and the conjugate prime does not divide η. In O_E/mathfrak q^{h_q}≈Z/q^{h_q}, we have s≡−2^r and 3≡−4^r. Thus
    ξ≡2+(-1)^k(-4^r)^k(-2^r)
      =2−2^{rt}≡0 mod mathfrak q^{h_q}.
Since the norm of ξ has q-adic valuation exactly h_q by §1, this is the same orientation and exact depth; the conjugate prime does not divide ξ. Moreover
    barξ≡4,   barη≡2^{r+1}     mod mathfrak q^{h_q},
both units, so
    barξ/barη ≡2^{1−r} mod mathfrak q^{h_q}.             (1)

Put δ=ξ/η. Its rational norm is B_t/A. Its fractional principal ideal has
- zero valuations at all carried primes q|P;
- strictly negative valuations precisely at the original oriented primes above q|J, because those rational primes are entirely absent from B_t;
- positive valuations precisely at the fresh primes dividing B_t/P, all lying outside the rational support of A.
There is no support at 2,3. If J=1 the quotient is integral, and all of its prime factors are genuinely fresh. Equation (1) says at every carried oriented q that barδ is a local unit with exact indicated residue.

### Odd original exponents n=r, a=2

Work in E=Q(s), s=√−6 (class number two, units ±1, both 2 and 3 ramified). Set
    η=2^((r+1)/2)+s,                     N_E η=2A,
    ξ=3^((t+1)/2)+(-1)^((t+1)/2)s,       N_E ξ=3B_t.
At a carried oriented q, s≡−2^((r+1)/2), 3≡−2^r modulo q^{h_q}. Since rt≡1 modulo twice the order of 2 at this depth,
    3^((t+1)/2)≡(-1)^((t+1)/2)2^((r+1)/2)
there. Thus ξ vanishes in the same orientation, and the norm's exact depth again proves exact equality. The conjugate ratio is
    barξ/barη≡(-1)^((t+1)/2) mod mathfrak q^{h_q}.       (2)
The rational factors 2,3 in the norms are removed by a fixed correction:
    δ=s ξ/(3η),       N_E δ=B_t/A.
Indeed if P₂,P₃ are the ramified primes of E, then (s)=P₂P₃, (3)=P₃², v_{P₂}(η)=1, v_{P₃}(ξ)=1, and the other of these valuations in each element is zero. Hence all valuations at 2,3 cancel. As in the even case, the fractional principal ideal of δ has zero carried valuations, exact negative old J valuations, and positive fresh B_t/P valuations, disjoint rational supports. It is integral if J=1. By (2), at any carried oriented q we have
    barδ²≡-2/3≡2^{1−r} mod mathfrak q^{h_q},             (3)
using 2^r≡−3 at that depth. Squaring also permits us to express the numerator and denominator via principal generators of prime-ideal squares in the class-number-two field.

## 3. Forced lifted order at a carried high ordinary square owner

For any carried q and depth h=h_q, the local ring O_E/mathfrak q^h identifies with Z/q^h. Put D_q^*=ord_{q^h}(2). Choose principal generators γ_l of oriented primes for the even E case, and generators of their squared ideals for the odd E case. For δ (even) or δ² (odd), its exact ideal factorization gives up to a global unit
    δ or δ² =
       ∏_{l|B_t/P} γ_l^{v_l(B_t)}
       · ∏_{l|J} γ_l^(−h_l),
using the fresh orientations from ξ and old orientations from η. All these primes are distinct from every carried q and all their conjugate generators are units at the oriented carried prime. Thus in the local unit quotient by the images of global units, the new-bank-minus-old-J conjugate generator product equals the class of 2^(1−r), by (1) or (3). Its order before taking the unit quotient is exactly
    D_q^*/gcd(D_q^*,r−1).
The quotient can reduce this order by at most 6 (even case) or 2 (odd case), the sizes of the global unit groups.

In particular if p is a carried actual ordinary square owner with depth h_p≥2 and p>r, then D_p^*=p^{h_p−1} ord_p(2), and p∤r−1. Hence the genuine fresh-minus-old-J local cofactor source has full p-primary order p^{h_p−1}, and total order at least
    p^{h_p−1} ord_p(2)/(6(r−1)).
At least one of the genuine new or old-J companion generators has local residue class with full p-part order p^{h_p−1}, with its multiplicity not divisible by p. This follows because the product of elements each having strictly smaller p-primary order also has strictly smaller p-primary order, in the cyclic local group. In the full-transfer case J=1 the forced companion is entirely fresh, outside ALL prime factors of A.

At exact depth h_p=2 this can be expressed by the Fermat quotient Q_p(z)=(z^{p−1}−1)/p modp of a p-local unit:
    ∑_{l|B_t/P} v_l(B_t) Q_p(barγ_l)
      −∑_{l|J} h_l Q_p(barγ_l)
        =(1−r)Q_p(2) ≠0.                                (4)
Global units have zero such character, and the right side is nonzero by ordinariness and p>r. Thus even when the original actual cofactor is wild-quiet at p, a fully transferred row supplies an actual fresh companion with nonzero p-wild residue. If J is nonempty, it still forces a fresh witness whenever the original J contribution is zero (or more generally not the value cancelling the right side). This is a new reciprocal quotient constraint, not a claim that every original cofactor itself is wild-nontrivial.

If the original row is a true singleton and its owner p lies in P, the reciprocal row contains p² to exact same depth. Should the reciprocal row also be a true singleton, p is its sole repeated owner and all fresh factors have exact depth one, as do all old J factors. If instead the original owner lies in J, it is entirely ABSENT from every odd reciprocal row. These are precise compatibility alternatives; neither type is universally excluded.

## 4. Fresh cubic-character forcing for the even family

Keep a=4 and the matched orientations of §2. Use the unique primary generators π_l≡1 mod3 in E, and c_l=χ_l^(3)(2) at the relevant actual orientation. For original η=2^r+s with r odd, the known exact cubic profile is
    ∑_{l|A} h_l c_l = −1 in F₃.
For reciprocal ξ=2+(-1)^k3^k s, t>3 odd gives k≥1; ξ≡−1 mod3 and ξ≡1 mod2. Thus in its primary factorization the total unit is −1. Cubic reciprocity at the inert prime 2 gives
    ∑_{l|B_t} v_l(B_t)c_l =0 in F₃,
since ∏ primary generators to their actual powers is −ξ, reducing to 1 mod2, and the cubic symbol mod2 identifies with that residue in F₄^×. This uses the same orientation convention: the carried factors have identical oriented generators and exponents by §2.

Subtract the transferred bank from both totals. The new factors of B_t/P satisfy
    ∑_{l|B_t/P} v_l(B_t)c_l = 1+∑_{l|J} h_l c_l.        (5)
In particular if J=1, or more generally if the old J aggregate is not −1 in F₃, then there must be a genuinely fresh prime l∤A with noncube2 and exact multiplicity not divisible by3. Since t is a prime >3 and actual 3^t≡−4 modl, the same prime has 3 noncubic: t χ_l^(3)(3)=2 c_l in F₃, and t is invertible. At a reciprocal true singleton with carried repeated owner, the fresh companion is exact once. If a carried high ordinary owner also exists, (4) separately forces a fresh p-part witness in the full-transfer case; these need not be the same fresh prime.

This gives exact new arithmetic of reciprocal companion banks (including wild and cubic forcing) without treating the fresh quotient factors as arbitrary independently sampled primes. It still allows reciprocal rows to have additional factors, and all unrestricted high-order singleton questions remain open.
