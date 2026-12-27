# Elementary linear tame-grid rank for actual ordinary cofactor words

AI-assisted unconditional partial result, 27 December 2026. This is a stronger, elementary replacement for the polynomial-size tame-grid restriction in [the parity-rigidity theorem](shifted-power-actual-cofactor-parity-rigidity.md). It gives a rank bound proportional to the entire available number of tame steps, with no polylogarithmic or exponential-sum loss, and applies to every ordinary prime at a true reciprocal prefix. It constrains the power-spectrum of a genuine short integral recurrence, not arbitrary singleton square owners.

Fix an odd ordinary prime \(p\), put \(d=\operatorname{ord}_p2\), and assume \(v_p(2^d-1)=1\). Write \(\beta=(2^d-1)/p\bmod p\ne0\). For an initial integer \(R_0\) coprime to \(p\), define the true nonzero remainders \(R_i=2^iR_0\bmod p^2\in[1,p^2-1]\) and canonical bits \(a_i=\lfloor 2R_i/p^2\rfloor\). In particular these are the digits in any block of the canonical reciprocal prefix of an actual quotient \((2^n+c)/p^2\), discarding the final \(O_c(1)\) correction as proved in the earlier papers.

## 1. Elementary doubling escape from all small rational neighborhoods

Let \(B\ge1\) be an integer with \(B<p\), let \(t\ge4B+1\) be an integer, and put
\[
                  K=\lceil\log_2(pB)\rceil+2 .
\]
For any sequence \(\alpha_i\in\mathbb R/\mathbb Z\) of nonzero rational points of denominator \(p\) related by \(\alpha_{i+1}=2\alpha_i\bmod1\), among every \(K\) consecutive indices there is one with
\[
                  \|q\alpha_i\|\ge \frac{1}{t-B}
                                  \quad(1\le q\le B).        \tag{1}
\]
Here \(\|\cdot\|\) is distance to the nearest integer.

Indeed suppose all those phases are bad. At each phase choose a reduced rational center \(u_i/v_i\bmod1\) with \(1\le v_i\le B\) and a signed centered error \(e_i\) satisfying
\[
  \alpha_i\equiv u_i/v_i+e_i\pmod1,\qquad
                         |e_i|<\frac{1}{v_i(t-B)} .
\]
Such a center follows from the failing inequality after reducing the fraction. The next chosen center must be the double of the preceding one modulo 1. Otherwise their circular distance is at least \(1/(v_i v_{i+1})\) (the denominator of the doubled center divides \(v_i\)), while it is at most
\[
    2|e_i|+|e_{i+1}|<
    \frac{2v_{i+1}+v_i}{v_iv_{i+1}(t-B)}
    \le \frac{3B}{v_iv_{i+1}(t-B)}
    < \frac1{v_iv_{i+1}}.
\]
Since \(t-B\ge3B+1\ge4\), both \(2e_i\) and \(e_{i+1}\) are strictly inside \((-1/2,1/2)\). Their congruence modulo 1 is therefore equality. All consecutive errors double exactly. They are nonzero because the true denominator \(p\) exceeds \(B\); the first absolute error is at least \(1/(pB)\). After \(K-1\) doublings this contradicts \(|e_i|<1\). This proves (1) with no subgroup equidistribution assumption.

## 2. Exact circle-net lemma at a good phase

Suppose \(\alpha\) of denominator \(p>B\) satisfies (1). Then for every initial point \(z\) the first \(t\) points
\[
                         z+j\alpha\bmod1,\quad 0\le j<t
\]
have maximal circular gap at most
\[
                    g_B(\alpha)=\min_{1\le q\le B}\|q\alpha\|.       \tag{2}
\]
For completeness choose the first denominator \(q>B\) of a continued-fraction convergent \(a/q\) of \(\alpha\in(0,1)\), and let \(q'\le B\) be the preceding denominator, with numerator \(a'\). The usual determinant identity is \(a q'-a' q=\pm1\); their errors \(e=q\alpha-a\), \(e'=q'\alpha-a'\) have opposite signs (allow \(e=0\) at the final rational convergent), with \(|e'|\le1/q\) and \(|e|\le|e'|\). These identities follow immediately from the standard continued-fraction recursions, or from the determinant identity and opposite ordered convergents for the two error inequalities. If \(q>t-B\), then \(\|q'\alpha\|\le|e'|\le1/q<1/(t-B)\), contradicting (1). Thus \(q+q'\le t\).

