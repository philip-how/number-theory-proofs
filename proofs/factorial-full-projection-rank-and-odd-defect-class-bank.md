# Full independent projection field rank of actual smooth-summand power transform bank

10:30 pass. Strengthens pairwise distinct field bank to full Kummer independence. Fix c nonzero, 1<C<9√Euler(e)/4, F=n!/|c|, s=sign(c), and actual exterior p>n with p²|F+s and p≤n^C. Smooth-summand construction gives d odd positive, A=p²−d², t=d²/A∈Q_{>0}\{1}, δ∈(0,1), M=floor(n^(δ/2)), and actual smooth sources F_m=F t^m, shifted sign s_m=(-1)^m s, integer y_m=(F_m+s_m)/x with x=p² for 0≤m≤M. For σ=±1 define τ=σs_m and the usual real quadratic unit discriminant
\[
 \Delta_{m,\sigma}=(y_m+\sigma x)^2-4\tau>0.
\]
Then the \(2(M+1)\) actual classes \([\Delta_{m,\sigma}]\in\mathbf Q^\times/\mathbf Q^{\times2}\) are **linearly independent** for all sufficiently large n, uniformly for every original actual owner under the height bound. Hence the compositum of their real quadratic fields has exact degree \(2^{2(M+1)}\). In addition the independent primitive-unit bank theorem gives all but polylogarithmically many of these \(2(M+1)\) fields their full fundamental unit as the exhibited projection unit. No unrestricted owner exclusion follows.

## Distinct polynomial root sets, or extreme root for each subset

Regard F as variable X and define rational quadratic polynomials
\[
 D_{m,\sigma}(X)=\left(\frac{t^m X+s_m}{x}+\sigma x\right)^2-4\tau .
\]
Leading coefficient \((t^m/x)^2\); normalized monic roots
\[
       \zeta_{m,\sigma}^{\pm}
          =(-s_m-\sigma x²\pm2x\sqrt\tau)\,t^{-m}.
\]
For τ=-1 these roots are nonreal conjugates with nonzero real part \(\mp(x²-1)t^{-m}\) determined by parity of m, since σ=-s_m. Within fixed parity their root-pair numerators are constant; roots on the same sign of imaginary part at distinct m cannot coincide because t^{-m} distinct positive, and conjugate roots have opposite imaginary sign. Across opposite parity real parts have opposite sign, so no coincidence. Thus all negative-norm polynomial roots are globally distinct, disjoint also from all real roots of τ=+1.

For τ=+1, σ=s_m and both roots are real of sign −s_m (since x=p²>1), with respective absolute values \((x+1)^2 t^{-m}\) and \((x-1)^2 t^{-m}\). Opposite parities have opposite root signs. Within one fixed parity take any nonempty selected subset; choose index with largest t^{-m} among those selected (unique, t≠1). Its larger absolute root \((x+1)^2t^{-m}\) is strictly larger in absolute value than its other root and both roots of every other selected index of that parity. Hence it is simple in the selected product even if some smaller roots of the other polynomials coincide.

For ANY nonempty subset I of the whole 2(M+1) bank, the product of polynomials \(D_i(X)\) has a simple complex root: if a negative-norm polynomial included, either of its nonreal roots is unique; otherwise choose either selected positive-norm parity and its extremal root as above. Therefore this product is not a square in Q[X].

## Uniform square-root expansion at the factorial point

Write k=|I|, 1≤k≤2(M+1), and
\[
 \prod_{i\in I} D_i(X)=a² P(X),\qquad a=\prod_{(m,\sigma)\in I} t^m/x>0,
 \qquad P(X)=\prod_{\ell=1}^{2k}(X-\zeta_\ell)
\]
monic rational degree 2k, nonsquare. All \(\zeta_\ell\in\mathbf Q(i)\), and all their denominators divide the common integer \(Q=d^{2M}\) because \(t^{-m}=A^m/d^{2m}\); normalized roots have integer/Gaussian integer numerators over that denominator. All moduli ≤H for some \(H\ge2\) with \(\log H=O_C((M+1)\log p)\), since x²±1±2x≪p^4 and numerator/denominator of t ≤p². Also \(\log Q=O_C(M\log p)\). The rational height (max of numerator and denominator absolute values) of a is \(\exp(O_C(k(M+1)\log p))\), directly from product formula.

