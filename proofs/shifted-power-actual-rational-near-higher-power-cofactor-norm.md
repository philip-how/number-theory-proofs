# Rational approximants to actual higher-power cofactors: pure-norm obstruction

1 Jan 2027. AI-assisted partial proof. Companion to the new integer-center proof shifted-power-actual-near-higher-power-cofactor-pure-norm.md, using its full pure-field irreducibility and orbit polynomial exclusion. This extends it to arbitrary early primitive rational approximations to the actual cofactor rth root and gives a large explicit denominator/residual corridor. The old rational Pell approximation theorem treated r=2 only. No generic square-owner exclusion.

## 1. Pointwise rational theorem, r≥3

Retain the integer-center notation: fixed A≥2, c≠0 coprime to A, r≥3; actual A^n+c=z^r M>0, z>1; j∈[0,r−1] with r|n+j, X=A^((n+j)/r), D=A^j M, N=−A^j c. Thus X^r−D z^r=N, gcd(X,z)=1. For large n, D^(1/r)=θ has degree r by the rational constant-coefficient irreducibility argument in the integer note.

Let u,v positive coprime integers with 2≤u≤X, and let

    B=D v^r−u^r≠0, b=|B|≤u^r/2,
    k=floor(log X/log u)≥1,
    Q=∏_{l|b} l^floor(k a_l−(k−1)(r−1) min(h_l,a_l/r)),
    a_l=v_l(b), h_l=v_l(u).

There is effective C=C_{A,c,r}>1 so that if

    u>C^k v² Q,                                          (1)

then the only possible approximant is the exact actual ratio (u,v)=(X,z), B=−N. As before b≤Q≤b^k/gcd(b,u^r)^((k−1)(r−1)/r), so one may use b^k at the cost of a weaker inequality. The early condition u≤X is explicit; we do not claim the same criterion for late larger numerators.

## 2. Reduction and denominators

Put α=X−zθ, λ=u−vθ, β=α λ^−k. Norms α=N and λ=−B. Since vθ/u∈[2^(-1/r),(3/2)^(1/r)], the same embedding estimates of the integer proof hold independently of v: at nonreal/nontrivial embeddings |λ_i|≥c_r u and |α_i|≪_{r,N} X, and at the positive real one |α_0|≤|N|/X^(r−1), |λ_0|≥b/(C_r u^(r−1)). Thus every embedding of β has abs≤H^k u for a fixed H>1.

The numerator of λ^−1 in θ-power basis is (up to sign) ∑_{i=0}^{r−1} u^(r−1−i) v^i θ^i, denominator B. At any l|b we have l∤v, since gcd(u,v)=1 and b=|D v^r−u^r|. Thus v_l(D)≥min(r h_l,a_l). The local product reduction used in the integer proof applies verbatim: write total θ exponent J, reduce θ^J=D^floor(J/r) θ^(J mod r), and bound numerator valuation below by (k−1)(r−1) min(h_l,a_l/r). Consequently all coefficients of β have denominators dividing Q above.

Fourier inversion gives |β_i| θ^i≤H^k u. For i≥2, θ≥1 and θ≍u/v imply |β_i|≤H_1^k v²/u. Under (1) all coefficients i≥2 vanish since Qβ_i integral. Also |β_1|≤H_1^k v. Write β=x−yθ, with Qx,Qy integers.

The norm identity now reads

    (vQx)^r−(uQy)^r = B(Qy)^r + v^r Q^r N/(-B)^k.

If Y=Qy is nonzero and the two rth powers are unequal, the integer gap divided by |Y|^(r−1) gives

    u^(r−1) ≤ b |Y| + v^r Q^r |N|/(b^k |Y|^(r−1))
             ≤ b H_1^k v Q + v^r |N| Q^(r−1).

Since b≤Q and Q≤b^k, r−1≥2, the right side is at most (H_1^k v+|N| v^r) Q^(r−1). This contradicts (1) for sufficiently large fixed C, because v^{2(r−1)}≥v^r. Thus either β rational, or (v x)^r=(u y)^r. Exactly as in the integer proof, α is rational multiple of one of

    λ^k, λ^(k+1), λ^k(u+vθ) (last only if r even).

The same selected higher basis coefficient as in integer norm §5 is now multiplied by v^t: expand formally in vθ/u and reduce (vθ/u)^r=D v^r/u^r. Its coefficient polynomial has nonzero integer constant and shifted Taylor coefficient sum≤4^(k+1). Since D v^r/u^r−1=B/u^r is nonzero and abs<1/(2·4^(k+1)) under (1) (Q≥b, C sufficiently large), every listed orbit of degree≥2 is non-linear in θ. Thus only λ itself can appear. Comparing α=sλ gives X=s u,z=s v; primitive coprimalities on both sides force s=1. This proves §1 for every fixed r≥3, even and odd.

## 3. Explicit actual cofactor-size window

Let 0<λ_0≤1 and 0≤ν<1/r. Suppose D≥A^(λ_0 n) along actual rows, and primitive u/v satisfies v≤D^ν, 0<b≤D^ε, u≤X, with fixed

    0<ε<λ_0 (1/r−rν²).                                  (2)

Then for all sufficiently large n the only possible approximation is the exact actual ratio (X,z), B=−N. In particular if v<z, no such approximants occur. Proof: write x=log_D v ∈[0,ν]. Since ε<1, u² need not be invoked: u^r=D v^r−B gives uniformly log_D u=1/r+x+o(1). Also log X≤(n/r)log A+O(1), so k≤1/[λ_0(1+r x)]+o(1), a fixed upper bound. The log_D margin of the generic condition u>C^k v² b^k is at least

    1/r−x−ε/[λ_0(1+r x)]+o(1).

Its positivity uniformly in x follows from ε<λ_0(1/r−x)(1+r x)=λ_0(1/r−r x²), minimized at x=ν. This proves (2). If v<z, the early condition u≤X is automatic under these bounds for large D, since X^r−u^r = D(z^r−v^r)+N+B is positive: z,v positive integers with z>v give D(z^r−v^r)≥D, and |N|+b=o(D).

If actual logD/(n log A)→λ_1<1/(1+rν), then z^r= A^j(A^n+c)/D implies log_D z→(1−λ_1)/(r λ_1)>ν; the exact ratio is outside the denominator cap and the entire approximation profile is excluded. The floor in k or the adaptive gcd denominator Q can strengthen (2) further with the exact pointwise inequality.

For a regular continued-fraction convergent u/v to θ=D^(1/r) with next partial quotient a_next, the standard inequality |θ−u/v|<1/(a_next v²), and difference of rth powers, give

    b = v^r |D−(u/v)^r|
      ≤ C_r D^((r−1)/r) v^(r−2) / a_next

for large D. Thus a_next≥2C_r D^((r−1)/r−ε) v^(r−2) gives b≤D^ε, and is excluded under (2) and v≤D^ν<z. This controls large partial quotients before the actual owner ratio in the higher pure-radical setting. It does not assert that arbitrary cofactors must have such a convergent.

## Scope

These are constraints on genuine rth-power removed divisors of fixed shifted powers, at any fixed depth r≥3, and actual nearby rational profiles of the cofactor. They do not treat arbitrary depth-two square owners, nor imply fixed-shift squarefree infinitude. The separate improved rational Pell criterion supplies the corresponding depth-two result.
