# Composite odd radical degree and non-owner depth in the +3 family

Extend [the actual-owner real S-unit radical formula](dyadic-plus3-real-sunit-radical-owner-discriminant.md). Let n≥3, A=2^n+3=Tz², m=n−2, J=Q√(3T) and u>1 the primitive norm-one S-unit with u+u⁻¹=2+3/2^m, as there. Let k≥1 be any integer coprime to 6, v=u^(1/k)>0, L=Q(v). The same real-factor constant-term argument gives [L:Q]=2k. Write g=gcd(k,m), r=ceil(m/k).

For each odd p|k write a=v_p(k), d=v_p(3T)∈{0,1}, e=1+d. At a completion J_P above p, let f be its residue degree, and
λ_p=v_P(u^(p^f−1)−1).
Here v_P is integer normalized. This quantity is finite (u is not a root of unity), at least 1, and independent of the completion since the two possible split embeddings send u to u⁻¹. Set b_p=floor((λ_p−1)/e), c_p=min(a,b_p), P_p=p^(a−c_p). At an actual owner of depth h=v_p(A)≥1, λ_p=h/2 if h is even, λ_p=h if h is odd, so b_p=floor((h−1)/2).

Then the exact field-discriminant exponents are
- E₂=2(k−g),
- E_p=2ak−4(k−k/p^c_p)/(p−1)+(k/p^c_p)d for p|k,
- E_p=k v_p(3T) for all other odd p.

The index of θ=2^r v has exact exponents I₂=rk(2k−1)−mk−k+g and at every odd p,
I_p = [2k v_p(k)+k v_p(3A)−E_p]/2.
In particular the complete integer k need not be a prime power or contain any actual owner. If a non-owner p divides k, its correction is governed by a norm-one S-unit Fermat quotient depth λ_p, not by the valuation of A.

## Proof at p|k

Put k=p^a t with p∤t. Over each completion J_P, the full algebra of t-th roots of u is unramified étale: X^t−u has unit derivative at its unit roots. Its simple components B are unramified extensions of J_P, whose total relative degrees sum to t. Let w denote the t-th root in B. A p-adic unit is a Teichmüller root of unity times a principal unit; raising to t permutes neither necessarily all Teichmüller roots nor components, but it is an automorphism on principal units. If u=ω_u u_1, then w=ω_w w_1 with ω_w^t=ω_u and w_1^t=u_1, so v_B(log w_1)=v_P(log u_1)=λ_p. Indeed normalization is unchanged under this unramified extension, log is isometric because e≤2 and p≥5, and p^f−1 is a unit. The p-part power operation on the Teichmüller roots is an automorphism. The maximal successive p-root depth for the principal unit in B is b_p, because the log is an isomorphism onto the maximal ideal and division by p subtracts e from the valuation.

Choose w_0^p^c=w where w_0 lies in B, c=c_p. If P_p>1 and p actually divides A, the residual normalized depth is 1 as in the prior theorem. If p does not divide A, e=1 and the residual depth is also 1. Thus this holds in all cases here (the only possible ramified p≥5 divides T and hence A). Decompose X^(p^a)−w into cyclotomic blocks indexed by j=0,…,c, with base B⊗Q_p Q_p(ζ_{p^j}); the residual degree P_p binomial is X^P_p−w_0 ζ. For j=0 shift by a Teichmüller unit τ in B with τ^P_p=ω_{w_0}; the shifted constant has valuation exactly 1. For j≥1 choose the same τ in each cyclotomic component. The term w_0−ω_{w_0} has valuation e_j/e≥2, whereas ζ−1 has valuation 1, where e_j=φ(p^j). Hence the shifted constant again has valuation 1. All non-leading coefficients of the shifted polynomial are divisible by p. Therefore (when P_p>1) the binomial is Eisenstein with exact derivative different P_p(a−c)v_{B_j}(p), exactly as in the prime-power proof. For P_p=1 no extension remains.

All base degrees and discriminant contributions in each cyclotomic block are t times the prime-power calculation. More formally, adjoining the t-th root algebra B before the cyclotomic extension gives unramified extensions of the components of J_P⊗Q_p Q_p(ζ_{p^j}), with total relative degree t in every component. Unramified base changes multiply discriminant exponents counted with residue degrees by their total degree. Consequently
E_p=t[2a p^a−4(p^a−P_p)/(p−1)+P_p d],
giving the formula since tP_p=k/p^c. This uses the local field factorization of X^k−u via the intermediate root w=v^(p^a), whose t-th power is u. It does not assume X^t−u irreducible locally.

## Other places and index

At 2 the prior proof carries through for any odd k: take g-th roots of the 2-adic units by Hensel, factor the g-th root algebra into unramified cyclotomic blocks of total degree g, and remaining slope denominator k/g gives a totally ramified tame binomial of degree k/g. Two split orientations give 2(k−g). At odd p∤k, the original binomial is unramified étale over J, giving k v_p(3T). Polynomial discriminant and signature calculations are unchanged for odd composite k, producing the displayed indices. This is an exact field and order discriminant computation, not an exclusion of actual p² owners.

A convenient exact computation of λ_p without algebraic arithmetic: when p∤3T, f=1 if (3T/p)=+1 and 2 otherwise. Put N=p^f−1 (even), and define integral trace polynomials C_0=2,C_1=X,C_{j+1}=X C_j−C_{j−1}. Then C_N(u+u⁻¹)−2=(u^N−1)²/u^N, so v_p(C_N(2+3/2^m)−2)=2λ_p (unramified normalization). Compute the rational trace by doubling recurrences modulo p^s, increasing s until its exact valuation is found. At actual owners use h directly.

## The prime 3, and removal of the restriction 3∤k

The theorem extends to every odd k. If 3|k with a=v₃(k), the exact exponent is E₃=k(2a+1) (the previous non-divisor case a=0 gives k). No local logarithm at the boundary p=3 is needed. Indeed 3 is ramified in J and both α and barα have normalized valuation 1; u−1=−(α+barα)/barα=−3/barα has exact normalized valuation 1. Put k=3^a t, 3∤t, and adjoin a t-th root w in the unramified étale algebra as above. For its Teichmüller factor ω, w_1=w/ω satisfies w_1^t=u, since u is principal and ω^t=1; thus v_B(w_1−1)=1 by t prime to 3. Take τ a Teichmüller root with τ^(3^a)=ω. The shift of X^(3^a)−w by τ is Eisenstein because its constant has valuation 1, and all intermediate coefficients are divisible by 3. Over every B, it is totally ramified of degree 3^a with derivative relative discriminant exponent 3^a a·2. Summing residue degrees, transitivity adds k v₃(disc J)=k. This establishes E₃=k(2a+1). The rest of the proof applies unchanged to any odd k, with formulas for p≥5|k and this separate exponent at 3.


## Exact checks

PARI/GP 2.17 `nfdisc` agreed with the full field discriminant formula for (n,k)=(5,15),(5,21),(4,15),(17,35),(57,15),(10,9),(57,25), including owner and non-owner primes and degree 70. See [the exact checker](../checks/dyadic-plus3-composite-real-sunit-radical-discriminant.gp).
