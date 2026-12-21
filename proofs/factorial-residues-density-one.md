# Repeated factorial residues on a density-one set of primes

*AI-assisted proof note, December 2026. The density-one theorem in Sections 1–2 is classical and unconditional: it does not use any recent abc or Riemann-hypothesis proof. The stronger quantitative bounds in Sections 4–5 explicitly use the indicated independently checked Dedekind-zeta zero-free statements, and Section 5 additionally uses the classification of finite simple groups. This is a result about factorial residues, not a solution of Erdős #1102 or the full asymptotic in [Erdős #478](https://www.erdosproblems.com/478). The argument was checked in separate AI review passes; no claim of human peer review or priority is made.*

**Prior public work (priority comparison).** The 3 December 2026 [two-transitive density note](https://gist.github.com/viftode4/98e44ec8f150741eddd66deaccf21ec4#file-socialist-density-two-transitive-note-txt) already reports classical density zero with a quantitative bound and shares the mod-14 cubic argument. The [companion growing-moment note](https://gist.github.com/viftode4/667b5f8d42773dfb3890d4b589405a2a) uses alternating-group products and Poisson moments, with a stronger classical concentration rate than Section 3 below. Thus density zero is not a priority claim of this note. The distinct contributions here are the direct coprime root-degree qualitative proof in Section 1, and the power-scale lag bounds in Sections 4–5 via discriminants of small root-tuple fields and the separately checked Dedekind-zeta input. The comparison does not establish priority for those contributions either.

**Formal verification scope.** [Lean 4 source and build instructions](../formal/FactorialResidueDensity/BUILDING.md) check elementary polynomial irreducibility, the cubic divisibility and derivative identities, the factorial transfer, and the finite product-moment bound with explicit moment hypotheses. The analytic and Galois-theoretic steps of the density theorem are not formalized in this file.

For an odd prime \(p>3\), put
\[
 V(p)=|\{2!,3!,\ldots,(p-1)!\pmod p\}|,\qquad
 \Delta(p)=p-2-V(p).
\]
Wilson's theorem gives \((p-2)!\equiv1\pmod p\), so including \(1!\) does not change the distinct-value count. A prime \(p>5\) is called socialist if \(\Delta(p)=0\). The question whether any such prime exists is stronger than a density statement; a November 2026 version of [Abramov's preprint](https://arxiv.org/abs/2604.26429v8) claims the full negative answer. That claim is not required or evaluated here.

## Main conclusions

1. **Classically, socialist primes have relative density zero amongst the primes.** More strongly, \(\Delta(p)\to\infty\) in relative prime probability: for every fixed integer \(B\), the proportion of primes \(p\le X\) with \(\Delta(p)\le B\) tends to zero. Factorial collisions of arbitrarily many distinct prime lags occur on density-one sets of primes. This provides another proof of the density-one version proposed in Section 3 of [Klurman–Munsch (2017)](https://www.numdam.org/item/10.5802/jtnb.974.pdf), without assuming their conjecture about splitting-field disjointness.
2. For a classical quantitative version (not the strongest known classical rate), with \(H=\lfloor c\sqrt{\log\log X/\log\log\log X}\rfloor\) and fixed sufficiently small \(c>0\), all but \(O(\pi(X)\log H/H)\) primes \(p\le X\) satisfy \(\Delta(p)\gg H/\log H\).
3. Under the Dedekind extended Riemann hypothesis (ERH), now the subject of [independently kernel-checked Lean proofs](https://math.mit.edu/~drew/erh/), all but \(O(X/(\log X)^3)\) primes \(p\le X\) have
\[
                  \Delta(p)\gg p^{1/6}/(\log p)^2 .
 \tag{1}
\]
In particular this is a lower bound on *typical* missing residues, not just an average. A second-moment bound alone gives \(O(X^{7/8})\) socialist primes up to \(X\). The higher-moment argument of Section 5 improves that to
\[
                 \#\{p\le X:p\text{ socialist}\}
                    \ll_\epsilon X^{5/6+\epsilon}
 \tag{2}
\]
for every \(\epsilon>0\), with the same ERH input. The earlier checked zero-free half-plane \(\Re s>31/32\) yields the parallel estimates \(\Delta(p)\gg p^{1/96}/(\log p)^2\) outside a density-zero set and socialist count \(O_\epsilon(X^{95/96+\epsilon})\).
4. The mean missing-residue bound of Klurman–Munsch can be proved with a rigorous triangle correction; with smoothed ERH prime-ideal estimates one obtains the dyadic mean \(\gg X^{1/4}/\sqrt{\log X}\).
5. On almost every prime, no two factorials with a gap at most \(\kappa\sqrt{\ell_4 p}\) repeat modulo \(p^2\), for sufficiently small fixed \(\kappa>0\). Here \(\ell_4\) is the fourth iterated base-two logarithm. On a density-one set of primes there are simultaneously arbitrarily many ordinary collisions in these short windows. They do not lift to collisions modulo \(p^2\). This last assertion uses the [explicit polynomial-radical packing bound](factorial-effective-prefix-and-contact-packing.md).

## 1. Coprime root-field degrees: a classical density proof

For each positive integer \(h\), set
\[
 f_h(T)=\prod_{j=0}^{h-1}(T+j)-1,\qquad
 \rho_h(p)=\#\{t\in\mathbb F_p:f_h(t)=0\}.
\]
If \(h\ge2\), \(f_h\) is irreducible over \(\mathbb Q\). Indeed, in a monic integral factorization \(f_h=gG\) with both factors nonconstant, at each of the \(h\) distinct integers \(t=-j\) one has \(g(t)G(t)=-1\). Thus \(g(t)+G(t)=0\) for all these integers. But \(g+G\) is a nonzero polynomial of degree less than \(h\) (the leading coefficients cannot cancel). This is impossible. Irreducibility of these exact lag polynomials is also recorded in Klurman–Munsch, page 171.

For \(p>h+3\), a root \(t\) represented in \([0,p-1]\) cannot lie at 0 or in \([p-h+1,p-1]\), since there a factor vanishes. The possible boundary roots \(t=1,2\) force \(p\mid h!-1\) or \(p\mid (h+1)!-1\), respectively, and thus occur at only finitely many primes for each fixed \(h\ge2\). Every other root is an actual equality
\[
                     (t-1)!\equiv(t+h-1)!\pmod p
 \tag{3}
\]
with both indices in \([2,p-1]\).

Choose a root \(\alpha_h\) and let \(K_h=\mathbb Q(\alpha_h)\). For any finite set \(S\) of distinct prime integers \(h\), its root-field compositum \(K_S\) has degree exactly
\[
                         [K_S:\mathbb Q]=D_S:=\prod_{h\in S}h.
\]
Indeed, its degree is divisible by each distinct prime \(h\) and at most their product. Thus multiplication identifies the rational tensor product of the root fields with their compositum, a field. Equivalently there are exactly \(D_S\) embeddings of that field into an algebraic closure and their restrictions exhaust all tuples of embeddings of the separate fields.

For all but finitely many primes \(p\), the product \(\prod_{h\in S}\rho_h(p)\) counts the degree-one primes of \(K_S\) above \(p\). One may see this from Frobenius acting on all tuples of roots in a common normal closure: the tuple is fixed exactly when its individual roots are fixed. The classical prime ideal theorem for \(K_S\) therefore gives
\[
 \lim_{X\to\infty}\frac1{\pi(X)}
     \sum_{p\le X}\prod_{h\in S}\rho_h(p)=1.
 \tag{4}
\]
Prime ideals of residue degree at least two have rational norm base \(p\le\sqrt X\), so their number is \(O(D_S\sqrt X)\) for fixed \(S\). The empty product in (4) has mean 1. **Importantly, this uses the root fields, not disjointness of any splitting fields.**

Take \(a_h(p)=\rho_h(p)/h\in[0,1]\). Expanding a finite product and using (4),
\[
 \lim_{X\to\infty}\mathbb E_{p\le X}
        \prod_{\substack{h\le H\\h\ {\rm prime}}}(1-a_h(p))
 =\prod_{\substack{h\le H\\h\ {\rm prime}}}(1-1/h).
\]
On a socialist prime, for any fixed \(H\) and excluding the finitely many boundary exceptions, every \(a_h(p)=0\) by (3). The integrand is then 1, and is always nonnegative. The upper relative density of such primes is at most the displayed product, which tends to zero as \(H\to\infty\). This proves the first assertion. The same argument holds for any subset of prime lags whose reciprocal sum diverges.

One gets more than a single collision. Write \(Z=\sum_{h\in S}a_h\), \(\mu=\sum_{h\in S}1/h\). For any \(t>0\), convexity on \([0,1]\) gives \(e^{-t a}\le1-(1-e^{-t})a\). Expansion using (4) yields
\[
 \limsup_{X\to\infty}\mathbb E e^{-t Z}
 \le \exp(-(1-e^{-t})\mu).
\]
Chernoff's inequality with \(t=-\log(1-\epsilon)\) bounds the upper relative density of \(Z\le(1-\epsilon)\mu\) by
\[
 \exp\{-\mu[\epsilon+(1-\epsilon)\log(1-\epsilon)]\},
 \qquad 0<\epsilon<1.
\]
Since each \(a_h\le1\), the number of distinct collision lags is at least \(Z\) outside the finitely many boundary exceptions. Letting \(\mu\to\infty\) proves that the number of collision pairs tends to infinity in relative prime probability. If \(\Delta\) is the number of repetitions, the total number of equal-residue pairs is at most \(\Delta(\Delta+1)/2\) (sum over residue classes using convexity), so \(\Delta\) also tends to infinity in probability. This argument does not claim the conjectured linear missing-residue density of Erdős #478.

## 2. A double-transitive family of prime lags

There is a positive-density subset of prime lags for which the unweighted root-count variance is exactly one. Let \(h=2k+1>3\) be prime with \(h\equiv3,11\pmod{14}\), so \(k\equiv1,5\pmod7\). Over \(\mathbb F_2\),
\[
                      f_h(T)=T^{k+1}(T+1)^k-1 .
\]
Neither 0 nor 1 is a root. Its derivative is a single nonzero monomial in powers of \(T,T+1\): if \(k\) is even it is \(T^k(T+1)^k\); if \(k\) is odd it is \(T^{k+1}(T+1)^{k-1}\). Thus the reduction is squarefree.

Choose \(\alpha\in\mathbb F_8\) with \(\alpha^3+\alpha+1=0\); the cubic is irreducible over \(\mathbb F_2\) and \(\alpha\) has order seven. If \(k\equiv5\pmod7\), then
\[
 \alpha^{k+1}(\alpha+1)^k=\alpha^{4k+1}=1 .
\]
If \(k\equiv1\pmod7\), take \(\beta=\alpha+1=\alpha^3\). Then \(\beta+1=\alpha\) and
\[
 \beta^{k+1}(\beta+1)^k=\alpha^{4k+3}=1 .
\]
In both cases the root has degree three. Hence the Frobenius at 2 in the Galois group \(G_h\) of \(f_h\) has no fixed point but has a cycle of length three, and is not an \(h\)-cycle.

By irreducibility \(G_h\) is transitive of prime degree. Burnside's prime-degree theorem (see [Müller, a direct proof](https://arxiv.org/abs/math/0310200), page 1) states that if it is not doubly transitive, it is conjugate to a subgroup of the one-dimensional affine group. In that group any fixed-point-free element is a nonidentity translation, hence an \(h\)-cycle. Our Frobenius contradicts this alternative. Thus \(G_h\) is doubly transitive *and not contained, under any relabeling, in the affine group*.

Consequently the field \(L_h=\mathbb Q(\alpha_h,\beta_h)\), for distinct complex roots \(\alpha_h,\beta_h\) of \(f_h\), has degree \(h(h-1)\). Its degree-one prime count at unramified \(p\) is \(\rho_h(p)(\rho_h(p)-1)\). By the fixed-field prime ideal theorem the limiting mean of this quantity is 1, so \(\mathbb E\rho_h^2\to2\). Pairwise mixed moments between distinct prime lags still tend to 1 by (4).

Let \(S\) be any finite list of these prime lags, \(m=|S|\), and \(Z_S(p)=\sum_{h\in S}\rho_h(p)\). Its limiting mean is \(m\) and its limiting variance is \(m\). Therefore the upper relative density of primes having \(Z_S<m/2\) is at most \(4/m\).

### The graph correction

The factorial equality graph on vertices \(n=2,\ldots,p-1\) has an edge between \(n,n+h\) if they give the same residue and \(1\le h\le H\). Write \(E(p)\) for the number of edges and \(T(p)\) for its number of triangles. With vertices ordered increasingly, the earlier neighbors of each vertex give a clique: they all have the same factorial residue, and their mutual distances are at most \(H\). Thus if \(d_i\) denotes the earlier-neighbor count, each connected component has exactly one first vertex of count zero; all other vertices have \(d_i\ge1\). It follows that
\[
                         \Delta(p)\ge E(p)-T(p).
 \tag{5}
\]
Indeed the number of repetitions \(\Delta\) is at least the total vertices minus the number of graph components, and \(E-(\#\text{vertices}-\#\text{components})=\sum_i(d_i-1)_+\le\sum_i\binom{d_i}{2}=T\). In particular if there are no triangles then \(\Delta\ge E\ge Z_S\), for \(S\subset[2,H]\) with no boundary roots.

A triangle gives a common root of \(f_h,f_k\) with \(1\le h<k\le H\). These monic irreducible polynomials have different degrees, so their resultant is nonzero. All roots of \(f_h\) lie within distance one of some \(-j\), since the absolute value of the product defining \(f_h+1\) is one. Consequently
\[
                         \log|\operatorname{Res}(f_h,f_k)|
                              \le hk\log(2H+2).
 \tag{6}
\]
Over \(\mathbb F_p\) the nullity of the Sylvester matrix is the degree of the common polynomial divisor, at least the number of common roots. Smith normal form over \(\mathbb Z\) implies \(\operatorname{ord}_p\operatorname{Res}\ge\#\{\text{common roots}\}\). Summing over dyadic primes \(p\in[X,2X]\), each triangle gives such a root of exactly one pair, so
\[
 \sum_{X\le p\le2X} T(p)\ll H^4\log(2H)/\log X.
 \tag{7}
\]
The same expression bounds the number of primes having *any* triangle. The boundary roots cost \(O(H^2\log(2H)/\log X)\) prime-root pairs by the factorial integers above. These bounds fix the unqualified addition of all pair collisions as missing values in (2.6) of Klurman–Munsch: in general a residue appearing \(m\) times contributes \(\binom m2\) pairs but only \(m-1\) missing values. The triangle bound restores the desired implication in the parameter ranges used below. For fixed \(H\), just finitely many primes have any triangle.

## 3. Discriminants and prime counts

For unsigned or smoothed prime-ideal counts the following uniform height bounds are useful. The root bound above gives \(\log|\operatorname{disc} f_h|=O(h^2\log(2h))\). For a root-tuple order adjoining \(s\) distinct roots from a single polynomial whose Galois group acts transitively on such tuples, use successively the monic quotient
\[
         f_h(T)\big/\prod_{i<j}(T-\alpha_i).
\]
Its coefficients lie in the previous integral order, and its degree is precisely the extension degree \(h-j+1\). The power bases from these monic polynomials give an integral order of full rank. The discriminant formula for a tower of orders gives the discriminant of the preceding order to the extension degree times the norm of the relative monic-polynomial discriminant. Every root difference is \(O(h)\), so the increment in normalized log discriminant is \(O(h\log(2h))\) per root joined. For compositions of different fields with multiplicative degrees, use their tensor orders (trace matrices are Kronecker products). Thus a field of a tuple of at most \(s\) roots of polynomials with \(h\le H\), when its degree is the product of the numbers of available root choices, has an order of rank \(D\le H^s\) and
\[
                  \log|\operatorname{disc}(\text{order})|
                  \ll_s D H\log(2H).
 \tag{8}
\]
Its field discriminant is no larger. For the first and second moments above, \(s\le2\), hence \(D\le H^2\) and \(\log d_K\ll H^3\log(2H)\).

A useful standard uniform smoothed estimate under a Dedekind zero bound \(\Re\rho\le\theta<1\) is, for fixed smooth nonnegative \(w\) supported in \((1/2,4)\) and \(\int w>0\),
\[
 \sum_{\mathfrak p,m\ge1}\log N\mathfrak p\,
       w(N\mathfrak p^m/X)
  = X\int w + O_w\big(X^\theta(\log d_K+[K:\mathbb Q])\big).
 \tag{9}
\]
This is the usual prime-ideal explicit formula with rapidly decreasing Mellin transform; the error follows by summing zeros in unit-height bands using the uniform bound \(O(\log d_K+[K:\mathbb Q]\log(3+|t|))\) per band. Trivial zeros and the archimedean terms are smaller (the Mellin transform decreases rapidly). Equivalently one can move the smooth explicit-formula integral using the same zero bound. The [Cureton–Thorner prime ideal estimate](https://hexagonmath.org/2610.00200v2) uses the zero-free half-plane \(31/32\); the December [ERH verification](https://math.mit.edu/~drew/erh/index.html) confirms the exact all-number-field Dedekind statement at \(\theta=1/2\), also [independently checked by Rubinstein](https://math.uwaterloo.ca/~mrubinst/openai_erh/). These are named external inputs, not results of this note.

Here all the fields used for odd lags \(h\ge5\) are in fact totally real. Center the roots of the unshifted product at \(-k,\ldots,k\), \(h=2k+1\). At each midpoint between consecutive integer zeros, the absolute value of the product is at least its central value
\[
 (1/2)^2(3/2)^2\cdots(k-1/2)^2(k+1/2)\ge45/32>1
 \quad(k\ge2).
\]
Indeed the ratio of the midpoint products at successive positive midpoints \(s,s+1\) is \((s+k+1)/|s-k|>1\), and the product has odd symmetry. Each of the \(k\) positive-sign internal lobes gives two roots of the product minus one; one more lies beyond the rightmost zero. These are all the roots. Thus even the restriction of ERH to totally real fields suffices for the odd-lag moment arguments; the mean in Section 4 also sums even lags and uses the all-number-field statement.

Prime powers and prime ideals of residue degree at least two in (9) cost at most \(O_w(D\sqrt X\log^2 X)\): they lie over rational primes at most \(2\sqrt X\). At primes dividing the relevant order discriminants, discard the difference between the polynomial root tuple count and degree-one prime ideals. Their total log weight is at most the log of that discriminant, with multiplicity at most \(D\) on either side. Therefore, normalized over rational primes by the positive mass \(\sum_p w(p/X)\log p\asymp X\), the expectation of any such tuple root count is
\[
 1+O_{s,w}\left(
 X^{\theta-1}H^{s+1}\log(2H)+
 X^{-1/2}H^s\log^2 X+
 X^{-1}H^{2s+1}\log(2H)\right).
 \tag{10}
\]
The prime mass normalization has the same explicit-formula estimate for \(\mathbb Q\). We take \(w\ge1\) on \([1,2]\), so the normalized weighted exceptional mass bounds the unweighted count on \([X,2X]\) after multiplying by \(O(X/\log X)\).

### Classical effective version without any recent zero theorem

For completeness these degree-two moment estimates admit a much slower but entirely classical explicit choice \(H=\lfloor c\sqrt{\log\log X/\log\log\log X}\rfloor\), say \(c=1/4\). The odd-degree root and two-distinct-prime compositum fields have no quadratic subfield. The ordered-pair field \(L_h\) has none either: such a subfield would correspond to an index-two normal subgroup \(N\lhd G_h\) containing the ordered-pair stabilizer \(J\). The nontrivial \(N\) must be transitive in prime degree. If \(N\) were affine, its subgroup of translations of order \(h\) would be its unique Sylow \(h\)-subgroup, hence characteristic in \(N\) and normal in \(G_h\). But the normalizer of a regular cyclic prime-order group in the full symmetric group is affine, contradicting the Frobenius-at-2 argument. Thus by Burnside \(N\) is doubly transitive. It follows that \(G_h=NJ\), impossible if \(J\subset N\) and \(N\) is proper.

Apply the classical effective prime ideal theorem as used in [Klurman–Munsch, (2.4)–(2.5)](https://www.numdam.org/item/10.5802/jtnb.974.pdf), i.e. Lagarias–Odlyzko's prime ideal estimate (trivial extension) and [Stark's Lemma 8](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0023/PPN356556735_0023.pdf), which when there is no quadratic subfield rules out an exceptional zero nearer one than \(1/(4D!\log d_K)\). The effective prime ideal theorem's lower bound on \(X\) in terms of \(D(\log d_K)^2\) is easily satisfied: \(D\le H^2\) and \(\log d_K=O(H^3\log(2H))\), only polylogarithmic in \(\log X\). Also
\[
 \log(D!\log d_K)\le (c^2+o(1))\log\log X,
 \qquad (1-\beta)\log X\ge(\log X)^{1-c^2+o(1)}.
\]
Thus all normalized prime ideal errors (including both endpoints of a dyadic interval) are \(o(H^{-B})\) for every fixed \(B\). Boundary and exceptional primes from (6), and higher-degree primes, are negligible. The number of prime lags \(3,11\bmod14\) through \(H\) is \(\asymp H/\log H\). Chebyshev, the preceding mean and variance, and (5) give \(\Delta(p)\gg H/\log H\) except on \(O(\pi(X)\log H/H)\) primes in a dyadic interval, and hence the corresponding global density-one assertion: discard \(p<\sqrt X\), which accounts for a negligible number of primes, then sum dyadic intervals above \(\sqrt X\), on which the parameter \(H\) is comparable to \(H(X)\). This quantitative bound and the qualitative result use no new zero-free theorem.

## 4. Power-size missing sets and the average bound

Use the \(s=2\) estimate (10) for prime lags \(h\equiv3,11\bmod14\), \(h>3\). With \(m\asymp H/\log H\), all first and second root moments have errors bounded by
\[
 e_X=O\big(X^{\theta-1}H^3\log H+H^2X^{-1/2}\log^2 X+
                                  H^5\log H/X\big).
\]
Therefore \(\mathbb E Z_S=m+O(me_X)\), \(\mathbb E (Z_S-m)^2\ll m+m^2e_X\). By Chebyshev, outside weighted proportion \(O(1/m+e_X)\), \(Z_S\ge m/2\). Also discard primes with a triangle or boundary root, at relative cost \(O(H^4\log H/X)\) by (7) and the boundary estimate. On the rest, \(\Delta(p)\ge Z_S\gg H/\log H\).

For ERH use \(\theta=1/2\), \(H=\lfloor X^{1/6}/\log X\rfloor\). The exceptional relative proportion is \(O(1/(\log X)^2)\). Summing dyadically proves (1) and its stated exceptional count. Taking \(H=\lfloor X^{1/8}\rfloor\) instead gives exceptional relative proportion \(O(X^{-1/8}\log X)\) and hence the count \(O(X^{7/8})\) up to \(X\). At \(\theta=31/32\), the analogous choices are \(H=\lfloor X^{1/96}/\log X\rfloor\) and \(\lfloor X^{1/128}\rfloor\), respectively. More generally every \(\gamma<(1-\theta)/3\) gives a power-size missing set \(\gg p^\gamma/\log p\) on a density-one set.

For the repaired mean lower bound, use all lag integers \(2\le h\le H\) and only the first moments (\(s=1\)). Take \(H=\lfloor cX^{(1-\theta)/2}/\sqrt{\log X}\rfloor\) for a sufficiently small fixed \(c>0\); their total weighted count is \(\gg HX\) by (10). The boundary and triangle correction (5)–(7) costs \(O(H^4\log H+H^2\log H)=o(HX)\) for both \(\theta=1/2\) and \(31/32\). Using a bounded nonnegative smooth function supported in \((1,2)\) now gives the lower bound on the *unweighted* dyadic mean of \(\Delta\). It is \(\gg X^{1/4}/\sqrt{\log X}\) in the ERH case and \(\gg X^{1/64}/\sqrt{\log X}\) for the verified \(31/32\) strip. This carefully counts repetitions rather than summing equal-residue pairs without overlap correction.

## 5. Higher moments: the improved bound for the exceptional primes

Here we use in addition the classification of transitive permutation groups of prime degree, as in [Guralnick, 1983, Theorem 1](https://doi.org/10.1016/0021-8693(83)90190-4) or the explicit list in [Jones–Zvonkin, Section 1](https://arxiv.org/abs/2106.00346). A non-affine group of prime degree \(h\) contains \(A_h\) unless \(h\) belongs to the exceptional degrees 11 or 23, or is a projective degree \((q^d-1)/(q-1)\) for \(d\ge2\) and a prime power \(q\). The latter degrees up to \(H\) number \(O(\sqrt H\log H)\): for \(d\ge3\), \(q\le\sqrt H\), \(d\le\log_2 H+1\); for \(d=2\), odd prime \(q+1\) forces \(q\) even, hence a power of two. It follows that for \(\asymp H/\log H\) prime lags \(h\equiv3,11\bmod14\), \(G_h\) is \(A_h\) or \(S_h\).

Fix an integer \(k\ge1\) and take these lags \(h>2k+2\). Their splitting fields need not be mutually disjoint over \(\mathbb Q\). Nevertheless, the Galois image \(G\) of their compositum in \(\prod_hG_h\) contains \(\prod_h A_h\). Indeed its commutator subgroup maps onto each \(G_h'=A_h\) and lies inside \(\prod A_h\). The nonabelian simple groups \(A_h\) are pairwise nonisomorphic, so any subgroup of their product surjective to each factor is the full product. This follows by induction from Goursat's lemma: any nontrivial common quotient of a product of the previous simple factors and the new simple group would identify two of them. Thus \(G'=\prod A_h\).

For any ordered collections of \(s_h\) distinct roots, \(\sum s_h\le2k\), the product of the alternating groups acts transitively on all tuples (each \(A_h\) is \(s_h\)-transitive since \(s_h\le h-2\)). Hence the field of the chosen tuple has degree \(\prod_h(h)_{s_h}\). The associated root count at good primes is \(\prod_h(\rho_h(p))_{s_h}\), where \((u)_s=u(u-1)\cdots(u-s+1)\). It satisfies the uniform estimate (10) with \(s\le2k\). Bound (8) for its tuple order supplies the necessary degree and discriminant control without taking the discriminant of a huge splitting field.

Let \(Z=\sum_{h\in S}\rho_h(p)\), \(m=|S|\asymp H/\log H\). Expand the ordinary moment \((Z-m)^{2k}\) in mixed falling factorials of the \(\rho_h\)'s. The corresponding mixed falling factorial moments of independent Poisson(1) variables are all 1. The total coefficient size in the expansion is \(O_k(m^{2k})\), and the centered \(2k\)-th moment of the sum of independent Poisson(1) variables is \(O_k(m^k)\): in the multinomial expansion every nonvanishing term has at most \(k\) distinct indices (a singleton index has mean zero). Thus
\[
  \mathbb E_X (Z-m)^{2k}\ll_k m^k+m^{2k}e_{X,k},
\]
where
\[
 e_{X,k}=X^{\theta-1}H^{2k+1}\log H+
          X^{-1/2}H^{2k}\log^2 X+
          X^{-1}H^{4k+1}\log H .
\]
In particular the weighted proportion with \(Z<m/2\) is \(O_k(m^{-k}+e_{X,k})\). Choose
\[
                         H=\lfloor X^{(1-\theta)/(3k+1)}\rfloor .
\]
For \(\theta=1/2\) or \(31/32\), the first term of \(e_{X,k}\) balances \(H^{-k}\); the other terms are smaller in their powers of \(X\). The primes with any boundary root or triangle, estimated by (7), also have strictly smaller relative order. Consequently
\[
 \#\{p\in[X,2X]:\Delta(p)<c_kH/\log H\}
 \ll_k X^{1-k(1-\theta)/(3k+1)}(\log X)^{O_k(1)} .
\]
In particular a socialist prime is counted here. Taking any fixed large \(k\), then absorbing logarithms in an arbitrarily small power, gives (2) since \(k/(3k+1)\to1/3\) and \(1-\theta=1/2\). The same argument with \(1-\theta=1/32\) gives \(O_\epsilon(X^{95/96+\epsilon})\). These are exceptional-set bounds, not a proof that the exceptional set is empty. The stronger typical missing-set size in Section 4 uses the second moment with a different, larger lag range.

## 6. Short ordinary collisions do not lift modulo \(p^2\) on density-one primes

This last useful separation follows from the [effective polynomial radical inequality and finite packing reduction](factorial-effective-prefix-and-contact-packing.md), not from the root-count theorem. Let \(Z\to\infty\) and \(1\le H\le\kappa\sqrt{\ell_4 Z}\) for fixed \(0<\kappa<1/(2\sqrt{600})\). Mark an integer \(t\in[1,2Z]\) if \(p^2\mid f_h(t)\) for some prime \(p\in[Z,2Z]\), \(2\le h\le H\). The integer \(f_h(t)\) is nonzero. Two marked integers \(t_1<t_2\) separated by \(2H+2<d\le D\) give a separable product
\[
                      f_{h_1}(T)f_{h_2}(T+d),
\]
because the roots lie within distance one of \(-j\) and the translated root disks are disjoint. Its degree is at most \(2H\), and its coefficient norm has logarithm \(O(H\log(D+H+2))\). Evaluating at \(t_1\) shows radical deficit at least \(2\log Z\) from the two actual prime-square divisors, even if they coincide. But the explicit polynomial inequality at \(t=1\) (its parameter, not the evaluation point), with
\[
 D=\left\lfloor\exp\left(\frac{\log Z}
    {16C H(E_{2H}(1)+1)}\right)\right\rfloor
   =\exp((\log Z)^{1-o(1)})
\]
and sufficiently large absolute \(C\), gives deficit at most \((3/2+1/16+o(1))\log Z\), a contradiction. This is the same disjoint-root packing as in the earlier note, now applied to all lag polynomials rather than a fixed factorial shift. Thus at most \(O(H)\) marked integers in each diameter-\(D\) interval, and \(O(HZ/D)\) altogether. For each \(t\) there are at most \(H\) lag choices and \(O(H)\) primes in the specified range dividing any one value to square depth, by \(\log|f_h(t)|\ll H\log Z\). The resulting number of exceptional primes is \(O(H^3 Z/D)=o(Z/\log Z)\).

A repeated factorial residue modulo \(p^2\) at indices in \([2,p-1]\) separated by gap \(h\) requires \(p^2\mid f_h(t)\) by cancellation of the earlier factorial (which is a unit). Gap one cannot give such a repeat. Consequently for almost every \(p\in[Z,2Z]\), **all** factorial pairs of gap at most \(H\) are distinct modulo \(p^2\). On the same density-one set, when \(H\to\infty\), the classical first/second moment result gives arbitrarily many ordinary collision pairs with gaps at most \(H\). For example the effective classical estimates of Section 3 are uniform for this very slowly growing \(H\), and give \(\gg H/\log H\) ordinary pairs outside a density-zero set. Each such pair has exactly one factor of \(p\) in the factorial difference. This is an all-residue short-gap lift exclusion. It does not exclude one isolated \(p^2\mid n!+c\) without a second factorial having the same residue to square depth.
