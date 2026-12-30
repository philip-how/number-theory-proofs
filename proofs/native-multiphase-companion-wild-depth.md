# Multiphase companion wild orders at a native dyadic +1 owner

December 30, 2026. This is a pointwise high-depth restriction on actual native owners, distinct from a bound on arbitrary Wieferich primes. It uses a fixed cyclotomic subfield, balanced principal powers of actual prime ideals and explicit relative phase products. The size of the chosen field is fixed before considering the row. No squarefree-infinitude conclusion follows.

Fix b≥3, D=2^b, F=Q(ζ_D), f=[F:Q]=D/2, m=D/4, k=m/2=D/8. Fix an integer H≥1 annihilating the ideal class group of F. Let 2^n+1=M have an actual prime factor p of exact depth h≥2 with native order ord_p(2)=2n, and suppose D|2n. Thus n is divisible by D/2 and X=2^(2n/D) is integral, M=X^(D/2)+1. We show that there is a constant c_b>0 (depending also on H, fixed once) such that the maximum p-primary order among certain actual companion contributions modulo p^h is at least
$$
c_b\,\frac{h^{k+2}\log p}{p-1}
$$
for all sufficiently large p. Since this maximum is a power of p, it is nontrivial whenever the right side exceeds 1. The contributions are the ordinary natural Gaussian conjugate companion generators, and the relative conjugate phase generators in the fixed field F, each with the actual valuation of the companion prime in M. In particular, if h≥p^δ for fixed δ>0, then for any fixed b with δ(D/8+2)>1 and D|2n, some such actual companion contribution has nontrivial wild order for all sufficiently large p. At a singleton repeated owner every indicated companion is an actual exact-once prime. This does not preclude such companions or exclude an unrestricted singleton.

## 1. Actual oriented phase products

Write α_i=X−ζ_D^i for every odd i modulo D. For each q|M the order of X modulo q is exactly D: q is odd and X^(D/2)=−1 modulo q. Thus q≡1 mod D and splits completely in F. Each α_i has exactly one supporting prime ideal Q_(q,i) over q, of depth e_q=v_q(M), because M=∏_(i odd)α_i and the distinct roots remain distinct modulo q. Conjugation sends Q_(q,i) to Q_(q,−i), and for a fixed q all these supporting ideals are distinct.

Choose a generator γ_(q,i) of Q_(q,i)^H, with γ_(q,−i)=barγ_(q,i). We may take a uniformly balanced choice:
$$
\max_{\sigma:F\hookrightarrow\mathbb C}|\sigma(γ_{q,i})|\le C_F q^{H/f}
$$
with C_F depending only on the fixed field and H. Indeed the logarithmic archimedean absolute values, after subtraction of their mean H log q/f, lie in the real hyperplane of sum zero (one coordinate per complex-conjugate embedding pair); the unit logarithms form a full lattice there. Multiplication by a unit places the vector in a fixed compact fundamental parallelepiped. Choosing the conjugate generator for the opposite phase preserves this bound.

Take the oriented prime P=Q_(p,1) and use its split completion Q_p, so ζ_D≡X modulo P^h. For i≠±1 define the relative owner unit ρ_i=γ_(p,i)/barγ_(p,i) at P. The actual relative companion aggregate in the local unit quotient by roots of unity is
$$
S_i=\prod_{q\mid M,\,q\ne p} [γ_{q,i}/\barγ_{q,i}]^{e_q}.
$$
Both numerator and denominator are units at P for such i. Conjugating the exact principal ideal factorization α_i^H=unit·∏γ_(q,i)^(e_q) gives
$$
S_i=[(α_i/α_{-i})^H ρ_i^{-h}].
$$
The global unit ratio u/bar u disappears: F is CM, so this algebraic integer unit has absolute value one at every complex embedding, and is a root of unity by Kronecker's theorem. We always take the local quotient only by roots of unity (not all local images of F-units), so at p it does not change any p-primary order.

