# Bounded-rank order defects modulo an actual factorial

*AI-assisted proof note, 22 December 2026. Independent AI mathematical audit passed; no independent human review or priority claim. This is an unconditional restriction on genuine factorial square divisors, not a proof of fixed-shift squarefree infinitude.*

The modulus in this note is the factorial itself, not an exterior prime square. For a fixed nonzero integer \(c\), let
\[
 M_n=n!/|c| \qquad (n\text{ sufficiently large}).
\]
The normalized cofactor of an actual exterior power divisor \(u^e\mid n!+c\), where every prime factor of \(u\) exceeds \(n\), is
\[
 Q=(n!+c)/(|c|u^e)=(M_n+\operatorname{sgn}c)/u^e.
\]
We prove that except on \(O_\delta(X^{2/3})\) rows \(X\le n\le 2X\), **every** such cofactor with \(\log u\le K X^\beta\log X\) has multiplicative order modulo \(M_n\) at least
\[
 \frac{M_n^{\,1-\beta-\delta}}{2e},
 \qquad 0\le\beta<1,\quad 0<\delta<1-\beta.
 \tag{1}
\]
This holds for composite exterior divisors and all powers, not just prime squares. The key fact is that all small-height positive rational numbers with markedly deficient factorial order lie in a rational vector space of bounded multiplicative rank. Deleting a bounded number of primes eliminates *all* such directions at once.

Throughout, \(X\) is an integer tending to infinity, \(c,K,\beta,\delta\) are fixed, \(K>0\), and \(\log H(U)\) is the logarithm of the maximum of the positive numerator and denominator of a reduced positive rational \(U\). A rational unit modulo an integer means both numerator and denominator are invertible modulo that integer. For all sufficiently large \(n\), every prime at most \(n\) divides \(M_n\).

## 1. Bounded-rank exceptional directions

Let \(\mathcal E_X\) be the positive rational numbers \(U\) satisfying \(\log H(U)\le K X^\beta\log X\) such that for **some** \(n\in[X,2X]\) they are units modulo \(M_n\) and
\[
 \log\operatorname{ord}_{M_n}(U)<(1-\beta-\delta)\log M_n.
 \tag{2}
\]
Identify a positive rational with its vector of prime valuations in the direct sum of copies of \(\mathbb Q\), over all primes. The rational vector space \(E_X\) spanned by \(\mathcal E_X\) has
\[
 \boxed{\dim E_X\le \lceil 13/\delta^2\rceil}
 \tag{3}
\]
for all sufficiently large \(X\). Only nontrivial \(U\) need be considered; \(1\) is the zero vector.

Write \(a_q(n)=v_q(M_n)\), and for odd \(q\le n\) let \(e_q(U)=v_q(U^{q-1}-1)\) (using the rational valuation). The usual lifting-the-exponent calculation at an odd prime gives
\[
 v_q(\operatorname{ord}_{q^{a_q(n)}} U)
   =\max(0,a_q(n)-e_q(U)).
\]
Indeed the order modulo \(q\) divides \(q-1\), so replacing that order by \(q-1\) does not change the first positive \(q\)-adic valuation. The global order is a multiple of the prime-power order. Consequently for any \(Y\le X\),
\[
 \log\operatorname{ord}_{M_n}(U)
 \ge \sum_{3\le q\le Y}(a_q(n)-\min(a_q(n),e_q(U)))\log q,
 \tag{4}
\]
where sums over \(q\) are over primes.

Take \(Y=X^{1-\beta-\delta/2}\) and \(k=\lceil X^{\beta+\delta/3}\rceil\). Uniformly on \(X\le n\le 2X\),
\[
 \sum_{3\le q\le Y}a_q(n)\log q
  =(1-\beta-\delta/2+o(1))\log M_n.
 \tag{5}
\]
For this elementary factorial mass estimate, use \(v_q(n!)=n/(q-1)+O(\log n/\log q)\) and the standard prime sum \(\sum_{q\le Y}\log q/(q-1)=\log Y+O(1)\). The summed floor errors are \(O(Y\log n)=o(n\log n)\); the omitted prime 2 contributes \(O(n)\), and removing fixed \(|c|\) changes the log mass by \(O_c(1)\). Stirling completes (5).

