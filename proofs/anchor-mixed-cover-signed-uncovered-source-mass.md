# Archimedean and joint p-adic mass of each sign of an actual mixed-cover remainder

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

This is an unconditional **logarithmic height** consequence of the exact all-order anchor logarithm differences. It strengthens the previous existence of an uncovered actual period layer to a lower bound on the positive and negative signed prime-factor masses after cancellation. It applies to arbitrary actual shifted dyadic rows and their genuine prime-power layers, and specializes to native primes under the hypothetical all-good shift premise. No sparsity, ERH or abc assumption is used. It does not bound the unrestricted bank from above.

## 1. Actual anchor and rational mixed product

Fix any nonzero odd signed integer c, and choose a positive anchor r with A=2^r+c>1. Take L divisible by ord_{q^{v_q(A)+1}}(2) for every q|A, and write
\[
 G=2^L,\quad C=2^r/A>0,\quad R(t)=(2^{r+Lt}+c)/A.
\]
Then every R(t), t≥0, is an actual positive integer coprime to A, with R(0)=1. This is the setup of [the unconditional supported-layer extension](anchor-all-order-mixed-difference-supported-layer-extension.md). At every actual anchor prime p|A, set I_p=v_p(A), V_p=v_p(G-1)≥I_p+1, h_p=V_p-I_p≥1; p is odd.

Choose any integer number of axes d≥2, positive integer increments H_1,…,H_d (not necessarily distinct), and start t_0≥0. For S⊆{1,…,d}, let t_S=t_0+Σ_{j∈S}H_j. Define the positive rational mixed product
\[
 U=\prod_{S\subseteq\{1,\ldots,d\}}
 R(t_S)^{(-1)^{d-|S|}}=N/D
\tag{1}
\]
with N,D coprime positive integers. Repeated physical corners retain all their signed multiplicities. The letters N,D in this note denote the reduced numerator and denominator, not the length of a parameter window.

At each anchor prime p, every R(t) is a principal p-adic unit because R(t)−1=C(G^t−1) has p-adic valuation at least h_p for t≥0 (with equality interpreted as infinite at t=0 if R=1). Thus U is a principal unit at p, N,D are p-units, and
\[
 \log_p(U^{p-1})=\Delta_{H_1}\cdots\Delta_{H_d}f_p(t_0),
 \qquad f_p(t)=\log_p(R(t)^{p-1}).
\]
The exact all-order anchor theorem and its arbitrary-depth extension give
\[
 \boxed{v_p(U-1)=K_p:=d h_p+\sum_{j=1}^d v_p(H_j)+v_p((d-1)!).}
\tag{2}
\]
The equality of valuations follows because the odd-prime principal-unit logarithm preserves positive valuations and multiplication by p−1 is a p-unit. In particular U≠1, since there is at least one anchor prime and K_p is finite. Moreover v_p(N−D)=K_p exactly.

## 2. Uniform Archimedean closeness of the mixed product

Let u=c/2^r, a fixed nonzero real number of either sign. For sufficiently large t_0 (depending only on c,r,L), so |u|G^{-t_0}≤1/2, every corner permits the convergent real logarithm expansion
\[
 \log R(t)=\log C+t\log G+\log(1+uG^{-t}).
\]
All logs of positive reals use natural logarithms here. A product of d≥2 finite differences kills the constant and the affine-linear term, even when some H_j coincide. Expanding the remaining logarithm yields the exact convergent series
\[
 \log U=\sum_{\nu\ge1}\frac{(-1)^{\nu-1}u^\nu G^{-\nu t_0}}{\nu}
 \prod_{j=1}^d (G^{-\nu H_j}-1).
\tag{3}
\]
For every ν≥1 and every positive H_j, |G^{-ν H_j}−1|≤1. Hence
\[
 |\log U|\le\sum_{\nu\ge1}\frac{|u|^\nu G^{-\nu t_0}}{\nu}
 \le2|u|G^{-t_0}.
\tag{4}
\]
Crucially this bound is **uniform in d and in all the increments**, with no factor 2^d. Thus, enlarging the fixed lower cutoff on t_0 so the right side is at most 1/2, both |U−1| and |U^{-1}−1| are at most 4|u|G^{-t_0}. It follows that
\[
 |N-D|\le 4|u|G^{-t_0}\min(N,D).
\tag{5}
\]

The estimate has the expected first-order magnitude when the steps are large. More precisely set P=∏_{j=1}^d (1−G^{-H_j})>0. The first term of (3) is (-1)^d u G^{-t_0}P, and the sum of all ν≥2 terms has absolute value O_u(G^{-2t_0}) uniformly in d and steps. If the sum Σ_j G^{-H_j} remains bounded, then P has a positive lower bound (depending only on that bound and G), since -log(1−x)≤x/(1−G^{-1}) for x≤G^{-1}. In that range
\[
 \log U=(-1)^d uG^{-t_0}P\,(1+O(G^{-t_0})),
\tag{6}
\]
with a uniform relative error under the given bound on the step sum. If Σ_jG^{-H_j} tends to zero, P tends to one, so log U is asymptotic to (-1)^d uG^{-t_0}. For instance large increments relative to log_G d ensure this. Thus the exponent t_0 in (4) is genuinely sharp for such covers; increasing already-large steps cannot improve it. If the step sum is unbounded we make no uniform relative-leading-term assertion; the absolute estimate (4) remains valid.

