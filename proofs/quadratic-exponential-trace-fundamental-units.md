# Eventual fundamental units for quadratic exponential traces

*AI-assisted research proof, 27 December 2026. No priority claim.* Unconditional structural theorem, not a squarefree-infinitude result. The moving field is always the actual maximal-order real quadratic field, including when its defining radicand has large square factors.

## Theorem 1 (exact eventual quadratic trace classification)

Fix an integer (B\ge2), integer (C), and σ in {−1,+1}. For sufficiently large integers (k), put (T=B^k+C), (K_k=\mathbf Q(\sqrt{T^2-4\sigma})), and
[
\eta_k=(T+\sqrt{T^2-4\sigma})/2.
]
The radicand is positive nonsquare for T≥3: for σ=+1 it is strictly between (T−1)² and T², and for σ=−1 strictly between T² and (T+1)². The element η is an algebraic integer of norm σ, since it is the root of the monic polynomial X²−TX+σ. Let ε_k>1 be the positive fundamental unit of the full ring of integers, with ν_k=Nε_k=±1, so η_k=ε_k^ℓ for a unique positive integer ℓ. Then for all sufficiently large k,
[
\ell=\begin{cases}
2,&\sigma=1,\ C\in\{-2,2\},\ B^k\text{ a square},\\
1,&\text{otherwise.}
\end{cases}
]
In the exceptional case the fundamental unit has trace exactly (B^{k/2}) and norm −C/2. In either case the regulator is
[
R_k=\log\epsilon_k=\frac{k\log B+O_{B,C}(B^{-k})}{\ell}.
]
No explicit threshold is claimed.

### Step 1: normalized logarithms bound the index uniformly

Write (R=\log\epsilon\), (h(\epsilon)=R/2) (the two conjugates have magnitudes ε and ε^−1). There is an absolute lower bound (R≥\log((1+\sqrt5)/2)>0): the trace Z=ε+ν ε^−1 is integral and positive; if ν=−1 then Z≥1, and if ν=+1 then Z≥3. Since η+σ/η=T, expansion at infinity gives η=B^k+C+O(B^−k), and thus
[
\Lambda=k\log B-\ell R\ne0,\qquad |\Lambda|\ll_{B,C} B^{-k},\qquad \ell R=k\log B+O_{B,C}(B^{-k}).
]
Nonvanishing follows by taking absolute norms in an equality B^k=ε^ℓ: their norms are B^{2k} and 1 in absolute value. More generally ε and B are multiplicatively independent by this same norm argument.