For an exceptional \(U\) at its witnessing \(n\), (2), (4), (5) imply a deficit of at least \((\delta/2-o(1))\log M_n\) in this small-prime mass. Primes with \(e_q(U)<k\) contribute at most
\[
 k\sum_{q\le Y}\log q=O(X^{1-\delta/6})=o(X\log X).
\]
We have therefore proved, with errors uniform over the entire height range,
\[
 \sum_{\substack{3\le q\le Y\\ e_q(U)\ge k}} a_q(2X)\log q
 \ge (\delta/2-o(1))X\log X.
 \tag{6}
\]

For any fixed odd \(q\le Y\), at most \(r-1=\lfloor3/\delta\rfloor\) members of a multiplicatively independent list of these rationals can satisfy \(e_q(U)\ge k\). Otherwise take \(r\) such independent numbers \(U_1,\ldots,U_r\) and put
\[
 T=\left\lfloor \frac{k\log q}{4rK X^\beta\log X}\right\rfloor
 \ \ge X^{\delta/3-o(1)}.
\]
Consider the \((T+1)^r\) distinct rational products \(\prod_i U_i^{j_i}\), \(0\le j_i\le T\). Each reduced numerator and denominator is at most \(q^{k/4}\). Two distinct products cannot coincide modulo \(q^k\): their nonzero cross-difference has absolute value less than \(q^k\). Every product is a \((q-1)\)-st root of unity modulo \(q^k\), and there are only \(q-1\) such roots. But \((T+1)^r>X\ge q\) for large \(X\), a contradiction.

Now let \(s\) be the size of any independent list from \(\mathcal E_X\setminus\{1\}\). Sum (6) over this list and interchange the finite sums. The local bound just proved shows
\[
 s(\delta/2-o(1))X\log X
 \le (r-1)\sum_{3\le q\le Y}a_q(2X)\log q
 \le (r-1)(2+o(1))X\log X.
\]
In particular \(s\le12/\delta^2+o(1)\), which gives (3). Independence of the original rational numbers is essential in the monomial counting step; there is no claim of independence of their modular images outside the specified box.

## 2. A single bounded exceptional prime set

Choose a basis of \(E_X\), written in prime valuation coordinates. A nonsingular maximal row minor of its coordinate matrix selects a set of primes \(\mathcal T_X\) of size at most \(\dim E_X\) such that restriction to those coordinates is injective on \(E_X\). This elementary projection gives a strong uniform consequence:
\[
 \begin{gathered}
 U\ne1,\quad \log H(U)\le KX^\beta\log X,\quad
 U\text{ a unit modulo }M_n,\quad X\le n\le 2X,\\
 v_p(U)=0\quad(p\in\mathcal T_X)
 \quad\Longrightarrow\quad
 \log\operatorname{ord}_{M_n}(U)\ge(1-\beta-\delta)\log M_n.
 \tag{7}
 \end{gathered}
\]
If it failed, its valuation vector would be in \(E_X\) but project to zero. This is stronger than bounding the union of prime supports of exceptional rationals, which need not have bounded size. In particular it handles products, ratios and composite bases as well as prime bases.

There is also a deterministic, weaker bound requiring no omitted primes:
\[
 \log\operatorname{ord}_{M_n}(U)\ge
 ((1-\beta)/2-o(1))\log M_n\qquad(U\ne1).
 \tag{8}
\]
Indeed, for reduced \(U=A/B\ne1\), the nonzero integer \(A^{q-1}-B^{q-1}\) gives \(e_q(U)\log q\le(q-1)\log H(U)+\log 2\). Apply (4) through \(Y_0=X^{(1-\beta)/2-\varepsilon}\). The total of the subtracted terms is \(O(X^{\beta}\log X\cdot Y_0^2)=o(X\log X)\), and (5)'s factorial mass computation with this new exponent gives (8), by taking arbitrary fixed \(\varepsilon>0\). This derivation is uniform on the stated height range.

## 3. Actual factorial power divisors and normalized cofactors

For any fixed prime \(p>X\), there are \(O(X^{2/3})\) rows \(n\in[X,2X]\) with \(n<p\) and \(p\mid n!+c\), uniformly in \(p\). To see this, order those rows and choose an integer \(h_0=\lceil X^{1/3}\rceil\). At most \(O(X/h_0)\) consecutive gaps exceed \(h_0\). Each gap of length \(h\le h_0\) starts at a zero modulo \(p\) of
\[
 \prod_{j=1}^{h}(T+j)-1,
\]
because \(n!\equiv(n+h)!\equiv-c\) is a nonzero unit at such a prime for large \(X\). The polynomial is monic of degree \(h\), and the distinct physical starting rows are distinct modulo \(p\). There are at most \(h\) such gaps. Summing in \(h\) gives the bound.

