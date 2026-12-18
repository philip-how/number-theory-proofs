# Growing numbers of exact prime-power witnesses in shifted factorials

*AI-assisted proof note. The shift is allowed to vary. This result does not prove infinitely many nonsquarefree values at any one prescribed squarefree shift.*

Fix an integer \(e\ge2\), a fixed reduced residue class \(a_0\bmod D\), and a constant \(0<\lambda\le3/(4(e+1))\). For sufficiently large \(X\), put
\[
 N=\big\lfloor(\log X)^{(e+1)/e}\big\rfloor,\qquad
 K=\left\lfloor\lambda\frac{\log X}{\log\log X}\right\rfloor .
\]
There are at least \(X^{1-\lambda(e-1/e)-o(1)}\) squarefree shifts \(c\in[X,2X]\), \(c\equiv a_0\bmod D\), for which there exist \(K\) distinct primes \(p_i\in[N,2N]\) and \(K\) distinct physical rows \(n_i\) with
\[
 \lceil p_i/2\rceil\le n_i<p_i,\qquad v_{p_i}(n_i!+c)=e .
\]
In particular, at square depth, \(\lambda=1/4\) gives \(\lfloor\log X/(4\log\log X)\rfloor\) growing witnesses for at least \(X^{5/8-o(1)}\) squarefree shifts. The same proof works slightly beyond the displayed \(\lambda\) endpoint by the ultrasmooth-modulus theorem below. An elementary version gives the claim for \(0<\lambda<1/(2(e+1))\).

## Select distinct primes and physical rows

The [late factorial image bound](factorial-residues-prime-power-girth.md) gives
\[
 \#\{n!\pmod {p^e}: \lceil p/2\rceil\le n<p\}
 \ \gg_e (p/\log p)^{e/(e+1)} .
\]
For each of the \(P\asymp N/\log N\) primes in \([N,2N]\), select exactly \(R\asymp_e (N/\log N)^{e/(e+1)}\) distinct unit residues and retain one late representative row per residue. Use a sufficiently small fixed constant in \(R\) to make this possible for every prime. Then \(R/K\to\infty\), since \(R\asymp_e\log X/(\log\log X)^{e/(e+1)}\). For any \(K\) distinct primes, the greedy selection of one row at each prime while avoiding earlier rows gives at least \((R-K)^K\) assignments of distinct rows.

## Count squarefree shifts with exact depths

For one assignment use the Chinese remainder theorem on \(c\equiv-n_i!\pmod {p_i^e}\) and the fixed initial congruence. This gives a reduced class modulo \(Q=D\prod_{i=1}^K p_i^e\), where \(p_i\nmid D\) for sufficiently large \(X\). We have \(Q\le X^{(e+1)\lambda+o(1)}\), and the largest prime-power factor of \(Q\) is polylogarithmic in \(X\).

We use [Mangerel, *Squarefree Integers in Arithmetic Progressions to Smooth Moduli*, Theorem 1.5 and its all-ultrasmooth-moduli refinement](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/squarefree-integers-in-arithmetic-progressions-to-smooth-moduli/775AB0CC7F91196125280810A63F0FD1): there is \(\kappa>0\) such that the cited squarefree asymptotic holds in every reduced class for \(Q\le X^{3/4+\kappa}\) when the complete prime-power factors of \(Q\) are \(X^\eta\)-bounded for a fixed sufficiently small \(\eta>0\). Apply it at \(X\) and \(2X\), using the fixed positive exponent margin in our range. The main density is bounded below by \(6/\pi^2\), since it is \(\prod_{\ell\nmid Q}(1-\ell^{-2})\) times the density of the progression. Hence the squarefree count in the assigned class is \(\gg X/Q\), uniformly. In the elementary range, the same follows from Möbius inversion with error \(O(\sqrt X)\).

For a selected \(p_i\), a hit of depth \(e+1\) removes just one of the \(p_i\) lifts of this class. Even without a squarefree restriction that removes only \(O(X/(Qp_i)+1)\) shifts. The summed cost is \(O(XK/(QN)+K)=o(X/Q)\), since \(K/N\to0\) and \(Q\le X^{3/4+o(1)}\). This gives the exact-depth result for each assignment. Write \(u(c)\) for the number of assignments that succeed for squarefree \(c\) in the fixed initial class; then
\[
 S:=\sum_c u(c)
 \gg X\binom PK \left(\frac{R-K}{(2N)^e}\right)^K
 = X^{1-\lambda(e-1/e)-o(1)}
\]
where the last equality specifies the exponential scale of the lower bound. Indeed \(\log P=((e+1)/e+o(1))\log\log X\) while \(\log R\) and \(\log K\) are both \((1+o(1))\log\log X\). The constant \(D\) is absorbed.

## Bound multiplicity when the number of witnesses grows

