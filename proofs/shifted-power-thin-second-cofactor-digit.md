# Actual shifted-power owner exclusion for a thin second cofactor digit

AI-assisted mathematical note, 31 December 2026. Extends the [linear cofactor/root-completion window](shifted-power-exponential-root-window-ridout.md) to arbitrary removed depth and cofactor degree. All variables below are actual divisors or actual cofactors.

## Theorem
Fix integers A≥2, c≠0, e≥2, j≥1, and set k=e+j. Fix positive rational r, positive integer D, constants C>0 and 0<ε<1/k. For all sufficiently large n, if B is a positive integer with B^e | A^n+c, and J=(A^n+c)/B^e, then there is no rational s with denominator dividing D such that both
```
|s| ≤ C B^(1/k−ε),
|J−r B^j−s B^(j−1)| ≤ C B^(j−1−ε).
```
A finite fixed menu of r,D is uniform. In particular fixed rational s is excluded, even with a growing cofactor error of order B^(j−1−ε) for j≥2. The result also excludes, for actual B, windows |B+(s/(kr))−(A^n/r)^(1/k)|≤C B^(−ε) with the same digit-size and denominator conditions. These are specific thin cofactor profiles, not a generic exclusion of square owners.

## Proof
Assume a sequence of counterexamples n→∞. The displayed bounds give J=rB^j+o(B^j) once B grows. B must grow, since bounded B would bound s,J and hence A^n+c. Thus B is comparable to P_n=(A^n/r)^(1/k).

Put w=B+s/(kr). Its denominator divides a fixed integer depending on r,D,k and w~B. By binomial expansion,
r w^k = r B^k+s B^(k−1)+O_{k,r}(B^(k−2)s²)
      = A^n+c+O(B^(k−1−ε)+B^(k−2)s²).
The mean-value theorem, with w and P_n comparable to B, gives
|w−P_n| ≪ B^(−(k−1))+B^(−ε)+B^(−1)s² ≪ B^(−ε).
The final inequality holds since k≥3 and −1+2/k−2ε≤−ε.

Write n=km+t with 0≤t<k, P_n=α_t A^m for α_t=(A^t/r)^(1/k). As in the linear cofactor window proof, the reduced denominator Q of w/A^m divides a fixed multiple of A^m; its part coprime to the prime support of A is bounded. Ridout's theorem (D. Ridout, Rational approximations to algebraic numbers, Mathematika 4 (1957), 125–131, DOI 10.1112/S0025579300001182) therefore gives |w−P_n|≫B^(−ξ) for irrational α_t and any fixed ξ>0. Take 0<ξ<ε. For rational α_t, unequal w and P_n have a separation bounded below by a fixed positive constant because their denominators divide fixed integers. Hence in all remaining counterexamples w=P_n exactly. This uses only finitely many t and has an ineffective threshold.

Choose a fixed positive integer L such that for all s∈D^(-1) Z the polynomial
G_s(Z)=L[r(Z+s/(kr))^k+c]
has integer coefficients. Equality implies G_s(B)=L(A^n+c), so B^e divides G_s(B). Reducing modulo B shows B divides the integer G_s(0). But 
|G_s(0)|≪1+|s|^k≪1+B^(1−kε)=o(B),
so G_s(0)=0. Since c≠0 this forces s nonzero, and the equation r(s/(kr))^k=−c leaves at most k fixed values of s. Now e≥2, so reduction modulo B² gives B|G_s'(0). For those finitely many s the integer G_s'(0)=Lrk(s/(kr))^(k−1) is fixed and nonzero. This is impossible as B→∞.

For the owner-center formulation the root-approximation contradiction and exact-equality congruence are identical; the cofactor bounds were used only to obtain |w−P_n|≪B^(−ε). Conversely the cofactor theorem's digit estimates imply this bound. No primality of B or assumption on the remaining cofactor is used. The window excludes only actual owners satisfying the quantitative thin-digit constraints; it does not solve Erdős #1102.
