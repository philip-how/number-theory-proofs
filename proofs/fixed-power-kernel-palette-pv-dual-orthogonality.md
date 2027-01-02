# Restricted-palette Pólya–Vinogradov dual orthogonality improves the general power-free-kernel threshold

2 January 2027. The ordinary character-large-sieve bound at arbitrary fixed power depth can be improved without any fixed-order large sieve, by exploiting the small number of actual palette-product conductors and pairwise character correlations. This works for all fixed m>=2; the separate quadratic and cubic large sieves remain sharper at their respective depths. No squarefree-infinitude claim.

## 1. A restricted-family character bound

Let Q grow, P a set of t distinct primes in (Q,2Q], each q=1 mod m for fixed m>=2. Choose once a primitive Dirichlet character chi_q of exact order m modulo q. Fix prescribed complex mth roots of unity v_q. Let S be the positive integers a<=B satisfying chi_q(a)=v_q for every q in P. (No squarefree or power-free restriction is necessary.)

For D>=1 let k=floor(log D/log(2Q)). Assume k>=1 and k<=t. Consider the G=binom(t,k) squarefree products d of exactly k distinct primes in P. Every such d<=D. Define chi_d=prod_(q|d) chi_q, a primitive character of conductor d, and v_d=prod_(q|d) v_q. On every a in S, F(a)=sum_d conjugate(v_d) chi_d(a)=G. Cauchy-Schwarz, or just nonnegativity, gives
    G² |S| <= sum_(1<=a<=B) |F(a)|²
                   <= G B + sum_(distinct d,e) |sum_(a<=B) chi_d(a) conjugate(chi_e(a))|.

For d!=e, put g=gcd(d,e), w=de/g²>1. The product character equals a primitive nonprincipal character psi_w of conductor w (product of the nontrivial local characters on the symmetric difference) times the indicator (a,g)=1. By inclusion-exclusion and the classical Pólya–Vinogradov inequality for primitive nonprincipal Dirichlet characters,
    |sum_(a<=B, (a,g)=1) psi_w(a)| <= tau(g) C sqrt(w) log(2w)
                                            <= C D log(2D).
Indeed (g,w)=1, the restricted sums over multiples h|g reduce to psi_w(h) sum_(j<=B/h) psi_w(j), and tau(g)<=g while sqrt(w)=sqrt(de)/g<=D/g. The same bound holds even if the range exceeds the conductor, since complete periods contribute zero. Therefore
    |S| <= B/G + C D log(2D).                              (1)
If k=0 one can instead use |S|<=B. The result applies also to any subset of S, and is uniform in all phase prescriptions. It needs no general character-large-sieve input. The second moment here is over an unrestricted integer interval, with the palette's restricted family of characters on the dual side.

## 2. Application to smooth-predecessor palette

Use the fixed-modulus smooth-shifted-prime theorem of Jha–Nath–Tron, Theorem 5.1, https://www.impan.pl/shop/en/publication/transaction/download/product/116623#page=12, with fixed m and beta0=15/(32 sqrt(e)); at Q=(log X)^alpha for 1<alpha<1/beta0, choose beta0<beta<1/alpha. It supplies t0>>Q/(log Q)^C primes q=1 mod m with Q^beta-smooth q-1. The common exponent modulus M=X^o(1) freezes all row residues for fixed integer-base exponential sums, or split algebraic sums with a suitable palette. In each good residue class retain a fixed positive fraction t of nonzero palette primes, so t>>Q/(log Q)^C. The true m-power-free kernel a of an actual row u_n=a x^m satisfies the prescribed equalities chi_q(a)=chi_q(u_n) because its root x is a unit at each retained q. For signed rows split by sign.

Set B=(2X)^gamma with fixed gamma>0 and D=B^r, with 0<r<1 fixed. Then k=(r gamma/alpha+o(1)) log X/log log X and
    G=binom(t,k) >= X^(r gamma(1−1/alpha)−o(1)).
Thus (1) bounds all distinct candidate a<=B in the good class by
    X^(gamma[1−r(1−1/alpha)]+o(1)) + X^(gamma r+o(1)).
Balance the exponents by choosing
    r=1/(2−1/alpha).
Both are gamma/(2−1/alpha). If gamma<2−1/alpha this is power-saving. Letting alpha approach 1/beta0 gives the new unconditional threshold
    gamma<2−beta0=1.715688753... .
This strictly improves the general ordinary large-sieve threshold 2/(1+beta0)=1.557..., with no restrictions on m or on the power-free factor shape. At m=2 the Heath-Brown quadratic threshold 3.517... is stronger; at m=3 the Baier–Young cubic threshold 1.7525... is stronger. At every other fixed power depth the new estimate can be used directly, or combined with a sharper result for a divisor of m.

## 3. Actual values, not just cofactor candidates

For any fixed two-exponential sequence with distinct positive integer bases and nonzero coefficients, the earlier root-factor S-unit proof limits the multiplicity of any fixed positive a<=B to X^o(1), uniformly. Alternatively the local determinant theorem gives O(1) multiplicity per dyadic in every nonstructural residue for any fixed number of distinct positive integer bases, and its norm extension does so for arbitrary fixed simple algebraic recurrences with a unique dominant modulus. Thus summing the good class candidate bounds over M=X^o(1) exponent classes retains O(X^(1-kappa)) exceptions.

Bad-zero exponents are covered by the previously checked shared-palette determinant spacing, O(X/(t log Q)+1)=o(X/log X), or the stronger common-order spacing for binary sequences. This gives relative-density-one lower bound of actual m-power-free kernels >n^gamma on both integer and prime exponent sets within nonstructural residues; there is no density assertion on a structural exact-power residue. For any actual |u_n|=A p^m with p prime, |u_n| exponential and A<=n^gamma, p>>Q; therefore every palette zero divides A and at most O(log X/log Q)=o(t0) primes vanish. These rows always lie in a good class, and their genuine m-free kernel is <=A, giving the full power-saving physical exception count.

For nondegenerate integer binary recurrences with algebraic roots (including equal modulus) the S-unit factor argument applies at every fixed m by adjoining one mth root and a primitive mth root of unity; the field degree is bounded in m and the original recurrence, and the same ratio determines k because the root ratio is nontorsion. For the palette use q=1 mod the lcm of m and the quadratic splitting discriminant. Exponential absolute growth in the equal-modulus case follows from the named classical complex linear-form estimate in the binary recurrence proof; that input is needed for the prime-root claim only.

For general nonabelian splitting fields use the independently checked Chebotarev–Brun palette with theta<1 depending on the fixed field and alpha<1/theta; (1) improves the general m threshold there from 2/(1+theta) to 2−theta>1, while the separate quadratic/cubic thresholds are unchanged if stronger. The scope of these statements is the actual small-cofactor sector. No assertion that unrestricted isolated prime owners are absent, or that any sequence is squarefree infinitely often, follows.