# Mixed rank and free-exponent owner profiles with dependent intercepts

*AI-assisted partial result. Independently audited. This is a density-one exclusion for specified actual owner profiles on prime ranks, not a generic bound on Wieferich primes or a proof of fixed-shift squarefree infinitude.*

The new condition concerns the specialization at rank zero of a fixed two-variable polynomial. Unlike a fixed graph \(p=F(r,a^r)\), the exponential argument \(a^u\) below has an entirely free exponent \(u\).

## Theorem

Fix an integer base \(a\ge2\), a nonzero integer shift \(c\), a constant \(C_0>0\), and a nonzero polynomial \(F(T,Y)\in\mathbb Z[T,Y]\). Assume
\[
                      G(Y)=F(0,Y)-1
\]
is nonzero and every nonzero algebraic root \(\beta\) of \(G\) is multiplicatively dependent with \(a\), in the sense that \(\beta^m=a^k\) for some \(m>0,\ k\in\mathbb Z\). (The root condition is vacuous for a nonzero constant or monomial \(G\).)

On a set of relative-density-one prime ranks \(r\), there are no genuine primes \(p\) with
\[
 \begin{gathered}
 p\equiv1\bmod r,\qquad p^2\mid a^n+c,\qquad a^n+c\ne0,\\
 1\le n\le C_0r,\qquad
 p=F(r,a^u)>0\quad\text{for some integer }u\ge0 .
 \end{gathered}
\]
For a negative polynomial-value representation use \(-F\) instead and its corresponding intercept condition. All quantifiers in this conclusion range over actual divisors and freely varying exponents. The set of bad prime ranks has relative density zero.

For example this applies to profiles \(F(T,Y)=1+Y^j+T H(T,Y)\) for any fixed \(j\ge1\) and fixed integral polynomial \(H\), because \(G(Y)=Y^j\). It also applies when \(G\) is a product of fixed cyclotomic polynomials, powers of \(Y\), or integer binomials whose nonzero roots are rational powers of \(a\) times roots of unity.

For native plus factors of \(2^{2^s r}+1\) the conclusion strengthens to **all primitive prime factors**, excluding only the two ordinary Aurifeuillian factors in color \(s=1\), by the previous [independent-power prime factor classification](fermat-independent-power-prime-factor-classification.md). Neither version asserts that arbitrary owners have such representations.

## 1. Constraining the free exponent

If \(F\) is independent of \(Y\), the fixed polynomial in \(r\) is handled by the final sieve step below. Otherwise, for all sufficiently large \(r\), the specialized integral polynomial \(P_r(Y)=F(r,Y)\) is nonconstant of bounded degree and coefficient magnitudes \(\le r^A\) for a fixed \(A\). Its leading coefficient may change sign on a finite prefix; changing the overall polynomial sign when needed is harmless for the size estimates.

Use the already proved [direct sparse rational polynomial-owner exclusion](exponential-shift-sparse-rational-polynomial-owner-exclusion.md), Theorem 3 with denominator 1 and fixed base and shift \(a,c\). It forces
\[
                              u\ll_F\sqrt{r\log r}.
\tag{1}
\]
Indeed \(u=0\) is included in this conclusion. For positive \(u\gg_F\log r\), root or leading-term dominance gives \(|P_r(a^u)|\ge a^u/2\). If \(u>n\), this contradicts \(p^2\le |a^n+c|\) for large \(r\). Otherwise put \(j=\lfloor n/u\rfloor\ge1\) in that theorem. The logarithm of its sufficient bound on \(a^u\) is \(O_{F,a,c}((j+1)\log r)\), since all coefficient heights are polynomial and the degree is bounded. Since \(j\le C_0 r/u\), that condition is satisfied by \(u\) larger than a sufficiently large constant times \(\sqrt{r\log r}\), a contradiction. Constants may depend also on \(C_0\).

For the additional ordinary-factor statement when \(a=2\) and \(\operatorname{ord}_p(2)=2^{s+1}r\), the previously named independent-power classification gives exactly (1) for all actual nonexceptional factors, because \(P_r\) has coefficient log height \(O_F(\log r)\). No square-divisibility premise is needed for that inference.

## 2. The intercept forces a small order

