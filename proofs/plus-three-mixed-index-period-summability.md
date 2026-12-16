# Summable common-Wieferich periods in a polynomial index range (GRH)

*AI-assisted proof note. This controls specified branches of the actual square factors of \(2^n+3\), not the entire square tail.*

For an odd prime \(p\nmid6\) with \(-3\in\langle2\bmod p\rangle\), set
\[
 d=\operatorname{ord}_p(2),\qquad e=\operatorname{ord}_p(-3),\qquad
 k=(p-1)/d,\qquad j=(p-1)/e .
\]
Thus \(k\mid j\). Fix \(0<\epsilon<1/4\), and assume GRH for Dedekind zeta functions. In each of the following subfamilies of supporting primes the sum of \(1/e\) converges:
1. \(j\le p^{1/4-\epsilon}\) and \(k\ge(\log p)^A\), with fixed \(A>1\); there is no condition on \(e\)'s factorization.
2. \(j\le p^{1/4-\epsilon}\), \(\omega(e)\le c\log\log p\) for a fixed \(0<c<1\), and \(k\ge(\log(2j))^\lambda\), for any fixed \(\lambda>c(1-\log c)\). Here \(\omega(e)\) counts distinct prime factors. In particular \(\lambda=1\) works, and the condition on \(k\) is automatic if \(e=d\).

The second branch includes prime power ranks but does not require them. On dyadic intervals \(p\asymp P\), its weighted sum is \(O((\log P)^{-1-\delta})\), for every fixed \(\delta<\min(1-c+c\log c,\lambda-c(1-\log c))\) with \(\delta>0\), and its count is \(O(P/(\log P)^{1+\delta})\). The first branch has weighted bound \(O((\log P)^{-A})\) and count \(O(P/(\log P)^{1+2A})\).

## 1. Mixed Kummer fields

Such a prime with indices \((k,j)\) splits in
\[
 F_{k,j}=\mathbb Q(\zeta_j,2^{1/k},(-3)^{1/j}).
\]
Indeed \(p\equiv1\bmod j\), \(2\) is a \(k\)-th power and \(-3\) is a \(j\)-th power modulo \(p\). Kummer theory gives \([F_{k,j}:\mathbb Q]\ge kj\varphi(j)/4\). To see this, map residues \(u\bmod k,v\bmod j\) to the class of \(2^{ju/k}(-3)^v\) modulo \(j\)-th powers in \(\mathbb Q(\zeta_j)\). In the kernel its positive absolute \(j\)-th root belongs to the abelian field \(\mathbb Q(\zeta_{2j})\). A real subfield of an abelian Galois extension is totally real; the polynomial of a positive real root of \(T^j-|2^{ju/k}(-3)^v|\) has at most two real roots. Therefore the root generates an extension of degree at most two. Its valuations at 2 and 3 imply \(k\mid 2u\) and \(j\mid 2v\) (equivalently, its square is rational), leaving at most four kernel elements.

If \(t\) is squarefree and coprime to \(6j\), imposing \(t\mid(p-1)/j\) in addition to splitness is equivalent to splitting in \(F_{k,j}(\zeta_t)\). The two fields are disjoint over \(\mathbb Q\): \(F_{k,j}\) is unramified at primes dividing \(t\), whereas any nontrivial subfield of \(\mathbb Q(\zeta_t)\) ramifies at some such prime. The relative degree is \(\varphi(t)\). These Galois fields have \(\log\operatorname{rd}\ll\log(2jt)\). For example, the only primes ramifying divide \(6jt\), and the normalized local different is at most \(1+v_\ell(g)\), where \(g\) is the local ramification degree, by differentiating an Eisenstein polynomial over the maximal unramified subfield. Since \(g\) divides the field degree, polynomially bounded in \(jt\), the root discriminant bound follows.

The GRH prime ideal theorem, divided by the degree, counts completely split rational primes in \([P,2P]\) with main term the corresponding logarithmic integral difference divided by the degree, and error \(O(\sqrt P(\log P)^C)\) uniformly for \(j,t\) bounded by fixed powers of \(P\). Higher residue degrees and prime powers contribute at most this error after division. Write \(E\) for this error bound.

## 2. Counting unusually few rank factors

