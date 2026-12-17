# Support gaps for combinations of factorial cofactor signatures

*AI-assisted proof note. Unconditional. This rules out some exact square witnesses with restricted cofactors or restricted support profiles, not generic isolated square divisors.*

Fix an odd prime \(m\). Let \(\rho\) denote the Dickman function, and define \(t_m\) by \(\rho(t_m)=1/m\). Work with any finite product of integer powers of normalized values
\[
 1+n_i!/c_i,\qquad 1+\sigma_i c_i k_i!,\qquad \sigma_i\in\{-1,1\},
 \qquad 0<|c_i|\le n_i/2
\]
(the last restriction is needed only for the first form). All values used must be nonzero. Let \(N\) be the minimum index among the factors used; the number of factors, shifts and integer powers can vary. If the resulting rational number \(E\) has nonzero valuation signature modulo \(m\), write \(R=\operatorname{rad}_m(E)\) for the product of primes with \(v_q(E)\not\equiv0\bmod m\). Then for every fixed \(\epsilon>0\), uniformly as \(N\to\infty\),
\[
 R>N^{\,4t_m/(m-1)-\epsilon}. \tag{1}
\]
The same conclusion applies to any rational \(E\) satisfying the local condition below. The case of a single normalized factorial was already in the [odd-power cofactor argument](factorial-odd-power-kummer-amplification.md).

There is also a factored-conductor exclusion, not just a bound on the product \(R\). Put \(F=\mathbb Q(\zeta_m)\). For any fixed number of factors \(v\) and fixed \(\epsilon>0\), the conductor \((R)\) of the Kummer character cannot factor as pairwise coprime ideals
\[
 \mathfrak f_0\mathfrak f_1\cdots\mathfrak f_v,\qquad
 \mathrm N\mathfrak f_0\le N^{2t_m-\epsilon},\qquad
 \mathrm N\mathfrak f_i\le N^{t_m-\epsilon}\quad(i\ge1). \tag{2}
\]
Unit factors can be omitted. For example, if the nonzero cubic support has a bounded number of rational primes, all split completely in \(\mathbb Q(\zeta_3)\) and all at most \(N^{e^{2/3}-\epsilon}\), it is excluded even when its product exceeds the threshold in (1). The prime ideal factors, not the rational prime factors, are the units in (2).

## Local condition and signature transfer

Each normalized value is an \(m\)-th power in \(\mathbb Q_q\) for every rational prime \(q\le N\). Indeed it is a unit \(1\bmod q\), and the valuation of its difference from 1 is uniformly large at the fixed prime \(m\). For the first form, if \(q^a\mid c_i\) with \(q^a\Vert c_i\), the factors \(q^a\) and \(2q^a\) in the factorial give \(v_q(n_i!)\ge2a\). Hensel's lemma now gives the local power, including at \(m\). The local condition is preserved under multiplying or dividing such values. No bound on the height of the product or its exponent vector is needed.

The valuation signature is nonzero, so adjoining an \(m\)-th root to \(F\) gives degree \(m\): a prime with valuation nonzero modulo \(m\) exceeds \(N\), is unramified in \(F\), and has the same valuation at every place above it. Such a place is totally tamely ramified in the extension. Elsewhere, away from \(m\), a valuation divisible by \(m\) gives an unramified local radical extension, and all small places split by the local condition. Thus every nonprincipal power of the ideal Artin character has exact conductor \((R)\), and its restriction to principal ideals is a primitive multiplicative character on \(\mathcal O_F/(R)\), nontrivial on each CRT component. No real infinite places have to be included.