## 3. Joint valuation plus Archimedean mass bound

Let S be any nonempty set of distinct anchor primes. Since N−D is a nonzero integer and (2) gives its exact valuation at each of these primes,
\[
 |N-D|\ge\prod_{p\in S}p^{K_p}.
\]
Combine with (5) to obtain the exact lower bound
\[
 \boxed{\displaystyle
 \min(\log N,\log D)\ge t_0\log G+\sum_{p\in S}K_p\log p-\log(4|u|).}
\tag{7}
\]
The additive constant can of course be weakened to a nonnegative O_{c,r}(1) loss. It is independent of d and the increments. Every anchor prime is odd; at least one exists since A>1. The formula holds unconditionally at arbitrary anchor depths; if desired take all anchor primes in S.

In the hypothetical eventually squarefree case all anchor valuations I_p are one, in particular Σ_{p|A}h_p log p≥log A. With S all anchor primes (7) then includes the term d log A in addition to t_0 log G, plus Σ_{i,p}v_p(H_i)log p and Σ_pv_p((d−1)!)log p. For arbitrary depths it includes at least d log rad(A), as h_p≥1. These are quantitative mass additions, not separate estimates for ordinary primes.

## 4. Identification with genuine uncovered layer source masses

For every actual outside prime-power layer (q,b), q∤A, occurring in at least one corner, let e_{q,b}=ord_{q^b}(G) be its true compressed period, and define its signed occupation
\[
 \epsilon_{q,b}=\sum_{S\subseteq\{1,\ldots,d\}}
 (-1)^{d-|S|}\,1_{q^b\mid R(t_S)}\in\mathbb Z.
\]
Exactly as in the supported-layer theorem, this is the mixed finite difference of a single residue-class indicator modulo e_{q,b}. If e_{q,b}|H_j for any j, then ε_{q,b}=0, because that indicator is invariant under H_j and the differences commute. There is no assumption of distinct actual primes, orders or corner rows.

Let ν_q=Σ_b ε_{q,b}, summing over the finitely many actual layers of q in the corner set. The genuine factorization of (1) gives U=∏_q q^{ν_q}. Its reduced numerator and denominator are therefore exactly
\[
 N=\prod_q q^{\max(\nu_q,0)},\qquad
 D=\prod_q q^{\max(-\nu_q,0)}.
\]
Define B=t_0 log G+Σ_{p∈S}K_p log p−log(4|u|). Equation (7) proves the net signed source-mass inequalities
\[
 \boxed{\displaystyle
 \sum_q\max(\nu_q,0)\log q\ge B,\qquad
 \sum_q\max(-\nu_q,0)\log q\ge B.}
\tag{8}
\]
Only actual **uncovered** layers, those with e_{q,b} dividing none of H_1,…,H_d, can contribute to the net sums. In particular the sums of positive ε_{q,b} weighted by log q over such layers, and of their negative counterparts with absolute values, are each at least B even before cancellation between layers at the same q. This follows from max(Σ_b ε_{q,b},0)≤Σ_b max(ε_{q,b},0) and the corresponding negative inequality.

Under hypothetical eventual squarefreeness, all outsider factors are native of depth one, so the net exponents are just the signed occupations of the genuine native prime phases. Under the finite-unbounded-contact hypothesis with frozen exceptional primes, each tame phase has its genuine constant depth and the exponent is that depth times the signed occupation. The general statement already holds at every depth without either assumption.

Thus any collection of cover steps purporting to eliminate all but a low-total-height subset of the real period bank must leave **both signs** of residual actual factor mass at least essentially one full parameter-row height, plus the exact joint local depth. This is stronger than finding one uncovered source, and remains valid for growing numbers of axes. Conversely it gives only a lower bound: high private source factors in the uncovered part can supply these masses. Also, not every uncovered factor in (8) must be p-adically active at the precision K_p+1; the previous cover theorem guarantees an active uncovered layer somewhere, whereas the present two-sided mass restriction concerns the whole uncovered signed bank. Neither statement proves an all-good contradiction or fixed-shift squarefree infinitude.

## 5. Essential strengthening: the base-prime valuation doubles the row-height term

