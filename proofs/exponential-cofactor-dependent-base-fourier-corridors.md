# Exponential cofactor corridors at fixed shifted powers via dependent-base mixed Fourier

1 January 2027. Strengthens the fixed-shift polynomial-cofactor list theorem and the [Jacobi Fourier character method](fixed-square-divisor-jacobi-fourier-polynomial-cofactor.md) to genuinely EXPONENTIAL cofactor centers, where the polynomial-size pointwise squarefree-kernel lower bounds give no information. This is a sparse profile exclusion for actual squares, not a generic new-owner rarity theorem and not squarefree infinitude.

Fix coprime integers a>=2,c nonzero, B=a+c!=0. Fix integer t>=2, a residue s (specified below), and polynomial F in Z[T] of degree j0 with 1<=j0<t. Put

    G_s(T)=F(T)+B-F(s),     P(T)=a T^t+c.

Assume G_s does not divide P in Q[T]. Consider prime r≡1 mod t with x=a^((r−1)/t)≡s modr. We require a positive-density bank of these primes; two useful unconditional cases are:
* t=2 and s=+1 or -1 by Euler's criterion. Taken together these banks exhaust odd primes coprime to a. If one sign occurs only finitely (a a perfect square), use the other; otherwise both positive density by the fixed quadratic character.
* Any fixed t>=2 and s=1, restricting to primes splitting completely in Q(ζ_t,a^(1/t)), of positive density by Chebotarev. These have t|r−1 and a^((r−1)/t)=1 modr.

Let b,h>=0 be fixed with 2b+h<1/3. Then on a relative-density-one set of the specified prime bank, no positive actual square divisor z²|N_r=a^r+c can satisfy simultaneously

    1<=|d|<=r^b,    d≡z² modr (signed representative),
    |d m−G_s(x)| <= r^(1+b+h),   m=N_r/z².                    (1)

The inequality concerns an additive polynomial-scale neighborhood of an exponentially large center G_s(a^((r−1)/t)). For private p² owner (p≡1 modr) take d=1, b=0, and any h<1/3. For fixed +3, a=2, t=2, F(T)=k T with any fixed nonzero integer k, G_s=kT+5−k s has no real root in common with positive quadratic 2T²+3, so is not a divisor. Therefore on density-one of ALL prime rows (s separately), cofactor m of any private p² or any composite z²≡1 modr never lies within r^(4/3−epsilon) of

    k·2^((r−1)/2)+5−k s,     s=(2/r) Legendre symbol.

For k>0 this is a mid-exponential cofactor corridor, corresponding to squareowner size near 2^(r/4) rather than only extreme p near 2^(r/2). Such an additive neighborhood is narrow relative to the exponentially wide possible cofactor range; we do NOT claim this excludes generic owners of that scale.

## 1. Actual pairs and j=0 obstruction

As r prime, N_r≡B modr. From d≡z² modr and x≡s, G_s(x)≡B modr, so
    d m=G_s(x)+j r
with integer j. To avoid confusion j0 is degree of F, j is the integer corridor offset. By (1), |j|<=r^(b+h), and on dyad X<r<=2X there are O(X^(2b+h)) signed parameter pairs (d,j), d nonzero. This list is the same for the entire dyad; no dependence on the individual candidate r.

For j=0, actual z²=d P(x)/G_s(x). Divide polynomials P=Q G_s+R in Q[T], deg R<deg G_s. By assumption R nonzero. For sufficiently large x, G_s(x)!=0 and R(x)!=0. There is a fixed integer L clearing the coefficients of Q; hence d Q(x) has denominator dividing L for all integer x,d. The exact square equality forces z²-d Q(x)=d R(x)/G_s(x). Its RHS is nonzero and O(|d|/x)=o(1), indeed <1/L for all large prime r in the dyad since |d| polynomial in r while x grows exponentially. Its LHS is integer multiple of 1/L, contradiction. This disposes of j=0 without using a fixed squarefree-kernel theorem. For G_s actually dividing P there could be genuine factorization patterns, so we do not claim this exclusion.

## 2. Mixed cofactor character for each j!=0

Fix one pair (d,j) with j nonzero. Use variable n=(r−1)/t, in an integer interval of length X/t+O(1) and r=tn+1. Write x=a^n. The actual equation is
    N(n)=a (a^n)^t+c=P(x),    d m=G_s(x)+j(t n+1).
Take test primes q in (Y/2,Y], Y=X^(1/3), excluding primes dividing d j t a c, fixed possible leading coefficients if needed. The pair-specific excluded count O(1) is uniform for polynomial-bounded d,j. Let D_q=ord_q(a)|q−1. Define
    H_q(n)=χ_q(d) χ_q(G_s(a^n)+j(t n+1)) χ_q(P(a^n)).
It is periodic modulo q D_q, and real in {−1,0,1}. For any actual candidate (1), its argument is (d m z)^2 modq and therefore H_q(n)=1 whenever q∤N(n), zero otherwise (q∤d).

As in the earlier fixed prime-row character proof, for all but o(1) relative primes r in the full dyad, only o(K) of the test primes q~Y divide a^r+c: actual q contact gives one r class modulo ord_q(a)>=logq/loga, BT and Markov. For the specified positive-density prime subbank this deletion is still o(relative). It is chosen independently of d,j; pair-specific prime discards are O(1). Thus any good actual candidate has sum_q H_q(n)>=K/2, K~Y/(2logY).