The residue of the phase ratio modulo P^h is a root of unity times
$$
\frac{1-ζ_D^{i-1}}{1-ζ_D^{i+1}}.
$$
Also 2 has prime-to-p order at this modulus. In fact native order 2n divides p−1, and since 2^n≡−1 mod p^h, 2^(p−1)≡1 mod p^h. In particular h<p, as 2n≤p−1 and p^h≤2^n+1. Thus raising local classes to h does not change the order of their p-primary parts.

## 2. Explicit independent relative phase combinations

Put ξ=ζ_D², of order 2m, and u_l=1−ξ^l for 1≤l≤m, with u_m=2. Choose the m−1 relative phase representatives i_l=2l+1, 1≤l≤m−1. They give distinct pairs of opposite indices, excluding ±1. The corresponding phase ratios above are root-of-unity multiples of u_l/u_(l+1).

For every 1≤j≤k=m/2,
$$
u_{2j}=u_j(1+ξ^j)=\text{root of unity}\cdot u_j u_{m-j}.
$$
Hence the product u_(2j)u_m/(u_j u_(m−j)) is a root-of-unity multiple of 2, including j=m/2. Consider the formal vectors
$$
R_j=e_{2j}+e_m-e_j-e_{m-j}\in\mathbb Z^m.
$$
Each has coordinate sum zero. These k vectors are linearly independent: in a relation Σ_j c_j R_j=0, each odd lower-half coordinate l< m/2 gives c_l=0, since the positive coordinate 2j is even. Each even lower-half coordinate then gives c_l=c_(l/2), inductively zero. The middle coordinate m/2 gives 2c_(m/2)=c_(m/4) when m≥4; at m=2 it gives 2c_1=0 directly. Thus all c_j vanish.

Every zero-sum vector R has a unique representation in the adjacent-difference basis e_l−e_(l+1), l=1,...,m−1, with coefficient v_l=Σ_(a≤l) R_a. Let v_(j,l) be these coefficients for R_j; they are integers bounded in absolute value by 2. Their row vectors are independent. Define
$$
\rho^{(j)}=\prod_{l=1}^{m-1}\rho_{i_l}^{v_{j,l}},\qquad
S^{(j)}=\prod_{l=1}^{m-1}S_{i_l}^{v_{j,l}}.
$$
The explicit phase computation proves
$$
S^{(j)}=[\text{root of unity}\cdot 2^H (\rho^{(j)})^{-h}]\pmod{P^h}.
$$
In particular the wild order of S^(j) is exactly that of ρ^(j), because 2 is tame and p∤h. The same is true when representative units are changed.

There is one additional generator from the natural Gaussian field K=Q(i)⊂F. Set i=ζ_D^(D/4), Y=X^(D/4)=2^(n/2) and λ=Y−i of norm M. At P its oriented Gaussian ideal over p divides λ. For each q|M choose its oriented Gaussian generator π_q in this factorization, and put
$$
S_0=\prod_{q\mid M,\,q\ne p}[\bar\pi_q]^{e_q}.
$$
Conjugating λ and reducing modulo P^h gives S_0=[2 (barπ_p)^(-h)], since Y≡i there and the factor i is a root of unity. Hence the wild order of S_0 equals the wild order of barπ_p. This natural aggregate is independent of the relative phase products as far as the ideal support argument below is concerned.

## 3. A norm box in the generated local subgroup

Let p^J be the maximum wild order of the actual aggregates S_0 and S_(i_l), l=1,...,m−1. Then the wild orders of S^(j) and consequently of ρ^(j) are ≤p^J, as the local group is abelian. The subgroup generated by
$$
[2],\ [\bar\pi_p],\ [\rho^{(1)}],\ldots,[\rho^{(k)}]
$$
mod P^h and roots of unity has size at most (p−1)p^J: its tame part has order dividing p−1, its cyclic wild part has order ≤p^J.

