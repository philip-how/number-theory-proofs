# Many prescribed prime-power valuations in a fixed shifted power

*AI-assisted proof note, December 2026. Uses the checked Dedekind ERH input through the [ordinary-prime intersection theorem](dyadic-eventual-squarefreeness-grh.md). No priority claim.*

Fix a positive integer \(c\), a positive integer \(B\), and \(0<\rho<1\). For every sufficiently large \(X\), let \(k=\lfloor b\log X/\log\log X\rfloor\), with \(b>0\) sufficiently small in terms of these fixed parameters. For any list \(a_1,\ldots,a_k\in\{1,\ldots,B\}\), there are distinct odd ordinary primes \(p_1,\ldots,p_k\) and one arithmetic progression on which
\[
 v_{p_i}(2^n+c)=a_i\qquad(1\le i\le k).
\]
Its modulus is at most \(X^\rho\). In particular every interval of \(X\) consecutive positive exponents contains \(\gg X^{1-\rho}\) rows realizing the same prescription at the same primes. The conclusion includes exact valuation two at all the selected primes. This is not an upper bound on the maximum count in a single row, and does not prove squarefree infinitude.

The key is a compatibility lemma for **arbitrary** first-depth residues on a positive-density family of primes. It makes no independence assumption about discrete logarithms.

## 1. Smooth-part windows

Let \(\mathcal P\) be any prime set of positive lower relative natural density. By the prime number theorem, choose constants \(a,\delta>0\) so that for all large \(Y\), at least \(4\delta\,\pi(Y)\) members of \(\mathcal P\) lie in \([aY,Y]\). We show that after dropping at most \(\delta\pi(Y)\) primes of the entire interval \([2,Y]\), every remaining prime \(p\le Y\) has
\[
 \prod_{\ell\le T}\ell^{v_\ell(p-1)}\le T^\eta
\]
for at least one from a fixed number of thresholds \(T=Y^\tau\) with positive fixed exponents \(\tau<1/4\). Here fix \(0<\eta<1/4\).