Delete from \([X,2X]\) every row having an exterior prime divisor of \(n!+c\) in \(\mathcal T_X\). The number deleted is \(O(\delta^{-2}X^{2/3})\). This single deletion applies simultaneously to all exterior divisors \(u\) of \(n!+c\), including composite ones. If \(u>1\), \(u^e\mid n!+c\), all its prime factors exceed \(n\), and \(\log u\le KX^\beta\log X\), then \(u\) is an admissible unit in (7) on the retained row.

For large \(n\) the normalized actual cofactor \(Q\) defined at the start is an integer, coprime to \(M_n\), and
\[
 Q\equiv\operatorname{sgn}(c)u^{-e}\pmod{M_n}.
\]
Taking an \(e\)-th power of a group element can reduce its order by at most a factor \(e\); multiplying by \(-1\) can reduce it by at most a factor 2. Thus (7) implies (1). In this application \(e=O_c(X)\), since \(u>n\) and \(u^e\le |n!+c|\); the denominator in (1) has negligible logarithm.

For example, for polynomial-height square owners (\(\beta=0,e=2\)), their actual normalized cofactors have order \(M_n^{1-o(1)}\) on density-one rows, in the precise sense of (1) for every fixed \(\delta>0\). For any fixed subexponential exponent \(\beta<1\), the bound applies to **all** exterior composite owners of that height simultaneously, not merely to primes.

## 4. Joint cofactor directions and every large smooth divisor

The projection also gives a joint version on the *common* actual factorial modulus \(M_X\). Select distinct exterior primes \(p_i\notin\mathcal T_X\) at actual rows \(n_i\in[X,2X]\), with \(p_i>n_i\) and \(p_i^{e_i}\mid n_i!+c\); put \(Q_i=(M_{n_i}+\operatorname{sgn}c)/p_i^{e_i}\). Since \(M_X\mid M_{n_i}\),
\[
 \prod_i Q_i^{h_i}\equiv
 (\operatorname{sgn}c)^{\sum_i h_i}\prod_i p_i^{-e_i h_i}
 \pmod{M_X}.
\]
For any nonzero integer vector of exponents \((h_i)\) such that
\[
 \sum_i |h_i|e_i\log p_i\le K X^\beta\log X,
\]
the positive rational owner product is nontrivial by distinctness of the primes, has the required height and misses \(\mathcal T_X\). Hence the product of these actual normalized cofactors has order at least \(M_X^{1-\beta-\delta}/2\). More generally, distinct rows alone are **not** sufficient; when primes repeat one must require that the resultant owner exponent vector is nonzero. For polynomial-height square owners this handles coefficient vectors with growing total absolute coefficient mass up to a constant times \(X^\beta\). In particular the cofactor products are distinct modulo the common factorial throughout every finite exponent box whose pair differences meet this bound.

One can also transfer the order inequality to every adaptive divisor of the factorial. For \(D\mid M\), the kernel of reduction of units modulo \(M\) to units modulo \(D\) has size at most \(M/D\), because each residue modulo \(D\) has at most \(M/D\) lifts. Therefore
\[
 \log\operatorname{ord}_D(V)\ge
 \log\operatorname{ord}_{M}(V)-\log(M/D)
\]
for every unit \(V\) modulo \(M\). With \(V=Q\) on a retained row, take \(D=\gcd(M_n,Q^j-\sigma)\), \(j\ge1,\ \sigma=\pm1\). Then the order modulo \(D\) is at most \(2j\), giving
\[
 \log D\le(\beta+\delta)\log M_n+\log(4ej).
 \tag{9}
\]
For the joint products above, use \(M=M_X\) and replace the last logarithm by \(\log(4j)\); for rational products the gcd is read using the reduced numerator of \(V^j-\sigma\), whose denominator is a unit. These statements are uniform in \(j\), even for exponentially growing exponents. In particular, for polynomial-height exterior square owners on density-one rows, powers with \(\log j=o(\log M_n)\) cannot have a common factor of logarithmic size comparable to \(\log M_n\) with the smooth factorial backbone after subtracting either sign of one.

### Scope