Consider the analytic square root near z=0
\[
     V(z)=\prod_{\ell=1}^{2k}(1-\zeta_\ell z)^{1/2}
       =\sum_{\nu=0}^\infty v_\nu z^\nu,\qquad v_0=1,
\]
with branches normalized value1 at 0. Its square is \(\prod(1-\zeta_\ell z)\in\mathbf Q[z]\); uniqueness of the formal square root with constant1 implies all v_ν rational. Since the dyadic binomial coefficients \(\binom{1/2}{j}\) have denominator dividing 4^j (e.g. Catalan formula for j≥1), all products contributing to v_ν lie in \((4Q)^{-\nu}\mathbf Z[i]\); hence \((4Q)^\nu v_\nu\in\mathbf Z\) by rationality. On the circle |z|=1/(2H), every factor modulus≤sqrt(3/2), so \(|V(z)|\le(3/2)^k\). Cauchy gives \(|v_\nu|\le(3/2)^k(2H)^\nu\).

Let \(S(X)=\sum_{\nu=0}^k v_\nu X^{k-\nu}\in\mathbf Q[X]\) be the polynomial part of the formal square root of P. Common denominator divides \(D=(4Q)^k\), and coefficients are in magnitude at most \((3/2)^k(2H)^k\). At X=F, positive huge, branch \(\sqrt{P(F)}=F^k V(1/F)>0\) as follows from P(F)>0 and continuous real V starting 1 (F>2H). The tail obeys
\[
  |\sqrt{P(F)}-S(F)|
  \le F^k(3/2)^k\sum_{\nu>k}(2H/F)^\nu
  \le \exp(O_C(k(M+1)\log p))/F.                         \tag{1}
\]
All constants independent of subset and n. To see the difference nonzero, \(R=P-S²\) is a nonzero rational polynomial because P nonsquare. Its degree≤2k, all denominators divide D² (P coefficient of any degree from products of ≤2k roots has denominator dividing Q^{2k}), coefficient magnitudes bounded by \(\exp(O_C(k(M+1)\log p))\) via the root bound, S coefficients and sum over ≤k+1 terms. Thus its highest nonzero coefficient magnitude≥D^-2. Cauchy root bound gives every complex root of R absolute size at most \(\exp(O_C(k(M+1)\log p))\). If R is a nonzero constant there are no roots anyway. Since k≤2(M+1) and M²≤n^δ with δ<1,
\[
               k(M+1)\log p=O_C(n^\delta\log n)=o(n\log n)=o(\log F).
\]
Therefore R(F)≠0. This checks exact inequality in (1) is a nonzero discrepancy, not a potentially square specialization.

Finally evaluate the original subset product at X=F. It is a positive integer, all factors \(\Delta_{m,\sigma}\) actual integral nonsquare discriminants from y_m. If product square, \(N=a\sqrt{P(F)}\) is a positive integer. But \(aS(F)\) rational of denominator≤ \(\exp(O_C(k(M+1)\log p))\) and differs from N by a nonzero amount at most \(\exp(O_C(k(M+1)\log p))/F\) by (1) and the height bound for a. For large n this is strictly less than the reciprocal denominator lower bound for a nonzero difference between a rational of that denominator and an integer. Contradiction. Every nonempty subset product is nonsquare, exactly full independence of all quadratic classes.

This proof does not rely on BL or the weaker pairwise field separation (except as previous context for the independent primitive-unit companion). It uses only actual smooth-summand power transform integrality and subexponential heights, positivity, and elementary rational square-root expansion. Degree grows exponentially in the polynomial bank length; still no contradiction with the owner or bound on this compositum.

# Common complete splitting below n/K and actual large-prime rank of full projection field bank

Continuation of exact full independent rank theorem, 10:40 pass. Keep its notation F=n!/|c|, p>n actual square owner p≤n^C, x=p², smooth transform sources F_m=F(d²/A)^m, m≤M=floor(n^(δ/2)), s_m=(-1)^m s, σ=±1, τ=σs_m, \(\Delta_{m,\sigma}=(y_m+\sigma x)^2-4τ\), \(y_m=(F_m+s_m)/x\). All prime factors of A≤n^(1−δ), and removal m v_q(A)=O_C(M logn)=o(n^δ) uniformly. Full rank theorem gives independent 2(M+1) rational quadratic squareclasses. The compositum in fact **splits completely at every rational prime q≤n/K_C** for fixed sufficiently large constant K_C, and at every q≤n except O_C(1) primes. Moreover deleting all prime coordinates q≤n loses at most O_C(1) rank, so at least \(2(M+1)-O_C(1)\) distinct primes >n divide projection discriminants to odd valuation, and rank of their restricted parity vectors at primes>n satisfies that lower bound. These primes concern the projection discriminant bank, not necessarily n!+c. No contradiction with existence of original owner.

