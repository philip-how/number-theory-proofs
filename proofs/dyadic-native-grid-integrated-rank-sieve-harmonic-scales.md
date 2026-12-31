# Integrated primitive-grid incidence and harmonic-scale private native banks

This sharpens the preceding [private superquadratic grid versus weighted rank pressure theorem](dyadic-native-grid-private-superquadratic-or-rank-pressure.md). The new ingredient is a **per-prime dyadic integrated incidence bound**, with weight only loglog(rank)/rank instead of log(rank)/rank. It requires the same elementary one-variable interval sieve as the earlier native-grid proof, but no global prime-bank count, no GRH or ABC. Consequences concern actual native prime-grid hits and harmonic measure on height scales.

Fix even \(a\ge2\), odd \(|b|>1\), \(\gcd(a,b)=1\), and \(S=\{p\text{ odd}:p\nmid ab,\ b\in\langle a\bmod p\rangle\}\), \(d_p=\operatorname{ord}_p(a)\). For dyadic \(T=2^J\), let \(U=\lfloor T/3\rfloor\). Use the actual grid \(1\le n\le U,\ T/2<r\le T\) with r prime; restricting to the fixed progressions used to stabilize finitely many unbounded-contact primes only decreases hit counts. A hit of p means \(a^n\equiv b^r\bmod p\), hence an actual divisor of \(a^n-b^r\). The coordinates (n,r) are always coprime.

Write \(h_p(T)\) for the number of these grid hits. The principal incidence estimate, valid with **no finite-contact premise**, is: for every fixed or variable bound \(K\ge2\),
\[
\boxed{\displaystyle
\sum_{\substack{J\ge1,\ T=2^J\\U<d_p\le KT^2}}
\frac{h_p(T)}{T^2}
\ll \frac{K+\log\log(3d_p)}{d_p}.
}\tag{1}
\]
The implied constant is absolute. The finitely many small ranks may harmlessly be absorbed by enlarging this constant. Crucially the summation includes all dyadic scales in the stated rank range.

## 1. Fixed shortest lattice basis

Use the actual tame relation lattice
\[
\Lambda_p=\{(i,j)\in\mathbb Z^2:a^i\equiv b^j\bmod p\},
\]
of determinant \(d=d_p\), with projection onto the j-coordinate all of \(\mathbb Z\). Choose a nonzero shortest vector v in the integer norm \(\ell=\max(3|v_1|,|v_2|)\); it is lattice primitive and extends to basis v,w. The elementary index-d collision box of side \(O(\sqrt d)\) gives \(1\le\ell\ll\sqrt d\). For sufficiently large d, \(m=|v_2|>0\), since a horizontal relation has \(|v_1|\ge d\). The projection property gives \(\gcd(m,w_2)=1\).

Use this **same fixed basis** for every T. Any actual grid point x has \(\ell\le\max(3n,r)\le T\), and its coordinates \(x=i v+j w\) satisfy
\[
|j|=\frac{|\det(v,x)|}{d}
\le\frac{|v_1|r+|v_2|n}{d}\le\frac{2\ell T}{3d}.\tag{2}
\]
On each fixed j line, there are at most \(O(T/\ell)\) consecutive i candidates (restrict whichever coordinate realizes the norm of v; use \(T\ge\ell\) to absorb rounding). Also \(U<d\) gives \(T\le3(d+1)\) and consequently \( |j|\ll\ell\).

## 2. Central and nonreduced lines

For j=0, a primitive positive grid hit must be exactly v or −v, because multiples of an integer vector have coprime coordinates only at multiplier ±1 and integer-primitive v. Its prime coordinate r uniquely specifies at most one dyadic range (T/2,T]. Its normalized hit weight is then \(1/T^2\le K/d\) by the upper rank cutoff in (1).

For j≠0, r along its line occupies one residue modulo m, reduced iff \(\gcd(j,m)=1\). If nonreduced and r prime then r must divide m (since \(r=i v_2+jw_2\)), so \(r\le m\le\ell\) and \(T<2r\le2\ell\). The presence of a nonzero j in (2) then implies \(d\ll\ell^2\); combining this with \(\ell\ll\sqrt d\) shows d and \(\ell^2\) comparable. In this regime \(T\in[\ell,2\ell]\), only O(1) dyadic scales, with O(1) possible j by (2) and O(1) i per line. Their combined normalized contribution is \(O(\ell^{-2})=O(d^{-1})\). This step does not assume all nonreduced lines have a hit.

