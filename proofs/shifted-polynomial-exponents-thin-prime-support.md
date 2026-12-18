# Thin prime support of nonlinear exponent samples

*AI-assisted proof note. The sieve tests whether an actual prime can divide any term of a polynomial exponent sample, not just whether a formal period has small representative. It does not exclude all isolated square factors.*

**Relation to the earlier note.** The support bounds in Parts 1–2 are rederived here from complete-splitting tests. The [earlier polynomial-support proof](polynomial-exponents-sparse-prime-support.md) already proves those bounds and gives the general monodromy exponent. The added conclusions here are the reciprocal tame-period sums in Part 3 and the smooth-index extension below.

Fix multiplicatively independent nonzero rational numbers \(A,B\), and \(P\in\mathbb Z[T]\) of degree at least two. Ignore primes dividing the numerator or denominator of \(AB\). Call \(p\) **admissible** if \(A^{P(t)}\equiv B\bmod p\) for at least one integer \(t\). In particular, take \(A=2,B=-3,P(T)=T^2\) for the quadratic sample \(2^{t^2}+3\).

1. Unconditionally, the admissible primes have relative natural density zero.
2. With the [independently checked Dedekind ERH input](https://math.mit.edu/~drew/erh/index.html), for some \(\delta_P>0\) they number \(O(Y/(\log Y)^{1+\delta_P})\) up to \(Y\). Consequently their reciprocals sum to a finite number. For \(P(T)=T^2\) one can take \(\delta_P=1/2\).
3. Under the same input, for every fixed \(0<\beta<1/4\),
\[
 \sum_{\substack{p\ {\rm admissible}\\
          (p-1)/\operatorname{ord}_p(A)\le p^\beta}}
 \frac{1}{\operatorname{ord}_p(A)}<\infty.
\]
This includes possible Wieferich square owners within the stated index range. The sum concerns tame periods, not the multiplicity of roots of \(P(t)\) in each period. No full squarefreeness or unrestricted square-hit count follows.

## 1. A local obstruction with a complete-splitting description

Write \(q\) for an odd auxiliary prime, outside a fixed finite set of primes (in particular avoid primes in the supports of \(A,B\) and divisors of a nonzero two-by-two determinant of their prime-valuation vectors). The field
\[
 K_q=\mathbb Q(\zeta_q,A^{1/q},B^{1/q})
\]
has Galois group \(\mathbb F_q^2\rtimes\mathbb F_q^\times\), with scalar action on the radical group. Indeed two prime valuations independent modulo \(q\) prove the full radical degree over \(\mathbb Q(\zeta_q)\); the cyclotomic action on the radical group is scalar. For the splitting and intersection arguments below it suffices to use the scalar action and the resulting fact that the commutator subgroup is the full radical group. In particular its maximal abelian subfield is \(\mathbb Q(\zeta_q)\).

If an unramified prime \(p\equiv1\bmod q\), its two radical Frobenius coordinates \((u,v)\in\mathbb F_q^2\) encode \(A^{(p-1)/q}\) and \(B^{(p-1)/q}\) as \(q\)-th roots of unity. A contact requires \(v=P(t)u\). Thus each nonzero point on the vertical line \(u=0\), or on a line \(v=cu\) with \(c\notin P(\mathbb F_q)\), **rules out all** exponent values. Let \(\mathcal L_q\) consist of these lines and \(b_q=1+q-|P(\mathbb F_q)|\). Denote this bad-prime condition by \(\mathcal B_q\). If \(K_q^L\) is the fixed field of a line \(L\), the line is normal by the scalar action, so \(K_q^L\) is Galois. There is an exact indicator identity away from ramified primes:
\[
 \mathbf1_{\mathcal B_q}(p)
 =\sum_{L\in\mathcal L_q}\mathbf1_{p\ {\rm splits\ in}\ K_q^L}
       -b_q\,\mathbf1_{p\ {\rm splits\ in}\ K_q}.
\]
At the identity of the radical group the contributions cancel; at a nonzero point there is exactly one line. If the cyclotomic component is nonidentity, all terms are zero. In particular the bad density is \(g(q)=b_q/q^2\). For \(P=T^2\), \(b_q=(q+1)/2\).

The fields \(K_q\) for distinct allowed \(q\) are linearly disjoint as a family. Inductively the commutator of a Galois group of the previous compositum is supported only at the previous auxiliary primes, while the commutator for \(K_q\) is a \(q\)-group. Hence any common quotient is abelian. The respective maximal abelian parts are the cyclotomic fields of the product of the previous primes and of \(q\), which intersect trivially. It follows that intersection tests at finitely many \(q\)'s have product density.

For a general \(P\) of degree \(j\), select a fixed integer \(a\) with \(P'(a)\ne0\) and a root \(\gamma\ne a\) of \(P(T)-P(a)\). Let \(L_0\) be a fixed normal field containing \(\gamma\). At all sufficiently large primes \(q\) splitting in \(L_0\), reduction of \(\gamma\) gives a collision, so \(P\) is not a permutation. [Wan's value-set bound](https://www.math.uci.edu/~dwan/lift.pdf) gives \(|P(\mathbb F_q)|\le q-(q-1)/j\) on these primes. Alternatively, a weaker bound with \(2j\) is enough: with \(m_y\) the fiber sizes, the vector \(m_y-1\) has its first \(\lceil(q-1)/j\rceil\) moments zero modulo \(q\), by summing \(P(t)^i-t^i\); a Vandermonde argument requires more than this many nonzero entries. At most twice the number of missing values can be nonzero. Thus on a positive-density collection of auxiliary primes \(g(q)\gg_P 1/q\). Prime Mertens in the fixed split set gives \(\sum_{q\le z}g(q)\ge\delta_P\log\log z-O(1)\) for some \(\delta_P>0\); for squares use all allowed \(q\) and \(\delta_P=1/2\). The finite-test bound \(\prod_{q\le z}(1-g(q))\) tends to zero, proving part 1.

## 2. Quantitative sieve on candidate primes

Use a dyadic interval \(Y<p\le2Y\) and \(Z=Y^a\) for a small fixed \(a>0\). For a squarefree test modulus \(m\) the intersection of the bad events at \(q\mid m\) expands into complete-splitting tests by the identity above. The absolute sum of the expansion coefficients is \(\prod_{q\mid m}2b_q\ll_\xi m^{1+\xi}\) for every \(\xi>0\). Every field in the expansion is Galois, of degree at most \(m^3\), and has logarithmic root discriminant \(O_{A,B}(\log(2m))\). To see the last bound, it is enough to use the compositum of the \(K_q\)'s, ramified only at the fixed supports and primes dividing \(m\). For a finite Galois extension with local ramification index \(e_\ell\), the normalized different exponent is at most \(1+v_\ell(e_\ell)\) (over the maximal unramified local subfield, use an Eisenstein generator). Summing gives the claimed bound since every \(e_\ell\) divides the total degree.

The Dedekind prime-ideal estimate under ERH, divided by the field degree, gives a complete-splitting error \(O(\sqrt Y(\log(Ym))^C)\) for an absolute \(C\); see [Grenié–Molteni](https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf). Thus the event intersection has main density \(\prod_{q\mid m}g(q)\) and error \(O_\xi(m^{1+\xi}\sqrt Y(\log(Ym))^C)\). Primes ramifying in these fields are below the target interval for \(m\le Z^2\) and large \(Y\).

Use the upper Selberg square with weights on squarefree divisors at most \(Z\), as in the [supported-rank sieve](dyadic-kummer-selberg-primitive-factor-cutoffs.md). The weights can be taken with absolute values at most 1. Its denominator is
\[
 \sum_{\substack{m\le Z\\m\ {\rm squarefree}}}
     \ \prod_{q\mid m}\frac{g(q)}{1-g(q)}
\]
with \(m\) supported on the selected auxiliary primes. This is \(\gg(\log Z)^{\delta_P}\): restrict to auxiliary primes \(q\le Z^{c_0}\) with small fixed \(c_0>0\); with the normalized Euler-product weights the mean of \(\log m\) is \(\sum g(q)\log q=O(c_0\log Z)\), so Markov retains at least half the weight below \(Z\). The full product is \(\prod(1-g(q))^{-1}\). The summed error is \(O(Y^{1/2} Z^{4+o(1)}(\log Y)^C)\). Taking \(a<1/8\) gives the stated upper count and hence reciprocal summability by summing dyadic intervals.

## 3. Adding a residual-index condition

Fix a possible \(k=(p-1)/\operatorname{ord}_p(A)\). An admissible \(p\) splits in
\[
 F_k=\mathbb Q(\zeta_k,A^{1/k},B^{1/k}).
\]
Its degree is \(\gg_{A,B} k^2\varphi(k)\). For example, a kernel relation between the radicals gives a positive real \(k\)-th root of \(|A|^u|B|^v\) in the abelian field \(\mathbb Q(\zeta_{2k})\). Such a radical has rational square: its field is real and normal and its containing binomial has at most two real roots. Taking the two fixed independent prime valuations gives a pair of congruences in \(u,v\bmod k\) whose kernel size is bounded in terms of their fixed determinant. This proves the degree estimate, including signs.

Omit the auxiliary primes dividing \(k\). Then \(F_k\) and their \(K_q\)-compositum are disjoint: the commutator of \(F_k\) has order supported on primes dividing \(k\), so the intersection is abelian; the maximal abelian subfield on the auxiliary side is cyclotomic at the selected \(q\)'s, while \(F_k\) is unramified at those primes. The same count therefore holds within the split primes of \(F_k\), with the main density multiplied by \(1/[F_k:\mathbb Q]\) and with the same uniform error for \(k\le (2Y)^\beta\). Omitting \(q\mid k\) raises the sieve bound by at most \(\prod_{q\mid k}(1-g(q))^{-1}\ll (k/\varphi(k))^{C_0}\) for a fixed \(C_0\).

Weight the count for exact index \(k\) by \(O(k/Y)\) and sum over \(k\le(2Y)^\beta\). The main terms total \(O((\log Y)^{-1-\delta_P})\), since \(\sum_k (k/\varphi(k))^{C_0}/(k\varphi(k))\) converges. The errors total \(O(Y^{-1/2+2\beta}Z^{4+o(1)}(\log Y)^C)\), which is a power saving on taking \(a\) sufficiently small for the fixed \(\beta<1/4\). This proves part 3 by dyadic summation. It gives no uniform count of larger-index contacts or of polynomial roots inside each actual period.

## A complementary larger-index range with a divisor near the square root

The period sum can be extended beyond the \(1/4\) index exponent when the index has a moderately sized divisor, without any polynomial restriction. Fix \(0<b_0<b_1<1/3\). For a sufficiently small fixed \(\tau>0\) depending on \(b_1\), the sum of \(1/\operatorname{ord}_p(A)\) converges over primes with \(B\in\langle A\bmod p\rangle\),
\[
  p^{b_0}\le k=(p-1)/\operatorname{ord}_p(A)\le p^{b_1},
 \qquad k^{1/2+\tau}\le a\le k^{1/2+2\tau}
 \quad\text{for some }a\mid k .
\]
In particular this holds throughout that band for indices whose largest prime factor is at most \(k^\tau\), by multiplying prime factors until the lower threshold is reached. It is not a bound for all indices in the band.

Indeed on \(p\asymp Y,\ k\asymp K\), assign a possible \(a\) from the indicated interval, enlarged by constant endpoint factors. Such \(p\) splits in \(F_a=\mathbb Q(\zeta_a,A^{1/a},B^{1/a})\), because \(a\mid k\). Summing the two-base splitting estimate over \(K^{1/2+\tau}\ll a\ll K^{1/2+2\tau}\) gives
\[
 O\!\left(\frac{Y}{K^{1+2\tau}\log Y}
   +Y^{1/2}K^{1/2+2\tau}(\log Y)^C\right)
\]
candidates. Here \(\sum_{a\ge L}1/(a^2\varphi(a))\ll L^{-2}\), by the bounded mean of \(a/\varphi(a)\). Weight by \(O(K/Y)\). Both resulting terms are power-saving for \(Y^{b_0}\ll K\ll Y^{b_1}\) when \(b_1(3/2+2\tau)<1/2\); sum over dyadic \(K,Y\). This uses the split-prime method of the [high residual index estimates](plus-three-high-residual-index-exclusions.md), with the additional divisor condition allowing the errors to be summed with full period weights.
