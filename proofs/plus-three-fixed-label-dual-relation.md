# A fixed-base sieve for short dual relations at square hits of \(2^r+3\)

*AI-assisted proof note, December 2026. The base and shift are fixed here. The argument excludes a restricted dual relation, not arbitrary square divisors.*

Fix positive constants \(c<C\), \(I_0,S\), and a nonzero integer \(h\). Consider prime pairs \(r,p\in[cX,CX]\), \(p\nmid6\), such that \(p\) is ordinary to base 2, \(p^2\mid2^r+3\), and
\[
 d=\operatorname{ord}_p(2),\qquad I=(p-1)/d\le I_0 .
\]
There are \(O(X/\log^2 X)\) such pairs admitting a signed integer \(s\), \(|s|\le SX\), with \((-3)^s\equiv2^h\bmod p^2\). In particular these pairs occupy a zero proportion of the prime exponent rows. The implicit constant depends on the fixed parameters.

## Reduction to a bounded menu of forms

The exact order modulo \(p^2\) is \(pd\), so \(rs\equiv h\bmod pd\). Thus \(Irs=Ih+k p(p-1)\) for a bounded signed integer \(k\); \(k=0\) is impossible for large \(X\) because it would require \(r\mid h\). Put
\[
 U=4kI r,\qquad V=s,\qquad W=k(2p-1),\qquad c_0=k(4Ih-k).
\]
The variables have size \(O(X)\) and \(UV-W^2=c_0\). In fact the argument below applies whenever \((rs-h)/(p(p-1))\) has bounded reduced denominator: its numerator is then bounded too, and its numerator and denominator can replace \(k,I\) in the algebraic count.

If \(\Delta=-4c_0\) is a square, including zero, write \(w^2=k(k-4Ih)\). The fact that \(r\mid kp(p-1)+Ih\) gives \(r\mid 2kp-k\pm w\) for some sign. Hence \(2kp=\ell r+k\mp w\) for a bounded integer \(\ell\). The constant term is nonzero since \(kIh\ne0\), and \(\ell=0\) would bound \(p\). For nonzero \(\ell\), the two nonproportional linear forms for \(r,p\) on any eligible residue class have \(O(X/\log^2 X)\) simultaneous prime values by the elementary upper-bound sieve.

For nonsquare \(\Delta\), the integral binary forms \(Uu^2+2Wuv+Vv^2\) lie in finitely many proper classes of fixed discriminant; the possible contents divide a fixed integer. Thus each matrix of the form is \(g^\mathsf{T} S_0g\) with \(g\in\mathrm{SL}_2(\mathbb Z)\) and \(S_0\) from a fixed finite menu. One may take \(\|g\|\ll\sqrt X\). For a definite representative this follows from its values on the two columns. For an indefinite nonsplit representative, put the real form in coordinates proportional to \(xy\). If the coordinates of the two columns are \((a_i,b_i)\), their two diagonal products are \(O(X)\); the sum of the cross products is \(O(X)\) and their difference is a fixed determinant. Therefore \(\max_i|a_i|\max_j|b_j|\ll X\). A power of the fixed real quadratic unit in the integral stabilizer rescales these two maxima by reciprocal factors, making both \(O(\sqrt X)\) without changing the represented matrix.

## Counting the two prime entries

Write \(U(g)=F_0(v)\) for the value of the representative form on the first column \(v\), and \(W(g)\) for the pairing of the columns. At relevant \(g\), these satisfy \(U(g)=4kI r,\ W(g)+k=2kp\). We sieve their product for small prime factors, disregarding the finitely many exceptional primes dividing fixed coefficients or discriminants.

For a good sieve prime \(\ell\), there are \(\ell\) determinant-one completions of each nonzero first column \(v\). If \(U(v)\ne0\), exactly one such completion has \(W=-k\), since adding \(t v\) to the second column changes \(W\) by \(t U(v)\). If \(U(v)=0\), no completion has \(W=-k\): on that slice \(UV=k^2+c_0=4kIh\ne0\bmod\ell\). The number of nonzero isotropic \(v\)'s is \(2(\ell-1)\) if the discriminant is a square modulo \(\ell\) and zero otherwise. Consequently the local density of \(U(W+k)=0\) is
\[
 \nu_\ell=\frac{2+(\Delta/\ell)}{\ell}+O(\ell^{-2}).
\]
The nonprincipal quadratic character has bounded prime reciprocal sum, so the sieve dimension is 2. This explicit count is needed: the components of \(U=0\) are conjugate over a quadratic field, not individually rational.