## 3. Complete Fourier bound with conditioned Gauss sum and subgroup mixed Weil

For q fixed and independent coordinates n mod q and n mod D_q, the latter fixes x=a^n modq. Since j t is a q-unit, Fourier transform in the first coordinate of χ_q(j t n+G_s(x)+j) is explicit by affine change of variable:
* At additive frequency 0 the complete sum is exactly zero for each x.
* At frequency ξ!=0 the complete sum is a fixed Gauss factor of magnitude sqrt q times additive phase of the form exp(2πi u G_s(x)/q), times fixed unit constants, where u=±ξ/(j t) modq (the sign depends only on Fourier convention). Constants j in the affine term do not affect magnitude.

Accordingly the complete coefficient of H_q over q D_q, at given pair of frequencies, is zero if its q frequency is zero; otherwise it is a Gauss factor sqrt q times a coefficient over the order period of the function
    T_(q,ξ)(n)=χ_q(P(a^n)) exp(2πi u G_s(a^n)/q).
Every complete coefficient of T over D_q is O_(t,j0)(sqrt q). To justify uniformly despite u,j changing, identify H=<a modq>, extend the order-period Fourier character to a multiplicative character on F_q^*, and average over characters trivial on H. It suffices to bound
    sum_(x∈F_q^*) ψ(x) χ_q(P(x)) exp(2πi u G_s(x)/q)
for arbitrary multiplicative ψ. This is a standard complete mixed Weil character sum with multiplicative conductor bounded just in terms of t, not the order of ψ. Explicitly choose a common generating character ω modulo q; ψ(x)=ω(x^v), χ_q(P(x))=ω(P(x)^((q−1)/2)). The distinct roots/poles of this multiplicative rational function lie at 0, the t distinct nonzero roots of P modulo q (since q∤a c t), and infinity. Their exponents at the P roots are (q−1)/2 not divisible by q−1, so it is not a complete (q−1)-st power and the multiplicative character sheaf is nontrivial regardless of ψ. The additive polynomial G_s has fixed degree j0<q for large q; zero/trivial additive frequency is harmless due nontrivial multiplicative part. The usual mixed Weil bound in terms of number of distinct roots/poles plus fixed additive degree gives O_(t,j0)(sqrt q). Equivalently cite the standard Weil theorem for products of multiplicative characters of fixed-degree polynomials with an additive polynomial twist; the root 0 cannot cancel the distinct roots of P. Averaging over the subgroup annihilator preserves the bound. This is the same type of complete mixed Weil input as the polynomial corridor theorem, with an additional subgroup character.

## 4. Pair completion and density-one conclusion

For distinct q1,q2 in the same dyad (Y/2,Y], each prime is coprime to the other order D_{q_j}|q_j−1 by dyadic parity. Thus the CRT coordinates q1, q2, L=lcm(D_{q1},D_{q2}) are pairwise coprime. For a complete Fourier coefficient of H1 H2 over period q1 q2 L, first sum the independent q1,q2 coordinates conditioned on the common n mod L. If either q frequency zero, coefficient vanishes identically. Otherwise their Gauss factors multiply to magnitude sqrt(q1q2); the remaining order-period functions are T_(q1,ξ1) and T_(q2,ξ2). Each has coefficient O(sqrt q_i) by previous section. Convolution over L has gcd(D1,D2) compatible frequency pairs and prefactor 1/gcd, as in the [Jacobi Fourier proof](fixed-square-divisor-jacobi-fourier-polynomial-cofactor.md), hence product coefficient O(sqrt(q1q2)). Therefore the full complete coefficients are O(q1 q2)=O(Y²), with zero mean exactly. Uniform in the candidate pair and Fourier frequencies. Interval completion over n gives each offdiagonal O(Y² logY), since period<=Y^4. Diagonal O(X). The second moment over n integers in the parameter interval yields O(X/K+Y²logY)=O(X^(2/3)logX) rows with sum_q H_q>=K/2 per pair.

Sum over O(X^(2b+h)) pairs. Strict inequality 2b+h<1/3 gives o(X/logX) candidates even before restricting r=tn+1 to primes in the specified positive-density bank. Add the preliminary relative-o(1) prime correction, and j=0 is impossible for large r. This proves the asserted density-one cofactor profile exclusion. Note the crucial use of prime r only in the modulo-r residue and the preliminary contact correction; the character-sum calculation itself is over all integer n in the interval.

## Scope and possible extensions

Any finite list of fixed polynomial F profiles and finitely many fixed t,s banks may be combined; arbitrary fixed rational exponential scales j0/t in (0,1) are covered on the s=1 positive-density bank. For dyadic t=2 all prime r have s=±1, giving global relative density one. If G_s|P then the j=0 profile requires a separate factorization analysis and is not asserted. The additive corridor width is polynomial and remains tiny relative to an exponential cofactor, so no generic owner rarity follows. See the finite-field mixed character sum estimates in [Iwaniec–Kowalski, Analytic Number Theory, Chapter 11](https://people.math.ethz.ch/~kowalski/ik-ant-exp-sums.pdf) and [Chang, Short character sums for composite moduli](https://math.ucr.edu/~mcc/paper/Char060113.pdf). Standard Weil/character-sum prerequisites explicitly recorded; no GRH, abc, or novelty priority claim.
