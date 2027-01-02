# Actual square owner on an inverse rational square graph in the exponential variable

2 January 2027. Counting step for a determinant relation linear in true cofactor C, giving p²=f(b^n). It is simpler and more uniform in growing degree than the cofactor-forward graph census. No coefficient-height or denominator-support assumption.

## Statement

Fix b≥2,c≠0, δ>0, 0≤ρ<1. Consider actual native square-owner rows n∈(R,2R], p²|b^n+c, log p≥δ R^(1−ρ), and an exact inverse rational square graph

    p²=f(b^n),

with numerator/denominator degrees at most d, arbitrary moving rational coefficients. For d fixed, the number of rows is O(R^((3+ρ)/4)). More uniformly, for 1≤d≤R^((1−ρ)/4), it is

    O_(b,c,δ,ρ)(d R^((3+ρ)/4)).                        (1)

In particular d=R^o(1) costs only R^o(1). The same holds for ordinary exterior owners with a unique row per p in the dyad, or general owners when ρ≤1/3 (short-block uniqueness). This directly counts the rational cofactor graph C=g(b^n), using f(T)=(T+c)/g(T), of degree at most one higher; C>0 means g nonzero on actual rows.

## 1. Root-modulus bands and positive square root

Cancel common factors and write the nonzero f(T)=K_0∏_α(T−α)^(m_α), with signed multiplicities totaling absolute ≤2d. Constant f yields at most one p and hence one native rank, separately. Let S=b^n>0. Choose W=R^((3+ρ)/4). Exclude critical bands |log S−log|α||≤W for each nonzero root/pole α. Each band independently contains O_b(W) possible n, so total critical count O_b(dW), with no need for nearest-center decomposition. There are O(d) stable intervals, in which roots are classified small (|α|/S≤e^−W, including zero) or large (S/|α|≤e^−W). Factor

    p²=K S^e ∏_small(1−α/S)^(m_α) ∏_large(1−S/α)^(m_α),

where |e|≤d and K constant on this interval. Conjugate-pair products are positive near1, and real factors themselves positive near1, so K>0 at any nonempty actual interval. Thus the positive prime is

    p=K^(1/2) S^(e/2) · U(s),

with s variables α/S or S/α for the two groups and U(s)=∏(1−s_α)^(m_α/2), analytic branches of value 1 at the origin. Here each |s_α|≤e^−W. On a polydisc of radius c_*/(d+1), the product U is bounded above/below by absolute constants, using ∑|m_α|≤2d and the convergent log expansion. The same holds for its inverse. By Cauchy estimates the terms of total degree l in its Taylor series have coefficients bounded by O(1)(C(d+1))^l and at most (2d+1)^l monomials. Thus degree-M truncation has absolute error exp(−(M+1)(W−O(log(d+2)))) at actual s. Its external prefactor K^(1/2) S^(e/2) is O(p) at actual rows, and p≤sqrt(b^(2R)+|c|)≤exp(O_b,c(R)). Choose M=ceil(K_* R/W), with a sufficiently large fixed constant K_*, to make the absolute p error ≤exp(−K'R) for any required fixed K'. This holds uniformly for the indicated growing d, since W≫log d. Each truncated term is a constant times S^(e/2+j) with integer |j|≤M.

## 2. Parity and exact inverse-prime interpolation

Restrict to each residue of n modulo 2. In an exponent block start at its first n0 of that parity, set n=n0+2m, T=b^m. The approximation is a fixed Laurent polynomial in T with exponents between −D and D for D=d+2M+1. Under d≤R^((1−ρ)/4) this is O(R/W). Divide the exponent range into short blocks of width H≈κ R/D² with small fixed κ. Then H grows, and T positive integer ≤b^H.

Multiply p by T^D; the approximate quantity is a degree-≤2D polynomial in T. Interpolate from any 2D+1 actual distinct T, if available. The integer data T^D p have log height O(R+DH); their rational interpolating polynomial has Vandermonde denominator bounded by exp(O_b(D²H)) and log coefficients O_b,c(R+D²H+D log D)=O(R). At every other actual T, the error is ≤exp(−K'R+O_b(DH)) (use Lagrange basis values ≤exp(O_b(DH)) and integer denominator factors ≥1). For sufficiently large K' and small κ this is strictly below the reciprocal of the fixed Vandermonde denominator. Consequently every actual prime in the block lies exactly on

    p=P_0(T)/(D_0 T^D),

where P_0∈Z[T] of degree ≤2D, D_0>0 integer, log coefficient/denominator sizes O(R). Fewer interpolation points already gives O(D) rows.

Now p² divides C_0(T)=b^n0 T²+c. This has fixed degree 2 and is separable. Factor its primitive part into polynomial gcd with P_0 and the coprime remaining factor. As in the independently audited inverse marker of actual-squareowner-exponential-rational-graph-unconditional-census-0900.md, every actual large p divides one of finitely many fixed nonzero integers: D_0 (if its p² depth is on the common gcd factor), the resultant of the two factors (if divided both), or the resultant of P_0 and the remaining factor (if divided that). All markers together have log size O_b,c(DR) by the Sylvester determinant bound and elementary factor heights, so only O(D R^ρ) such primes are possible in the block. Native/ordinary uniqueness gives the same row count; if using general owners with ρ≤1/3, H=O(R^((1+ρ)/2)) is below tame order floor δR^(1−ρ)/log b after sufficiently small κ at the endpoint.

There are O(1) parity classes, O(d) stable intervals and O(D²) short blocks. Hence total row count O(dW+dD³R^ρ)=O(d R^((3+ρ)/4)), proving (1). No field height, support, or root spacing hypothesis on f is required. The only algebraic identity used for the final marker is the actual square contact, not a lower-spectrum assumption.

For very large d beyond the displayed range one can retain the exact formula O(dW+d(d+R/W)^3 R^ρ) when interpolation block width grows; the trivial row count may then dominate. The useful diagonal determinant application needs fixed or subpower d, hence the clean bound (1). No statement that an arbitrary high native owner has a rational inverse graph is asserted.


## 3. Localized exponent intervals

Suppose the candidate exponents are restricted to an arbitrary subinterval of the dyad of length at most H_*=R^β, 0<β≤1. For fixed graph degree, the same proof with a selectable W gives

    #rows ≪ W + R^(1+ρ)/W + H_* R^(2+ρ)/W³,

assuming W→∞, W=o(R), and subblock width ≍W²/R grows (native/ordinary-exterior uniqueness as before). Indeed analytic truncation degree D=O(R/W) is still chosen for absolute precision exp(−K'R), since p itself may be exponential in R, but now there are only O(1+H_* D²/R) interpolation blocks inside the actual exponent interval. Each block uses O(D R^ρ) primes from the same final marker, with no change in graph coefficient assumptions. Critical bands contribute O(W) within the interval or at most H_* trivially.

Take W=R^((β+2+ρ)/4). When β>(2+ρ)/3, this gives

    #rows = O(R^((β+2+ρ)/4)),                        (2)

a power gain over the interval length. The second term is dominated because β≥ρ under this condition. For β≤(2+ρ)/3 the trivial O(H_*+1) bound is at least as good; combine with any independent forward graph cofactor logarithmic-height bound. This supplies a better count per short block in the new diagonal three-coordinate determinant: for exponential primes, log C≈R^β with β>2/3 and retained neighbor mass just a fixed factor above log C, its O(R^(γ+1−β+o)) graphs each occur on a block of length O(R^β), so (2) gives total row bound R^(γ+3/2−3β/4+o). This is density zero for γ<3β/4−1/2. No new hypotheses beyond the actual determinant production and square-owner graph needed.
