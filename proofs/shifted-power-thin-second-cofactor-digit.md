# Actual shifted-power owner exclusion for a thin second cofactor digit

AI-assisted mathematical note, 31 December 2026. Extends the [linear cofactor/root-completion window](shifted-power-exponential-root-window-ridout.md) to arbitrary removed depth and cofactor degree. All variables below are actual divisors or actual cofactors.

## Theorem
Fix integers A≥2, c≠0, e≥2, j≥1, and set k=e+j. Fix positive rational r, positive integer D, constants C>0 and 0<ε<1/(j+1). For all sufficiently large n, if B is a positive integer with B^e | A^n+c, and J=(A^n+c)/B^e, then there is no rational s with denominator dividing D such that both
```
|s| ≤ C B^(1/(j+1)−ε),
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
The final inequality holds since j≥1 and −1+2/(j+1)−2ε≤−ε.

Write n=km+t with 0≤t<k, P_n=α_t A^m for α_t=(A^t/r)^(1/k). As in the linear cofactor window proof, the reduced denominator Q of w/A^m divides a fixed multiple of A^m; its part coprime to the prime support of A is bounded. Ridout's theorem (D. Ridout, Rational approximations to algebraic numbers, Mathematika 4 (1957), 125–131, DOI 10.1112/S0025579300001182) therefore gives |w−P_n|≫B^(−ξ) for irrational α_t and any fixed ξ>0. Take 0<ξ<ε. For rational α_t, unequal w and P_n have a separation bounded below by a fixed positive constant because their denominators divide fixed integers. Hence in all remaining counterexamples w=P_n exactly. This uses only finitely many t and has an ineffective threshold.

Choose a fixed positive integer L such that for all s∈D^(-1) Z the polynomial
G_s(Z)=L[r(Z+s/(kr))^k+c]
has integer coefficients. Equality implies G_s(B)=L(A^n+c), so B^e divides G_s(B). Write G_s(Z)=Σ_{i=0}^k g_i(s) Z^i, where g_i(s)=Lr binom(k,i)(s/(kr))^(k−i) for i≥1 and g_0(s)=Lr(s/(kr))^k+Lc. Truncate at e terms:
T_s(B)=Σ_{i=0}^{e−1} g_i(s) B^i.
Then B^e divides T_s(B). If s=0, T_s(B)=Lc≠0, which is incompatible with growing B. Otherwise |s|≥1/D. The term at i=e−1 is nonzero, with magnitude comparable to B^(e−1)|s|^(k−e+1)=B^(e−1)|s|^(j+1). All lower binomial terms have total magnitude O(|s|/B) times its magnitude, and the fixed term Lc is negligible. Consequently T_s(B) is nonzero and
|T_s(B)| ≪ B^(e−1)|s|^(j+1) + 1
          ≪ B^(e−(j+1)ε)+1 = o(B^e).
This contradicts its exact B^e divisibility. Using all e removed powers yields the digit threshold 1/(j+1), stronger than merely reducing modulo B then B² and requiring |s|^k=o(B).

For the owner-center formulation the root-approximation contradiction and exact-equality congruence are identical; the cofactor bounds were used only to obtain |w−P_n|≪B^(−ε). Conversely the cofactor theorem's digit estimates imply this bound. No primality of B or assumption on the remaining cofactor is used. The window excludes only actual owners satisfying the quantitative thin-digit constraints; it does not solve Erdős #1102.

## Consequence for clusters of actual cofactor factors
For fixed j and fixed positive rationals r_1,...,r_j, suppose the actual cofactor factors as J=∏_{i=1}^j Q_i, Q_i positive integers, Q_i=r_i B+d_i. If max_i |d_i|≤C B^(1/2−η) and the weighted sum |Σ_i d_i/r_i|≤C B^(1/(j+1)−η') for fixed η,η'>0, this is impossible for large n. Indeed let r=∏ r_i and s=rΣ_i d_i/r_i, with denominator bounded independently of B. Expand the product: its remainder after r B^j+sB^(j−1) is O(B^(j−2+2(1/2−η)))=O(B^(j−1−2η)), using j fixed. For j=1 the remainder is zero. Take ε>0 smaller than η',2η,1/(j+1). This applies in particular to actual singleton prime-square owners B=p with fixed j distinct ordinary cofactor primes clustered near p and a small signed sum of their offsets. Neither all actual cofactor profiles nor all singleton owners have to satisfy these conditions.
