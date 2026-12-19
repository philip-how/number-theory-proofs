# Factorial equations with adaptive polynomial heights and multiplicity obstructions

*AI-assisted proof note. Unconditional. The count is uniform for fixed degree and adaptive coefficients held fixed within each dyad. It does not assert finiteness for arbitrary polynomial-factorial equations.*

## A uniform dyadic count

Fix \(d\ge2\). There exists \(\delta_d>0\) such that, for each sufficiently large \(X\), the following is true. Choose any single \(P\in\mathbb Z[T]\) of degree \(d\) and naive height at most \(\exp(\delta_d X)\). Let each index \(X\le n\le2X\) have its own rational multiplier \(m_n=A_n/B_n\ne0\), with \(A_n,B_n\in\mathbb Z\), \(0<B_n\), and \(\max(|A_n|,B_n)\le\exp(\delta_d X)\). Then
\[
        \#\{z\in\mathbb Z:P(z)=m_n n!\text{ for some }n\in[X,2X]\}
                          \ll_d (\log X)^2.                    \tag{1}
\]
If the multiplier is constant within the dyad, the same bound counts the indices \(n\). If instead its numerator and denominator are at most \(X^A\) for fixed \(A>0\), the number of pairs \((n,z)\) is \(O_{d,A}((\log X)^2)\). More generally with numerator and denominator bounded by \(\exp(H_m)\), the pair count has the extra factor \(O(1+H_m/\log X)\). Distinct values and indices are not interchangeable at exponential moving height.

