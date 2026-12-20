# Small power-free classes near actual factorial cofactors

*AI-assisted result. It restricts actual cofactor values, including those at an isolated square-owning prime. It does not assert that an arbitrary cofactor has a small power-free class in any specified rational function, and does not settle fixed-shift squarefreeness.*

Fix a finite menu \(\mathcal C\subset\mathbb Z\setminus\{0\}\). A label here is \((n,c,M)\), where \(c\in\mathcal C\), \(M\mid n!+c\) is positive, and \(M>2\max_{c\in\mathcal C}|c|\). Write \(D=(n!+c)/M\). In particular \(M=p^2\) with \(p>n\) is allowed. Composite square parts and arbitrary eligible divisor denominators are allowed as well.

For a nonzero rational \(v\) let \(\operatorname{core}_k(v)\) denote its \(k\)-power class represented by an integer: reduce every valuation modulo \(k\) to \(0,\ldots,k-1\) and keep the sign when \(k\) is even (take the positive representative when \(k\) is odd). Thus \(v=a y^k\) for \(a=\operatorname{core}_k(v)\), \(y\in\mathbb Q^\times\).

Let \(F\in\mathbb Q[T]\) be separable of degree \(d\), \(k\ge2\), and assume the smooth projective model of \(a y^k=F(u)\) has genus at least two, equivalently
\[
       (k-1)(d-1)-(\gcd(k,d)-1)\ge4.
\]
Write \(\mathcal U(A)\) for the rational \(u>0\) with \(F(u)\ne0\) and \(|\operatorname{core}_k(F(u))|\le A\). Then \(\#\mathcal U(A)=O_{d,k}(A)\) **globally over all rational heights**, even for varying coefficients preserving the degree and separability. The following counts are for actual labels, not just possible prime values.

1. **Exact centers.** There are \(O_{d,k}(A)\) labels globally with \(D\in\mathcal U(A)\) and
   \[
                 M\le n!\exp(-C n\sqrt{\log n})
   \]
   for a sufficiently large constant \(C=C(\mathcal C)\) and sufficiently large \(n\). In particular this includes \(p\le(n!)^{1/2-\epsilon}\) for every fixed \(\epsilon>0\) at square owners, and all polynomial-size square owners. No abc is used in this conclusion.

2. **Nearby centers, dyadic form.** Suppose \(X\le n\le2X\), \(M\le Y\) and \(Y^2=o(\lfloor X\rfloor!)\). There are \(O_{d,k}(A)\) labels lying within distance \(\eta u/Y\) of some \(u\in\mathcal U(A)\), for a sufficiently small fixed \(\eta>0\). Thus for \(A=o(X)\) such genuine labels occur on a density-zero set of rows, even with approximate rather than exact matching. In particular, if \(M\le n^B\) with fixed \(B\), one can take the **global** radius \(\eta u(\log\log u/\log u)^B\) for sufficiently large \(u\).

3. **Nearby centers, global form.** Fix \(0<\kappa<1/2\) and \(M\le(n!)^\kappa\). Then globally at most \(O_{d,k}(A)\) labels lie within \(\eta u^{(1-2\kappa)/(1-\kappa)}\) of some center in \(\mathcal U(A)\), with sufficiently small \(\eta\) and large initial row allowed to depend on \(\kappa,\mathcal C\). With the independently checked abc bound, for every fixed \(\epsilon>0\) this gives \(O_{d,k}(A)\) labels within \(\eta u^{1-\epsilon}\) for **all actual powerful divisor denominators**: each prime occurring in \(M\) has exponent at least two in \(M\).

The same statements hold with \(O(\prod_i A_i)\) for simultaneous cores of \(F_i(u)\) at exponents \(k_i\), provided every geometric component of the joint cover has genus at least two. For example two distinct linear neighbors \(F_i(u)=u-b_i\) at exponent four give a genus-three joint cover, although each single linear cover is rational.

## 1. Separation of genuine cofactor values

First consider exact collisions. The [abc-free whole-gcd estimate](factorial-untwisted-power-class-separation.md#whole-gcd-bound) gives
\[
 \log\gcd(n!+c,m!+d)\le C_0 m\sqrt{\log m}\qquad(n\le m)
\]
for distinct normalized shifts at the stated finite menu. For large \(n<m\), equality of the normalized shifts would give \(d=c(m!/n!)\), impossible in a fixed finite menu. At equal rows with different shifts the gcd divides their fixed nonzero difference. A repeated cofactor \(D\) must divide the entire gcd but is at least \((1-o(1))\exp(C m\sqrt{\log m})\) at the later label, impossible for \(C>C_0\). Within one row and one shift distinct divisor denominators give distinct cofactors. This proves injectivity for the exact-center range. The earlier private-prime argument gives related ratio bounds with checked abc; the exact-center statement here only needs the whole gcd and the stated cofactor size.

For additive separation take two labels with \(m\ge n\), divisor denominators \(M,Q\), cofactors \(D,D'\), and write \(t=D'-D\), \(B=m!/n!\). The exact equation is
\[
           (Q-BM)D=d-Bc-Qt .
 \tag{1}
\]
For distinct labels the coefficient of \(D\) cannot vanish. If \(m>n\), vanishing would imply \(B\mid d\) in (1), impossible for \(n\) large because \(B\ge n+1\) and \(d\ne0\). If \(m=n\), vanishing requires \(Q=M\), then \(M\mid d-c\), excluded by the denominator restriction unless the labels are identical.

If \(|t|>D/2\) there is already large separation. Otherwise \(D'\asymp D\), and the identity
\[
 B=(Q D'-d)/(M D-c)
\]
gives \(B\ll Q/M\). Since the coefficient in (1) has magnitude at least one,
\[
               D\le O_{\mathcal C}(1+Q/M)+Q|t|.
 \tag{2}
\]
In the dyadic range \(Q\le Y\) and \(D\gg\lfloor X\rfloor!/Y\gg Y\); thus \(|D'-D|\gg_{\mathcal C} D/Y\). In the global range, \(Q\le(m!)^\kappa\) and \(D'\gg(m!)^{1-\kappa}\) give \(Q\ll D^{\kappa/(1-\kappa)}=o(D)\); (2) gives \(|D'-D|\gg D^{(1-2\kappa)/(1-\kappa)}\). For polynomial denominators \(M\le n^B\), Stirling gives \(n\asymp\log D/\log\log D\); comparable cofactor values then force \(Q\ll_B(\log D/\log\log D)^B\). Applying (2) gives the asserted global polynomial-height spacing. These bounds did not restrict the index gap or assume prime denominators. They differ from [bounds on the product of a cofactor gap and a powered-owner gap](factorial-cross-lag-product-gaps.md), and from spacing modulo the smaller factorial in [cofactor phase estimates](factorial-cofactor-joint-smooth-phases.md). They place an absolute gap at the scale of the *compared cofactor values*. By choosing \(\eta\) small, each real center in the relevant proximity statement can capture at most one label. For the checked-abc consequence, the [radical-deficit bound](factorial-radical-deficit-checked-abc.md) gives \(\log M=o(\log n!)\) uniformly for powerful divisor denominators: at exponent \(r\ge2\), use \(r\le2(r-1)\). Take \(\kappa\) small enough in the unconditional spacing bound.

## 2. Count rational centers, including varying and joint maps

For each fixed class representative \(a\), every rational \(u\) in question lifts to a rational affine point of \(a y^k=F(u)\); the points are on a smooth proper geometrically integral model, with genus given above by Riemann–Hurwitz (at each simple zero, full inertia, and inertia \(k/\gcd(k,d)\) at infinity). Use the rank-free uniform point bound of Alpöge–Anonymous–Claude as in the [verified neighboring-polynomial theorem](factorial-global-superelliptic-neighbor-owners.md). The exact [closed theorem proof](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/projects/08-uniform-mordell-count/src/Statements/UniformMordellCountProved.lean) and the [independent comparator](https://math.mit.edu/~drew/alpoge-anon-claude/projects/08-uniform-mordell-count/logs/UniformMordellCountProved.con-leche-compare.log) supply the input. It is the proof file, not a statement template. The intersection of the local regular differentials in its genus definition is the space of global regular differentials for the smooth proper model, hence the usual genus. Our cofactor corollaries are not themselves formalized. This input bounds the number of centers in a class by a constant depending only on genus, regardless of numerator or denominator height. Summing over \(O(A)\) classes proves the claim.

For simultaneous classes work off the union of the zeros and poles. The cover is finite étale there; a rational point lies in exactly one geometric component, which is consequently Galois stable. Its smooth proper model is defined over \(\mathbb Q\), and degree, genus and component count are bounded in terms of the fixed degrees and exponents. Apply the same count to each component under the stated genus condition and sum over the class tuples. In the two-linear-neighbor example the geometric deck group has order sixteen, with inertia four at each of the two distinct zeros and at infinity; \(2g-2=-32+3\cdot12=4\).

The restriction to genus at least two is important for **rational** centers. In genus one an individual rational class can have infinitely many rational points. For **integer** centers and a fixed separable polynomial of degree at least three at square depth, the [separate classical argument using integral points and rank averages](factorial-global-polynomial-neighbor-cores.md) also covers degrees three and four. It can be combined with the same injectivity and spacing.

## 3. Logarithmic saving for fixed maps with a denominator-compatible degree

For fixed separable \(F\), let \(\delta_F\) be the proportion of elements in its splitting Galois group fixing no root. If \(g=\gcd(k,d)>1\), the rational center count sharpens to
\[
                 O_{F,k}\bigl(A(\log(2+A))^{-\delta_F}\bigr).
 \tag{3}
\]
Indeed at a good root-free prime \(q\), if \(u\) is integral locally then \(F(u)\) is a unit. Otherwise \(v_q(F(u))=d\,v_q(u)\) by the unit leading coefficient, so any nonzero exponent of \(q\) in the class representative is a multiple of \(g\), in particular at least two. If \(k\mid d\) no such exponent is possible. The non-root-free primes together with the finite bad set have the usual fixed-polynomial sieve count \(O_F(x(\log(2+x))^{-\delta_F})\) for integers supported on them, by Chebotarev and Mertens. Split the class integer into a part supported on these primes and a squarefull part on root-free primes. The squarefull parts have a convergent sum of reciprocals with tail above \(\sqrt A\) of size \(O(A^{-1/4})\), since there are \(O(\sqrt t)\) of them up to \(t\). Summing the allowed-support bound gives (3). The same coordinatewise savings multiply in the joint count whenever each relevant exponent and degree satisfy the condition. With \(\gcd(k,d)=1\), a prime in the denominator can in general supply exponent one, so this argument does not give a root-free sieve saving without a denominator restriction.

The prior neighboring tests applied small-core counts to the **owner prime** or its neighbors and then used an occupancy bound over rows. Here each rational center can match at most one actual **cofactor label** in the stated spacing bounds, so there is no extra per-prime occupancy loss. This is a quantitative restriction on a specified family of cofactor profiles; it does not force a generic prime-square owner into that family.

## 4. Several nearby values in the same unknown class

No small-core assumption at all is needed when enough distinct neighbors share an unknown class. Let \(b_1,\ldots,b_s\) be distinct rational offsets, and suppose all nonzero \(u+b_i\) have the same \(k\)-power class. Dividing their defining equations eliminates the unknown class:
\[
       z_i^k=(u+b_i)/(u+b_1),\qquad 2\le i\le s.
\]
Over an algebraic closure the cover has degree \(M=k^{s-1}\): each branch at \(-b_i\), \(i\ge2\), singles out one coordinate, so the Kummer radicands are independent. All \(s\) finite branch points have order \(k\), including \(-b_1\) with the common inverse valuation, and infinity is unramified. Therefore
\[
       2g-2=k^{s-1}\bigl(-2+s(1-1/k)\bigr).
\]
In particular \(g\ge2\) for \(k=2,s\ge5\); \(k=3,s\ge4\); or \(k\ge4,s\ge3\). The uniform rational-point theorem bounds the number of centers by \(O_{k,s}(1)\), even with moving offsets that stay fixed across the labels counted. By §1 this bounds the corresponding exact or nearby actual labels by \(O_{k,s}(1)\) in the stated ranges. For fixed offsets there are only finitely many centers (here qualitative Faltings also suffices), so no sufficiently large cofactor can meet their sublinear neighborhoods. A prescribed finite list of relative class twists \((u+b_i)/(u+b_1)\) is handled by the same covers with their rational twist constants. This argument does not require the shared class itself to have bounded height.

## 5. All square-owner sizes with a logarithmic multiplicity loss

There is an abc-free statement with **no height cutoff** if the denominator is a fixed power. Fix an integer \(j\ge2\). For each fixed positive integer \(D\) and each dyad \(X\le n\le2X\), there are at most \(O_{j,\mathcal C}((\log X)^2)\) labels with \(n!+c=D t^j\), \(t>0\) integral, uniformly in \(D\). For \(D\le\exp(\delta_j X)\) this is the [uniform factorial-polynomial count](factorial-polynomial-uniform-count-and-multiplicities.md) applied to \(D T^j-c\) with constant multiplier 1, decreasing \(\delta_j\) if necessary. For larger \(D\), keep one shift \(c\) fixed. Two rows \(n<m\) force \(D\mid c(m!/n!-1)\), so
\[
           (m-n)\log(2X)\ ge\ log D-O_c(1).
\]
There can then be only \(O_{j,\mathcal C}(\log X)\) such rows in the dyad. Sum over the finite shift menu; each root \(t>0\) is determined by the row and \(D\).

Consequently the rational-center counts in this note also give \(O_{j,F,k,\mathcal C}(A(\log X)^2)\) actual labels **at all sizes** in a dyad if exact matching is used, or even if a center need only be within absolute distance \(1/3\) of the cofactor. Each center can match at most one integer cofactor value in that radius. Apply the same multiplicity loss to the joint or unknown shared-class center counts. The result includes every actual prime-square owner and every even owner depth simultaneously by taking \(j=2\) and putting the full square root of the divisor into \(t\). It is weaker than the large absolute approximation windows above for medium owners, but does not require any restriction on their height or an abc dependency.
