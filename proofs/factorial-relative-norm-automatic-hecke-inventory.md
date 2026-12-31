# Automatic conductor-character inventories from exact actual factorial norms

31 December 2026. Companion to fixed relative norm leading-height theorem. Main novelty: all polynomial relative conductor caps (not merely the former cutoff exponents), genuine superpolynomial caps, no resultant restriction and no menu or bound on other cofactor coefficients, for structured actual polynomial owners whose inertia yields a small resolvent base. It is a density-zero result, not arbitrary singleton exclusion.

## 1. Exact norm and top prime test condition

As in preceding proof, for actual exterior p>n, e≥2, fixed nonzero signed c and degree m, \(p^e f(Y)=n!+c\), G=p^e f−c separable with splitting field L and leading coefficient \(A=p^e a_m\), suppose there is F⊂M⊂L with M/F abelian and every F-root orbit field contains M (or choose one representative per orbit for that containment, as explained in norm proof). Then \(A^{m-1}n!\in N_{M/F}(M^\times)\). All fields allowed to move subject to hypotheses. At any rational q∈(n/2,n], q unramified in F and q∤a_m, each prime ideal \(\mathfrak q|q\) has valuation of that norm exactly one, because q≠p. If \(\mathfrak q\) is unramified in M/F, its residue degree must be one (Galois so common degree). Thus it splits completely in M/F. Every finite-order relative Hecke character χ of M/F has \(\chi(\mathfrak q)=1\) there, regardless of polynomial resultant or index. On conductor primes extend χ by zero.

Split dyadic n∈[X,2X] into the two subintervals [X,3X/2] and [3X/2,2X], assigning the common endpoint arbitrarily. In each subinterval [L_0,U_0] the rational prime interval I=(U_0/2,L_0] has length ≫X and lies in (n/2,n] for EVERY row therein. For fixed F let \(\mathcal P\) be the set of its degree-one prime ideals above unramified rational q∈I. By prime ideal PNT (or rational Chebotarev), \(J=|\mathcal P|\asymp_F X/\log X\). For growing base fields below we state the exact uniform supply required.

If \(\log|a_m|=o(X)\) uniformly and χ has finite conductor norm ≤Q, the number of exceptional prime ideals of \(\mathcal P\) for that χ is at most
\[
 B_\chi\ll_{[F:\mathbf Q]}\log(2|a_m|)/\log X+\log Q/\log X.
\]
Indeed any exceptional q divides a_m or the finite conductor; each q∈I ≍X, and number of primes of F per q bounded by degree. Hence \(B_\chi=o(J)\) whenever \(\log Q=o(X)\). This holds for every candidate character even though its witness row and leading coefficient can differ.

## 2. Character menu via smooth pair packing

For integer r≥1 (fixed or moderately growing below), form the SAME test-ideal set \(\mathcal S\) of products of r distinct members of \(\mathcal P\). All unique ideal factorizations, so \(S:=|\mathcal S|=\binom Jr\), and all norms ≤T:=\(L_0^r\). For every candidate χ, all but ≤r Bχ/J proportion of these products use only its licensed \(\mathcal P\)-primes. If \(\max_\chi rB_\chi/J=o(1)\), then
\[
 \Re\sum_{\mathfrak b\in\mathcal S}\chi(\mathfrak b)\ge(1-o(1))S
\]
uniformly, using |χ|≤1. In particular for fixed r it suffices \(\log|a_m|=o(X)\); for r=O(log X/loglog X) it suffices \(\log|a_m|=o(X\log\log X/\log X)\). Polynomial-height leading coefficients satisfy both. Conductor caps below always \(\log Q=O((\log X)^2/\log\log X)\).

