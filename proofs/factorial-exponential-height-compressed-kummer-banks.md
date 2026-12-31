# Exponential-height compressed cofactor Kummer banks at every actual polynomial owner

31 December 2026. This strengthens the universal constant-denominator bank by removing almost all factorial powers before applying the smooth residue pigeonhole. The resulting genuine transforms have logarithmic height O(n) instead of O(n log n), and still carry high Kummer rank. It concerns each actual owner, not an arbitrary-owner incidence exclusion.

Fix c nonzero, s=sign(c), F=n!/|c|; p>n actual with p^h|F+s for fixed integer depth h>=2. Fix prime Kummer exponent ell and positive integer r with ell|2r (one may take r=1 for squares, r=ell for odd ell). Define the explicit constant
    a_r = sum_{m>=1} [1+((m−1) mod 2r)] (1/m−1/(m+1)).
It lies between 1 and 2r; a_1=2−log 2.

**Theorem.** At every actual polynomial-height p<=n^C (C fixed), there is a set of K>>_{C,c,h,ell,r} n/log n positive n-rough integer transforms with
    log M_i=(a_r+o(1))n
uniformly, whose ell-powerclass rank is at least K−1 (full squareclass rank when c<0 and h even). More generally at every actual p<=exp(n^alpha), any fixed 0<alpha<1, the same height conclusion holds with K>>n^(1−alpha). All these M_i are exponentially smaller than the original quotient q0=(F+s)/p^h, whose log is (1+o(1))n logn in these ranges.

## Baseline power removal with full small-prime margins

For every prime q<=n and valuation v=v_q(F)>0 (true for large n), set R_q=1+((v−1) mod 2r) in {1,...,2r}. Let G0=product q^R_q, and write F=T0^(2r) G0 exactly. Then log G0=(a_r+o(1))n. Indeed q<=sqrt n contributes at most 2r vartheta(sqrt n)=o(n). For q>sqrt n, v_q(F)=floor(n/q) since all fixed shift primes are eventually smaller. For each fixed m, the weighted prime contribution on (n/(m+1),n/m] is (1+o(1))n(1/m−1/(m+1)) by PNT. The tail q<=n/(M+1) has log contribution O_r(n/(M+1)) by Chebyshev. First fix M then let M→∞ to obtain the displayed limit. For r=1, this uses the odd/even residual exponents 1,2; summing the even m increments gives 1−log 2, as asserted.

## Reserve a small smooth bank and compress the actual contact

For polynomial p<=n^C set B=hC+3 and fixed theta∈(0,1). Let y=n^theta and consider all y-smooth u<=n^B. Reserve E_q=ceil(B log n/log q) extra exponent in T0 at each q<=y, i.e. put
    T=T0/product_{q<=y}q^E_q,   G=F/T^(2r)=G0 product_{q<=y}q^(2r E_q).
This division gives an integer T for large n because v_q(F)>=n^(1−theta)−O_c(1) throughout q<=y, enough to dominate 2r E_q+2r. The extra log height is O_{B,r}(pi(y) logn)=o(n). Thus log G=(a_r+o(1))n. For every bank u, u^(2r)|G and G/u^(2r) is divisible by every prime <=n, by retention of each baseline R_q>=1.

Dickman and pigeonhole among residue classes mod p^h give a class of >>n^(B−hC)>=const n³ distinct u_i. Since T and all u_i are p-units, there is a single integer 1<=d<p^h with d≡T u_i mod p^h at every one of these indices. It is the least positive residue of the common class; it need not be smooth. Then
    M_i=[d^(2r) G/u_i^(2r)+s]/p^h
is a positive integer, since d^(2r)G/u_i^(2r)≡T^(2r)G=F modp^h, using the exact existing actual p^h contact. Positivity is clear for large n since G grows exponentially in n, while d,u_i,p have polynomial height. For each q<=n, M_i≡s/p^h modq, so M_i is n-rough. Its log height is uniformly log G+O_{C,h,B,r}(log n)=(a_r+o(1))n.

For stretched p<=exp(n^alpha) choose alpha<theta<1 and B with B(1−alpha/theta)>h. Use the earlier squarefree bank of products of k=floor(B n^alpha/(theta logn)) distinct primes <=n^theta, all u<=exp(B n^alpha). Its log cardinality is at least (B(1−alpha/theta)+o(1))n^alpha by PNT/binomial counting. Reserve simply E_q=1 at each q<=n^theta instead, since every u squarefree. Extra log G is O(n^theta)=o(n) and all divisibility margins still hold. The same residue pigeonhole class has cardinality >=exp(const n^alpha). Again d<p^h, so all M_i have log G+O_{h,B,r}(n^alpha)=(a_r+o(1))n, and are n-rough.

## Kummer independence at the compressed base

For completeness, the constant-denominator polynomial lemma applies with G as base in place of F and r as transformation exponent. Let L>=log n bound log max(d,u_i); take K=floor(log G/(100 (ell+2r)^2 L)), positive and tending to infinity in both ranges (choose L=(B+hC+1)log n for polynomial p and L=(B+h+1)n^alpha for stretched height). The preceding residue classes have many more than K members.

If a nonzero ell-power relation vector e_i∈{0,...,ell−1} with t=sum e_i≡0 mod ell exists, then
    P(G)=product_i(d^(2r)G+s u_i^(2r))^(e_i)
is a positive integer ell-th power: denominator p^(ht) product u_i^(2r e_i) is an ell-th power because ell|2r. The polynomial P(T) has degree t and an ell-th-power leading coefficient, and distinct roots −s(u_i/d)^(2r) with multiplicities 1<=e_i<ell, so not an ell-th power polynomial. Normalize by its leading term. The analytic ell-root coefficients have Cauchy bound (3/2)^(t/ell)(2 exp(2r L))^j, and common denominator ell^j j! d^(2r j), by the constant-denominator argument in the preceding universal note. Truncate to degree t/ell at infinity. The resulting rational polynomial Q has denominator log O((ell+2r)K L); its remainder times that denominator at G is bounded by exp(O((ell+2r)K L)−logG), with the same explicit margin as the universal lemma after replacing ell in the factor-height bounds by r. This tends to zero. Integer root would force equality with Q(G); the nonzero integer cleared polynomial P−Q^ell has log coefficient sum <=[10(ell+2r)^2]K L+O_{ell,r}(L) < logG/4 for large n by our conservative constant. Cauchy's root bound contradicts a root G. Thus no relation lies in the codimension-one t=0 hyperplane, and rank≥K−1. For ell=2,c<0, even h, the common residue M_i≡−1/p^h mod3 excludes all odd relations and rank is full. The choices of L give the stated K scales.

## Optional smaller square-bank height if full roughness is not required

For ell=2 take r=1. Instead of baseline R_q in {1,2}, leave R_q in {0,1} equal to v_q(F) mod2, so G0=sf(F). Its log is (log 2+o(1))n by the same fixed-m interval sum, now summing only odd m. Reserve one extra unit of T0-removal margin at every q<=y in addition to E_q (e.g. use E_q+1 in construction), ensuring G/u_i² retains all q<=y even when R_q=0. It also retains every q>y with odd original factorial valuation. The extra height is still o(n), and the same Kummer proof works with log M_i=(log 2+o(1))n and ranks of the same order. These smaller transforms need not be n-rough (the even original valuation primes above y may divide them), but they have the signed residue condition at all q<=y and those with odd valuation. The main theorem keeps full n-roughness.

No transformed prime support is asserted to belong to the original q0. Even exponentially smaller independently varying cofactors have ample possible prime coordinates; these bounds alone do not eliminate the actual starting owner.
