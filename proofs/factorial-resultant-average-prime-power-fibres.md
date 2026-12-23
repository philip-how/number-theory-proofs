# Resultant budgets for high factorial-residue fibres, averaged over primes

The earlier repository note [An averaged bound for factorial residue fibres](factorial-residue-fibre-average.md) already established the same global mean exponent (3/5) (including the depth factor (e^{-1/5})), the underlying short-triple resultant budget, and fixed single-polynomial normalization. See also [the resultant-based prime-rank membership sieve](factorial-prime-rank-membership-sieve.md). Sections 1–4 below give an alternative Sylvester-matrix proof and record explicit consequences of that existing budget: a maximum-fibre tail uniformly over prime-dependent physical intervals, its local moment bounds, and the all-fibre local no-triple condition. These are refinements/reformulations of the earlier argument, not a claim of a new mean exponent. Sections 5–6 supply an alternative large-factor argument for polynomial transfers and extend them to finite polynomial-shift menus and growing coefficient heights, fixed across each prime dyad. The earlier note already has rational-constant menus (with sharper logarithmic height thresholds in that special case), so the extension here is to general polynomial menus. All bounds concern actual factorial congruences modulo arbitrary prime powers, not digit-only necessary conditions. None excludes a solitary square owner.

## 1. A uniform tail bound

Let \(X\ge 3\), \(1\le N\le 2X\) integers (allow a real \(X\)), and \(e\ge1\) an integer. For a prime \(p\in[X,2X]\), define
\[
 M_{p,e}(N)=\max_{I,a}\#\{n\in I:\ n!\equiv a\pmod{p^e}\},
\]
where \(I\) ranges over intervals of at most \(N\) consecutive physical rows in \(\{0,1,\ldots,p-1\}\) and \(a\) ranges over units modulo \(p^e\). In particular the interval and the residue may both depend arbitrarily on \(p\). For every integer \(4\le M\le N\),
\[
 \#\{X\le p\le2X:\ M_{p,e}(N)\ge M\}
 \ \ll\ \frac{N^4\log(2N/M)}{e M^5\log X}.
\tag{1}
\]
All constants are absolute. For \(M>N\) the set is empty. The factor \(1/e\) is literal, not inside a hidden constant.

