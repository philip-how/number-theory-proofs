# Exact supersingular prime-power division discriminants at actual factorial contacts

29 December 2026. AI-assisted research note; no priority claim. Companion to [composite division fields](factorial-composite-division-fields.md). This detects depth of an actual exterior prime, including exact square contacts. It does not forbid them.

**Theorem.** Use the actual shifted-factorial row of the composite theorem for sufficiently large n and signed nonzero c with log|c|≤n^(3/4):
 n!=a b³, n!+c=Tz², B=ca², N=ab, K=Q(√T),
 E:y²=x³+B, P=(N,az√T).
Let p>n, p∤6c, p≡2 mod3, with s=v_p(n!+c)>0, so E has good supersingular reduction at p. For each k≥1, let L_{p^k}=Q(x(R)) for [p^k]R=P. The composite theorem gives [L_{p^k}:Q]=p^(2k) and the same maximal-order field-discriminant exponents for all choices of R.

If s=1 or2, this field is totally ramified at p with exactly one prime above p, and its discriminant exponent is exactly
 s=1: v_p(disc L_{p^k})=((2k+1)p^(2k)−1)/2,
 s=2: v_p(disc L_{p^k})=k p^(2k).
In particular an actual depth-two square owner has a distinct different exponent from a depth-one ordinary contact at every prime-power division level.

For s≥3 put r=floor((s−1)/2) and F=K_v at p. If k≤r, there is a local [p^k]-division point over F itself, and the other preimages are its translates by E[p^k], locally contained in F(E[p^k]). If k>r, there exists a local factor of the x-fiber over F of total degree p^(2(k−r)) and exact different exponent
 (k−r)e_F p^(2(k−r)),
where e_F=2 for odd s and1 for even s. This is a specified Eisenstein local subfiber, not a classification of all remaining local factors.

## 1. Formal depth forced by the actual prime

Because p∤BN and N³+B=a²(n!+c), we have v_p(N³+B)=s. Also K_v=F is ramified quadratic over Q_p if s odd, unramified or trivial if s even. Write e_F=v_F(p)=2 or1 respectively, with valuation v_F normalized integrally. The j=0 curve E has good reduction since p∤6B. It is supersingular at p≡2 mod3: cubing is a bijection on F_p, so summing the quadratic character in y²=x³+B gives p+1 points and trace zero, which at p>3 is the supersingular case. Its p-formal group has height2.

By Hensel there is a unique root θ∈Q_p of θ³=−B with θ≡N mod p; the derivative there is a unit. Put S=(θ,0), an actual rational local 2-torsion point. Since
 (N−θ)(N²+Nθ+θ²)=N³+B
and the second factor is a unit (residue 3N²), v_p(N−θ)=s. We also have v_p(y(P))=s/2. The addition formula gives
 x(P−S)=y(P)²/(N−θ)²−N−θ,
of valuation −s in the Q_p normalization. Thus Q=P−S belongs to the formal group, and its parameter t(Q)=−x(Q)/y(Q) satisfies
 v_F(t(Q))=e_F s/2.
In particular this depth is exactly1 for s=1 or2. Supersingularity makes [p^k] on the geometric special-fiber points injective and surjective (purely inseparable). Since p odd, [p^k]S=S. Every [p^k]-preimage of P therefore reduces to S, so after subtracting S each lies in the formal group and solves [p^k](t)=t(Q).

## 2. Exact Eisenstein different at the two smallest contact depths

Assume s=1 or2. Write t₀=t(Q), so v_F(t₀)=1. The formal multiplication series [p^k](t) has first unit coefficient at degree p^(2k): modulo the maximal ideal the [p]-series has first nonzero coefficient at degree p² by height2, and composition k times gives the claimed first degree. Hence the series [p^k](t)−t₀ admits, by Weierstrass preparation over the complete DVR O_F, a distinguished monic polynomial of degree d=p^(2k) times a unit series. Its lower coefficients lie in the maximal ideal and its constant term has valuation1 (divide the original constant −t₀ by a unit). It is Eisenstein.

Any root τ in the formal disc generates a field C/F totally ramified of degree d, with uniformizer τ and integer ring O_C=O_F[τ]. The invariant differential of the integral formal group is a unit power series times dt. Pullback under [p^k] multiplies it by p^k; therefore the derivative [p^k]'(τ) equals p^k times a unit, of valuation ke_F in the F-normalization. At a zero the derivative of the distinguished polynomial differs from this derivative by a unit. The monogenic different formula gives exact normalized exponent
 d(C/F)=d·ke_F.
The local point field equals this parameter field by convergence of the standard formal expansions, and equals F(x(R)), since an automorphism over F fixing x(R) cannot negate R (its m-multiple is the non-torsion P).

Let L_loc=Q_p(x(R)) for the chosen local embedding of the degree-d rational field L_{p^k}. Because [F(x(R)):F]=d and [L_{p^k}:Q]=d, the local degree [L_loc:Q_p] is also d, so L has a unique place over p. If s=2, F/Q_p unramified or trivial, and C=L_loc F totally ramified over F; unramified base change preserves ramification degree and different exponent. Hence L_loc/Q_p totally ramified of degree d and different exponent kd, equal to the discriminant exponent.

If s=1, F/Q_p ramified quadratic tame (p>3), and its different exponent1. The composite C=L_loc F is totally ramified over F, hence over Q_p. Since d is odd, [C:L_loc]=2 and L_loc/Q_p also totally ramified of degree d. The quadratic C/L_loc is tame with different exponent1. Applying the different tower formula, in the normalized valuation on C,
 d(C/Q_p)=d(C/F)+d·d(F/Q_p)=(2k+1)d,
 d(C/Q_p)=d(C/L_loc)+2 d(L_loc/Q_p)=1+2 d(L_loc/Q_p).
Thus the discriminant exponent of L at p is ((2k+1)d−1)/2. This proves both exact formulas and total ramification.

## 3. Deeper actual contacts and specified subfibers

Now s≥3 and r=floor((s−1)/2). The formal logarithm is an isometric analytic isomorphism to the additive maximal ideal in this local field: every nonzero parameter there has Q_p-normalized valuation at least1/e_F≥1/2>1/(p−1). In its domain the [p]-map corresponds to multiplication by p. Thus starting from depth e_F s/2, one may divide Q in the formal domain by p^k for k≤r. The resulting depth is e_F(s/2−k)≥1. Adding S gives an actual local division point; all other division points differ by p^k-torsion.

At k=r the formal division point Q_r has exact depth1: if s odd its depth is s−2r=1, if s even it is s/2−r=1. For k>r, solve the subfiber [p^(k−r)]U=Q_r. The same height2 Weierstrass argument applies with k−r in place k, giving totally ramified degree p^(2(k−r)), exact different exponent (k−r)e_F p^(2(k−r)) over F. Each such U yields an actual p^k-division point S+U of P, and its x-coordinate uniquely determines it over F. This identifies an actual local factor of the global irreducible x-fiber after base change to F. Other local factors may correspond to divisions of Q_r translated by torsion at earlier stages; their full ramification is not asserted.

The exact formulas in Section 2 apply to every actual exterior supersingular contact of those depths and every k, without a height cutoff on the owner p. They distinguish depths arithmetically but leave the generic existence of an isolated square owner unresolved.
