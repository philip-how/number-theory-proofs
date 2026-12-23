# The exact primitive sextic unit of an actual +3 row

23 December 2026. *Research note; no priority claim.* This is a relative-unit result for the fixed sequence \(2^N+3\), not an exclusion of arbitrary intermediate square owners.

Let \(F=2^N\), \(S=F+3\), \(t=(S/F)^{1/6}\), and \(L=\mathbb Q(t)\). Its pure cubic and quadratic subfields are \(K_3=\mathbb Q(t^2)\) and \(K_2=\mathbb Q(t^3)\). The primitive positive unit lattice of exact period six has rank one, as in the [primitive regulator decomposition](shifted-power-primitive-kernel-regulators.md); equivalently its logs are orthogonal to the proper-periodic subspaces. Define its actual positive unit
\[
 \delta_6=
 \frac{(t-1)^2(t^2-t+1)}{(t+1)^2(t^2+t+1)}.
\tag{1}
\]
We prove that, for every sufficiently large N, \(\delta_6\) is the exact positive generator less than one of this primitive unit lattice. In the real embedding its logarithm is
\[
 \log(1/\delta_6)=2N\log2+\log48+O(2^{-N}).
\tag{2}
\]
The classical proof has an ineffective threshold; a named effective Subspace theorem makes its power-exclusion step effective, and the [effective cubic fundamental-unit supplement](plus-three-effective-fundamental-cubic-supplement.md) supplies the remaining effective input on cube-free rows or when N is not divisible by 3, and on every sufficiently large row using its explicitly named checked effective rational abc inequality. No conclusion that such rows lack squares is made.

## 1. The actual primitive unit and its conjugates

For large N the ratio \(S/F\) is not a rational qth power for any prime q|6, since F,S are coprime and cannot be positive qth powers at fixed difference 3. Hence L has degree six and its proper pure subfields have degrees two and three.

For divisors f of six put \(t_f=t^{6/f}\), \(\beta_f=F(t_f-1)^f\). These are integral and their only finite ideal support lies over 3: at 2 the negative valuation of t_f cancels the factor F, while outside 2 a zero of t_f−1 must divide \(t_f^f−1=3/F\). At 3 the local valuation of the norm of t_f−1 is one, so it has just one degree-one prime there with valuation one. In the relative field \(K_f/K_{f/3}\) when 3|f, shifting \(T^3-t_{f/3}\) by 1 is Eisenstein at that prime, and \(\beta_f\)'s ideal equals the extension of \(\beta_{f/3}\)'s ideal there. Therefore \(\beta_6\beta_1/(\beta_3\beta_2)\) has trivial finite valuations and is a unit. The elementary binomial factorization simplifies this quotient to (1), positive in the chosen real embedding. Relative norms to both proper pure subfields are ±1 by the paired norm cancellation of the preceding primitive-unit construction. Its log vector is thus in the primitive one-dimensional subspace (the frequencies 1 and 5 in the six embedding coordinates).

Let \(t=1+1/(2F)+O(F^{-2})\). Formula (1) gives \(\delta_6=(48F^2)^{-1}(1+O(F^{-1}))\). Under the other real embedding t↦−t, one has exactly \(\delta_6(-t)=\delta_6(t)^{-1}\). At the nonreal embeddings \(t\mapsto\zeta_6^j t\), j=1,5 the factor \(T^2-T+1\) has a simple zero and all other factors are nonzero at \(\zeta_6^j\), so the image is \(O(F^{-1})\). For j=2,4 the denominator \(T^2+T+1\) instead has a simple zero, all other factors nonzero. If \(\omega=\zeta_6^2\) then
\[
 \delta_6(\omega t)=A_\omega F(1+O(F^{-1})),\qquad
 A_\omega\in\mathbb Q(\omega)^\times,
\]
because of the simple pole and \(t-1\sim(2F)^{-1}\); the other value is the conjugate. Thus its principal argument tends to that of a fixed nonzero algebraic number, up to \(O(F^{-1})\).