Take a small fixed \(\beta>0\), with \(\beta<\epsilon/4\), and use upper Selberg weights of divisor size at most \(D=P^\beta\). Take \(z=D^{1/C_0}\) with a large absolute \(C_0\). For any selected subset \(\mathcal Q\) of primes \(\ell\le z\), \(\ell\nmid6j\), sieve \(e=(p-1)/j\) by these primes inside the split primes. The local mass is \(g(\ell)=1/(\ell-1)\) by §1. The upper bound is
\[
 O\left(\frac{P}{kj\varphi(j)\log P}
          \prod_{\ell\in\mathcal Q}\left(1-\frac1{\ell-1}\right)
       +D^2 E(\log P)^C\right).
\]
For uniformity in the selected subset, the Selberg denominator is the sum of \(\prod_{\ell\mid t}g(\ell)/(1-g(\ell))\) for \(t\le D\) using only selected primes. In the normalized full product the mean of \(\log t\) is \(\sum_{\ell\in\mathcal Q}g(\ell)\log\ell=O(\log z)\); Markov leaves at least half the mass below \(D\). The coefficients are at most \(\prod_{\ell\mid t}(1-g(\ell))^{-1}\ll(\log P)^C\), so the remainder bound follows by expansion.

Independently retain each available sieve prime with probability \(0<\theta<1\) and take the expectation. An exponent with \(\omega(e)\le c\log\log p\) survives the random sieve with probability at least a constant times \((\log P)^{c\log(1-\theta)}\). The expected local product is \(\prod_{\ell\le z,\,\ell\nmid 6j}(1-\theta/(\ell-1))\ll(j/\varphi(j))^\theta(\log P)^{-\theta}\) by prime Mertens. Take \(\theta=1-c\) and \(\Delta=1-c+c\log c>0\). For each \((k,j)\) the desired count is therefore
\[
 \ll_{c,\epsilon} \frac{P}{kj\varphi(j)(\log P)^{1+\Delta}}
                \left(\frac{j}{\varphi(j)}\right)^\theta
              + P^{1/2+2\beta}(\log P)^C. \tag{1}
\]
The same proof works with a fixed bounded change in \(\log\log p\) or restricting the prime interval.

## 3. Summing with the period weights

The weighted errors in (1), multiplying the counts by \(O(j/P)\), sum to \(O(P^{-2\epsilon+2\beta}(\log P)^C)\), since \(\sum_{j\le T}j\tau(j)\ll T^2\log(2T)\). The unweighted errors are \(O(P^{3/4-\epsilon+2\beta}(\log P)^C)\).

For the main terms put \(f(n)=(n/\varphi(n))^{1+\theta}\). The divisor expansion of this multiplicative function gives \(\sum_{n\le T}f(n)\ll T\): its factor at a prime is \(1+O(1/\ell)\), so the corresponding divisor weights divided by their indices have convergent sum. In particular \(\sum_{m\asymp T} f(m)/m\ll1\) and \(\sum_{k\ge K} f(k)/k^2\ll 1/K\). On \(j\asymp J\), writing \(j=km\), submultiplicativity gives
\[
 \sum_{\substack{j\asymp J,\ k\mid j\\k\ge(\log(2j))^\lambda}}
       \frac{(j/\varphi(j))^\theta}{k\varphi(j)}
 \le \sum_{k\gg(\log(2J))^\lambda}\frac{f(k)}{k^2}
              \sum_{m\asymp J/k}\frac{f(m)}m
 \ll \frac1{(\log(2J))^\lambda}.
\]
Sum these coefficient bounds over dyadic \(J\le P^{1/4-\epsilon}\). This loses a factor \(O((\log P)^{1-\lambda})\) if \(\lambda<1\), \(O(\log\log P)\) if \(\lambda=1\), and \(O(1)\) if \(\lambda>1\). Combining with \((\log P)^{-1-\Delta}\) proves the stated bound. Removing the weight \(j/P\) instead gives the count estimate: the main coefficients have an extra \(1/j\) and are summable even without the lower bound on \(k\).

For the first branch do not sieve. With \(L=(\log P)^A\), the bare splitting main terms, weighted by \(j/P\), are bounded by
\[
  \frac{1}{\log P}\sum_{k\ge L}\frac1{k\varphi(k)}
                    \sum_{m\le P^{1/4-\epsilon}}\frac1{\varphi(m)}
     \ll L^{-1}.
\]
Here \(\varphi(km)\ge\varphi(k)\varphi(m)\), and the same elementary divisor expansion gives the two sums. Unweighted, the coefficient is \(\sum_{k\ge L}(k^2\varphi(k))^{-1}\sum_m(m\varphi(m))^{-1}\ll L^{-2}\); this proves the first count bound. The weighted error has already been estimated with room to spare. Both branch estimates sum over dyadic \(P\) as claimed.