In particular setting \(N=\lceil2X\rceil\) (or \(\lfloor2X\rfloor\)) covers every physical row. Writing \(M_{p,e}=M_{p,e}(\lfloor2X\rfloor)\), we obtain
\[
 \frac1{\#\{p\in[X,2X]\}}\sum_{X\le p\le 2X} M_{p,e}
 \ll 1+X^{3/5}(\log X/e)^{1/5}.
\tag{2}
\]
The same estimate holds for the cube-mean norm \((\mathbb E_p M_{p,e}^3)^{1/3}\). For fixed depth \(e\), outside at most \(O_\epsilon(X^{1-5\epsilon})\) primes one has \(M_{p,e}\ll X^{3/5+\epsilon}\), for any fixed \(0<\epsilon<2/5\); this is a relative density-one assertion by the prime number theorem. As in the earlier mean theorem, the estimate is stronger in its exponent than the elementary uniform \(O(p^{2/3})\) ordinary-fibre bound, but only after averaging.

## 2. Nonzero resultants of rising-product shifts

Put \(P_s(T)=T(T+1)\cdots(T+s-1)\), \(f_s(T)=P_s(T)-1\), \(s\ge1\). We recall a simple elementary irreducibility argument. If \(f_s\) were reducible over \(\mathbb Q\), Gauss's lemma provides a nonconstant monic integer factor \(g\) of degree at most \(s/2\). At each of the \(s\) distinct integer points \(0,-1,\ldots,-(s-1)\), its integer value divides \(-1\), hence is \(\pm1\). Thus \(P_s\mid g^2-1\) over \(\mathbb Q[T]\). Since \(g^2-1\ne0\), the degrees force equality, and monicity gives \(g^2-1=P_s\). But then \(f_s=g^2-2\) is not divisible by a nonconstant \(g\), a contradiction. The degree-one case is immediate.

Consequently for \(1\le s<t\) the two irreducible monic polynomials \(f_s,f_t\) have no common root, and their integer resultant \(R_{s,t}\ne0\).

If \(\alpha\) is a complex root of \(f_s\), then \(|\alpha|\le s\): otherwise \(|\alpha+a|\ge|\alpha|-a>1\) for every integer \(0\le a<s\), contradicting \(|P_s(\alpha)|=1\). For \(1\le s<t\le H\) this gives \(|f_t(\alpha)|\le (2H)^t+1\le 2(2H)^t\). Thus using the monic resultant formula,
\[
 \log|R_{s,t}|
 \le s\bigl(\log 2+t\log(2H)\bigr)
 \ll st\log(2H).
\tag{3}
\]
It follows that the nonzero integer bank \(\mathcal R_H=\prod_{1\le s<t\le H}|R_{s,t}|\) satisfies
\[
 \log\mathcal R_H\ll H^4\log(2H).
\tag{4}
\]

## 3. Each physical triple consumes a full-depth resultant valuation

Suppose \(j-1,j+s-1,j+t-1\) are three physical rows of the same unit factorial fibre modulo \(p^e\), with \(1\le s<t\le H\). Since the factorial at the first row is invertible modulo \(p^e\), cancellation gives
\[
 f_s(j)\equiv f_t(j)\equiv0\pmod{p^e}.
\tag{5}
\]
Fix \(s,t,p,e\). Let \(k\) be the number of such starting integers \(j\), whether or not these come from the same fibre; for counting purposes one can include every joint physical solution to (5). The physical constraint gives \(1\le j\le p-t<p\), so their residue classes modulo \(p\) are distinct.

Here each of those \(k\) solutions consumes at least \(e\) units of \(p\)-adic valuation of the resultant, not just one collectively. To see this, set \(A=\mathbb Z/p^e\mathbb Z\), \(m=s+t\), and let \(V\) be the free \(A\)-module of polynomials of degree \(<m\). Evaluating at the \(k\) points \(j_i\) defines a surjective \(A\)-linear map \(V\to A^k\), provided \(k\le m\). In fact \(k\le s\) by the degree-\(s\) nonzero monic polynomial modulo \(p\); evaluation on the first \(k\) monomials has Vandermonde determinant a unit because the differences \(j_i-j_h\) are units. In the monomial basis, complete the \(k\) evaluation rows by coordinate projections on the remaining \(m-k\) coefficients. The resulting square matrix is invertible over \(A\) by that Vandermonde determinant; lift it integrally to a matrix with determinant coprime to \(p\).

The Sylvester map has matrix of determinant \(\pm R_{s,t}\) in integral monomial bases: it sends \((U,V)\) of degrees respectively \(<t,<s\) to \(Uf_s+Vf_t\). By (5) its image has each of the \(k\) evaluations zero modulo \(p^e\). Multiply its matrix on the left by the integral basis-change matrix just described. The first \(k\) rows of the product are divisible by \(p^e\), so \(p^{ek}\mid R_{s,t}\) since the basis-change determinant is a unit modulo \(p\). Thus
\[
 e k\le v_p(R_{s,t}).
\tag{6}
\]
No simple-root, squarefree-discriminant, or prime-size hypothesis is needed for this argument.

Summing over \(p\in[X,2X]\), with \(\log p\ge\log X\), and over \(s,t\le H\), shows that the total number of equal-fibre physical triples of span at most \(H\), across all primes and **all** fibre values, is at most
\[
 \frac{\log\mathcal R_H}{e\log X}
 \ll \frac{H^4\log(2H)}{e\log X}.
\tag{7}
\]
Indeed for each given \(j,s,t,p\) the first factorial determines exactly one residue \(a\), so no additional multiplicity factor is needed. The prime-power contact here is (5) as actual integer congruence.

## 4. Packing and tail

If \(M_{p,e}(N)\ge M\ge4\), there are \(M\) selected rows \(n_1<\dots<n_M\) of the same fibre in an interval of at most \(N\) rows. Of the \(M-2\) consecutive triples, at least \((M-2)/2\ge M/4\) have span at most \(H=\lceil8N/M\rceil\): the sum of all their spans is at most \(2(n_M-n_1)<2N\), hence the number with span \(>H\) is less than \(M/4\), which is at most \((M-2)/2\) for \(M\ge4\). These triples have distinct first rows, so all consume separate units of the global count (7). Since \(H\asymp N/M\) with absolute constants, (7) gives (1). This remains valid when \(H>p\); physical triples never involve invalid rows, and the integer resultant bank may include extra nonphysical patterns without harm.

For global moments let \(P=\#\{X\le p\le2X\}\asymp X/\log X\) and \(N=\lfloor2X\rfloor\). Dividing (1) by \(P\), and using \(\log(2N/M)\ll\log X\), yields for all integer \(4\le M\le N\)
\[
 \mathbb P_p(M_{p,e}\ge M)\ll
 \min\left(1,\frac{X^3\log X}{e M^5}\right).
\tag{8}
\]
Write \(B=X^3\log X/e\). The integer tail summation formula for moments, splitting at \(M_0=\max(4,\lceil B^{1/5}\rceil)\), gives \(\mathbb E_p M_{p,e}^r\ll_r 1+B^{r/5}\) for each fixed \(0<r<5\): the low part is at most \(O(M_0^r)\), and the high part bounded by \(O_r(B\sum_{M>M_0}M^{r-6})=O_r(BM_0^{r-5})\). If \(M_0>N\) the low bound alone suffices. Take \(r=1,3\) to obtain (2). Directly evaluating (1) at \(M=\lceil X^{3/5+\epsilon}\rceil\) gives \(O(X^{1-5\epsilon}/e)\) exceptional primes and the stated density-one bound.

### Local consequences and moments

Equation (7) itself shows that outside at most \(O(H^4\log(2H)/(e\log X))\) primes in the dyad there is **no** equal-fibre triple of span at most \(H\), regardless of which unit residue or starting interval is chosen. In particular if \(H^4\log(2H)=o(eX)\), then on a relative density-one set of primes in the dyad every unit fibre has at most two rows in every physical interval of \(H+1\) consecutive rows. For fixed depth this applies, for example, to \(H=o((X/\log X)^{1/4})\).

For the local maximum \(M_{p,e}(N)\), normalize (1) by \(\#\{X\le p\le2X\}\asymp X/\log X\). This gives the sharper local tail \(O(N^4\log(2N/M)/(eXM^5))\) for \(M\ge4\), and in particular the same moment argument as for (8) gives
\[
 \mathbb E_p [M_{p,e}(N)^r]\ll_r
 1+\left(\frac{N^4\log(2N)}{eX}\right)^{r/5},
 \qquad 0<r<5.
\]
The constants are independent of the location of the maximizing interval.

## Scope

For a fixed integer shift \(c\), this includes actual exterior square contacts \(p^2\mid n!+c\) with \(n<p\) and \(p\nmid c\), by choosing \(e=2\) and \(a=-c\). The stronger maximum over residue and intervals costs nothing, and any higher common depth consumes proportionally more of the same finite resultant bank. The argument only constrains fibres with at least four rows (and directly all triples of bounded span); it cannot exclude one row per prime, so does not establish fixed-shift squarefree infinitude.

For context on the ordinary distribution problem see Garaev, Luca and Shparlinski, *Character sums and congruences with \(n!\)*, https://arxiv.org/abs/math/0403422, and Klurman and Munsch, *Distribution of factorials modulo p*, https://doi.org/10.5802/jtnb.974. The underlying resultant method and global mean bound were already recorded in the earlier repository note linked at the head; no priority claim is made.

## 5. Fixed polynomial-shift menus, ordinary and prime-power contacts

Building on the earlier fixed-polynomial normalization and rational-constant menu results, the resultant argument also works for a finite menu of nonzero fixed integer polynomials \(C_1,\ldots,C_\ell\), without a splitting or irreducibility assumption on the \(C_i\). The same common residue multiplier \(a_p\) may be chosen arbitrarily among the units modulo \(p^e\) at each prime. A row in a physical interval is now occupied if
\[
             n!\equiv a_p C_i(n)\pmod{p^e}
\tag{9}
\]
for at least one label \(i\). Such rows have \(C_i(n)\) a unit. Take the maximum over both the interval of length at most \(N\) and the common multiplier \(a_p\), and denote it by \(M_{p,e}^{\mathcal C}(N)\). Then there is a constant \(M_0\) depending only on the fixed menu and, for all sufficiently large \(X\), uniformly in \(e\ge1\) and \(M_0\le M\le N\le2X\),
\[
 \#\{X\le p\le2X:M_{p,e}^{\mathcal C}(N)\ge M\}
 \ll_{\mathcal C}
 \frac{N^4\log(2N/M)}{eM^5\log X}.
\tag{10}
\]
For \(M>N\) the count is zero. The moment and density-one conclusions in Section 4 therefore hold with constants depending on the menu, replacing a bounded small threshold by a menu-dependent constant. The special choice \(a_p=-1,e=2\) includes every actual square contact to any fixed polynomial translate \(n!+C_i(n)\).

The main additional point is to obtain nonzero resultants for the relevant polynomial products even though their constant terms are no longer \(-1\).

### 5.1. Large irreducible factor, and all other factors are nonphysical

Fix two menu polynomials \(A,B\), and write \(D=\max_i\deg C_i\). For integer \(s\ge1\) set
\[
               f_{s;A,B}(T)=P_s(T)A(T-1)-B(T+s-1).
\tag{11}
\]
Its degree is \(s+\deg A\) for sufficiently large \(s\), and its leading coefficient is the fixed leading coefficient of \(A\). We show that for all sufficiently large \(s\), uniformly over the finite list of pairs, it has one primitive irreducible factor \(G_{s;A,B}\in\mathbb Z[T]\) of degree in \([s-D,s+D]\), and all other nonconstant factors are linear \(T+j\) with \(0\le j<s\). These linear roots necessarily satisfy \(B(s-j-1)=0\). The content of \(f_{s;A,B}\) divides the leading coefficient of \(A\), and all linear factors can be chosen monic, so the leading coefficient of the remaining primitive factor also divides that of \(A\). Here and below constants depend only on the finite fixed menu. For \(D=0\) the same argument applies with no nonconstant small factors at all.

First let \(g\) be any nonconstant primitive integer divisor of \(f_{s;A,B}\), of degree \(d\le s-D-1\). At each integer \(-j\) with \(0\le j<s\) and \(B(s-j-1)\ne0\), the integer \(g(-j)\) divides \(-B(s-j-1)\) and hence satisfies \(|g(-j)|\ll_{\mathcal C}s^D\). There are at least \(s-D\) such distinct integers. Choose \(d+1\) of them in sorted order, skipping \(\Delta-1\) eligible points each time, where
\[
 \Delta=\left\lfloor\frac{s-D-1}{d}\right\rfloor \ge \frac{s}{4d}
\]
for sufficiently large \(s\); their actual integer spacing is at least \(\Delta\). The Lagrange interpolation formula for the leading coefficient gives
\[
 1\le |\operatorname{lc}(g)|
 \ll_{\mathcal C} s^D\Delta^{-d}
        \sum_{i=0}^d\frac1{i!(d-i)!}
 =O_{\mathcal C}\left(s^D\frac{(2/\Delta)^d}{d!}\right)
 \ll_{\mathcal C}s^D(8\exp(1)/s)^d.
\tag{12}
\]
The last step uses \(d!\ge(d/\exp(1))^d\). For sufficiently large \(s\), (12) is impossible for any \(d\ge D+1\), since the upper bound decreases in \(d\) and its value at \(D+1\) tends to zero. Thus every such divisor has degree at most \(D\).

There can be at most one irreducible factor (counting multiplicity) of degree \(>s-D-1\) because the total degree is at most \(s+D\). The sum of the degrees of all smaller irreducibles, counting multiplicity, is at most \(D\): otherwise some subproduct of them would have degree between \(D+1\) and \(2D\), which for large \(s\) is at most \(s-D-1\), contradicting (12). For \(D=0\), (12) already rules out every nonconstant divisor of degree \(\le s-1\). Hence the large factor must exist and is unique, with degree at least \(s-D\).

Now take any small irreducible primitive factor \(g\) of degree \(1\le d\le D\). For large \(s\), all \(B(s-j-1)\) for \(0\le j\le D\) are nonzero; evaluating at the first \(d+1\) of these points and interpolating every coefficient gives \(\|g\|_\infty\ll_{\mathcal C}s^D\). Consequently every complex root \(\alpha\) of \(g\), and all of its conjugates, have absolute value \(O_{\mathcal C}(s^D)\), by the elementary Cauchy root bound and the integer nonzero leading coefficient.

We claim that \(\alpha\in\{0,-1,\ldots,-(s-1)\}\). Suppose not. Since \(g\) is irreducible, \(g(-j)\ne0\) for each \(0\le j<s\) (a rational root of an irreducible polynomial would force degree one and be \(\alpha\)). The integer \(g(-j)\) has absolute value at least one. Factoring it over complex roots, with the bounds just obtained on its leading coefficient and the other roots, shows
\[
             |\alpha+j|\gg_{\mathcal C}s^{-O_D(1)}
             \quad(0\le j<s).
\tag{13}
\]
Also \(A(\alpha-1)\ne0\): if it vanished, (11) and \(f_{s;A,B}(\alpha)=0\) would force \(B(\alpha+s-1)=0\), which is impossible for large \(s\) since these arguments differ by \(s\) and the roots of the fixed finite menu lie in a common bounded disk. The integer resultant \(\operatorname{Res}(g,A(T-1))\) is then nonzero, so factoring it as \(\operatorname{lc}(g)^{\deg A}\prod_\beta A(\beta-1)\), over all roots \(\beta\) of \(g\), and bounding the other values polynomially in \(s\), gives
\[
             |A(\alpha-1)|\gg_{\mathcal C}s^{-O_D(1)}.
\tag{14}
\]
If \(A\) is a nonzero constant this inequality is immediate. The numerator \(B(\alpha+s-1)\) is \(O_{\mathcal C}(s^{O_D(1)})\). Therefore from (11),
\[
              |P_s(\alpha)|\ll_{\mathcal C} s^{O_D(1)}.
\tag{15}
\]

But the \(k\)-th smallest of the \(s\) distances \(|\alpha+j|\), \(0\le j<s\), is at least \((k-1)/2\) for \(k\ge2\): \(k\) distinct integers in a complex disk of radius \(r\) have real coordinates spanning at least \(k-1\), and at most \(2r\). Together with (13) for the smallest distance this yields
\[
             |P_s(\alpha)|
             \gg_{\mathcal C}
                  s^{-O_D(1)}(s-1)!/2^{s-1},
\tag{16}
\]
contradicting (15) for large \(s\). This proves the claim. An irreducible primitive polynomial with this integer root is, up to sign, the monic linear factor \(T+j\); substituting into (11) gives \(B(s-j-1)=0\). Thus all small factors are exactly of the required kind, with possible multiplicity allowed.

At any physical start \(u\) for a gap \(s\), \(1\le u\le p-s\). For every such discarded factor \(T+j\) its value \(u+j\) lies in \([1,p-1]\) and is a \(p\)-unit. The polynomial content is likewise a unit for sufficiently large \(p\), since it divides the fixed nonzero leading coefficient of \(A\). Consequently if \(f_{s;A,B}(u)\equiv0\pmod{p^e}\), then
\[
                    G_{s;A,B}(u)\equiv0\pmod{p^e}.
\tag{17}
\]
No reduction of the actual prime-power depth occurs.

### 5.2. Resultant height and separated triples

There is a constant \(L\ge2D+1\), depending only on the fixed menu, such that the preceding factorization holds for every \(s\ge L\), and all relevant roots \(\alpha\) of \(f_{s;A,B}\) satisfy \(|\alpha|\ll_{\mathcal C}s\). For the latter bound, let \(R\) contain the roots of all menu polynomials and let \(|\alpha|\ge4(s+R+1)\). Then
\[
 |P_s(\alpha)|\ge(|\alpha|-s)^s,\qquad
 \left|\frac{B(\alpha+s-1)}{A(\alpha-1)}\right|
       \ll_{\mathcal C} (1+|\alpha|)^D,
\]
because the numerator is of degree \(\le D\), the denominator is bounded below by the absolute leading coefficient of \(A\) times \((|\alpha|-1-R)^{\deg A}\), and the shifts have size at most \(s\). For all sufficiently large \(s\) these two estimates contradict (11) at a root. Hence the root bound follows, including roots of the large factor.

For \(L\le s<t\le H\) with \(t-s\ge L\), and arbitrary labels \(a,b,c\), the two irreducible primitive polynomials \(G_{s;C_a,C_b}\) and \(G_{t;C_a,C_c}\) have different degrees: the latter is at least \(t-D>s+D\), whereas the former is at most \(s+D\). Their integer resultant is thus nonzero. Both leading coefficients are bounded in terms of the fixed menu, all roots have absolute value \(O_{\mathcal C}(H)\), and both degrees are \(O_{\mathcal C}(H)\). By the product formula over pairs of roots the logarithm of the absolute resultant is \(O_{\mathcal C}(H^2\log(2H))\). Multiplying over the \(O_{\mathcal C}(H^2)\) separated gap and label patterns gives an integer resultant bank with logarithm
\[
                     O_{\mathcal C}(H^4\log(2H)).
\tag{18}
\]

Suppose the rows \(u-1,u+s-1,u+t-1\) satisfy (9), with labels \(a,b,c\) and a common multiplier \(a_p\), and with both successive gaps at least \(L\). Canceling the first factorial contact, using the common multiplier and unit shift values, gives exactly
\[
 f_{s;C_a,C_b}(u)\equiv f_{t;C_a,C_c}(u)\equiv0
                 \pmod{p^e}.
\]
By (17) the same holds for the two large factors. The determinant argument of Section 3 applies to them: for each fixed pattern and prime, \(k\) distinct physical starts have distinct residues and consume at least \(ek\) resultant valuation. For sufficiently large \(p\) their leading coefficients are units, so \(k\) is at most the smaller degree by reduction modulo \(p\); this verifies the Vandermonde completion's degree hypothesis. Thus the total number of separated labeled triples of span at most \(H\), across all primes in the dyad and all common multipliers, is bounded by
\[
                 O_{\mathcal C}(H^4\log(2H)/(e\log X)).
\tag{19}
\]
For a fixed \(p,u,s,t,a,b,c\), the common multiplier \(a_p\) is uniquely determined by \((u-1)!/C_a(u-1)\) modulo \(p^e\) if the first label qualifies. Therefore no extra factor for the multiplier is needed.

### 5.3. Packing

If \(M_{p,e}^{\mathcal C}(N)\ge M\), choose \(M\) occupied rows in one interval and one witnessing label per row for the common multiplier. Greedily retain the earliest row, then remove it and every row less than \(L\) physical positions later, and repeat. Each retained row consumes at most \(L\) original rows; hence at least \(R\ge M/L\) remain, all successive gaps at least \(L\).

For \(M\ge4L\), the consecutive-triple packing in Section 4 gives at least \(R/4\ge M/(4L)\) separated triples of span at most \(\lceil8N/R\rceil\le\lceil8LN/M\rceil\). Equation (19) now proves (10), with a constant depending only on the menu. The same local tail normalization and moment integration apply after ignoring \(M<4L\). Also if \(H^4\log(2H)=o(eX)\), then on a relative density-one set of primes there is no such separated triple of span at most \(H\), so the greedy argument shows every common-multiplier menu fibre has at most \(2L\) occupied rows in every physical interval of \(H+1\) consecutive rows.

This is a theorem for actual simultaneous contacts with a *fixed* finite menu of polynomial shifts (and an arbitrary common unit multiplier). The earlier aggregate moving-polynomial digit theorem has different strength and allows p-dependent coefficients, but is only a necessary digit condition. Neither theorem rules out an isolated square owner of a fixed shift.

## 6. Uniform growth of menu height (the menu may change between dyads)

The fixed-menu estimates can be made uniform over menus of bounded degree even when their coefficients and number grow with the prime scale. More precisely, fix \(D\ge0,\beta>0\), let
\[
 E=D+\lceil\beta\rceil,\qquad
 L=\max\{L_{D,\beta},\,\lceil B^{1/\beta}\rceil\}
\]
where \(L_{D,\beta}\) is a sufficiently large integer specified by the estimates below. Let a given prime dyad \([X,2X]\) have a menu of \(m\ge1\) nonzero integer polynomials of degrees \(\le D\) and coefficient absolute values \(\le B\), where \(B\ge1\). The menu must be fixed across primes in that dyad; it can otherwise be chosen arbitrarily and may change from dyad to dyad. The common unit multiplier \(a_p\) in (9) can still depend arbitrarily on \(p\).

Then uniformly over \(e\ge1\), \(4L\le M\le N\le2X\), we have
\[
 \#\{X\le p\le2X:M_{p,e}^{\mathcal C}(N)\ge M\}
 \ll_{D,\beta}\frac{m^3L^5N^4\log(2LN/M)}{eM^5\log X}.
\tag{20}
\]
If \(M>N\) the exceptional set is empty. No assumption \(p>B\) or on the leading coefficients modulo \(p\) is needed.

To prove this, use the same \(f_{s;A,B_1}\) of (11), where \(A,B_1\) are two menu polynomials (the notation \(B_1\) avoids confusion with the coefficient bound \(B\)). For \(s\ge L\) every menu coefficient is bounded by \(s^\beta\). At the at least \(s-D\) integers \(-j\) where \(B_1(s-j-1)\ne0\), a primitive divisor \(g\) of degree \(d\le s-D-1\) satisfies \(|g(-j)|\ll_D s^{D+\beta}\), since it divides that nonzero integer value. The leading-coefficient interpolation bound (12) now reads
\[
             1\ll_D s^{D+\beta}(8\exp(1)/s)^d.
\]
For sufficiently large \(s\) depending only on \(D,\beta\), this is impossible for all \(d\ge E+1\); the right-hand side decreases in \(d\) and its value at \(E+1\) tends to zero. Hence every such divisor has degree at most \(E\). Taking \(L_{D,\beta}>D+2E+1\) and \(>3D+1\), the same degree-subproduct argument as in Section 5 shows that all the low-degree irreducible factors together have degree \(\le E\), and there is exactly one remaining large irreducible primitive factor of degree between \(s-E\) and \(s+D\).

Every small primitive irreducible factor \(g\) has degree \(d\le E\). For the coefficient interpolation now choose its \(d+1\) points among \(0,-1,\ldots,-(E+D)\), where at most \(D\) of the values \(B_1(s-j-1)\) vanish. These points are all distinct and from a fixed finite set depending only on \(D,\beta\). Interpolating gives \(\|g\|_\infty\ll_{D,\beta}s^{D+\beta}\), so its leading coefficient and the absolute values of all its roots are \(O_{D,\beta}(s^{D+\beta})\). (When \(D+\beta>0\) this also absorbs the constant in the Cauchy root bound.)

We may discard any small irreducible \(g\) that divides \(A(T-1)\) over \(\mathbb Q[T]\): since \(g\) is primitive, its divisibility is integral by Gauss's lemma. Thus at any actual comparison, \(A(u-1)\) being a \(p\)-unit implies \(g(u)\) is a \(p\)-unit. This remains true for stripping any multiplicity of \(g\) in \(f_{s;A,B_1}\).

For any other small factor, every complex root \(\alpha\) of \(g\) has \(A(\alpha-1)\ne0\) by irreducibility. Suppose \(\alpha\notin\{0,-1,\ldots,-(s-1)\}\). The two arguments (13) and (14) give uniform lower bounds \(s^{-O_{D,\beta}(1)}\), with positive constants depending only on \(D,\beta\). Indeed \(g(-j)\) and \(\operatorname{Res}(g,A(T-1))\) are nonzero integers, the leading coefficient of \(g\) and all conjugate root sizes are bounded by fixed powers of \(s\), and the coefficients of \(A\) are also bounded by \(s^\beta\). Similarly the numerator \(B_1(\alpha+s-1)\) is bounded by a fixed power of \(s\). The sorted-distance product lower bound (16) therefore contradicts the polynomial upper bound (15), uniformly for all sufficiently large \(s\) depending only on \(D,\beta\). Thus such a factor is necessarily monic linear up to sign, \(T+j\) with \(0\le j<s\); its value \(u+j\) is a unit at every physical start \(1\le u\le p-s\).

We have proved directly that **every low factor of \(f_{s;A,B_1}\) is a unit at an actual pair contact**, either as a divisor of its first shift or as a nonphysical linear factor. The content of \(f_{s;A,B_1}\) is also a unit there, even if \(p\) divides the original leading coefficient of \(A\). Indeed an actual contact makes both individual shift values units, hence the reduced polynomials \(\bar A,\bar B_1\) are nonzero. As \(s>D\), the monic \(P_s\) gives \(\deg(P_s\bar A(T-1))=s+\deg\bar A>D\ge\deg\bar B_1(T+s-1)\), so the reduction of \(f_{s;A,B_1}\) is not the zero polynomial and its content is not divisible by \(p\). Therefore every actual contact still implies (17) at full depth. The large factor is primitive, so its reduction is nonzero regardless of whether its leading coefficient reduces to zero; the number of distinct roots modulo \(p\) is at most its degree, sufficient for the Vandermonde argument.

For completeness the complex roots of \(f_{s;A,B_1}\) satisfy \(|\alpha|=O_D(s+B)\) uniformly for sufficiently large \(s\). The roots of each menu polynomial have absolute value at most \(1+B\), by the integer leading coefficient and Cauchy root bound. If \(|\alpha|\ge 8(s+B+2)\), the factored denominator gives
\[
 |A(\alpha-1)|\ge (|\alpha|/2)^{\deg A}
\]
since its leading coefficient is a nonzero integer, while
\[
 |B_1(\alpha+s-1)|\le (D+1)B(2|\alpha|)^D.
\]
Since \(B<|\alpha|\), the ratio is at most \(O_D(|\alpha|^{D+1})\). The product \(|P_s(\alpha)|\ge (|\alpha|-s)^s\ge(7|\alpha|/8)^s\) exceeds that ratio for sufficiently large \(s\) depending only on \(D\), uniformly in the given range. This contradicts the root identity (11). The same root bound holds for the large factor. Its absolute leading coefficient is at most \(B\), since its integral primitive factorization divides (11).

Enlarge \(L_{D,\beta}\) so that \(L>D+E\). For two gaps \(L\le s<t\le H\), \(t-s\ge L\), the respective large factors have different degrees, because \(t-E>s+D\). Their resultant is nonzero. The common coefficient bound obeys \(B\le s^\beta\le H^\beta\) and their roots are bounded by \(O_D(H+H^\beta)\); their degrees are \(O_D(H)\). The pair-of-roots resultant formula therefore gives a logarithmic height \(O_{D,\beta}(H^2\log(2H))\), including leading-coefficient terms. Across the \(O(m^3H^2)\) labeled gap patterns the total bank cost is \(O_{D,\beta}(m^3 H^4\log(2H))\). No resultant factor falsely induced by a shared removed root contributes to this bank; the two retained irreducibles have distinct degrees.

Use the same full-depth Sylvester determinant counting for these separated patterns. Every actual triple consumes at least \(e\) resultant valuation (starting points remain distinct modulo \(p\) as physical rows), and the common unit multiplier is uniquely determined by the first row and its label. Greedy packing with minimum gap \(L\) retains \(R\ge M/L\) rows, giving at least \(M/(4L)\) separated triples with span at most \(H=\lceil8LN/M\rceil\). The resultant bank bound divided by \(e\log X\) and \(M/(4L)\) gives (20).

In particular, normalizing by the number of primes in the dyad and integrating the tail, for fixed \(0<r<5\),
\[
 \mathbb E_p[M_{p,e}^{\mathcal C}(N)^r]
 \ll_{D,\beta,r}
 L^r\left[1+\left(\frac{m^3N^4\log(2N)}{eX}\right)^{r/5}\right].
\tag{21}
\]
Here the threshold \(4L\) handles the low part, and for \(M\ge4L\) the logarithm in (20) is \(\le\log(2N)\). Equation (21) is valid even if \(4L>N\), in which case the low bound suffices.

As a concrete asymptotic case, suppose \(B\le X^\gamma\), \(m\le X^\xi\), for fixed \(\gamma,\xi\ge0\). Choose a fixed \(\beta\) with \(\gamma/\beta<\epsilon/2\) (any sufficiently large \(\beta\) if \(\gamma=0\)). Then \(L\ll_{D,\beta}X^{\gamma/\beta}\). For globally maximizing intervals \(N=\lfloor2X\rfloor\), (20) at \(M=\lceil X^{3/5+3\xi/5+\epsilon}\rceil\) yields at most \(O_{D,\beta,\epsilon}(X^{1-5\epsilon/2}/e)\) exceptional primes, since the \(L^5\) cost is bounded by \(O(X^{5\gamma/\beta})\). If the chosen \(M>N\) the claim is automatic. Thus on a relative density-one set of primes the maximum is \(O(X^{3/5+3\xi/5+\epsilon})\), uniformly over such dyad-fixed menus. In particular the fixed-menu exponent is unchanged for a single polynomial permitted to vary between dyads with arbitrary fixed polynomial-height growth in \(X\). For \(\xi\ge2/3\) this exponent is not nontrivial, as expected.

The uniformity here is over the common menu chosen for each dyad, not over independent choices of coefficient lists at each prime after the resultant bank is built. The theorem concerns actual prime-power contacts and includes simultaneous shifts, but remains an averaged high-fibre bound, not a singleton exclusion.

## 7. Logarithmic height threshold for general polynomial menus

The separation threshold in Section 6 can be improved to
\[
 D\ \text{fixed},\qquad
 L=\left\lceil K_D\left(1+\frac{\log(2B)}{\log\log(3B)}\right)\right\rceil
\tag{22}
\]
for a sufficiently large constant \(K_D\) depending only on \(D\). Here \(B\ge1\), and \(\log\log(3B)>0\). The tail (20) and moment (21) hold with this \(L\), with implied constants depending only on \(D\) (and \(r\) for the moment). As in Section 6, the menu can vary across dyads but not independently across primes within the dyad. This matches the logarithmic-height scale of the [earlier repository rational-constant menu theorem](factorial-residue-fibre-average.md), now for general polynomial menus. Our proof uses the Mahler measure of the low factors and their norm equation rather than bounding each shift evaluation separately.

We use the standard Mahler measure \(M(G)=|a|\prod_\alpha\max(1,|\alpha|)\) for a nonzero polynomial \(G=a\prod_\alpha(T-\alpha)\) over \(\mathbb C\). It is multiplicative, at least one for nonzero integer polynomials, and bounded above by the sum of the absolute values of the coefficients (e.g. Jensen's formula on the unit circle). Also
\[
 |\operatorname{Res}(F,G)|\le 2^{(\deg F)(\deg G)}
              M(F)^{\deg G} M(G)^{\deg F},
\tag{23}
\]
by \(|\alpha-\beta|\le2\max(1,|\alpha|)\max(1,|\beta|)\) and the product formula over pairs of roots.

Fix the constants below by taking \(K_D\) sufficiently large. In particular we can make \(\log((D+1)B)/(s\log s)\) as small as desired, uniformly in \(B\ge1,s\ge L\), and ensure \(s\) is larger than any prescribed constant depending only on \(D\). To verify the uniformity, as \(B\to\infty\), the right side of (22) is asymptotic to \(K_D\log B/\log\log B\), so its product with its own logarithm is asymptotic to \(K_D\log B\); the bounded remaining \(B\)-range is absorbed by increasing \(K_D\). The function \(s\log s\) is increasing for \(s>1\).

### 7.1. Low factors and their Mahler measures

For two menu labels with polynomials \(A,B_1\) of coefficient height \(\le B\), consider \(f_{s;A,B_1}\) of (11), \(s\ge L\). The interpolation at the at least \(s-D\) nonzero integer values from Section 6 yields for any primitive nonconstant divisor \(g\) of degree \(d\le s-D-1\)
\[
    1\le (D+1) B s^D(8\exp(1)/s)^d.
\]
For \(s\) sufficiently large, \(\log(s/(8\exp(1)))\ge\tfrac12\log s\). Define
\[
 E_s=\left\lceil 2\left(\frac{\log((D+1)B)}{\log s}+D\right)\right\rceil .
\]
Thus all such divisors have \(d\le E_s\), with \(E_s\) nonincreasing in \(s\). By (22) we may ensure \(E_s\le s/4\), \(2E_s\le s-D-1\), and \(E_L+D<L\). The same subproduct argument proves that the total degree of all low factors is at most \(E_s\): otherwise a product of small irreducibles of degree in \([E_s+1,2E_s]\) would contradict the bound on divisors. The total degree of \(f_{s;A,B_1}\) is \(s+\deg A\); two factors of degree at least \(s-D\) would exceed it for large \(s\). Hence there is exactly one remaining primitive irreducible factor \(G_{s;A,B_1}\), with degree between \(s-E_s\) and \(s+D\).

Take any low irreducible primitive factor \(g\) of degree \(1\le d\le E_s\). For its coefficient interpolation choose \(d+1\) points among \(0,-1,\ldots,-(d+D)\) avoiding the at most \(D\) zeros of \(B_1(s-j-1)\); these indices are within \(0\le j<s\) because \(d+D<s\). The chosen values of \(g\) have absolute value \(\le(D+1)Bs^D\). For the Lagrange basis polynomial at the \(i\)-th sorted point, the sum of its absolute numerator coefficients is at most \((d+D+1)^d\), and the absolute denominator is at least \(i!(d-i)!\). Therefore
\[
  M(g)\le\|g\|_1
  \le (D+1)Bs^D\frac{[2(d+D+1)]^d}{d!}
  \le (D+1)Bs^D [2\exp(1)(D+2)]^d.
\tag{24}
\]
In particular \(\log M(g)\ll_D 1+\log B+\log s+d\).

### 7.2. Norm equation eliminates every physically spurious low factor

As in Section 6, if \(g\mid A(T-1)\), its value is automatically a \(p\)-unit at any actual pair contact. Otherwise irreducibility implies the resultant against \(A(T-1)\) is nonzero. Write \(g=a\prod_{\alpha}(T-\alpha)\), where \(d=\deg g\) and the product is over complex roots. Suppose that no root is a negative integer \(-j\) with \(0\le j<s\) (a single such root would give the linear factor \(T+j\), already nonphysical). Each integer \(g(-j)\ne0\), so for each root \(\alpha\)
\[
1\le |g(-j)|=
 |a|\,|\alpha+j|\!\!\prod_{\alpha'\ne\alpha}\!\!|\alpha'+j|
 \le |\alpha+j|(s+1)^{d-1}M(g).
\]
Here \(|\alpha'+j|\le(s+1)\max(1,|\alpha'|)\), and omitting one max factor from the product only decreases it. The smallest of the distances to the \(s\) consecutive integers therefore is at least \((s+1)^{-(d-1)}M(g)^{-1}\); the \(k\)-th smallest is at least \((k-1)/2\) for \(k\ge2\). Consequently at **every** root \(\alpha\)
\[
   |P_s(\alpha)|\ge
 \frac{(s-1)!}{2^{s-1}(s+1)^{d-1}M(g)}.
\tag{25}
\]

On the other hand the norm equation at all roots of \(g\) gives
\[
 \prod_\alpha|P_s(\alpha)|=
 \frac{\prod_\alpha|B_1(\alpha+s-1)|}
      {\prod_\alpha|A(\alpha-1)|}.
\]
The denominator is at least \(|a|^{-\deg A}\) by the nonzero integer resultant \(\operatorname{Res}(g,A(T-1))\). For the numerator, each \(|B_1(\alpha+s-1)|\le(D+1)B(s+1)^D\max(1,|\alpha|)^D\), since \(\max(1,|\alpha+s-1|)\le(s+1)\max(1,|\alpha|)\). Hence
\[
 \prod_\alpha|P_s(\alpha)|
 \le [(D+1)B(s+1)^D]^d M(g)^D |a|^{\deg A-D}
 \le [(D+1)B(s+1)^D]^d M(g)^D .
\tag{26}
\]
Combining (25) across all \(d\) roots with (26) and taking \(d\)-th roots yields
\[
 \frac{(s-1)!}{2^{s-1}}
       \le (D+1)B(s+1)^{D+d-1}M(g)^{1+D/d}.
\tag{27}
\]
By (24),
\[
 \log(\text{right side of (27)})\ll_D
   1+\log B+(D+d)\log(s+1)+d
 \ll_D 1+\log B+\log s,
\]
where we used \(d\le E_s\ll_D1+\log B/\log s\). The logarithm of the left side of (27) is \((1+o(1))s\log s\) by Stirling's estimate. This contradicts (22) for sufficiently large \(K_D\), uniformly in the coefficient height. Therefore every low factor either divides \(A(T-1)\) or is a physically nonoccurring monic linear factor \(T+j\), \(0\le j<s\). The stripping at full depth, including the content argument even if \(p\) divides an original leading coefficient, is exactly as in Section 6.

### 7.3. Resultant budget with logarithmic height

For separated gaps \(s\ge L,t-s\ge L\), the retained irreducibles have different degrees because
\[
 \deg G_{t;A,C}\ge t-E_t\ge t-E_L>s+D\ge\deg G_{s;A,B_1}.
\]
Their resultant is nonzero. The coefficient sum of \(f_{s;A,B_1}\) is at most
\[
 \|f_{s;A,B_1}\|_1
 \le (D+1)B\{2^D s!+(s+1)^D\},
\]
using \(\|P_s\|_1=P_s(1)=s!\), submultiplicativity of the coefficient sum, \(\|A(T-1)\|_1\le(D+1)B2^D\), and \(\|B_1(T+s-1)\|_1\le(D+1)B(s+1)^D\). Since all integer factors have Mahler measure at least one, multiplicativity gives \(M(G_{s;A,B_1})\le M(f_{s;A,B_1})\le\|f_{s;A,B_1}\|_1\). The logarithm of this bound is \(O_D(s\log s)\) by (22). Formula (23) for the distinct-degree factors at \(s,t\le H\) therefore gives logarithmic resultant size \(O_D(H^2\log(2H))\); no large complex-root radius estimate is necessary.

The resultant bank cost, valuation per actual triple, and greedy packing are now exactly the same as in Section 6 with the new \(L\) of (22). This proves the logarithmic threshold in (20) and (21). In particular for coefficient height \(B\le X^\gamma\) with any fixed \(\gamma\), the threshold is only \(O_{D,\gamma}(1+\log X/\log\log(3X))\), not a positive power of \(X\). If the menu is of size \(m\le X^\xi\), the global moment norm for fixed \(0<r<5\) is at most
\[
 O_{D,\gamma,r}\!\left((1+\log X/\log\log(3X))
 [1+X^{3/5+3\xi/5}(\log X/e)^{1/5}]\right).
\]
Arbitrary fixed polynomial-height growth therefore costs only this logarithmic factor relative to a fixed menu. The statement remains an averaged high-fibre bound for actual congruences, not a fixed-shift singleton exclusion.

### 7.4. Removing the height penalty above the short-gap threshold

The earlier repository [rational target menu theorem](factorial-residue-fibre-average.md) already charged small gaps by polynomial degree. The same idea can remove the \(L^5\) penalty in (20) for the present general polynomial menu, at the cost of a threshold \(O_D(1+m^2L^2)\), where \(L\) is from (22).

Indeed if \(M_{p,e}^{\mathcal C}(N)\ge M\), choose \(M\) occupied rows and one witnessing label each in a physical interval of length \(N\), for the common multiplier. Greedily retain with minimum gap \(D+1\), leaving \(R\ge M/(D+1)\) rows. For any consecutive retained pair with gap \(D+1\le s<L\) and labels \(A,B_1\), we have the actual transfer congruence \(f_{s;A,B_1}(u)\equiv0\pmod{p^e}\). At any witnessing pair, the reductions of \(A\) and \(B_1\) are nonzero because their evaluated values are units. Since \(s>D\), the reduction of \(f_{s;A,B_1}\) is nonzero and its degree at most \(s+D\), so there are at most \(s+D\) distinct physical previous starts at a prime for this gap and label pair. Summing over \(s<L\) and \(m^2\) labels bounds the short consecutive pairs by \(O_D(m^2L^2)\). Each such pair occurs in at most two consecutive triples, so if \(M\ge K'_D(1+m^2L^2)\) with sufficiently large fixed \(K'_D\), the number of retained consecutive triples spoiled by short gaps is at most \(R/4\), and \(R\ge8\).

The sum of the spans of all retained consecutive triples is at most \(2N\). Set \(H=\lceil16(D+1)N/M\rceil\); at most \(2N/H\le M/[8(D+1)]\le R/8\) of those triples have span \(>H\). The \(R-2\) original triples, after removing at most \(R/4+R/8\) spoiled ones, leave at least \(R/4\gg_D M\) separated triples of span \(\le H\), all successive gaps \(\ge L\). In particular if \(H<2L\) such a high fibre is impossible. Otherwise the same §7 bank cost \(O_D(m^3 H^4\log(2H))\) applies and the full-depth resultant argument gives
\[
 \#\{X\le p\le2X:M_{p,e}^{\mathcal C}(N)\ge M\}
 \ll_D \frac{m^3 N^4\log(2N/M)}{eM^5\log X},
 \qquad K'_D(1+m^2L^2)\le M\le N.
\]
Compared to (20), the factor \(L^5\) has disappeared. Normalizing by the number of primes and integrating the tail gives, for fixed \(0<r<5\),
\[
 \mathbb E_p[M_{p,e}^{\mathcal C}(N)^r]
 \ll_{D,r}
 (1+m^2L^2)^r+
 \left(\frac{m^3N^4\log(2N)}{eX}\right)^{r/5}.
\]
Both bounds hold uniformly for every menu fixed across each dyad, with arbitrary common p-dependent unit multiplier, degrees≤D, height≤B and e≥1. If \(m\) is fixed and \(B\le X^\gamma\) for fixed \(\gamma\), the first term is just polylogarithmic in the global fibre moment norm and the second term is the original \(X^{3/5}(\log X/e)^{1/5}\). More generally \(m\le X^\xi\), \(\xi<3/7\), and polynomial \(B\), fixed depth \(e\), make the \(m^2L^2\) threshold negligible relative to \(X^{3/5+3\xi/5}(\log X)^{1/5}\). This is an extension of the earlier rational-target packing to general polynomial menus, not a new core resultant technique, and not a singleton exclusion.
