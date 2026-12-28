# Quadratic primitive odd kernels on separated mixed-prime Fermat layers

AI-assisted research, 28 December 2026. Actual even-depth prime-factor upper-tail bound, not a proof of squarefree infinitude.

## Theorem

There are effective absolute constants C,c>0 such that, for any odd primes r<u with u≥Cr, any s≥0 and j,k≥1, put

    A=2^s r^j u^k,  B=A/(ru),
    M=Φ_(2A)(2)
      = (2^A+1)(2^B+1)/[(2^(A/r)+1)(2^(A/u)+1)],
    D=∏_(q: v_q(M) odd) q.

Then D≥c A². More explicitly, if r≥10000 or B≥10000, u≥10^6 r suffices, and D≥A²/720000². For every actual prime with even exact depth h=v_p(M)≥2, we have p^h≤M/D≪M/A². All estimates in the general theorem are uniform over s,j,k as well as the separated primes.

This gives a mixed-rank extension of the [prime-power primitive Jacobi-correlation estimate](fermat-primitive-odd-kernel-jacobi-correlation.md). We prove it using a discrete separation of the two prime layers rather than requiring an asymptotically large inner layer B.

## 1. Native prime factors and the exact signature

The formula for M follows by Möbius inversion on the odd part of A. If a prime q|M is nonnative, its rank is 2^(s+1) r^a u^b with 0≤a≤j, 0≤b≤k, and at least one inequality strict. When both are strict, the four valuations in the quotient cancel by LTE. When a<j,b=k, the first two factors containing the complete u^k part differ in q-valuation by v_q(r); this could only contribute q=r, which is impossible because ord_r(2) would be divisible by u^k>r−1. When a=j,b<k, the analogous contribution is v_q(u). Thus every nonnative prime is the optional q=u, to exact depth one. Every native q has ord_q(2)=2A and q≥2A+1.

Andrew Granville's [primitive odd-exponent theorem](https://arxiv.org/abs/1212.6306), Theorem 3 for x_m=2^m−1, gives at least one native prime to odd exponent at rank 2A>6, so ord_D(2)=2A. If D<A² then there is at most one native factor in D, and therefore ω(D)≤2; without the exceptional u, ω(D)=1.

For L≥3 let G_L(v)=F_L(v)=sign cos(πv/L). For L=1,2 use G_1=1 and G_2(v)=+1 for v≡1 mod4, −1 for v≡3 mod4, as in the preceding [prime-power note](fermat-primitive-odd-kernel-jacobi-correlation.md). At an integer v odd and prime to L, it equals the product of the two interval signs σ_(2L)(v)σ_L(v). Since 2^L+1=x_(2L)/x_L, the Lenstra–Granville identity, Theorem 4 and Corollary 6 of the cited paper, gives for gcd(m,2A)=1 and v=m^(−1) mod 2A

    Jacobi(x_m,D)=F_A(v) F_(A/r)(v) F_(A/u)(v) G_B(v).

Here A/r=uB and A/u=rB are at least 3. The optional nonnative u causes no issue because gcd(m,2A)=1 ensures x_m is coprime to M.

Choose an odd t prime to 2A (not necessarily prime), and put P_t(X)=1+X+···+X^(t−1). For allowed m, the symbol Jacobi(P_t(2^m),D) equals the product of the signatures at m and tm since x_(tm)/x_m=P_t(2^m). Replace the inverse exponent v by tv; this permutes the units modulo 2A. With g(x)=sign cos πx and f_t(x)=g(x)g(tx) (period one), the restricted sum over odd exponents not divisible by r or u becomes

    S_* = Σ_(v odd mod 2A, r∤v,u∤v) H(v/A) K(v),
    H(x)=f_t(x)f_t(rx),
    K(v)=G_(rB)(v)G_(rB)(tv)G_B(v)G_B(tv).

At an ambiguous boundary assign either sign for averaging; the exact signature never encounters such a boundary. The fast function K has period 2rB, and so does K(v)1_(r∤v) on odd positions.

## 2. A discrete separation lemma

Let μ be the continuous mean of H over a period one, and ν the mean of K(v)1_(r∤v) over the rB odd positions in a fast period. The number of sign intervals of H(v/A) on 0≤v<2A is at most 2(t−1)(r+1)+1: f_t has at most t−1 jumps per period, since the zero of g at a half-integer is also a zero of g(tx), and the signs of both flip together. Assign the product its common limiting value there. Let J denote that interval bound.

On any interval of odd positions, the signed sum of the restricted fast function differs from ν times the number of odd positions by at most 2rB, by removing complete periods and using the one remaining interval. The unrestricted odd sum of H(v/A) differs from Aμ by at most J by interval counting. Finally removing the odd multiples of u costs at most A/u=rB. Thus

    |S_*−A μν| ≤ 2rBJ+J+rB.