Use [Kevin Ford's shifted-prime Kubilius theorem, Theorem 1](https://arxiv.org/html/2408.03803v4#Thmtheorem1), with shift \(-1\). Use the unconditional smooth-modulus input \(Z(1/2+1/42)\) of [Maynard, Corollary 1.2](https://arxiv.org/abs/2006.06572), as in Ford's proof. At primes \(\ell\le Y^\kappa\), the joint valuation distribution of \(p-1\) for uniform primes \(p\le Y\) is within
\[
 O\big(\exp(-C\kappa^{-1}\log(1/\kappa))+(\log Y)^{-1}\big)
\]
in total variation of independent \(V_\ell\) with \(\Pr(V_\ell\ge j)=1/\phi(\ell^j)\) for \(j\ge1\); \(C>0\) is fixed. Choose the fixed \(\kappa<1/4\) sufficiently small that the error is less than \(\delta/4\).

Let \(U_j=Y^{\kappa/D^{J-j}}\), \(0\le j\le J\), where \(D\ge2\) and \(J\) are large fixed integers. In the model, vacancies (no positive \(V_\ell\)) in the disjoint bands \((U_{j-1},U_j]\), \(1\le j\le J\), are independent, each of probability \((1+o(1))/D\) by Mertens' theorem. If a band is vacant, the log smooth part up to \(U_j\) equals the sum \(\sum_{\ell\le U_{j-1}} V_\ell\log\ell\), which is independent of the vacancy and has expectation \((1+o(1))\log U_{j-1}\). The expectation follows from \(\mathbb E V_\ell=\ell/(\ell-1)^2\) and the prime number theorem. The probability that the band is vacant but the log smooth part exceeds \(\eta\log U_j\) is at most \((1+o(1))/(\eta D^2)\) by Markov. Choose \(J=\lceil 4D\log(16/\delta)\rceil\), so that the probability of no vacancy is less than \(\delta/4\) for large \(Y\); then choose \(D\) large enough that the union of bad vacancies has probability less than \(\delta/4\). The total variation transfer proves the assertion. The choice of the constants is consistent since the total variation estimate governs the full vector and does not depend on the number or positions of the bands.

By pigeonhole, for every large \(Y\) one threshold \(T\) therefore works for \(\gg Y/\log Y\) primes of \(\mathcal P\) in \([aY,Y]\).

## 2. Arbitrary first-depth phases can be made compatible

Assign to each of these primes any modulus \(d_p\mid p-1\) and any residue \(r_p\bmod d_p\). Write \(s_p\) for the \(T\)-smooth part of \(d_p\). Choose an integer uniformly modulo the least common multiple of the \(s_p\). By expectation there is a class agreeing with \(r_p\bmod s_p\) for at least \(\gg Y/(T^\eta\log Y)\) of the primes, as \(s_p\le T^\eta\).

On that pool, join two distinct primes if their \(d_p\)'s share a prime factor above \(T\), or if one of the selected primes divides the other's \(d_p\). For the first kind of edge with common divisor \(\ell\le\sqrt Y\), Brun–Titchmarsh gives \(O(Y/(\ell\log Y))\) ambient primes \(p\le Y\) with \(p\equiv1\bmod\ell\). The sum of squared bounds over \(\ell>T\) is \(O(Y^2/(T\log^2Y))\). For \(\ell>\sqrt Y\), each \(p-1\) has at most one such factor, and each factor is shared by at most \(\sqrt Y\) candidate primes (even counting integers). This gives \(O(Y^{3/2}/\log Y)\) edges. The cross-divisibility edges have bounded maximum degree: for a fixed \(p\ge aY\) its outgoing neighbors have the form \(q=hp+1\) with \(h\le 1/a\), and for a fixed \(q\) there is at most one divisor \(p\ge aY\) of \(q-1\) for large \(Y\). Since \(T\le Y^\kappa\) with \(\kappa<1/4\), the whole graph has \(O(Y^2/(T\log^2 Y))\) edges.

The elementary independent-set bound \(V^2/(V+2E)\) for \(V\) vertices and \(E\) edges now yields \(\gg T^{1-2\eta}\) mutually nonadjacent vertices. (For instance use random ordering and retain vertices preceding all their neighbors.) As \(T\) is bounded below by a fixed positive power of \(Y\), this pool has size at least \(Y^\theta\) for some fixed \(\theta>0\) and all large \(Y\). By construction the residues \(r_p\bmod d_p\) are compatible: their small parts agree with a single class and their large parts are pairwise coprime. Also each selected prime is coprime to every selected modulus. This proves the compatibility lemma without any hypotheses about the phases.

## 3. Exact local depths and the uniform index bound

For the original problem take \(\mathcal P\) to be the positive-lower-density set of ordinary primes with \(-c\in\langle 2\bmod p\rangle\); omit primes dividing \(2c\). Use \(d_p=\operatorname{ord}_p(2)\) and the unique first-depth residue \(r_p\bmod d_p\). On a common progression \(n=n_0+Lt\) with \(L\) the least common multiple of the selected \(d_p\), \(2^L\) has principal-unit depth one at each selected prime (ordinariness and \(p\nmid L\)). For valuation exactly \(a_i\), take a class of \(t\bmod p_i^{a_i}\) lifting the unique required class at depth \(a_i\), but not lifting to depth \(a_i+1\). The Chinese remainder theorem imposes these conditions simultaneously. The resulting modulus is \(M=L\prod_i p_i^{a_i}\) and satisfies \(\log M\le (B+1)k\log Y\).

For the desired \(X\), choose \(Y=(\log X)^{2/\theta}\), and retain only the requested \(k\) of the available \(Y^\theta\) vertices. Taking \(b\) sufficiently small gives \(\log M\le \rho\log X\), proving the interval statement. In terms of the number \(k\) prescribed, one can equivalently choose primes all polynomially bounded in \(k\), with a period \(\exp(O_{c,B}(k\log k))\). This period scale is optimal in order of magnitude: a progression holding exact valuations at distinct ordinary primes must have period divisible by \(\prod_i p_i^{a_i}\), because otherwise a required first-depth class is missed or some deeper lift is visited. The same argument works for any fixed affine form \(A2^n+C\) with \(AC\ne0\), using the signed rational subgroup version of the ordinary-prime intersection theorem.


## Uniformity in the shift

For each fixed \(A_0>0\), the same conclusion holds uniformly for all positive integers \(c\le\exp((\log X)^{A_0})\), with \(b\) depending only on \(A_0,B,\rho\). Indeed, [the uniform prime count in §5](dyadic-eventual-squarefreeness-grh.md#5-a-recurrent-prime-bounded-in-terms-of-the-shift) gives an absolute positive-density lower bound in \([aY,Y]\) once \(Y\gg\log^2(2c)\). The compatibility proof only requires the corresponding single-scale lower bound with absolute \(a,\delta\), so \(\theta\) can be chosen independently of \(c\). Take \(Y=(\log X)^K\) with fixed \(K>\max(2/\theta,2A_0)\) and choose \(b\) smaller in the bound \((B+1)k\log Y\). This gives the same uniform period and interval count.


## Unconditional result for almost every shift on short shift intervals

For fixed \(B\), \(0<\rho<1\), and any fixed \(A_1>0\), there are constants \(K,b>0\) with the following unconditional conclusion. For each sufficiently large \(X\) and every interval of \(Z\ge(\log X)^{2K}\) consecutive integer shifts \(c\), all but \(O(Z(\log X)^{-A_1})\) shifts satisfy the theorem of this note with \(k=\lfloor b\log X/\log\log X\rfloor\) and modulus at most \(X^\rho\). Here all positive exponent intervals and all prescribed lists of length \(k\) are permitted for each good shift. In contrast to the fixed-shift statement, this uses no Dedekind ERH result.

Start with an ordinary pool in \([aQ,Q]\) of cardinality \(\gg Q/\log Q\), via the [unconditional determinant bound](non-wieferich-density-asymmetric.md). Discard primes for which \(d_p=\operatorname{ord}_p(2)\le \sqrt Q/\log Q\): these divide the product of \(2^j-1\) for \(j\le\sqrt Q/\log Q\), whose logarithm is \(O(Q/\log^2Q)\), so their count in this interval is \(O(Q/\log^3Q)\). Apply §1 to the remaining pool at size \(Q\) (it requires only the single-scale cardinality lower bound). Choose a successful smooth-part threshold \(T\) and then a single dyadic order band \(D\le d_p<2D\). The pool left has \(\gg Q/\log^2Q\) primes, \(D\gg\sqrt Q/\log Q\), \(T\ge Q^{\tau_0}\) for a fixed \(\tau_0>0\), and \(T\le Q^\kappa\). Form the graph of §2 before imposing any particular offset \(c\); its edges number \(O(Q^2/(T\log^2Q))\).

For each shift, retain precisely its eligible vertices, those with \(-c\bmod p\in\langle2\bmod p\rangle\). The mean count on a complete set of residues is \(\mu=\sum_p d_p/p\gg D/\log^2Q\). Apply the dual additive large sieve to the centered indicators, as in [the recurrence proof](dyadic-recurring-squares-most-shifts.md#2-counting-shifts-with-the-large-sieve): the frequencies with denominators \(p\le Q\) are distinct and \(Q^{-2}\)-spaced, and the squared norm of the coefficients is at most \(\mu\). For \(Z\ge Q^2\), at most \(O(Z/\mu)\) shifts have fewer than \(\mu/2\) eligible vertices.

For any two distinct primes the eligibility events have exactly product density over a full period \(pq\) in \(c\). Since \(Z\ge pq\), their intersection on the given interval of shifts has relative size at most twice that product, regardless of the offset. Thus the mean number of eligible edges is at most
\[
 O\left((D/Q)^2\frac{Q^2}{T\log^2Q}\right)
 =O(D^2/(T\log^2Q)).
\]
For all but \(O(ZQ^{-\gamma})\) shifts, there are at most \(O(Q^\gamma D^2/(T\log^2Q))\) such edges, by Markov, for any small fixed \(\gamma>0\). On a shift satisfying both bounds, choose the smooth-part congruence class for its compatible first-depth residues by the same averaging as §2. At least \(\gg D/(T^\eta\log^2Q)\) vertices survive, with no added edges. The independent-set bound now gives a pool of size at least a constant times
\[
 \min\left(\frac{D}{T^\eta\log^2Q},
             \frac{T^{1-2\eta}}{Q^\gamma\log^2Q}\right).
\]
Choose \(\gamma<\tau_0(1-2\eta)/2\); this minimum exceeds \(Q^{\theta_1}\) for some fixed \(\theta_1>0\) and all large \(Q\). The same exact-depth lifting works for all prescribed lists using these vertices. Set \(Q=(\log X)^K\) with \(K\) sufficiently large that this pool exceeds \((\log X)^2\) and the exceptional proportion \(O(\mu^{-1}+Q^{-\gamma})\) is \(O((\log X)^{-A_1})\). Taking \(b\) small in \(\log M\le(B+1)k\log Q\) gives the uniform period assertion. No phase distribution in \(p\) or \(c\) beyond the elementary complete-period eligibility densities is used.


The unconditional statement can also be made simultaneous over **all** initial exponent progressions \(n=n_0+Lj\) with \(1\le L\le(\log X)^{A_2}\), for any fixed \(A_2>0\). The exceptional proportion can still be \(O((\log X)^{-A_1})\), by increasing \(K\) and reducing \(b\). In each progression the same count \(\gg X^{1-\rho}\) of realizing exponents holds in every interval of \(X\) consecutive positive exponents.

Indeed, fix \(L,n_0\) and choose \(K>A_2\) so that no ambient prime \(p\asymp Q\) divides \(L\). In the dyadic order band above, thin further to a single value \(g=\gcd(d_p,L)\); there are at most \(\tau(L)=Q^{o(1)}\) values. The relevant base for the index \(j\) is \(2^L\), of ordinary depth at each retained prime and of order \(d'_p=d_p/g\). The eligibility coset in \(c\) is \(-c\bmod p\in2^{n_0}\langle2^L\bmod p\rangle\), so its size is \(d'_p\asymp D/g\). The loss from thinning is only \(Q^{o(1)}\) in the vertex estimates. The graph can use the original orders as before, since the modified orders divide them; the edge mean now involves \((D/(gQ))^2\). Taking \(K\) large relative to \(A_2\) ensures \(D/g\gg Q^{0.45}\), say. The same Markov and large-sieve argument still gives a polynomial compatible pool and a power-saving exceptional fraction in \(Q\), uniformly in the initial progression. There are \(O((\log X)^{2A_2})\) initial progressions to check, so take \(K\) larger to absorb the union bound. Finally choose the exact-depth modulus in \(j\) at most \(X^{\rho/2}\). Then the modulus in the exponent \(n\) is \(L\) times that modulus, at most \(X^\rho\) for all large \(X\). This proves the assertion in the original exponent variable.