## Uniform local square proof including collision and 2

For any q≤n, x is a q-adic unit and \(a_q=v_q(F_m)>0\) by the smooth summand valuation theorem. Define nonzero rational \(d_0=\sigma x-s_m/x=(\sigma x²-s_m)/x\). Directly
\[
 \Delta_{m,\sigma}-d_0²=2(\sigma x+s_m/x)F_m/x+(F_m/x)^2
\]
has q-adic valuation at least a_q. Thus Hensel at d_0 for Z²−Δ gives Δ square in Q_q whenever \(a_q>2v_q(2d_0)\).

Uniformly for q≤n^{1/2}, if q|A then v_q(F_m)≥floor(n/q)−v_q(|c|)−M v_q(A)≥n^δ−o(n^δ) because q≤n^(1−δ). If q∤A, v_q(F_m)≥floor(n/q)−v_q(|c|)≥n^{1/2}−O_c(1). Hence \(a_q\gg_C n^{\min(\delta,1/2)}\), whereas \(v_q(2d_0)\le\log(2(x²+1))/\log2=O_C(\log n)\). Hensel condition holds incl q=2.

For q>n^{1/2}, \(v_q(2d_0)\le\log(2(x²+1))/\log q=O_C(1)\) uniformly. If q|A still a_q≫n^δ. Otherwise for large n fixed c absent and a_q≥floor(n/q)≥n/q−1. Choose a fixed K_C larger than twice the preceding uniform O_C(1) bound plus 2. Then all q≤n/K_C satisfy Hensel. For every q odd up to n with q∤x²−τ, d_0 is a q-unit, derivative 2d_0 unit, so the same criterion holds as soon as a_q≥1, without small q restriction. Thus only possible nonsplit q≤n belong to
\[
 \{\,q\in(n/K_C,n]:q\mid x^4-1\,\},
\]
because τ=±1. There are at most \(\log(x^4-1)/\log(n/K_C)=O_C(1)\) such distinct primes, common to the entire bank. All q where each Δ square in Q_q split in each quadratic field, hence split completely in their compositum (tensor local extension generated by these square roots is trivial). In particular all their normalized discriminant valuations there even, so those prime coordinates vanish from every rational squareclass.

The parity-vector space over F2 indexed by all rational primes has full bank rank 2(M+1). Removing at most O_C(1) potentially nonzero coordinates q≤n decreases rank by at most that many by dimension of the projection kernel. The restricted parity vectors therefore have rank≥2(M+1)−O_C(1), and their union support has at least that many rational primes >n. This is a pointwise actual large-prime projection bank theorem through the expanded smooth-summand owner-height range.

# Wild local saturation of actual factorial projection multiplier defects

10:30 pass, unconditional. Fix C positive integral, s=±1, removed exponent e≥2 fixed. Put F=n!/C, actual p>n, x=p^e|F+s, y=(F+s)/x. For σ=±1 let L=y+σx, τ=σs, λ=(L+√(L²−4τ))/2=ε^k be the actual real quadratic projection unit relative to positive full fundamental unit. Assume p≤exp(n^(1−δ)) for an arbitrary fixed δ>0 (nonempty only δ<1). Then for every odd divisor b|k with gcd(b,e)=1, **p is a bth power in Q_q for EVERY rational prime q≤n**, including q|b. In particular for each odd prime r|b,
\[
                 v_r(p^{r-1}-1)\ge 1+v_r(b).
\]
The associated Kummer extension \(E=K(p^{1/b})/K,\ K=\mathbf Q(\zeta_b)\), for b>1, has cyclic degree b, every prime over rational q≤n splits completely (including the wild primes dividing b), and ramifies exactly at the primes over p, tamely totally ramified. Every faithful character has conductor \((p)\) of norm \(p^{\varphi(b)}\); the exact relative discriminant ideal is \((p)^{b-1}\), and absolute discriminant
\[
 |D_E|=|D_K|^b\,p^{\varphi(b)(b-1)}.
\]
This removes the potential wild conductor factor from the previous Kummer character screen and imposes a rational Wieferich-type necessary condition at each large defect prime. No prohibition on multiplier 1, unrestricted owner exemption, or improved density theorem asserted.