This argument does not presume that the two prime layers give independent characters. It only separates two explicitly known periodic step functions.

## 3. Large r or large B

First let r≥10000, and choose t=3 except B=8, where choose t=7. Since u>r, gcd(t,2A)=1. The continuous mean of f_t is μ_t=(-1)^((t−1)/2)/t, from the cosine interval computation in the preceding note. By averaging f_t(rx) on the at most t constant intervals of f_t(x), the mean of H satisfies |μ−μ_t²|≤2(t+2)/r, hence μ≥1/60.

To bound ν, within the fast period use G_(rB)(v)G_(rB)(tv) as slow function and G_B(v)G_B(tv) as fast function of period 2B. Let ν_B denote the mean of the latter over odd positions. If B is a power of two, the means are exactly as in §2 of the preceding [note](fermat-primitive-odd-kernel-jacobi-correlation.md): ν_1=1, ν_2=−1, ν_B=−1/3−8/(3B) for even dyadic exponent s≥2 and t=3, ν_8=−1 with t=7, and ν_B=−1/3+8/(3B) for odd s≥5 and t=3. Otherwise B contains a prime r or u, so B≥10000. In that case t=3, and interval counting gives ν_B=−1/3+O(6/B). Therefore |μ_t ν_B|≥1/12. Summing odd positions over each constant interval of the slow function, subtracting the at most B odd multiples of r, gives

    |ν−μ_tν_B| ≤ [2B(2t+3)+(2t+3)+B]/(rB) ≤ 53/r.

Consequently |ν|≥1/24.

Next suppose r<10000 but B≥10000. Choose t=3 if r>3 and t=5 if r=3. In the preceding [note, §4](fermat-primitive-odd-kernel-jacobi-correlation.md), the continuous mean of H was evaluated exactly. Namely for t=3,

    μ=(r+8)/(9r)  (r≡1 mod6),
    μ=(r−8)/(9r)  (r≡5 mod6),

and for r=3,t=5 it is −1/15, by symmetry with r=5,t=3. In all cases |μ|≥1/33. Here the fast function K is just H(v/(rB)), because B≥10000 and all four G expressions are cosine signs. Counting odd v not divisible by r within each sign interval differs from the expected (1−1/r) times half its length by at most two. With at most 2(t−1)(r+1)+1 intervals on a fast period, this shows

    |ν−(1−1/r)μ|≤40/B.

Therefore |ν|≥1/100.

In either case J≤20r, and the separation lemma gives error at most 40r²B+20r+rB. When u≥10^6 r this is less than A/20000, since A=ruB and B≥1. The main term has absolute value at least A/3300 in both cases. In particular

    |S_*|≥ A/5000.

## 4. The finitely many small inner pairs

It remains to treat r,B<10000 (including B=3). The set of such possible ordered pairs is finite. For each choose a fixed odd integer t≥100r³ with t≡1 mod 2rB. By requiring u sufficiently large, u>t, we ensure gcd(t,2A)=1 (and B carries no factor u). The fast factor K(v)=1 on the permitted residues, by periodicity and the choice of t. Hence its restricted average is ν=1−1/r.

The slow product can be written H(x)=G(x)G(tx), where G(x)=g(x)g(rx). This has period one and mean (-1)^((r−1)/2)/r by the same cosine computation. By averaging G(tx) on the at most r+2 constant intervals of G, we have

    |μ−1/r²| ≤ 2(r+2)/t < 1/(2r²).

Thus μ≥1/(2r²). The separation error is O_{r,B,t}(1) relative to the growing A=ruB: explicitly 2rBJ+J+rB is independent of u. For sufficiently large u, |S_*|≥A/(4r²)(1−1/r). Since the set of r,B is finite, taking the maximum of the effective separation thresholds and the minimum of the positive main constants proves that there exist absolute C_0,c_0>0, and an absolute bound on our chosen t, such that u≥C_0r implies |S_*|≥c_0 A in every case.

## 5. CRT completion

Recall ord_D(2)=2A. The set of odd exponents mod 2A gives the coset 2<4> in (Z/DZ)^×. Those divisible by r give the subcoset 2^r<2^(2r)>; those divisible by u give 2^u<2^(2u)>; those divisible by ru give 2^(ru)<2^(2ru)>. Inclusion-exclusion writes S_* as four complete coset sums with signs +,−,−,+ of the character x↦Jacobi(P_t(x),D).

