# Odd-prime projection-unit defects at actual factorial square owners: unconditional Kummer character screen

31 Dec 2026. AI-assisted research note; argument checked by a separate AI reviewer, not externally peer reviewed. A direct *actual* factorization restriction, no near-square/cofactor profile or named abc theorem. Fix positive squarefree normalization C (or any fixed C with normalized row integral), sign s=±1, \(F=n!/C\), \(S=F+s>0\). Let \(p>n\) be an actual exterior prime-power owner \(p^e\mid S\), fixed integer e≥2, \(x=p^e,\ y=S/x\). In the polynomial-height range y>x eventually. For either σ=±1 consider the real quadratic projection
\[
 L_\sigma=y+\sigma x,\quad \tau=\sigma s,\quad
 \lambda_\sigma=\frac{L_\sigma+\sqrt{L_\sigma^2-4\tau}}2>1 .
\]
For large n its discriminant is positive nonsquare, and λ is an algebraic integer unit of norm τ. Write it as a positive power of the full maximal real quadratic fundamental unit, \(\lambda_\sigma=\varepsilon_\sigma^{k_\sigma}\), \(k_\sigma\ge1\). This note bounds divisibility of the genuine multiplier \(k_\sigma\), not existence of p.

## 1. Local necessity at every small rational prime

Fix an odd prime \(r\nmid e\). If \(r\mid k_\sigma\), then λσ is an r-th power of an algebraic integral unit. For every rational prime q≤n, large n gives q|F by fixed normalization, while p>n. Hence in the residue field at any prime of its quadratic field above q, λσ reduces to a root of
\[
 Z^2-(s/x+\sigma x)Z+\sigma s=(Z-\sigma x)(Z-s/x).
\]
Thus one of \(\sigma p^e\), \(s/p^e\) is an r-th power in a residue field of degree at most 2 over F_q. Because r odd, this descends to an r-th power in F_q: for a∈F_q× that is a power in F_{q^f}, norm gives a^f an r-th power in F_q, and gcd(r,f)=1. Signs themselves are r-th powers, and gcd(r,e)=1, so p is an r-th power modulo every q≤n. This argument does not assume distinct roots of the reduced quadratic, works if q ramified, and q=r need not be used.

Put \(K=\mathbf Q(\zeta_r)\), d=r−1. The Kummer extension \(K(p^{1/r})/K\) is cyclic degree r (r-th powers of rationals inject by norm). By the local necessity, every rational prime q≤n, q≠r, splits completely in this extension **relative to K**: p an r-th power modulo q and q≠r, q≠p implies it is an r-th power in Q_q by Hensel. This is independent of residue degree of q in K.

## 2. Pointwise cutoff, and broader density-one screening at arbitrary fixed polynomial owner height

By the already-proved [rough-sieved Hecke Burgess argument](factorial-odd-power-rough-sieved-hecke-cutoff.md) with residual Kummer radical p and **empty bad-prime budget** (apart from fixed r, deleted by rough sieve), the universal splitting of §1 is impossible for sufficiently large n if
\[
 p\le n^{\alpha_r-\epsilon},\qquad
 \alpha_r=\frac{8\,\exp(1-1/r)}{3(r-1)},\quad\epsilon>0 .
\]
Indeed its proof uses only the primitive Kummer conductor bound \(N\mathfrak f\ll_r p^{r-1}\), split-prime inputs, and not any other consequence of its power equation. The conductor estimate follows here also: at p≠r the Kummer extension is tamely totally ramified at each K-prime above p because v(p)=1, so conductor exponent one; possible ramification above r has bounded conductor because the local r-power class group is finite. At others unramified. Thus the identical rough-sieved positivity and Yang bound apply directly with zero bad budget. For e=2 this excludes r=3,5,7 respectively in pointwise exponents approximately 2.597,1.484,1.047 (each minus ε).

**Stronger density-one theorem:** for every fixed A>1 and every fixed odd prime r∤e, all but \(O_{A,r,C,e}(X^{2/3}(\log X)^B)\) rows \(X\le n\le2X\), for a fixed B=B(A,r), have **no actual** exterior p^e owner with p≤n^A and \(r\mid k_\sigma\) for either sign. In particular all fixed odd divisors of the multiplier can be removed simultaneously from a fixed finite menu, and by diagonalization the odd prime factors outside the fixed factors of e tend to infinity on density-one rows (a slowly growing cutoff, no claimed effective rate).

