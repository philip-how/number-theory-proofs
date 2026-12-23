# Near-factorial exponent swaps can plant exterior square witnesses throughout a recurrence block

**Scope.** This is a method-limitation theorem for an exact factorial-ratio recurrence, not a theorem forcing square divisors of the actual unmodified factorial. The multipliers are ordinary positive rational numbers, and every modified factorial is an integer with exactly the same prime support and the same multiset of positive prime valuations as the true factorial. Unlike an arbitrary CRT multiplier, the perturbation tends to one in the ordinary real absolute value. The ordered assignment of valuations to primes is changed. No fixed-shift case of Erdős #1102 is resolved.

Input: the Dirichlet generalized Riemann hypothesis (GRH), also covered by the named checked ERH development at https://math.mit.edu/~drew/erh/ (previously checked commit 0a7d702ba75d). The analytic consequence used below is the standard truncated explicit formula and zero count. No assertion about independent human refereeing is made.

## 1. Uniform prime character mixing

Let \(0<\delta<1/4\) and put \(H\le n^{1/4-\delta}\), \(Y=n^{3/4-\delta/2}\). Fix a constant \(C_0\ge1\). Let \(M\) be any positive modulus whose prime factors exceed \(2n\) and with \(\log M\le C_0 H\log n\). For any interval \(I\) of length comparable to \(Y\) contained in \([n/3,2n/3]\), let \(\mathcal P_I\) be its primes and \(P=|\mathcal P_I|\).

Under GRH,
\[
P\asymp Y/\log n,\qquad
\max_{\chi\bmod M,\ \chi\ne\chi_0}
\frac1P\left|\sum_{q\in\mathcal P_I}\chi(q)\right|
\ll_{C_0}\frac{\sqrt n\,H(\log n)^2}{Y}
\le n^{-\delta/3}
\tag{1}
\]
for all sufficiently large \(n\) (implicit constants in the first estimate depend on the interval length comparison). Here is the uniformity detail, since \(M\) can exceed \(n\) by a great deal. Take half-integer endpoints for the integer prime sums, avoiding endpoint jumps. The truncated explicit formula at \(Z=x\), for \(x\asymp n\), has error \(O(\log^2(Mx))\); the nontrivial zeros lie on \(\Re s=1/2\). The standard unit-interval zero count \(O(\log(M(|t|+2)))\) gives
\[
\sum_{|\gamma|\le x}|1/2+i\gamma|^{-1}
=O(\log(Mx)\log(2x)).
\]
Thus the weighted prime-power sum of a nonprincipal character is \(O(\sqrt n\,\log(Mn)\log n+\log^2(Mn))\). The second term is absorbed because \(\log M=O(H\log n)\) and \(H\ll \sqrt n\). Remove higher prime powers at cost \(O(\sqrt n\log^2n)\), and apply partial summation on \(I\) to obtain the unweighted prime sum \(O(\sqrt n\log(Mn))\). One can apply the formula to the primitive inducing character; no prime powers up to \(n\) involve a prime dividing \(M\), so the sums coincide. The principal estimate follows from the same ordinary RH argument, since \(Y\gg\sqrt n \log^2n\). For the explicit formula and the stated unit-interval zero count see N. Kandhil, A. Languasco and P. Moree, *Pair correlation of zeros of Dirichlet L-functions: a possible path towards the conjectures of Chowla, Elliott-Halberstam and Montgomery*, Mathematische Annalen 394 (2026), article 43, Lemmas 1–2, formulas (38)–(39), https://doi.org/10.1007/s00208-026-03383-y. Only their standard preliminary estimates under RH/GRH are used, not their additional pair-correlation hypothesis.