For each such coset, full-group character orthogonality and CRT, exactly as in §3 of the preceding [note](fermat-primitive-odd-kernel-jacobi-correlation.md), give an absolute bound (t−1)^ω(D)√D by Weil's multiplicative character bound. Indeed every prime q|D is either native q≥2A+1 or the optional u, and we choose u>t. Thus P_t has distinct nonzero roots in the algebraic closure of F_q. The bound is over the entire product group, not independent averaging of its component subgroups.

If D≥A² the conclusion is immediate. Otherwise ω(D)≤2, and

    |S_*| ≤ 4(t−1)^2√D.

For the large r or B regimes, t≤7 and |S_*|≥A/5000; hence √D≥A/720000. For the finitely many small pairs the choice of t is bounded independently of u, so the uniform positive lower bound on |S_*|/A gives D≥cA² with an effective absolute c. Finally p^hD divides M for an actual prime of even depth h, proving the asserted upper-tail exclusion.

Neither a generic singleton even-depth factor nor fixed-shift squarefree infinitude is excluded by the argument. The mixed-prime statement applies to separated layers; no assertion is made when r and u are comparable.

## 6. Any fixed number of sufficiently separated prime layers

For each fixed m≥1, there are effective constants C_m,c_m>0 for which the following holds. Let r_1<...<r_m be odd primes, satisfying

    r_i ≥ C_m ∏_(j<i)(1+r_j)     (1≤i≤m),

where the empty product is one. Put A=2^s∏r_i^j_i for arbitrary s≥0 and j_i≥1, P_i=∏_(j≤i)r_j, P_0=1 and B=A/P_m. Then the odd kernel D of Φ_(2A)(2) again satisfies D≥c_m A². This is uniform in all j_i,s and in all prime choices satisfying the stated separation.

Indeed the Möbius formula now uses all squarefree divisors d|P_m:

    Φ_(2A)(2)=∏_(d|P_m) (2^(A/d)+1)^μ(d).

If q divides this primitive quotient nonnatively, LTE and the cancellation in the Möbius product show that only the q-primary exponent in the rank can be deficient (all other prime exponents must attain their full values), and the surviving exponent of q in the quotient is one. To see this directly, if a prime r_i is deficient in the rank, the terms with d and d r_i both admit q, and their quotient contributes only v_q(r_i); two deficient primes make the double difference vanish. Thus q must be one of the r_i, and only q=r_m is possible, since any smaller q would need an order divisible by r_m. As before Granville ensures a native odd factor. Consequently ord_D(2)=2A and D<A² implies ω(D)≤2.

Choose t=3 except when B=8, where t=7; our large-prime separation ensures all r_i exceed t. The inverse Jacobi signature is now the product over all d|P_m of G_(A/d)(v). The correlation restricted to odd v prime to P_m is the product of the corresponding two signs at v,tv.

For the continuous step-function calculation, define H_i(x)=∏_(d|P_i) f_t(d x) (so H_0=f_t). Write μ_i for its mean in period one, and J_i=(t−1)∏_(j≤i)(1+r_j) for a bound on its number of jumps in that period, because the total over all subsets is (t−1)Σ_(d|P_i)d. The identity H_i(x)=H_(i−1)(x)H_(i−1)(r_i x) and integration on the sign-constant intervals give

    |μ_i−μ_(i−1)^2| ≤ 2(J_(i−1)+1)/r_i.

Since |μ_0|≥1/7, we may set a_0=1/7 and a_i=a_(i−1)^2/2 and choose C_m large enough (depending only on m) to force |μ_i|≥a_i for all i≤m. Indeed the displayed error is at most a fixed multiple of 1/C_m at every stage.

For the discrete step-function calculation put A_i=BP_i and define

    ν_i = (1/A_i) Σ_(v odd mod 2A_i, gcd(v,P_i)=1)
                  ∏_(d|P_i) G_(A_i/d)(v)G_(A_i/d)(tv).

The unrestricted base ν_0 is the mean over B odd positions of G_B(v)G_B(tv). As in §3, |ν_0|≥1/8: B dyadic has the explicit small-period values, while if B is not dyadic it is at least r_1, which we take large, so the interval count is arbitrarily close to μ_0. Assign harmless periodic values to ambiguous signs, which never occur on the exact permitted residues.

Split the divisors of P_i into those not containing r_i and those containing it. The first group consists of the cosine factors H_(i−1)(v/A_i), since A_i/d≥B r_i≥r_i; the second is the previous fast product of period 2A_(i−1), restricted by gcd(v,P_(i−1))=1. The separation lemma, now removing only the additional multiples of r_i, gives

    |ν_i−μ_(i−1)ν_(i−1)| ≤
       [2A_(i−1)(2J_(i−1)+1)+(2J_(i−1)+1)+A_(i−1)]/A_i.