Proof (unconditional character packing): Any such candidate rational prime p lies in \((X,(2X)^A]\) and makes all q≤X, q≠r split in \(K(p^{1/r})/K\) by §1. Choose a primitive nontrivial Kummer character χ_p on K ideals of prime order r, extended by zero on conductor ideals. Its conductor norm \(\ll_r p^{d}\ll_{A,r}X^{Ad}\) as above. For distinct p,p', \(\chi_p\overline{\chi_{p'}}\) is nonprincipal: at every prime above p the former is tamely ramified and the latter unramified, hence product nontrivially ramified there. Its inducing primitive conductor norm is \(\ll_{A,r}X^{2Ad}\); in fact the product conductor is exactly the product of the two tame supports away r, so omitted primes relative to primitive conductor lie only over the fixed r. The bounded number of Euler factors there costs only a constant in the critical-line analytic bounds or finite Möbius sums.

Choose an integer \(B>3Ad/4+2\) fixed, \(H=X^B\). Let \(\mathcal V\) be products of B distinct prime ideals of K of norm in \([X/2,X]\), omitting fixed primes over r. By fixed-field prime ideal theorem there are \(\gg_K X/\log X\) such primes, and unique factorization gives \(V=|\mathcal V|\gg_{K,B} H/(\log X)^B\). Norms of these products ≤H. Every χ_p is 1 on each v∈V because its prime ideal factors lie above q≤X, q≠r, which split by the assumption. Let \(W\) be a fixed nonnegative smooth weight on [0,∞), equal 1 on [0,1], compactly supported. For distinct p,p', the same Hecke Burgess bound of [Yang, arXiv:2305.10719, Corollary 1.2](https://arxiv.org/pdf/2305.10719) in fixed field K yields
\[
 \sum_{\mathfrak a}\chi_p(\mathfrak a)\overline{\chi_{p'}(\mathfrak a)}
              W(N\mathfrak a/H)
 \ll_{K,\eta} H^{1/2}X^{2Ad(3/16+\eta)}
 =O(H X^{-\delta})
\]
for a sufficiently small fixed η>0, some δ>0, by Mellin inversion and contour shift to Re z=1/2. Exactly as in the earlier Hecke proof, finite Euler factors from imprimitive characters over r are bounded, Mellin transform rapid decay, Hecke L-function entire for a nonprincipal character. One may use convexity instead with a larger fixed B, so no delicate threshold on B is essential. Diagonal weight sum is O_K(H) by fixed-field ideal count.

If J is number of candidate p, then
\[
 J^2 V\le\sum_{\mathfrak a} W(N\mathfrak a/H)
              \left|\sum_p\chi_p(\mathfrak a)\right|^2
 \ll_K J H+ J^2 H X^{-\delta}.
\]
Because HX^{-\delta}=o(V), absorb to obtain \(J\ll H/V\ll(\log X)^B\). This is a bound on candidate **rational primes across the entire polynomial-height range**, not merely a field class count or one dyad.

For each such candidate p>X, the usual factorial close-gap fibre bound gives \(O(X^{2/3})\) actual ordinary visits in [X,2X] with n<p (hence actual square/e-depth visits). For completeness at any gap h between successive visits, \(\prod_{j=1}^h(n+j)\equiv1\bmod p\), at most h distinct starting residues. Sum over h≤X^{1/3} and use disjoint interval length for longer gaps. For normalization fixed C, the same ratio cancels C and s, and p>n excludes visits to unsuitable n≥p. Thus exceptional physical rows ≤\(O(J X^{2/3})=o(X)\). Finite menus union and ordinary density-one diagonal construction give the stated slowly growing cutoff; no bound on prime factors of e removed by this argument.

## 3. Superpolynomial owner-height extension of the density screen

For any fixed \(\rho<4/[9(r-1)]\), \(\rho>0\), the same density-one conclusion holds for actual p with
\[
 p\le\exp\!\left(\rho\frac{(\log n)^2}{\log\log n}\right).
\]
More precisely take \(\rho<\rho'<4/(9d)\) to absorb dyad endpoints \(n\in[X,2X]\), \(d=r-1\). Put \(l=\log X,\ \ell=\log\log X\). Choose fixed b,η with \(0<b<1/3,\ 0<\eta<1\), \(b(1-\eta)>3d\rho'/4\), and \(j=\lceil bl/\ell\rceil\). Use prime ideals of K of norm in \([X^{1-\eta},X]\), omitting r (all selected norm large anyway). Their reciprocal sum \(S\asymp_{K,\eta}1\) is bounded above and below by positive constants, by fixed-field prime ideal Mertens (higher-degree primes negligible). Products of j distinct prime ideals have reciprocal weight \((1-o(1))S^j/j!\): in the ordered independent tuples with weights 1/Np, repeated-prime collision weight is at most \(O(j^2 X^{-1+\eta}/S)\) times total, by union bound. By Stirling this distinct-product reciprocal weight is \(X^{-b+o(1)}\).

Bin the product norm range by logarithmic intervals of width \(\sqrt l\); there are only polylogarithmically many bins since log norms O(l²/ell). Choose one bin of maximal reciprocal weight, let H be its upper endpoint and V its distinct product count. Then 
\[
 V\ge H X^{-b+o(1)},\quad
 \log H\ge(b(1-\eta)+o(1))l^2/\ell.
\]
Indeed every norm in bin lies between H exp(−√l) and H, and every prime ideal norm≥X^(1−η). All these ideals have χ_p=1 for every candidate p.

For candidate p,p'≤exp(\rho' l²/\ell), their product character conductor ≤exp((2d\rho'+o(1))l²/\ell), so Yang's smoothed Hecke bound gives offdiagonal size ≤\(H^{1/2}\exp((3d\rho'/8+o(1)+\xi)l²/\ell)\) for arbitrarily small fixed ξ>0, after bounded factors over r. By b(1−η)>3dρ'/4, this is \(H\exp(-c l²/\ell)=o(V)\) with c>0, uniformly. The same Gram inequality as §2 gives candidate count \(J\ll H/V\le X^{b+o(1)}\). Each actual p accounts for O(X^{2/3}) factorial rows, so exceptional rows \(O(X^{2/3+b+o(1)})=o(X)\) with fixed power saving. This uses all actual owner heights in the displayed superpolynomial range, no prime upper dyad and no cofactor profile. As before it removes fixed odd prime divisors of the projection multiplier, not the possibility of a growing prime defect.

## 4. Exact elementary all-height even-index exclusion for negative shift

Let e even and s=−1, and suppose the actual square factor satisfies \(x=p^e<y=(F-1)/x\), so its minus projection \(L=y-x>0\) has norm +1 (for large L the positive unit lies in a real quadratic field). If this projection unit is an even power of a maximal-order unit, write λ=ε² for an algebraic integer unit ε of norm δ=±1 and integer trace T. Then \(L=T^2-2\delta\). Since \(xy=F-1\),
\[
 \boxed{\quad F=xL+x^2+1=xT^2+(x-\delta)^2
            =(p^{e/2}T)^2+(p^e-\delta)^2.\quad}
\]
The right side is an integer sum of two squares. But for sufficiently large n, there is a rational prime q≡3 mod4 in (n/2,n] outside fixed normalization C, giving v_q(F)=1. Contradiction. Thus the positive-norm minus projection has odd unit multiplier **at every height of an actual even-power square factor less than its cofactor**. No cofactor model, height cutoff, or checked abc input. The negative-norm projection has odd multiplier automatically.

For completeness this replaces the weaker local proof: if q≡3 mod4≤n and q∤x²−1, reduced λ roots −x,−x^−1 are distinct nonsquares in F_q, so square λ impossible; considering full factorial valuations strengthens this further, but the sum-of-squares identity gives the clean all-height result. For positive shift only the negative-norm projection is automatically odd; the positive one may have even defect not excluded here.

Combining with §§2–3 gives for e=2 and negative shift, both actual projection units either fundamental or have multiplier with least prime factor tending to infinity on density-one rows throughout every fixed polynomial owner-height band (and the stated fixed-r superpolynomial bands). For positive shifts the same holds for the negative-norm projection and for the odd part of the positive-norm multiplier. This is unconditional fixed-prime defect saturation, not full maximal-unit primitivity: arbitrarily growing prime-index defects remain possible. It excludes no unrestricted singleton square owner.
