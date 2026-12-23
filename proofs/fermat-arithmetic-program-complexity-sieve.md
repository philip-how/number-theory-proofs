# Arithmetic-program complexity of actual primitive dyadic owner ranks

*AI-assisted partial result. The nonlinear branch theorem is unconditional. Complete short-program exclusion uses the explicitly stated Dedekind GRH for the rational-graph root fields. Neither assertion concerns unrestricted descriptions or generic high-index Wieferich owners.*

Fix a dyadic color \(s\), \(C=2^{s+1}\), odd prime ranks \(R<r\le2R\), and maximum operation exponent \(M\ge2\) fixed. An actual primitive prime \(p\) of \(2^{2^s r}+1\) means \(\operatorname{ord}_p(2)=Cr\), and its genuine residual index is \(k=(p-1)/(Cr)\). For a true square owner also write \(q=(2^{2^s r}+1)/p^2\).

We use straight-line arithmetic programs with a single variable input \(T\) (the rank), a fixed finite pool of small integer constants, and optionally a list of integer literals supplied using a fixed injective binary encoding. A \(B\)-bit literal list has at most \(B\) entries of magnitude at most \(2^B\) (for example encode lengths self-delimitingly followed by signs and binary magnitudes). The operations are \(+,-,\times,\div\), as well as raising to, or taking an \(m\)-th root for, \(2\le m\le M\). A program can reuse any previous register. Root operations allow any complex root, and a valid evaluation means every division is defined; the output need not be a polynomial in \(T\). The integer literals are the only input besides the rank, so an actual prime or index is not itself supplied as a free constant. The bit budget below is for the entire literal list; instruction choices are counted separately.

**Theorem A (unconditional nonlinear complexity).** Fix \(c,b\ge0\) with
\[
                         2c+b\log2<1/2 .
\tag{1}
\]
Consider *all* programs of length at most \(c\log R/\log\log R\) and literal budget at most \(b\log R\) bits. For relative density-one prime ranks, every valid program output equal to an actual owner \(p\), residual index \(k\), or true square cofactor \(q\) must lie on a rational-function branch of the program's formal algebraic output relation defined in §1. More strongly, there is a set of exceptional ranks in this dyad of size
\[
                    R^{1/2+2c+b\log2+o(1)}
\tag{2}
\]
outside which no such actual output lies on any nonlinear irreducible branch or a vertical exceptional factor. The zero-density exceptional rank sets have summable reciprocal tails in dyadic blocks. The bound also applies to any actual rational variable in place of the integer variables listed above.

**Theorem B (all short programs, conditional on root-field GRH).** Fix \(c,b\ge0\) with
\[
                          2c+b\log2<1 .
\tag{3}
\]
Consider *all* programs of length at most \(c\log\log R/\log\log\log R\) and literal budget at most \(b\log\log R\) bits. Under Dedekind GRH for the root fields from the [rational rank graph sieve](fermat-rational-prime-rank-graph-sieve.md), applied to the rational branches of these programs, on relative density-one prime ranks **no actual primitive owner \(p\) or index \(k\)** is any valid output of any such program. The exceptional prime ranks have summable reciprocals. This includes every genuine primitive Wieferich square owner, regardless of its actual size, *provided* its prime or index admits a program in this complexity class.

These are automatic complexity-class screens: the collection is all possible program descriptions within the budget, with arbitrary intermediates, repeated register reuse, rational operations, and radical choices. The mere existence of a long or short computer program that evaluates \(2^n+1\) is not covered by (1) or (3) unless it expresses the prime owner or the specified index/output within the stated operation and constant budget.

## 1. A nonzero universal algebraic output relation

Let a fixed program have \(\ell\) operations. We construct a finite free commutative \(\mathbb Z[T]\)-algebra \(\mathcal A\), and express every register as a pair \((u,v)\) with \(u,v\in\mathcal A\), formally representing \(u/v\). Some generic denominator branches may vanish, but valid actual evaluations will always take the quotient on nonzero denominators.

