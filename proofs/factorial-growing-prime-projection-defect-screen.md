# Growing prime defect saturation and polylogarithmic index in actual factorial projections

31 December 2026. AI-assisted research note checked by a separate AI reviewer. Unconditional analytic extension of the fixed-prime projection-unit defect theorem. Let fixed positive normalization C, sign s=±1, F=n!/C, S=F+s>0. For actual exterior p>n with x=p^e|S for fixed e≥2, set y=S/x. On fixed polynomial-height bands p≤n^A, A>1, y>x and the actual projection units
\[
 L_\sigma=y+\sigma x,\quad \tau=\sigma s,\quad
 \lambda_\sigma=(L_\sigma+\sqrt{L_\sigma^2-4\tau})/2=\varepsilon_\sigma^{k_\sigma},
 \qquad \sigma=\pm1
\]
are defined in the real quadratic maximal field, ε the positive fundamental unit. We improve the least-prime-factor cutoff of their actual multiplier to order log n/loglog n, and use p-adic logarithms to bound how many growing primes can remain. Not full primitivity or square-owner exclusion.

## 1. Uniform growing-r Kummer character packing

For any odd prime r∤e dividing kσ, the previous local residue descent shows p is an rth power modulo **every** rational q≤n, q≠r. Indeed λ is an rth power in the quadratic field, its reductions over q are σp^e or s/p^e, descend rth-power property through residue degree at most 2, signs rth powers, and gcd(r,e)=1. Thus all q≤n,q≠r split completely in \(K(p^{1/r})/K\), \(K=\mathbf Q(\zeta_r)\), degree d=r−1. This uses actual factorial residue, no arbitrary-cofactor approximation.

Fix large X and A. For a specified odd r≤κ_A logX/loglogX (small constant chosen below), consider candidate primes p in \((X,(2X)^A]\) satisfying this local condition for every q≤X,q≠r. Choose a primitive nontrivial order-r Hecke character χ_p corresponding to Kummer extension \(K(p^{1/r})/K\). It is nontrivial since rational p not rth power in K (valuation at any p prime is one; p>n>r so K unramified there). At every prime above p this extension is totally tamely ramified by Eisenstein X^r−p over its unramified local field. Its conductor exponent one there; unramified outside p,r. We also need a uniform r bound at its prime above r. The relative field discriminant ideal divides the relative monogenic discriminant \((r^r p^{r-1})\); by conductor-discriminant all r−1 nontrivial powers of χ_p have the same local conductor and their product is the relative discriminant. At the unique prime over r of K, v(r)=r−1; hence its conductor exponent ≤r and norm contribution ≤r^r. Thus
\[
 N\mathfrak f_{\chi_p}\le r^r p^d .
\]
For distinct p,p', \(\chi_p\bar\chi_{p'}\) nonprincipal since at p one factor ramifies and the other not. Its primitive conductor divides the product of the two, so its absolute analytic finite conductor Q is at most
\[
 |\operatorname{disc}K|\,r^{2r}(pp')^d\le r^{3r}(pp')^d.
\]
The only potentially removed Euler factor from the product's imprimitive extension of the primitive character lies over r (tame conductor exponent at p,p' stays nonzero). Norm of this prime is r. Uniformly in the growing r range,
\[
 \log Q\le (2A+o(1))d\log X,
\]
since r log r=o(d log X).

### A uniform smoothed character bound without fixed-field subconvexity

