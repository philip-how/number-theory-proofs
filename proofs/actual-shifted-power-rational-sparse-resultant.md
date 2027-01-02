# Quantitative rational sparse divisor obstruction by all-roots-or-coprime block resultants

2 January 2027. AI-assisted unconditional partial result, extending the moving-coefficient small-multiple algebraic block resultant to genuine bounded rational expressions. It provides a quantitative subexponential factor-height obstruction, unlike fixed-dimensional moving gcd arguments at exponential heights. No unrestricted actual owner rarity or fixed-shift squarefree-infinitude claim.

**Theorem.** Fix integer b≥2, c≠0 with gcd(b,c)=1, |c|>1 and valuation gcd of c/b^n equal to 1 (in particular c=±3 for b=2, for all n). Fix C>0. Take sufficiently large n with N=b^n+c>0. For an actual proper positive divisor 1<U<N put V=N/U, L=log_b U, R=log_b V, W=min(L,R). Suppose U has a rational sparse representation
    U = (Σ_i a_i b^{e_i})/(Σ_j d_j b^{f_j}),
where numerator and denominator are nonzero, all coefficients are integers with |a_i|,|d_j|≤H, H≥2, all exponents integral with |e_i|,|f_j|≤Cn, and the total number of terms is at most t≥2. Put
    Z=ceil(8n/W).
Then for a fixed effective constant C_0≥b depending only on C,b,c,
    Z^(t−1) log_b(C_0 t H) ≥ 3W/4.                      (1)
In particular for fixed t,
    W^t ≪_{C,b,c,t} n^(t−1) log(2H).
Thus any actual square owner/cofactor with p^h|N and h log_b p=o(n), when represented by a bounded-term rational sparse expression with coefficient height H, must satisfy (h log_b p)^t≪ n^(t−1)log(2H) (take U=N/p^h, provided U>1). The same form applies to the owner U=p (then V>N^1/2, W=log_b p), including actual p² contacts. With H polynomial in n this excludes owner height log_b p≥n^(1−1/t+ε) for every fixed ε>0 when t fixed. Integer coefficient assumption loses no essential fixed-t exponent for rational coefficients of logarithmic heights ≤log H: clear all finitely many scalar denominators with a common multiplier ≤H^t, increasing log coefficient bound by at most (t+1)log H; the quotient is unchanged. Exponents remain arbitrary and need not be commensurate.

For b not a proper power and c=±1, (1) holds on prime exponent rows n=r, with the same constant C_0≥b. On composite rows it holds whenever the least prime factor of n exceeds Z^(t−1), as justified below.

## 1. Common encoding with a shared algebraic shift

Multiply numerator and denominator by the same power of b so that the minimum exponent among all terms is zero. This preserves the quotient and makes all exponents nonnegative and at most 2Cn; coefficients unchanged. We do not require the numerator or denominator themselves to have size comparable to U, and cancellation is permitted.

Omit one exponent that is zero, and apply simultaneous Dirichlet approximation to the remaining at most t−1 coordinates e/n, partitioning the unit cube into Z subdivisions per direction and comparing 0,…,Z^(t−1) points. There exist 1≤m≤Z^(t−1) and integers j_i with
    |m e_i/n−j_i|≤1/Z,
where here e_i runs through both numerator and denominator exponent coordinates, and the omitted coordinate has j_i=0. All j_i≥0, and j_i≤2Cm+1≤J m for J=ceil(2C+2), fixed. Put θ=b^(1/m), B=θ^n, Δ_i=m e_i−n j_i, and s_0=−min_i Δ_i≥0, shared across numerator and denominator. Thus 0≤s_0+Δ_i≤2n/Z.

In O_{K_1}[T], K_1=Q(θ), encode the numerator and denominator as
    f(T)=Σ_num a_i θ^(s_0+Δ_i) T^{j_i},
    g(T)=Σ_den d_i θ^(s_0+Δ_i) T^{j_i}.
Both degree ≤Jm, both nonzero because their evaluated values are nonzero, and with F(T)=T^m+c we have
    F(B)=N,     f(B)/g(B)=U.
The shared s_0 is important: both actual evaluations scale by exactly θ^s_0, so no quotient scalar remains. Also both admit the special forms
    f(T)=θ^s_0 P(θ^(−n)T),    g(T)=θ^s_0 Q(θ^(−n)T)
with P,Q∈Z[S] (here S is a polynomial variable, not a prime set): combine coefficients at index j into the integers Σ_{i:j_i=j} a_i b^{e_i} and similarly for denominator.

## 2. All-roots-or-coprime dichotomy, preserved by dividing F

Let E be a splitting field of F containing all mth roots of unity, δ=[E(θ):E]|m. As in the previous general-base proof, this is cyclic Kummer and θ^δ∈E; powers θ^i for 0≤i<δ form an E-basis. Set h=δ/gcd(n,δ)|m, D=m/h. Fix ANY root ζ of F and set γ=ζ^h/θ^{nh}∈E. Then γ^D=−c/b^n. The norm valuation argument forces [Q(γ):Q]=D using the hypothesis on valuation gcd; hence X^D+c/b^n is its minimal polynomial, irreducible over Q.