Let ε be a positive generator less than one of the primitive unit group and write \(\delta_6=\varepsilon^k\) with k≥1. The prime-independent rank-one logarithm argument from [the rank-one unit supplement](shifted-power-primitive-regulator-rank-one.md) applies here: the norm-element construction differs only by the rational constant F, which cancels in the conjugate ratio. Explicitly the ratio of the primitive conjugate embeddings j=1,5, after a root-of-unity normalization, has exponentially small nonzero difference from 1, by the nonconstant rational function given in that note (or directly by the simple distinct zero/pole orders of the rational expression (1) under the two rotations). The normalized constant is a root of unity of order dividing 12. The unit-circle logarithm bound on the corresponding ratio for ε has height parameter \(O(\log F/k)\), and exponent \(12k\). It yields \(k\ll(1+\log(2+k))^2\), so k is bounded effectively, independently of N.

The signs of the primitive norms of ε are in fact both +1. At the positive real embedding the relative norm to \(K_2\) is the product of ε and a complex conjugate pair, hence positive; since the norm is rational ±1, it equals 1, also at the other embedding of \(K_2\). This forces the opposite real conjugate of ε to be positive. The relative norm to \(K_3\), given at the real embedding by the product of these two real conjugates, is then also +1. Thus \(\varepsilon_3=\varepsilon_0^{-1}\).

## 2. The even-power obstruction comes from the actual cubic unit

If δ6 were a square of a positive primitive unit η (which is forced if k is even), its relative norm to the cubic would be one by the same sign argument. Hence \(\eta+\eta^{-1}\in K_3\), where the relative conjugation sends t to −t. Its square would equal \(\delta_6+\delta_6^{-1}+2\).

Set \(w=t^2\), \(B=t^4+4t^2+1\), \(A=3t(t^2+1)\). Formula (1) is \((B-A)/(B+A)\), and
\[
 B^2-A^2=(t^2-1)(t^6-1)=(w-1)3/F.
\]
Consequently
\[
 \delta_6+\delta_6^{-1}+2
   =\frac{4B^2}{B^2-A^2}
   =\left(\frac{2FB}{3}\right)^2(w^2+w+1).
\]
The actual cubic unit of the [fundamental cubic theorem](plus-three-fundamental-cubic-local-order.md) is \(\delta_3=(F/3)(w-1)^3\), and
\[
 \frac{w^2+w+1}{\delta_3}
      =\left(\frac{3/F}{(w-1)^2}\right)^2.
\]
Thus the cubic element \(w^2+w+1\) has the same square class as δ3. If the sextic square existed then δ3 would be a square in the cubic field, impossible once δ3 is its fundamental unit. This excludes all even k eventually, including k=2.

## 3. S-adic trace approximation eliminates k≥3

Fix k in the bounded list. By the real inverse identity and the conjugate asymptotics of Section 1, the trace \(a=\operatorname{Tr}_{L/\mathbb Q}\varepsilon\in\mathbb Z\) has an expansion
\[
 a=48^{1/k}F^{2/k}+B_kF^{1/k}
      +O_k(F^{2/k-1}+F^{-1/k}),
\tag{3}
\]
where \(B_k\) is one of finitely many real algebraic constants, corresponding to the choice of a kth root of the nonreal limiting constant \(A_\omega\). Indeed the opposite real embedding contributes δ6^−1/k as the first term; the j=2,4 pair contribute the trace of the chosen algebraic kth root times \(F^{1/k}\), with error \(O_k(F^{1/k-1})\); the two other nonreal embeddings and the chosen real embedding contribute \(O_k(F^{-1/k})\). All branch choices are finite and fixed for each k.

