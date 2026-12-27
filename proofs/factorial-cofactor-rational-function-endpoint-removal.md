# Removing endpoint restrictions in the rational-function power exclusion

*AI-assisted unconditional extension of [the fixed-prime algebraic logarithm theorem](factorial-cofactor-rational-function-high-power.md). This is a structured representation restriction on genuine cofactors, not a squarefree-infinitude theorem.*

## Statement

Use the notation of the earlier theorem. Namely fix c>=1, s in {-1,1}, d>=1, let F=n!/c, S=F+s for sufficiently large n, and let B>1 be any integer divisor of S with all prime factors greater than n (including an actual exterior square divisor B=p^2). Put Q=S/B. Suppose

    Q=f(V^r)/g(V^r),

where r>=1, V is a nonzero rational different from ±1, f,g are nonzero integer polynomials of degrees at most d, g(V^r)!=0, and f/g is nonconstant. Put

    P= B f-sg,
    D=max(deg f,deg g),
    H=log(2+B(||f||_1+||g||_1)).

**No endpoint conditions on P are imposed.** In particular P may have zero constant coefficient or smaller degree than D due to moving-coefficient cancellation.

For every fixed epsilon>0,

    r <<_{c,d,epsilon} H (log n)^(2d+5+epsilon).           (1)

Thus for a polynomial-height divisor and polynomial-height coefficient bank, even with arbitrary rational bases and arbitrary moving endpoint cancellation, the maximum exponent is O((log n)^(2d+6+epsilon)). The earlier sharper bound O(H log n (loglog n)^2) remains valid under its explicit endpoint conditions.

## 1. Uniform real-height bound and an analytic prime bank

The rational-root theorem, as in the preceding note, gives

    r h(V) << H+n log n,                                (2)

where h(V)=log max(|A|,B_0)>=log2 for V=A/B_0 in lowest terms, B_0>0. The polynomial f-Qg is nonzero by nonconstancy of f/g; removing any zero root of it does not affect V^r!=0.

Let eta=epsilon/(d+1)>0, y=(log n)^(2+eta). Since B>n, we have H>=log n. We may assume

    H < e_0 n/y

for a sufficiently small fixed e_0>0 depending at most on d. Indeed otherwise (2) and h(V)>=log2 give r<<_{e_0} H y log n, stronger than (1). Under this assumption (2) gives r h(V)<<n log n and r<<n log n.

The homogeneous identity of degree D is still

    P_h(A^r,B_0^r)=F g_h(A^r,B_0^r).                     (3)

Here P is not identically zero (f/g is nonconstant), both sides are nonzero, and g_h(A^r,B_0^r) is an integer. All coefficients of P and g have absolute value at most exp(O(H)), in fact at most exp(H). For every prime ell<=y, Legendre's formula gives v_ell(F)>=n/(2ell) for large n, uniformly over this bank (the fixed contribution from c is harmless).

## 2. If any bank prime is a unit prime for V

Suppose some prime ell<=y has v_ell(V)=0. Then (3) gives v_ell(P(V^r))>=v_ell(F). The polynomial P cannot be constant, since its nonzero constant's valuation would be at most H/log ell and hence less than n/(2ell) in the small-H regime. Factor P in an algebraic closure of Q_ell using its actual degree E, 1<=E<=d, allowing zero roots. The leading coefficient has valuation at most H/log ell, and therefore some root alpha has

    v_ell(V^r-alpha) >= [v_ell(F)-H/log ell]/E
                    >>_d n/ell.                       (4)

Choosing e_0 small enough makes this uniform. The root selected is an ell-unit and nonzero because the difference from the ell-unit V^r has positive valuation. As explained in the earlier proof, its degree is at most d and absolute logarithmic height O_d(H). Also alpha!=V^r by (3).

When alpha and V are multiplicatively independent, apply Bugeaud–Laurent Corollary 1 with the varying arithmetic prime ell, field degree parameters bounded by d, root height H_2=C_d H and base height H_1=max(h(V),log ell). These assigned heights satisfy the theorem's bounds; H>=log n≫log ell. The explicit prefactor is at most

    C_d ell^d/(log ell)^4,

since the local residue degree is at most d and ell/(ell-1)<=2. The squared maximum term in the formula is O_d((log n)^2): r<<n log n, H_i are bounded below by log 2, H_i>=log ell/D_loc as required, and ell<=y. Also H_1<=C h(V) log(2ell), with log(2ell)/(log ell)^4 absolutely bounded for ell>=2. Consequently (4) gives

    n/ell <<_d ell^d H h(V) (log n)^2.