Start with \(\mathcal A_0=\mathbb Z[T]\) and pairs for \(T\) or constants having denominator 1. Addition and subtraction of pairs \((u,v),(w,z)\) give \((uz\pm wv,vz)\), multiplication \((uw,vz)\), division \((uz,vw)\), and the \(m\)-th power \((u^m,v^m)\). For an \(m\)-th root of \(u/v\), adjoin a new element \(W\) by
\[
              \mathcal A_{\rm new}=\mathcal A_{\rm old}[W]/
                           (W^m-u v^{m-1}),
                \qquad \text{output pair }(W,v).
\tag{4}
\]
The extension is free of rank \(m\) over the old algebra by division by the monic relation, whether or not the old algebra is reduced. For every valid actual evaluation at \(T=t\), an actual chosen root \(y\) gives a homomorphism at this step by \(W\mapsto v(t)y\). Coherent homomorphisms from the algebra specialized at \(T=t\) to \(\mathbb C\) thus include every valid program evaluation. At the end
\[
                    N=\operatorname{rank}_{\mathbb Z[T]}\mathcal A
                                  \le M^\ell .
\tag{5}
\]
Register reuse causes no additional degree multiplication, since all registers remain in the same successive algebra.

Let the final register be \((u,v)\); let \(M_u,M_v\) be the matrices of multiplication by these elements on the finite free \(\mathbb Z[T]\)-module. Form
\[
       D(T,Y,Z)=\det(YM_v-M_u+Z I_N)\in\mathbb Z[T,Y,Z].
\tag{6}
\]
This is monic of degree \(N\) in \(Z\), so nonzero, even if some formal branches have both numerator and denominator zero. Write
\[
           D(T,Y,Z)=\sum_{i\ge j} D_i(T,Y) Z^i,\quad D_j\ne0
\]
with the smallest possible \(j\), and put \(P(T,Y)=D_j(T,Y)\). The nonzero polynomial \(P\) is the program's formal output relation used in the theorems.

**Every valid output \(y\) at \(T=t\) satisfies \(P(t,y)=0\).** Indeed over \(\mathbb C\), the finite commutative algebra obtained by specialization of \(\mathcal A\) is a product of local Artinian algebras, each with residue field \(\mathbb C\). Multiplication by \(u,v\) on a local factor has simultaneous residue values \(u_i,v_i\) and nilpotent errors. Thus (6) factors at the specialization as
\[
                  D(t,Y,Z)=\prod_{i=1}^{N}(Yv_i-u_i+Z),
\tag{7}
\]
counting each local factor with its vector-space multiplicity. Equivalently simultaneous triangularization of the commuting multiplication operators gives the product, and their eigenvalue pairs are the residue values of the algebra homomorphisms. Since \(Z^j\) divides (6) identically, at least \(j\) factors in the specialization (7) have \(u_i=v_i=0\): these are exactly the factors divisible by \(Z\) as polynomials in \(Y,Z\), and the other factors have nonzero specialization at \(Z=0\) in that polynomial ring. A valid actual evaluation corresponds to one additional pair with \(v_i\ne0\) and \(u_i/v_i=y\). Its factor becomes \(Z\) at \(Y=y\). Hence \(D(t,y,Z)\) is divisible by \(Z^{j+1}\), so \(P(t,y)=0\). This also handles special ranks where more zero pairs appear or \(P(t,Y)\) vanishes identically. In particular a determinant with generically degenerate denominator branches cannot invalidate the output relation.

The factors of the primitive part of \(P\) in \(\mathbb Q[T,Y]\) are of three types: vertical factors of \(Y\)-degree zero; nonvertical linear factors \(V(T)Y-U(T)\) defining rational functions; and nonlinear irreducible factors of \(Y\)-degree at least two. This is a precise algebraic meaning of a program's rational and nonlinear branches, and permits either kind or degeneracy at specialization without imposing a generic irreducibility assumption on the program.

## 2. Uniform polynomial complexity of the output relation

Put \(H=\max(3,M)\) and \(B_*=\max(2,\text{magnitudes of fixed constants},2^B)\). For any complex specialization \(t\), under any algebra homomorphism from the specialized algebra to \(\mathbb C\), all numerator and denominator values at step \(i\) have magnitude at most
\[
                         \max(B_*,|t|)^{H^i}.
\tag{8}
\]
This follows by induction even on invalid branches. Binary pair operations multiply two earlier values, with at most a sum of two products in an addition or subtraction. This increases the current exponent by at most a factor 3, since the base is \(\ge2\). A bounded power increases it by at most \(M\). At a radical step (4), if all input numerator and denominator magnitudes are \(\le A\), then \(|W|^m=|u v^{m-1}|\le A^m\), so both output pair magnitudes remain \(\le A\). Register reuse preserves the induction.