This is O((J_(i−1)+1)/r_i) with absolute constant. Starting from b_0=1/8 and setting b_i=a_(i−1)b_(i−1)/2, enlarge C_m so the errors are at most a_(i−1)b_(i−1)/2. Induction proves |ν_i|≥b_i>0 for all i. In particular the exact restricted character sum on the final layer has magnitude at least b_m A.

Inclusion-exclusion now uses the 2^m cosets 2^d<2^(2d)> for d|P_m, with signs μ(d). Each coset has size A/d. All primes dividing D exceed t (including the only possible nonnative r_m), and the same full-group Weil completion gives

    b_m A ≤ 2^m (t−1)^ω(D) √D.

For D<A², ω(D)≤2, and t≤7. The claimed D≫_m A² follows. Thus for any fixed number of sufficiently lacunary prime layers, every actual even-depth prime factor obeys p^h≪_m M/A². Constants need not be uniform in m, and the separation currently excludes close prime supports. This remains a primitive-quotient upper-tail result, not exclusion of a generic singleton.

## 7. Every fixed odd prime support, with no separation

There is a simpler exact rational-grid argument when the prime support is fixed, which removes the separation assumption entirely in that regime. Let P≥3 be any fixed odd squarefree integer with m distinct prime factors. Put A=BP with B=2^s∏_(r|P)r^(j_r−1), j_r≥1. For all sufficiently large A (threshold depending effectively on P) we have

    D ≫_P A²,

for the odd kernel D of Φ_(2A)(2). In particular the actual even-depth owner bound p^h≪_P M/A² holds on every fixed support, however close its prime factors are. An explicit sufficient threshold and coefficient are given below.

Take t=1+2P, an odd integer prime to 2A. For B≥3, every factor in the signature is a cosine sign, including G_B. Define the period-one step function

    G(x)=∏_(d|P) g(d x),     g(x)=sign cos(πx).

It is period one because the number of factors is 2^m and each odd-frequency cosine sign flips upon translating x by one. All its boundaries lie in the grid k/L, L=2P. Write μ=∫_0^1 G(x) dx. The following exact identity is valid for every such grid step function with values ±1, and t≡1 mod L:

    ∫_0^1 G(x)G(tx) dx = ((t−1)μ²+1)/t ≥ 1/t.

Indeed on a cell I_k=[k/L,(k+1)/L), the substitution y=tx sends the left endpoint to an integer plus k/L and the right endpoint to that point plus (t−1)/L complete periods and one copy of I_k. Therefore

    ∫_(I_k) G(tx) dx = (t−1)μ/(Lt) + t^(-1)∫_(I_k)G(x) dx.

Multiply by the constant value of G on that cell and sum over the L cells. The first term sums to (t−1)μ²/t, while the second is 1/t since G²=1 almost everywhere. This avoids needing to determine whether the original sign mean vanishes.

The exact primitive Jacobi signature and inverse-exponent change of variables show that S_* is the sum of H(v/A)=G(v/A)G(tv/A) on odd v modulo 2A prime to P. On [0,2) the number of sign intervals of H is at most

    J=2(t+1)σ(P)+1,

where σ(P)=∑_(d|P)d, by counting the zero boundaries of each cosine factor. On an interval of length L' in the v-variable, inclusion-exclusion counts the odd integers prime to P with discrepancy at most 2^m from (L'/2)φ(P)/P. It follows that

    |S_*− A(φ(P)/P) ∫_0^1 H(x) dx| ≤ 2^m J.

In particular if B≥3 and A≥2^(m+1) J P t/φ(P), then

    |S_*| ≥ A φ(P)/(2Pt).

As in §6, only the largest support prime can be nonnative, at exact depth one, and D contains a native odd-depth prime by Granville. Thus D<A² implies ω(D)≤2. Complete S_* by the 2^m cosets using the same inclusion-exclusion. All primes q|D satisfy q∤t: the optional nonnative prime divides P and t≡1 mod P, and native q≥2A+1>t. This is enough for Weil since all the nonzero cyclotomic roots of P_t are simple when q∤t; no lower bound q>t is needed. Hence

    |S_*|≤2^m(t−1)^2√D,

and so, including the trivial case D≥A²,

    D ≥ A² φ(P)^2/[4·4^m P² t²(t−1)^4].

This proves the asserted theorem for every fixed support, with no hypotheses on its separation and with a fully specified dependence on P. It also gives an explicit bound for growing P in the corresponding range A≥2^(m+1) J P t/φ(P), though the coefficient then deteriorates. The preceding lacunary-support theorem gives a stronger uniform estimate for those moving supports. Neither result forbids a sole repeated factor outside the excluded upper band.