For the odd signed dyadic shift in this note, the rational product U also has an exact large valuation at 2, which is distinct from all odd anchor-prime valuations. For t_0 with m=r+L t_0≥2,
\[
 \boxed{v_2(U-1)=m=r+L t_0.}
\tag{9}
\]
Indeed write R(t)=(c/A)(1+(2^r/c)G^t). The odd rational constant c/A cancels in the mixed product because the signed corner multiplicities sum to zero. Each remaining factor is a 2-adic principal unit in 1+4Z_2 at every corner. Use the convergent 2-adic logarithm of their product. Its exact mixed series is
\[
 \log_2^{\mathrm{pad}} U=
 \sum_{\nu\ge1}\frac{(-1)^{\nu-1}(2^r/c)^\nu G^{\nu t_0}}{\nu}
 \prod_{j=1}^d(G^{\nu H_j}-1),
\]
where the superscript pad distinguishes the 2-adic logarithm from a real base-two log. Every factor G^{ν H_j}−1 is odd, since G is a positive power of 2 and all H_j≥1. The ν=1 term has valuation exactly m. Every term ν≥2 has valuation νm−v_2(ν)>m when m≥2, and these valuations tend to infinity. Hence the whole logarithm has valuation m; the logarithm preserves valuations on 1+4Z_2. This proves (9), uniformly in d and the increments. In particular this also proves U≠1 independently of the odd anchor depth.

The reduced N,D are odd because all actual R(t) are odd. Thus v_2(N−D)=m. Combining (9) with (2) at odd anchor primes, the nonzero integer N−D is now divisible by
\[
 2^{r+Lt_0}\prod_{p\in S}p^{K_p}.
\]
Using the same Archimedean difference upper bound (5), we get the **stronger joint height** inequality
\[
 \boxed{\displaystyle
 \min(\log N,\log D)\ge
 2t_0\log G+r\log 2+\sum_{p\in S}K_p\log p-\log(4|u|).}
\tag{10}
\]
This replaces the one-row bound (7) by **two full row heights** plus the exact odd-anchor depth. Here r log 2 is constant because r is the fixed original anchor. The net signed uncovered layer masses in (8) consequently satisfy this stronger common lower bound, with the same exact identification of the reduced numerator and denominator.

For d=2 the bound is especially tight in the start index. The product on the positive side is P_+=R(t_0)R(t_0+H_1+H_2) and on the negative side is P_-=R(t_0+H_1)R(t_0+H_2). Both have log height 2t_0 log G+(H_1+H_2)log G+2log C+O_{c,r}(G^{-t_0}), uniformly in the two positive steps. Thus (10) shows that cancelling these two products to lowest terms removes log mass bounded independently of t_0 by a quantity on the step scale, not the row scale.

There is also an exact d=2 identity, obtained by multiplying the two affine expressions:
\[
 P_+-P_-=C(1-C)G^{t_0}(G^{H_1}-1)(G^{H_2}-1).
\tag{11}
\]
This is a nonzero integer of signed value as displayed. With g=gcd(P_+,P_-), one has N−D=(P_+−P_-)/g. The integer g is coprime to 2A, because all R(t) are coprime to 2A. Consequently (2), (9), and (11) give the explicit overlap bound
\[
 g\le\frac{|c|}{A^2}
 \frac{(G^{H_1}-1)(G^{H_2}-1)}{\prod_{p\in S}p^{K_p}}.
\tag{12}
\]
No asymptotic cutoff in t_0 is needed for (11); for using (9) in (12) we keep m≥2 (the exact valuation at 2 also follows immediately from (11)). Take S to be all anchor primes for the maximal displayed cancellation correction. This agrees with the near-total-sign consequence of (10).

At d=2 the relation to uncovered layers is particularly transparent. If an actual supported layer occurs on both signs of the corner square, the difference of those two parameter indices is H_1 or H_2 up to sign, because the positive corners have offsets 0,H_1+H_2 and the negative corners H_1,H_2. Hence its period divides one of the two steps. Conversely a layer with period dividing H_i pairs across that axis, with equal numbers of occurrences on the two signs. Every uncovered layer that occurs therefore appears on only one sign. Moreover distinct uncovered depths of the same prime cannot appear on opposite signs: the lower depth would then occur at both corners by nesting and hence be covered. Thus at d=2 the uncancelled layer masses on the two signs equal log N and log D exactly, not merely dominate them.

For completeness, the argument of (9) is not peculiar to base 2. With arbitrary fixed a≥2 and gcd(a,c)=1, use the analogous anchor R(t)=(a^{r+Lt}+c)/A and G=a^L. For each prime ℓ|a, the base-adic first term has exact valuation (r+Lt_0)v_ℓ(a), since G^{νH_j}-1 is an ℓ-unit. For all sufficiently large t_0 this dominates ν≥2, with the principal-unit logarithm valid also at ℓ=2. Thus a^{r+Lt_0} divides N−D, and whenever the exact odd-anchor hypotheses hold the same additional base contribution combines with the real Archimedean bound. The dyadic formulation above already supplies the required two-row source-mass theorem without introducing a new base.

Even the strengthened two-row mass is not an unrestricted contradiction: a high-private-factor bank may leave essentially all mass in both signs. The exact new obstruction is to covers with only a low-height uncovered remainder, particularly at d=2 where almost all of each sign's logarithmic product must survive.