Multiply by r and use (2) to obtain

    r <<_d H ell^(d+1) (log n)^3
      <= C_d H y^(d+1) (log n)^3.                      (5)

If alpha and V are multiplicatively dependent, repeat the norm argument from the earlier theorem: |V|=w^t with w positive primitive rational, t>=1, theta=N(alpha)=±w^j, and alpha^k/theta is a root of unity of order tau bounded in terms of d (k=[Q(alpha):Q]<=d). Thus z=alpha/V^r satisfies

    z^(2k tau) = w^(2N),  N=tau(j-rkt),

where |N|h(w)<<_d H+r h(V)<<n log n, h(w)<=h(V), and w is an ell-unit. By (4), v_ell(z-1)>>n/ell>1, so z is neither 1 (because P(V^r)!=0) nor a nontrivial root of unity. For completeness, a nonzero difference of valuation >1 remains nonzero when the unit is raised to an ell-power, with valuation increased by 1 (binomial theorem); a power prime to ell leaves the valuation unchanged. Thus N!=0.

The valuation cannot decrease on raising a unit congruent to 1 to an integral power. For odd ell, if t_ell is the order of w in the residue field F_ell^*, then t_ell<=ell-1 and it divides 2N because z^(2k tau) is principal. For w=a/b in lowest positive terms, the ordinary lifting identity therefore gives

    v_ell(z-1) <= v_ell(w^(2N)-1)
      = v_ell(w^(t_ell)-1)+ v_ell(2|N|/t_ell)
      << ell h(w)+log(2+|N|).

The last bound follows by estimating |a^(t_ell)-b^(t_ell)|<=exp(t_ell h(w)+O(1)) and using the normalization v_ell(ell)=1. The analogous estimate at 2 was proved in the preceding note. Negative N is handled by inversion. Because log(2+|N|)=O(log n) while n/ell≫log n for ell<=y, (4) implies h(V)>>_d n/ell^2. Then (2) gives r<<_d ell^2 log n, which is also bounded by (5), since d>=1 and H>=log n.

In all events, a single unit prime in the bank suffices to establish (5).

## 3. If no prime in the bank is a unit for V

Assume for contradiction that r exceeds a sufficiently large fixed multiple of H y^(d+1)(log n)^3. By Section 2, every prime ell<=y divides exactly one of A and B_0. In particular r≫H y and r≫H.

For ell|A, let j_P and j_g denote the smallest indices of nonzero coefficients of P and g, respectively. In the homogeneous evaluation of each polynomial at (A^r,B_0^r), its lowest-degree nonzero term in A has strictly smaller ell-adic valuation than every other nonzero term: each increment of the A-degree costs at least r, and the coefficient-valuation spread is at most H/log ell<<r. The other variable B_0 is a unit. Consequently (3) yields the exact valuation difference

    v_ell(F)=r (j_P-j_g) v_ell(A)
              + v_ell(P_{j_P})-v_ell(g_{j_g}).

When ell|B_0, use instead the greatest nonzero degrees i_P and i_g in A (the smallest nonzero degrees in B_0 under homogenization). The same strict-minimum argument gives

    v_ell(F)=r (i_g-i_P) v_ell(B_0)
              + v_ell(P_{i_P})-v_ell(g_{i_g}).

This includes polynomials that are monomials, and either endpoint cancellation referred to in the statement; no coefficient used is zero. Thus for every ell in the bank there is an integer k_ell and a real-size error bound

    v_ell(F)=r k_ell+delta_ell,    |delta_ell|<=C H/log ell.

In fact delta_ell is an integer. Since v_ell(F)>=n/(2ell) and H<e_0 n/y, choosing e_0 sufficiently small gives k_ell>0, uniformly. The sign of the degree difference is therefore automatically the positive one for any occupied numerator or denominator class.

Legendre's exact digit formula at ell gives

    (ell-1)v_ell(F)=n-s_ell(n)-(ell-1)v_ell(c),

where s_ell(n) is the base-ell digit sum. Its size is at most (ell-1)(1+log n/log ell). Combining this with the exact valuations above shows

    |n-r(ell-1)k_ell| <= C_c y(H+log n) <= C'_c yH.      (6)

By the lower assumption on r, the right-hand side is less than r/3 for all sufficiently large n. Hence all the positive integers (ell-1)k_ell lie within an interval of length <1 centered at n/r. They are one and the same integer K<=2n. In particular

    lcm_{ell prime <=y}(ell-1) divides K.                (7)

## 4. The prime bank's lcm exceeds 2n

The following simple consequence of Bombieri–Vinogradov suffices. Choose a fixed real a with

    1/(2+eta) < a < 1/2,