Consider any polynomial of the special form θ^s_0 P_1(θ^(−n)T) with P_1∈Q[S], of arbitrary degree. Write P_1(S)=Σ_j A_j S^j with rational coefficients. At ζ the evaluation, divided by θ^s_0, is
    Σ_{j_0=0}^{h−1} ζ^{j_0}θ^(−n j_0) (Σ_{j≡j_0 mod h} A_j γ^((j−j_0)/h)).
Since indices −n j_0 are distinct mod δ, their θ powers are E-linearly independent. If the evaluation equals zero, every inner rational polynomial vanishes at γ and is therefore divisible over Q by X^D+c/b^n. For every other root ζ' of F, γ'=(ζ')^h/θ^{nh} is another root of this same irreducible polynomial, so these inner polynomials vanish there too. The evaluation then vanishes at every root of F. As F is separable, F divides the special polynomial over K_1. Consequently ANY such polynomial either is coprime to F or is divisible by all of F, with no degree restriction (unlike the original single-sum proof).

If it is divisible by F, its quotient is still special: in the variable S=θ^(−n)T, F=b^n S^m+c, so polynomial division reduces to rational division by this polynomial. Since F is monic integral in T, the actual quotient also belongs to O_{K_1}[T] whenever the original polynomial did; this follows by ordinary monic long division. Thus repeatedly cancel common full factors F from f,g, preserving their special forms, integrality and evaluated ratio U (since N≠0). Each cancellation drops degree m, so at most J such cancellations occur. Call the remaining polynomials f_1,g_1. At least one is now coprime to F by the dichotomy.

For c=±1 and prime n=r with b not a proper power, if Z^(t−1)≥r, (1) is automatic since C_0≥b and W≤(n+1)/2. Otherwise m<r and gcd(m,r)=1. In the norm argument D|m and D|d r v_ell(b) for all ell|b, hence D|d because gcd of the base prime valuations is one. The same irreducibility of γ's polynomial follows. For rough composite n use the least-prime-factor premise to obtain gcd(m,n)=1. This proves exactly the indicated homogeneous extension.

## 3. Uniform coefficient norm through cancellation

For any embedding σ of K_1, each of the two initial polynomials has coefficient l1 norm ≤t H b^(2n/(mZ)), simply by the triangle inequality on the original sum. Crucially the bound does not include a factor m. Division by F=T^m+c at degree ≤Jm preserves this uniform form up to a fixed factor: the quotient of each monomial coefficient a T^j is
    a Σ_{k=1}^{floor(j/m)} (−c)^(k−1) T^(j−km),
and hence its coefficient l1 norm is at most |a| J max(1,|c|)^J. Summing over monomials bounds the quotient l1 norm by the same fixed factor times the original norm. At most J successive exact divisions occur. Therefore each remaining polynomial f_1,g_1 has under every embedding coefficient l1 norm ≤C_1 t H b^(2n/(mZ)), with C_1 depending only on C,c. Its degree remains ≤Jm, so at any root ζ of F, where |ζ|=|c|^(1/m), the factor |ζ|^j for j≤Jm is at most max(1,|c|)^J. Thus the evaluations of either polynomial under embeddings at roots of F have magnitude at most C_0 t H b^(2n/(mZ)), for fixed effective C_0≥b. This bound is independent of m, even when t grows.

## 4. Actual divisor or cofactor controls the resultant norm

If f_1 is coprime to F, use Res(F,f_1). Since f_1(B)=U g_1(B), both evaluations are multiples of U in O_{K_1}. The integral resultant Bézout identity gives the nonzero resultant in U O_{K_1}, so its absolute norm is ≥U^[K_1:Q].

Otherwise f_1 is divisible by F and g_1 is coprime to F. Write f_1=F f_2 with integral quotient. At the actual B, N f_2(B)=U g_1(B), hence g_1(B)=V f_2(B) exactly, with integral f_2(B). Use Res(F,g_1) to get instead norm ≥V^[K_1:Q]. No modular denominator inversion is needed; the common algebraic shift ensured exact ratio U.

In either case the monic resultant is the product of the m root evaluations bounded in §3. Average logs over all actual embeddings of K_1 (no assumption [K_1:Q]=m) to get
    W=min(L,R) ≤ 2n/Z+m log_b(C_0 t H)
                  ≤ W/4+Z^(t−1)log_b(C_0 t H).
This proves (1). The stated fixed-t simplification follows since W≤(n+1)/2 and Z≪n/W.

## Scope

The all-roots dichotomy is what makes arbitrary numerator and denominator exponents possible despite the loss of the previous degree<m property. The actual equation transfers whichever side of the canceled rational expression is coprime to the target into a large integral resultant. The bound uses min(L,R), so does not exclude subexponential complements below the stated complexity threshold. In contrast the single-sum or small-multiple sparse cofactor theorem achieves stronger dependence at very small complements. No claim that an arbitrary owner/cofactor has a bounded rational description is made.

## 5. Asymmetric approximation: each side pays only its own sparse count

Let t_A≥1 and t_B≥1 be the separate numerator and denominator term counts (both nonzero), t=t_A+t_B. The stronger exact inequality is
    Z_A^(t_A−1) Z_B^(t_B−1) log_b(C_0 t H) ≥ (3/4)min(L,R),
    Z_A=ceil(8n/L),   Z_B=ceil(8n/R).                  (2)
Here C_0 as before may be enlarged by a fixed amount. Normalize the minimum exponent of numerator and denominator independently to zero; both now have one zero exponent and all exponents are between 0 and 2Cn. If their original minima were e_A,e_B, the normalized numerator/denominator ratio is b^(e_B−e_A)U. Apply the simultaneous pigeonhole argument with Z_A subdivisions in each nonzero numerator coordinate and Z_B in each nonzero denominator coordinate, omitting one zero coordinate on BOTH sides. Thus m≤Z_A^(t_A−1)Z_B^(t_B−1), with numerator errors ≤1/Z_A and denominator errors ≤1/Z_B. Encode as before with separate shifts s_A,s_B (each nonnegative), giving special polynomials f=θ^s_A P(θ^(−n)T) and g=θ^s_B Q(θ^(−n)T). Their evaluated ratio is
    f(B)/g(B)=θ^q U,    q=s_A−s_B+m(e_B−e_A)∈Z.
The common full-F cancellation by the all-roots dichotomy preserves this equality and integrality. Each side retains its own coefficient l1 bound (numerator exp factor b^(2n/(m Z_A)), denominator b^(2n/(m Z_B))) through the same bounded-factor monic divisions of §3.

There is no issue from the possibly negative q. Since gcd(UV,b)=1, θ is a unit modulo each of U O_{K_1}, V O_{K_1}: θ^m=b is invertible in those quotient rings. Choose integer l≥0 with l+q≥0 to clear negative powers. If f_1 is coprime to F, θ^l f_1(B)=U θ^(q+l)g_1(B) shows f_1(B)∈U O_{K_1} since θ^l is invertible modulo U. If f_1=F f_2 and g_1 coprime F, the same equality divided by U reads V θ^l f_2(B)=θ^(q+l)g_1(B), so g_1(B)∈V O_{K_1} since θ^(q+l) is invertible modulo V. Thus the same resultant norm argument now gives respectively
    L≤2n/Z_A+m log_b(C_0 t H)≤L/4+m log_b(C_0 t H),
or
    R≤2n/Z_B+m log_b(C_0 t H)≤R/4+m log_b(C_0 t H).
Either implies (2). The homogeneous signed-one prime/rough extension holds with the new multiplier bound Z_A^(t_A−1)Z_B^(t_B−1), by exactly the same norm coprimality or automatic large-bound argument.

If the represented divisor is the near-full-size actual cofactor U=N/p^h with R=h log_b p=o(n), then L∼n, Z_A=O(1), Z_B≪n/R. For fixed separate term counts we deduce
    R^(t_B) ≪_{C,b,c,t_A,t_B} n^(t_B−1) log(2H).
Thus the small-scale exponent is governed only by the DENOMINATOR term count; a monomial denominator recovers R≪log(2H) (subject to the bounded exponent range). Similarly if U=p is the small actual owner with L=o(n) and R∼n, the exponent is governed only by the NUMERATOR term count, with L^(t_A)≪n^(t_A−1)log(2H). This is strictly stronger than the total-term power bound in (1) for asymmetric-height profiles. In the balanced case L,R both linear, it also removes two rather than one free Dirichlet coordinate, though no arbitrary-complexity claim is inferred.

## 6. Simpler norm proof of the dichotomy and exact signed-one scope of (2)

The h-group proof in §2 is correct, but under the valuation-gcd hypothesis there is a simpler direct argument (suggested in peer review). At a root ζ of F put ξ=θ^(−n)ζ; then ξ^m=−c/b^n. If d=[Q(ξ):Q], taking the rational norm and all rational prime valuations gives
    m | d v_ell(c/b^n)  for every ell.
Since their gcd is 1, m|d; the binomial gives d≤m, so d=m. Thus S^m+c/b^n is irreducible over Q. Any special θ^s P_1(θ^(−n)T) vanishing at one ζ has P_1 divisible by this entire rational binomial, hence vanishes at every root of F. This proves the all-roots-or-coprime dichotomy directly, even when F itself splits over K_1. No independent Kummer-degree calculation is needed for this simplified proof.

For c=±1, b not a proper power, n=r prime, put M_*=Z_A^(t_A−1) Z_B^(t_B−1) from (2). If M_*≥r then (2) is automatic because C_0≥b makes its left hand side ≥r and min(L,R)≤(r+1)/2. Otherwise m≤M_*<r and the same norm calculation gives m|d r v_ell(b) for every prime ell|b, hence m|d by gcd(m,r)=1 and gcd_{ell|b}v_ell(b)=1. Thus the exact asymmetric bound holds on all prime ranks. For composite n the sufficient roughness condition is least prime factor(n)>M_*, ensuring gcd(m,n)=1. The bound is not asserted for arbitrary composite homogeneous rows without an irreducible limb or a separate argument. These observations also justify the old symmetric approximation in the signed-one case.