For completeness, let \(H=N^{t/(m-1)}\) with \(1<t<t_m\). A coefficient box of side \(H\) in a fixed integral basis, or a fixed nonnegative smooth weight supported in its positive interior, has relative mass \(\rho(t)+o(1)\) on elements whose principal ideals have no prime ideal factor of norm above \(N\). The [single-value proof](factorial-odd-power-kummer-amplification.md#smooth-elements-in-a-coefficient-box) counts multiples of each rough product ideal with a lattice error and uses prime-ideal Mertens and finite inclusion–exclusion to give this limit. The weighted version follows by integrating the rectangular box counts against the derivatives of the fixed smooth weight. Every such element has character value 1. Averaging the nonprincipal powers, every remaining element contributes at least \(-1/(m-1)\) (a ramified element contributes zero for all these powers). The resulting average sum is at least a positive constant times \(H^{m-1}\).

The [coefficient-box amplification bound](factorial-odd-power-kummer-amplification.md#cancellation-by-amplification) depends only on the rational conductor, on all its primes exceeding \(N\), and on primitivity on every residue component. It therefore applies unchanged, contradicting that average when \(R\le N^{4t/(m-1)-\eta}\). Taking \(t<t_m\) sufficiently close to \(t_m\) proves (1).

## Differencing by ideals

Here is a separate cancellation proof for the profile (2). It uses the same differencing principle as the [quadratic factored-conductor argument](factorial-rough-quadratic-kernels.md), now with prime ideals and weighted completion in a fixed number field. Write \(d=[F:\mathbb Q]=m-1\); take \(t<t_m\) close enough that the inequalities in (2) have a fixed positive power margin at \(H=N^{t/d}\). Fix a smooth weight on the coefficient box, of size at most one. If necessary move one prime ideal to \(\mathfrak f_0\) to ensure it is nonunit, omitting any emptied factor. All prime ideal norms in the conductor exceed \(N\); (2) and fixed \(v\) bound their total number.

The coefficient lattice for any integral ideal \(\mathfrak a\) has a basis of lengths \(O_F((\mathrm N\mathfrak a)^{1/d})\): the nonzero elements have field norm at least \(\mathrm N\mathfrak a\), giving the matching shortest-vector lower bound, and Minkowski's successive minima theorem bounds the other minima. Hence for each \(i>0\) we can choose \(b_i\in\mathfrak f_i\) of this size, up to a bounded factor, which avoids every prime ideal in the other factors. For each forbidden ideal at least one basis vector has nonzero image. Among coefficient combinations in \(\{0,\ldots,B\}^d\), at most \((B+1)^{d-1}\) combinations lie in each forbidden ideal when \(B\) is below its rational residue characteristic. A sufficiently large fixed \(B\) works by a union bound.

Average shifts \(b_i h_i\), \(1\le h_i\le L=\lfloor N^\eta\rfloor\), with \(\eta>0\) small enough that all shifts are shorter than \(H\) by a fixed power margin. Cauchy–Schwarz at stage \(i\) squares the sum and bounds it by an average of correlations at these shifts, together with a normalized diagonal error \(O(L^{-1})\). Explicitly, translate the weighted sum by each \(b_i h_i\), sum over a common box of \(O(H^d)\) points, and expand the square of the average inside that box; the pairs with equal \(h_i\) cost \(O(1/L)\) after normalization. Each off-diagonal difference has \(1\le |h_i-h_i'|<L\) and weight at most \(2/L\). After an earlier stage, make the same estimate on each remaining correlation and apply Cauchy–Schwarz to its average.

In the new correlation the character at \(\mathfrak f_i\) cancels with its conjugate, since the shift is zero at all its prime factors. Omit the residue-zero masks at a power-saving cost. In fact a translated ideal of norm \(P>N\) has \(O_F(H^d/P+(1+H/P^{1/d})^{d-1})\) points in the box, including an additional \(O_F(1)\) when needed. There are only a bounded number of masks. At the end the remaining character is a product of conjugated or unconjugated factors at \(\mathfrak f_0\), with roots the signed or unsigned subset shifts from the differencing. Its weight is a product of a bounded number of translated smooth weights and has bounded derivatives at scale \(H\).

For any prime ideal of \(\mathfrak f_0\), two distinct subset shifts collide only on \(O_v(1/L)\) of the shift tuples: fix the other shift variables and use one nonzero coefficient \(b_i\), with the variable range smaller than the rational residue characteristic. Outside the union of these exceptional tuples, all roots are distinct in each residue field and have multiplicity exponent \(1\) or \(-1\). The mixed Weil bound for multiplicative characters with additive twists, and CRT, give a complete sum bound \(O_{F,v}((\mathrm N\mathfrak f_0)^{1/2})\) for every additive twist.

Put \(P=\mathrm N\mathfrak f_0\). Poisson summation on its coefficient lattice with the smooth weight bounds the incomplete sum by
\[
 O_{F,v}\!\left(\frac{H^d}{\sqrt P}(1+P/H^d)\right).
\]
Indeed the dual lattice has shortest vector \(\gg_F P^{-1/d}\) (pair with the short primal basis), so the sum of the rapidly decreasing Fourier weight at points \(H\xi\) is \(O(1+P/H^d)\). After normalization by \(H^d\) this saves a power of \(N\) because \(P>N\) and \(P\le N^{2t-\eta'}\) for some \(\eta'>0\). The exceptional tuples and zero masks also save a power. Taking the fixed number of square roots back through Cauchy–Schwarz gives \(o(H^d)\) for every nonprincipal character power. This contradicts the weighted smooth-element lower bound and proves (2).

## Consequences for actual square and reflected cofactors

Let \(p>n\), \(k=p-1-n>0\), \(\sigma=(-1)^{k+1}\) and suppose the literal equalities
\[
 n!+c=p^2 A_0,\qquad c k!+\sigma=p B_0,\qquad p\nmid A_0B_0
\]
hold, with \(0<|c|\le n/2\). The second equality is a requirement of exact depth one, not a claim about all reflected markers. Put
\[
 U=1+n!/c,\qquad V=1+\sigma c k!,\qquad
 T=p c^{m-1}\sigma A_0 B_0^{m-1}.
\]
Then \(UV^{m-1}/T=(p\sigma/c)^m\) and \(v_p(T)=1\). Applying (1) at \(N=\min(n,k)\) excludes
\[
 p\,\operatorname{rad}_m(c^{m-1}A_0B_0^{m-1})
 \le N^{\,4t_m/(m-1)-\epsilon}.
\]
In particular the cubic exponent is \(2e^{2/3}=3.89546\ldots\). Independently, for an exact reflected marker \(c k!+\sigma=p b y^m\) with \(p>k\) and \(p\nmid by\), apply (1) directly to \(V\) at \(N=k\); its support is \(p\operatorname{rad}_m(b)\). The profile criterion (2) also applies to both signatures. These improve the earlier [reflected and cross-cofactor thresholds](factorial-odd-cofactor-prime-square-gates.md) without assuming small support on either cofactor separately in the cross case. They still give no cutoff for unrestricted signatures.