If a hypothetical fixed-shift square cover of a positive proportion of rows uses only polynomial-height primes, the per-prime contact bound forces \(\gg X^{1/3}\) distinct owner primes. All but a bounded number of prime coordinates can be retained in the joint statement in Section 4. This imposes genuinely large multiplicative orders on their actual normalized cofactors and rules out small-order multiplicative relations with the factorial; it is not a contradiction to the existence of such owners. The proof does not establish a cover or its negation, nor does it exclude an isolated repeated prime of intermediate or larger height. No use of abc, GRH or probabilistic assumptions is made.


## 5. Quantitative optimal order-loss scale for polynomial heights

The bounded exceptional-coordinate theorem allows a fixed small loss in the coefficient of \(\log M_n\). A larger, still negligible exceptional row set permits a much sharper loss. This section replaces the fixed-height exponent condition by \(\log H(U)\le H_X\), where
\[
 1\le H_X\le K X^\beta\log X,\qquad 0\le\beta<1.
\]
Fix an integer \(r>3\), and set
\[
 Y=\min(X,X\log X/H_X),\qquad L_H=\max(0,\log(H_X/\log X)).
\]
For some constant \(C=C_{c,K,\beta,r}\), there is a set of at most \(O_r(Y^{1/r})\) prime coordinates such that every nontrivial positive rational of the specified height missing those coordinates, unit modulo \(M_n\), satisfies simultaneously for \(X\le n\le 2X\)
\[
 \boxed{\log\operatorname{ord}_{M_n}(U)
 \ge \log M_n-nL_H-CX.} \tag{10}
\]
In particular the sharper defect is of order \(X\), not \(X\log X\), for polynomial height.

To prove this, replace the common depth threshold in Section 1 by
\[
 k_q=\left\lceil\frac{4rH_X}{\log q}\right\rceil+1
 \quad (3\le q\le Y).
\]
The mass omitted by restricting (4) to \(q\le Y\) is \(n\log(n/Y)+O_c(n)=nL_H+O_c(X)\). This time the floor errors in the factorial mass estimate are \(O(\pi(Y)\log n)=O_{K,\beta}(X)\), since \(Y\ge K^{-1}X^{1-\beta}\) for large \(X\) (or \(Y=X\)) and \(\log Y\asymp_{\beta}\log X\). For the low valuations \(e_q(U)<k_q\), the total deficit is likewise
\[
 \sum_{q\le Y}k_q\log q
 \le 4rH_X\pi(Y)+2\vartheta(Y)=O_{K,\beta,r}(X).
\]
Indeed if \(H_X\le\log X\) this follows with \(Y=X\); otherwise \(H_XY=X\log X\). Thus an exceptional rational violating (10) with \(C\) sufficiently large must have
\[
 \sum_{\substack{3\le q\le Y\\ e_q(U)\ge k_q}}
 a_q(2X)\log q\ge X.
 \tag{11}
\]

At a fixed such \(q\), suppose \(s\) members of an independent list of exceptional rationals satisfy the high-depth condition. Take all monomials of **exactly** total degree \(r\) in these \(s\) bases, allowing repeated factors. There are \(\binom{s+r-1}{r}\) distinct rationals by independence. Their numerators and denominators are bounded by \(\exp(rH_X)\), so a cross-difference is less than \(q^{k_q}\). Their residues are distinct and are \((q-1)\)-st roots of unity modulo \(q^{k_q}\). Therefore
\[
 \binom{s+r-1}{r}\le q-1,\qquad
 s\le(r!q)^{1/r}.
\]
Sum (11) over an independent list as before. The weighted sum of local bounds has the sharper estimate \(\sum_{q\le Y} O_r(q^{1/r})a_q(2X)\log q\ll_r X\sum_{q\le Y}q^{1/r-1}\log q\ll_r XY^{1/r}\), by partial summation of Chebyshev's bound. Dividing by the required weight \(X\) in (11) gives full rank \(O_r(Y^{1/r})\). Project onto that many prime coordinates as in Section 2. This proves (10), without asserting that the full union of the exceptional supports is small.