Also \(|e'|=g_B(\alpha)\): to prove the required lower bound, take any integer pair \((m,h)\) with \(1\le h\le B<q\), and write it in the unimodular basis of the two convergent pairs \((a',q'),(a,q)\). If the first coefficient is zero, \(h\) is a multiple of \(q\), impossible. If the second coefficient is zero, the absolute error is at least \(|e'|\). If both are nonzero with opposite signs, the errors add in absolute value because \(e',e\) have opposite signs (or \(e=0\)). If both have the same sign, \(h\ge q+q'\) or \(h<0\), impossible. Hence \(|h\alpha-m|\ge|e'|\). Applying this to nearest integers gives the lower bound for every \(h\), including \(q'\), while \(\|q'\alpha\|\le|e'|\) gives equality.

Finally the first \(q+q'\) orbit points have gaps at most \(|e'|\). When \(e'>0>e\), on indices \(0,\ldots,q+q'-1\) the permutation \(j\mapsto j+q'\bmod(q+q')\) moves in the positive circle orientation by \(e'\) for \(j<q\), and by \(-e\) otherwise. It is a single cycle by coprimality, and the sum of its positive distances is exactly \(q e'+q'(-e)=1\) by the determinant identity. Thus it traces one complete circle in increasing order, and its steps are exactly the circular gaps. The case \(e'<0<e\) is identical with reversed orientation. If \(e=0\), then \(q=p\), \(|e'|=1/p\) by that same determinant and the first \(p\) orbit points form the uniform mesh. Further points cannot increase the maximal gap. This proves (2).

## 3. Linear finite-window rank over the tame-step grid

Let \(R\ge0\) be an integer with \(R+1<p\), and put
\[
          B=R+1,\quad t=4R+5,\quad K=\lceil\log_2(pB)\rceil+2 .
\]
On any interval \(I\) of \(W\) consecutive canonical bits assume
\[
                            W\ge K+(5R+5)d .                 \tag{3}
\]
The matrix over \(\mathbb F_2\) with columns indexed by \(j=0,\ldots,R\) and rows indexed by **all** starts \(i\) for which \(i,i+Rd\in I\), with entries \(a_{i+jd}\), has full column rank \(R+1\). More strongly no nonempty subset of those columns has constant parity over these starts.

Here is the proof for even subsets on a rectangle of starts first. Fix any nonempty \(\mathcal S\subseteq\{0,\ldots,B\}\) of even size, and write \(f(x)=(-1)^{\lfloor2\{x\}\rfloor}\). At a consecutive phase start \(i\), let \(x_i=R_i/p^2\) and \(y_i=\{\beta R_i/p\}\); the identity
\[
     2^{jd}\equiv 1+j\beta p\bmod p^2
\]
gives its actual sign at stride \(jd\) as \(f(x_i+jy_i)\). Along the \(d\)-step orbit of that phase one has
\[
     x_{i+kd}=\{x_i+ky_i\},\qquad y_{i+kd}=y_i
\]
for all \(k\ge0\). The parity product \(G(x)=\prod_{j\in\mathcal S} f(x+jy_i)\) is periodic with period \(1/2\), since \(f(x+1/2)=-f(x)\) and the support size is even. It descends to a sign-valued function \(H(z)=G(z/2)\) on the doubled circle. There its boundaries are the distinct points \(-j\alpha_i\bmod1\), \(j\in\mathcal S\), where \(\alpha_i=2y_i\bmod1\); they are distinct because \(p>B\) and \(\alpha_i\) has denominator \(p\). Crossing any one toggles exactly one factor, so both signs occur on its consecutive open boundary arcs. The arcs each have length at least \(g_B(\alpha_i)\) by (2)'s definition.

Among the first \(K\) consecutive phase starts within the block, select one satisfying (1), since these \(\alpha_i\) double and have denominator \(p\). The first \(t\) doubled starting positions \(z_k=\{2x_i+k\alpha_i\}\) then have maximal gap \(\le g_B(\alpha_i)\). No \(z_k\) equals a boundary: it has denominator \(p^2\), as its numerator is nonzero modulo \(p\), whereas every boundary has denominator dividing \(p\). Every open arc between consecutive boundaries must therefore contain a sample point. Indeed an arc of length at least \(g_B(\alpha_i)\) with no sample in its interior and neither endpoint sampled would sit strictly inside a sample gap exceeding that bound. Both parities appear among the \(t\) starts of this good phase. This proves that no such even subset has constant parity on the full \(K\)-phase, \(t\)-step rectangle.

Now suppose a nonempty subset of the original \(R+1\) columns has constant parity for all valid starts. Denote its nonzero support polynomial in \(\mathbb F_2[T]\) by \(A(T)\), of degree \(\le R\). Its derived polynomial \((1+T)A(T)\) is nonzero and has even support, since its value at 1 is zero, and degree at most \(B=R+1\). For each of the first \(K\) consecutive phase starts within the block and each \(0\le k<t\), compare the assumed constant parities at stride starts \(i+kd\) and \(i+(k+1)d\); their sum gives zero parity on the derived support. All needed bits fit by (3): the maximal index relative to the block start is
\[
               (K-1)+(t+R)d = (K-1)+(5R+5)d\le W-1 .
\]
This contradicts the even-subset result. In particular the kernel of the original binary matrix is zero, proving full rank. This is a finite, pointwise statement, with no assumption on prime height or tame rank; a long grid only applies if it fits the actual word.

## 4. Exact compulsory dimensional capacity of any stable characteristic under the tame-power map

Suppose a genuine canonical bit block of length \(W\) satisfies a monic integral characteristic \(Q(T)\), with all recurrences valid throughout that block. Assume \(Q(0)\ne0\); this is precisely the stable case of [the Mahler-saturated rank theorem](shifted-power-mahler-saturated-local-rank.md). In complex roots write
\[
     Q(T)=\prod_\lambda(T-\lambda)^{b_\lambda},\qquad
             Q_d(T)=\prod_\zeta (T-\zeta)^{\max_{\lambda^d=\zeta}b_\lambda},
\]
where the second product runs over the distinct powers \(\zeta=\lambda^d\). It is monic integral because these roots are algebraic integers and the construction is Galois invariant. Moreover \(Q\mid Q_d(T^d)\) in \(\mathbb Q[T]\): at every nonzero \(\lambda\) the substitution \(T\mapsto T^d\) has nonzero derivative and preserves the required root multiplicity. Thus the actual block satisfies the tame-step recurrence \(Q_d(S^d)=0\) on its valid windows by polynomial multiplication (the quotient lies in \(\mathbb Q[T]\)). The monic integral polynomial \(Q_d\) has nonzero reduction modulo 2.

Consequently its degree \(r_d\) must obey the exact alternative
\[
 r_d+1\ge p\quad\text{or}\quad
           W<\lceil\log_2(p(r_d+1))\rceil+2+(5r_d+5)d .       \tag{4}
\]
Indeed otherwise (3) would prohibit the nonzero mod-2 recurrence. More generally any tame-step positive multiple \(D=d h\) with \(p\nmid h\) remains ordinary, with the same proof replacing \(d,\beta\) by \(D,(2^D-1)/p\bmod p\). Hence (4) applies to the dimension of the \(D\)-power characteristic for every such \(D\), using \(D\) in its right side. This uses only the binomial wild step and the doubling relation, not that \(D\) is the least tame order.

For the low rational-rank branch whose exact characteristic \(Q=\prod_m\Phi_m(T)^{b_m}\) is entirely cyclotomic, its tame-power dimension is explicitly
\[
                 r_D=\sum_{\ell} \varphi(\ell)
                             \max_{m:m/\gcd(m,D)=\ell} b_m . \tag{5}
\]
Indeed taking the \(D\)-th power maps all primitive \(m\)-th roots onto the primitive \(\ell\)-th roots with \(\ell=m/\gcd(m,D)\), and each image multiplicity is the maximum as above. The surjectivity is the elementary surjectivity of \((\mathbb Z/m)^\times\to(\mathbb Z/\ell)^\times\) for divisors \(\ell\mid m\), followed by multiplication by \(D/\gcd(m,D)\) coprime to \(\ell\). Thus (4) is a compulsory weighted collapsed-spectrum lower bound for **every** \(D=d h\) with \(p\nmid h\).

As an example on actual ordinary \(+3\) (or other independent fixed shifts) contacts with \(X<p\le X^B\) and \(d\le X^{1-\epsilon}\), in a full interior word of length \(W\asymp X\) the exact low-rank stable characteristic of the Mahler theorem has \(r_d\gg W/d\) whenever it exists, since its degree is less than \(p-1\) and the logarithmic term in (4) is \(O(\log X)\). Here the letter \(B\) in the height bound denotes simply a fixed exponent and is independent of the temporary tap parameter \(B=R+1\) in §3. The same conclusion holds for every \(D=d h=o(W)\), \(p\nmid h\): \(r_D\gg W/D\), uniformly once \(W/D\to\infty\). For example with \(A_D=\max\{b_m:m\mid D\}\) (zero if no such factor) and \(U_D=\sum_{m\nmid D} b_m\varphi(m)\), one has \(r_D\le A_D+U_D\). Thus (4) forces genuine growing complementary dimension or growing collapsed root-one multiplicity whenever the number of available wild steps grows polynomially. The restriction is exact, independent of a sparse complement or a fixed number of cyclotomic indices, and obtains a linear-grid bound unlike the earlier small-power rank. It still does not exclude arbitrary high-complexity singleton ordinary square owners, nor prove fixed-shift squarefree infinitude.

## Exact finite consistency checks

The elementary doubling and circle-net lemmas were tested with exact modular integer arithmetic for every nonzero numerator modulo the 46 odd primes \(p\le211\), all \(1\le B\le\min(p-1,20)\), and \(t=4B+1\). All 87,320 initial slope/tap-bound cases escaped the bad set within the stated \(K\); the largest observed consecutive bad run was seven, and 38,565 doubling wraps through the circle endpoint were included among those runs. All 51,956 good-phase cases passed the continued-fraction and exact circular-gap tests, including 2,600 cases where the selected denominator was the final rational denominator \(p\), 14,088 cases with preceding denominator 1, and 25,978 of each convergent-error orientation.

For the ordinary-grid rank assertion, we independently constructed exact remainders and binary bits for the 25 odd primes up to 101 (all ordinary), each tame numerator \(a=1,\ldots,p-1\), each distinct wild coordinate \(b\in\{0,1,\lfloor p/2\rfloor,p-1\}\), initial remainder \(a+pb\), and each \(0\le R\le\min(p-2,10)\). The matrix on the \(K\)-phase, \(t+1\)-step rectangle, with the \(R+1\) tame-step taps and an appended constant column, was reduced exactly over \(\mathbb F_2\). All 49,548 cases, totalling 14,350,444 rows, had full augmented rank \(R+2\). This tests constant as well as homogeneous parity relations, including half-circle orientation and the evenization cases.

Finally the canonical prefix agreement and the same augmented-rank condition were checked on the actual \(+3\) quotients at
\[
 (p,n,d)=(5,217,4),(7,227,3),(11,1133,10),(13,1606,12),(19,3730,18).
\]
All 50 admissible grids with \(R+1<p\) and the word length after discarding its final three bits satisfying (3) passed; the largest \(R\)'s were respectively \(3,5,9,11,17\). The additional actual contact \(p=937,n=395,d=117\) has no grid fitting (3) and is not claimed as an example of the new bound. These finite checks are not used in its proof.

### A single good decimation is saturated over the integers (all characteristics)

The proof of §3 actually gives one selected phase, independent of the tap coefficients, at which the stronger augmented single-phase matrix
\[
        \mathcal B_i=
        \bigl(1,\ a_{i+kd},a_{i+(k+1)d},\ldots,a_{i+(k+R)d}\bigr)_{0\le k\le t}
                                                               \tag{6}
\]
has full column rank \(R+2\) over **every field**, for the same \(R,B,t,K,W\) as in (3), with \(i\) chosen among the first \(K\) consecutive starts of the block. Indeed choose a phase with the good slope (1) once and for all, independently of any relation. The even-support proof of §3 was already entirely on this one phase, so over a field of characteristic 2 it rules out any nonzero affine parity relation with coefficients in \(\mathbb F_2\) by the evenization there. Full rank over \(\mathbb F_2\) is equivalent to a nonzero maximal minor in \(\mathbb F_2\), which remains nonzero over every extension field of characteristic 2, giving the assertion in that case.

For an arbitrary field \(F\) of characteristic different from 2, suppose an affine relation at the selected phase were
\[
            c+\sum_{j=0}^R u_j a_{i+(k+j)d}=0
                        \quad(0\le k\le t),
\]
with \(c,u_j\in F\), not all zero. If all \(u_j=0\), the relation already forces \(c=0\). Otherwise subtract neighboring equations, obtaining a nonzero coefficient polynomial \(P(T)=(1-T)\sum_{j=0}^R u_jT^j\) over \(F\), of degree at most \(B=R+1\) and coefficient sum zero, annihilating the bits at \(0\le k<t\). Writing its coefficients as \(v_j\), this gives
\[
                  \sum_{j=0}^B v_j f(x_{i+kd}+jy_i)=0
                       \quad(0\le k<t)
\]
because \(f=1-2a\) on each bit and \(\sum_j v_j=0\).

The field-valued function \(F_0(x)=\sum_j v_j f(x+jy_i)\) satisfies \(F_0(x+1/2)=-F_0(x)\), so the condition of being zero descends to the doubled circle. On each open doubled boundary arc the value of \(F_0\) on a half-circle representative is constant (up to the common sign if a different half representative is used). Since this good phase's \(t\) sample points meet every open arc between the boundaries \(-j\alpha_i\) for the support indices \(j\), by §2, the function is zero on every such arc. Crossing the boundary of any nonzero coefficient \(v_j\) changes the value on a continuous local representative by \(\pm2v_j\), which is nonzero in \(F\). The boundaries are distinct because \(B<p\), and sample endpoints are absent as before. Thus it cannot be zero on both sides, a contradiction. The degree, sample size and complete word fitting are exactly those of (3). This proves (6) over all fields, including \(\mathbb Q\).

Consequently the integer column lattice of this single-phase matrix is saturated in its rational span: the gcd of its maximal minors is 1, since for every prime some maximal minor is a unit modulo that prime. Equivalently it has an integer left inverse, by Smith normal form. In particular any rational affine coefficient vector expressing an integer-valued column on this whole phase rectangle in terms of its first \(R+1\) decimated tap columns and the constant column must consist of integers: apply the integer left inverse to the target integer column. This is a finite denominator-free prediction and uniqueness statement for any such matching target, not an assertion that a predictor always exists. It does not assert squarefreeness or constrain an unrestricted characteristic whose collapsed degree is much larger than the available grid.

We independently verified the integer lattice assertion directly on selected good phases at the 14 odd ordinary primes \(p\le47\), every tame numerator \(a=1,\ldots,p-1\), the distinct wild coordinates \(b\in\{0,\lfloor p/2\rfloor,p-1\}\), initial remainder \(a+pb\), and every \(0\le R\le\min(p-2,8)\). In all 8,268 cases, comprising 180,600 single-phase augmented rows, we selected the first good phase (3,108 nonzero offsets, largest offset four). Exact Euclidean integer row elimination, using only unimodular swaps and integer row subtractions, gave row-lattice index 1 in every case, i.e. the gcd of all maximal minors was 1. This included 111 canonical initial-remainder-one cases. These finite tests simultaneously verify the claimed lattice property in all characteristics in those examples.
