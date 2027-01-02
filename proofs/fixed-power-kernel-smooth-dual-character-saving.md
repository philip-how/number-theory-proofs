# Smooth restricted character dual: a strict power improvement over Pólya–Vinogradov

This supplements the restricted palette dual second-moment argument for every fixed depth m. Very smooth conductors permit a power saving in the off-diagonal term after smoothing the integer interval. The resulting unconditional general-power kernel exponent is strictly larger than 2−15/(32 sqrt(e)), though this argument does not specify a numerical value for the increment. The specialized quadratic/cubic bounds may remain stronger.

## 1. Uniform smoothed correlation estimate

Let B be a large real parameter, and let s be in a fixed compact subinterval [s_−,s_+] of (1/2,1). Put D=B^s. Let P be any set of odd primes in (Q,2Q] with Q=(log B)^{O(1)} tending to infinity. Choose a primitive nonprincipal character chi_q modulo each palette prime, of any fixed order m. Let d,e≤D be distinct squarefree products of these primes, chi_d,chi_e their product characters. Fix a nonnegative Schwartz function Phi on R with Phi(x)≥1 for 0≤x≤1; for example Phi(x)=exp(1−x²). There is c>0 depending only on the compact s interval (and the chosen smoothness exponent bound on Q), such that uniformly in d,e,

    |sum_(a∈Z) Phi(a/B) chi_d(a) conjugate(chi_e(a))| ≪ D B^(−c).

For proof put g=(d,e), w=de/g²>1. As in the previous Pólya–Vinogradov argument, the product character is a primitive nonprincipal character ψ modulo squarefree w, times 1_(a,g)=1. Since (g,w)=1, inclusion-exclusion reduces to at most τ(g)=B^{o(1)} sums over a=h j, h|g, each having absolute value equal to that of

    A(U,w)=sum_(j∈Z) ψ(j) Phi(j/U),     U=B/h.

Classical Poisson summation by residue classes modulo w and the primitive Gauss sum formula give

    A(U,w) = (U τ(ψ)/w) sum_(r∈Z) conjugate(ψ(r)) Phi_hat(rU/w),

up to an immaterial sign convention in the Gauss sum; |τ(ψ)|=sqrt(w), and the r=0 term is zero, since w>1 and the character is nonprincipal. Write V=w/U. Schwartz decay always gives a bound O(sqrt(w)): indeed sum_(r≠0) (1+|r|/V)^(-2)≪V for all V>0 (when V<1 it is O(V²)). This is the smoothed classical bound and does not need a short-sum theorem.

Choose a small fixed epsilon>0 with epsilon<2s_−−1. If w≤D² B^(−epsilon), the last bound gives ≪D B^(−epsilon/2) per h, and absorbs τ(g)=B^o(1). If w>D² B^(−epsilon), then

    w≤D²≤B^(2s_+),    g≤B^(epsilon/2)
    V=w h/B ≥ B^(2s_−−1−epsilon) = B^u0,

with u0>0 fixed. Because h≤B^s and s_+<1, U≥B^(1−s_+)>1, but the forthcoming estimate needs only the lower bound on V. All primes dividing w are ≤2Q=polylog B, while w≥B^(2s_−−epsilon). In particular w is w^xi-smooth for every fixed xi>0 once B is large.

Use Graham–Ringrose, "Lower bounds for least quadratic nonresidues," Analytic Number Theory (Allerton Park 1989), Progr Math 85 (1990), 269–309, Theorem 5. In the standard consequence stated explicitly by Cochrane–Granville–Zheng at https://arxiv.org/html/2601.10927v1 (Introduction, immediately before section 1.1), for every fixed Delta>0 there are xi,eta>0 such that every primitive character modulo squarefree w which is w^xi-smooth obeys

    |sum_(M<r<=M+R) ψ(r)| ≪ R^(1−eta)     for R>=w^Delta,

uniformly. The theorem is not restricted to quadratic characters; the title concerns one application. The cited primary 2026 preprint gives its own stronger version in Theorem 1 by taking f(x)=x and g(x)=0 (primitive ψ ensures conductor w), also sufficient here. We use the classical consequence alone. Choose Delta so small that w^Delta<=B^(u0/2), possible uniformly as w<=B^(2s_+). For any h|g, partial summation with the Schwartz Fourier weight, applying the trivial bound below w^Delta and the short-sum bound thereafter, gives

    |sum_(r≠0) conjugate(ψ(r)) Phi_hat(r/V)|
       ≪ w^Delta + V^(1−eta).

