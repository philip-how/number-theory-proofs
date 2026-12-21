# Tiny squarefree factorial divisors representing every lifted unit

**Scope.** Unconditional representation and exact factorization in the linear prime range, uniformly for every sufficiently large prime \(n<p\le 2n\). An actual square divisor of \(n!+c\) can be transferred to an exact small divisor of \(n!\) plus \(c\), but the converse transfer is not an exclusion. In particular, this does **not** settle any fixed-shift squarefree-infinitude case of Erdős #1102.

**Verification.** The original-label representation, dimension-one and dimension-two sieve estimates, divisor-count compression, uniform growing-degree differencing, finite-group Fourier inversion, and conditional conflict-avoidance argument have each been independently audited by a separate AI mathematical reasoning pass. The division-by-\(p\) truncated logarithm identity passed 40,000 seeded finite checks for odd primes and depths two through six. This is an internal mathematical audit, not human peer review or a Lean certification.

## 1. Statements

Let \(L=(p-1)/2\), and fix \(\epsilon>0\). The depth \(e\) may grow with \(p\) subject to
\[
2\le e\le (1-\epsilon)\log_2\log p .
\]
In fact the proof permits \(e\le\log_2\log p-2\log_2\log\log p\), for large \(p\). All products below are of distinct original labels in \([1,L]\subseteq[1,n]\), and hence are exact divisors of \(n!\).

**Theorem A (arbitrary forbidden labels).** For any fixed \(\rho<1/4\), forbid an arbitrary set \(T\subseteq[1,n]\) of at most \(\rho p\) labels. Every unit class \(v\bmod p^e\) has a representative \(R\) which is a product of distinct unmarked labels, satisfying
\[
\log R=O_\rho(e(\log p)^8).
\]
The implied constant can also depend on the fixed depth-range parameter \(\epsilon\).

**Theorem B (squarefree intermediate support).** There is a sufficiently small absolute constant \(\eta>0\) such that every unit class \(v\bmod p^e\) has a squarefree representative \(R\mid n!\) which is a product of distinct original labels, with
\[
p^\eta<q\le n^{1-\eta}\quad(q\mid R,\ q\text{ prime}),\qquad
\log R=O_{\eta,\epsilon}(e(\log p)^6).
\]

Taking \(v=n!\bmod p^e\) gives an **exact** factorization \(n!=AR\), \(A\equiv1\bmod p^e\). For Theorem A, one may forbid every label carrying a prime \(q>n^{1-\delta}\) for any fixed \(\delta<1-\exp(-1/4)\): there are
\[
\sum_{n^{1-\delta}<q\le n}\lfloor n/q\rfloor
=(\log(1/(1-\delta))+o(1))n
\]
such labels (for this range of \(\delta\), a label has at most one such prime). Then \(R\) is \(n^{1-\delta}\)-smooth. For Theorem B, the quotient retains the entire radical of \(n!\): each removed prime \(q\le n^{1-\eta}\) has factorial valuation at least \(\lfloor n/q\rfloor\gg n^\eta\), and \(R\) removes it just once. Valuations outside this intermediate band remain unchanged.

## 2. A constant-length base representation for Theorem A

Put \(U=[1,L]\setminus T\), \(u=|U|\). For any nonprincipal multiplicative character \(\chi\bmod p\), Fourier completion of the interval using the Gauss sum gives the Pólya–Vinogradov estimate, so
\[
|\sum_{a\in U}\chi(a)|\le \rho p+O(\sqrt p\log p)\le\beta_\rho u
\]
for a fixed \(\beta_\rho<1\), since \(u\ge(1/2-\rho)p-O(1)\). Write \(S_\chi=\sum_U\chi\). The number \(T_d(w)\) of ordered \(d\)-tuples with product \(w\bmod p\) is \(u^d/(p-1)\) plus an error of size at most \(u(\beta_\rho u)^{d-2}\), by character orthogonality and \(\sum_\chi|S_\chi|^2=(p-1)u\). Choose a fixed \(d=d(\rho)\ge4\) so that both \(d\) and \(d-2\) have uniform error less than half their main terms. Tuples with an equal pair of labels number at most
\[
{d\choose2}\sum_{a\in U} T_{d-2}(w/a^2)=O_\rho(d^2 u^{d-1}/p)=o(u^d/p).
\]
Thus choose a product \(R_0\) of \(d\) distinct unmarked labels with \(R_0\equiv v\bmod p\).