## Proof

The earlier independently checked Bugeaud–Laurent 2-adic projection bound yields
\[
 k\ll_{e,C} \log p\,\log n(\log\log n)^2
\]
for x<y, which holds overwhelmingly in the present height range; in particular b≤k≤n^(1−δ/2) for all large n. Fix any q≤n. The exact identity
\[
 N_{\mathbf Q(\lambda)/\mathbf Q}(\lambda-\sigma x)=-\sigma F
\]
gives at least one embedding of the quadratic field into an algebraic closure of Q_q with normalized valuation v_q(λ−σx)≥v_q(F)/2. Indeed both differences integral locally, and their valuations sum to v_qF. Let K_v be its completed local field, degree at most two. Since p>n, σx is a q-unit and
\[
 v_q\left(\frac{\lambda}{\sigma x}-1\right)\ge v_q(F)/2.
\]
For q∤b, the right side is positive for all q≤n once n is sufficiently large (C fixed, even at q|C factorial valuations eventually dominate). Hensel at the simple root 1 proves that λ/(σx) is bth power in K_v. For q|b, q≤n^(1−δ/2), so
\[
 v_q(F)/2\ge \tfrac12(\lfloor n/q\rfloor-v_q(C))\gg_C n^{δ/2}>2v_q(b)
\]
uniformly since v_q(b)≤log b/log2. The strong Hensel inequality at 1 for Z^b−λ/(σx) again gives a bth root in K_v; normalized valuation convention works identically with its ramification degree since multiplying both sides by that degree preserves strictness.

But λ=ε^k is already a bth power in K_v. Their quotient σx, and then x itself since b odd, are bth powers. gcd(e,b)=1 gives p a bth power in K_v by Bezout. Taking norms to Q_q, p^[K_v:Q_q] is bth power in Q_q; gcd([K_v:Q_q],b)=1, so another Bezout gives p as bth power in Q_q. This includes the local collision branches that were not simple mod q; the norm identity avoids any root distinction.

For an odd prime r|b, write p=z^b with z a unit in Z_r. Since z^{r−1}≡1 mod r, the usual odd-prime LTE gives \(v_r(p^{r−1}-1)=v_r(z^{r−1}-1)+v_r(b)\ge1+v_r(b)\) (if z^{r−1}=1 then p^{r−1}=1 impossible for rational prime p>1). This is the asserted exact wild congruence.

Finally b<p, so p unramified in cyclotomic K. At every prime over p, Z^b−p Eisenstein; local degree b, and p∤b gives tame total ramification. Since K contains all bth roots of unity, the global extension is cyclic degree exactly b. The polynomial's discriminant is ±b^b p^{b−1}, so ramification elsewhere could only occur at q|b; but every such q≤n has rational local bth root p∈Q_q, so the polynomial splits over every K-completion at q (roots obtained by multiplying that root by roots of unity). Same splitting for every q≤n. This establishes the exact ramification assertion; for tame totally ramified degree b, relative different exponent b−1, and faithful-character conductor exponent1. Consequently relative discriminant is product of all primes over p to exponent b−1, i.e. (p)^(b−1); tower formula gives the absolute discriminant displayed.

For a single prime defect r, this means primitive χ conductor norm exactly p^(r−1), rather than ≤r^r p^(r−1) as previously used. All old analytic estimates remain valid (with a smaller conductor); this does not on its own enlarge their asymptotic cutoff.

# One actual odd projection defect forces a large unramified r-class bank

