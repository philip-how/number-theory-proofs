# Further unconditional fixed-radix slope: sharp low carries, off-diagonal Padé, and cross-Padé congruences

28 December 2026. Companion to the [effective 2e+1 Padé theorem and unconditional additive gap](shifted-power-higher-depth-pade-double-slope.md). This strengthens its limiting coefficient for fixed parameters. Uses the previously proved classical-Subspace additive admission, then elementary exact rational identities. No conditional analytic input.

## Theorem

Fix integer depth e≥2, a≥1,b≥2,s≥1,r≠0 and ε=±1. Along actual positive integer hits
 sD=k b^m+r,  D^e | b^n+εa>0,
as m→∞,
    liminf n/m ≥ 2e+2−1/(2e−1)    for e≥3,
    liminf n/m ≥ 5+2/3+1/27       for e=2.
The e=2 value 5+2/3+1/27≈5.7037 is weaker than sharper special integral-residue square slopes, but applies to every fixed rational residue r/s without coprimality. For e≥3 examples e3: 7.8, e4: 9+6/7, e5: 11+8/9. More uniformly all depths satisfy liminf≥2e+2−1/(e+1)+e/[2(e+1)^3] by the pure-base congruence argument below, while the Hankel bound is stronger for e≥3. Section 6 further improves this to 2e+2−1/[q(e−q+1)+1] for q=min(12, floor((e+1)/2)). A prime-circulant rank argument in §9 gives the asymptotically optimal Hankel correction (4+o(1))/e² as fixed depth e subsequently tends to infinity.

Use notation X=b^m, κ=k/r, Q=(b^n+εa)/D^e, Q0=ε r^e Q/(a s^e), inverse coefficients b_i=(−1)^i binom(e+i−1,i), R_j(T)=Σ_{i<j} b_i T^i, P_j=((1+T)^e R_j−1)/T^j and F_j=−P_j/(1+T)^e=Σ_{h≥0}b_{j+h}T^h. Choose largest eligible j≤J by previous finite partition, J>e+3, λ fixed small, j=1 or k^{j−1}≤λX. Recall exact
 Q0=R_j(κX)+B X^j, B in fixed rational lattice,
 |Q0|≫X^j, |B|≪|Q0|/X^j, N=b^n+εa≫k^e X^{e+j},
 k≫X^{1/j} if j<J.
The established unconditional additive gap n−(2e+1)m→∞ admits n≥(2e+1)m for all sufficiently large m. All denominator constants below depend only on the fixed parameters and finite j,l.

## 1. Elementary low carries yield 2e+2 in j=1

Here Q0=1+B X, B=−eκ+A X by the next inverse term. Put α=A/e. Then κ=αX−B/e, and exact normalized equation is
 (1−B X/e+α X²)^e(1+B X)=1+W X^{2e+1}, W=ε b^{n−(2e+1)m}/a.
The X coefficient vanishes; X² and X³ coefficients respectively are
 C2=eα−(e+1)/(2e) B²=eα−c2 B²,
 C3=B[α+(e²−1)/(3e²)B²]=B(α+c3 B²).
These follow by expanding the first factor: for X², eα+(e−1)B²/(2e), then extra BX contributes −B²; for X³, −(e−1)αB−(e−1)(e−2)B³/(6e²), then extra BX contributes eαB+(e−1)B³/(2e).