We lower-bound this size by distinct products. Consider exponents
$$
0\le A\le I,\quad 0\le B\le T,\quad 0\le B_j\le T
$$
in 2^A barπ_p^B ∏_j (ρ^(j))^(B_j). Suppose two such products have the same class. Subtract their exponents and clear the negative powers to obtain integral products U,V of 2, barπ_p, and the balanced γ_(p,i_l),barγ_(p,i_l), with U≡ω V modulo P^h for a root of unity ω. The difference U−ωV is nonzero for distinct exponent vectors. To see this, the dyadic support first forces the 2-exponent difference to vanish if their ideals are equal. The extension to F of the Gaussian ideal (barπ_p) has positive valuation at Q_(p,−1), whereas none of the other relative generators has support there or at P. Thus the Gaussian exponent difference vanishes as well in any ideal equality. Finally the relative phase supports for the distinct pairs i_l,−i_l are disjoint, and independence of the v_j forces every remaining exponent difference zero. This proves nonvanishing.

The degree f absolute norm of U−ωV is bounded using the archimedean estimates:
$$
|N_{F/\mathbb Q}(U-ωV)|\le 2^{f(I+1)}p^{f T/2} C_F^{fV_0T}p^{HV_0T},
\qquad V_0=\sum_{j,l}|v_{j,l}|.
$$
Indeed |barπ_p|=√p at every archimedean embedding, the sum of absolute exponents of the γ-factors is at most V_0T, and all conjugate representatives obey the same bound. Choose a sufficiently small fixed θ>0 depending only on F,H and the vectors, and take I=floor(θ h log p), T=floor(θ h). For all sufficiently large p and h≥2 the last norm bound is strictly less than p^h: its logarithm is bounded above by a constant term f log 2 plus θ h log p times a fixed constant, which can be made <h log p/2 and the constant term absorbed. But divisibility by P^h forces every nonzero integral norm to be a multiple of p^h. This contradiction proves injection of the whole exponent box.

Its number of products is (I+1)(T+1)^(k+1)≥θ^(k+2) h^(k+2) log p. Comparison with the subgroup size gives
$$
p^J\ge\theta^{k+2}\frac{h^{k+2}\log p}{p-1}.
$$

Finally each aggregate S_0 or S_(i_l) is, by construction, the actual product of the indicated contributions from q≠p with their actual exponents e_q. In an abelian finite group, the p-primary order of a product cannot exceed the maximum p-primary order of its factors. Therefore an actual companion contribution achieves at least the displayed lower bound whenever it is nontrivial. This proves the theorem.

The fields, classes and phase matrices here are fixed for each chosen b; no uniformity as b grows with p is assumed. In particular the power threshold h≥p^δ can be made smaller by choosing a larger fixed dyadic conductor, but the native rank must be divisible by that conductor. Exact depth two at arbitrary height is not excluded.

## 4. Fixed mixed conductors and the even-exponent color of depth one

The same method works in a fixed mixed cyclotomic field, and can give large fixed dimensions when the dyadic part of the rank is only four. Let D>4 be divisible by 4 and fixed, now not necessarily a power of two. Suppose D|2n and p is an actual native owner as before, with ord_p(2)=2n and exact depth h≥2. Take F=Q(ζ_D), f=φ(D), F'=Q(ζ_(D/2)) of degree f/2, and X=2^(2n/D). Let g be the number of prime ideals of F' lying above rational primes dividing D, and put
$$
k_*=\max\{0,f/4-g+1\}.
$$
Then, with constants depending on the fixed D and class-group annihilator H, the previous conclusion becomes a p-primary order of at least
$$
c_D\,\frac{h^{k_*+2}\log p}{p-1}
$$
in some actual companion contribution of the specified layerwise relative type or natural Gaussian type below.