The necessary congruence \(p\equiv1\bmod r\) now yields
\[
                              r\mid G(a^u).
\tag{2}
\]
Factor \(G\) over \(\mathbb Z\) into its content and primitive irreducible factors. Exclude the finitely many primes dividing its nonzero content and the base \(a\); a factor \(Y\) cannot cause (2) at those primes. Every remaining irreducible factor has a nonzero root \(\beta\) with \(\beta^m=a^k\) for fixed integers \(m>0,k\). By irreducibility and Gauss's lemma that factor divides \(Y^m-a^k\) if \(k\ge0\), or \(a^{-k}Y^m-1\) if \(k<0\), in \(\mathbb Z[Y]\).

Thus (2) means that one of finitely many such binomials vanishes at \(a^u\) modulo \(r\). If \(m u-k\ne0\), then
\[
                  \operatorname{ord}_r(a)\mid |mu-k|
                  \quad\Longrightarrow\quad
                  \operatorname{ord}_r(a)\ll_F \sqrt{r\log r},
\tag{3}
\]
using (1). Negative exponents are treated by multiplying out a power of \(a\), a unit modulo \(r\).

The explicit order lower bound of Pappalardi [1] states that for a fixed rank-\(d\) subgroup \(\Gamma\) of \(\mathbb Q^\times\), its reduction modulo \(r\) has order at least \(r^{d/(d+1)}\exp((\log r)^\tau)\) for almost all primes \(r\), for some \(\tau>0\). Apply it to the fixed rank-one group generated by \(a\). Its explicit log gain is larger than every fixed power of \(\log r\). Consequently (3) is impossible on a relative-density-one set of primes. No error rate or reciprocal-summability assertion is being imported here.

## 3. The finitely many constant-power exceptions

For each fixed binomial, the exception \(m u-k=0\) allows at most one nonnegative integer \(u\). Thus only a fixed finite set of such \(u\) remains. For each, \(p=F(r,a^u)\) is a fixed ordinary integer polynomial \(f(r)\) in the prime rank \(r\). A constant polynomial gives no large actual primes with \(p\equiv1\bmod r\). A nonprimitive or reducible polynomial cannot take prime values at all sufficiently large positive integers, by its factorization and root bounds. These observations also handle identically zero and negative eventual values.

For a nonconstant primitive irreducible \(f\), if \(f(0)=0\) then \(f=\pm T\) and \(f(r)\equiv1\bmod r\) is impossible. Otherwise use the classical upper-bound sieve for simultaneous primality of \(r\) and \(f(r)\). Discarding the finitely many primes dividing its leading coefficient, discriminant and \(f(0)\), Chebotarev in the fixed splitting field gives a positive-density set of primes \(\ell\) for which \(f\) has a nonzero root modulo \(\ell\). Each such sieve prime forbids at least two classes for simultaneous primality (zero and this additional class); other sieve primes forbid at least zero. Local class counts are bounded in terms of the fixed degree. Mertens, partial summation for that fixed Chebotarev set, and the standard bounded-dimension upper sieve at a sufficiently small fixed power of \(X\) therefore give
\[
       \#\{X<r\le2X:r\text{ prime},\ f(r)\text{ prime}\}
           \ll_f X/(\log X)^{1+\delta_f}
\]
for some fixed \(\delta_f>0\). A local obstruction makes the count smaller. This is also a direct special case of the previous fixed rank graph exclusions. The finite exceptional exponents are consequently harmless, even with summable rank reciprocals. Together with (3) this proves the claimed density-one theorem.

The Aurifeuillian exceptions in the native ordinary-factor variant remain as stated in its classification. They have exact valuation one if prime, and hence never escape the square-owner conclusion.

## Limits

The intercept condition is essential to this argument: if \(F(0,Y)\equiv1\), the rank congruence carries no such information; if its nonzero roots are multiplicatively independent of \(a\), the binomial order implication used here is unavailable. Many genuine owners can also lack a fixed mixed polynomial representation altogether. The result is therefore a profile-specific exclusion, not an upper bound for the general high-prime tail.

## Reference

1. F. Pappalardi, [On the Order of Finitely Generated Subgroups of \(\mathbb Q^*\) (mod \(p\)) and Divisors of \(p-1\)](https://www.sciencedirect.com/science/article/pii/S0022314X9690044X), *Journal of Number Theory* **57** (1996), 207–222, DOI: 10.1006/jnth.1996.0044.