Choose a constant \(C_1\) sufficiently large depending only on \(C_0,\delta\), and set \(k=\lceil C_1 H\rceil\). Then uniformly for every unit residue \(b\bmod M\),
\[
\#\{A:\ A \text{ is the product of }k\text{ distinct primes in }I,\ A\equiv b\bmod M\}
=(1+o(1))\frac{\binom Pk}{\varphi(M)}.
\tag{2}
\]
Indeed, let \(\rho=n^{-\delta/3}\). Orthogonality gives, for \(t=k\) and \(t=k-2\),
\[
\#\{(q_1,\ldots,q_t)\in\mathcal P_I^t:\ \prod q_i\equiv b\bmod M\}
=\frac{P^t}{\varphi(M)}
\bigl(1+O(\varphi(M)\rho^t)\bigr).
\]
Taking \(C_1> 12(C_0+1)/\delta\), say, makes the relative error tend uniformly to zero, including \(H=1\). To remove repeated primes, choose two coincident coordinates and their common value \(q\). The remaining \(k-2\) coordinates must have product \(bq^{-2}\bmod M\). Their count is at most
\(\binom k2 P(1+o(1))P^{k-2}/\varphi(M)\), which is \(o(P^k/\varphi(M))\) because \(k^2/P=o(1)\). Dividing by \(k!\) gives (2), since \(P(P-1)\cdots(P-k+1)\sim P^k\). In particular every unit class is represented.

## 2. An exact recurrence block with unchanged valuation multiset

Fix a finite menu \(\mathcal C\) of distinct nonzero signed integers, and fix \(E\ge2\). Let \(\mathcal T\subseteq\{0,\dots,H-1\}\times\mathcal C\) be any desired set of targeted row/shift cells. Assign an arbitrary depth \(e_{j,c}\in[2,E]\) to every cell in \(\mathcal T\).

There are distinct primes \(p_{j,c}\in(2n,3n)\), one for every targeted cell, and a rational multiplier \(R>1\) such that the integers
\[
G_j=R(n+j)! \quad (0\le j<H)
\]
have all the following properties:
* Their exact recurrence is \(G_{j+1}=(n+j+1)G_j\).
* Every \(G_j\) has exactly the prime support and the multiset of positive valuations of \((n+j)!\), and the exponent is changed by precisely \(1\) at only \(2k=O_{\delta,\mathcal C,E}(H)\) primes, all in \([n/2-Y,n/2+Y]\).
* \(0<R-1=O_{\delta,\mathcal C,E}(H Y/n)=O_{\delta,\mathcal C,E}(n^{-3\delta/2})\).
* The prescribed witness is exact:
\[
v_{p_{j,c}}(G_j+c)=e_{j,c},\qquad
p_{j,c}\nmid G_\ell+d\quad\text{for }(\ell,d)\ne(j,c),\ 0\le\ell<H,\ d\in\mathcal C .
\tag{3}
\]

To select the witnesses, put \(f_j=(n+j)!\). For any two cells, the equality of forbidden multiplier residues \(-c/f_j=-d/f_\ell\bmod p\) is equivalent, when \(\ell\ge j\), to \(c\prod_{t=j+1}^{\ell}(n+t)-d\equiv0\bmod p\); for the reverse order swap the roles. The integer here is nonzero for all sufficiently large \(n\) (fixed distinct shifts in a same-row pair, or a nonempty factorial ratio of absolute growth at least \(n+1\)). Its size is \(O_{\mathcal C}((2n)^{|\ell-j|})\), so it has \(O_{\mathcal C}(|\ell-j|+1)\) prime factors in \((2n,3n)\). For a particular target cell, there are only \(O_{\mathcal C}(H^2)\) excluded primes over all other cells. The prime number theorem gives \(\asymp n/\log n\) primes to choose from. Since \(H^2=o(n/\log n)\) and only \(O_{\mathcal C}(H)\) choices are needed, choose greedily distinct primes having no cross-cell collision for their assigned target.

Let \(M=\prod_{(j,c)\in\mathcal T}p_{j,c}^{e_{j,c}+1}\); if \(\mathcal T=\emptyset\), use \(M=1\) and ignore all congruences. Otherwise select \(r\bmod M\) by
\[
r\equiv (p_{j,c}^{e_{j,c}}-c) f_j^{-1}
\bmod p_{j,c}^{e_{j,c}+1}.
\tag{4}
\]
All residues are units. Thus \(\log M=O_{\mathcal C,E}(H\log n)\).