Delete the actual factorial rows with an exterior prime divisor in this coordinate set. By the fixed-prime contact argument the total deletion is
\[
 O_{c,K,\beta,r}(X^{2/3}Y^{1/r})
 \ \le O_{c,K,\beta,r}(X^{2/3+1/r})=o(X).
\]
On every retained row, for **every** actual exterior divisor \(u>1\) with \(u^e\mid n!+c\) and \(\log u\le H_X\), composite as well as prime, (10) applies. The sign and powering loss for its normalized cofactor is at most \(\log(2e)=O_c(\log X)\), absorbed in \(O(X)\), so
\[
 \log\operatorname{ord}_{M_n}(Q)\ge
 \log M_n-nL_H-O_{c,K,\beta,r}(X).
 \tag{12}
\]
The identical projection on the common \(M_X\) applies to every nontrivial resultant owner direction of joint actual cofactor monomials in Section 4 of logarithmic owner height at most \(H_X\). The corresponding gcd bound (9) becomes \(\log D\le nL_H+O(X)+\log(2j)\); on the common modulus replace \(n\) by \(X\). The same coefficient control remains essential.

For \(H_X=K X^\beta\log X\), this yields \(\log\operatorname{ord}(Q)\ge(1-\beta)\log M_n-O(X)\); when \(H_X=X^\beta\) with fixed \(\beta>0\), the saving is sharper by \(n\log\log X\). In particular for \(H_X=K\log X\), we obtain
\[
 \boxed{\log\operatorname{ord}_{M_n}(Q)\ge \log M_n-O_{c,K,r}(n)}
\]
simultaneously for every actual exterior power divisor of polynomial height on density-one rows. No restriction to a single prime or to bounded exponent is needed.

**Optimal order of magnitude of the defect for polynomial heights.** For large \(n\), the Carmichael exponent \(\lambda(M_n)\) divides \(M_n\): each prime-power unit exponent divides \(q^{a_q(n)-1}(q-1)\), which divides \(M_n\) because \(q-1\mid M_n\) for all primes \(q\le n\) once the fixed divisor \(c\) is accounted for. For odd primes \(q\in(n/2,n]\) we have \(a_q(n)=1\) and \(q\) does not divide \(s-1\) for any prime \(s\le n\), since that would require \(s=q+1>2\) even. Therefore no such \(q\) divides \(\lambda(M_n)\), and every unit \(V\) modulo \(M_n\) satisfies
\[
 \log M_n-\log\operatorname{ord}_{M_n}(V)
 \ge \sum_{n/2<q\le n}\log q=(1/2+o(1))n.
\]
Thus the \(O(n)\) scale in (12) for polynomial-height owners is best possible in its order of magnitude; no optimal leading constant is claimed. The additional quantitative theorem still does not force wholly squarefree actual factorial rows.


## 6. Arbitrary sublinear logarithmic owner heights

The quantitative method also gives a useful estimate with no fixed power exponent \(\beta<1\). Let \(1\le H_X=o(X)\) and take
\[
 Y=\left\lfloor\min\left(X,(X/H_X)\log(2X/H_X)\right)\right\rfloor.
\]
Then \(Y\to\infty\) and \(H_X\pi(Y)=O(X)\), since for \(t=X/H_X\to\infty\) we have \(\log(t\log(2t))\asymp\log t\); the case \(Y=X\) also gives \(H_X=O(\log X)\). Instead of (10), take exceptional rational units with
\[
 \log\operatorname{ord}_{M_n}(U)<n\log Y-CX.
\]
The factorial mass through \(Y\) equals \(n\log Y+O_c(X)\) uniformly, using the floor-error bound \(O(\pi(Y)\log n)=O(X)\) without needing \(\log Y\asymp\log X\). With precisely the same \(k_q=\lceil4rH_X/\log q\rceil+1\), the low-depth subtraction costs \(O_r(X)\). Each exceptional direction therefore consumes high-depth weight at least \(X\) for suitable fixed \(C\). The weighted multiplicative-rank argument gives rank \(O_r(Y^{1/r})\); projection removes this many prime coordinates, and the same contact bound deletes \(O(X^{2/3}Y^{1/r})=o(X)\) rows for fixed integer \(r>3\).

Thus on density-one rows all actual normalized exterior cofactors with \(\log u\le H_X=o(X)\) simultaneously satisfy
\[
 \log\operatorname{ord}_{M_n}(Q)\ \ge\ n\log Y-O_{c,r}(X).
\]
Their common-modulus joint directions likewise obey the corresponding bound. If \(Y<X\), \(\log Y=\log(X/H_X)+\log\log(2X/H_X)+o(1)\); if \(Y=X\), it is the optimal-linear-loss regime. In particular one may let the exponent of a subexponential owner height approach one. This covers arbitrary sublinear logarithmic heights, but not all the larger heights still permitted for an isolated square owner.