## 3. Reduced line summation

Set \(f(m)=m/\varphi(m)\). The elementary interval sieve already proved in the native-growth paper gives, on a reduced line with \(O(T/\ell)\) consecutive i choices,
\[
\#\text{prime-r hits}\ll
 \frac{f(m)T}{\ell\log(2+T/\ell)}.\tag{3}
\]
This form is valid uniformly for \(T/\ell\ge1\). When the ratio remains bounded the raw O(1) bound suffices. Otherwise apply the one-variable sieve to an interval of comparable length, with one forbidden residue for each small prime not dividing m. Actual prime values \(r>T/2\) exceed the small sieve primes, since the interval parameter is O(T) and the sieve range is a sufficiently small power of it. The prime-to-m Euler product gives the factor \(f(m)\), as in the earlier explicit proof.

Fix reduced j≠0. Equation (2) requires \(T\ge \tfrac32 |j|d/\ell\). Divide (3) by \(T^2\), and sum geometrically over dyadic T beyond this lower bound (even ignoring the upper cutoff). This costs at most
\[
\frac{C f(m)}{|j| d\,\log(2+|j|d/\ell^2)} .\tag{4}
\]
Since \(\ell\ll\sqrt d\), the quotient \(D=d/\ell^2\) is bounded below by a positive absolute constant. Sum (4) over \(1\le|j|\ll\ell\), \((j,m)=1\).