For fixed polynomials, the underlying local root-label argument is in the [earlier polynomial-factorial note](../source/factorial-polylog-bound.tex). The two additions here are control of exceptional local heights uniformly in \(P\) and row-dependent rational multipliers. For comparison, the earlier general power saving for \(P(z)=n!\) is due to [Bui, Pratt and Zaharescu](https://arxiv.org/abs/2204.08423).

### Local labels with a total height bound

If \(P\) has only one distinct root, it is rational, and all valuations at primes not dividing the leading coefficient are multiples of \(d\), since \(P(z)=\operatorname{lc}(P)(z-\alpha)^d\). Choose a prime in \((n/2,n]\) avoiding the leading coefficient and \(A_nB_n\): the total logarithmic mass of excluded primes is \(O(\delta_d X)\), while the prime mass in the interval is \((1/2+o(1))n\). Then \(v_p(m_n n!)=1\), impossible. Henceforth there are at least two roots.

Let \(Q\) be the primitive squarefree part of \(P\), and \(s_0=\deg Q\). Its height is polynomially bounded in the height \(H\ge2\) of \(P\) for fixed \(d\): its integer leading coefficient is at most \(H\) in absolute value and its roots have magnitude at most \(1+H\), by the ordinary polynomial root bound and Gauss's lemma. If \(b=\operatorname{lc}(Q)\), the monic polynomial \(b^{s_0-1}Q(T/b)\) has integral coefficients of size \(H^{O_d(1)}\), and nonzero integer discriminant \(\mathcal D\) of size \(H^{O_d(1)}\). Its roots are the \(b\alpha\), where \(\alpha\) runs over the distinct roots of \(P\). At each prime choose once and for all a system of roots in a fixed algebraic closure of \(\mathbb Q_p\). The valuations of the differences \(b\alpha-b\beta\) are nonnegative and their sum over distinct pairs is \(v_p(\mathcal D)/2\). In particular every positive \(v_p(\alpha-\beta)\) is at most \(v_p(\mathcal D)\).

For a solution \(z_i\) at a prime \(p\), label it by a root \(\alpha_j\) maximizing \(v_p(z_i-\alpha_j)\); let \(d_j\) be the multiplicity of that root. For every other root its distance valuation is at most \(v_p(\alpha_j-\alpha_k)\), by the ultrametric inequality and maximality. Thus
\[
 v_p(P(z_i))\le C_p+d_j v_p(z_i-\alpha_j),\qquad
             C_p=v_p(\operatorname{lc}(P))+d\,v_p(\mathcal D).
\]
The crucial aggregate loss satisfies \(\sum_p C_p\log p=O_d(1+\log H)\). This includes all bad primes, even when they or their residue multiplicities depend on \(X\).

### One-sided Gram bound

Work in a short window \([M,M+L]\subset[X,2X]\) with \(L\le\sigma_d X/\log(2X)\) and choose one representative equation per distinct \(z_i\) in the window. Let \(e_p=\max(0,v_p(M!)-C_p)\), \(W=\sum_p e_p\log p=\log(M!)-O_d(1+\log H)\), and \(w_p=e_p\log p/W\). If \(z_i,z_j\) have the same root label of multiplicity \(d_s\) at \(p\), then
\[
 v_p(z_i-z_j)\ge (e_p-\max(v_p(B_{n_i}),v_p(B_{n_j})))/d_s
\]
at primes with \(e_p>0\), with negative lower bounds vacuous. The total weighted loss in such a pair is at most \(\log(B_{n_i}B_{n_j})\) before division by \(W\). The ordinary polynomial size bound also gives
\[
 \log|z_i-z_j|
 \le \frac{\log M!}{d}
       +O_d\big(L\log(2X)+\log H+H_m+1\big),
\]
since each \(|P(z_i)|\le \exp(H_m)(M+L)!\) and outside \(|z_i|\le2dH\) the leading term dominates.

Form real vectors with coordinate at a prime \(p\) and each root label \(s\) equal to
\[
        \sqrt{w_p/d_s}\big(1_{\{\text{label }s\text{ at }p\}}-d_s/d\big).
\]
Their squared norms are \(O(1)\). For two different representatives the inner product is exactly the weighted agreement \(\sum_{p:\ \text{same label }s}w_p/d_s\) minus \(1/d\). The preceding divisibility and size bounds give a one-sided upper bound \(O_d((\sigma_d+\delta_d)/\log X)\) on these off-diagonal inner products. No lower bound for them is needed.

At \(p=2\) the weight \(w_2\gg_d1/\log X\) survives the uniform height losses if \(\delta_d\) is sufficiently small. Keep the largest group with the same label there, losing a factor at most \(d\). For \(k\) remaining representatives the norm squared of their sum is at least \(\gg_d k^2/\log X\) from a single common coordinate, as the common multiplicity is at most \(d-1\). On the other hand it is at most \(O(k)+O_d((\sigma_d+\delta_d)k^2/\log X)\). Take the two constants sufficiently small to get \(k=O_d(\log X)\). There are \(O_d(\log X)\) windows, proving (1).

For a fixed \(z\), two different indices can both realize it only if their factorial ratio equals a ratio of the two multipliers, of magnitude at most \(\exp(2H_m)\). This puts all its indices in a span \(O(1+H_m/\log X)\). For constant multiplier there is at most one index, proving the stated qualifications.

## Pointwise obstructions from repeated factors

Let now \(P\) be fixed. Factor \(P=a_0\prod_{i=1}^k Q_i^{m_i}\) into pairwise distinct primitive irreducible integer factors, write \(d_i=\deg Q_i\), \(d=\sum_i d_i m_i\), and \(L_0=\operatorname{lcm}(m_i)\). For multipliers with \(\max(|A_n|,B_n)\le n^A\) for any fixed \(A>0\), a necessary condition for arbitrarily large solutions is that **every** residue set \(J\subset\mathbb Z/L_0\mathbb Z\) satisfy
\[
          \frac{|J|}{L_0}
            \ \le\ \sum_{\{i:\,\exists j\in J,\ m_i\mid j\}}
                                      \frac{d_i m_i}{d}.        \tag{2}
\]
At primes outside the fixed leading-coefficient and pairwise resultant primes, at most one \(Q_i(z)\) is divisible by \(p\). Its factor multiplicity must divide \(v_p(n!)\) when also \(p\nmid A_n B_n\). The logarithmic mass of factorial valuations at primes dividing \(A_nB_n\) is \(O_A(n\log\log n)\): for \(p\le\log n\) sum \(n\log p/(p-1)\); above \(\log n\) use \(\sum_{p\mid A_nB_n}\log p=O_A(\log n)\). The finitely many other bad primes also cost \(O_P(n)\).

By the [pointwise factorial valuation mass law](factorial-valuation-mass-pell-primitivity.md#1-full-valuation-mass-at-every-factorial-index), the remaining prime valuations in \(J\) thus have mass \((|J|/L_0+o(1))n\log n\). They must all be carried by one of the factors on the right. But each \(Q_i(z)^{m_i}\) has logarithmic size at most \((d_i m_i/d+o(1))n\log n\), by the leading-term estimate and polynomial multiplier height. This proves (2), and any strictly violated inequality excludes *all* sufficiently large indices.

For example a factor of degree \(d_i\) and multiplicity \(m_i\) can receive at most \(1/m_i\) of the mass, so a necessary condition is \(d_i m_i^2\le d\). To deduce this directly from (2), take \(J\) to be all residues not divisible by \(m_i\), and bound its right side by \(1-d_i m_i/d\). In particular there are no large solutions for \(P=L_1 L_2^m\) with coprime distinct linear factors and \(m\ge2\). Neither (1) nor (2) excludes a generic split squarefree polynomial or an isolated prime-square divisor.


### A quadratic-factor condition

If \(Q_i\) is an irreducible quadratic over \(\mathbb Q\), the single-factor condition strengthens to
\[
                              4m_i^2\le d.                     \tag{3}
\]
At good primes only those that split in the fixed quadratic root field can divide \(Q_i(z)\). Such primes form half of the reduced residue classes modulo the field discriminant. The [pointwise refinement in fixed prime progressions](factorial-valuation-mass-pell-primitivity.md#3-fixed-prime-progressions-growing-moduli-and-several-factorial-indices) shows that the eligible primes with valuation divisible by \(m_i\) account for only \(1/(2m_i)\) of the logarithmic factorial mass, not \(1/m_i\). To use this as a capacity obstruction, note that the factor itself must carry \(2m_i/d+o(1)\) of the mass: its leading term gives \(\log |Q_i(z)^{m_i}|=(2m_i/d+o(1))n\log n\), because \(\log|z|=(1/d+o(1))n\log n\). The finitely many bad primes contribute \(O(n+\log n)\) to the total equation by the same valuation bounds and polynomial multiplier height. This gives (3).

The same argument works with any irreducible factor whose root field is an abelian extension of degree \(d_i\): at good primes a root exists only on splitting completely, which occupies fraction \(1/d_i\) of the reduced classes in a fixed cyclotomic modulus for the field. The necessary inequality is then \((d_i m_i)^2\le d\). One can combine these restrictions by asking, for each prime progression and factorial valuation residue, which factors are eligible to carry its mass. None of these tests supplies a generic criterion for squarefree values of \(n!+c\).
