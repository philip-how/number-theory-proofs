# Physical factorial square owners in high two-generator shifted-prime bands

*AI-assisted proof note.* Fix a nonzero integer \(c\), a positive integer \(e\) (in particular \(e=2\)), an integer \(a\), and fixed multiplicatively independent integers \(q,r>1\). For \(X\le n\le2X\), restrict to actual primes
\[
p=a+q^u r^v,\quad u,v\ge0,\quad p>n,\quad \log p\in[L,L+\Delta].
\]
Then \(o(X)\) rows have any \(p^e\mid n!+c\) in this family whenever \(\Delta=o(1/\log X)\), uniformly in the high center \(L\). In particular \(L\) may be exponential-prime scale, comparable to \(X\log X\): the absolute interval length there is about \(e^L\Delta\), much wider than the translated additive bands. This is a shape-restricted prime family, with no assertion that any such band has many primes.

If \(L/(X\log X)\to\tau\ge0\) and \(\Delta=C/\log X\), the limsup owner-row fraction is at most
\[
\min\left\{1,\ \frac{C\left(\tau+1/e\right)\rho_a}{\log q\log r}\right\},
\qquad
\rho_a=\begin{cases}
1/\zeta(2)&a=-1,\\
4/(3\zeta(2))&a=1,\\
1&\text{otherwise}.
\end{cases}
\tag{1}
\]
When \(L\le X^{1/4}\), the owner fraction is in fact \(o(1)\) even for fixed \(\Delta=O(1)\).

## Proof

For primes \(p\le n\) there may be late contacts only if \(p^e\mid c\); assume these trivial fixed primes have been removed. In the high range \(L\ge X^{1/4}\), all \(p\) exceed \(2X\). The interval for \(u\log q+v\log r=\log(p-a)\) differs from \([L,L+\Delta]\) in its endpoints by \(O_a(e^{-L})\). For \(\Delta=o(1)\), for each \(u\le (L+O(1))/\log q\) there is at most one integer \(v\) in the prescribed interval, and its existence is prescribed by whether \(u(\log q/\log r)\bmod1\) lies in a circle interval of length \((\Delta+O_a(e^{-L}))/\log r\). Except \(O_{q,r}(1)\) choices of \(u\) at the top edge, every integer \(v\) in the prescribed interval is nonnegative.