Combining (7) and (8), each coefficient of \(P(t,Y)\) as a polynomial in \(Y\) has magnitude at most
\[
                     3^N\,\max(B_*,|t|)^{N H^\ell}.
\tag{9}
\]
Indeed the coefficient of any monomial in \(Y,Z\) is a signed sum of products of at most \(N\) values \(u_i,v_i,1\), with at most \(3^N\) terms; taking a particular \(Z\)-coefficient only reduces this list. Growth at infinity bounds \(\deg_T P\le N H^\ell\); obviously \(\deg_Y P\le N\) from (6). Cauchy's coefficient estimate on \(|t|=1\) bounds
\[
              \log\max(2,\max|\operatorname{coeff}P|)
                           \ll N H^\ell \log(2B_*).
\tag{10}
\]
All bounds are uniform in the program.

For every primitive irreducible factor \(G\) of \(P\), the bivariate Kronecker substitution argument of the [nonlinear algebraic graph note](fermat-nonlinear-algebraic-graph-sieve.md) gives
\[
 \deg_T G\le N H^\ell,\quad \deg_Y G\le N,\quad
 \log\max(2,\max|\operatorname{coeff}G|)
                         \ll N^2 H^\ell\log(2B_*).
\tag{11}
\]
For completeness, substitute \(T=X,Y=X^{1+\deg_T P}\), preserving the coefficient list up to zeros for both \(P\) and its factors. The substituted factor is an integral polynomial factor of the substituted \(P\). Mahler measure multiplicativity, the norm bound on \(M(P_{\rm sub})\), and the symmetric-function coefficient bound \(2^{\deg G_{\rm sub}}M(G_{\rm sub})\), together with (9)–(10), imply (11). The count of nonvertical irreducible factors is at most \(N\), and the total degree of the vertical factors (with multiplicities) is at most \(\deg_T P\).

## 3. Count all programs, rather than prescribing a graph list

There are at most \(2^{B+1}\) possible encoded literal lists of length at most \(B\). For a fixed list, at every step there are at most \(\ell+B+O(1)\) available registers and constants, and a bounded number of possible operation labels, depending only on fixed \(M\). Choosing one or two operands and the final register gives, for length at most \(L\), an upper bound
\[
               2^{B+1}\,C_M^{L+1}(L+B+O(1))^{2L+O(1)}
\tag{12}
\]
on the total number of possible program descriptions, summing shorter lengths into the harmless extra factors. This does not depend on \(R\) except through the specified budgets. Repeated descriptions and coinciding programs only reduce the actual menu size.

For Theorem A, \(L\le c\log R/\log\log R\), \(B\le b\log R\). In (12), when either budget is positive, \(\log(L+B+O(1))=O(\log\log R)\) with upper leading coefficient one. Thus the description count is at most \(R^{2c+b\log2+o(1)}\). Equations (5), (10), (11), with fixed \(M,H\), give all factor degrees and logarithmic heights and the count of factors per program as \(R^{o(1)}\), because \(L=O(\log R/\log\log R)\) and \(\log(2B_*)=O(\log R+1)\). If both budgets vanish the same assertions hold trivially.

Apply the unconditional Paredes–Sasyk consequence in the [nonlinear algebraic graph note](fermat-nonlinear-algebraic-graph-sieve.md) to every irreducible factor of \(Y\)-degree \(\ge2\) of every \(P\). Its integer specialization count is \(\ll n^{12}d^5(h+1)^6 R^{1/n}\) or, for the rational-root variant, a cost \(\ll n^{23}d^5(h+\log(2d)+1)^6 R^{1/n}+d\). Every one of these is \(R^{1/2+o(1)}\) by the uniform estimates and \(n\ge2\). The total vertical-root cost per program is \(R^{o(1)}\). Thus all nonlinear and vertical bad ranks together lie in an integer-parameter set of size (2). The strict inequality (1) gives a fixed power saving, hence a summable reciprocal rank list on dyadic blocks. Outside these ranks any valid actual integer or rational output on any counted program must come from a linear factor of \(P\), as claimed. No hypothesis on Wieferich primes or on their height is used.

For Theorem B replace the budgets by \(L\le c\log\log R/\log\log\log R\) and \(B\le b\log\log R\). The same calculations give at most \((\log R)^{2c+b\log2+o(1)}\) descriptions, and all factor degrees, log heights and counts of factors per program are \((\log R)^{o(1)}\). The nonlinear and vertical rank exceptions still have a power saving by the preceding argument.

