# Exact exterior square contact in tiny squarefree divisors of a factorial

*AI-assisted research note, 1 January 2027; proof independently checked by a separate AI pass. Method barrier, not a solution of Erdős #1102.*

Fix a nonzero integer \(c\), and constants \(1\le A<2\) and \(A/2<\theta\le1\). There is a fixed \(k=k(A,\theta)\) such that, for every sufficiently large \(n\) and every prime \(n<p\le n^A\), there is a **squarefree** divisor \(C\mid n!\) with
\[
 v_p(n!/C+c)=2,\qquad \log C=O_{A,\theta}(\log n).
\]
Every prime factor of \(C\) is at most \(H=\lfloor n^\theta/(4k)\rfloor\) and greater than \(\log n\). Moreover its prime support can avoid any prescribed positive integer \(B\le n^D\), for any fixed \(D\), uniformly in \(B\) (the sufficiently large threshold may depend on \(D\)). Thus every valuation at primes outside this small-factor window, including every prime in \((n/2,n]\), is preserved exactly. The weighted absolute valuation perturbation is precisely \(\log C\). Even the weighted odd-depth mass is preserved up to \(O(n)\). This gives exact square contacts in nearby divisor-normalized factorials throughout the entire fixed subquadratic exterior range.

## 1. Small-factor representatives

Write \(q=p^2\), \(P=\prod_{\ell\le\log n,\ \ell\ {\rm prime}}\ell\), and \(L=PB\), where \(B\le n^D\). By Chebyshev's bound, \(\log L=O_D(\log n)\). Let
\[
 {\cal U}=\{1\le a\le H:\mu^2(a)=1,\ (a,L)=1\}.
\]
Uniformly \(|{\cal U}|\gg_D H/\log\log n\). Indeed
\[
 |{\cal U}|=H\frac{\varphi(L)}{L}\prod_{\ell\nmid L}(1-\ell^{-2})+
 O(\sqrt H\,\tau(L)).
\]
This follows by the squarefree-indicator expansion and inclusion-exclusion for coprimality; the tail of the absolutely convergent \(d^{-2}\) series contributes \(O(\sqrt H)\). Here \(\tau(L)=n^{o(1)}\), and \(\varphi(L)/L\gg_D1/\log\log n\) by the usual totient bound (or splitting the product at \(\log n\)).

For every nonprincipal character \(\chi\bmod p^2\), put \(S_\chi=\sum_{a\in{\cal U}}\chi(a)\). We claim \(\max_{\chi\ne1}|S_\chi|\ll Hn^{-\delta}\) for some \(\delta>0\) depending only on \(A,\theta\). Choose small fixed \(\eta>0\) with \(\theta-3\eta>A/2\). Use
\[
 S_\chi=\sum_{\substack{d\le\sqrt H\\(d,L)=1}}\mu(d)\chi(d)^2
 \sum_{b\le H/d^2}\chi(b)1_{(b,L)=1}.
\]
Discard terms \(d>n^\eta\) at cost \(O(Hn^{-\eta})\). In the remaining inner sums expand the coprimality indicator as \(\sum_{e\mid(b,L)}\mu(e)\). The terms \(e>n^\eta\) cost at most \(O(H\tau(L)n^{-\eta})\). For \(d,e\le n^\eta\), the remaining character sum has length \(Y=\lfloor H/(d^2e)\rfloor\gg n^{\theta-3\eta}\). The classical Burgess bound
\[
 \left|\sum_{a\le Y}\chi(a)\right|\ll_{r,\varepsilon}
 Y^{1-1/r}(p^2)^{(r+1)/(4r^2)+\varepsilon}
\]
holds for arbitrary fixed \(r\ge2\) because \(p^2\) is cubefree. It gives \(O(Yn^{-\delta_0})\) by first choosing \(r\) large, then \(\varepsilon\) small. Imprimitive nonprincipal characters have conductor \(p\); the inducing primitive character gives at least the same bound on these intervals, all shorter than \(p\). Summing the truncated terms costs \(O(Hn^{-\delta_0}\tau(L))\). Reduce \(\delta\) to absorb the subpower losses. Constants may depend on \(D,k\), but the power saving does not.