The classical lower bound for a nonzero linear form in two logarithms, e.g. [Matveev](https://doi.org/10.1070/IM2000v064n06ABEH000314), gives \(\|h\log q/\log r\|\gg_{q,r}h^{-B}\) for a fixed \(B>0\); multiplicative independence makes the relevant forms nonzero. Thus the geometric sum over \(u\) for frequency \(h\) has modulus \(O(h^B)\). Erdős–Turán with cutoff \(L^{1/(B+1)}\) bounds the discrepancy for every circle interval by \(O(L^{1-\eta})\), with \(\eta=1/(B+1)>0\). If \(M\) denotes the number of prime candidates, even counting all integers of the prescribed shape gives
\[
M\le \frac{L\Delta}{\log q\log r}+O_{a,q,r}(L^{1-\eta}+1).
\tag{2}
\]
After omitting the \(O_{q,r}(1)\) candidates on the coordinate axes in this thin band, for \(a=-1\) the primes \(q^u r^v-1\) must have \(\gcd(u,v)=1\), since \(z^d-1\) properly factors for \(d>1\) and large \(z\). For \(a=1\), no odd prime can divide \(\gcd(u,v)\), since \(z^d+1\) properly factors for odd \(d>1\). Sieve these simultaneous divisibilities by any fixed finite set of the relevant primes. For a fixed squarefree divisor \(d\) of their product, having \(d\mid u,v\) scales \(L\) and \(\Delta\) by \(1/d\) and the main term by \(1/d^2\), with the same type of discrepancy error. Finite inclusion–exclusion therefore multiplies the leading bound by the finite product \(\prod_\ell(1-\ell^{-2})\). Take the limsup first at fixed finite set, then exhaust the primes, obtaining \(\rho_a\) in the normalized limsup. No prime number theorem in these exponential shapes is used.

For a fixed \(p\), two actual contacts \(n<m\) imply
\[
p^e\mid \frac{m!}{n!}-1,
\]
since the factorial values are the same unit modulo \(p^e\). This positive integer is less than \((2X)^{m-n}\), so successive contacts have gap greater than \(e\log p/\log(2X)\). Each prime therefore has at most \(1+X\log(2X)/(eL)\) owner rows. If any owner exists, \(eL\le\log((2X)!+|c|)=O(X\log X)\); otherwise there is nothing to bound. Multiplication with (2) makes the error \(O(L^{1-\eta}+X\log X/L^\eta)=o(X)\) uniformly for \(L\ge X^{1/4}\) and \(L=O(X\log X)\). This proves (1) and the little-oh statement in the high region.

For \(L<X^{1/4}\), even the elementary sweep over \(u\) and at most \(O(1)\) values of \(v\) per \(u\) gives \(M=O(L+1)\) when \(\Delta=O(1)\). Any actual prime owner outside the trivial fixed primes has \(p>n\) for all sufficiently large \(n\): for \(p\nmid c\) this is immediate; for fixed \(p\mid c\), \(v_p(n!+c)=v_p(c)\) eventually. Thus all its actual rows are distinct modulo \(p\). For each prime, there are \(O(X/D)\) consecutive owner gaps exceeding \(D\); a gap \(1\le h\le D\) forces a root of the monic degree-\(h\) polynomial \(\prod_{j=1}^h(T+j)-1\bmod p\), hence contributes at most \(h\) starts. Choosing \(D\asymp X^{1/3}\) gives \(O(X^{2/3})\) owners per prime. Multiplying by \(M=O(X^{1/4})\) gives \(o(X)\).

## Independent polynomial-scale smooth-shifted corollary

For fixed \(A>1\), take \(n<p\le X^A\) and require \(p-a\) to be positive and \((\log X)^K\)-smooth. If \(K<3A/(3A-1)\), then for a density-one set of rows no such prime divides \(n!+c\), irrespective of any power condition. Indeed the preceding \(O(X^{2/3})\) bound applies prime by prime, and Rankin's trick gives at most \(X^{A\max(0,1-1/K)+o(1)}\) candidates. For \(K>1\), choose any fixed \(s>1-1/K\) with \(As<1/3\) and \(s<1\); the Euler product over primes up to \(y=(\log X)^K\) contributes \(\exp(O_s(y^{1-s}))=X^{o(1)}\). For \(K\le1\), take arbitrarily small fixed \(s>0\). Thus the prime menu has size \(O(X^{1/3-\epsilon})\) for some fixed \(\epsilon>0\), which proves the result. Neither corollary involves a lift model or forces reverse nonsquarefree infinitude.

## A simultaneous high-band bound for every small shift

In the high part \(L\ge X^\sigma\) for any fixed \(\sigma>0\), the density-one result and critical constant (1) hold simultaneously for **all** integer shifts \(c\) with \(0<|c|\le X\): a row is bad if at least one such shift hits at least one candidate prime. The bound does not acquire a factor \(X\) from taking the union. Indeed if \(n<m\) are actual owner rows for the same prime but possibly different shifts \(c,d\), then
\[
p^e\mid c(m!/n!)-d .
\]
This integer is nonzero because \(m!/n!\ge n+1>X\ge|d|\), whereas \(|c|\ge1\). Its modulus is at most \(2X(2X)^{m-n}\), giving a gap at least \((eL-\log(2X))/\log(2X)=(1-o(1))eL/\log(2X)\). All other steps are unchanged. Any \(H\le X\) subset can in particular be chosen adversarially and independently at each physical row.

The density-one conclusion in the same band also holds simultaneously for every \(0<|c|\le X^A\) with any fixed \(A>0\). In this case list the owner rows for a prime and pass to each of the \(\lfloor A\rfloor+1\) index classes in that list. Consecutive selected rows in each class have gap at least \(\lfloor A\rfloor+1>A\) and hence the same transfer numerator cannot vanish. The logarithmic loss \(\log(2X^A)\) is still \(o(L)\). The finite extra factor \(\lfloor A\rfloor+1\) preserves the density-one conclusion (and divides the critical positive-density aperture by that factor as a sufficient bound).

## Exponentially wide menus of squarefree shifts

Fix \(0\le\theta<e\). In the high range \(L\ge X^\sigma\), the density-one result also clears **all nonzero squarefree shifts** with \(|c|\le \exp(\theta L)\) simultaneously, still at \(\Delta=o(1/\log X)\). At critical width \(\Delta=C/\log X\), a sufficient upper bound on the limsup owner fraction is the result of replacing \((\tau+1/e)\) in (1) by \(4(\tau+1/(e-\theta))\).

For a fixed prime, when owner rows \(n<m\) have gap at least \(4\), the transfer numerator \(c(m!/n!)-d\) cannot vanish: the product \(m!/n!\) then contains a multiple of \(4\), while \(|d|\) is squarefree. Use four index classes in the ordered owner rows as before. The transfer is divisible by \(p^e\) and bounded by \(2\exp(\theta L)(2X)^{m-n}\), giving a gap at least \(((e-\theta)L-\log2)/\log(2X)\) inside each class. This again multiplies prime counts by the asserted contact bound. If an owner exists, \(p^e\le (2X)!+\exp(\theta L)\) and \(p\ge e^L\), so \(L=O(X\log X)\) still follows from \(\theta<e\).

For menus consisting of all **odd** shifts of the same height, the same statement holds with factor \(2\) instead of \(4\), because the product of two consecutive integers is even. More generally for shifts free of every prime \(r_0\)-th power (\(r_0\) fixed), the factor \(2^{r_0}\) suffices. These are genuine high-prime owner restrictions despite exponentially many allowed shifts, but only for the prescribed two-generator prime family.
