# Radical mass and extremal factoradic prefixes of actual shifted-factorial cofactors

*AI-assisted proof note using the [independently checked rational abc theorem](https://math.mit.edu/~drew/abc/). These are restrictions on actual integer prefixes of a genuine repeated-prime cofactor, not a proof that any fixed shifted factorial is squarefree infinitely often.*

Fix \(c\in\mathbb Z\setminus\{0\}\), let \(P>1\) be an integer divisor of \(n!+c\) with all prime factors exceeding \(n\), and let \(m=(n!+c)/P\). For an integer \(j\le n\) put \(F=j!\), and consider the canonical residue and its complement
\[
 R_j=m\bmod F\ \in [0,F),\qquad S_j=F-R_j .
\]
Here and below we omit the finitely small indices with \(F\le2|c|\). Then \(0<R_j,S_j<F\), and there is \(1\le k_j<P\) such that
\[
 P R_j=k_j F+c,\qquad P S_j=(P-k_j)F-c,\qquad
                  (R_j,F),(S_j,F)\mid |c|.                          \tag{1}
\]
The range and gcd follow directly from reduction of the owner equation and \((P,F)=1\). In particular \(P\) coprime to \(k_j\) as in the earlier [digit theorem](factorial-cofactor-digit-complexity.md).

## 1. Extremal prefixes and their radicals at the natural cutoff

Write \(f=\log F,\ b=\log P,\ \rho=\log\operatorname{rad}(P)\), and \(\theta(j)=\sum_{q\le j}\log q\) over primes. For every fixed \(\epsilon>0\) and all sufficiently large indices, both choices \(X=R_j,S_j\) satisfy
\[
 \begin{split}
 \log\operatorname{rad}(X)&\ge(1-\epsilon) f-\rho-\epsilon b-\theta(j)-O_{c,\epsilon}(1),\\
 (1+\epsilon)\log X&\ge f-\rho-\epsilon b-\theta(j)-O_{c,\epsilon}(1).
 \end{split}                                                       \tag{2}
\]
For an integer \(e\ge2\), let \(D_e(X)\) be the \(e\)-power-free part of \(X\), the positive integer with each prime exponent \(v_q(X)\bmod e\). At fixed \(e\), the more precise trade-off is
\[
 (e-1)\log D_e(X)+(1+e\epsilon)\log X
        \ge e f-e\rho-e\epsilon b-e\theta(j)-O_{c,e,\epsilon}(1).     \tag{3}
\]
All these inequalities are uniform in the actual \(P\) and prefix.

To prove them write \(PX=F u\pm c\) with \(u=k_j\) or \(P-k_j\). The primitive additive triple obtained by removing the gcd (which divides \(|c|\)), and the rational abc inequality give
\[
 (1-\epsilon)(f+\log u)
 \le\theta(j)+\rho+\log\operatorname{rad}(X)
                         +\log\operatorname{rad}(u)+O_{c,\epsilon}(1).
\]
Since \(\log\operatorname{rad}(u)\le\log u\) and \(u<P\), the first bound in (2) follows. Also \(\log u=b+\log X-f+O_c(1)\), by the displayed equation and \(PX>|c|\). Substituting this estimate yields
\[
             \log\operatorname{rad}(X)+\epsilon\log X
                       \ge f-\rho-\epsilon b-\theta(j)-O_{c,\epsilon}(1).  \tag{4}
\]
Using \(\operatorname{rad}(X)\le X\) gives the second bound. The elementary inequality
\(\operatorname{rad}(X)^e\le X D_e(X)^{e-1}\) follows prime by prime, and applied to (4) gives (3). No restriction on the size of \(P\) was used in these inequalities.

There are symmetric bounds on the owner's own residues. Whenever \(F\le P\), write \(B_j=P\bmod F\) and \(C_j=F-B_j\). Both are positive and relatively prime to \(F\), because \(P\) is rough. With \(q=\lfloor P/F\rfloor\ge1\), the two relevant common divisors are \(g=\gcd(P,q)\) and \(\gcd(P,q+1)\), respectively, since \(P\) and \(F\) are coprime. Divide each equation by its gcd \(g\) to obtain a primitive triple. Here \(q,q+1\le 2P/F\). Applying the same abc inequality gives
\[
 \log\operatorname{rad}(Y)\ge f-\rho-\epsilon b-\theta(j)-O_\epsilon(1),
                    \qquad Y=B_j,C_j.                              \tag{5}
\]
Indeed the primitive height is \(b-\log g\), the radical of \(P/g\) is at most \(\operatorname{rad}(P)\), and the other factorial term contributes at most \(\theta(j)+b-f-\log g+O(1)\) to the log radical. On rearrangement the surviving \(+\epsilon\log g\) on the lower-bound side is nonnegative, and \(\operatorname{rad}(Y/g)\le\operatorname{rad}(Y)\). This proves (5) even when the original split has a nontrivial gcd. The \(e\)-power-free inequality above gives
\[
       (e-1)\log D_e(Y)+\log Y
                 \ge e f-e\rho-e\epsilon b-e\theta(j)-O_e(1) ,
\]
with constants also depending on \(\epsilon\).

These are most striking at the **natural factorial cutoff** \(j\) maximal with \(j!\le P\). For an actual powerful divisor \(P\) (all prime exponents at least two), the [abc radical deficit for \(n!+c\)](factorial-radical-deficit-checked-abc.md) gives \(\log P=o(\log(n!))\); hence this cutoff lies below \(n\) on late rows. It tends to infinity because \(P>n\). Since \(f=b+O(\log j)=(1-o(1))b\) and \(\theta(j)=o(b)\), equations (2) and (5) show that **all four** \(X=R_j,S_j,B_j,C_j\) obey
\[
                   \log\operatorname{rad}(X)\ge b-\rho-o(b).
\]
In particular when \(P=p^e\) with fixed \(e\ge2\), each of these four residues has size and radical at least \(P^{1-1/e-o(1)}=p^{e-1-o(1)}\). At square depth this lower bound is \(p^{1-o(1)}\). It applies at polynomial as well as larger owner sizes. For the actual inverse residues \(B_jR_j\equiv c\bmod j!\), it rules out proximity of either inverse to either endpoint below this power. Moreover (3) and (5) give, at \(P=p^e\),
\[
                 D_e(X)^{e-1}X\ge P^{e-1-o(1)}
\]
for all four. A residue near the minimum possible height \(P^{1-1/e+o(1)}\) must itself have \(e\)-power-free part at least \(P^{1-1/e-o(1)}\). In particular a perfect \(e\)-th-power residue must have size \(P^{e-1-o(1)}\), if possible at all.

There is a further direct consequence at this cutoff. For any integer \(X\), its log mass from valuation-one primes is at least \(2\log\operatorname{rad}(X)-\log X\), by checking each prime exponent. Thus for \(P=p^e\), each of the four residues has valuation-one mass at least
\[
                  (1-2/e-o(1))\log P .
\]
In particular if \(e\ge3\), none of them is powerful (all prime exponents at least two), and they have a positive factorial-scale simple-prime mass. For \(e=2\), none is even 3-full: such an integer would have \(\operatorname{rad}(X)\le X^{1/3}\le P^{1/3}\), contradicting the radical lower bound \(P^{1/2-o(1)}\). In particular none is a perfect power of exponent at least three, even if the exponent varies. At square depth, if a residue has \(\log X\le(1-\delta)\log P\) for a fixed \(\delta>0\), its valuation-one mass is at least \((\delta-o(1))\log P\). These statements refer to the early-cutoff residues, not the whole cofactor or the whole shifted factorial.

A related explicit early-digit consequence is that in the canonical factoradic expansion of \(m\), both a nonzero digit and a nonmaximal digit occur below \(j\) at positions at least \((1-1/e-o(1))j\) when \(P=p^e\) at the natural cutoff. If the highest nonzero digit of \(R_j\) were at index \(u\), then \(R_j<(u+1)!\); the cutoff lower bound and Stirling force this \(u\). For the complement, use the digits \(i-d_i\) of \(j!-1-R_j=S_j-1\), which has size \(P^{1-1/e-o(1)}\) as well. More generally when \(\log(j!)=(a+o(1))\log P\) for fixed \(a>1/e\) at \(j\le n\), (2) gives \(R_j,S_j\ge P^{a-1/e-o(1)}\), so their runs of terminal zeros or terminal maximal digits have length at most \((1/(ae)+o(1))j\).

These statements use square or high-power ownership in the crucial cost \(\rho=b/e\). They are not exclusions of residues whose size is generic in the factorial interval.

## 2. Nearly full radical and private simple-prime mass deep in the expansion

Suppose \(P\) is any actual powerful divisor as above. Since \(\log P=o(\log(n!))\), for every fixed \(\alpha>0\), (2) gives
\[
 \log\operatorname{rad}(R_j),\ \log\operatorname{rad}(S_j)
       \ge (1-o(1))\log(j!) \quad(\alpha n\le j\le n)
\]
uniformly in the divisor and row. Both residues are at most \(j!\). Consequently their log radical deficits are \(o(\log(j!))\), and the log mass from primes of exponent exactly one in each is \((1-o(1))\log(j!)\): the total log weight at exponents at least two is at most twice the deficit, as \(v/(v-1)\le2\) when \(v\ge2\). In particular the parity kernel of each is \((j!)^{1-o(1)}\). These conclusions also hold for arbitrary rough divisors with \(\log P=o(\log(n!))\). They are statements about the integer prefixes and complements, not simply the whole cofactor.

There is an elementary cross-prefix gcd bound. For \(j\le k\), any distinct values \(X_j\in\{R_j,S_j\}\) and \(X_k\in\{R_k,S_k\}\) obey
\[
            \gcd(X_j,X_k)\le 2|c|\, k!/j!.                         \tag{6}
\]
Indeed, for the same-sign types their nonzero difference is divisible by \(j!\), and for opposite-sign types their positive sum is divisible by \(j!\), by the nested congruences (1). Either quantity has absolute value at most \(2k!\). The gcd's common divisor with \(j!\) divides \(|c|\) by (1), so its remaining quotient divides that difference or sum divided by \(j!\). Opposite-sign values cannot be equal for late indices, because equality would imply \(j!\mid2c\). Duplicated same-sign values, when present, are counted only once.

As a consequence, **all distinct prefix and complement values** for \(\alpha n\le j\le n\) have distinct squareclasses for late \(n\). If a common squarefree part \(D\) existed for distinct \(X_j,X_k\) with \(j\le k\), and \(\log(k!)\ge(3/2)\log(j!)\), the parity mass lower bound for \(X_k\) would already give \(D>j!\ge X_j\). Otherwise (6) gives \(\log D\le\tfrac12\log(j!)+O_c(1)\), contradicting the parity mass bound for \(X_j\). This covers arbitrary index ratios in the fixed proportional range.

More quantitatively, in any interval of \(h=o(\sqrt n)\) such indices, each distinct prefix or complement value has a product of **private valuation-one primes** of logarithmic weight at least \((1-o(1))\log(j!)\), where private is relative to the other distinct values in this same interval. To prove this remove all primes at most \(n\) (log mass \(O(n)\)); then remove any prime dividing another label. Bound the latter weight at each value by the sum of the pairwise gcd logarithms in (6). There are at most \(2h\) labels and each such log is \(O(h\log n+1)\), so the cost is \(O(h^2\log n)=o(\log(j!))\). Each remaining private prime is above \(n\) and appears exactly once in its associated value; by the prime number theorem some private prime is at least \((1-o(1))j\log j\). The squareclasses of all these values are linearly independent over \(\mathbb F_2\), as any nonempty squareclass product contains a prime private to one participating label. If \(P\le n^K\) with \(K\) fixed, each stretch of equal prefixes or complements has length \(O_K(1)\) in this range: a constant run would force \(F_{\rm last}/P\ll F_{\rm first}\) by (1). Hence the number of distinct values and this local squareclass rank are \(\gg_K h\).

## 3. Distinct-prime matching on a proportional interval

This stronger matching assertion allows a full proportional range of prefix positions rather than a window of size \(o(\sqrt n)\). Let \(\phi=(1+\sqrt5)/2\). Fix \(1<U<\phi\), \(0<\mu<(\phi-U)/(\phi-1)\), and take any interval \(X\le j\le UX\) within \([\alpha n,n]\). There is an assignment of a distinct simple prime greater than \(\mu X\log X\) to **every distinct prefix and complement value** in this interval.

Choose one representative index for each distinct value, and put \(T=X\log X,\ z_j=\log(j!)-\mu T\). Form the graph joining a value to each of its valuation-one primes \(q>\mu T\); weight such an edge by \(\log q/z_j\). Each row has total weight \(1-o(1)\) or more, uniformly by Section 2 and the prime number theorem. For large \(n\) these candidates exceed \(n\). A prime cannot occur at two different labels with the same index, since their sum is \(j!\); and by (6) when it occurs at two different indices, their \(z_j\) coordinates differ by at least \(\log q-O_c(1)\).

Let a nonprivate prime \(q\) touch \(k\ge2\) labels and \(w=\log q\), \(w'=w-\log(2|c|)>0\). Its hit coordinates lie between \(A=(1-\mu+o(1))T\) and \(B=(U-\mu+o(1))T\) and are spaced at least \(w'\). In particular \(w'\le(B-A)/(k-1)\). Its total column weight is at most
\[
 (1+o(1))\sum_{i=0}^{k-1}\frac{w'}{A+iw'}
 \ \le (1+o(1))\,\frac{B-A}{k-1}
       \sum_{i=0}^{k-1}\frac1{A+i(B-A)/(k-1)} .
\]
The first error is uniform since \(q>\mu T\to\infty\), and the inequality uses monotonicity of \(v/(A+iv)\) in \(v\). By convexity of \(1/x\), each summand is bounded by the chord between the endpoint values. Summing those chords and using \(k/(2(k-1))\le1\) gives the uniform capacity bound
\[
 (1+o(1))(B-A)(1/A+1/B)
 =\rho_0-1/\rho_0+o(1),\qquad
 \rho_0=(U-\mu)/(1-\mu)<\phi .
\]
This is strictly less than one. Assign a private candidate prime to each row that has one; these assignments are distinct and do not touch remaining rows. In the graph on the remaining rows, every row has weight at least \(1-o(1)\), while every column has weight bounded by a uniform constant below one. Consequently every subset of rows has at least as many neighboring primes as rows. Hall's theorem gives the claimed assignment.

This exact-once matching is about distinct integer residues within one genuine cofactor's expansion. Their assigned primes need not divide the full cofactor, and the results do not force any unrestricted owner to disappear.
