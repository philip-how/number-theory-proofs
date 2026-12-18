# Small squarefree parts of shifted factorials are rare

*Research note, December 2026. Partial progress related to [Erdős #1102](https://www.erdosproblems.com/1102). AI-assisted derivation; no priority claim.*

For a nonzero integer \(m\), its positive parity kernel is the product of primes occurring to odd exponent in \(|m|\).

**Theorem.** Fix \(r\ge0\). For every fixed \(C>0\), at most \(O_{r,C}((\log X)^3)\) indices \(n\le X\) admit an integer shift \(c\) with \(0<|c|\le n^r\), \(n!+c\ne0\), and parity kernel of \(n!+c\) at most \(n^C\). More generally, if \(0<\eta\le1/2\) is fixed, the number of rows admitting any such shift with parity kernel at most \(\exp(\eta(\log n)^2/\log\log n)\) is at most \(X^{2\eta+o(1)}\), and is \(o(X)\) even at \(\eta=1/2\). Here and below the exponential cutoffs are for \(n\ge3\); omitting finitely many indices does not affect the conclusions.

This controls the size of the squarefree part, not whether the value is squarefree. In particular it does not exclude isolated prime-square divisors of moderate size.

## 1. Few possible small discriminants

Ignore finitely many small \(n\). For each exceptional index \(X\le n\le2X\), choose just one admissible shift \(c_n\), then write
\[
B_n=1+n!/c_n=D_n z_n^2,
\]
with \(D_n\) a signed squarefree integer and \(z_n\in\mathbb Q_{>0}\). For every prime \(\ell\le X/(2r+3)\), we have \(v_\ell(n!)>v_\ell(c_n)\) for sufficiently large \(X\). For \(\ell\le\sqrt X\) the factorial valuation is at least of order \(\sqrt X\), while that of \(c_n\) is \(O_r(\log X)\). For \(\sqrt X<\ell\le X/(2r+3)\), they are at least \(\lfloor2r+3\rfloor\) and at most \(2r+o(1)\), respectively. At \(\ell=2\) the difference is at least three. Consequently \(D_n\equiv1\pmod 8\) and the quadratic character of \(D_n\) is \(1\) at every prime \(\ell\le X/(2r+3)\). In particular \(D_n\) is an odd fundamental discriminant, or \(1\).

Write \(y=X/(2r+3)\). Let \(\Psi(M,y)\) count the \(y\)-smooth positive integers up to \(M\), and use their indicator as coefficients in the ordinary large sieve for primitive Dirichlet characters. For every admitted discriminant \(D\) the character sum equals \(\Psi(M,y)\), since the character is \(1\) on every prime at most \(y\). With \(M=\lfloor Q^2\rfloor\), the large sieve bounds the number of such \(D\) with \(|D|\le Q\) by
\[
O\!\left(\frac{M+Q^2}{\Psi(M,y)}\right).
\]
The trivial character for \(D=1\) may simply be counted separately. For \(Q=X^A\) with fixed \(A>0\), this is \(O_A(1)\) by the fixed-parameter Dickman asymptotic.

For the growing cutoff use \(Q=X^{r+1}\exp(\eta(\log(2X))^2/\log\log(2X))\). The uniform Dickman estimate and de Bruijn asymptotic (see [Hildebrand and Tenenbaum, *Integers without large prime factors*](https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf), Theorems 1.1 and 2.1 and Lemma 2.2) give
\[
\Psi(M,y)\sim M\rho(u),
\qquad -\log\rho(u)=u(\log u+\log\log u-1+o(1)),
\quad u=\frac{\log M}{\log y}.
\]
Indeed here \(\log M=O((\log X)^2/\log\log X)\) and \(y\asymp_r X\), well inside the uniform range. The number of candidate \(D\) is at most \(X^{2\eta+o(1)}\). At \(\eta=1/2\), more precisely \(u=\log X/\log\log X+O_r(1)\), so the bound is
\[
X\exp\!\left(-(1+o(1))\frac{\log X}{\log\log X}\right).
\]
Multiplication by any fixed power of \(\log X\) still gives \(o(X)\).

## 2. Uniform multiplicity of a fixed discriminant

Fix a candidate \(D\) and a short interval \([N,N+H]\subseteq [X,2X]\), with \(H\le cN/\log N\) for a sufficiently small absolute \(c>0\). The argument below is the local root-label method from the [polynomial–factorial note](../source/factorial-polylog-bound.tex), with losses uniform in \(D\).

For a prime \(p\) write \(e_p=v_p(N!)\), and for a solution index \(i\) write \(c_i=c_{n_i}\), \(z_i=z_{n_i}\). First retain only one index for each \(z_i\). This loses at most a bounded factor depending on \(r\): if \(z_i=z_j\) at a fixed \(D\), then \(B_{n_i}=B_{n_j}\), hence \(n_i!/c_i=n_j!/c_j\). For \(n_i<n_j\) in the block, the factorial ratio is at least \(X^{n_j-n_i}\) and at most \((2X)^r\), so the gap is bounded in terms of \(r\). If \(e_p>v_p(c_i)\), then \(D,z_i\) are \(p\)-adic units and \(Dz_i^2\equiv1\pmod{p^{e_p-v_p(c_i)}}\). The two roots \(\pm D^{-1/2}\) are in \(\mathbb Q_p\): for odd \(p\) this follows from a simple root modulo \(p\), and for \(p=2\) from \(D\equiv1\pmod8\). Assign \(i\) the nearer root in the \(p\)-adic metric. Its distance valuation is at least \(e_p-v_p(c_i)-1_{p=2}\), since the root separation has valuation \(0\) for odd \(p\) and \(1\) for \(p=2\). If \(e_p\le v_p(c_i)\) we may assign either label arbitrarily; when neither root is needed, use arbitrary binary labels for everyone at that prime.

Define the agreement weight of a pair to be the sum of \(e_p\log p\) over primes where the two labels match. For two distinct indices, the agreement weight is at most
\[
L=\tfrac12\log((N+H)!)+O_r(\log X).
\]
Indeed, \(c_i z_i\) is an integer because its square is \(c_i(n_i!+c_i)/D\), an integer by the definition of \(D\). The nonzero integer \(c_i c_j(z_i-z_j)\) is divisible to the extent of all matching labels, with total lost logarithmic weight at most \(\log|c_i c_j|+\log 2\). This also covers arbitrary labels, as their weight is at most the corresponding \(v_p(c_i)\log p\) or \(v_p(c_j)\log p\). For genuine matching labels the bound follows from the ultrametric inequality. The archimedean size of the integer is \(X^{O_r(1)}\sqrt{(N+H)!}\), uniformly in \(|D|\ge1\).

Keep the larger class of indices with the same label at \(2\), losing at most half. For \(k_0\) retained indices, the total agreement over ordered pairs, including the diagonal, is at least \(k_0^2(W+w_2)/2\), where \(W=\log(N!)\) and \(w_2=v_2(N!)\log 2\). This uses the fact that two classes give at least half of all ordered pairs agreeing at each prime, and all pairs agree at \(2\). The upper bound is \(k_0 W+k_0(k_0-1)L\). Since \((W+w_2)/2-L\gg N\) by the choice of \(H\), this yields \(k_0=O_r(\log X)\). Covering \([X,2X]\) by \(O(\log X)\) short intervals gives \(O_r((\log X)^2)\) rows for each \(D\), **uniformly in \(D\)**.

If the parity kernel of \(n!+c_n\) is at most \(Y\), then \(|D_n|\le |c_n|Y\). Both choices of \(Q\) above accommodate this factor (take any \(A>C+r\) for the polynomial cutoff). Multiply the candidate count by the uniform multiplicity bound and sum dyadic intervals. This gives \(O_{r,C}((\log X)^3)\) in the polynomial case, and the asserted estimates for growing cutoffs.

In particular, for almost all \(n\), simultaneously for every integer shift \(0<|c_n|\le n^r\), there is no square divisor \(a^2\mid n!+c_n\) with
\[
a\ge \sqrt{n!+c_n}\exp\!\left(-\frac{(\log n)^2}{4\log\log n}\right).
\]
Such a divisor would bound the parity kernel by \((n!+c_n)/a^2\), putting \(n\) in the exceptional set at \(\eta=1/2\). No bound on isolated square divisors of moderate size is implied.

## 3. A pointwise cutoff using the least quadratic nonresidue

There is also a weaker-in-size but **pointwise** restriction. Fix \(A\ge0\) and \(\epsilon>0\). For every sufficiently large \(n\), uniformly for \(0<|c|\le n^A\), let \(D\) be the signed squarefree representative of the rational square class \(1+n!/c\), as above. Then
\[
 D=1\quad\text{or}\quad |D|\gg_{A,\epsilon}n^{4\sqrt e-\epsilon}.
\]
The exceptional \(D=1\) is impossible for negative \(c\). If \(K=\operatorname{sf}(n!+c)\) and \(K_c=\operatorname{sf}(|c|)\), the exact relation is \(|D|=KK_c/\gcd(K,K_c)^2\), so \(K\ge |D|/K_c\). For fixed \(c\) this improves to \(K=|D|K_c\), since \(1+n!/c\) is integral and prime to \(c\) for all sufficiently large \(n\). In particular, for any fixed negative \(c\), every square divisor \(a^2\) of \(n!+c\) obeys
\[
 a\ll_{c,\epsilon}\frac{\sqrt{n!+c}}{n^{2\sqrt e-\epsilon}} .
\]
For fixed positive \(c\) this bound holds away from the exceptional equation \(n!/c+1=y^2\).

Indeed the local argument in Section 1 gives \(D\equiv1\bmod 8\) and \(\chi_D(m)=1\) for all positive integers \(m\le n/(2A+3)\). If \(D\ne1\), then \(D\) is an odd fundamental discriminant, and the nonprincipal primitive character has cubefree conductor \(|D|\). The Burgess–Vinogradov bound for the least character nonresidue is \(O_\eta(|D|^{1/(4\sqrt e)+\eta})\) for any \(\eta>0\) (see [Lau and Wu, *On the least quadratic non-residue*](https://hkumath.hku.hk/~yklau/p/34.pdf), introduction, immediately after (1.5)). Since that nonresidue must exceed \(n/(2A+3)\), inversion proves the claim. Under GRH for these Dirichlet characters, Ankeny's least-nonresidue bound \(O((\log|D|)^2)\) gives \(|D|\ge\exp(\kappa_A\sqrt n)\) for some \(\kappa_A>0\), still excepting \(D=1\). The estimates do not control intermediate prime-square divisors of the factorial translate.

For fixed positive \(c\), the square exception can be excluded on an explicit infinite subsequence. Take \(n=p-2\) with \(p\) prime and \((c(c+1)/p)=-1\). Such primes have relative density \(1/2\), because \(c(c+1)\) is not a square. Wilson's theorem gives \(n!\equiv1\bmod p\), so \(1+n!/c\) is a nonresidue modulo \(p\).


## 4. Sharper conditional pointwise bounds for fixed shifts

For a fixed \(c\ne0\), the character argument has no loss in the length of the interval: for every sufficiently large \(n\), \(1+n!/c\) is a square unit at every prime \(p\le n\). Indeed, outside the fixed prime factors of \(2c\) this follows from \(n!\equiv0\pmod p\); at primes dividing \(2c\) the valuation of \(n!/c\) tends to infinity. Thus all primes up to \(n\) split in \(\mathbb Q(\sqrt D)\) when \(D\ne1\). Under Dirichlet GRH, [Carneiro, Milinovich, Quesada-Herrera and Ramos, Corollary 7(i)](https://arxiv.org/html/2404.08380v2) put the first nonresidue of an order-two Dirichlet character of conductor \(q\) at most \((0.7615+o(1))(\log q)^2\). It applies here to the signed fundamental discriminant \(D\) and \(q=|D|\), including composite conductors. All primes up to \(n\) have character value \(+1\), so \(|D|\to\infty\) along nontrivial signed kernels and \(\log|D|\ge (1/\sqrt{0.7615}-o(1))\sqrt n\). Hence every square divisor \(a^2\mid n!+c\) satisfies
\[
 a\le\sqrt{n!+c}\exp\!\bigl(-(1/(2\sqrt{0.7615})-o(1))\sqrt n\bigr)
\]
outside \(D=1\). The unconditional bound in §3 implies \(|D|\to\infty\) on these rows, so its use in the asymptotic inert-prime estimate causes no exception.

The pointwise restriction extends conditionally to every fixed exponent \(e\ge2\). Let \(E\) be the \(e\)-free representative of the rational \(e\)-th power class of \(1+n!/c\): its prime exponents are in \(\{0,\ldots,e-1\}\), with sign retained for even \(e\) and normalized positive for odd \(e\). Again \(1+n!/c\) is an \(e\)-th power unit in \(\mathbb Q_p\) at every prime \(p\le n\) for all large \(n\). At \(p\nmid ec\) apply Hensel's lemma at 1; at the finitely many primes dividing \(ec\), \(v_p(n!/c)>2v_p(e)\) eventually, so the stronger Hensel criterion applies. Accordingly \(E\) has no prime factors up to \(n\). For even \(e\) the possibility \(E=-1\) is excluded by the local condition at 2; thus \(E\ne1\) always has a prime factor \(q>n\).

Put \(K=\mathbb Q(\zeta_e)\) and \(L=K(E^{1/e})\). The prime \(q\) is unramified in \(K\) for large \(n\), and \(0<v_q(E)<e\) proves \(E\) is not an \(e\)-th power in \(K\). So the subgroup \(\mathrm{Gal}(L/K)\) of \(\mathrm{Gal}(L/\mathbb Q)\) contains a nonidentity element. Its conjugacy class projects to identity in \(\mathrm{Gal}(K/\mathbb Q)\). Under GRH for the Dedekind zeta function of \(L\), the [Lagarias–Odlyzko least-prime bound](https://www.numdam.org/item/10.5802/aif.3274.pdf), quoted as Theorem A there, puts an unramified prime in this class at most \(O((\log |d_L|)^2)=O_e((\log|E|)^2)\). The discriminant estimate follows from the discriminant of \(X^e-E\): the monic minimal factor of \(E^{1/e}\) over \(K\) has integral coefficients and its discriminant divides the binomial discriminant in \(\mathcal O_K\), and the relative field discriminant divides the former. Any prime in this class splits in \(K\) but not in \(L\). It is therefore \(>n\): at a split prime up to \(n\) all \(e\)-th roots of unity and an \(e\)-th root of \(E\) already lie in \(\mathbb Q_p\). This gives \(|E|\ge\exp(\kappa_e\sqrt n)\) for a positive constant \(\kappa_e\).

If \(a^e\mid n!+c\), let \(C=(n!+c)/a^e>0\). The integer \(c^{e-1}C\) has \(e\)-free representative \(E\), so \(C\ge |E|/|c|^{e-1}\). This yields a cutoff
\[
 a \ \le\ |c|^{(e-1)/e}(n!+c)^{1/e}\exp(-\kappa_e\sqrt n/e)
\]
away from the trivial \(e\)-th power class. It only concerns divisors near the upper endpoint, not the generic middle range.
