# Eventual fundamental units for quadratic exponential traces

*AI-assisted research proof, 27 December 2026. No priority claim.* Unconditional structural theorem, not a squarefree-infinitude result. The moving field is always the actual maximal-order real quadratic field, including when its defining radicand has large square factors.

## Theorem 1 (exact eventual quadratic trace classification)

Fix an integer $B\ge2$, integer (C), and σ in {−1,+1}. For sufficiently large integers (k), put $T=B^k+C$, $K_k=\mathbf Q(\sqrt{T^2-4\sigma})$, and
$$
\eta_k=(T+\sqrt{T^2-4\sigma})/2.
$$
The radicand is positive nonsquare for T≥3: for σ=+1 it is strictly between (T−1)² and T², and for σ=−1 strictly between T² and (T+1)². The element η is an algebraic integer of norm σ, since it is the root of the monic polynomial X²−TX+σ. Let ε_k>1 be the positive fundamental unit of the full ring of integers, with ν_k=Nε_k=±1, so η_k=ε_k^ℓ for a unique positive integer ℓ. Then for all sufficiently large k,
$$
\ell=\begin{cases}
2,&\sigma=1,\ C\in\{-2,2\},\ B^k\text{ a square},\\
1,&\text{otherwise.}
\end{cases}
$$
In the exceptional case the fundamental unit has trace exactly $B^{k/2}$ and norm −C/2. In either case the regulator is
$$
R_k=\log\epsilon_k=\frac{k\log B+O_{B,C}(B^{-k})}{\ell}.
$$
No explicit threshold is claimed.

### Step 1: normalized logarithms bound the index uniformly

Write $R=\log\epsilon$, $h(\epsilon)=R/2$ (the two conjugates have magnitudes ε and ε^−1). There is an absolute lower bound $R≥\log((1+\sqrt5)/2)>0$: the trace Z=ε+ν ε^−1 is integral and positive; if ν=−1 then Z≥1, and if ν=+1 then Z≥3. Since η+σ/η=T, expansion at infinity gives η=B^k+C+O(B^−k), and thus
$$
\Lambda=k\log B-\ell R\ne0,\qquad |\Lambda|\ll_{B,C} B^{-k},\qquad \ell R=k\log B+O_{B,C}(B^{-k}).
$$
Nonvanishing follows by taking absolute norms in an equality B^k=ε^ℓ: their norms are B^{2k} and 1 in absolute value. More generally ε and B are multiplicatively independent by this same norm argument.

