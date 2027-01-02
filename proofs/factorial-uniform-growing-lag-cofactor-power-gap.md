# Uniform growing-lag power gap between actual shifted-factorial square-root cofactors

2 January 2027. Unconditional all-height, many-lag actual pair theorem; externally cited effective number-field Mertens estimates and elementary upper-square sieve, no abc, GRH, fixed-smoothness assumption, nor assumption that either square-root divisor is prime. It is a restriction on actual pairs, not single-owner rarity. The separate consecutive-row result uses only elementary arguments.

## Theorem

Fix a finite set C of nonzero signed integer shifts, and δ>0. Write β=min(δ,1/4), η=β³/1000. For all large X and all but X/(log X)^(1−o(1)) integers n∈[X,2X], the following holds SIMULTANEOUSLY for every lag
    1≤r≤floor(log_2 X / (log_3 X)^2)
and every c,d∈C. Here log_i denotes the i-fold iterated natural logarithm. Let K=product_{i=1}^r(n+i), F=(n+r)!, and take any actual positive integer square-root divisors x,y>1,
    n!+c=A x²,        F+d=B y²,
with positive integral cofactors A,B. For every t≥1 with t²|K, put A'=K A/t², x'=t x. If min(A',B)≥F^δ and x'≠y, then
    |A'−B|>F^η.                                                (1)
The exceptional set of rows is uniform over every choice of actual divisors, not dependent on owner height or support. In particular t may absorb the entire square part of K, so A' may be the squarefree kernel of K times A; this is not just a comparison with multiplier K. If x'=y, their common square divides |cK−d|; this diagonal exception is explicit. For exterior roots of square powers and t>1, with gcd(y,K)=1, the diagonal is automatically impossible.

For r=1 and c=d, the same bound (1) holds pointwise for all sufficiently large n except those with
    n/gcd(n,4) an exact odd j-th power for some odd j≥3.
There are O(X^(1/3)) such exceptions in [X,2X]. If c is squarefree, every nontrivial actual square-root divisor of either sufficiently large row is supported on primes >n; the exterior diagonal at r=1 is then impossible for all sufficiently large n since its square exceeds n² while |c|n is O(n).

## 1. Exact moving-gap recurrence and genuine resonance obstruction

The following elementary part is useful for arbitrary positive leading F. Consider actual positive integers M_1=A_1 u², M_2=A_2 v², where M_1>M_2, M_1−M_2=h>0, both M_i=F(1+o(1)), h=F^o(1), min(A_1,A_2)≥F^δ and u≠v>1. Put G=(M_1+M_2)/2. If Q=|A_1−A_2|≤F^η, then Q≥1 for large F, because equality would force A_1|h despite A_1≫h. Let ε=sign(A_1−A_2), U=A_1+A_2, S=u+v, D=|v−u|≥1. From
    (A_1−A_2)u²=A_2(v²−u²)+h
and A_2>h, the sign of v−u is ε. Substitution gives the conic
    Q(S²+D²)−2USD=4εh.                                        (2)
Define rational a_0=S,a_1=D and a_(i+1)=(2U/Q)a_i−a_(i−1), integral b_i=Q^i a_i. The explicit recurrence b_(i+1)=2U b_i−Q² b_(i−1) and (2) yield
    b_(i−1)b_(i+1)=b_i²−4εh Q^(2i−1), i≥1.                     (3)

Suppose every b_i is nonzero. Since |v²−u²|≥u and A_2>h,
    A_2 u≤Q u²+h ⇒ u≥(A_2−h)/Q≥(1/2)F^(β−η).
Both roots are O(sqrt F) and v/u→1, from A_1/A_2→1 and M_1/M_2→1. Thus S≈2u, Q≤S^(2η/β) for large F, h=S^o(1), and D≪Q S/A_2. The last inequality follows from A_2 SD≤Q u²+h, with h≪Q u². Because F≳S² and A_2≥F^β,
    |b_1/b_0|=QD/S≪Q²/A_2≤S^(−β)
for all large F. Let J=ceil(4/β). For 1≤i≤J the correction 4h Q^(2i−1)≤S^(β/4), since (2J−1)·2η/β<β/8 and h=S^o(1). Until the first |b_i|≤S^(β/4), (3) implies
    |b_(i+1)/b_i| ≤ |b_i/b_(i−1)|(1+S^(−β/4)).
Hence for these J steps all such ratios are at most 2S^(−β)≤S^(−3β/4). A first small index i≤J must exist: otherwise |b_J|≤S^(1−3βJ/4)<1. At that first small index, as b_i is a nonzero integer, |b_(i−1)|≥S^(3β/4), so (3) gives
    |b_(i+1)| ≤ (S^(β/2)+S^(β/4))/S^(3β/4)<1.
Contradiction. In fact some b_i must vanish at an index at most J+1, but no index bound is needed below.

Let the first zero be a_i=0, i≥2. Invariant (2) at the consecutive pair (a_(i−1),a_i) gives Q a_(i−1)²=4εh, so ε=+1 and a_(i−1)=±c_0, c_0=2sqrt(h/Q)>0. Let L=2U/Q>2, V_0=0,V_1=1, V_(j+1)=L V_j−V_(j−1). Reversing the recurrence and using positivity of S,D and V_k for k≥1 gives
    S=c_0 V_i(L), D=c_0 V_(i−1)(L).
For w=(L+sqrt(L²−4))/2, V_k=(w^k−w^(−k))/(w−w^(−1)). The exact row sum is 8G=U(S²+D²)−2QSD. Substitute (2) and the identity
    (L²−4)V_i V_(i−1)=C_(2i−1)(L)−L,
where C_0=2,C_1=T,C_(j+1)=T C_j−C_(j−1), to obtain the EXACT resonance
    4G=h C_j(L), j=2i−1 odd≥3.                                (4)

For every prime q with v_q(h)>v_q(4G), (4) says v_q(C_j(L))<0. As C_j is monic integral of degree j, v_q(L)<0 and the leading term has strictly smaller valuation than all other terms. Therefore
    v_q(h)−v_q(4G)=−j v_q(L).
This proves the key necessary condition
    h/gcd(h,4G) is a perfect j-th power, odd j≥3.              (5)
No gcd or parity restriction on the actual roots was imposed. In particular one prime q with 0< v_q(h)−v_q(4G)∈{1,2} contradicts resonance. This is the only resonance elimination used below.

## 2. Consecutive same-shift factorial rows

Set r=1,c=d, K=n+1,F=(n+1)!. The normalized first value M_*=K(n!+c)=F+Kc and the second F+c have difference in absolute value h=|c|n and 4G=4F+2c(n+2). For fixed c and large n, |c|n divides F, since F/n=(n+1)(n−1)! is divisible by |c|. Hence
    gcd(h,4G)=|c| gcd(n,4).
By (5) any violation of (1) off-diagonal forces n/gcd(n,4) an odd perfect j-power. Such n≤2X are contained in {d a^j: d∈{1,2,4}, j odd≥3, a≥2}, plus finitely many n with quotient 1. Sum over 3≤j≤log_2(2X): O(X^(1/3)+log X X^(1/5))=O(X^(1/3)). The claim follows from Section 1; all t²|K simply supply a representation of the same exact values.

## 3. For every lag and pair, count all good prime-root contacts in a single root field

For fixed c,d∈C, positive r, write f_r(T)=c product_{j=1}^r(T+j)−d. Its derivative has r−1 distinct real roots by Rolle applied to the product with distinct real roots −1,…,−r (r=1 is immediate). Hence multiplicities of all roots of f_r are at most 2. Choose any irreducible factor of multiplicity m∈{1,2}. No irreducibility assumption on the whole polynomial is made.

The monic integral polynomial c^(r−1) f_r(T/c) has roots c times the roots of f_r, bounded in magnitude by O_C(r+1), directly from the product identity. The chosen monic irreducible factor H(T) has degree e≤r. Take K_r=Q(α) for a root of H. The discriminant both of H and of the field satisfies log |disc|≪_C e(e−1) log(2r), by the integral discriminant product of root differences. The discriminant of the full squarefree monic polynomial is at most exp(O_C(r² log(2r))); all q larger than this, and q∤2cd, are good (no collisions between roots of different factors, no primes dividing the index of Z[α]). For such q the number ρ(q) of roots of H over F_q equals the number of degree-one prime ideals above q by Dedekind's factorization theorem. For EACH of these distinct roots, using the original variable n (q∤c), precisely q−1 of its q lifts mod q² satisfy v_q(f_r(n))=m: the one remaining lift is the simple Hensel lift within H, and all other factors are units. These ρ(q)(q−1) classes are disjoint, so choose all of them and denote their union by T_q. When ρ(q)=0, omit q.

## 4. Uniform reciprocal root mass from number-field Mertens, without splitting-field loss

Write L_2=loglog X, L_3=log L_2. Let r≤L_2/L_3², Y=exp(exp(L_2/sqrt(L_3))), R=X^(1/12), z=R^(1/20). Then Y<z eventually. Y exceeds all the bad primes from §3 as their log size is O_C(r² log(2r)), whereas log Y=exp(L_2/sqrt(L_3)).

Use Garcia–Lee, Unconditional Explicit Mertens' Theorems for Number Fields and Dedekind Zeta Residue Bounds, Theorem 1 (A1,B1,B2), https://arxiv.org/abs/2007.10313. For a field of degree e≥2 and absolute discriminant Δ, it gives
    sum_{N𝔭≤T} log(N𝔭)/N𝔭 = log T+O(Υ_K),
    sum_{N𝔭≤T} 1/N𝔭 = loglog T+M_K+O(Υ_K/log T).
Here Υ_K is bounded by a polynomial in e times (1+Λ_K/κ_K), where
    Λ_K=exp(28.2e+5)(e+1)^(5(e+1)/2) Δ^(1/(e+1)) (log Δ)^e,
and κ_K is the zeta residue. We use their displayed equation (23), Stark's unconditional effective lower bound κ_K≫1/(e e! Δ^(1/e)), with an absolute effective implied constant; we do NOT need the numerical value discussed in Remark 13. Combined with our root-field discriminant bound, log(2+Υ_K) ≪_C e log(2r) ≤ O_C(r log(2r)) = O_C(L_2/L_3). Thus Υ_K/log Y=o(1) uniformly, even for moving r. For e=1 the same two formulas hold by rational Mertens.

Subtract the reciprocal estimates at z and Y; the constant M_K cancels. The prime ideals with residue degree ≥2 in this interval contribute O(e Y^(-1/2)) (all above q with q^f>Y, f≥2, bound ∑_{f=2}^e (e/f)∑_{q>Y^(1/f)} q^-f≪e²Y^(-1/2) with the looser e² factor sufficient). Hence over rational primes
    sum_{Y<q≤z} ρ(q)/q = loglog z−loglog Y+o(1) = (1-o(1)) L_2.
The log-weighted mass for these degree-one primes is bounded above by the full positive prime-ideal sum, ≤log z+O(Υ_K)=(1+o(1)) log z. The use of all simple-root classes of one irreducible factor, rather than just completely split primes, removes the former inverse splitting-field degree loss.

## 5. Upper-square sieve for all n lacking an exact small prime-power contact

Retain primes Y<q≤z with ρ(q)>0, let g(q)=ρ(q)(q−1)/q². For squarefree l supported on these primes, CRT gives
    # {X≤n≤2X: T_q(n) for all q|l}=X g(l)+O(l²),
where g multiplicative; indeed each of at most l² classes modulo l² contributes an O(1) boundary error. Since 1≤ρ(q)≤r and q>Y, 0<g(q)≤r/q<1/2 and
    sum_q g(q)=(1-o(1))L_2,     sum_q g(q)log q≤(1+o(1))log z.
The first follows from §4 and ∑ρ(q)/q²≪r/Y.

Write J(l)=product_{q|l}(1−g(q))/g(q) and G_R=sum_{l≤R, squarefree supported}1/J(l). For real weights λ_d supported on these d≤R with λ_1=1, the usual upper-square main quadratic is
    sum_{d,f} λ_dλ_f g(lcm(d,f))
       = sum_l J(l)(sum_{d:l|d}λ_dg(d))².
Set the inner variables ξ_l=μ(l)/(J(l)G_R) for allowed l≤R, zero otherwise; Möbius inversion on multiples gives λ_1=1 and |λ_d|≤1/[g(d)J(d)] = prod_{q|d}(1−g(q))^-1≤2^ω(d)≤d, by writing out the multiples sum and bounding its remaining positive sum by G_R. The resulting main quadratic is 1/G_R. The square of sum_d λ_d 1_{T_d(n)} equals 1 on every avoiding row and is nonnegative always. Summing its CRT errors costs O(R^8), since there are O(R²) pairs, |λ_dλ_f|≤R² and lcm(d,f)²≤R⁴.

The full Euler mass prod(1−g(q))^-1, normalized, is the law of the independent random squarefree product including q with probability g(q). Its expected log is at most (1+o(1))log z, so Markov shows that at most 1/10 of the mass lies outside l≤R for large X. Accordingly G_R≫prod(1−g(q))^-1≥exp((1-o(1))L_2), uniformly in every permitted lag and shift pair. Thus avoiding rows number
    ≪ X exp(−(1-o(1))L_2)+X^(2/3).
Union over |C|² O(L_2/L_3²) comparisons still gives X/(log X)^(1−o(1)). This is unconditional and uniform without invoking a PNT for nonnormal fields or requiring an exceptional-zero-free range.

## 6. Application to literal actual factorial cofactors

Outside the exceptional n set, for EVERY r,c,d there exists q≤z<n, q∤2cd, with v_q(cK−d)=1 or2. Normalize the actual first value by K, so M_*=K(n!+c)=F+Kc=A'(t x)² and the second M_2=F+d=B y². Orient the larger value first; since K→∞ and c≠0, h=|cK−d|>0 for large n. Also h≤exp(O_C(r log n))=F^o(1), both values F(1+o(1)), and 4G=4F+2(cK+d). Because q≤n≤n+r and q|cK−d, we have 4G≡4d mod q and q∤4G. Consequently the reduced gap h/gcd(h,4G) has a q valuation equal to 1 or2. It cannot be an odd perfect j-th power. Section 1 now proves the explicit power gap (1) for every eligible actual divisor pair and every absorption t. Diagonal and equal-cofactor exclusions are as stated.

No result for a single arbitrary exterior squareowner follows: polynomial-height roots on different rows can have widely different cofactors, and actual repeated factors need not approach the excluded ratio. This proof addresses the actual joint near-equality obstruction, independent of any model for the distribution of prime squares.