Assume infinitely many rows with one fixed k≥3, residue \(N=km+u\), \(0\le u<k\), and choice of B_k. Put \(q=2^m\). Equation (3) becomes
\[
 a=\alpha q^2+\beta q+O_k(q^{-1}),\qquad
 \alpha=48^{1/k}2^{2u/k},\quad \beta=B_k2^{u/k}.
\tag{4}
\]
The fixed leading constant α is algebraic irrational because \(\alpha^k=48\cdot2^{2u}\) has 3-adic valuation one. Apply the S-adic Subspace Theorem to the integer vectors \((a,q^2,q)\), with real linear forms \(X_1-\alpha X_2-\beta X_3,X_2,X_3\), and at 2 the coordinate forms. Their product over these places is \(O(q^2)q^{-3}=O(q^{-1})\). Normalizing the vectors by their common gcd (a power of 2) does not change this product, by the product formula at the two places. The projective maximum of the reduced integers is between q and \(O(q^2)\), so the product is at most a fixed negative power of that height. The theorem places an infinite subsequence in a proper rational linear subspace. If the available formulation gives an algebraic exceptional subspace, take the rational span of the rational vectors it contains, again proper by rank. A nonzero linear relation \(c_1a+c_2q^2+c_3q=0\) on an unbounded sequence of q requires \(c_1\ne0\), since otherwise dividing by q fixes q. Dividing by q² and passing to the limit in (4) makes \(\alpha=-c_2/c_1\) rational, impossible. Thus the finitely many k≥3 cases cannot occur infinitely often.

Together with Section 2 this proves k=1 eventually, and (2) follows.

## 4. Effective version with the named checked Subspace theorem

For precision, the same argument can be made effective by the independently checked [EffectiveSubspace statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean), whose [verification](https://math.mit.edu/~drew/alpoge-anon-claude/) is target 18. We use exactly its normalized all-place formulation, not an assumed strengthening.

Fix k,u,branch and a normal number field W containing α,β in (4), degree D. In the fixed finite list of forms include all conjugate-coefficient forms \(X_1-\sigma^{-1}(\alpha)X_2-\sigma^{-1}(\beta)X_3\) and all coordinate forms. At an infinite embedding σ choose its indicated form and X2,X3; they form an independent frame, and the normalized embeddings' chosen-form absolute value is the same \(O(q^{-1})\) (at a complex place either representative works as the resulting value is real). At every place above 2 take the coordinate frame. The product of numerators over all infinite places with their weights is \(O(q^{2D})\), and the product at the selected finite places is at most \(q^{-3D}\). There are no common prime divisors of the rational vector outside 2, so the product of selected maximum norms equals \(H^D\), where H is its ordinary projective maximum after removing the common divisor. As \(q\le H\ll q^2\), the normalized left hand side of the stated theorem (with three variables) is at most \(O(q^{-D})H^{-3D}\le H^{-3D-D/3}\) for large q. Choose its parameter n=2 giving the required increment 1/3. The fixed height threshold depends only on these fields, forms and the places above 2.

It therefore returns a nonzero relation vector y in W³ of bounded absolute projective height. Normalize by a nonzero coordinate. If \(y_1=0\), the equality \(y_2q^2+y_3q=0\) already bounds q by the height of the ratio \(-y_3/y_2\). Otherwise put \(b_2=y_2/y_1,b_1=y_3/y_1\). Their heights are bounded by a fixed constant. Comparing \(a=-b_2q^2-b_1q\) with (4), if \(\alpha+b_2\ne0\), its absolute value has an effective fixed lower bound by degree-bounded Liouville, while \(|\beta+b_1|\) is bounded above, giving an effective bound on q. Once \(b_2=-\alpha\), the same argument forces \(b_1=-\beta\) for sufficiently large q. But then \(a=\alpha q^2+\beta q\in\mathbb Q\); a Galois conjugation moving irrational α yields \((\alpha-\alpha')q+(\beta-\beta')=0\), again fixing q. Thus all k≥3 are excluded effectively using this named checked Subspace theorem. Combining with the already effective power-index bound and the effective cubic-unit criterion gives the effective qualifications in the statement.

The proof also identifies the positive logs of the other primitive unit components in degree six, but does not replace the full degree-six unit group by its primitive subgroup. No general square-owner exclusion is asserted.