Let \(\mathcal C\) be the finite list of all distinct primitive characters on F with conductor norm ≤Q arising from actual rows under consideration, \(K=|\mathcal C|\). Infinite types are finite-order signs (no growing parameters). Choose a fixed smooth w on [0,∞) equal to 1 on [0,1], nonnegative, supported in [0,2]. Mellin transform on Re s=1/2 decays arbitrarily polynomially in |Im s| (by integration by parts, zero endpoint harmless since Re s>0). Diagonal sums bounded by
\[
 \sum_{\mathfrak a} w(N\mathfrak a/T)\ll_h T(\log(2T))^{h-1},
 \quad h\ge [F:\mathbf Q],
\]
because the ideal coefficients are at most the h-fold divisor function. For two distinct χ,ψ the product χ\barψ on ideals away their conductors induces a NONTRIVIAL primitive Hecke character \(\eta\) of conductor norm ≤Q². Imprimitive extension by zero at excluded primes is treated by squarefree inclusion–exclusion over a product \(\mathfrak d\) of prime ideals dividing the two original conductors but not η's conductor. The quotient is nonprincipal because distinct primitive ideal characters determine their global finite-order characters. For each term \(\mathfrak b|\mathfrak d\), multiplicativity reduces the weighted sum to scale \(T/N\mathfrak b\), times a unit coefficient. Shift Mellin integral to 1/2, no pole because η nonprincipal.

