# Odd-rank actual square owner: exact defect-unit torus constraint

28 December 2026. AI-assisted research. Pointwise residue exclusion of proper-class-defect profiles, not generic native-owner exclusion. For n odd with v3(2^n+1) odd (in particular prime n=r≥5), write 2^n+1=D y², D squarefree >1, y positive, let K=Q√D, s=y√D. Then D≡1 mod8 and 3|D, so 2 splits and no norm-minus-one unit exists (norm modulo ramified3 is square). Fundamental positive unit ε has norm+1. Let β=(1+s)/2. Its norm is −2^(n−2), trace1 odd, so (β)=Q^N for one dyadic prime Q, N=n−2 odd. Let d=order[Q], m=N/d, and γ integral generator of Q^d, with Nγ=−2^d because d odd and norm +2^d would be −1 mod3. Thus
 β=±γ^m ε^j
for some integer j.

**Primitive unit exponent.** gcd(m,j)=1. Otherwise an odd prime ℓ dividing both gives β=δ^ℓ, absorbing sign into δ, with δ=±γ^(m/ℓ) ε^(j/ℓ) integral norm−2^(N/ℓ). If t=Tr δ, Lucas trace formula gives Tr δ^ℓ=t P(t²) with nonnegative integer coefficients and constant term ℓ·(2^(N/ℓ))^((ℓ−1)/2)>1 (ℓ odd, negative norm). For t=0 trace0, t negative trace negative, t positive trace≥2. Impossible Trβ=1.

**Actual erased prime constraint.** Let p>3 be an actual even-depth owner with p|y and p∤D (in particular singleton exact p²). In A_p=(O_K/p)^×, norm-one torus G_p (order p−χ_D(p)), β/β'=1 since s≡0 modulo p. Hence
 (γ/γ')^m ε^(2j)=1 in G_p.
Here γ,γ' units at p. Because m odd, gcd(m,2j)=1, the image of ε in G_p/G_p^m must be identity. Therefore ε is an m-th power in the norm-one torus. In particular an actual owner p cannot have a nontrivial class-order defect prime ℓ|m for which ℓ divides p−χ_D(p) and ε is not an ℓth power in G_p. If for every prime ℓ|N with ℓ possibly dividing m, ℓ|p−χ_D(p) and ε is non-ℓ-power, actual p forces d=N. This is an exclusion of the proper-defect/torus-nonpower profile, not arbitrary p. If ε primitive in G_p, even more simply gcd(m,p−χ_D(p))=1. For example if rad(N)|p−χ_D(p) and ε primitive, d=N.

At exact depth two p²|2^n+1, p∥y, the same algebra modulo p² gives
 β/β'=(1+s)/(1−s)≡1+2s modp²,
a nontrivial wild order-p element because s/p is a unit. Thus at least one of γ/γ' or ε has order divisible p modulo p². General p^a∥y, use modulus p^(a+1) with same exact order p. This conclusion needs only p|y,p∤D. For n prime native p, ord_p2=2n, m|n−2 coprime 2n, so scalar β residue 1/2 is itself an mth power; the torus ε constraint is not an independent bare scalar congruence but follows from actual global factorization and primitive j.