Primary input: D. A. Burgess, *On Character Sums and L-Series. II*, Proc. London Math. Soc. 13 (1963), 524–536, [DOI](https://doi.org/10.1112/plms/s3-13.1.524). The cubefree power-saving version for interval length exceeding \(q^{1/4+\varepsilon}\) is also stated in Lau–Wu, *On the least quadratic non-residue*, [equation (1.4)](https://hkumath.hku.hk/~imr/IMRPreprintSeries/2007/IMR2007-4.pdf).

Let \(N_j(u)\) count ordered \(j\)-tuples from \({\cal U}\) of product \(u\bmod q\), for a unit \(u\). Since \(H<p\), these are distinct unit residues; orthogonality and the second moment give
\[
 N_j(u)=\frac{|{\cal U}|^j}{\varphi(q)}
 +O\left(|{\cal U}|\max_{\chi\ne1}|S_\chi|^{j-2}\right).
\]
Choose fixed \(k\ge5\) sufficiently large that this error is \(o(|{\cal U}|^j/\varphi(q))\) for both \(j=k,k-2\), uniformly in \(u,p\) (the relative error is bounded by \(\varphi(q)/|{\cal U}|\) times a fixed high power of \(n^{-\delta/2}\)). This choice depends only on \(A,\theta\).

Among the \(k\)-tuples representing \(u\), those with a repeated prime factor in two different entries are negligible. Each entry is squarefree and coprime to \(P\), so any repeated prime \(\ell>\log n\). For a specified pair of positions, fix their entries divisible by \(\ell\) (at most \((H/\ell)^2\) choices). The other \(k-2\) entries have at most \(2|{\cal U}|^{k-2}/\varphi(q)\) choices by the preceding estimate. Summing over pairs and primes, the ratio of bad tuples to the main term is
\[
 \ll_k (H/|{\cal U}|)^2\sum_{\ell>\log n}\ell^{-2}
 \ll_{D,k} \frac{(\log\log n)^2}{\log n}=o(1).
\]
Consequently **every unit modulo \(p^2\) has a representative which is a squarefree product of \(k\) integers at most \(H\), coprime to \(PB\)**. This is uniform for every polynomially bounded forbidden-support integer \(B\).

## 2. A squarefree third-digit adjuster

For any such forbidden support \(B\), there exists a squarefree product \(M\) of at most \(3k\) integers at most \(H\), coprime to \(PB\), with
\[
 M\equiv1\bmod p^2,\qquad M\not\equiv1\bmod p^3.
\]
Suppose none exists. For each unit \(u\bmod p^2\), choose a squarefree representative \(R_u\) from Section 1. Its residue modulo \(p^3\) is independent of the chosen representative: given two choices \(R_u,R'_u\), take a representative of \(u^{-1}\) additionally avoiding \(R_uR'_u\). Both concatenations are squarefree products of at most \(2k\) entries representing \(1\bmod p^2\), so both must be \(1\bmod p^3\); cancel the shared inverse representative.

For multiplicativity choose representatives of \(u,v\) with disjoint supports and a representative of \(uv\). Choose an inverse representative of \((uv)^{-1}\) additionally avoiding all three supports. The two concatenations are squarefree products of at most \(3k\) entries, so both must again equal \(1\bmod p^3\). This proves multiplicativity of the well-defined lift \(u\mapsto R_u\bmod p^3\). Every additional forbidden support is polynomially bounded, so the lemma continues to apply with the same \(k\). This lift would split reduction from \((\mathbb Z/p^3\mathbb Z)^\times\) to \((\mathbb Z/p^2\mathbb Z)^\times\), impossible: \(1+p\bmod p^2\) has order \(p\), whereas every lift \(1+p+t p^2\bmod p^3\) has \(p\)-th power \(1+p^2\bmod p^3\) for odd \(p\).

## 3. Exact owner and retained inventory

Choose a squarefree representative \(C_0\) of \(-n!/c\bmod p^2\) with the prescribed support avoidance. Then \(C_0\mid n!\), because it is squarefree and all prime factors are at most \(H\le n\). The integer \(F_0=n!/C_0\) satisfies \(F_0\equiv-c\bmod p^2\). If \(p^3\nmid F_0+c\), set \(C=C_0\). Otherwise obtain the adjuster \(M\) with forbidden support \(BC_0\). Set \(C=C_0M\), still squarefree, supported in the specified window and a divisor of \(n!\). If \(M\equiv1+t p^2\bmod p^3\), \(p\nmid t\), then
\[
 n!/C+c\equiv (-c)(1-tp^2)+c=ct p^2\not\equiv0\bmod p^3.
\]
This establishes exact depth two. As \(C\le H^{4k}\), the weighted absolute valuation changes sum to \(\log C=O(\log n)\). The logarithm of the squarefree kernel changes by at most \(\log C\). For the weighted odd-depth mass, only primes dividing \(C\) can change parity; their original entire weighted valuation mass is bounded by \(n\sum_{\ell\mid C}(\log\ell)/(\ell-1)=O(n)\), using \(\ell>\log n\) and \(\sum_{\ell\mid C}\log\ell=O(\log n)\). All other valuations are unchanged.

An elementary special case without character sums: when \(n=p-1\), the \(p\) residues \(Rj\bmod p^2\), \(0\le j<p\), \(R=-c(n!)^{-1}\), have circular gaps averaging \(p\) and not all equal to \(p\). A gap \(0<a<p\) yields \(a\equiv Rb\bmod p^2\) with \(0<|b|<p\). The integer \(n!a/|b|\) has the desired congruence up to sign. Multiplication by the \(n\)-smooth integer \(p^2-1\) fixes sign when needed; multiplication by \((p^2-1)^2\equiv1-2p^2\bmod p^3\) if necessary makes depth exactly two. Its total valuation perturbation is \(O(\log n)\); unlike the main theorem this special construction need not be a divisor or preserve every top-prime valuation.


## 4. Exact radical and sharp preservation of exponent classes

Fix an integer \(m\ge2\), enlarging \(k\) so that \(4k>m\). The construction can also preserve the radical of \(n!\) exactly, and preserve every valuation modulo \(m\) except at most \(\gcd(m,\varphi(p^2))-1\) primes in the specified small-factor window. When \(U=-n!/c\bmod p^2\) is an \(m\)-th power, no exceptional primes are needed.

Indeed the quotient of the cyclic unit group modulo \(p^2\) by its \(m\)-th powers is cyclic of order \(g=\gcd(m,\varphi(p^2))\). Take a squarefree representative of \(U\) from Section 1. Regard its distinct prime factors as a sequence in that quotient. Whenever the sequence has at least \(g\) terms, two of the first \(g+1\) partial products, including the empty product, coincide. Delete the intervening nonempty subsequence of product one. Repetition leaves at most \(g-1\) primes, of squarefree product \(J\), with \(U/J\) an \(m\)-th power modulo \(p^2\). If \(U\) already is an \(m\)-th power simply choose \(J=1\).

Choose a squarefree representative \(E\) of an \(m\)-th root of \(U/J\), avoiding \(BJ\). Put \(C_0=JE^m\). If the depth of \(n!/C_0+c\) exceeds two, choose the adjuster \(M\) from Section 2 avoiding \(BJE\) and set \(C=JE^mM^m\); otherwise use \(C=C_0\). All supports are disjoint, all primes are at most \(H\le n/(4k)\), and every exponent of \(C\) is either one or \(m\). Since \(v_\ell(n!)\ge\lfloor n/\ell\rfloor\ge4k>m\) for those primes, \(C\mid n!\) and \(\operatorname{rad}(n!/C)=\operatorname{rad}(n!)\). Its log height is \(O_{A,\theta,m}(\log n)\). For large \(n\) one has \(p\nmid mc\), so \(M^m\equiv1+mt p^2\bmod p^3\) with \(p\nmid mt\), which gives exact depth two just as before.

Only the primes in \(J\) change their valuations modulo \(m\); all others are preserved. In particular for \(m=2\) one can retain every factorial parity when \(U\) is a square, and otherwise change exactly one small-prime parity. The necessity of \(U\) being an \(m\)-th power for *every* valuation class to be unchanged follows from \(C\) itself then being an \(m\)-th power. This is a sharp local obstruction to retaining the full exponent-class inventory, and the exact radical and the small-factor support are always retained. The normalization is not asserted to remain squarefree in this exponent-class version.

In fact the barrier is paired: retaining the same correction J, choose another representative E' whose m-th power modulo p differs from U/J (possible for p>m+1). The nearby divisor n!/(J(E')^m) then has no p-contact at all, while the construction above has exact depth two. Both normalized factorials have identical radical, identical valuations modulo m at every prime, all top valuations unchanged, and log-height perturbation O(log n). Thus these coarse data cannot even distinguish first-power avoidance from exact square contact uniformly over the nearby class.

## Scope

Earlier moving-divisor residue/depth results in [factorial-inverse-pair-all-depth-divisor.md](factorial-inverse-pair-all-depth-divisor.md) and [factorial-tiny-squarefree-lifted-residual.md](factorial-tiny-squarefree-lifted-residual.md) cover narrower height ranges with stronger arbitrary-depth variants. The present exact depth-two gain is the entire fixed subquadratic exterior range, logarithmic divisor height, squarefree normalization, exact retention of top valuations, and avoidance of any polynomially bounded support. The normalization \(C\) moves with \(n,p,c\); no assertion is made for \(C=1\). This rules out arguments relying only on the displayed coarse inventories uniformly over this broader nearby-factorial class, not the original exact factorial. Neither fixed-shift case of Erdős #1102 is closed.