For details on positive r: the initial range costs at most O(w^Delta); on the rest integrate the cumulative bound R^(1−eta) times |Phi_hat'(R/V)|/V, which is O(V^(1−eta)) by the substitution R/V. The boundary term at w^Delta is absorbed by the first term. Negative r has the same estimate. If desired reduce eta to be between 0 and 1. This is uniform even for further R beyond w, by the stated theorem or reduction to complete periods. Since V≥B^u0 and w^Delta≤B^(u0/2), the right side is ≪ V B^(−c0) with c0=min(u0/2,u0 eta)>0. Thus |A(U,w)|≪sqrt(w) B^(−c0)≤D B^(−c0). Summing over h|g, absorb τ(g)=B^o(1), using c=min(epsilon/4,c0/2)>0. This proves (1).

## 2. Actual cofactor candidate upper bound

Use G=binom(t,k) distinct products d of k=floor(log D/log(2Q)) palette primes as in the previous restricted dual. If S is the positive integers a<=B matching prescribed character signs v_q, F(a)=sum_d conjugate(v_d) chi_d(a) equals G for a∈S. By the positivity of Phi and Phi≥1 on [0,1],

    G² |S| ≤ sum_(a∈Z) Phi(a/B)|F(a)|²
           ≪ G B + G² D B^(−c).

Here diagonal contributes O(B) per d simply by |chi_d|≤1 and smooth sum O(B); off-diagonal is the preceding estimate, uniform across sign choices. Therefore

    |S| ≪ B/G + D B^(−c).                        (2)

Take Q=(log X)^alpha, B=(2X)^gamma for fixed positive alpha,gamma, and a good frozen residue class with t≫Q/(log Q)^C. Then G≥B^(s(1−1/alpha)−o(1)) when alpha>1. The two exponents in B are

    1−s(1−1/alpha),      s−c.

For the unsmoothed dual, s0=1/(2−1/alpha)∈(1/2,1) balances them with c=0. Choose a compact interval around s0 inside (1/2,1) and obtain uniform c as above; decrease it if necessary so that s=s0+c/2 stays in the chosen interval. Then the second exponent is s0−c/2, and the first is s0−(1−1/alpha)c/2. Both are strictly below s0. Consequently candidate bound is O(B^(s0−c1+o(1))) for some c1>0.

For the full abelian or integer-base palette, alpha may approach 1/beta0 with beta0=15/(32 sqrt(e)). Choose a compact alpha interval just below this upper endpoint; s0 then lies in a compact part of (1/2,1), so all gains c,c1 can be fixed positive uniformly as alpha approaches the endpoint. Letting alpha be sufficiently close to the endpoint gives a *strict* unconditional improvement in the ultimate gamma:

    gamma < 2−beta0 + epsilon0

for some fixed epsilon0>0. The proof neither claims an optimized numerical epsilon0 nor promises that it exceeds the specialized Heath–Brown quadratic or Baier–Young cubic threshold. For a nonabelian splitting field the identical argument improves 2−theta by a positive amount depending on its Chebotarev palette theta<1, without affecting the separate specialized character sieve results.

## 3. Actual rows

All previous cofactor-to-row transfers apply verbatim: uniform fixed-cofactor multiplicity from S-unit factorization for nondegenerate binary recurrences, or determinant multiplicity on nonstructural residues for power sums with one dominating place (archimedean or p-adic). The common smooth predecessor period M=X^o(1); sufficiently many retained nonzero palette primes in good classes; shared-palette zero spacing handles arbitrary roots and is o(X/log X); prime root of exponentially growing row forces every zero palette prime to divide the small complement, so all sufficiently large such rows good. All proofs of these inputs are separate, and no new assertion about the uncontrolled high-square-owner sector is made.

Thus a smooth majorant and classical very-smooth short character sums improve the general fixed-depth cofactor exponent genuinely, rather than only logarithmic constants. This is a lower bound on actual power-free kernels on density-one rows of the specified recurrences, not fixed-shift squarefree infinitude.
