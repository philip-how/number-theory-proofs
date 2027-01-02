# Actual high-logarithmic owner polynomial profile determinant in the intermediate exponential regime

2 January 2027. Combines the audited actual polynomial cofactor-profile determinant with the arbitrary algebraic inverse graph census in the logarithmically high prime regime. Here polynomial profiles may mix the true complementary factor C and owner p in any fixed way, but not the exponent n as an additional variable, because the high-height algebraic graph census uses only X=b^n and p. No hypothesized graph, coefficient-height/support assumption, or native-order restriction.

Fix b>=2, signed c≠0, fixed finite nonzero integer polynomial menu F_i(U,P), and an actual owner C=(X+c)/p² positive integer, X=b^n, n∈[R,2R], prime p²|X+c. Suppose log p>=δ R^(1−ρ), 0<=ρ<1/4, δ>0 fixed. Retain divisors V_i of nonzero physical F_i(C,p), with no prime support dividing bp; let U=rad(lcm V_i)<=R^γ and M=log lcm V_i. Let k=max deg_U F_i, and choose any fixed monomial set containing the support of every
    G_i(X,P)=P^(2k) F_i((X+c)/P²,P).
Include the monomial 1 and at least one X term (enlarge if needed). Define S_p=sum of the P exponents over the monomial set, S_X=sum of the X exponents. These are fixed positive integers up to harmless zero-degree special cases. Suppose retained mass
    M >= (S_p+eta) log p
for fixed eta>0. Then the number of distinct physical exponent rows satisfying these conditions is

    O(R^(gamma+rho+3/4+o(1))).                       (1)

In particular for exponential-height p (rho=0), any gamma<1/4 gives density zero on integer rows and relative-density zero on prime rows. No native/ordinary assumption needed, except if one elects to count distinct primes in a vertical constant-p branch without using the tame block uniqueness below. These are literal actual polynomial profiles, even nonlinear in C or p; graph relation is produced by their actual retained valuations.

## 1. Grouping and determinant production

Partition log p into multiplicatively short slices L<=log p<=(1+epsilon)L with L>=c_delta R^(1−rho), O(log R) slices. The physical log X span per exponent block is at most epsilon L/(1+S_X), giving O(1+R/L) blocks in each slice. For every trimmed radical U, assign each q to a neighbor maximizing its retained valuation. Trim total assigned log mass to between (S_p+eta/2)L and this plus log U, so total O(L); possible since M>= (S_p+eta)L. Round valuations downward with mesh epsilon L/(1+omega U). The retained lower mass stays >=(S_p+eta/2−epsilon)L. As in the prior audited determinant, assignments and stars-and-bars grid choices cost exp(O(omega U))=R^o(1), and there are at most R^γ radicals.

For actual evaluation vectors on the chosen monomial set P^u X^j in one block/group, assume a full square minor Delta is nonzero. Its arch bound is S_X x_max+S_p(1+epsilon)L+O(1). At q|b, row X powers supply S_X x_min summed over those primes. Each assigned retained q∤bp gives a row replacement with the fixed polynomial G_i, since G_i(X,p)=p^(2k)F_i(C,p). Choose a nonzero fixed coefficient as determinant multiplier, at total fixed valuation loss O_menu(1). Thus log|Delta| >= S_X x_min+(S_p+eta/2−epsilon)L−O(1). For sufficiently small epsilon relative to eta and S_p this contradicts arch and block width. Hence an exact nonzero polynomial relation H(X,p)=0 of FIXED degree holds in each group, with arbitrary coefficients. This is a direct actual graph-production theorem.

## 2. Short-block algebraic inverse graph count

At fixed nonzero-degree relation H(X,p)=0 in a physical block of length O(L), apply the audited arbitrary algebraic inverse graph census with localized counting. The root/discriminant critical bands and tropical-scale crossings still cost O(W) rows for W=R^(3/4) (degree fixed); the analytic annulus Laurent approximation gives D=O(R/W)=O(R^(1/4)) and error exp(−K R), exactly as the full dyad proof. The interpolation subblocks have width H0≈κ R/D²=Theta(R^(1/2)). Since the physical block has width O(L), there are O(1+L D²/R) subblocks, not O(D²) for the full dyad. In each subblock the exact p² inverse-marker argument has fixed-degree resultant markers of total logarithmic size O(DR); each p costs >=L, hence O(DR/L) possible primes.

For nonconstant-p irreducible components of H, bounded degree in X already bounds n per fixed p. A constant-p factor yields at most one row in the PHYSICAL block: ord_p b>=log_b(p+1)>=L/log b, whereas the block width is <=epsilon L/((1+S_X)log b). The same physical uniqueness observation also handles vertical p-only components. Thus no ordinary restriction needed.

The stable count in this physical block is O((1+L D²/R) D R/L)=O(DR/L+D³). As rho<1/4, L≫R^(3/4) (fixed strict exponent margin), and with D=O(R^(1/4)) the expression is O(R^(3/4)); critical count O(W) matches. So each actual low-degree relation costs O(R^(3/4)) distinct rows in its actual physical block, uniformly arbitrary heights and support. Multiply by O(1+R/L) blocks, R^(γ+o(1)) groups per block, and O(log R) slices; since L≫R^(1−rho), this proves (1).

The profile M>S_p log p is a genuine arithmetic smooth-neighbor condition, not necessarily supplied at generic owners. For F=C−a the vector (1,p²,X) has S_p=2, as in the earlier three-coordinate theorem. The present transfer handles arbitrary polynomial degree in C,p with nonlinear p-relations; it does not improve the linear graph case's exact marker count and does not treat n-dependent polynomial offsets at exponential height (an algebraic relation in X,p,n is not covered by the annulus argument). No squarefree-infinitude claim.