and put X=y^a. For all sufficiently large y, among the primes q in (X/2,X], all but o(X/log X) admit at least one prime ell<=y satisfying ell=1 mod q. Indeed the Bombieri–Vinogradov theorem (prime-counting version) gives

    sum_{q<=X} |pi(y;q,1) - pi(y)/phi(q)| <<_a y/(log y)^4,

because X=y^a with a<1/2. Every such prime q having no ell contributes discrepancy pi(y)/(q-1) >> y/(X log y). Thus the number of exceptions is O(X/(log y)^3)=o(X/log X). By the prime number theorem there are >>X/log X good prime q in this interval. Every good q divides some ell-1 in (7), and the q are distinct. Consequently

    log lcm_{ell prime <=y}(ell-1) >> X=y^a
        = (log n)^((2+eta)a) >> log(2n).

The last inequality means the ratio tends to infinity, since (2+eta)a>1. This contradicts (7). The prime-counting version of Bombieri–Vinogradov used here is classical; for the stated form see, for example, Maynard, “Counting primes,” ICM 2022 survey, Section 5, [p. 13](https://www.mathunion.org/fileadmin/IMU/Prizes/Fields/2022/jm.pdf), or the original E. Bombieri, “On the large sieve,” *Mathematika* 12 (1965), 201–225, [DOI:10.1112/S0025579300005313](https://doi.org/10.1112/S0025579300005313) (and Vinogradov's independent theorem).

We have now proved that r is bounded by the quantity in (5), regardless of unit-prime existence. Since y^(d+1)=(log n)^{2d+2+epsilon}, (5) is exactly (1). QED.

The important new point is the simultaneous valuation congruence at all small primes when the single rational base has no unit prime in that bank. It repairs the degenerate-endpoint case without assuming nonvanishing endpoint coefficients, by using the exact factorial digit formula and large lcm of shifted primes. This does not force unrestricted actual cofactors into any bounded-degree, high-power rational-function family; the fixed-shift squarefree question remains open.


## 5. A sharper conclusion for monomial endpoint degenerations

If P itself is a nonzero monomial, the degree-dependent loss is unnecessary. In the regime H < kappa_d n for a sufficiently small positive constant kappa_d, one in fact has r=1. To prove this, the product of the absolute values of all nonzero coefficients of P and g has logarithm at most 2(d+1)H. By the prime number theorem, the logarithmic weight of primes ell in (n/2,n] is (1/2+o(1))n. Choose kappa_d small enough so that this bank contains a prime ell avoiding all those coefficients and fixed c. Then v_ell(F)=1 exactly. If V were an ell-unit, the single homogeneous monomial P_h(A^r,B_0^r) would be an ell-unit, contradicting (3). Otherwise the same strict-minimum computation as in Section 3 applies to both P_h and g_h, now with all nonzero coefficient valuations zero and with no lower bound on r other than r>=1. Thus v_ell(F) is a multiple of r, forcing r=1.

When H>=kappa_d n, (2) already gives r<<_d H log n. In particular when d=1, failure of either endpoint hypothesis of the earlier theorem makes P a nonzero monomial. Thus for every nonconstant moving degree-one rational function the *sharper* bound r<<_c H log n (loglog n)^2 holds without any endpoint hypothesis, either by the earlier fixed-prime theorem or by this monomial argument. This conclusion is specific to bounded rational-function representations, not to arbitrary cofactors.


## 6. A sharper shifted-prime bank and logarithmic-form estimate

In fact the exponent in (1) improves unconditionally to

    r <<_{c,d} H (log n)^{1+(d+1)/0.677} (loglog n)^2.   (8)

There is no epsilon loss. The argument changes only the prime-bank size and the final independent-root logarithmic-form manipulation.

### Quantitative lcm bound from the Baker–Harman weighted inequality

Let L(x)=lcm_{ell prime<=x}(ell-1). We use R. C. Baker and G. Harman, [“Shifted primes without large prime factors”](https://doi.org/10.4064/aa-83-4-331-361), *Acta Arith.* 83 (1998), 331–361. Theorem 2 is stated as an infinitude claim, so for the uniform bound needed here use the stronger explicit weighted inequality (7.1), p. 356 (PDF page 26, [original paper](https://matwbn.icm.edu.pl/ksiazki/aa/aa83/aa8342.pdf)). It establishes, for fixed a=1 and some positive constant epsilon_0, uniformly for all sufficiently large x,

    sum_{sqrt(x)<q<=x^0.677, q prime} pi(x;q,1) log q
        <= (1/2-3 epsilon_0)x.                         (9)

Here pi(x;q,1) counts primes at most x congruent to 1 modulo q. To extract the needed lower bound from this precise assertion, first note the identity

    sum_{ell<=x prime} log(ell-1)
       = sum_{q^k<=x, q prime, k>=1} pi(x;q^k,1) log q
       = (1+o(1))x.                                   (10)

The first equality is exact by prime factorization and the second follows from the prime number theorem.

The ordinary terms q<=sqrt(x) in (10) contribute at most (1/2+o(1))x. To check it, let T=sqrt(x)/(log x)^A for a sufficiently large fixed A. Bombieri–Vinogradov, with error weighted by log q<=log x, gives the sum up to T as

    pi(x) sum_{q<=T prime} log q/(q-1) + o(x)
       = (1/2+o(1))x,

using the prime number theorem and partial summation. For T<q<=sqrt(x), Brun–Titchmarsh gives pi(x;q,1)<=4x/((q-1)log x). The residual weighted reciprocal-prime sum is O(loglog x) by Chebyshev and partial summation, so this tail is o(x).

Higher powers q^k with k>=2 contribute o(x) in total. For q^k<=sqrt(x), Brun–Titchmarsh gives a bound O((x/log x) sum_{q,k>=2} log q/phi(q^k))=O(x/log x), since the double series converges. For sqrt(x)<q^k<=x, the elementary count pi(x;q^k,1)<=x/q^k+1 gives two bounds. First, q^{-k}<=x^{-1/8} q^{-3k/4}, and sum_{q,k>=2} q^{-3k/4}log q converges, so the x/q^k part is O(x^{7/8}). Second, since q<=sqrt(x) and each q supplies no more than log x/log q exponents, the +1 part is O(sqrt(x)log x).

Subtracting these small-prime and higher-power estimates and (9) from (10) yields

    sum_{q>x^0.677, q prime} pi(x;q,1) log q >> x.       (11)

Each prime ell<=x contributes at most one q>x^0.677 dividing ell-1, since two such primes have product >x. Every such q is counted at most x/q <=x^0.323 times as ell varies. From (11) it follows that there are >>x^0.677/log x distinct prime q in this range dividing some ell-1, and each contributes at least 0.677 log x to log L(x). We conclude that

    log L(x) >> x^0.677                                    (12)

for all sufficiently large x. The implicit absolute constant can be ineffective; no explicit effective threshold is asserted. This step deliberately uses the weighted inequality (9) rather than incorrectly using only an infinitude statement.

### Slowing down the prime bank and retaining the sharp logarithmic dependence

Use the same proof as Sections 1–3 with

    y = C (log n)^{1/0.677},

where C is a sufficiently large fixed constant chosen using (12), so L(y)>2n for every sufficiently large n. The small-H reduction is unchanged; if H>=e_0 n/y then r<<H y log n.

In the independent-root case of Section 2, retain the actual logarithmic parameter of Bugeaud–Laurent rather than estimating by log n. With the same assigned heights H_1=max(h(V),log ell), H_2=C_d H, one has

    b' <= r/(C_d H)+1/log 2.

Therefore the maximum logarithmic term in that theorem is now

    O_d(log(2+r/H)+log(2ell)).

As in Section 2 the factor log(2ell) from H_1 is absorbed by the denominator (log ell)^4 of the explicit prefactor. The consequence of (4) and (2) becomes

    u=r/H <<_d y^(d+1) log n [log(2+u)+log(2y)]^2.      (13)

Put Z=y^(d+1)log n. Because log(2y)<<log(2Z), the elementary inequality (13) implies u<<Z(log(2Z))^2. In detail the function u/[log(2+u)+log(2y)]^2 is eventually increasing in u, uniformly for y>=2, and evaluating it at K Z(log Z)^2 gives a value at least (K/O_d(1))Z for sufficiently large Z. Choosing K larger than the constant in (13) proves the claimed inversion. Since log y and log Z are O_d(loglog n), we deduce

    r <<_d H y^(d+1) log n (loglog n)^2.                (14)

The multiplicatively dependent root bound r<<ell^2 log n from Section 2 is stronger than (14); the latter also dominates the trivial large-H estimate. If no prime ell<=y is a unit for V, any proposed violation of (14) still satisfies r≫Hy, so every strict-minimum valuation and common-K step in Section 3 is valid verbatim. The new lcm bound L(y)>2n from (12) gives the same contradiction to (7).

Substituting this y into (14) establishes (8). It is a strictly stronger unconditional polylogarithmic exponent cap for all moving nonconstant bounded-degree rational functions, with no endpoint gate and arbitrary rational base height. It still only constrains that representability family and does not exclude an unrestricted singleton square owner.