Use M. Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arith. 133 (2008), 325–348, Corollary 2, p. 328, with m=10, C2=25.2, D=2, α1=ε, α2=B, b1=ℓ, b2=k, log A1=max(R/2,1/2), log A2=log B. These choices meet the height, scaled logarithm and 1/D lower bounds. The real positive version states
$$
\log|\Lambda|\ge-25.2\,D^4\max\{\log b'+0.38,10/D,1\}^2\log A_1\log A_2,
\quad b'=\frac{\ell}{D\log A_2}+\frac{k}{D\log A_1}.
$$
With R bounded below and ℓR comparable to k, this is
$$
\log|\Lambda|\ge -c_B R\max\{1,\log^+(k/R)\}^2
$$
for a constant depending only on B (absorbing the comparability constant for sufficiently large k). On the other hand log|Λ|≤−k log B+O_{B,C}(1). Consequently
$$
k/R\ll_B \max\{1,\log^+(k/R)\}^2.
$$
Since $t/\max(1,\log^+ t)^2\to\infty$, k/R is bounded. Thus ℓ is bounded independently of k. This key use of normalized coefficients avoids the extra powers of log k in an unnormalized Matveev estimate.

Source journal page: https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/133/4/82485/linear-forms-in-two-logarithms-and-interpolation-determinants-ii ; DOI 10.4064/aa133-4-3; primary article mirror https://scispace.com/pdf/linear-forms-in-two-logarithms-and-interpolation-23tmjmyto5.pdf $p. 328 = PDF page 4$.

### Step 2: a finite fixed bank of trace polynomials

For ν=±1 define monic integer polynomials $F_j(Z;\nu)$ by $F_0=2,F_1=Z,F_j=ZF_{j-1}-\nu F_{j-2}$. For trace Z=ε+ν ε^−1, induction gives $F_j(Z;\nu)=\epsilon^j+(\nu\epsilon^{-1})^j$, and $\operatorname{Tr}\eta=T$. Thus
$$
F_\ell(Z;\nu)-C=B^k.
$$
For j≥2, F_j is monic degree j with coefficient of Z^{j−1} zero and coefficient of Z^{j−2} equal −jν, as follows directly from recurrence (including j=2 as base). For any fixed j≥3 and ν, the polynomial F_j(Z;ν)−C has at least two distinct complex roots: a monic single-root polynomial (Z−a)^j with vanishing next coefficient would have a=0, contradicting the next coefficient −jν. For j=2 it has two distinct roots unless C=−2ν, since F_2−C=Z²−(2ν+C).

The standard two-variable S-unit equation finiteness gives that for any such fixed monic polynomial f with at least two distinct roots, the equation f(Z)=B^k has finitely many integer Z and nonnegative k. Indeed choose its splitting field L and distinct roots α,β, both algebraic integers. Outside the fixed primes over B, every root factor Z−γ has nonnegative local valuation, and their product with multiplicities equals B^k, so each has valuation zero. Adjoin to the finite set S the primes dividing β−α and the archimedean places. Then
$$
U=\frac{Z-\alpha}{\beta-\alpha},\qquad V=\frac{\beta-Z}{\beta-\alpha}
$$
are nonzero S-units with U+V=1. The usual S-unit theorem yields finitely many pairs, hence finitely many Z, and k is unique for each Z since B>1. Reference: J.-H. Evertse, *On sums of S-units and linear recurrences*, Compositio Math. 53 (1984), 225–244, https://www.numdam.org/item/CM_1984__53_2_225_0.pdf .

By Step 1 only a finite number of fixed j need consideration, so every ℓ≥3 and every ℓ=2 with C≠−2ν is excluded eventually. If ℓ=2, then σ=ν²=+1 and necessarily C=−2ν and Z²=B^k; this is exactly the listed potential exception. Conversely in that listed case define $X=\sqrt{B^k}\in\mathbf Z$, ν=−C/2, and δ=(X+√(X²−4ν))/2. For large k the radicand is positive nonsquare by the same consecutive-square check. This is an integral quadratic unit, δ>1, and trace of δ² is X²−2ν=T, norm+1. Thus δ²=η (the larger root of the same monic quadratic); δ belongs to K since δ=(η+ν)/X, or equally since Q(δ²)⊂Q(δ) and both have degree 2. Consequently ℓ≥2 and even; the prior exclusion of ℓ≥3 forces ℓ=2, δ=ε. This proves the theorem.

## Corollary 2 (actual individual dyadic Aurifeuillian kernels)

For odd m≥7 put k=(m+1)/2, u=2^k, A±=2^m+1±u=((u±1)²+1)/2. Write A±=d± z±² with squarefree d± odd. The norm−1 integral unit
$$
\eta_\pm=(u\pm1)+z_\pm\sqrt{2d_\pm}
$$
has trace 2^{k+1}±2, so apply Theorem 1 with B=2, C=±2, σ=−1, index k+1. For all sufficiently large m, η± is exactly the fundamental unit of Q(√(2d±)), regardless of whether A± has any prime-square divisors, and
$$
R_\pm=(k+1)\log2+O(2^{-k})
$$
holds for each sign separately. Even the bounded-index inequality holds for all m≥7 after reducing the absolute constant. This statement does not require the actual square owner to be primitive or unique, and is not assuming squarefreeness.

The discriminant is 8d± (d± odd squarefree). The ordinary real quadratic class-number formula gives $2hR=\sqrt{8d}L(1,\chi_{8d})$, and $L(1,\chi)\ll\log(8d)$ by splitting the series at the conductor, using harmonic sum plus bounded-period partial sums for the tail. Since $h≥1$ and $R\gg k$,
$$
\sqrt{d_\pm}\log(2d_\pm)\gg k,\qquad d_\pm\gg\frac{k^2}{(\log k)^2}.
$$
For the latter, d≥k² is immediate; otherwise log(2d)≪log k. Furthermore for a real quadratic field of positive discriminant with a negative-norm unit, narrow and ordinary class groups agree. Genus theory gives 2-rank t−1 when t denotes the number of distinct prime divisors of the discriminant. Here t=1+ω(d). Therefore $2^{\omega(d)}\mid h$, giving stronger individual inequality
$$
\sqrt{d_\pm}\log(2d_\pm)\gg k\,2^{\omega(d_\pm)}.
$$
In particular every actual square owner p in a limb A± obeys $p^2\le A_\pm/d_\pm$, hence $p\ll\sqrt{A_\pm}\log k/k$. This follows because dividing by p² preserves the squarefree kernel. This upper tail restriction is polynomially stronger than trivial p≤√A±, but polynomial-size owners are not excluded.

For prime m=r>5, the two limbs partition actual native factors at rank 4r up to the seed factor 5, and prior exact seed-five limb classification already forces an odd-depth native factor in both limbs (see [the exact partition note](fermat-seed-five-exact-aurifeuille-partition.md)). The bound here further implies that a limb with exactly one odd-depth native prime q (possibly together with seed 5) must have $q\gg r²/(\log r)^2$. If the W2 singleton owner is in either limb, that restriction still permits it to coexist with one or more large ordinary native factors. No squarefree-infinitude conclusion for fixed 2^n+1 is claimed.

Finally all sufficiently late pairs (k,sign) give distinct individual quadratic fields: if a field repeats, its unique positive fundamental unit must have identical trace 2^{k+1}±2. The two traces for each k are distinct, and the ranges are strictly ordered and disjoint for k≥3. Thus each individual moving squareclass d± occurs only finitely often (indeed at most once in the tail).

## Appendix: arbitrary integers supported on a fixed finite prime set

Theorem 1 holds more generally with $B^k$ replaced throughout by any positive integer M all of whose prime factors lie in a fixed finite set S, as M tends to infinity. The index is eventually 1, except precisely when σ=+1, C=±2 and M is a square, in which case it is 2 and the fundamental unit has trace √M and norm −C/2. In particular the regulator is $(\log M+O_C(1/M))/\ell$.

Only the normalized logarithm estimate needs replacing. Write $M=\prod_{i=1}^{s}p_i^{a_i}$ over the fixed distinct primes $p_i\in S$, $a_i\ge0$. In the notation of Theorem 1, η=M+C+O(1/M) and $\ell R=\log M+O_C(1/M)$. Use the nonzero real form
$$
\Lambda=\sum_{i=1}^s a_i\log p_i-\ell\log\epsilon
$$
(nonvanishing by absolute norms as before). Apply E. M. Matveev, *An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II*, Izvestiya Mathematics 64 (2000), 1217–1269, [DOI 10.1070/IM2000v064n06ABEH000314](https://doi.org/10.1070/IM2000v064n06ABEH000314), Eq. (1.3), p. 1218, and Corollary 2.3, p. 1219 ([primary PDF](https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf)). This form of the theorem uses (D) for the number field degree, (n) for the number of logarithms, $A_i\ge\max(D h(\alpha_i),|\log\alpha_i|,0.16)$, and normalized coefficient $B'=\max(1,\max_i |b_i|A_i/A_n)$. It states for nonzero Λ
$$
\log|\Lambda|>- C_1(n) D^2\left(\prod_{i=1}^n A_i\right)\log(eD)\log(eB'),
$$
where in the real case $C_1(n)=\min\{(en/2)30^{n+3}n^{3.5},2^{6n+20}\}$. No strong multiplicative independence is required for this corollary; ordinary multiplicative independence nevertheless holds here by absolute norms followed by unique factorization of rational primes.

Take $n=s+1,D=2$, $A_i=2\log p_i$ for i≤s, $A_n=R$ for the final algebraic number ε. The units have height R/2 and R≥log((1+√5)/2)>0. Then $a_i A_i\le2\log M$, and ℓ is asymptotic to log M/R, so
$$
B'\ll \max(1,\log M/R), \qquad \prod_{i=1}^n A_i\ll_S R.
$$
Combined with $|\Lambda|\ll_C M^{-1}$, the lower bound gives $(\log M)/R\ll_S\log(e\max(1,\log M/R))$; therefore this ratio, and hence ℓ, is bounded. The case with some $a_i=0$ may also be treated by omitting those terms, taking a maximum over the finitely many subsets of S.

Step 2 works unchanged with $F_\ell(Z;\nu)-C=M$: outside the same fixed set of rational primes S all prime-ideal valuations of the factors vanish, and the two distinct roots give the same finite S-unit equation. A finite number of integer Z determines a finite number of M, now uniquely determined by $F_\ell(Z;\nu)-C$. Thus all ℓ≥3, as well as ℓ=2 outside its stated exception, are excluded for all sufficiently large M. The converse exceptional construction uses the same integral trace √M, with no need for M to be a power of a single base. This proves the stronger theorem.