Divide by X² after subtracting 1. All higher-degree terms from degree4 and RHS (e≥2) are multiples of X² in a fixed-denominator lattice. Thus L=C2/X has fixed denominator and L+C3∈(X/C)Z. Substituting C2 gives
 L+q αB∈(X/C')Z, q=1+e c3/c2=(2e+1)/3.
Suppose n≤(2e+1+δ)m for fixed δ<1. Here k≥λX, Q0=O(X^{1+δ}), B=O(X^δ)=oX and B≠0. Also |α|≳1 from κ=αX−B/e, |B|≳1 by lattice. Product magnitudes comparable to |α|^e|B|X^{2e+1} give |α|^e|B|=O(X^δ). Hence αB=oX and L=oX; exact congruence forces L=−qαB. But |L|/|αB|≪1/(X|B|)+|B|/(X|α|)=o(1), contradiction. This yields 2e+2 in j=1.

## 2. Off-diagonal Padé handles j≥3

For u≥0, v=u+1≤e, there is normalized rational Padé V F_j−U=O(T^{u+v+1}), deg U≤u, deg V=v, V(0)=1 and gcd(U,V)=1. Write V=1+Σ_{s=1}^v v_sT^s, impose zero coefficients h=u+1,...,u+v. All h−s≥0. Strip row and column signs to get transpose Jacobi–Trudi rectangle (j+u)^v evaluated at 1^e, positive since v≤e. Cramer's rule for last coefficient shifts the rectangle width to j+u+1, also positive, giving exact degree v. Cancellation/renormalization with any common nonconstant factor would produce another denominator of smaller degree satisfying same equations, contradiction uniqueness.

For n≥(j+u+v+1)m, multiply exact equation (1+κX)^eB=εb^n/(aX^j)−κ^j P_j(κX) by V, subtract κ^j U(1+κX)^e. The approximation remainder is divisible by T^{u+v+1}. Localizing at primes dividing b where 1+κX is a unit and clearing fixed denominators yields nonzero carry
 V(κX)B−κ^j U(κX) ∈(X^{u+v+1}/C)Z.
Nonzero follows as in prior diagonal proof: otherwise cleared integer V_*(kX) divides fixed integer times k^j U_*(kX); gcd(U_*,V_*) bounded by polynomial Bézout and gcd(k,V_*) bounded by nonzero constant V_*(0), contradict growth. Hence k^{j+u}≫X^{v+1} or k^v|B|≫X^{u+1}. Size lower exponents for N are respectively
 e+j+e(v+1)/(j+u),  e+j+u+1+(e−v)/j.
For 3≤j≤e set u=e−j+1,v=e−j+2≤e−1; admission 2e−j+4≤2e+1, exponents 2e+1+(e+j−1)/(e+1)>2e+2 and 2e+3−2/j>2e+2. For j=e+1 take u=0,v=1; admission e+3≤2e+1, exponents 2e+1+2e/(e+1)>2e+2 and 2e+2+(e−1)/(e+1)>2e+2. For j≥e+2 elementary partition bound exceeds 2e+2 (j=J branch e+J stronger). Thus only j=2 remains.

## 3. Maximal diagonal Padé in j=2

Take l=e−1, [l/l] approximant U,V. Both top coefficients nonzero. To see U_l≠0, suppose zero; then the denominator vector including constant1 solves homogeneous system with rows h=l,...,2l, cols s=0,...,l. Strip signs and transpose: Jacobi–Trudi rectangle (j+l)^{l+1}, positive as l+1=e. Contradiction. Write D_0(T)=(1+T)^e. Degree and maximal approximation order give exact
 −V P_j−U D_0=C T^{2e−1}, C≠0.
The admitted nonzero fixed-denominator quotient
 M=[V(κX)B−κ²U(κX)]/X^{2e−1}
satisfies
 M(1+κX)^e=W V(κX)+C κ^{2e+1}.                            (B)
Reducing modulo k after clearing fixed denominators and V(0)=1 gives M−W∈(k/C1)Z. It is nonzero for large X: otherwise W[D_0(κX)−V(κX)]=C κ^{2e+1}. The polynomial D_0−V is not monomial T^e; if so V F_j=−P_j+T^eP_j/D_0 has nonzero coefficient P_j(0) at degree e, contradicting approximation order2e−1>e. Strip its zero constant as T^t S(T), 1≤t≤e−1, fixed nonconstant S with S(0)≠0. Then W X^t S(κX)=C κ^{2e+1−t}. Since W=ε b^h/a,h=n−(2e+1)m≥0, clearing denominators shows integer polynomial S_*(kX) divides fixed integer times k^{2e+1−t}, gcd with k bounded by fixed S_*(0)≠0, contradiction growth.

Thus nonzero lattice gives k≪|M|+|W|≪k^{e+1}/X^e+|W|. Either k≫X (then N≫X^{2e+2}), or |W|≫k. In latter, prior maximal diagonal size alternatives give N≫X^{2e+5/2} or k^{e+1}≫X^e. Therefore the only potentially limiting case has
   |W|≫k≫X^{e/(e+1)},    n≥(2e+1+e/(e+1))m−O(1).       (C)

## 4. Pure-base congruence gives uniform extra gain (especially e=2)

Assume n≤(2e+1+e/(e+1)+η)m along infinitely many hits, fixed 0<η<e/[2(e+1)^3]. This excludes all branches above except (C). Put q=(W−M)/k fixed-denominator, nonzero. Since |W|≤X^{e/(e+1)+η}, k≤O(|W|), (B) gives |M|≪X^{(e+1)η} and |q|≪X^η. Also h=n−(2e+1)m∈[e m/(e+1)−O(1),(e/(e+1)+η)m], so 0<h<m eventually. Modulo b^h on fixed-denominator lattice, reducing D_0(κX), V(κX) to constant1 in (B) gives
 M−C κ^{2e+1}∈(b^h/C2)Z,   qk≡−M mod b^h on such lattice.
Multiply first by q^{2e+1}, substitute qκ≡−M/r, and obtain
 M q^{2e+1}+(C/r^{2e+1})M^{2e+1} ∈(b^h/C3) Z.
Magnitude O(X^{2(e+1)^2η})=o(b^h) under η bound (b^h≫X^{e/(e+1)}), so exact zero. Since M≠0, q^{2e+1}=−C M^{2e}/r^{2e+1}. Let z=W/M. Using κ=M(z−1)/(r q) in (B) gives exact
 D_0(κX)=z V(κX)−(z−1)^{2e+1}.
Therefore z−(z−1)^{2e+1}−1=(D_0(κX)−1)−z(V(κX)−1).

Choose a rational prime ℓ dividing b with v_ℓ(z)≫m. Such a prime exists for each large hit: sum over fixed support of b of v_ℓ(z)logℓ=h log b−Σ v_ℓ(M)logℓ−O(1)≥[h−(e+1)ηm]log b−O(1)≫m, using bounded denominator of M and its size. Do not assume every ℓ has this property. For the chosen ℓ, also v_ℓ(z)≤h v_ℓ(b)+O(1) because v_ℓ(M)≥−O(1). The polynomial on the left has first nonzero term −2e z, all remaining terms higher in z, so its exact valuation is v_ℓ(z)+v_ℓ(2e)≤h v_ℓ(b)+O(1). On right v_ℓ(κX)≥m v_ℓ(b)−O(1); fixed rational coefficients and V(0)=D_0(0)=1 give valuation at least m v_ℓ(b)−O(1). Contradiction h<m by a fixed linear margin. This proves uniform extra gain e/[2(e+1)^3] to the liminf claimed in the theorem.

## 5. Stronger cross-Padé Hankel obstruction for e≥3

Remain j=2 in case (C), and consider hits with n≤(2e+2)m (others already stronger). Here B≪|Q0|/X²≪N/(k^e X^{e+2})≪X^e/k^e; as k≫X^{e/(e+1)}, B/k²=o(1).

For t=0,...,l=e−1 let U_t,V_t be the earlier [t/t] approximants; at t=0 take V_0=1,U_0=b_j. Define the fixed-denominator quantities
 M_t=[V_t(κX)B−κ^j U_t(κX)]/X^{2t+1}.
For t=0 this is exactly the first carry (B−b_j κ^j)/X=A from inverse truncation at j+1, so its fixed denominator does not rely on a nonzero approximant theorem. For t≥1 admissions hold because j+2t+1≤2e+1. The cross polynomial V_{t-1}U_t−V_t U_{t-1} has degree≤2t−1 and vanishes to order≥2t−1 by their shared series approximation, thus equals a constant times T^{2t−1} (possibly zero, which is harmless). Subtract the two exact quotient equalities after multiplying by the other V to get
 V_t(κX) M_{t-1}−X² V_{t-1}(κX) M_t = C_t κ^{j+2t−1}.
As each V has constant1, reducing modulo k after fixed denominator clearing yields M_{t-1}−X² M_t∈(k/C_t')Z. Use t=l and t=l−1 (both ≥1 since e≥3): multiply first congruence by M_{l-1}, second by M_l, subtract, obtaining
 Δ=M_{l-1}²−M_l M_{l-2} ∈(k/C4)Z.                        (D)

Compute leading numerator coefficients u_t=[T^t]U_t exactly. Strip signs by replacing T with −T and multiplying F_j by (−1)^j. The augmented Toeplitz determinant with rows h=t,...,2t, cols s=0,...,t is transpose rectangle (j+t)^{t+1} at 1^e; denominator determinant rectangle (j+t)^t. Block elimination (first row residual coefficient) gives
 (-1)^{j+t}u_t = s_{(j+t)^{t+1}}(1^e)/s_{(j+t)^t}(1^e)
 = binom(j+e−1,e−t−1)/binom(j+2t,t) >0.
For the product formula, the Weyl dimension for rectangle width w=j+t,height h is ∏_{i≤h<q≤e}(w+q−i)/(q−i). Increasing height t to t+1 removes factors ∏_{i≤t}(w+t+1−i)/(t+1−i) and adds those ∏_{q≥t+2}(w+q−t−1)/(q−t−1); these products give exactly the binomial ratio. It also holds at t=0 directly from b_j. Consequently
 |u_t/u_{t−1}|=t(e−t)/[(j+2t)(j+2t−1)].
At l=e−1 and l−1=e−2, this ratio strictly decreases (numerator e−1≤2(e−2), denominator larger). The signs alternate, so u_{l−1}²−u_l u_{l−2}>0.

Because B/k²=o(1), and fixed U_t,V_t degree t with u_t≠0, each
 M_t=−u_t κ^{j+t}/X^{t+1}(1+o(1)),
including t=0 as above. Thus Δ has nonzero leading asymptotic constant (u_{l−1}²−u_lu_{l−2}) κ^{2e}/X^{2e−2}; in particular Δ≠0 for large X and |Δ|≪k^{2e}/X^{2e−2}. Nonzero lattice (D) forces k≪k^{2e}/X^{2e−2}, hence
 k≫X^{(2e−2)/(2e−1)}.
Since |W|≫k from (C), N≫|W|X^{2e+1}≫X^{2e+2−1/(2e−1)}. This proves the stronger e≥3 coefficient. All steps after additive admission are effective; no cancellation of a presumed nonzero higher Hankel determinant was needed beyond the verified 2×2 coefficient formula.

## 6. Higher-order Hankel determinants

Write l=e−1. For an integer q≥2 with 2q−2≤l, take the q×q matrix H=(M_{l−i−j}) for 0≤i,j<q. Replace row i by row i minus X² times row i−1, in decreasing i from q−1 to 1. The adjacent congruences in Section 5 put all q−1 changed rows in (k/C)Z, hence det H∈(k^{q−1}/C')Z. For fixed q,e, the leading asymptotic is
 det H ∼ (−1)^q det(u_{l−i−j}) κ^{q(e−q+2)} / X^{q(e−q+1)}
provided the indicated constant is nonzero. In that case, the nonzero lattice forces
 k^{q−1} ≪ k^{q(e−q+2)} / X^{q(e−q+1)},
and therefore k≫X^{1−1/[q(e−q+1)+1]}. Since |W|≫k, the limiting slope improves to
 **liminf n/m ≥ 2e+2−1/[q(e−q+1)+1].**

To verify the coefficient determinants, the explicit coefficients in Section 5 give, after removing nonzero row and column factors, the Hankel matrix of
 b_s = e/(e−s) binom(e−1/2,s), 0≤s≤2q−2.
Here b_s is a new normalized reversed coefficient (not the inverse coefficient from the earlier sections): |u_{l−s}|/|u_l|=4^s b_s. Alternating signs and the powers of 4 split into nonzero row and column factors.
For each fixed q, as e→∞, b_s/e^s→1/s!, so its rescaled determinant tends to det(1/(i+j)!). The latter is nonzero: multiplying row i by (i+q−1)! yields polynomials in i of successive degrees q−1−j, each monic. Their evaluation at the distinct integers i=0,...,q−1 has nonzero Vandermonde determinant. Thus each fixed q works for all sufficiently large e.

For explicit q, the following exact integer-polynomial verifier proves nonvanishing for all e≥2q−1, not just for sampled e. It clears a positive common denominator D, shifts e=x+2q−1, and checks the coefficients of the signed determinant. For q=2 through 12 every coefficient is strictly positive. The degree is 3q(q−1).

```python
from sympy import symbols, prod, factorial, Poly, ZZ
from sympy.polys.matrices import DomainMatrix
x = symbols("x")
for q in range(2, 13):
    e = x + 2*q - 1
    N = 2*q - 2
    D = 2**N * factorial(N) * prod(e-i for i in range(1,N+1))
    p = [D]
    for s in range(1,N+1):
        p.append(2**(N-s) * (factorial(N)//factorial(s)) * e
                 * prod(e-i for i in range(1,N+1) if i!=s)
                 * prod(2*e-1-2*i for i in range(s)))
    ring = ZZ.poly_ring(x)
    a = [ring.from_sympy(v) for v in p]
    matrix = DomainMatrix.from_list([[a[i+j] for j in range(q)]
                                     for i in range(q)], ring)
    result = Poly(ring.to_sympy(matrix.det()) * (-1)**(q*(q-1)//2), x)
    assert result.degree() == 3*q*(q-1)
    assert all(c>0 for c in result.all_coeffs())
```

Consequently one may use q=min(12, floor((e+1)/2)) for all e≥3. The stronger universal bound for every admissible q would follow from nonvanishing in the remaining cases; it is not asserted here.

## 7. Unconditional Hankel orders growing with depth

The following exact valuation proofs allow q to grow substantially with the fixed depth e, rather than being bounded by 12. Use the normalized coefficients b_t of Section 6, with s in this section denoting an index, not the denominator of the rational residue. The limits in m remain for each fixed e.

1. Prime pole: take odd P with 2e/3<P<e, s=e−P≥1, q=s+1. Since 2s<P, P divides e−t iff t=s, and denominators t!2^t are P-units. At t=s numerator factors 2e−1−2i reduce to 2s−1−2i for i=0..s−1, nonzero mod P. Hence v_P(b_s)=−1 and others≥0. Anti-diagonal term unique valuation −q, determinant nonzero. By PNT one may take P=(2/3+o(1))e above 2e/3, q∼e/3; asymptotic coefficient 2e+2−(9/2+o(1))/e². 

2. Binary pivot: Q=2^k≤e<2Q, s=e−Q≥1, q=s+1. Since s<Q, 2s≤e−1. v₂(b_t)=v₂(e)−2t+popcount(t)−v₂(e−t), from odd numerator factors and Legendre formula. For t=s reduced weight F(s)=popcount(s)−k. For t≠s put δ=t−s, |δ|≤s<Q, v=v₂(δ)=v₂(e−t)<k. t and s have same lower v binary digits. Thus popcount(t)≥popcount(s mod2^v), and popcount(s)≤popcount(s mod2^v)+k−v. F(t)≥F(s), with equality only if t=s mod2^v≤s (and high bits of s all1), so strict if t>s. All permutation terms have Σ t=q s; any nonanti term includes t>s, so unique minimal 2-adic valuation. H_q nonzero, particularly q=(e+1)/2 for e=2Q−1. 

3. Sparse prime pivot: for odd prime P≥5 with 3e/5<P<2e/3, s=e−P, q=s+1, then (P+1)/2≤s<2P/3, 2s<2P. Define i0=s−(P+1)/2≥0. In binomial numerator odd factors 2e−1−2i (i=0..t−1), only P multiples 3P at i=i0 and P at i=i0+P, both valuation1. t! contributes v_P=1 iff t≥P, e−t denominator P iff t=s. Hence all b_t P-integral and their reductions nonzero only for t≤i0, t=s (unit), or P≤t≤P+i0. Reverse columns j'=s−j. A nonidentity permutation edge with nonzero entry then either displaces j'−i≥(P+1)/2 from low t, or i−j'∈[P−s,(P−1)/2] from high t. In a nontrivial permutation cycle two consecutive positive displacements impossible since s<P, two consecutive negative displacements impossible since 2(P−s)>s (s<2P/3). Thus alternate, equal counts, but positive magnitudes strictly greater than negatives; contradiction sum zero. Only identity term survives mod P, determinant unit.  PNT take P=(3/5+o(1))e above 3e/5, q∼2e/5, q(e−q+1)∼6e²/25, liminf≥2e+2−(25/6+o(1))/e². This improves fixed q=12 for large e, unconditional. This is still a deep fixed-residue obstruction.

### Secondary binary pivot (shifted Hankel)

For e=2Q+s₀ with Q=2^k, 0≤s₀<Q, put s'=e−Q=Q+s₀. Initially q=Q and consider the shifted matrix b_{s₀+1+i+j}, whose indices span s₀+1≤t≤e−1. Reverse the columns, so t=s'+i−j. Let m₀ count the leading consecutive 1 digits in the k-bit binary expansion of s₀. For t≠s', write δ=t−s', v=v₂(δ)<k, and L=s₀ mod 2^v. The reduced weight remains F(t)=popcount(t)−v₂(e−t). Now popcount(s')=1+popcount(s₀), and t>s₀≥L forces popcount(t)≥popcount(L)+1, since t≡L mod 2^v. Hence F(t)≥F(s'), strictly unless the upper k−v bits of s₀ are all 1 and t=L+2^w for some w≥v. In that equality case s₀=Q−2^v+L; the index interval permits exactly w=k or k+1. Thus equality occurs at δ=−Q+2^v or δ=2^v, for k−m₀≤v<k, besides δ=0.

Factor the common powers of 2 from rows and columns (the term −2t and v₂(e) in the valuation formula are separable). The resulting matrix at minimum valuation reduces over F₂ to the circulant
 I+Σ_{v=k−m₀}^{k−1} S^{2^v},
where S is the unit cyclic shift of Q coordinates. If m₀ is even, its polynomial has value 1 at x=1 and is coprime to x^Q−1=(x−1)^Q, so it is invertible. If m₀ is odd, put d=2^{k−m₀}; the circulant decomposes into d blocks of size 2^{m₀} corresponding to residues modulo d. Each block polynomial has a simple root at 1 (derivative 1), so the block has rank one less than full, with left and right kernels generated by the all-ones vector. Its adjugate is nonzero and every principal cofactor equals 1. Deleting the last d rows and corresponding columns of the full circulant removes exactly one coordinate from each residue block, giving an invertible principal submatrix of dimension q=Q−d. Retain q=Q for m₀ even. In either case the same centered shifted Hankel matrix b_{a+i+j}, a=s'−q+1, is nonzero.

For the cross-Padé lift of any such shifted determinant, use M_{l−a−i−j} instead of M_{l−i−j}, l=e−1. Its leading exponents are κ^{q(e−a−q+2)} and X^{-q(e−a−q+1)}, and the same row operation gives a factor k^{q−1}. Thus the limiting slope is
**2e+2−1/[q(e−a−q+1)+1] = 2e+2−1/(qQ+1).**
In particular at e=2Q itself, s₀=0, q=Q, this realizes the optimal coefficient among the size-allowed Hankel orders, 2e+2−1/(e²/4+1). Combining with the first binary pivot realizes the largest available order at e=2Q−1 and the same asymptotic optimal correction along both powers of two and their immediate predecessors. For other depths use the strongest of these bounds and the sparse odd-prime bound; no arbitrary-order nonvanishing claim is required.

## Scope

These are unconditional fixed-depth, fixed-rational-residue results on actual divisors. The new congruences have bounded denominators even when r is negative and a,b,r,s share factors. The earlier additive admission gives ineffectivity of the overall threshold; no unproved hypothesis is used. No moving residues or growing e claim at these stronger coefficients; no generic squarefree-infinitude consequence.


## 9. Asymptotically optimal large Hankel minor via a prime circulant

Let e be a sufficiently large integer depth, choose odd prime P in (e/2,3e/5) with P=(1/2+o(1))e by the PNT, set s=e−P, q=s+1 and i0=s−(P+1)/2. Thus (2/3)P<s<P, i0≥0 and 2s<2P. Let b_t=e/(e−t) binom(e−1/2,t) for 0≤t≤2s.

All b_t are P-integral. Indeed e−t divisible by P only at t=s. The numerator of the binomial product has factors 2e−1−2i equal to 3P at i=i0 and P at i=i0+P (and no other multiple of P in this range), while t! has valuation 0 or 1 as t<P or t≥P. At t=s, the first numerator factor cancels e−t=P and the remaining factors are units. Thus b_s is a P-unit. For t≠s, reduction mod P is ordinary p-adic Lucas: the least p²-residue of the p-adic top e−1/2 is e+(P²−1)/2, whose two base-P digits are i0 and (P+3)/2. For t<P this gives b_t=s/(s−t) binom(i0,t) when t≤i0 and zero otherwise (except s); for t=P+v it gives b_{P+v}=(3/2)b_v if v≤i0, and zero otherwise. Here v=s is outside t≤2s because P>s. Lucas extends to a P-adic integral top by convergence of nonnegative integer approximations, and for t<P² only the first two digits matter. This also independently proves the P-integrality except s.

In F_P let α=3/2 (P>5) and S(Z)=b_s Z^s+Σ_{0≤t≤i0}b_t Z^t. The exact differential identity
  (s−Z d/dZ) S(Z) = s(1+Z)^i0
holds, because the special degree-s term is annihilated and (s−t)b_t=s binom(i0,t) for t≤i0. At Z=α^−1=2/3 the RHS is nonzero. Hence S has either no root or a simple root at 2/3.

Scale each Hankel entry b_{i+j} by α^{−(i+j)}, an invertible row/column scaling mod P, and reverse its columns. The entries become c_{s+i−j} with c_t=α^{−t}b_t. The coefficients are periodic on the needed overlap: c_{P+v}=c_v (since α^P=α and b_{P+v}=α b_v), including zeros. Thus the reversed q×q scaled Hankel matrix is the first q×q principal block of a P×P circulant with symbol (up to an invertible cyclic shift and possible reversal) S(α^−1 T). Over F_P, T^P−1=(T−1)^P; multiplication by the symbol in F_P[T]/(T^P−1) has rank P or P−1 as the symbol has multiplicity 0 or 1 at T=1. The principal q×q block therefore has rank at least P−1−2(P−q)=2q−P−1=e/2−o(e). Undoing reversal/scaling preserves rank. It has a nonzero minor of order r≥2q−P−1 with row index set I and column index set J, both of size r in {0,…,q−1}. All choices depend only on fixed e.

### Arithmetic transfer
Use the earlier j=2 maximal cross-Padé branch and notation l=e−1. For arbitrary distinct ascending rows I and columns J the matrix of rational quotients is (M_{l−i−j}). Every index is nonnegative because 2s≤e−1 (s<P). For successive row indices differing by h>0 the identity M_{t−h}−X^{2h}M_t∈(k/C)Z follows by telescoping consecutive congruences, with fixed denominator C. Subtract bottom-up row_i−X^{2h}row_prev, obtaining det∈(k^{r−1}/C_e)Z. The leading asymptotic M_t∼−u_t κ^{2+t}/X^{t+1}, and the coefficient relation |u_{l−s'}|/|u_l|=4^{s'} b_{s'} with alternating signs, give a nonzero leading determinant because the chosen b minor is nonzero mod P. Factoring row and column powers yields
  det ~ const κ^{r(e+1)−ΣI−ΣJ}/X^{re−ΣI−ΣJ}.
Put A=re−ΣI−ΣJ. Thus k^{r−1}≪k^{A+r}/X^A, hence k≫X^{1−1/(A+1)}. With prior W≫k this yields slope n/m ≥ 2e+2−1/(A+1) in the limiting j=2 branch; other branches already imply ≥2e+2. All fixed residue/shift parameters from the prior Padé theorem remain unchanged.

There is also an explicit finite-depth bound. Put r₀=2q−P−1=2e−3P+1. Each of the row and column index sums is at most r(2q−r−1)/2, so A≥r(e−2q+r+1)≥r₀(e−P)=(2e−3P+1)(e−P). Thus any prime e/2<P<3e/5, P≥7, certifies this denominator bound without selecting the minor explicitly.

Since P=(1/2+o(1))e and q=e/2+o(e), r=e/2+o(e), the two sets each omit o(e) indices from 0..q−1. Thus ΣI+ΣJ=q(q−1)+o(e²)=e²/4+o(e²); A=e²/4+o(e²). Consequently the fixed-depth lower slope improves asymptotically to
  2e+2−(4+o(1))/e²,
as e→∞ after the m→∞ limit for each fixed depth. This matches the maximal order/center asymptotic of the original full Hankel argument, without a full determinant sign theorem. It is not a uniform moving-e claim and does not independently eliminate all square owners.
