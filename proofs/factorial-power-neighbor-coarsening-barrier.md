# A deterministic barrier to coarsening many power-neighbor moduli

*AI-assisted proof note. This limits a method for detecting isolated factorial square witnesses; it does not exclude those witnesses.*

Let \(p\ge2\) be an integer, let \(j_1,\ldots,j_R\ge1\) be integers and \(\sigma_i=\pm1\). Put
\[
D=\gcd\!\left(n!,\operatorname{lcm}_{i\le R}(p^{j_i}-\sigma_i)\right),
\qquad
\mathcal C=\bigcup_{i\le R}\{d:d\mid 2j_i\},\quad J=\operatorname{lcm}_{i\le R}(2j_i).
\]
Uniformly in these parameters,
\[
\log D\le n\log\!\bigl(|\mathcal C|\log(p+1)\bigr)+O(n+\log J).
\tag{1}
\]
The bound can always be capped by \(\log n!\). It uses the actual integer factorization into cyclotomic factors, not a model for factorial digits.

## Proof

Each \(p^{j_i}-\sigma_i\) divides \(\prod_{d\in\mathcal C}\Phi_d(p)\), so their lcm also divides that product. Write \(W=|\mathcal C|\log(p+1)\). If \(W\ge n/2\), (1) follows from the trivial \(D\mid n!\). Otherwise take \(T=\lfloor n/W\rfloor\ge2\). Small levels \(d\le T\) contribute logarithmic height at most
\[
\sum_{\substack{d\in\mathcal C\\d\le T}}\varphi(d)\log(p+1)\le TW\le n,
\]
using the unit-circle roots of \(\Phi_d\).

For each prime \(q\) dividing a large level \(\Phi_d(p)\), \(d>T\), either \(q\nmid d\) and \(\operatorname{ord}_q(p)=d\), so \(q>T\), or it is an exceptional divisor of the level \(q\mid d\). The second kind costs at most \(\log J\) over all large levels. For odd \(q\nmid p\), write \(r=\operatorname{ord}_q(p)\). The identity \(v_q(p^m-1)=0\) unless \(r\mid m\), followed by lifting the exponent when \(r\mid m\), shows \(q\) occurs at cyclotomic level \(r\) with its initial valuation and at precisely levels \(rq^a\), \(a\ge1\), with valuation one. (These proposed valuations sum over divisors to \(v_q(p^m-1)\), so the factorization determines them.) Thus the exceptional levels have total valuation at most \(\max_i v_q(2j_i)=v_q(J)\). For \(q=2\), odd \(p\) gives the two initial levels 1 and 2 and then levels \(2^a\), \(a\ge2\), each valuation one by the same lifting formula; \(T\ge2\) excludes both initial levels. If \(q\mid p\), it divides no cyclotomic factor. Summing the exceptional contributions gives the asserted cost.

For all remaining primes \(q>T\) we may charge their entire amount in \(n!\), at most
\[
n\sum_{T<q\le n}\frac{\log q}{q-1}=n\log(n/T)+O(n)=n\log W+O(n).
\]
The elementary estimate \(\sum_{q\le x}\log q/(q-1)=\log x+O(1)\) follows from \(\log(\lfloor x\rfloor!)=\sum_{d\le x}\Lambda(d)\lfloor x/d\rfloor\) and Chebyshev's bound, with higher powers adding \(O(1)\). Combining the three charges proves (1).

## Consequences for the isolated cofactor method

If \(p\le n^A\) and \(j\le n^B\) for fixed \(A,B\), (1) with one exponent and the standard maximal divisor bound gives
\[
\log\gcd(n!,p^j\pm1)=O_{A,B}\!\left(\frac{n\log n}{\log\log n}\right).
\]
The same holds for boundedly many such exponents. More generally if \(R\le n^{\rho+o(1)}\), \(j_i\le n^B\), \(\log(p+1)\le n^{\lambda+o(1)}\), and \(\rho<1\), then
\[
\log D\le(\lambda+\rho+o(1))n\log n.
\]
Indeed \(|\mathcal C|\le R\max_i\tau(2j_i)=n^{\rho+o(1)}\), and \(\log J\le\sum_i\log(2j_i)=o(n\log n)\). The bound is stronger when many exponents share their cyclotomic levels, since (1) uses the distinct levels rather than \(\sum\tau(2j_i)\).

For an actual isolated prime square \(p^2\mid n!+c\) with fixed \(c\) and \(\lambda<1\), the cofactor \((n!+c)/p^2\) has log \((1+o(1))n\log n\). Thus whenever \(\lambda+\rho<1\), such a combined power-neighbor factorial modulus is exponentially smaller than the cofactor. A cofactor lower bound using only its least admissible residue modulo this \(D\) cannot rule out the actual intermediate square; choosing more polynomial exponents only helps once their distinct-level complexity is sufficiently high. This does not exclude intermediate square witnesses by some other mechanism.