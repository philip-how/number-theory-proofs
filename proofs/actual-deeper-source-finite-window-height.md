# Finite-window algebraic-height growth on actual deeper companion residue shells

December 30, 2026. We combine the exact deeper-source identity and frozen-bank variation of [the companion shell theorem](actual-companion-deeper-source-shell.md) with a uniform polynomial-root count at prime-power moduli. Unlike the [large-prime tame count](actual-companion-source-algebraic-height.md), the owner p is fixed and the modulus grows beyond its actual valuation. The polynomial coefficients may grow with the row window. All source classes are genuine products of actual companion factors, not independently assigned residues.

**Theorem 1.** Fix a positive odd c, a fixed actual prime contact p≥5, p∤2c at a row n₀, and the parity-compatible progression n=n₀+2d k, d=ord_p(2), k≥0. Set w=v_p(2^d−1), fix the even class annihilator H for that parity as in the source theorem, v=v_p(H), and let
$$
L_N=w+v+\lfloor\log_p N\rfloor .
$$
For each of the actual rows 0≤k<N, use its exact depth h=v_p(2^n+c) and its actual H-power companion source S_h, reduced modulo p^{L_N} and considered modulo the global units of the imaginary quadratic field. For each fixed D≥1 and 2≤K, the number of such rows for which any raw representative of S_h is a root mod p^{L_N} of a primitive integer polynomial of degree ≤D and coefficients of absolute value ≤K is
$$
O_{c,p,H,D}(1+K^{D+1} N^{1-1/D}\log(2N)).
$$
Primitive means that the gcd of the coefficients is 1, equivalently no common rational prime divides all coefficients; the proof even allows a p-primitive polynomial. Consequently for K=N^κ, 0<κ<1/(D(D+1)), the exceptional rows are o(N/log N). This is uniform over all actual depths h on the progression. It gives relative density one on integer exponents there, and on prime exponents when gcd(n₀,2d)=1 by the classical prime number theorem for a fixed arithmetic progression. For D=1 it proves that for almost all such rows the actual deeper companion rational height exceeds N^κ for any κ<1/2. No conclusion is made about the same source at just p^h.

## 1. A uniform root bound over Z/p^LZ

Let F(T)∈Z[T] be nonzero, degree m≤D, with a coefficient prime to p. If m=0 there are no roots modulo p^L. For m≥1 write F(T)=a∏_{i=1}^m(T−α_i) over a finite algebraic extension of Q_p, with the valuation normalized by v_p(p)=1. The Gauss valuation identity
$$
\min_j v_p(f_j)=v_p(a)+\sum_{i=1}^m\min(0,v_p(α_i))=0
$$
follows from multiplicativity of the Gauss norm on polynomials over a nonarchimedean valued field. This multiplicativity follows, for example, by rescaling each polynomial so its largest coefficient has norm one in the value group and reducing the resulting nonzero polynomials in the residue field, which is an integral domain. Thus for z∈Z_p, the factors with v_p(α_i)<0 contribute exactly their fixed valuations, and
$$
v_p(F(z))=\sum_{v_p(α_i)\ge0} v_p(z−α_i).
$$
All terms on the right are nonnegative. If F(z)≡0 mod p^L, some root with nonnegative valuation must satisfy v_p(z−α_i)≥L/m≥L/D (including exact equality F(z)=0 as an infinite valuation case). Any two rational p-adic integers in one such ball differ by a multiple of p^{ceil(L/D)}. Therefore the number of residues z mod p^L with F(z)≡0 is at most
$$
D p^{L-\lceil L/D\rceil}.
$$
This bound needs neither a separability hypothesis nor a lower bound on the discriminant. There are O_D(K^{D+1}) polynomials of the prescribed degree/height; allowing global-unit multiplication of a representative costs at most six. Counting all candidate residues, even nonunits, only enlarges the set.

## 2. Actual depth shells in a finite exponent window