Use M. Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arith. 133 (2008), 325–348, Corollary 2, p. 328, with m=10, C2=25.2, D=2, α1=ε, α2=B, b1=ℓ, b2=k, log A1=max(R/2,1/2), log A2=log B. These choices meet the height, scaled logarithm and 1/D lower bounds. The real positive version states
[
\log|\Lambda|\ge-25.2\,D^4\max\{\log b'+0.38,10/D,1\}^2\log A_1\log A_2,
\quad b'=\frac{\ell}{D\log A_2}+\frac{k}{D\log A_1}.
]
With R bounded below and ℓR comparable to k, this is
[
\log|\Lambda|\ge -c_B R\max\{1,\log^+(k/R)\}^2
]
for a constant depending only on B (absorbing the comparability constant for sufficiently large k). On the other hand log|Λ|≤−k log B+O_{B,C}(1). Consequently
[
k/R\ll_B \max\{1,\log^+(k/R)\}^2.
]
Since (t/\max(1,\log^+ t)^2\to\infty), k/R is bounded. Thus ℓ is bounded independently of k. This key use of normalized coefficients avoids the extra powers of log k in an unnormalized Matveev estimate.

Source journal page: https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/133/4/82485/linear-forms-in-two-logarithms-and-interpolation-determinants-ii ; DOI 10.4064/aa133-4-3; primary article mirror https://scispace.com/pdf/linear-forms-in-two-logarithms-and-interpolation-23tmjmyto5.pdf (p. 328 = PDF page 4).

### Step 2: a finite fixed bank of trace polynomials

For ν=±1 define monic integer polynomials (F_j(Z;\nu)) by (F_0=2,F_1=Z,F_j=ZF_{j-1}-\nu F_{j-2}). For trace Z=ε+ν ε^−1, induction gives (F_j(Z;\nu)=\epsilon^j+(\nu\epsilon^{-1})^j), and (\operatorname{Tr}\eta=T). Thus
[
F_\ell(Z;\nu)-C=B^k.
]
For j≥2, F_j is monic degree j with coefficient of Z^{j−1} zero and coefficient of Z^{j−2} equal −jν, as follows directly from recurrence (including j=2 as base). For any fixed j≥3 and ν, the polynomial F_j(Z;ν)−C has at least two distinct complex roots: a monic single-root polynomial (Z−a)^j with vanishing next coefficient would have a=0, contradicting the next coefficient −jν. For j=2 it has two distinct roots unless C=−2ν, since F_2−C=Z²−(2ν+C).

The standard two-variable S-unit equation finiteness gives that for any such fixed monic polynomial f with at least two distinct roots, the equation f(Z)=B^k has finitely many integer Z and nonnegative k. Indeed choose its splitting field L and distinct roots α,β, both algebraic integers. Outside the fixed primes over B, every root factor Z−γ has nonnegative local valuation, and their product with multiplicities equals B^k, so each has valuation zero. Adjoin to the finite set S the primes dividing β−α and the archimedean places. Then
[
U=\frac{Z-\alpha}{\beta-\alpha},\qquad V=\frac{\beta-Z}{\beta-\alpha}
]
are nonzero S-units with U+V=1. The usual S-unit theorem yields finitely many pairs, hence finitely many Z, and k is unique for each Z since B>1. Reference: J.-H. Evertse, *On sums of S-units and linear recurrences*, Compositio Math. 53 (1984), 225–244, https://www.numdam.org/item/CM_1984__53_2_225_0.pdf .

By Step 1 only a finite number of fixed j need consideration, so every ℓ≥3 and every ℓ=2 with C≠−2ν is excluded eventually. If ℓ=2, then σ=ν²=+1 and necessarily C=−2ν and Z²=B^k; this is exactly the listed potential exception. Conversely in that listed case define (X=\sqrt{B^k}\in\mathbf Z), ν=−C/2, and δ=(X+√(X²−4ν))/2. For large k the radicand is positive nonsquare by the same consecutive-square check. This is an integral quadratic unit, δ>1, and trace of δ² is X²−2ν=T, norm+1. Thus δ²=η (the larger root of the same monic quadratic); δ belongs to K since δ=(η+ν)/X, or equally since Q(δ²)⊂Q(δ) and both have degree 2. Consequently ℓ≥2 and even; the prior exclusion of ℓ≥3 forces ℓ=2, δ=ε. This proves the theorem.

## Corollary 2 (actual individual dyadic Aurifeuillian kernels)

For odd m≥7 put k=(m+1)/2, u=2^k, A±=2^m+1±u=((u±1)²+1)/2. Write A±=d± z±² with squarefree d± odd. The norm−1 integral unit
[
\eta_\pm=(u\pm1)+z_\pm\sqrt{2d_\pm}
]
has trace 2^{k+1}±2, so apply Theorem 1 with B=2, C=±2, σ=−1, index k+1. For all sufficiently large m, η± is exactly the fundamental unit of Q(√(2d±)), regardless of whether A± has any prime-square divisors, and
[
R_\pm=(k+1)\log2+O(2^{-k})
]
holds for each sign separately. Even the bounded-index inequality holds for all m≥7 after reducing the absolute constant. This statement does not require the actual square owner to be primitive or unique, and is not assuming squarefreeness.

The discriminant is 8d± (d± odd squarefree). The ordinary real quadratic class-number formula gives (2hR=\sqrt{8d}L(1,\chi_{8d})), and (L(1,\chi)\ll\log(8d)) by splitting the series at the conductor, using harmonic sum plus bounded-period partial sums for the tail. Since (h≥1) and (R\gg k),
[
\sqrt{d_\pm}\log(2d_\pm)\gg k,\qquad d_\pm\gg\frac{k^2}{(\log k)^2}.
]
For the latter, d≥k² is immediate; otherwise log(2d)≪log k. Furthermore for a real quadratic field of positive discriminant with a negative-norm unit, narrow and ordinary class groups agree. Genus theory gives 2-rank t−1 when t denotes the number of distinct prime divisors of the discriminant. Here t=1+ω(d). Therefore (2^{\omega(d)}\mid h), giving stronger individual inequality
[
\sqrt{d_\pm}\log(2d_\pm)\gg k\,2^{\omega(d_\pm)}.
]
In particular every actual square owner p in a limb A± obeys (p^2\le A_\pm/d_\pm), hence (p\ll\sqrt{A_\pm}\log k/k). This follows because dividing by p² preserves the squarefree kernel. This upper tail restriction is polynomially stronger than trivial p≤√A±, but polynomial-size owners are not excluded.

For prime m=r>5, the two limbs partition actual native factors at rank 4r up to the seed factor 5, and prior exact seed-five limb classification already forces an odd-depth native factor in both limbs (see [the exact partition note](fermat-seed-five-exact-aurifeuille-partition.md)). The bound here further implies that a limb with exactly one odd-depth native prime q (possibly together with seed 5) must have (q\gg r²/(\log r)^2). If the W2 singleton owner is in either limb, that restriction still permits it to coexist with one or more large ordinary native factors. No squarefree-infinitude conclusion for fixed 2^n+1 is claimed.

Finally all sufficiently late pairs (k,sign) give distinct individual quadratic fields: if a field repeats, its unique positive fundamental unit must have identical trace 2^{k+1}±2. The two traces for each k are distinct, and the ranges are strictly ordered and disjoint for k≥3. Thus each individual moving squareclass d± occurs only finitely often (indeed at most once in the tail).