Collect the linear factors \(V(T)Y-U(T)\) of all programs into a rational graph menu. Since the factor is irreducible and linear, \(U,V\) are coprime over \(\mathbb Q[T]\); at actual linear-branch ranks \(V(r)\ne0\), since a common zero \(U(r)=V(r)=0\) at rational \(r\) would be a common linear polynomial factor. If \(U\) is identically zero then the graph produces no actual positive \(p\) or \(k\). For a candidate output prime \(p\) use \(U/V\). For a candidate output index \(k\) use the resulting graph \(p=(V+C T U)/V\), reduced to a ratio of coprime integer polynomials. Factor heights after cancellation are controlled as in the previous rational-graph theorem, remaining \((\log R)^{o(1)}\) in logarithmic size. The total graph menu over both interpretations has cardinality \((\log R)^{2c+b\log2+o(1)}\). Its sizes meet the degree and logarithmic coefficient-height hypotheses of the [rational prime-rank graph sieve](fermat-rational-prime-rank-graph-sieve.md) with fixed exponents, and by (3) its cardinality is \(O((\log R)^{1-\epsilon})\) for some fixed \(\epsilon>0\). Under that theorem's Dedekind GRH the rational-branch exception ranks are summable as well. This proves Theorem B.

The complexity assertions require only the explicitly described finite program alphabet and budgets. They allow arbitrary dependent calculations, exact reuse, all radical branches, and denominators that may vanish on discarded branches; they do not rely on any special representation selected after looking at a particular exponent. They are direct restrictions on actual primitive owners and therefore on their square-owner subset, but only for the stated complexity classes. In particular an unrestricted high-index native-depth-two Wieferich prime may have no such short program; fixed-shift squarefree infinitude remains unresolved.


## 4. Effective unconditional complete ultra-short-program exclusion

There is an unconditional version excluding *all* valid outputs of ultra-short programs that equal a genuine primitive prime \(p\) or its residual index \(k\), with no rational-branch exception and no GRH. The added point is to control the root discriminants of the rational graph numerator factors so that even the possible exceptional quadratic term in the effective Chebotarev theorem is negligible.

Write \(H=\max(3,M)\) as before. Fix \(c,\beta\ge0\) with
\[
                     c(3\log M+2\log H)+\beta<1.
\tag{13}
\]
Consider every program of length at most \(c\log\log\log R\) and literal budget at most \((\log\log R)^\beta\) bits. Then the actual prime ranks on which any valid output equals \(p\) or \(k\) have summable reciprocals, unconditionally and effectively. For example with a fixed constant alphabet and fixed \(M=2\), one can take every fixed \(c<1/(3\log2+2\log3)\) and \(\beta=0\). This is a growing length cutoff, but considerably shorter than the preceding conditional Theorem B.

### Complexity and root discriminants

Set \(t=\log R,\ t_2=\log t\). From (5), (8), and (11), at these budgets
\[
 N\le t_2^{c\log M},\qquad H^\ell\le t_2^{c\log H}.
\]
Every resulting linear branch gives a coprime integer rational graph for \(p\) (directly or after conversion of \(k\)). The maximal degree of its numerator and denominator is at most
\[
           t_2^{\alpha+o(1)},\qquad \alpha=c(\log M+\log H),
\]
and the logarithmic coefficient height is at most
\[
           t_2^{\zeta+o(1)},\qquad \zeta=c(2\log M+\log H)+\beta .
\tag{14}
\]
Indeed (11) gives these degree and log-height bounds for each linear factor \(V(T)Y-U(T)\). The conversion \(p=(V+CTU)/V\) increases degree by at most one and log height by \(O_s(1)\); cancellation of polynomial factors and integer scalar contents can be estimated by the ordinary univariate Mahler coefficient bound, adding at most \(O(\deg U+\deg V)\) to log height. This is absorbed because \(\zeta\ge\alpha\). The same argument gives (14) for a primitive irreducible factor \(G\) of the resulting numerator. The program count (12), together with the number of factors per program, is \(t^{o(1)}\): its logarithm is \(O(t_2^\beta+(\log t_2)^2)=o(t_2)\).

If a numerator is monomial or constant, use its previous prime-divisor rank count. Otherwise select any irreducible primitive nonconstant numerator factor \(G\) with \(G(0)\ne0\), give it positive leading coefficient \(a\), let \(d=\deg G\), and let \(K\) be the root field with integral generator \(a\) times a root. With \(h=\log\max(2,\max|\operatorname{coeff}G|)\), the root bound on a conjugate \(\xi\) of this integral generator is
\[
           |\xi|\le a+\max|\operatorname{coeff}G|\le2e^h.
\]
Thus the logarithm of the monic generator polynomial's discriminant is \(O(d^2(h+1))\) by the product of squared root differences. Since the field discriminant divides this discriminant, the root discriminant satisfies
\[
     \log\operatorname{rd}(K)\ll d(h+1)
                   \le t_2^{\alpha+\zeta+o(1)}=o(t_2),
\tag{15}
\]
where the strict inequality \(\alpha+\zeta<1\) is (13). The exceptional primes of the rational graph sieve (leading, constant, resultant and generator discriminant) have total log product at most \(t_2^{O(1)}\) by the same Hadamard and discriminant estimates used there.