Use the notation of the companion shell theorem: a=2^ε, t=s√(−ac₀), X_k=a2^{(n−ε)/2}, η_k=X_k+t, with v_p(η_k)=h and barη_k=η_k−2t a unit. The parity-compatible progression ensures X_k=X₀ u^k for u=2^d∈1+p^wZ_p. The orientation at p is fixed since X_k mod p is fixed, and the same γ_p generates the H-power of the oriented ideal for all rows.

The exact actual source is
$$
S_h(k)=[a^{-H/2}\barη_k^H\barγ_p^{-h}].
$$
For two distinct indices with the *same exact depth* h, the quotient equals [(barη_k/barη_{k'})^H]. The elementary binomial lifting identity gives
$$
v_p(X_k−X_{k'})=w+v_p(k-k'),
$$
so, as both conjugates are units, the principal-unit ratio has precisely this valuation of its difference from 1. Raising to H adds v. Since global units in a split imaginary quadratic completion at p≥5 have prime-to-p order, the principal-unit quotient is injective. It follows that the map from k of any fixed exact h to S_h(k) mod p^{L_N} is injective on residue classes modulo p^j, j=floor(log_p N). In particular each residue source class arises on at most p+1 indices in 0≤k<N for each fixed h. This argument also covers the case h<w in which the full p-adic shell is not traversed.

There are only O_{p,w}(log(2N)) possible depths below w+j. All rows at depth ≥w+j are confined to one class of k modulo p^j (if such rows exist), since their η_k all vanish mod p^{w+j}, and the same difference identity applies. They contribute at most p+1 indices in the window even if their depths are enormous. For each remaining fixed h, §1 with L=L_N bounds the count of low-height source classes by O_D(K^{D+1}p^{L_N-ceil(L_N/D)}). Since p^{L_N} is comparable to N with a constant depending only on the fixed p,w,v, summing over h proves Theorem 1. This is a finite-window count, not an unjustified use of asymptotic fixed-modulus equidistribution at growing moduli.

## 3. Simultaneous moving profiles outside a frozen actual bank

Fix a finite bank B of actual prime factors of a row and a parity-compatible progression freezing their exact valuations and orientations as in §3 of the shell theorem. Mark distinct p_i≥5, i=1,...,r in the bank. At each place let W_i=v_{p_i}(2^{D_0/2}−1) where D_0 is the progression step, and v_i=v_{p_i}(H). The theorem gives exact bijection of k modulo ∏p_i^{j_i} to the product of cosets of principal-unit residues of sizes p_i^{j_i} at moduli p_i^{W_i+v_i+j_i}, for the actual aggregate T_i of all factors *outside* the bank.

Choose positive weights θ_i with Σ θ_i=1, integers j_i=floor(log_{p_i} N^{θ_i}) and L_i=W_i+v_i+j_i. For large N all j_i≥1, and ∏p_i^{j_i} lies between N/(∏p_i) and N. Every source tuple hence occurs at most a fixed number of times among k<N. If at each place i the quotient class T_i has a root representative of a p_i-primitive polynomial of fixed degree D_i and coefficient height ≤K_i, §1 bounds the number of possible raw residues at place i by O_{D_i}(K_i^{D_i+1}p_i^{L_i-ceil(L_i/D_i)}), multiplied by at most six for units. Taking products gives the following upper bound on exceptional actual rows:
$$
O_{c,B,p_i,H,D_i,θ_i}\left(N^{1-\sum_i θ_i/D_i}\prod_i K_i^{D_i+1}\right).
$$
In particular if K_i=N^{κ_i} with Σ(D_i+1)κ_i<Σ θ_i/D_i, the simultaneous moving low-height profiles occur on o(N/log N) actual rows. If one asks for prime exponents, the same fixed-progression coprimality condition as in Theorem 1 suffices. No assumption on labels, valuations or independence of the other actual prime factors enters. This is a local arithmetic restriction on the genuine outside-bank factorization, not a restriction on individual factor multiplicities and not a fixed-shift squarefree-infinitude theorem.
