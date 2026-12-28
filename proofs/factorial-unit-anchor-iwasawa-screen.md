# An Iwasawa-theoretic exclusion at the central third and sixth factorial rows

AI-assisted partial research, 28 December 2026.

**Theorem.** Let $p\equiv1\pmod6$ be prime, and let $\lambda_p(K)$ denote the cyclotomic Iwasawa lambda invariant of $K=\mathbb Q(\sqrt{-3})$. If
$$p^2\mid n!\pm1,\qquad n\in\{(p-1)/3,\,2(p-1)/3,\,(p-1)/6,\,5(p-1)/6\},$$
then $\lambda_p(K)=1$.

In particular, every split prime of $K$ with $\lambda_p(K)>1$ is excluded from all four central unit-shift square contacts.

## Proof

Let $J$ denote the cubic Jacobi sum chosen to be a unit at the selected prime above $p$. The Gross–Koblitz formula gives
$$\Gamma_p(1/3)^3=J,\qquad \Gamma_p(2/3)^3=-J^{-1}.$$
The algebraic integer $J$ has norm $p$ and trace $L$, and the classical Eisenstein norm identity is
$$4p=L^2+27M^2$$
for some integer $M$. In the completion at the selected place, $\bar J=p/J$ and $L=J+\bar J$.

The ring of integers of $K$ has class number one. Gold's criterion, as stated in Theorem 3.5 of Stokes (2023), identifies $\lambda_p(K)>1$ with $J^{p-1}\equiv1\pmod {p^2}$ at the unit place, since $J$ generates the opposite prime ideal. Thus writing $q_p(J)=(J^{p-1}-1)/p\bmod p$, the exceptional condition is precisely $q_p(J)=0$. The cyclotomic lambda invariant is positive for a split prime.

At any ordinary row $n<p$, the gamma block lift is
$$\Gamma_p(n+1+ps)/\Gamma_p(n+1)\equiv1+ps(H_n-W_p)\pmod {p^2},$$
where $H_n=\sum_{i=1}^n i^{-1}\bmod p$ and $W_p=((p-1)!+1)/p\bmod p$. This follows by expanding one full block of nonmultiples of $p$ and then using continuity in $s$. The elementary factorial identity is $\Gamma_p(n+1)=(-1)^{n+1}n!$.

### Thirds

Write $n=j(p-1)/3$ for $j=1,2$. The block lift at $s=-j/3$ evaluates $\Gamma_p(1-j/3)$. An actual unit square contact makes $(n!)^3$ equal to $+1$ or $-1$ modulo $p^2$, so the cubic gamma identities imply $J\equiv\sigma\pmod p$ with $\sigma=\pm1$.

Suppose $\lambda_p(K)>1$. Then $J^{p-1}\equiv1\pmod {p^2}$. The unique lift of either sign solving $x^{p-1}=1\bmod p^2$ is that same sign, so $J\equiv\sigma\pmod {p^2}$. Taking its trace gives
$$L\equiv\sigma(1+p)\pmod {p^2}.$$
But $|L|\le2\sqrt p<p+1$, and no integer of absolute value at most $2\sqrt p$ can lie in either indicated residue class when $p\ge7$. Contradiction.

### Sixths

Put $m=(p-1)/6$ and $\delta=(-1)^{m+1}$. Gross–Koblitz and Hasse–Davenport imply
$$\Gamma_p(1/6)^6=\delta J^4,\qquad \Gamma_p(5/6)^6=\delta J^{-4}.$$
For instance, taking $\chi=\omega^{-m}$, the duplication identity is $\Gamma_p(1/6)=\bar\chi(4)\Gamma_p(1/3)^2\Gamma_p(1/2)$, and reflection gives $\Gamma_p(1/2)^2=(-1)^{(p+1)/2}=\delta$; raising and using reflection proves the pair.

The block lift at $n=jm$, $j=1,5$, $s=-j/6$, now gives from an actual unit square contact
$$J^4\equiv\delta(1-pU)\pmod {p^2},$$
where $U=W_p-H_m$ for $j=1$, and $U=-5(W_p-H_{5m})$ for $j=5$. Taking Fermat quotients yields $4q_p(J)=U$. If $\lambda_p(K)>1$, necessarily $U=0$, so $J^4\equiv\delta\pmod {p^2}$.

If $m$ is odd, then $\delta=1$ and $\gcd(4,p-1)=2$. Consequently $J\equiv\pm1\pmod p$, and Hensel uniqueness implies the same modulo $p^2$. The trace contradiction from the thirds applies.

If $m$ is even, then $\delta=-1$. Since $\bar J$ has valuation one at the unit place,
$$-1\equiv J^4+\bar J^4=L^4-4pL^2+2p^2\pmod {p^2}.$$
Therefore $27(LM)^2-1=kp^2$ for an integer $k$. The norm relation and nonzero $L,M$ yield $0<27(LM)^2\le4p^2$, whence $k\in\{1,2,3\}$. Reducing modulo 3 forces $k=2$.

Define $A=(L^2-27M^2)/2$ and $B=3LM$. We have
$$A^2+3B^2=4p^2,\quad 3B^2=2p^2+1,\quad A^2=2p^2-1.$$
Taking $x=2p$, $y=3|B|$, $z=|A|$ gives a positive integer solution of
$$x^2-2z^2=2,\qquad y^2-3z^2=6.$$
Theorem 4 of Binner (2023), in the parameter case $(2,6)$, states that the sole positive solution is $(x,y,z)=(2,3,1)$. This is inconsistent with $p\ge7$. Hence the even-sixth case is impossible as well. The theorem follows.

## Scope

This result excludes every exceptional Iwasawa prime from the four exact anchor rows with shift $+1$ or $-1$. It does not estimate how often $\lambda_p(K)>1$, nor does it exclude generic square owners when $\lambda_p(K)=1$. Offsets away from these central rows introduce additional Fermat-quotient terms; their corresponding statement does not give this exclusion without additional assumptions.

## References

- M. Stokes, *On Gauss factorials and their connection to the cyclotomic λ-invariants of imaginary quadratic fields*, Journal of Number Theory 246 (2023), 279–293, Theorem 3.5: https://arxiv.org/pdf/2207.07804.
- D. S. Binner, *On some simultaneous Pell equations*, INTEGERS 23 (2023), A12, Theorem 4: https://math.colgate.edu/~integers/x12/x12.pdf (DOI 10.5281/zenodo.7569291).
- B. Gross and N. Koblitz, Gauss sums and the p-adic Gamma-function, Annals of Mathematics 109 (1979), 569–581.
- H. Davenport and H. Hasse, Die Nullstellen der Kongruenzzetafunktionen in gewissen zyklischen Fällen, Journal für die reine und angewandte Mathematik 172 (1935), 151–182.
- Y. Morita, A p-adic analogue of the Gamma-function, Journal of the Faculty of Science, University of Tokyo 22 (1975), 255–266.