10:30 pass. Structural consequence of primitive/full-rank smooth transform bank, conditional ONLY on existence of an actual odd multiplier defect, not on GRH. Fix c nonzero, \(1<C<9\sqrt{\mathrm e}/4\), original factorial F=n!/|c|, s=sgn c, actual p>n, p²|F+s, p≤n^C. Let \(F_m=F(d²/A)^m\), \(s_m=(-1)^m s\), x=p², y_m=(F_m+s_m)/x, M=floor(n^(δ/2)), as in smooth-summand bank. Projection units λ_i for i=(m,σ), fields K_i=Q(λ_i), norms τ_i=σs_m, actual multiplier k_i relative full positive fundamental ε_i. Assume an odd prime r divides k_{0,σ0} for one original m=0 unit. Then:
1. For each primitive projection unit λ_i (k_i=1), the cyclic degree r extension \(M_i=K_i(\zeta_r,\lambda_i^{1/r})/B_i=K_i(\zeta_r)\) is unramified at ALL finite primes and split at every prime above each rational q≤n. Thus r divides the ideal class number of B_i.
2. Let E₀ compositum of all 2(M+1) independent quadratic projection fields, and B=E₀(ζ_r). The elementary abelian Kummer extension \(B(\lambda_i^{1/r}: k_i=1)\) is everywhere unramified, split above all q≤n, and has exact degree \(r^L\), where \(L\ge2(M+1)-O_C((\log n)^2(\log\log n)^2)\) is number of primitive units. Consequently the r-rank of ideal class group of B is at least L.
3. More economically, for each primitive field there is a distinct cyclic degree r−1 totally imaginary field \(J_i\subset B_i\) (“twisted cyclotomic” companion) with an everywhere unramified cyclic degree r extension split above q≤n. Thus r divides class number of every J_i. For r=3 these are precisely the imaginary quadratic fields Q(sqrt(−3Δ_i)). These conclusions tie a single defect in the original actual owner to polynomially many distinct class-group divisibility constraints. They do not prove such constraints impossible or exclude multipliers 1 or purely even defects.

## Local propagation from actual original odd defect

BL bound for k_{0,σ0} gives \(r\ll_C(\log n)^2(\log\log n)^2\), in particular r≤n^{1/2} eventually. The wild-local saturation theorem for the original F (b=r odd coprime removed depth2) implies p an rth power in Q_q for every rational q≤n, including q=r. For each transformed source and projection unit, the exact quadratic norm identity
\[
             N_{K_i/\mathbf Q}(\lambda_i-\sigma x)=-\sigma F_m
\]
gives at least one q-adic embedding normalized v_q(λ_i−σx)≥v_q(F_m)/2, by adding valuations of the two conjugates; x=p² is q-unit. Hence \(\lambda_i/(\sigma x)\equiv1\) to positive valuation. For q≠r, Hensel for rth root at 1 gives that quotient an rth power in the corresponding K_i-completion. For q=r, uniform high valuation likewise: if r|A then v_r(F_m)≥n^δ−o(n^δ), otherwise ≥floor(n/r)−v_r(|c|)≫ n^{1/2}; either exceeds 4 for large n. Thus v_r(λ_i/σx−1)>2v_r(r)=2, strong Hensel applies. Since p rth power in Q_q, and σ=±1 rth power for odd r, σx is also rth; hence λ_i an rth power in that completion. The other conjugate branch obeys \(\overline\lambda_i=\tau_i/\lambda_i\), \(\tau_i=\pm1\) an rth power; under conjugation rth root existence persists, so every completion over q≤n has this local property (regardless of split/inert/ramified).

For k_i=1, λ_i is not an rth power in K_i: an rth root in this field would have all nonarchimedean valuations zero (λ_i unit), positive at chosen real embedding since r odd and λ_i>0, hence is an integral unit ε_i^a with a positive integer, impossible r a=1. If λ_i became an rth power in B_i=K_i(ζ_r), taking norm to K_i gives λ_i^[B_i:K_i] rth power in K_i, degree divides r−1 coprime r, contradiction by Bezout. Therefore M_i/B_i cyclic degree r by Kummer theory.

Ramification outside rational r impossible since λ_i algebraic integral unit and the polynomial Z^r−λ_i has discriminant ±r^rλ_i^(r−1), a unit at such places; monogenic order discriminant bounds relative field discriminant as usual. At rational r the local split property above makes polynomial split into distinct linear factors over every completion of B_i (ζ_r present). So M_i/B_i everywhere unramified, including infinity since B_i totally imaginary. Same local split conclusion at every prime over q≤n. By global class field theory, r divides |Cl(B_i)|. The class-rank claims below use ordinary ideal class groups, no subtle real narrow condition.

## Independent unramified characters in the full bank

