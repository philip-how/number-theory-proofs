# Many simultaneous exact prime powers in every fixed dyadic translate

*AI-assisted proof note. Uses the [independently checked Dedekind ERH theorem](https://math.mit.edu/~drew/erh/) through the ordinary-prime support theorem below. This strengthens recurrent nonsquarefreeness; it does not decide whether infinitely many terms of a fixed translate are squarefree.*

**Theorem.** Fix relatively prime integers \(A>0\) and \(B\ne0\), and real numbers \(0<a<b<1\) and \(0\le\gamma<1-b\). For all sufficiently large \(X\), there are
\[
k\gg (b-a)\log\log X
\]
distinct odd primes \(p_1,\dots,p_k\), all non-Wieferich to base 2, with
\[
   \exp((\log X)^a)<p_i\le \exp((\log X)^b),
\]
having the following property. For **every** assignment of integers \(1\le h_i\le(\log X)^\gamma\) (or any fixed finite upper bound when \(\gamma=0\)), there is one arithmetic progression of exponents on which
\[
                       v_{p_i}(A2^n+B)=h_i\qquad (1\le i\le k).
\]
Its period is \(\exp(O(k(\log X)^{b+\gamma}))=X^{o(1)}\); thus it contains \(X^{1-o(1)}\) exponents in \([X,2X)\). For variable square and higher powers one may take \(\gamma>0\); in particular this gives \(\gg\log\log X\) distinct prime squares on \(X^{1-o(1)}\) actual rows in every sufficiently large dyadic interval. The claims concern only the listed primes, not the other prime factors of the terms.

## Compatible tame progressions

Use the rational-target and bounded-residual-index part of [the ordinary support theorem](dyadic-every-fixed-shift-recurring-squares.md). It gives a set \(\mathcal D\) of primes \(p\nmid 2AB\) of positive lower relative natural density, with
\[
  -B/A\in\langle2\bmod p\rangle,\qquad
  d_p:=\operatorname{ord}_p(2)\ge p/K,\qquad
  v_p(2^{d_p}-1)=1
\]
for a fixed \(K\). For each \(p\in\mathcal D\) let \(u_p\bmod d_p\) be its unique tame hitting class. In what follows restrict \(p\) to \(Z<p\le T\), with \(Z=\exp((\log X)^a)\) and \(T=\exp((\log X)^b)\).

Sample an exponent uniformly modulo the lcm of these finitely many tame periods. Write \(V\) for the number of hitting primes. For some fixed \(\rho>0\) we have
\[
  \mathbf E V=\sum_{p\in\mathcal D,\,Z<p\le T}\frac1{d_p}
    \ \ge\ \rho(\log\log T-\log\log Z)-O(1/\log Z).
\]
Indeed \(d_p<p\), and partial summation uses \(\pi_{\mathcal D}(u)\ge\rho u/\log u\) for all sufficiently large \(u\); the lower-end boundary term is \(O(1/\log Z)\).

Make a graph on the hitting primes, joining distinct \(p<q\) when \(p\mid d_q\). The opposite divisibility \(q\mid d_p\) is impossible. Let \(E_{\rm bad}\) be the number of edges. Two tame classes hit simultaneously either with probability zero or with probability \(\gcd(d_p,d_q)/(d_pd_q)\), by the Chinese remainder theorem. Expand the gcd as \(\sum_{g\mid \gcd(d_p,d_q)}\varphi(g)\). Since \(g\mid d_p\mid p-1\), the simultaneous divisibilities \(p\mid d_q\) and \(g\mid d_q\) imply \(q\equiv1\bmod pg\). Dropping the other constraints on \(q\) and using \(1/d_q\le K/q\) on the original set yields
\[
 \mathbf E E_{\rm bad}
 \le K\sum_{p\in\mathcal D,\,p>Z}\frac1{d_p}
       \sum_{g\mid d_p}\varphi(g)
       \sum_{\substack{q\le T\ {\rm prime}\\ q\equiv1\ (pg)}}\frac1q.
\]
For every \(m\ge2\), partial summation of [Montgomery–Vaughan's Brun–Titchmarsh bound](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) gives
\[
 \sum_{\substack{q\le T\ {\rm prime}\\ q\equiv1\ (m)}}\frac1q
       \ll \frac{1+\log\log(3T)}{\varphi(m)}
\]
uniformly in \(m,T\). There is at most one candidate below \(2m\); above \(2m\) the integral is bounded by a constant times \(\varphi(m)^{-1}\int_{2m}^T du/(u\log(u/m))\). Since \(\varphi(pg)=(p-1)\varphi(g)\),
\[
 \mathbf E E_{\rm bad}
 \ll K(1+\log\log(3T))\sum_{p\in\mathcal D,\,p>Z}\frac{\tau(d_p)}{d_p(p-1)}
 \ll_K (1+\log\log(3T))Z^{-1/2}.
\]
The last bound uses \(\tau(d)\le 2\sqrt d\) and sums \(O_K(p^{-3/2})\) over integers. In particular the edge mean is negligible against the vertex mean. There exists an outcome for which \(V-E_{\rm bad}\ge\mathbf E(V-E_{\rm bad})\). Delete at most one endpoint per edge and retain any \(k=\lfloor \rho(b-a)\log\log X/2\rfloor\) of the remaining primes. Their tame classes have a common exponent and no selected prime divides any selected tame period.

## Independent lifts and counting

For a selected \(p\), the order of 2 modulo \(p^j\) is \(d_p p^{j-1}\) for \(j\ge1\), by the lifting-the-exponent formula and \(v_p(2^{d_p}-1)=1\). On the tame class \(u_p\bmod d_p\) this gives all lifts of the target, exactly once modulo the extra factor \(p^{j-1}\). In particular, exact valuation \(h_p\) is prescribed by one of \(p-1\) residues modulo \(p^{h_p}\), alongside the tame residue modulo \(d_p\). Fix one such residue at each selected prime. These wild moduli are powers of distinct primes and coprime to the lcm of all the tame moduli, so the choices are simultaneous by CRT. The resulting period is
\[
       M=\operatorname{lcm}_{i}(d_{p_i})\prod_i p_i^{h_i}
         \le T^{\sum_i(1+h_i)}.
\]
Here \(\log M=O(k(\log X)^{b+\gamma})=o(\log X)\), with the same conclusion for a fixed upper bound on the \(h_i\). Counting this progression in \([X,2X)\) proves the theorem.

As a reproducible small-scale check of the wild CRT, for the fixed shift \(+3\) the exponent
\[
  699427590062843037811340596118458024720225681202536002025440470924186
\]
has exact valuations \(2,3,4,2,3,4\) at the primes \(25771,20071,919,751,643,181\), respectively. These were verified by modular exponentiation modulo each \(p^{h_p+1}\), without computing the power of 2 itself. This example is only a check of the congruence mechanism.

The averaging argument does not assume that different tame hits are independent. It bounds the specific dependencies that would prevent independent prime-power lifts, while retaining compatibility of the tame classes from one common exponent. It does not give a fixed positive density as \(k\) grows, and does not give information about squarefree infinitude.


## Large prime windows and nearly optimal valuation budgets

A complementary argument was already available in [the smooth-part compatibility theorem](shifted-powers-many-prescribed-valuation-primes.md). Its fixed-depth application uses small primes to obtain order \(\log X/\log\log X\) prescribed valuations. The underlying pool lemma also gives a stronger count at the large prime scales used in this note, and allows growing prescribed depths.

Fix \(0<b<1\), \(0\le\gamma<1-b\), and let \(Y=\exp((\log X)^b)\). By the positive lower relative density of \(\mathcal D\), there is a fixed \(v>0\) such that \([vY,Y]\) contains \(\gg Y/\log Y\) eligible primes for every sufficiently large \(Y\). Sections 1–2 of the cited compatibility theorem give at least \(Y^\theta\) pairwise compatible choices in this same interval, for some fixed \(\theta>0\). This argument, unlike the preceding elementary harmonic graph estimate, uses Ford's shifted-prime Kubilius theorem. Choose the primes from that pool, independently of the requested exact depths.

For every fixed \(0<\rho<1\), any list of length
\[
                 k\le \frac{\rho}{3}(\log X)^{1-b-\gamma}
\]
and with depths \(1\le h_i\le(\log X)^\gamma\) can therefore be realized at distinct primes in \([vY,Y]\) by one progression of modulus at most \(X^\rho\). In the case \(\gamma=0\), a fixed upper bound \(H_0\) instead of 1 only changes the constant in the length bound. This follows directly from \(\log M\le\log Y\sum_i(1+h_i)\); the available polynomial-sized pool is much larger than the requested list. The same count applies in every interval of \(X\) consecutive positive exponents. One can replace \(\rho\) by \(1/\log\log X\) for an \(X^{1-o(1)}\) count with the corresponding slower growth of \(k\).

The estimate is optimal up to constants for lists with all depths of size \((\log X)^\gamma\) and a single realizing progression of modulus at most \(X^\rho\): every such progression must have modulus divisible by \(\prod_i p_i^{h_i}\). To see this, exact valuation \(h_i\) first forces stability of the class modulo \(d_{p_i}\); if the step lacks the required \(p_i\)-power, iteration either leaves the desired depth or visits the excluded next-depth residue. Thus the budget \(\sum_i h_i\log p_i\le \rho\log X\) is necessary. These large-prime quantitative forms supplement, rather than replace, the earlier stronger fixed-depth count obtained using much smaller witness primes.