## 4. Transfer to actual exponent rows

A base-2 Wieferich \(p\) that square-divides a term supports \(-3\) modulo \(p\) and is also base-3 Wieferich. Its square-hit phase is at most one class \(a_p\bmod d\). On \(n=M_B u\) with \(M_B=\operatorname{lcm}(1,\ldots,B)\), any compatible phase has period \(d/\gcd(d,M_B)\ge e\): the tame relation gives \(\gcd(a_p,d)=d/e\), and compatibility forces \(\gcd(d,M_B)\mid a_p\). A supporting phase is not zero, so \(d\le B\) is already impossible. Among \(u\le X\), a compatible prime costs at most \(X/e+1\) rows. The \(X/e\) part is \(o_B(X)\) in either branch by summability and \(d>B\). The cardinality bounds make the endpoint errors \(o(X)\) for all \(p\le Y=o(X(\log X)^{1+2A})\) in branch 1, or \(Y=o(X(\log X)^{1+\delta})\) in branch 2. These are bounds on the **actual** square hits through the stated cutoffs; the order of limits is large \(X\) for a fixed \(B\), then large \(B\). Other indices, more complicated ranks and primes above the cutoff still remain.

### Transfer on prime exponent rows

Fix \(0<c<1\), \(0<\alpha<1/4\), and let \(\Delta=1-c+c\log c\). On prime exponents \(X/2<n\le X\), consider actual common-Wieferich square factors with
\[
 B<p\le Y=o(X(\log X)^\Delta),\qquad j\le p^\alpha,\qquad
 \omega(e)\le c\log\log p.
\]
The proportion of rows hit by this branch is \(o_B(1)+o(1)\), in the order of limits above. In fact \(g=d/e=\gcd(a_p,d)\) divides a compatible exponent \(n\). Since \(g\le j\le Y^\alpha<X/2\) for large \(X\), primality of \(n\) forces \(g=1\). Thus \(e=d\), \(j=k\), and \(a_p\) is a reduced class modulo \(d\).

There is a useful count by the size of \(d\), not just \(p\). On \(d\asymp D_*\), apply (1) with \(j=k\) and \(P\asymp kD_*\); the possible \(k\)'s are at most \(O(D_*^{\alpha/(1-\alpha)})\). Summing its main terms costs \(O(D_*/(\log D_*)^{1+\Delta})\), since \(\sum_k(k/\varphi(k))^\theta/(k\varphi(k))<\infty\). The summed remainder is smaller by a power of \(D_*\): \(\alpha/(1-\alpha)<1/3\), so \(\sum_{k\le C D_*^{\alpha/(1-\alpha)}}(kD_*)^{1/2+2\beta}(\log D_*)^C=o(D_*/(\log D_*)^{1+\Delta})\) when the sieve level exponent \(\beta\) is chosen sufficiently small. It follows also that \(\sum 1/\varphi(d)\) converges in this branch, using \(d/\varphi(d)\ll\log\log(3d)\).

For \(d\le\sqrt X\), Brun–Titchmarsh in the reduced hit class contributes at most \(O(X/\log X)\sum_{p>B}1/\varphi(d)\). For \(\sqrt X<d\le X/2\), group into \(D_*\le d<2D_*\) and combine the \(d\)-count with the bound \(O(X/(\varphi(d)\log(X/d)))\) per prime. The factor \(\log(X/d)^{-1}\) sums to \(O(\log\log X)\) over these dyadic shells, and \(d/\varphi(d)\ll\log\log X\); the total is \(O(X(\log\log X)^2/(\log X)^{1+\Delta})=o(X/\log X)\). Finally \(d>X/2\) costs at most three exponents per prime. On \(p\le Y\) the count from (1) with \(j=k\) is \(O(Y/(\log Y)^{1+\Delta})\), again by summability of its unweighted coefficients, so this last loss is \(o(X/\log X)\). This proves the relative result without an assumption on Wieferich sparsity; typical-rank primes and the exponential tail are not controlled.