Inversion on the sign classes \(\mathbb F_p^*/\{\pm1\}\) pairs their canonical representatives in \([1,L]\), apart from at most two self-inverse classes. This produces \(p/4+O(1)\) disjoint pairs with products \(B\equiv\pm1\bmod p\), \(B<p^2\). Removing all pairs meeting \(T\) or the \(d\) labels of \(R_0\) leaves \(\gg_\rho p\) pairs. Keep a sign \(\sigma\in\{\pm1\}\) occurring at least half as often.

## 3. Compressing a disjoint-pair reservoir to distinct carries

Suppose more generally there are \(M\) disjoint pairs of labels, all of products \(B<p^2\) with the same tame sign \(B\equiv\sigma\bmod p\). For each pair set
\[
t=(\sigma B-1)/p.
\]
For \(\sigma=1\) these integers are in \([0,p)\); for \(\sigma=-1\) they are in \([-p,0)\). Equal \(t\) means equal \(B\), occurring at most \(\tau(B)\) times. Shiu's Brun–Titchmarsh theorem for multiplicative functions ([original paper](https://doi.org/10.1515/CRLL.1980.313.161), also stated as Theorem A in [Pollack](https://doi.org/10.1017/S0017089519000041)) applies to \(f=\tau^2\) on the reduced progression \(B\equiv\sigma\bmod p\), with \(x=y=p^2\). Its hypotheses hold since \(f(q^j)\le4^j\) and \(f(m)\ll_\alpha m^\alpha\) for every fixed \(\alpha>0\). It gives
\[
\sum_{\substack{B\le p^2\\ B\equiv\sigma\bmod p}}\tau(B)^2\ll p(\log p)^3.
\]
Cauchy–Schwarz therefore gives a choice of \(r\gg M^2/(p(\log p)^3)\) pairs with distinct integer carries \(t\). In Theorem A, \(r\gg_\rho p/(\log p)^3\).

## 4. Sparse exact correction at growing depth

This lemma works for any reservoir of \(r\) disjoint pairs of a common sign, with distinct integer carries in a length-\(p\) interval and \(r\ge p/(\log p)^K\) up to a fixed constant, for any fixed \(K\).

For \(p>e\), division of the \(p\)-adic logarithm by \(p\) gives a group isomorphism from the principal units \(1+p\mathbb Z\bmod p^e\) to the additive group \(\mathbb Z/p^{e-1}\mathbb Z\):
\[
F_e(t)=\frac{\log(1+pt)}p
\equiv\sum_{j=1}^{e-1}\frac{(-1)^{j+1}}j\,p^{j-1}t^j
\pmod{p^{e-1}}.
\]
The finite truncation follows because \(j-1-v_p(j)\ge e-1\) for every \(j\ge e\) when \(p>e\). The formal logarithm identity is additive on principal units; the inverse is given by the exponential. If the common sign is negative, include additionally the parity coordinate in \(\mathbb Z/2\mathbb Z\). We take the target parity even, since \(R_0\) already has the prescribed residue \(v\bmod p\).

### Uniform phase dispersion

Any nonzero frequency \(a\bmod p^{e-1}\), with \(k=v_p(a)\), gives the polynomial phase \(aF_e(t)/p^{e-1}\) of effective degree \(d=e-1-k\), whose leading coefficient is a unit divided by \(p\); lower coefficients are arbitrary. Multiplication by an integer \(1\le h<p\) preserves this property. On a full interval of \(p\) consecutive integers the degree-one sum vanishes.