Let \(\mathcal L/K\) denote the normal closure over \(\mathbb Q\), \(n=[\mathcal L:\mathbb Q]\le d!\). Since \(\alpha<1\), \(\log n\le O(d\log(2d))=o(t_2)\), and so \(n=t^{o(1)}\). Adjoining the integral generator's roots in at most \(d\) successive steps, the relative field discriminants divide the corresponding monic integral factor discriminants, which divide the original polynomial discriminant by the discriminant-of-product identity. The tower formula then gives \(\log\operatorname{rd}(\mathcal L)\ll d^3(h+1)=t_2^{O(1)}\). Consequently
\[
              \log(|D_{\mathcal L}|\,n^n)=t^{o(1)}.
\tag{16}
\]
These estimates do not require an odd-degree selected root factor.

### Elimination of a possible exceptional quadratic contribution

Use [Thorner–Zaman, Theorem 1.1](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) in the same form as in the [unconditional rational graph proof](fermat-rational-prime-rank-graph-sieve.md), with lower sieve endpoint \(L_0=\exp(t^\eta)\) for any fixed \(0<\eta<1\) and upper endpoint \(z=R^{c_0}\) for small fixed \(c_0>0\). By (16) the range condition and uniform exponential errors in that theorem are harmless for \(L_0\le x\le z\). Weight its conjugacy-class estimates with the nonnegative root permutation character \(w\), whose mean is one.

If the exceptional real zero is present, its coefficient is the quadratic character \(\chi\) of the associated quadratic subfield of \(\mathcal L\), by the Heilbronn–Stark argument detailed in the unconditional graph note. The weighted exceptional coefficient \(\langle w,\chi\rangle\) equals zero unless that quadratic field \(E\) is contained in the chosen root field \(K\), by Frobenius reciprocity for the transitive root action. In the surviving case the discriminant tower formula gives
\[
                      \log |D_E|\le2\log\operatorname{rd}(K)=o(t_2)
\]
by (15), so \(|D_E|=t^{o(1)}\). Stark's **effective** bound for a quadratic-field exceptional zero, as recorded in Thorner–Zaman equation (1-4) at degree two, gives
\[
                    1-\beta_1\gg (4\log |D_E|+|D_E|^{1/2})^{-1}
                                  =t^{-o(1)}.
\tag{17}
\]
If the possible zero is not in the exceptional range for \(E\) itself, the classical inverse-logarithmic separation is at least as strong for this purpose. Unlike a general Siegel estimate, (17) here is effective, and sufficient because the root discriminant in (15) has a strict \(o(t_2)\) bound. The exceptional term \(\operatorname{Li}(x^{\beta_1})\) relative to \(\operatorname{Li}(x)\) is uniformly exponentially small in a positive power of \(t\) when \(\log x\ge t^\eta\), by (17). When \(E\not\subset K\) it canceled identically. The rational case \(\mathcal L=\mathbb Q\) is just the classical prime number theorem. Therefore the exact uniform root count estimate of the unconditional graph note holds here for all these rational graph numerator factors, not only the odd-degree or no-quadratic-subfield case.

Sieve by the prime-rank forbidden class at all primes \(\ell\le z\), adding the numerator-root classes only for \(L_0<\ell\le z\) outside the exceptional polynomial primes. Partial summation of the just-obtained root count gives total reciprocal forbidden fraction \((2-\eta)\log\log R+O(1)\), with mean log modulus \(O(\log z)\). The same elementary Selberg weights as in the rational graph proof, at level \(Z=R^{1/20}\), yield rank count \(O(R/(\log R)^{2-\eta}+R^{3/10})\) per graph, because the root counts at large sieve primes are below their primes and all classes at small primes consist only of the rank-zero class. The progression remainder is \(O(Z^6)\), as previously. The number of graphs is \(t^{o(1)}\); choose any fixed \(0<\eta<1\) (say \(1/2\)) to obtain summable reciprocal rank exceptions effectively. Nonlinear and vertical program branches already give a power saving by Theorem A with even smaller budgets. This proves the claimed unconditional complete exclusion for actual \(p,k\) at ultra-short-program complexity (13), with no exceptional-zero or GRH caveat.

No assertion of arbitrary high-index Wieferich exclusion follows: only the specified bounded-operation description class is cleared.