Take prime windows
\[
I_-=(n/2-Y,n/2-H],\qquad
I_+=((n+H)/2,n/2+Y].
\]
For all sufficiently large \(n\) these are within \([n/3,2n/3]\), each of length comparable to \(Y\), each has \(\gg Y/\log n\) primes. Choose any squarefree product \(B\) of \(k\) primes from \(I_-\). By (2), choose a squarefree product \(A\) of \(k\) primes from \(I_+\) with \(A\equiv rB\bmod M\). Put \(R=A/B\). Both \(A,B\) are prime to \(M\). Every prime from \(I_-\) has valuation exactly two in every \(f_j\): it is at most \(n/2\), exceeds \((n+H)/3\), and its square exceeds \(n+H\). Every prime from \(I_+\) has valuation exactly one in every \(f_j\). Hence multiplying by \(A/B\) decreases exactly \(k\) exponents from 2 to 1 and increases \(k\) from 1 to 2, preserving the support and the multiset. The recurrence is exact. Moreover all numerator primes exceed all denominator primes and their ratios are \(1+O(Y/n)\), so
\[
0<\log R\ll kY/n\ll HY/n\le n^{-3\delta/2}.
\]
Finally (4) makes \(G_j+c\equiv p_{j,c}^{e_{j,c}}\pmod{p_{j,c}^{e_{j,c}+1}}\); the cross-cell condition from prime selection proves all the other nondivisibility assertions in (3).

Thus **any finite fixed menu of shifts can be made nonsquarefree on every row** of a length \(H=\lfloor n^{1/4-\delta}\rfloor\) block by perturbing only \(O(H)\) prime valuations of the factorial, keeping the complete multiset and the exact recurrence and taking a multiplier \(1+o(1)\). This provides no assertion about other, non-designated exterior primes. In particular the planted prime need not be the only repeated prime.

For comparison, the same prime-mixing argument with \(Y\asymp n\) works for \(H\le n^{1/2-\delta}\). One may take any interval \(I\subset(n/2,n]\) with length comparable to \(n\) and construct a squarefree \(A\mid n!\), consisting of \(O_{\delta,\mathcal C,E}(H)\) primes in that interval, with the CRT residue (4). Then \(G_j=A(n+j)!\) is integral, has the same prime support and exact recurrence, and witnesses (3), with \(\log A=O(H\log n)=o(\log n!)\); the valuation multiset is not preserved and \(A\) need not be close to 1. Here the spectral bound is \(\rho\ll H(\log n)^2/\sqrt n\le n^{-\delta/2}\) and \(k^2/P=o(1)\).

## 3. Exact ordered-exponent obstruction

The true factorial is the unique **numerical minimum** among integers with its prime support and its unordered multiset of positive prime valuations. Indeed enumerate its primes \(q_1<\dots<q_t\). Legendre's formula shows \(v_{q_i}(n!)\ge v_{q_{i+1}}(n!)\). If a permutation of the exponents is not this decreasing assignment, an inversion \(v_{q_i}<v_{q_j}\) with \(i<j\) can be swapped, multiplying the number by \((q_i/q_j)^{v_{q_j}-v_{q_i}}<1\). Repeated swaps strictly decrease until the decreasing assignment is attained. This separates the exact factorial from the perturbed examples and explains why a method using only the recurrence, prime support, all symmetric functions of valuations and even the relative real asymptotic \(G_j/(n+j)!=1+o(1)\) cannot prove a nonsquarefree block impossible. One must use the exact ordered valuations or other data excluding the perturbation \(R\).

In particular, \(R\) here depends on the block and is never claimed to equal 1 or to extend one infinite actual factorial sequence. No squarefree conclusion for the true unmodified sequence follows.

## 4. Preserving inner unit data as well as valuations

