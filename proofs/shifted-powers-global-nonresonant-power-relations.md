# Global power-relation bounds for nonresonant shifted dyadic rows

*AI-assisted proof note. The primary quantitative mass bound uses the independently checked abc theorem. This controls relations among actual rows at arbitrary lags, not squarefreeness of any single row.*

Fix a finite list of nonzero odd shifts, \(d\ge2\), and a fixed number \(k\). Take positive rows \(M_i=2^{n_i}+s_i\) from the list, with \(1\le u_i<d\). A pair of labels \((n,s),(m,t)\) is called resonant if, after putting \(g=\gcd(n,m), q=n/g,r=m/g\), one has \((-s)^r=(-t)^q\). Identical labels are included as resonant. When the labels are pairwise nonresonant and \(\max_i n_i\to\infty\), the \(d\)-free part of the product satisfies
\[
 \log_2\operatorname{core}_d\!\left(\prod_i M_i^{u_i}\right)
                     \ge \sum_i u_i n_i-o\!\left(\sum_i n_i\right).
\]
Here \(\operatorname{core}_d(M)=\prod_p p^{v_p(M)\bmod d}\). Likewise, if an integer \(C>0\) makes \(C\prod_i M_i^{u_i}\) a \(d\)-th power, then
\[
                   \log_2 C\ge \sum_i(d-u_i)n_i-o\!\left(\sum_i n_i\right).
\]
There is **no bound on the ratio of the exponents**. In particular any distinct labeled rows of \(2^n+3\) and \(2^n-3\) are pairwise nonresonant. This extends the [fixed-comparable-block power-relation result](plus-three-bounded-square-relations.md) in this fixed-menu setting, using different inputs.

## Exact shared-divisor resonances

Put \(u=-2^n/s\), \(v=-2^m/t\), viewed as \(S\)-units for a fixed set of places containing the primes of 2 and the shifts. If \(u,v\) are multiplicatively independent, [Corvaja–Zannier, Corollary 1](https://arxiv.org/pdf/math/0311030) gives
\[
                 \log\gcd(2^n+s,2^m+t)=o(\max(n,m))
\]
uniformly over the fixed menu. Indeed the outside-\(S\) logarithmic gcd of \(u-1,v-1\) is bounded by the gcd estimate for \(S\)-units, and a prime dividing one of \(2,s,t\) cannot contribute to the original common divisor.

Otherwise the 2-adic valuations of any dependence relation force the exponent vector to be a multiple of \((r,-q)\). It follows that \(|s|^r=|t|^q\). If the signs fail the resonance equality, then every common divisor divides \((-s)^r-(-t)^q=\pm 2|s|^r\), by comparing the powers \(2^{nr}=2^{mq}\). Coprimality with \(2s\) makes the gcd 1. In the resonant case there is an odd integer \(\eta\) with \(-s=\eta^q\), \(-t=\eta^r\): take a Bézout combination of \(-s,-t\) using \(q,r\), and note that a rational number whose positive integral power is integral must itself be integral. Then
\[
                    \gcd(2^n+s,2^m+t)=|2^g-\eta|.
\]
For any common divisor the unit \(2^g/\eta\) has both its \(q\)-th and \(r\)-th powers equal to 1, so it equals 1; the converse is ordinary factorization. As usual, disregard zero rows, which are not in the statement. This proves the small-gcd assertion outside the listed exact resonances, even at unbounded exponent ratios. For shifts of magnitude 3, resonance requires \(q=r\), hence \(n=m\), and matching signs.

## Extracting the power-free mass

The [independently checked rational abc theorem](https://math.mit.edu/~drew/abc/) applied to this fixed menu gives
\(\log\operatorname{rad}(M_i)=n_i\log2-o(n_i)\); only a fixed common divisor and fixed primes from the shift enter the triple. The primes appearing more than once carry \(o(n_i)\) total logarithmic mass even with multiplicity, as \(v\le2(v-1)\) for \(v\ge2\). Discard also the primes shared with any other labeled row, which costs \(o(\max n_i)\) by the bounded number of pair comparisons. Each remaining prime appears exactly once in one \(M_i\); it contributes \(u_i\) times its log to the \(d\)-free part, and any twisting integer must supply at least \(d-u_i\) copies if the result is a \(d\)-th power. Summing proves both claims. Bounded small \(n_i\) only cost \(O(1)\), so no assumption that every \(n_i\) tends to infinity is needed.

### A lower, effective mass bound without using abc

One can instead deduce a weaker exponential conclusion using the [independently kernel-checked EffectiveRidout statement, row 15](https://math.mit.edu/~drew/alpoge-anon-claude/) and [its precise threshold](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/EffectiveRidout.lean). For fixed \(e\ge2\) write \(2^n+s=A y^e\) with \(A\) \(e\)-free and odd. Write \(n=ek+r\), \(0\le r<e\), and compare the reduced fraction \(y/2^k\) with \(\alpha=(2^r/A)^{1/e}\). Its archimedean error is \(O_s(2^{-ek})\) and the extra \(2\)-adic multiplier is \(2^{-k}\), since \(y\) is odd. For irrational \(\alpha\) the primitive minimal polynomial divides \(A T^e-2^r\), and its coefficient norm is \(O_e(A)\) by the leading coefficient and bounded root moduli. The checked Ridout threshold therefore gives \(k\ll_{s,e}1+\log A\). If \(\alpha\) is rational, coprimality and \(e\)-freeness force \(A=1,r=0,\alpha=1\), and rational spacing already rules out the approximation for large \(k\). This proves an effective \(\log_2 A\gg_{s,e}n\) for a single row, weaker than the abc conclusion but independent of it.

For the product use this bound with \(e_i=d/\gcd(d,u_i)\) separately on \(M_i\). Remove shared primes as above; the lost log weight in each \(e_i\)-free part is at most \((e_i-1)\) times the shared-prime log weight. On the remaining primes each nonzero exponent modulo \(e_i\) contributes a nonzero exponent modulo \(d\) in \(M_i^{u_i}\). Since \(e_i\) is fixed, this still gives \(\log_2\operatorname{core}_d(\prod M_i^{u_i})\gg\sum n_i\) once the exponents are large, with no comparability requirement. The individual mass bound here is effective; the shared-prime removal still uses the qualitative \(S\)-unit gcd theorem.