Here is the needed uniform coprime-index bound, including short j intervals. For each dyadic j-size \(H=2^k\ge1\), the earlier elementary interval sieve for the single forbidden residue 0 modulo small primes dividing m gives
\[
f(m)\#\{H\le j<2H:(j,m)=1\}
\ll H\left(1+\frac{\log\log(3m)}{\log(2H)}\right).\tag{5}
\]
Indeed for large H, sieve primes \(\ell'\mid m,\ \ell'\le y=H^\kappa\) with fixed sufficiently small \(\kappa>0\). After multiplying by f(m), the missing Euler factors are \(\prod_{\ell'\mid m,\ell'>y}(1-1/\ell')^{-1}\). Put \(Y=\max(2,\log(3m))\). Factors exceeding Y have bounded product because \(\omega(m)\le(\log m)/\log2\), so their reciprocal sum is O(1). Factors in \(y<\ell'\le Y\) have product at most the Mertens product ratio \(O(\max(1,\log Y/\log(2y)))\). This gives (5) since \(\log(2y)\asymp_\kappa\log(2H)\). For bounded H the raw count and the standard bound \(f(m)\ll\log\log(3m)\) give the same statement. The Mertens estimate here is only the classical multiplicative harmonic-product bound.

On a dyadic j band size \(H=2^k\), the denominator in (4) without d is bounded below by a fixed positive multiple of \(H(k+1)\), since \(D\gg1\). By (5), the total of (4) over all reduced j and signs is
\[
\ll\frac1d\sum_{0\le k\ll\log(3\ell)}
\left(\frac1{k+1}+\frac{\log\log(3m)}{(k+1)^2}\right)
\ll \frac{\log\log(3d)}d.
\]
Combining central, nonreduced and reduced estimates proves (1).

## 4. Private incidence at harmonic-almost-all dyadic scales

Now suppose the subset E of unbounded individual native contact primes is finite, and assume the weaker weighted rank convergence
\[
\sum_{p\in S\setminus E}\frac{\log\log(3d_p)}{d_p}<\infty.\tag{6}
\]
Use the genuine fixed E-stabilized grid and growing freeze \(Z(T)=\lfloor c_0(\log T)^{2/3}\rfloor\) from the preceding private-grid theorem. As proved there, its grid size is \(\asymp_{a,b,E}T^2/\log T\), and all but \(o(T^2/\log T)\) actual grid rows need an unfrozen native p with \(d_p>Z(T)\). This derives from the weighted collision bound on the complete frozen product and the congruence \(V\equiv\pm(a^n-b)\bmod r\), not from (6).

For \(K\ge2\) define
\[
H_J(K)=T^{-2}\sum_{\substack{p\in S\setminus E\\U<d_p\le KT^2}}h_p(T),
\qquad T=2^J.
\]
By Tonelli's theorem for nonnegative summands and (1), condition (6) implies
\[
\sum_{J\ge1}H_J(K)<\infty
\]
for each fixed K, since (6) also implies convergence of \(\sum1/d_p\). Choose increasing thresholds \(J_k\to\infty\) with \(\sum_{J\ge J_k}H_J(k+2)\le2^{-k}\), and set \(K_J=k+2\) on \(J_k\le J<J_{k+1}\). Then \(K_J\to\infty\) and \(\sum_J H_J(K_J)<\infty\). Choose \(\epsilon_J\to0\) by a second tail diagonal: on intervals starting sufficiently late for the tail sum to be at most \(2^{-h}/h\), use \(\epsilon_J=1/h\). The exceptional set
\[
\mathcal E_{\rm scale}=\{J:JH_J(K_J)>\epsilon_J\}
\]
has finite harmonic measure
\[
\boxed{\sum_{J\in\mathcal E_{\rm scale}}1/J<\infty.}\tag{7}
\]
Indeed each such block contributes at most h times its H-tail. The finitely many initial scales are irrelevant.

On every remaining dyadic scale \(J\to\infty\), middle-rank native hits \(U<d_p\le K_J T^2\) are \(o(T^2/\log T)\). Unfrozen low-rank native hits \(Z(T)<d_p\le U\) are also \(o(T^2/\log T)\) on **all** scales, by the per-r prime progression bound and convergence of \(\sum1/d_p\) in the growing tail. Thus all but o(grid) actual rows admit a private native prime with \(d_p>K_JT^2\). Distinct rows have distinct choices since two independent grid vectors have determinant of magnitude \(<2T^2\), and coprime dependent positive rows coincide. Every chosen p is an actual native prime with \(\log p\le C_*T\) for fixed \(C_*\), and since \(p>d_p>T\ge r\) its valuation in the grid row is precisely \(s_b(p)\). Its primitive actual relation spans all tame relations in an integer box of radius \(c K_JT\) by the same determinant argument as the preceding theorem.

Thus convergence of the doubly-logarithmically weighted rank series forces genuine superquadratic native private incidence in almost every grid row on every sufficiently large dyadic scale outside a set of finite harmonic measure. This is weaker in scale uniformity than the preceding all-scale result under \(\sum\log d/d<\infty\), but requires a strictly weaker summability hypothesis and no local or global bank counting bound.

## 5. Unconditional dyadic block rank-pressure consequence

Without (6), fix \(K\ge2\). For a large integer M and \(J\in[M,2M]\), let \(\mathcal B\) consist of scales with fewer than \(\eta T^2/\log T\) native private grid primes at \(d_p>KT^2\), for a sufficiently small fixed \(\eta>0\). By the actual-grid unfrozen-contact necessity, the other native ranks \(Z(T)<d_p\le KT^2\) then hit at least a fixed positive fraction of the grid at each such scale. Sum normalized by \(T^2\) over \(\mathcal B\). For lower ranks \(Z(T)<d_p\le U\), the bound \(O(T^2/(d_p\log T))\) gives at most a fixed multiple of the reciprocal-rank mass of the combined rank band, because \(\sum_{J=M}^{2M}1/J\ll1\). For middle ranks, (1) gives their integrated mass. All contributing primes have \(c M^{2/3}<d_p\le K2^{4M}\) and \(\log p\le C_*2^{2M}\), by the growing freeze and grid size. Consequently
\[
\boxed{\displaystyle
\sum_{\substack{p\in S\setminus E,\ \log p\le C_*2^{2M}\\
c M^{2/3}<d_p\le K2^{4M}}}
\frac{K+\log\log(3d_p)}{d_p}
\gg_{a,b,E}\sum_{J\in\mathcal B}\frac1J .}
\tag{8}
\]
The constant can be taken uniform in fixed K≥2. In particular absence of private rank-\(KT^2\) incidence on a positive fraction of dyadic scales in arbitrarily large such blocks forces definite weighted rank mass in the specified finite rank bands. Selecting disjoint bands along such a sequence proves divergence of \(\sum \log\log(3d_p)/d_p\). More directly, if private incidence fails on a set of dyadic scales with divergent harmonic measure, (6) is impossible by the preceding theorem (use eventually \(K_J\ge K\)).

No convergence or divergence of that rank series is asserted for an unrestricted actual native bank; this is a stronger necessary disjunction under finite E. No fixed-shift squarefree-infinitude or eventual-good exclusion is proved.