Let \(m(c)\) count all primes in the interval for which \(c\) matches any one of the selected unit residues, without demanding squarefreeness, exactness, or distinct rows. Each prime supplies at most one of its representative rows, so \(u(c)\le\binom{m(c)}K\). Choose a fixed small \(\delta>0\) with \((1+\delta)(e+1)\lambda<1\), and put \(T=\lceil(1+\delta)K\rceil\). If \(m\ge T\), then \(\binom mK\le\binom TK\binom mT\). A \(T\)-fold assignment has modulus \(<X\), and its class contains at most \(2X/\prod p_i^e\) shifts irrespective of squarefreeness. Consequently
\[
 \sum_{c:\,m(c)\ge T}u(c)
 \ll X\binom TK\binom PT(R/N^e)^T
 \le X^{1-(1+\delta)\lambda(e-1/e)+o(1)}
 =o(S).
\]
For \(m(c)<T\), the multiplicity is at most \(\binom TK=\exp(O(K))=X^{o(1)}\). Hence there are at least \(X^{1-\lambda(e-1/e)-o(1)}\) distinct shifts, as claimed.

This extends the [earlier fixed-number count](factorial-residues-prime-power-girth.md#a-count-of-squarefree-shifts-with-several-late-witnesses). The factorial image input is unchanged. The new part is that the number of **distinct exact-depth witnesses grows**, and the counting argument remains uniform at that scale without discarding the distinct-row requirement. None of the counted primes is forced to recur as the shift changes.


## A common shift for several factorial sequences

One can prescribe finitely many types \((b_i,e_i)\), with distinct fixed integers \(b_i\) and depths \(e_i\ge2\). Suppose \(B=\{b_i\}\) is squarefree-admissible: for every prime \(\ell\), the classes \(-b_i\bmod\ell^2\) do not fill the residue space. Choose positive \(\lambda_i\) with
\[
 \sum_i(e_i+1)\lambda_i\le 3/4 .
\]
Then at least
\[
 X^{\,1-\sum_i\lambda_i(e_i-1/e_i)-o(1)}
\]
integers \(c\in[X,2X]\) have **all** \(c+b_i\) squarefree, and for every \(i\) the sequence \(n!+c+b_i\) has at least \(\lfloor\lambda_i\log X/\log\log X\rfloor\) distinct late witness rows at exact depth \(e_i\). All selected rows and primes can be made distinct across the types as well. For example, take \(B=\{-1,0,1\}\), ask for witnesses at \(b=\pm1\) with \(e=2\), and use \(\lambda=1/8\) for each of those two types. At least \(X^{5/8-o(1)}\) common positive translates then have **all three** shifts \(c-1,c,c+1\) squarefree and at least \(\lfloor\log X/(8\log\log X)\rfloor\) late exact-square witnesses on **each** signed factorial sequence. A member of \(B\) need not have any witness condition.

For the proof, use a separate prime band \([N_i,2N_i]\) for each type, with \(N_i=C_i(\log X)^{(e_i+1)/e_i}\). The positive constants \(C_i\) are spaced so that even the row ranges \([N_i/2,2N_i]\) are disjoint when the depth is the same. Different depths already give disjoint ranges for sufficiently large \(X\). At a prime \(p\) in band \(i\), discard any representative row with \(n!\equiv b_j-b_i\bmod p\) for some \(b_j\in B\); such a row would make \(c+b_j\) a nonunit in the assigned class. The [averaged bound for factorial fibres](factorial-residue-fibre-average.md) gives maximal tame fibre at most \(N_i^{5/8}\) for all but \(o(N_i/\log N_i)\) primes in the band. The discarded rows at a good prime are \(o(R_i)\), because \(R_i\asymp (N_i/\log N_i)^{e_i/(e_i+1)}\). Thus the greedy distinct-row count is unchanged up to constants.

Choose a fixed large \(Z\) and a feasible class of \(c\) modulo \(\prod_{\ell\le Z}\ell^2\). This fixes \(v_\ell(c+b_j)\) to 0 or 1 for every small prime and every \(j\). The assignment and this initial class specify a class modulo \(Q\), with \(\log Q\le(3/4+o(1))\log X\) and polylogarithmic complete prime-power factors. For each \(j\), let \(d_j\) be the fixed product of small primes dividing \(c+b_j\). In the assignment class, \(w_j=(c+b_j)/d_j\) occupies a **reduced** class modulo \(Q/d_j\). Indeed the chosen small-prime digits force exact valuations, and the discarded rows ensure all the newly assigned primes are units for \(c+b_j\). The interval for \(w_j\) has length \(X/d_j+O(1)\). Mangerel's asymptotic applies at this scale and gives the squarefree proportion
\[
 \prod_{\ell\nmid Q/d_j}(1-\ell^{-2})+o(1)
 = 1-O\!\left(\sum_{\ell>Z}\ell^{-2}\right)+o(1)
\]
within the assignment class. Since \(w_j\) is coprime to \(d_j\), this is the proportion for \(c+b_j\) itself. For fixed sufficiently large \(Z\), a union bound over \(j\) leaves a positive proportion valid for all the shifts. Subtract the exceptional lifts to \(e_i+1\) as before; the total cost relative to \(X/Q\) is \(O(\sum_i K_i/N_i)+o(1)\).

Finally the first moment is the product over the bands of the previous lower moment factors, with a single initial factor \(X\). For each band separately, eliminate shifts with \(m_i(c)\ge T_i=\lceil(1+\delta)K_i\rceil\) by the higher moment in **that** band and the original moment in all other bands. A common sufficiently small \(\delta>0\) leaves the upper-count CRT moduli below \(X\). Each exceptional upper moment gains \(X^{-\delta\lambda_i(e_i-1/e_i)+o(1)}\) against the lower moment, and there are finitely many bands. The remaining multiplicity is \(X^{o(1)}\), proving the count. All translates in this result move with \(X\); no fixed translate is certified to recur.


## A tradeoff that allows more witnesses

Fix a depth \(e\ge2\) and nonnegative \(\alpha,\beta\), not both zero, with \(e\alpha+(e+1)\beta\le3/4\). At least
\[
 X^{\,1-e\alpha-(e-1/e)\beta-o(1)}
\]
squarefree shifts in \([X,2X]\) have
\[
 (\alpha+\beta)\frac{\log X}{\log\log X}-O(1)
\]
distinct exact-depth-\(e\) late witnesses. The first \(\lfloor\alpha\log X/\log\log X\rfloor\) witnesses lie at prime size \(\asymp\log X\); the others use the earlier larger band. For \(e=2\) this permits \(3/8\) instead of \(1/4\) in the witness coefficient, with a smaller lower bound \(X^{1/4-o(1)}\) for the number of shifts.

For the smaller band take distinct primes in \([A\log X,(3/2)A\log X]\) with \(A\) sufficiently large in terms of \(\alpha\); the prime number theorem supplies enough. Prescribe one distinct row per prime in the common late interval \([0.8 A\log X,0.9 A\log X]\). Impose this **single** CRT assignment on every counted shift. Its modulus has size \(X^{e\alpha+o(1)}\), and its cost in the lower count is exactly this power of \(X\). The larger-band assignments of the first proof still range over all distinct choices and cost \(X^{(e-1/e)\beta+o(1)}\) after the same multiplicity control. The total lower-count modulus is \(X^{e\alpha+(e+1)\beta+o(1)}\), so the same squarefree asymptotic and subtraction of deeper lifts apply. The upper-count modulus also includes the fixed assignment, and the higher moment in the larger band still gains a power of \(X\). For \(\beta=0\) no moment bound is needed.

This tradeoff also works for the simultaneous shifts above. For each prescribed prime in the smaller band, reserve a disjoint row block of length \(|B|^2+2\) instead of a single row. There is a nonforbidden row in it: if all factorial residues in the block belonged to the finite set \(\{b_j-b_i\bmod p\}\), their consecutive ratios, which are distinct labels \(n+1\), would lie in a quotient set of size at most \(|B|^2\). The common late interval has room for these blocks. Use distinct prime and row bands across the finitely many types. Replace the combined modulus-cost condition by \(\sum_i(e_i\alpha_i+(e_i+1)\beta_i)\le3/4\) and the count exponent loss by \(\sum_i(e_i\alpha_i+(e_i-1/e_i)\beta_i)\).


## Prime translating constants

The one-assignment construction also gives prime \(c\), with a different modulus range. Fix \(e\ge2\) and \(0<\lambda<1/(2e)\). Using the [checked Dirichlet GRH input](https://math.mit.edu/~drew/erh/index.html), for all large \(X\) there are at least \(X^{1-e\lambda-o(1)}\) primes \(c\in[X,2X]\) with \(\lfloor\lambda\log X/\log\log X\rfloor\) distinct late factorial witnesses at exact depth \(e\). Choose the distinct rows and primes at scale \(A\log X\) as in the preceding subsection, and let \(Q\) be the product of their \(p^e\)'s. The assigned class is reduced, and \(Q\le X^{1/2-\delta}\) for some \(\delta>0\). The GRH prime-count estimate in reduced progressions gives \(\gg X/(\varphi(Q)\log X)\) primes in that class, since its uniform error \(O(\sqrt X\log^{O(1)}X)\) is smaller. For each prescribed \(p\), Brun–Titchmarsh bounds primes in the one forbidden lift modulo \(Qp\) by \(O(X/(p\varphi(Q)\log X))\); here \(Qp\le X^{1/2-\delta/2}\). Their total is \(o(X/(\varphi(Q)\log X))\), so the surviving primes have all the prescribed exact depths.

There is an unconditional sparse-scale version. For each integer \(K\to\infty\), use \(K\) distinct primes \(p\asymp A K\log K\) and distinct late rows in their common late interval. Impose exact unit lifts modulo \(p^{e+1}\) directly. The resulting modulus is \(Q=\exp((e+1+o(1))K\log K)\). Adjoin a congruence modulo 3 so the reduced CRT representative lies in \([Q,3Q)\). [Linnik's theorem](https://arxiv.org/abs/0906.2749) gives a prime \(c\) in that progression with \(Q\le c\ll Q^{L}\) for an absolute admissible exponent \(L\). Thus there are arbitrarily large prime \(c\) with at least \((1/(L(e+1))-o(1))\log c/\log\log c\) exact witnesses. This does not prescribe a dyadic interval for those primes or give recurrence at one fixed \(c\).