For \(d\ge2\), set \(j=d-1\), and let \(S\) be the exponential sum of this phase on that interval. Standard repeated Weyl differencing, by \(j\) applications of Cauchy–Schwarz, gives
\[
|S|^{2^j}\le (2p)^{2^j-j-1}\!
\sum_{|h_1|,\ldots,|h_j|<p}
\left|\sum_{t\in I_{\boldsymbol h}}
\exp(2\pi i\Delta_{h_1}\cdots\Delta_{h_j}P(t))\right|.
\]
Here the intersections \(I_{\boldsymbol h}\) are intervals of length at most \(p\), and the inner phase is linear with slope \(d!\alpha h_1\cdots h_j\), where \(\alpha\) is the leading coefficient and \(d<p\). Tuples with a zero shift contribute at most \(j(2p)^{j-1}p\). Otherwise fix the first \(j-1\) nonzero shifts; varying the last shift makes each nonzero residue of its slope numerator occur at most twice, giving a geometric-series bound \(O(p\log p)\). Hence with an absolute constant \(C\),
\[
|S|/p\le 2\left(\frac{C(d+\log p)}p\right)^{1/2^{d-1}}.
\]
This explicit form also controls growing degree. Apply the Erdős–Turán discrepancy inequality with a harmonic cutoff of order \(\exp(c\log p/2^e)<p\). The discrepancy count for any interval of phases is
\[
O\bigl(p\exp(-c'\log p/2^e)\bigr)=o\bigl(p/(\log p)^K\bigr)
\]
uniformly over all nonzero frequencies and the stated depth range, for fixed \(K\). In particular, put \(\lambda=r/(8p)\). At most \(2\lambda p+o(r)\) of the full interval of carries have phase within \(\lambda\) of any prescribed point modulo one. Among the chosen distinct \(r\) carries, at least \(r/2\) are separated by \(\lambda\), even if the negative-sign parity character shifts the phase by \(1/2\).

### Bernoulli subset and exact target

Select independently each of the \(r\) pairs with probability
\[
\theta=C_0 e (p/r)^2\log p/r,\qquad \mu=r\theta.
\]
This tends to zero for fixed \(K\). For nonzero logarithm frequency (with either parity), the magnitude of the characteristic function of the sum is bounded by the product of \(|1-\theta+\theta e^{2\pi i x}|\). Each factor is at most \(\exp(-c\theta(1-\theta)\|x\|^2)\); hence the whole product is bounded by \(p^{-2e-2}\) for a sufficiently large absolute \(C_0\). The parity-only character, if present, gives \(|1-2\theta|^r\) and has the same bound.

Fourier inversion on the finite group gives \((1+o(1))/|G|\) for **every** exact sum target, where \(|G|\le2p^{e-1}\). Chernoff's inequality gives probability \(<1/(4|G|)\) of using more than \(4\mu\) pairs (enlarge \(C_0\) if needed). Thus every desired principal-unit correction, and even parity if needed, can be realized with \(O(e(p/r)^2\log p)\) pair blocks. Their products times \(R_0\) represent the original target \(v\bmod p^e\) exactly. For Theorem A this uses \(O_\rho(e(\log p)^7)\) pairs and proves its size bound.

## 5. Squarefree pairs supported on intermediate primes

For Theorem B choose a fixed tiny \(\eta>0\), set \(Y=p^\eta\), and call a label eligible when it is \(Y\)-rough (all prime factors exceed \(Y\)), squarefree, and has at least one prime factor \(q\in(Y,Y^2]\). Every factor of an eligible label \(a\le L\) is at most \(n^{1-\eta}\) for all sufficiently large \(n\): the marked factor \(q\le p^{2\eta}\), and the remaining cofactor is at most \(L/p^\eta\le n^{1-\eta}\). Take \(\eta<1/3\).

We first count eligible canonical pairs \(a,b\le L\) with \(ab\equiv-1\bmod p\), without assuming squarefreeness. Count with weight \(w(a)w(b)\), where \(w(a)\) is the number of prime factors in \((Y,Y^2]\), bounded by \(1/\eta\). Fix two such primes \(q,q'\), write \(a=qu,b=q'v\), and sift the rectangle \(u\le L/q,\ v\le L/q'\) for \(Y\)-roughness of \(uv\), with \(uv\equiv-(qq')^{-1}\bmod p\).

For squarefree \(d\) supported on primes at most \(Y\), the condition \(d\mid uv\) expands by inclusion-exclusion into at most \(3^{\omega(d)}\) terms, each imposing divisibility of \(u,v\) by specified factors of \(d\). The complete Weil Kloosterman bound and Fourier completion of the two intervals give the count in each subrectangle as its area divided by \(p\), with error \(O(\sqrt p\log^2p)\), uniformly in the nonzero residue. The main density for \(d\mid uv\) is multiplicative with \(g(\ell)=2/\ell-1/\ell^2\). The dimension-two fundamental lemma, with level \(D=p^{1/100}\) and \(s=\log D/\log Y=(100\eta)^{-1}\) sufficiently large, gives for the sifted rectangle a main lower bound
\[
\gg \frac{p}{q q'(\log p)^2}
\]
and an additive error \(O(p^{51/100}(\log p)^C)\). Indeed the sieve product is \(\prod_{\ell\le Y}(1-1/\ell)^2\asymp(\log Y)^{-2}\), and the weighted remainder is bounded by \(\sqrt p\log^2p\sum_{d\le D}3^{\omega(d)}\). The standard dimension-two fundamental lemma applies with a small fixed relative error by choosing \(\eta\) small; see for example [Bourgain–Gamburd–Sarnak, §13](https://www.math.ias.edu/files/Bourgain_Gamburd_Sarnak_GenSel.pdf) for the combinatorial sieve formulation.

Since \(\sum_{Y<q\le Y^2}1/q\to\log2\), summing over the at most \(p^{4\eta}\) prime pairs gives \(\gg_\eta p/(\log p)^2\) weighted pairs, provided \(51/100+4\eta<1\). Removing the bounded weights leaves the same order of unweighted pairs.

We can discard all pairs whose **product** is not squarefree with negligible loss. A repeated prime exceeding \(Y\) may divide one label twice, costing \(O(p/Y)\) labels by the elementary square-divisor bound. If a prime \(q\in(Y,p^{1/8}]\) divides both labels, use the same Kloosterman rectangle after division by \(q\) to bound the total by \(O(p/Y+p^{5/8}\log^2p)\). For primes \(p^{1/8}<q\le\sqrt p\), write \(B=ab=kp-1\), \(k\le p\); \(q^2\mid B\) implies a fixed residue class of \(k\bmod q^2\), giving \(O(p/q^2+1)\) possible products for each \(q\). Multiplying by the maximal divisor count \(p^{o(1)}\) and summing gives \(O(p^{7/8+o(1)})\) pairs.

For \(q>\sqrt p\), in a dyadic interval \([Q,2Q]\), either count at most \(O(Q)\) possible products (each \(q\) has at most one \(k\)), or write \(B=q^2\ell\), \(\ell\le p^2/Q^2\). For each \(\ell\) there are at most two roots \(q\bmod p\), since \(q<p\) and \(q^2\ell\equiv-1\). The minimum of these bounds is \(O(p^{2/3})\), so the divisor multiplicity and the dyadic sum again cost \(p^{2/3+o(1)}\). Thus all discarded counts are \(o(p/(\log p)^2)\).

The remaining negative canonical pairs are disjoint after identifying ordered pairs with their reversals: each canonical label has at most one canonical partner for the residue \(-1\), and the at most two self-pairs are discarded. We have \(\gg_\eta p/(\log p)^2\) eligible pairs whose products are squarefree.

## 6. Eligible base representation and pairwise coprime correction

For the base representation use the eligible labels with weight \(w(a)\). In a preliminary sum before squarefreeness, expand the weight as \(\sum_{Y<q\le Y^2,\ q\mid a}1\), and write \(a=q u\) with \(u\le L/q\) rough. Dimension-one fundamental-lemma upper and lower weights at \(D=p^{1/100}\) are pointwise majorants/minorants of the rough indicator. Their expected difference is an arbitrarily small fixed proportion of the main term if \(\eta\) is sufficiently small. For nonprincipal \(\chi\bmod p\), the upper weight sum against \(\chi(u)\) is \(O(D\sqrt p\log p)\) by Pólya–Vinogradov on multiples of each divisor; the difference between the weight and the rough indicator is bounded in absolute value by its nonnegative total mass. Summing over \(q\le p^{2\eta}\) leaves an error \(O(p^{51/100+2\eta}\log p)\) and the small fixed sieve-relative error.

The main total weight is \(W\asymp_\eta p/\log p\), by the rough sieve product and \(\sum_{Y<q\le Y^2}1/q\to\log2\). Discarding nonsquarefree labels costs \(O_\eta(p/Y)\). Thus for all nonprincipal characters their eligible weighted sums \(S_\chi\) satisfy \(|S_\chi|\le\beta W\) for a fixed \(\beta<1\), uniformly large \(p\). Parseval gives \(\sum_\chi|S_\chi|^2\le(p-1)W/\eta\), since weights are bounded by \(1/\eta\). Exactly as in §2, take \(d=O_\eta(\log\log p)\) so that both the \(d\)-fold and \(d-2\)-fold weighted product counts are within half their uniform main terms. Products with a repeated prime factor involve two labels sharing a prime exceeding \(Y\) (each single eligible label is already squarefree). By fixing those two indices and using the \(d-2\) product count, their total weight is at most
\[
O_\eta\left(d^2\frac{W^{d-2}}p\sum_{q>Y}(p/q)^2\right),
\]
which is \(o(W^d/p)\), since \(d^2(\log p)^2/Y\to0\). Thus obtain a squarefree base \(R_0\equiv v\bmod p\) formed from distinct eligible labels.

Discard the pairs whose product shares a prime with \(R_0\). Since there are \(O_\eta(d)\) such primes and every prime exceeds \(Y\), at most \(O_\eta(dp/Y)=o(p/(\log p)^2)\) disjoint pairs are lost. Because each squarefree pair product is \(p^\eta\)-rough and below \(p^2\), it has at most \(2/\eta\) distinct prime factors. Its divisor count is at most \(2^{2/\eta}\), a constant for fixed \(\eta\). Thus in this rough reservoir carry multiplicity is bounded directly without Shiu, and we have \(r\gg_\eta p/(\log p)^2\) distinct carries. The sparse correction of §4 uses \(\mu=O_\eta(e(\log p)^5)\) expected pairs.

One additional constraint is needed: the selected pair products must be mutually coprime. Make a graph joining pairs with a common prime factor. Each squarefree product has at most \(2/\eta\) prime factors, and any prime exceeding \(Y\) meets at most \(p/Y\) other pairs because the original labels are disjoint. The maximum graph degree is thus \(\Delta=O_\eta(p/Y)\).

Crucially the conflict probability is controlled **conditioned on the exact target sum**, not merely before conditioning. Fix any two pairs to be selected; the remaining independent Bernoulli variables have the same Fourier bounds of §4, since removing two terms does not affect the separation estimate materially. Every conditional sum target for the remaining variables still has probability at most \((1+o(1))/|G|\). Consequently the probability of selecting a specified conflicting pair of blocks and attaining the required exact target is at most \(O(\theta^2/|G|)\). Summing over at most \(r\Delta/2\) edges, the conflict probability conditional on the target is
\[
O(r\Delta\theta^2)=O(\mu^2\Delta/r)
=O_\eta(e^2(\log p)^{12}/Y)=o(1).
\]
The size failure has unconditional probability \(<1/(4|G|)\) and hence conditional probability less than \(1/2\) for large \(p\). Thus an exact sparse correction exists with no conflict, and its product with \(R_0\) is squarefree and has only intermediate prime factors. Each pair contains two labels below \(p\), giving the claimed \(\log R=O_{\eta,\epsilon}(e(\log p)^6)\).

## 7. What this implies for an actual square witness

For every actual \(p^2\mid n!+c\) in the linear prime range and \(p>|c|\), take the target \(v=n!\bmod p^e\). The exact quotient \(A=n!/R\) is congruent to \(1\bmod p^e\), so
\[
n!+c\equiv R+c\bmod p^e.
\]
This represents the entire lifted residue by a tiny, squarefree, intermediate-prime divisor \(R\) while preserving the factorial radical of the quotient. In particular, every such witness requires \(p^2\mid R+c\). However the theorem represents **every** unit target and the upper bound for \(R\) remains superpolynomial in \(p\). It does not imply \(R<p^2-|c|\), and does not exclude the value \(-c\) or any actual witness. No fixed-shift squarefree-infinitude result follows from this representation alone.


## 8. A slightly superlinear prime range

Theorem B also holds when the prime exceeds twice the factorial index. For fixed sufficiently small \(\eta>0\) as above and any fixed \(0<\zeta<\eta/20\), let \(n<p\) with \(n\ge p^{1-\zeta}\), and retain the same growing depth bound. Every unit class modulo \(p^e\) has a squarefree actual-label divisor \(R\mid n!\) with prime support \(p^\eta<q\le n^{1-\eta}\) and
\[
\log R=O_{\eta,\epsilon}\left(e(p/n)^4(\log p)^6\right).
\]
This extension has also been independently audited. We give the changes to the proof explicitly.

Replace the canonical interval in §§5–6 by \([1,N]\) with \(N=\min(n,\lfloor(p-1)/2\rfloor)\asymp n\). The eligible prime weight is the same, and the marked factor is at most \(p^{2\eta}\le n^{1-\eta}\), whereas the cofactor is at most \(n/p^\eta\le n^{1-\eta}\). In the weighted Kloosterman rectangle the main term is now \(N^2/(p q q')\), giving \(\gg_\eta n^2/(p(\log p)^2)\) pairs after summing; the error \(O(p^{51/100+4\eta}(\log p)^C)\) remains negligible because \(n^2/p\ge p^{1-2\zeta}\). The elementary square-divisor loss is \(O(n/Y)\), and the shared-small-prime loss is \(O(n^2/(pY)+p^{5/8}\log^2p)\). The larger shared-prime losses \(p^{7/8+o(1)}\) and \(p^{2/3+o(1)}\) from §5 remain negligible as well. Thus the eligible squarefree negative pair reservoir still has size \(\gg_\eta n^2/(p(\log p)^2)\).

The base weighted mass is \(\asymp_\eta n/\log p\) and nonprincipal ratio remains a fixed \(\beta<1\) by the same fundamental-lemma and Pólya–Vinogradov argument. Its Parseval relative factor is now \(O_\eta(p\log p/n)\); taking \(d=O_\eta(\log p)\) ensures uniform product counts for \(d,d-2\). Shared-prime collisions cost a vanishing relative amount \(O_\eta(d^2(\log p)^2/Y)\). Removing pairs sharing a prime with this base costs \(O_\eta(dn/Y)\), again negligible relative to the reservoir. Rough squarefree products have bounded divisor multiplicity as before, so choose
\[
r\gg_\eta n^2/(p(\log p)^2)
\]
distinct negative carries, all lying in an integer interval of length \(H\asymp n^2/p\).

For the dispersion argument, effective degree-one phases can still be bounded on the full \(p\)-term interval (complete linear sums vanish). For effective degree \(d\ge2\), difference over the shorter \(H\)-term interval. With \(j=d-1\), zero shift tuples contribute \(O(j(2H)^{j-1}H)\). For nonzero shifts, fixing the first \(j-1\) leaves a subset of the residues modulo \(p\) in the final numerator, whose geometric-series sum is at most \(O(p\log p)\) as before. Thus
\[
|S|/H\le2\left(C(d/H+p\log p/H^2)\right)^{1/2^{d-1}}.
\]
Since \(H\gg p^{1-2\zeta}\) and \(\zeta<1/4\), Erdős–Turán discrepancy on the shorter interval is \(o(H/(\log p)^2)=o(r)\) throughout the same growing range of \(e\). Taking \(\lambda=r/(8p)\) bounds the interval main count by \(r/4\) both for the linear full-interval estimate and the higher-degree shorter-interval estimates. Thus the same Fourier separation applies.

The Bernoulli choice in §4 now has
\[
\mu=O_\eta(e(p/n)^4(\log p)^5),\qquad
\theta=\mu/r\ll_\eta e p^{-1+6\zeta}(\log p)^7=o(1).
\]
The conflict degree is \(O_\eta(n/Y)\), so the conditional conflict bound becomes
\[
O_\eta(\mu^2\Delta/r)=O_\eta(e^2(p/n)^9(\log p)^{12}/Y)=o(1).
\]
Here \(p/n\le p^\zeta\) with \(9\zeta<\eta\). Fourier inversion, conditional coprimality, and the size cutoff go through unchanged. This yields the asserted size and support. For an actual prime-square owner in this enlarged range the resulting exact radical-preserving quotient has the same congruence transfer as §7; it still does not exclude a singleton square owner.