For clarity, [Nevo–Sarnak, Theorem 3.2](https://web.math.princeton.edu/sarnak/NS-final-Oct-08.pdf) gives uniform congruence-class lattice counts in the norm ball of radius \(T\) in \(\mathrm{SL}_2(\mathbb Z)\), with error \(O(T^{2-\delta})\) per class for some \(\delta>0\). Reduction is surjective for squarefree moduli, and the Chinese remainder theorem gives product densities \(\nu_d\). Summing the lattice error over at most \(d^3\) classes gives \(O(d^3T^{2-\delta})\) for the sieve remainder at modulus \(d\). Applying the Selberg upper-bound sieve through \(z=T^\eta\) with fixed sufficiently small \(\eta>0\) yields \(O(T^2/\log^2 T)\) sifted points: the main denominator has size \(\gg(\log z)^2\), by the displayed local densities, and the weighted remainder for \(d\le z^2\) is \(O(T^{2-\delta}z^{8+\varepsilon})\). All eligible \(r,p\asymp X\) avoid the sieved primes, since the only fixed factors in the two entries have been removed from the sieve. Take \(T\asymp\sqrt X\). Different prime pairs give distinct represented matrices since \(U,W\) recover \(r,p\).

If \(\gcd(r,pd)=1\), the normalized inverse \(s_0/(pd)\), with \(s_0=r^{-1}\bmod pd\), cannot fall in any fixed menu of \(O(1/X)\)-width rational windows for more than the above number of pairs. Indeed for a fixed center \(a/q\), the integer \(s=q s_0-a pd\) has size \(O(X)\) and satisfies the dual relation with \(h=q\). No claim is made about the generic dual inverse of size comparable to \(pd\), or common Wieferich primes.

## Uniformity for polylogarithmic indices and dual windows

Let \(J,L,S\ge1\) be bounded by a fixed power of \(\log X\). With the same comparable prime ranges, the number of pairs satisfying the hypotheses for some \(I\le J,\ 1\le |h|\le L,\ |s|\le SX\) is
\[
 O_{\varepsilon}\!\left(
 \frac{X J^4 S^{5/2} L\sqrt{S+L}}{(\log X)^{2-\varepsilon}}
 \right).
\]
Constants may depend on the chosen fixed power and the comparability constants. Thus \(I\) may grow through \((\log X)^{1/4-\eta}\) at fixed \(h\) and \(S\), still affecting only a zero proportion of prime rows. At fixed \(I,h\), the same holds for \(S\le(\log X)^{1/3-\eta}\). In these statements \(\eta>0\) is fixed and \(\varepsilon\) is taken sufficiently small.

The algebraic reduction now allows \(O(JS)\) nonzero \(k\)'s for each \(I,h\). Use \(U=4kr,\ V=Is,\ W=k(2p-1)\), which gives the same determinant \(c_0\) but improves the coefficient size to \(H_0\ll XJS\), with \(|c_0|\ll J^2S(S+L)\).

In the nonsplit case a uniform form reduction avoids any regulator-dependent cost. Choose a real coordinate map \(B_0\) taking the form to the model \(xy\) or \(\pm(x^2+y^2)\). In the split real coordinates of an indefinite form, rescale the two rows reciprocally to balance their maximum sizes; their cross products are controlled by its coefficients and by \(\sqrt{|c_0|}\). Thus in both cases \(\|B_0\|\ll\sqrt{H_0}\) and \(|\det B_0|\asymp\sqrt{|c_0|}\). The shortest nonzero vector of \(B_0\mathbb Z^2\) has length bounded below by an absolute constant, because its nonzero model-form value is an integer. For a Gauss-reduced basis matrix \(M_0\) with successive lengths \(\lambda_1,\lambda_2\) the covolume is comparable to \(\lambda_1\lambda_2\); hence \(\|M_0^{-1}\|\ll1/\lambda_1\ll1\). Orient the basis consistently. Then \(M_0^{-1}B_0\in\mathrm{SL}_2(\mathbb Z)\) has size \(O(\sqrt{H_0})\), and expresses the original form in a representative with \(|U_0|,|W_0|\ll\sqrt{|c_0|}\), \(U_0\ne0\). Because \(U_0\mid W_0^2+c_0\ne0\), there are at most \(O_\varepsilon(|c_0|^{1/2+\varepsilon})\) representatives, including nonprimitive ones, by the divisor bound and the determinant relation fixing \(V_0\).

The same congruence counts on \(\mathrm{SL}_2\) are uniform in the representative. The bad primes all divide quantities polynomially bounded in \(J,L,S\) (in the local calculation one can omit primes dividing \(2k c_0(4kIh)\)). The reciprocal sum of these excluded primes is \(o(\log\log X)\). For the nonprincipal quadratic character of \(\Delta\) with polylogarithmic conductor, the prime reciprocal sum above \(\exp((\log X)^\xi)\) is bounded uniformly by Siegel–Walfisz, for every fixed \(\xi>0\). The possible negative contribution below that point is at most \(\xi\log\log X+O(1)\). Thus the uniform Selberg denominator is \(\gg_\varepsilon(\log X)^{2-\varepsilon}\) after choosing \(\xi\) sufficiently small. This bound uses the explicit local densities, not a uniform Chebotarev assertion. The norm ball has \(T^2\ll XJS\), so multiplying this sieve bound by the number of representatives and the \(O(J^2SL)\) parameter choices gives the stated exponent.

For square or zero discriminant the earlier factorization yields \(O(JS)\) possible linear relations per \(I,h,k\): the quotient of \(2kp-k\pm w\) by \(r\) is \(O(1+|k|)\) since \(p,r\asymp X\) and all other terms are polylogarithmic. Sieve \(r\) and the other linear numerator, fixing the finitely many exceptional prime factors of its coefficients and ignoring the integrality condition for \(p\) in an upper bound. The nonproportionality is guaranteed by \(k\mp w\ne0\); omitted primes have only a \((\log X)^{o(1)}\) effect, as above. This gives \(O_\varepsilon(X J^3 S^2 L/(\log X)^{2-\varepsilon})\), absorbed by the displayed estimate.

## A pointwise positive-dual exclusion on selected prime rows

There is also a one-sided restriction that does not require \(p\asymp r\). For an integer \(R\ge1\), take a sufficiently large prime
\[
 r\equiv -1\pmod {8\prod_{3\le q\le4R,\ q\ {\rm prime}}q}.
\]
For any ordinary square hit \(p^2\mid2^r+3\), \(p\nmid6\), and any positive dual relation \((-3)^s\equiv2^h\bmod p^2\) with \(s,h>0,\ Ih\le R\), one has
\[
 rs\ \ge\ h+4h\,p(p-1).
\]
Indeed \(rs=h+kpd\) with \(k>0\) since \(r>h\). If \(0<k<4Ih\), reduction of the exact form equation gives
\[
 (2kp-k)^2\equiv k(k-4Ih)\pmod r .
\]
The right side is negative and its absolute value is a product of primes at most \(4R\). Every such prime is a quadratic residue modulo \(r\): this follows for 2 from \(r\equiv-1\bmod8\), and for an odd \(q\) by quadratic reciprocity since \(r\equiv-1\bmod q\) and \(r\equiv3\bmod4\). But \(-1\) is a nonresidue, which is a contradiction. Hence \(k\ge4Ih\), as required. In particular \(p>r\) implies \(s>4hp\).

By Linnik's theorem the least prime in the displayed progression is at most a fixed power of its modulus, while the modulus has logarithm \(O(R)\). Letting \(R\) increase gives infinitely many prime rows for which the conclusion holds simultaneously over \(Ih\le c_1\log r\), with some absolute \(c_1>0\), independently of the size of \(p\). The restriction concerns positive dual displacements only and does not imply that such rows are squarefree.