The outer CRT can be combined with arbitrary exact inner unit conditions. Let \(D\) be any positive integer supported on primes at most \(n/3\) with \(\log D=O(H\log n)\). In Section 2 replace the modulus \(M\) by \(MD\), use the original conditions (4) and add \(r\equiv1\bmod D\). These are compatible since the exterior primes exceed \(2n\). The prime windows avoid every factor of \(D\), so all their products are units. The character-mixing proof in Section 1 remains valid: for an imprimitive character induced from a primitive one the possible missing prime-power terms up to \(x\asymp n\) at conductor-dividing primes contribute at most
\[
\sum_{q\mid D}\left\lfloor\frac{\log x}{\log q}\right\rfloor\log q
\le \omega(D)\log x=O(H(\log n)^2),
\]
which is absorbed in the explicit-formula bound. Use the enlarged logarithmic modulus bound in choosing \(k\). (The same argument works for the broad-window support-only variant provided its window avoids these primes.) All the conclusions of Section 2 persist.

For every \(q\mid D\), the unmodified and modified factorials have the same valuation \(v=v_q((n+j)!)\), and now, in ordinary integer residue notation,
\[
G_j/q^v\equiv (n+j)!/q^v\pmod {q^{v_q(D)}} .
\tag{5}
\]
This follows from \(B G_j=A(n+j)!\), \(A\equiv B\bmod D\), and \(q\nmid B\). For example one may preserve the full normalized unit parts modulo any fixed depth at every prime \(q\le H\log n\), since the logarithm of their primorial to fixed power is \(O(H\log n)\) by the Chebyshev bound and this prime range lies below \(n/3\).

In fact no valuation changes outside the displayed threshold windows, so the exact original valuations at every prime \(q\le n/2-Y\) are preserved (and (5) additionally preserves specified higher unit digits). This is close to the natural cutoff for the unordered-valuation barrier: knowing the prime support, the complete multiset of positive valuations and all the exact assignments at primes \(q\le n/2\) determines \(n!\) uniquely, since the remaining large primes all have valuation one. The examples alter precisely the assignments near that cutoff rather than merely changing the size or support.


## 5. Toggling tracked actual factorial lifts without changing their ordinary contacts

The same construction can operate on primes that actually divide one or more of the original shifted factorials, rather than planting entirely new ordinary contacts. Let \(\mathcal B\) be any finite bank of primes \(p>n+H\); for each choose an integer \(L_p\ge2\), and assume
\[
\log\left(\prod_{p\in\mathcal B}p^{L_p}\right)=O(H\log n).
\tag{6}
\]
The primes need not have polynomial height individually if this total budget holds. We can include the inner modulus of Section 4 as well. The prime-mixing proof still works because none of the exterior bank primes meets the windows or their prime powers below \(n\); the uniform bound uses only the total logarithmic modulus and the disjointness from the prime window.

For \(p\in\mathcal B\), take any desired multiplier residue \(r_p\equiv1\bmod p\) modulo \(p^{L_p}\). With \(f_j=(n+j)!\), the exact ordinary contact matrix is preserved:
\[
p\mid G_j+c\quad\Longleftrightarrow\quad p\mid f_j+c
\quad (p\in\mathcal B,\ 0\le j<H,\ c\in\mathcal C).
\tag{7}
\]
Indeed all \(f_j\) are \(p\)-units and \(G_j=Rf_j\), \(R\equiv r_p\bmod p^{L_p}\). More generally
\[
\min(L_p,v_p(G_j+c))=\min(L_p,v_p(r_p+c f_j^{-1})).
\tag{8}
\]
The residue on the right is evaluated modulo \(p^{L_p}\). Thus every compatible choice of these tracked valuation profiles is attainable by the same near-one exponent swaps. Compatibility is exact: all desired cell depths at a given prime must come from a single residue \(r_p\); they are not independent.

In particular write \(r_p=1+pt\bmod p^2\). For an ordinary original cell put \(a_{j,c}=(f_j+c)/p\in\mathbb Z\). Its new square condition is
\[
t\equiv-a_{j,c} f_j^{-1}\pmod p.
\tag{9}
\]
These labels partition the original ordinary contacts into disjoint fibres. Because their total number is at most \(H|\mathcal C|<p\) for large \(n\), at least one \(t\) misses every label and clears every square contact at that prime in the block, without clearing any of its ordinary contacts. Alternatively choose a single label to promote its entire fibre to square contacts. If \(L_p\ge e+1\), for any chosen ordinary cell and any \(2\le e<L_p\) take \(r_p\equiv(p^e-c)f_j^{-1}\bmod p^{e+1}\); this forces its new valuation to equal \(e\), while the other cells' profiles follow (8) and cannot be specified independently. The choices at distinct primes are independent by CRT.