Prior full rank theorem gives Gal(E₀/Q)=(C₂)^{2(M+1)}. All positive primitive λ_i are global units in E₀. Their classes in \(E₀^\times/E₀^{\times r}\) are nonzero by norm descent to K_i using degree [E₀:K_i] a power of 2 coprime r. Every g∈Gal(E₀/Q) acts on class [λ_i] through the distinct nontrivial quadratic character χ_i of K_i: if g fixes K_i then identity, if not conjugation sends λ_i to τ_i/λ_i which has class [λ_i]^{-1} because ±1 rth power. These are distinct eigenspaces over F_r. For explicit independence, project onto each character by \( |G|^{-1}\sum_{g\in G}\chi_i(g)g\) in F_r[G] (|G| power of2 invertible mod odd r), obtaining exactly its eigenelement and annihilating all others by character orthogonality. Thus primitive λ classes independent in E₀ and remain so in B=E₀(ζ_r) by norm descent with [B:E₀]|r−1 coprime r. Kummer theory then gives elementary abelian extension degree r^L. Each adjoining extension unramified after base change to B (at all finite primes and no real places), and split at every prime above rational q≤n by the exact local roots of λ_i; compositum preserves these properties. The earlier primitive bank theorem guarantees L as stated. Abelian unramified extension of degree r^L exponent r is quotient of ideal class group by class field theory, hence r-rank≥L.

## Distinct twisted cyclotomic companions of smaller degree

The common split theorem also says every prime q≤n/K_C splits completely in E₀. In particular rational r does. Since every nontrivial subfield of Q(ζ_r) is totally ramified at r (cyclotomic r-adic extension total degree r−1), intersection E₀∩Q(ζ_r)=Q. Thus \(G_i=\operatorname{Gal}(B_i/\mathbf Q)=\{\pm1\}\times(\mathbf Z/r)^\times\), with first factor recording quadratic sign χ_i. The extension M_i/Q is Galois: for any automorphism of B_i sending λ_i to itself or τ_i/λ_i and ζ_r to a power, the image of an rth root lies already in M_i, since τ_i rth power ±1. Its exact group sequence has normal C_r and quotient G_i of order 2(r−1) coprime r. Schur–Zassenhaus gives a complement isomorphic to G_i, in particular abelian.

The conjugation action on C_r is through the character \(\psi_i(g)=a\chi_i(g)\in(\mathbf Z/r)^\times\) where g(ζ_r)=ζ_r^a and χ_i(g)=±1. Indeed choose α=λ_i^(1/r) and generator h(α)=ζ_r α. Any lift g sends α to a root of λ_i or τ_i/λ_i, thus ±ζ_r^b α^{χ_i(g)} for suitable b. Direct calculation gives \(g h g^{-1}=h^{a\chi_i(g)}\). The character ψ_i surjective, kernel H_i order 2. Its image \(\widetilde H_i\) in the chosen complement centralizes C_r, and also the abelian complement, so it is central normal in Gal(M_i/Q). Let \(J_i=B_i^{H_i}\) and \(L_i'=M_i^{\widetilde H_i}\). Then Gal(J_i/Q)≅(Z/r)^× cyclic degree r−1, and \(\operatorname{Gal}(L_i'/J_i)\cong C_r\), since Gal(M_i/J_i)=C_r×\widetilde H_i. Any inertia group of M_i/J_i intersects C_r trivially because M_i/B_i is unramified, so its order divides 2. Its image in C_r quotient defining L_i'/J_i must be trivial. Thus L_i'/J_i unramified at all finite primes. Same argument with decomposition groups at q≤n (M_i/B_i split) gives split primes in L_i'/J_i. Complex conjugation maps to ψ_i=−1 since K_i real and ζ_r conjugated, so J_i not real; Galois over Q gives totally imaginary, and no infinite ramification. Hence r|Cl(J_i).

For distinctness, view each J_i in B=E₀(ζ_r), whose Galois group product Gal(E₀/Q)×(Z/r)^× as above. J_i fixed by kernel of \(\Psi_i(g,a)=a\chi_i(g)\). If two kernels equal, surjective characters differ by a cyclic group automorphism u; restricting to g=1 gives a=a^u for all a, so automorphism identity, forcing χ_i=χ_j contrary distinct fields. Thus all J_i distinct. When r=3, kernel H_i diagonal in C₂×C₂, so J_i is quadratic product of real K_i and imaginary Q(ζ_3)=Q(√−3), i.e. Q(√−3Δ_i), as asserted.

This unramified bank is a precise necessary condition on an original odd multiplier defect. No class-number upper bound or known simultaneous nondivisibility theorem presently contradicts it; in particular no generic singleton closure.