First use only the phases α_i=X−ζ_D^i for i∈(Z/DZ)^×, so their norm product is Φ_D(X), a divisor of the actual row X^(D/2)+1=2^n+1. The native p has order D for X modulo p, hence p∤D splits completely and each α_i has its unique oriented prime over p at exact depth h. This holds even at the rational norm layer Φ_D(X), as p∤D and the other possible cyclotomic layers have different exact orders of X modulo p.

For arbitrary other rational q|Φ_D(X), group together all its actual supporting prime ideals in each α_i. Choose γ_Q generating Q^H for each prime ideal of the fixed field. If q∤D, it splits and each α_i has the unique oriented ideal of depth v_q(2^n+1), exactly as in §1: distinct cyclotomic orders are disjoint away from conductor primes. At q|D we do not assume splitting or depth equality with a single rational valuation. Instead define the layerwise relative contribution at i to be exactly
$$
\prod_{Q\mid q}[γ_Q/\barγ_Q]^{v_Q(α_i)}.
$$
It is still the contribution from an actual rational factor q of the row. All these local classes are units at the chosen P over p since q≠p. The principal product for α_i^H, divided by its conjugate, therefore gives the exact relative formula of §1, with these grouped actual contributions at conductor primes. For p itself all prime ideals split and the own relative factor is exactly ρ_i^h. Balanced generators for the p ideals are obtained as before, and other generators need no height bound for the subsequent norm-box argument.

Choose one representative from each conjugate primitive-index pair other than ±1; there are M=f/2−1 of them. The phase ratio at P^h again equals a root of unity times
$$
b_i=\frac{1-ζ_D^{i-1}}{1-ζ_D^{i+1}}\in F'^\times,
$$
since all primitive indices i are odd. Numerator and denominator are nonzero, and each is supported only above primes dividing D, by the cyclotomic norm of a nontrivial root-of-unity difference. Thus the b_i are S-units of F' for this set of g primes. The rank of that S-unit group, since F' is totally imaginary of degree f/2, is f/4−1+g. Quotienting by its roots of unity and the infinite cyclic subgroup generated by 2 removes one free rank. It follows that the homomorphism from Z^M to this quotient sending each coordinate to b_i has kernel of rank at least M−(f/4+g−2)=f/4−g+1 (the quotient is finitely generated and possible torsion does not affect ranks). We may therefore choose k_* independent integer vectors in the actual kernel, not merely vectors whose images are of finite order (equivalently multiply a basis for the latter vectors by finitely many torsion orders). For each such vector the product of the b_i is a root of unity times an integral power of 2. All choices are fixed once D is fixed.

These combinations of relative phase sources consequently have the same wild orders as their relative owner-generator combinations, exactly as in §2. The natural Gaussian source S₀ (from the norm of the full row in Q(i)) still has the same wild order as barπ_p. Its extension to F retains positive valuation at Q_(p,−1), where none of the chosen relative owner ideals has support. Dyadic support and independent relative ideal vectors give precisely the independence argument of §3, now with k_* vectors and degree f. Balancing the fixed-field p-generators and using the norm box then proves the displayed bound. For each phase any nontrivial aggregate order must occur in an actual grouped q-contribution, or in a natural Gaussian actual contribution. No assertion of the rational valuation as the exponent at a conductor prime is made.

For example take D=4ℓ with ℓ>3 a fixed odd prime dividing n. Then F'=Q(ζ_ℓ) (since ℓ is odd). The prime ℓ has one prime above it and 2 has (ℓ−1)/ord_ℓ(2) primes above it in F'. Hence
$$
k_*=(ℓ−1)/2-(ℓ−1)/\operatorname{ord}_{ℓ}(2)\ge(ℓ−1)/6,
$$
using ord_ℓ(2)≥3. Choosing a sufficiently large but fixed such ℓ yields arbitrarily small positive high-depth power thresholds even with v₂(2n)=2, provided this fixed ℓ divides the native rank. The field and all constants remain fixed; taking ℓ equal to a growing prime rank is not justified by this bound. No analogous exact-depth-two singleton exclusion is obtained.