This also applies when a tracked prime is a genuine square owner of the original factorial: it can be made ordinary-only throughout the block by the clearing choice in (9), or its original depth retained by choosing \(r_p\equiv1\) to the required precision. Conversely an ordinary square-free prime at a tracked contact can be made an exact depth-two witness using \(L_p\ge3\). All of this preserves the near-one ratio, complete exponent multiset, support, recurrence and the chosen inner unit digits. It makes no claim about primes outside the bank and in particular does not assert that clearing the tracked owners makes a modified row squarefree, nor that any original square owner is absent. The original factorial corresponds to the one ordered minimal assignment and remains outside the synthetic construction.


## 6. A single global synthetic sequence with property P

The finite blocks can be concatenated to show that the method limitation is not just a matter of a single adversarially chosen short block. Fix \(\delta\in(0,1/4)\), write \(\alpha=1/4-\delta\), and assume the same named Dirichlet GRH input. There is an increasing sequence of positive integers \(G_N\) such that:

1. \(G_N/N!\to1\) as \(N\to\infty\), and the prime support and complete multiset of positive prime valuations of \(G_N\) agree with those of \(N!\) at every index.
2. The exact recurrence \(G_{N+1}=(N+1)G_N\) fails, if at all, only on a density-zero set of indices. At every index its ratio satisfies \(G_{N+1}/((N+1)G_N)\to1\).
3. For **every fixed integer \(c\)**, the values \(G_N+c\), once positive, are nonsquarefree for all sufficiently large \(N\).

For the construction, for each positive integer \(m\) use \(\mathcal C_m=\{-m,\dots,-1,1,\dots,m\}\) and depth two throughout the whole cell menu. By Section 2 there is a threshold \(T_m\) so that every block beginning at \(n\ge T_m\) of length \(\lfloor n^\alpha\rfloor\) admits the stated multiplier \(R\) with \(1<R<1+1/m\). Increase the thresholds if necessary to form a strictly increasing sequence tending to infinity. Partition all indices beyond \(T_1\) into successive blocks: at a start \(n\), use \(H=\lfloor n^\alpha\rfloor\) and the largest \(m\) with \(T_m\le n\). Choose the corresponding \(R\), and define \(G_{n+j}=R(n+j)!\) on that block. At the finitely many earlier indices use \(G_N=N!\) (one may start at index \(N=2\) to avoid the duplicate \(0!=1!\)). If needed increase \(T_1\) and all later thresholds to make every block multiplier less than 2.

As the block starts tend to infinity, so does \(m\); the ratios \(G_N/N!\) therefore tend to 1. Prime support and valuations are as claimed by the swap construction. Within blocks the recurrence is exact. Their lengths tend to infinity, so the set of ending indices has density zero: for any fixed \(K\), every sufficiently late block has length at least \(K\), giving upper density at most \(1/K\). Across boundaries the ratio normalized by \(N+1\) is the quotient of two multipliers tending to 1. The sequence is increasing within blocks; across boundaries it is increasing since \(N+1>2\) and each multiplier is between 1 and 2. Finally any fixed \(c\ne0\) belongs to every sufficiently late block menu and has a planted exterior square witness at each row of those blocks. For \(c=0\), factorization gives \(v_2(G_N)=v_2(N!)\) for all sufficiently large \(N\), so the claim is immediate.

In the terminology of Erdős #1102, the synthetic sequence \(\{G_N:N\ge2\}\) has property P, and so do both synthetic signed factorial translates \(\{G_N-1\}\) and \(\{G_N+1\}\) (or their union, after the harmless initial terms). This follows by applying conclusion 3 with a fixed positive translating integer, shifted by \(-1\) or \(+1\) as appropriate. It is only a statement about this constructed sequence. The actual factorial \(N!\) has exactly the recurrence at **every** index and the unique decreasing assignment of valuations, and is not shown to have property P. In particular the density-zero recurrence interruptions and the ordered assignment remain distinctions that a successful actual-factorial proof may have to exploit.