Use the classical functional equation of primitive finite-order Hecke L-functions (e.g. [Thorner–Zaman, *Explicit estimates for the zeros of Hecke L-functions*, equations (2.1)–(2.3)](https://www.sciencedirect.com/science/article/pii/S0022314X15003455); the complex archimedean gamma factor is \(\Gamma_\mathbb C(s)=2(2\pi)^{-s}\Gamma(s)\), equivalently one \(\Gamma(s)\) per d/2 complex places). For a primitive nonprincipal finite-order χ of K the completed entire function has equation with conductor Q and root number of absolute value 1. Since K is totally imaginary and finite-order character trivial at complex places, applying it at \(-1/2+it\) bounds
\[
 |L(-1/2+it,\chi)|\le Q\,C^d(1+|t|)^d.
\]
Here directly \(|L(3/2-it,\bar\chi)|\le\zeta_K(3/2)\le\zeta(3/2)^d\), and the gamma ratio is exact:
\[
 \left|\frac{\Gamma(3/2-it)}{\Gamma(-1/2+it)}\right|
    =|(1/2-it)(-1/2-it)|\le(1+|t|)^2.
\]
Raise this to the d/2 power and include the fixed 2π factors in C^d. All constants absolute, no fixed-field subconvex constant is used. If the imprimitive Euler factor at r is removed, its modulus on this line is ≤1+√r, harmless.

Mellin inversion for e^(−x) and shift to Re z=−1/2 give for any such nonprincipal product character
\[
 \left|\sum_{\mathfrak a}\chi(\mathfrak a)e^{-N\mathfrak a/H}\right|
 \ll H^{-1/2} Q\,\exp(O(d\log(d+2)))(1+\sqrt r).               \tag{1}
\]
There is no residue at zero: completed primitive function entire, and its d/2≥1 gamma poles at zero force L zero of order at least d/2, canceling the simple Γ pole of the Mellin transform. Imprimitive finite factors preserve that zero. Horizontal shifts justified by standard polynomial growth in finite strips from the same functional equation/absolute Dirichlet series and Phragmén–Lindelöf (only pointwise in the individual field needed), with exponential decay of Γ. The integral of |\Gamma(-1/2+it)|(1+|t|)^d is bounded by exp(O(d log(d+2))) by Stirling, constants absolute. At the starting Re z=2 the ideal sum absolutely converges. Thus the degree dependence in (1) is explicit and uniform.

### Prime products and exact candidate count

Choose j=ceil((2A+2)d) and H=X^j. For every selected r, primes q∈[X/2,X] with q≡1 mod r number ≫X/(d log X) uniformly by the classical Siegel–Walfisz theorem for r≤log X (fixed logarithmic range), since main term of that size dominates the uniform errors. Each yields d distinct degree-one prime ideals of K, hence the total available prime ideal list has length \(\gg X/\log X\) with constant independent of r (and excludes r,p automatically). Let V be products of j distinct prime ideals from this list; they have norm ≤H, unique ideal prime factorization, and
\[
 |V|\ge \left(\frac{c X}{j\log X}\right)^j,\qquad
 H/|V|\le \exp(O_A(d\log\log X)).
\]
Indeed j=O_A(d)≪_A log X, hence j much smaller than half the available number, and the binomial coefficient lower bound applies. Every candidate χ_p is 1 on every such ideal.

For off-diagonal pairs, (1) gives
\[
 |\text{weighted sum}|\le H^{-1/2}X^{(2A+o(1))d}
                         \exp(O(d\log(d+2)))=H X^{-\Omega_A(d)}
\]
uniformly (because 1.5j≥(3A+3)d). For the diagonal ideal sum use \(e^{-z}\ll z^{-s}\), \(s=1+1/\log H\in(1,2]\), uniform constant. Then
\[
 \sum_{\mathfrak a}e^{-N\mathfrak a/H}
 \ll H^s \zeta_K(s)\le eH\,\zeta(s)^d
 \ll H(2\log H)^d
 =H\exp(O_A(d\log\log X)).
\]
This avoids fixed-field ideal-count constants and holds for every growing cyclotomic K.

If J candidates p, the smoothed Gram now gives
\[
 e^{-1}J^2 |V| \le \sum_{\mathfrak a} e^{-N\mathfrak a/H}
                \left|\sum_p\chi_p(\mathfrak a)\right|^2
 \ll H \exp(O_A(d\log\log X)) J+H X^{-\Omega_A(d)}J^2.
\]
The off-diagonal is o(|V|) uniformly by the |V| lower bound. Absorb to get \(J\le\exp(C_A d\log\log X)\) with a fixed constant C_A (independent of r≤κ range). Choose κ_A sufficiently small, e.g. 1/(10(C_A+1)) with all constants fixed using the wider ambient r≤log X; then J≤X^{1/10+o(1)}. Union over r≤κ_A logX/loglogX still gives at most X^{1/10+o(1)} candidate primes. Each p has O(X^{2/3}) actual rows by factorial gap bound; so the exceptional row count O(X^(23/30+o(1))) is o(X). Thus on density-one actual rows, uniformly every polynomial-height owner p≤n^A and both signs σ, there is **no odd prime r∤e below κ'_A log n/loglog n** dividing its projection multiplier (adjust κ for dyad endpoints).

The odd primes dividing fixed e are already excluded pointwise in this range by the companion unique r-th trace proof. Excess 2-primary defects v_2(k)>v_2(e) likewise already excluded on density-one polynomial rows by the companion quadratic Gram theorem. So all odd prime divisors of k are above this explicit growing threshold, and the 2-primary exponent bounded by v_2(e) simultaneously.

## 2. Effective polylogarithmic upper bound on the projection index

For the same actual factorization, exact identity \(N_K(\lambda_\sigma-\sigma x)=-\sigma F\) in its real quadratic projection field \(K=\mathbf Q(\lambda_\sigma)\). Indeed \(N\lambda_\sigma=\sigma s\), trace L, and norm difference is \(\sigma s-\sigma x L+x²=-\sigma F\). At q=2 a normalized valuation in one of the two embeddings into the algebraic closure of Q_2 is at least \(v_2(F)/2\gg_C n\) (the two valuations sum to v_2F). Both λ=ε^k and p^e are 2-adic units. Thus
\[
 v_2(\varepsilon^{2k}-p^{2e})
   =v_2((\lambda-\sigma p^e)(\lambda+\sigma p^e))\gg n
\]
at this embedding. The sum factor is integral locally, nonnegative valuation; both factors nonzero (norms of λ and rational p^e differ). ε and rational p multiplicatively independent since their norms have magnitude 1 and p², and ε>1.

Apply the original [Bugeaud–Laurent 1996, Corollaire 1](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), with prime 2, \(\alpha_1=\varepsilon,\alpha_2=p,b_1=2k,b_2=2e\), both local units; its \(D=[\mathbf Q(\epsilon,p):\mathbf Q]/f\) is 1 or 2, f≤2, so all prime/degree constants absolute. It bounds valuation by
\[
 O(H_1H_2(\log(2+b'))^2),\qquad
 b'=2k/(D H_2)+2e/(D H_1),
\]
with \(H_i\ge\max(h(\alpha_i),\log2/D)\). Choose H_2=log p, H_1≍h(ε)=.5log ε (positive lower bound by minimal real quadratic unit norm ±1). Then \(b'\ll_e1+k/\log p\), and \(k h(\epsilon)=h(\lambda)\ll\log F\ll n\log n\). Hence
\[
 n\ll_e h(\epsilon)\log p\,(\log(2+k/\log p))^2
 \ll_e\frac{n\log n\,\log p}{k}(\log(2+k/\log p))^2.
\]
Writing u=k/logp and inverting \(u\ll_e\log n(\log(2+u))^2\) by monotonicity of u/log²(2+u) for large u yields
\[
 \boxed{k\ll_e \log p\,\log n\,(\log\log n)^2.}
\]
This is effective with the fixed normalization C and fixed e (as usual y>x and λ arch height≪logF). In polynomial owner bands it gives \(k\ll_{A,e}(\log n)^2(\log\log n)^2\), without any lower bound on the projection field discriminant.

## 3. Combined actual multiplier structure

On the density-one polynomial-height rows of §1, every odd prime factor of actual k is >κ'_A logn/loglogn, and §2 gives k≤C_{A,e}(log n)^2(loglog n)^2. A product of three such odd primes counted with multiplicity exceeds this upper bound for large n, so the odd part of each multiplier is **either 1, a single growing odd prime, or a product of two growing odd primes (possibly equal)**. The 2-primary exponent is at most v_2(e) there by companion proof. For exact square owners e=2 and negative shift both actual multipliers are odd (one by norm sign, other by exact elementary sum-of-squares contradiction), so the full multiplier has those three forms. For positive shifts same holds to odd part, with at most one factor 2 in the positive-norm projection. All statements include actual isolated owners with arbitrary remaining cofactor. This is a nonconditional reduction of possible maximal-unit defects, not a proof that their remaining prime factors vanish or a fixed-shift squarefree-infinitude theorem.