Classical fixed-degree uniform Hecke convexity follows from the functional equation, Euler product bounded by \(\zeta(s)^h\) for Re s>1, and Phragmén–Lindelöf:
\[
 |L(1/2+it,\eta)|\ll_{h,\varepsilon}
   (D_F N\mathfrak f_\eta)^{1/4+\varepsilon}(1+|t|)^{C_h},
 \quad D_F=|\operatorname{disc}F|.
\]
This is uniform over finite-order archimedean types of bounded degree. The imprimitive divisor sum contributes at most \(\prod_{\mathfrak p|\mathfrak d}(1+N\mathfrak p^{-1/2})=Q^{o(1)}\), uniformly for bounded degree (≤2^{ω_F(\mathfrak d)}, and the count of distinct such primes is O_h(log(2Q)/loglog(3Q)) by Norm product ≤Q² and at most h primes above each rational prime). Hence
\[
 |\sum_\mathfrak a \chi(\mathfrak a)\overline{\psi(\mathfrak a)}w(N\mathfrak a/T)|
 \ll_{h,\varepsilon,w} T^{1/2}D_F^{1/4+\varepsilon}Q^{1/2+2\varepsilon+o(1)}.                 \tag{P}
\]
For fixed F one may improve Q^{1/2} to Q^{3/8}, using [Liyang Yang, *Relative Trace Formula and Twisted L-functions: the Burgess Bound*, arXiv:2305.10719, Corollary 1.2](https://arxiv.org/pdf/2305.10719) (critical line obtained by twisting η by the unitary norm character; analytic conductor ≤D_F Q²(1+|t|)^{O(h)}). Yang constants depend on F, so this improved version is only asserted for fixed F; convexity used for growing F. All Mellin constants fixed even when r grows, since w fixed and T chosen as upper product length.

Summing the character sums on test set and Cauchy (w≥1 there), one obtains
\[
 (1-o(1))K² S\le
  C_h KT(\log(2T))^{h-1}
  +K²\cdot\text{bound (P)}.
\]
If (P)=o(S), absorb, yielding \(K\ll T(\log(2T))^{h-1}/S\). There is no need to know a priori K, which is finite by ray class character finiteness.

## 3. Arbitrary polynomial conductor and superpolynomial extensions

**Polynomial Q=X^A for any fixed A>0.** For fixed F choose a fixed integer r>A+1; then \(S\asymp_r X^r/(\log X)^r\), \(T\asymp_r X^r\), (P)=o(S), and
\[
 K\ll_{A,F}(\log X)^{r+h-1}.                       \tag{4}
\]
No restriction A<2t_l or any other fixed cutoff. This count permits leading coefficients of log height o(X), not just polynomial height.

**Superpolynomial Q=exp(b L_X), \(L_X=(\log X)^2/\log\log X\), fixed b>0.** Write σ=1 for (P) convexity and σ=3/4 for fixed F Yang, so pair bound \(T^{1/2}Q^{\sigma/2+\varepsilon+o(1)}\) up to the D_F factor. Choose any small fixed δ>0 and
\[
 r=\lceil(\sigma+\delta)\log Q/\log X\rceil.
\]
Then r~(σ+δ)b log X/loglogX, r≪√J, and \(T=L_0^r\). The ratio \(T/S\le T(r/(J-r))^r\), so
\[
 \log(T/S)\le r(\log r+\log\log X+O(1))
       =(2(\sigma+\delta)b+o(1))\log X.
\]
Thus (P)=O(T exp(−c logQ))=o(S) when epsilon sufficiently small in δ, including D_F polylog or fixed polynomial height with convexity (its log cost O(log X) negligible here). The diagonal factor polylog(2T)^{h−1} is \(X^{o(1)}\). For each ε'>0 choose δ sufficiently small and conclude
\[
 K\ll_{b,\varepsilon',F}X^{2\sigma b+\varepsilon'}.        \tag{5}
\]
Requires the slightly stronger leading height \(o(X\log\log X/\log X)\) as in §2. In particular exponent 3b/2+ε' for fixed F (Yang) and 2b+ε' uniformly under growing-base convexity. No assumption of small \(\omega\) of the conductor: the imprimitive factor is \(Q^{o(1)}\) absorbed in fixed margin, and bad test primes are only those in I.

## 4. Growing base fields with uniform prime-ideal supply

The proof above is uniform over every fixed-degree bound h and family of base fields F with \(D_F\le(\log X)^C\), fixed C, using convexity only. For completeness the supply \(J\gg_h X/\log X\) follows from uniform degree-one prime ideal PNT. The normal closure N of F has bounded degree ≤h! and \(D_N\le D_F^{O_h(1)}\) by the compositum discriminant inequality. [Lagarias–Odlyzko effective Chebotarev, Thm1.3](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf) applies uniformly to x of order X since \(\log x\gg_h(\log D_N)^2\). A possible near-one exceptional zero of a normal field comes from a quadratic subfield by [Stark, Invent. Math. 23 (1974), Thm3](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0023/PPN356556735_0023.pdf); Siegel renders it uniformly negligible for polylog discriminants (choose exponent sufficiently small in C,h). Zeros outside Stark's near-one range already have gap \(\gg1/\log D_N\). Weighted Chebotarev over fixed-point counts for the action on F-embeddings gives mean 1 by Burnside, hence \(\pi_F^1(y)-\pi_F^1(x)\sim(y-x)/\log X\) for endpoints fixed multiples of X. This is the previously checked polylog resolvent PNT argument. The \(D_F^{1/4+\varepsilon}\) factor in (P) is \(X^{o(1)}\). The number of isomorphism classes of fields of degree ≤h and polylog discriminant is itself polylog by [W. M. Schmidt, *Number fields of given degree and bounded discriminant*, Astérisque 228 (1995)](https://www.numdam.org/item/AST_1995__228__189_0.pdf), bound \(O_d(D^{(d+2)/4})\) for degree d≥2 (one rational field). Isomorphisms preserve rational norm condition and conductor rational support, so enumerate each abstract field once. Thus total character list across ALL these bases is polylog in polynomial-conductor case, and \(O_{b,\varepsilon'}(X^{2b+\varepsilon'})\) in superpoly case. Uniform leading height still required.

Optional more quantitative polynomial base field regime: for sufficiently small fixed κ>0 (depending h), same proof works for arbitrary fields \(D_F\le X^\kappa\) of degree≤h with NO quadratic subfield. The previously checked Thorner–Zaman [arXiv:1803.02823, Thm1.1](https://arxiv.org/abs/1803.02823) for the trivial extension F/F and Stark's real-zero gap (degree-fixed when no quadratic subfield) give the required uniform relative-error PNT on fixed-multiple X intervals, by choosing κ sufficiently small. Explicitly \(1-\beta\gg_h1/\log D_F\) if real exceptional zero is not induced from a quadratic subfield, so its relative term as well as other error terms can be made arbitrarily small by choosing κ small; interval I length a fixed fraction of X. Higher residue-degree primes contribute only \(O_h(\sqrt X)\), so enough degree-one primes. Alternatively restrict every quadratic subfield to polylogarithmic discriminant, when the possible exceptional zero is again negligible by Siegel. No uniform claim for arbitrary growing fields with an unrestricted exceptional quadratic subfield. For polynomial Q choose r>A+κ/2+1 to absorb D_F factor, giving a polylog list per F; superpoly Q unchanged exponent 2b+ε' per F. Schmidt counts the bases by \(O_h(X^{\kappa B_h})\), \(B_h=(h+2)/4\) for h≥2. Thus add κ B_h to character count exponent. The more general explicit zero-gap hypothesis from the earlier growing resolvent proof may be used in place of no-quadratic condition.

## 5. Genuine actual owner density conclusion from ramification

Assume each eligible actual exterior p ramifies in M/F. Since M/F abelian, some nontrivial character χ of its Galois group has a conductor prime over p (characters separate the nontrivial inertia subgroup; local reciprocity conductor nonzero iff character nontrivial on inertia). If the conductor of the relative abelian extension has cap Q in the sense that the finite conductor **of every constituent χ** has norm≤Q (cyclic prime degree same nontrivial conductor), the actual p thus belongs to rational support of one of the above character list. Every conductor norm≤Q has at most logQ/log X prime ideals above rational p>X, hence candidate p number =\(O(K\log Q/\log X)\), absorbing polylog factors in (4),(5). Importantly no coefficient menu f count at all: each χ may be witnessed by a completely different polynomial and exponent. Only the leading coefficient height and actual norm constrain the list. No need to identify or enumerate all relative extensions from their characters.

Each fixed candidate p supplies \(O(X^{2/3})\) actual rows: consecutive hits i<j<p give nonconstant transfer polynomial ∏_{i<k≤j} k≡1 modp; gaps h≤H contribute at most \(\sum_{h≤H}h\), and longer gaps cost X/H; take H≈X^{1/3}. This already counts all depths e. If restricting to \(p^e\) with \(\log(p^e)\ge X^\gamma,\ 0\le\gamma\le1\), use fixed modulus \(p^{e_*}\), \(e_*=\max(1,\lceil X^\gamma/\log p\rceil)\), so all qualifying rows also have that divisibility; actual product gap ≥\(X^\gamma/\log(2X)\). Per p row count
\[
 O\left(\min(X^{2/3},1+X^{1-\gamma}\log X)\right).
\]
Consequently for fixed or polylog-discriminant F and arbitrary polynomial conductor cap, rows are \(O(X^{2/3+o(1)})\), with no p-height or depth restrictions beyond eligibility. For superpoly Q=exp(b L_X), fixed F Yang gives \(O_{b,\epsilon}(X^{\min(2/3,1-\gamma)+3b/2+\epsilon})\), and uniform growing polylog F convexity gives same with 2b replacing 3b/2. Thus density zero respectively if \(3b/2<\max(1/3,\gamma)\) or \(2b<\max(1/3,\gamma)\). For small polynomial base discr with the stated prime supply restriction, add κB_h to exponents and require corresponding strict margins. Polynomial cap yields density-zero for κB_h<max(1/3,γ). No result asserted about actual p which fails ramification or conductor/base-height hypotheses.

## 6. Automatic eligible inertia group for actual removed powers

For general fixed degree m, assume p>n large, p∤a_m c, and discriminant G nonzero. Newton polygon of \(G=p^e f-c\) has single slope \(+e/m\) since constant is p-unit, leading valuation e, all other coefficients ≥e. Thus every root has valuation −e/m in \(\overline{\mathbf Q}_p\). Let \(s=m/\gcd(m,e)\). When s>1 each root field over Q_p has ramification degree divisible by s, by its value group. In local splitting field, inertia H acts on the m roots; its orbit size at any root equals ramification index of that local root field (via decomposition/inertia stabilizer, or local degree formula). Because p>m, p∤m!, global splitting degree divides m!, so all ramification tame and H is cyclic. Thus every H-orbit has length divisible by s. Choose any prime ℓ|s and the index-ℓ subgroup K of H. Every stabilizer in H lies in K because cyclic orbit indices are multiples of ℓ. Set \(F=L^H,\ M=L^K\). Then M/F is cyclic degree ℓ, all F-root orbit fields contain M, and at the chosen prime above p the inertia of L/F is H, hence inertia in M/F is all H/K and p ramifies there. This construction is valid even if G reducible globally, provided separable. Thus the preceding density theorem applies whenever these extracted fields meet the specified base-discriminant and relative-conductor caps and leading-height conditions; no a priori affine group restriction. If m|e the present inertia argument makes no assertion.

In particular for affine prime degree m=ℓ odd and ℓ∤e (including every e=2), Newton valuations force p-local irreducibility (degree of any monic factor divisible ℓ by its constant valuation), hence global irreducibility, and tame inertia cyclic containing an ℓ-cycle. If global G⊂AGL(1,ℓ), the only elements of order divisible by ℓ are translations: any nontranslation has fixed point and order dividing ℓ−1. Thus H is the full normal translation Cℓ and F the usual affine resolvent of degree dividing ℓ−1, M=L. The cubic cyclic/S3 case is included, with rational or quadratic resolvent. If that resolvent is fixed or polylog discriminant, all actual affine owners with **any fixed polynomial** relative conductor cap have density zero rows without coefficient-inventory assumptions or resultant bound. For polynomial p and polynomial coefficients (and fixed e), splitting-field discriminant and relative conductor are polynomial height by scaling roots to monic integer polynomial and field/tower discriminant bounds, so the conductor condition is automatic. Even variable e permitted when conductor separately capped. This extends the prior pointwise Hensel/resultant Burgess conductor-norm cutoff A<8t_l/3 (or A<8t_l/(3[F:Q]) for a rational radical cap) to every A at density-one level, and to the stated superpoly conductor caps. It does not show arbitrary actual cofactors have such field structure/resolvent height.

## 7. Quadratic sign-field inventory and twist corollary, no ramification needed

Specialize F=Q and M the quadratic sign field of an irreducible G with root stabilizer contained in alternating group (if disc G square, treat principal class separately). Then M⊂E and norm transitivity gives the same χ_D top-prime condition for signed squarefree class D. Its primitive conductor is the fundamental discriminant |Δ_D|≤4|D|, unique per signed D, trivial for D=1. If |D|≤X^A, (4) shows the class menu has polylog size automatically, independent of moving f menu, provided log|a_m|=o(X) uniformly. One may alternatively prove directly over Q using fixed r>A+1 and tests products of r distinct common top primes; pairwise product of distinct primitive quadratic chars induces conductor q≤(4X^A)^2, imprimitive exclusion by shared bad primes gives at most τ(g) sums (g dividing original product conductors, τ(g)=X^{o(1)}). Pólya–Vinogradov gives O_A(X^{A+o(1)}) total pair correlation through T~X^r. Cauchy yields same polylog bound. Shared ramification at 2 included with imprimitive correction, sign uniquely identified by primitive character.

Combine with preceding all-depth twist-menu theorem: for fixed f or a fixed-degree polynomial-height moving menu of size X^λ with required odd-profile splitting-field 2-tower, and root-stabilizer/sign condition, polynomial signed discriminant class height \(|D|\le X^A\) now suffices for the automatic small inventory \(X^{o(1)}\) (also \(\omega(D)=O_A(\log X/\log\log X)\)). Thus all qualifying even-depth rows at arbitrary p heights are \(O(X^{2/3+\lambda+o(1)})\), and high-modulus exponent improves as previously. For odd e and even m, candidate p|D H_f(0) gives same with no 2-tower/profile rank, with moving f menu retained; for odd e and odd m use suitable H-profile. For quadratic f even e=2 its H(T²) is only quadratic, so no all-height twist consequence from this inventory alone; odd e even-degree support works, and e divisible by4 gives separable quartic H(T⁴) when H linear with both coefficients nonzero and allows Evertse–Silverman uniformly (bounded 2-extension). The principal D=1 class can be included in every menu, no norm obstruction claimed for that class. These are structured cofactor exclusions, not the full Erdős #1102.
