# Unconditional quadratic-cofactor discriminant screen with moving omitted primes

31 December 2026. Extends the fixed-excluded-support Burgess method of [the earlier quadratic-character screen](factorial-small-cofactor-quadratic-character.md) to omitted primes with polynomial total radical, and applies it to actual quadratic polynomial cofactors (complementing [the conditional GRH screen](factorial-pointwise-cofactor-grh.md)). It does not require a near-square parity-compatible cofactor.

**Moving-support character lemma.** Fix constants C>0, A<4√e, where e here is Euler's number. Let D be a fundamental nonprincipal quadratic discriminant with |D|≤n^A and R a squarefree positive integer divisible by every prime of |D|, with R≤n^C. Then for all sufficiently large n it is impossible that χ_D(q)=1 at every rational prime q≤n with q∤R. The statement is uniform in D,R.

Choose fixed t with max(1,A/4)<t<√e, H=floor(n^t). Count integers m≤H coprime to R. Put f_R=φ(R)/R. By elementary inclusion-exclusion, their count is f_R H+O(2^ω(R)), and 2^ω(R)=n^{o(1)}, f_R≫1/loglog(3n), uniformly R≤n^C (standard divisor and totient bounds). On n-smooth integers coprime to R the character equals +1. Because t<2, a nonsmooth integer m≤H has at most one prime factor q>n. We upper bound nonsmooth coprime-R count by summing over all such q, whether or not q itself is coprime to R.

Fix small η>0 with η<t−1. For n<q≤H/n^η, count multiples qm with m≤H/q coprime to R. Inclusion-exclusion gives f_R H/q+O(2^ω(R)); summing the errors costs ≤n^{o(1)} H/n^η=o(f_R H). Mertens prime reciprocal theorem gives main ≤(log(t−η)+o(1)) f_R H.

For q>H/n^η, swap the summation order: 1≤m≤n^η, (m,R)=1, and count primes q≤H/m, ignoring lower cutoff. By PNT uniformly H/m≥n^(t−η), this is at most (1+o(1)) H/[m(t−η)log n]. The uniform harmonic coprime estimate
  Σ_(m≤Y,(m,R)=1) 1/m
    = f_R [log Y+γ_E+Σ_(p|R) log p/(p−1)] + O(n^{o(1)} (log n)/Y)
for Y=n^η follows by Möbius inversion, H_floor(Y/d)=log(Y/d)+γ_E+O(d/Y), extending divisor sums to all d|R (omitted d>Y terms O(2^ω(R) log(n)/Y)); the derivative identity Σ μ(d) log d/d=−f_R Σ log p/(p−1) gives the constant. The prime sum is O(loglog n) by splitting at log R and using log R budget. Therefore the tail nonsmooth count ≤(η/(t−η)+o(1)) f_R H. Choose fixed η sufficiently small that log(t−η)+η/(t−η)<1/2 (limit log t<1/2). It follows that the restricted character sum satisfies
Σ_(m≤H,(m,R)=1) χ_D(m) ≫ f_R H.

This contradicts the classical Burgess bound for fixed sufficiently large moment r on primitive quadratic characters of odd squarefree conductor, with a bounded factor at 2 handled by splitting into residues mod8 and linear change of variable. Citation: D.A. Burgess (1963), https://doi.org/10.1112/plms/s3-13.1.524, bound length x^(1−1/r) |D|^((r+1)/(4r²)+ε'). Since t>A/4, choose r large and ε' small to gain a fixed power of n at length H. To impose coprimality to moving R use Möbius inversion and complete multiplicativity:
Σ_(m≤H,(m,R)=1) χ_D(m)=Σ_(d|R,d≤H) μ(d)χ_D(d) Σ_(k≤H/d) χ_D(k).
Bound each inner by Burgess; if length exceeds conductor use full periods cancel and bound the leftover by same upper bound. The d sum costs at most 2^ω(R)=n^{o(1)} (can retain d^(−1+1/r) but not necessary). Hence total O(H n^(−κ))=o(f_R H). If the odd conductor is bounded, periodicity of nonprincipal primitive χ gives O(2^ω(R)) directly; otherwise Burgess as above. This proves the lemma uniformly.

**Actual quadratic polynomial cofactors.** Fix nonzero signed integer c and fixed integer quadratic f(Y)=aY²+bY+d0 with a>0. Let p>n actual square owner with
n!+c=p² f(y)>0, y∈Z.
Complete the square:
Z=p(2ay+b),   Z²=4a n!+V,   V=4ac+Δ p²,   Δ=b²−4ad0.
If Δ=0, V fixed nonzero. Otherwise V nonzero for large p. For every prime ℓ≤n with ℓ∤2V, reduction gives V a nonzero square mod ℓ. If V is not a positive square, let D be the fundamental discriminant of Q(√V); then χ_D(ℓ)=1 at those primes. Take R=rad(2V), which contains every prime dividing D. If p≤n^(2√e−ε) for any fixed ε>0, both |V| and |D|≤4|V| are ≤n^(4√e−ε') for some fixed ε'>0, and R polynomially bounded. Moving-support lemma gives contradiction. Hence V must be a positive square.

Consequences: if Δ<0 then V<0 eventually, so no such actual owner in this polynomial range; if Δ is a positive integer square, write Δ=k², then V=(kp)²+4ac is a fixed nonzero perturbation of a growing square and cannot itself be a square for large p, again exclusion. If Δ=0 and 4ac not a positive square, exclusion holds even without polynomial p bound (V fixed). For nonsquare positive Δ, the necessary Pell-type condition w²−Δ p²=4ac remains, and when Δ=0 with square 4ac this method leaves the actual factorial cofactor case unresolved.

This sharpens the GRH quadratic-discriminant screen of factorial-pointwise-cofactor-grh.md to unconditional polynomial range; it does not prove the GRH/abc pointwise all-quadratic assertion in that note. The Burgess–Vinogradov threshold itself is classical; novelty is handling the moving omitted prime support of V and transferring the result to specified actual polynomial cofactors. No unrestricted squarefree-infinitude claim.
## Density-one for all fixed nonzero discriminants

For Δ>0 nonsquare the necessary condition V=w² becomes w²−Δ p²=4ac. This fixed nonzero norm equation in Z[√Δ] has finitely many orbits under multiplication by a fixed positive norm-one integer Pell unit ε>1: after changing overall sign if necessary, multiply by a power of ε to bring positive first real embedding into [√|4ac|,ε√|4ac|); the conjugate then also bounded, leaving finitely many pairs of integral coefficients. Each orbit has O(log P) positive p≤P (both embedding and its conjugate magnitude O(P+1), so exponent lies in interval of length O(log P)); hence O(log X) possible primes p≤(2X)^(2√e−ε) across n∈[X,2X]. This uses no prime distribution in Pell sequences.

For each fixed such prime p>X, consider all hits n∈[X,2X] with n<p and p²|n!+c. Necessarily p∤c, and consecutive hits n<n+h have ∏_(1≤i≤h)(n+i)≡1 mod p. For h≤H=floor(X^(1/3)), polynomial ∏(T+i)−1 has degree h and at most h roots modp, while every distinct n in the interval is distinct modp (restrict n<p). Summing over h≤H costs O(H²); gaps h>H occur at most O(X/H) times by telescoping. Thus O(X^(2/3)) hits per p. Multiplying by O(log X) possible Pell primes gives O_f,c(X^(2/3) log X) rows in each dyad, and O_f,c(X^(2/3) log X) up to X by dyadic summation. For Δ<0 or Δ positive square there are none eventually as already shown. Hence for every fixed integer quadratic f of nonzero discriminant, fixed nonzero c, and ε>0, a natural-density-one set of factorial rows excludes every actual exterior prime square owner p≤n^(2√e−ε) with cofactor exactly f(y). This uses Burgess and elementary Pell orbit/fibre counting, no GRH/abc. The Δ=0 square residual case is outside this extension.


## Moving quadratic equations with only a small reciprocal bad-prime budget

**Theorem.** Fix \(0<A<4\sqrt e\), Euler \(e=\exp(1)\). There exists an effective-in-principle small constant \(\delta_A>0\) such that for all sufficiently large n, if
\[
 Z^2=U n!+V,\qquad U\ge1,\quad V\ne0,\quad U,Z,V\in\mathbf Z,\qquad
 \log|V|\le\delta_A n,
\]
and, writing \(V=Dw^2\) for signed squarefree \(D\), the absolute fundamental discriminant \(Q\) of its quadratic field (set Q=1 when D=1) satisfies \(Q\le n^A\), then \(D=1\): V is a positive perfect square. In particular this applies whenever \(\log|V|=o(n)\), independently of U's magnitude. There is no assumption on the total logarithmic height of U or Z.

**Local reciprocal budget.** Suppose \(D\ne1\). Let \(\chi\) be its nontrivial primitive quadratic Dirichlet character, of conductor Q. For an odd prime \(q\le n\), call q bad if \(v_q(n!)\le v_q(V)\). If q is not bad, then \(v_q(Un!)>v_q(V)\); the equation implies \(v_q(V)=2v_q(Z)\). Divide by this power and reduce modulo q: \(V/q^{v_q(V)}\) is a square unit. Consequently \(q\nmid D\) and \(\chi(q)=(D/q)=1\). This remains valid when q divides the square part w; ignoring all primes dividing V would waste the key leverage.

For all bad primes, \(v_q(n!)\ge\lfloor n/q\rfloor\ge n/(2q)\). Hence
\[
\sum_{\substack{q\le n\\q\ {\rm bad}}}\frac1q
 \le \frac2{n\log2}\sum_{q\ {\rm bad}}v_q(V)\log q
 \le \frac{2\log|V|}{n\log2}.
\tag{1}
\]
This is o(1) for sublinear log height and ≤\(2\delta_A/\log2\) otherwise.

**Burgess–Vinogradov smooth argument.** Fix \(\max(1,A/4)<t<\sqrt e\); set \(H=n^t,R=\operatorname{rad}(2Q)\), \(f=\varphi(R)/R\gg1/\log\log n\). The number of positive integers ≤H coprime to R is \(fH+O(2^{\omega(R)})=(1+o(1))fH\), since \(R\ll n^A\).

Among those integers, nonsmooth means having a prime factor r>n. Since \(H<n^2\), such a factor is unique and occurs once. Choose a small fixed \(\eta\in(0,t-1)\). For \(n<r\le H/n^\eta\), count coprime m≤H/r by inclusion-exclusion to obtain at most
\[
 fH\sum_{n<r\le H/n^\eta}\frac1r+O(2^{\omega(R)}H/n^\eta)
 =fH(\log(t-\eta)+o(1)).
\]
For \(r>H/n^\eta\), swap order and count r via PNT for \(m\le n^\eta\), (m,R)=1. The resulting upper bound is
\[
\frac{(1+o(1))H}{(t-\eta)\log n}\sum_{\substack{m\le n^\eta\\(m,R)=1}}\frac1m
=fH\left(\frac{\eta}{t-\eta}+o(1)\right).
\]
The coprime harmonic sum is \(f(\eta\log n+O(\log\log n))+O(2^{\omega(R)}\log(2R)/n^\eta)\) by divisor inclusion-exclusion and Mertens, uniformly moving R (sum \(\sum_{r|R, r\ {\rm prime}}\log r/(r-1)=O(\log\log n)\), splitting at \((\log n)^2\)). Thus the nonsmooth proportion is bounded by \(\log(t-\eta)+\eta/(t-\eta)+o(1)\). As \(\eta\to0\) this tends to \(\log t<1/2\). Fix \(\eta\) so that it is <1/2−\(\kappa\) for some \(\kappa>0\).

Further discard integers having any bad prime q≤n. For q∤R count coprime multiples as \(fH/q+O(2^{\omega(R)})\); for q|R there are none. Union bound and (1) give at most
\[
 fH\,2\log|V|/(n\log2)+O(n\,2^{\omega(R)})
 =fH\,2\log|V|/(n\log2)+o(fH)
\]
since t>1 and \(2^{\omega(R)}=n^{o(1)}\). Choose e.g. \(\delta_A=\kappa\log2/8\). More than (1/2+\(\kappa/2\))fH integers are then coprime R, n-smooth and have all prime factors good. Every such integer has character 1, while remaining coprime integers have \(|\chi|\le1\). Consequently
\[
 \sum_{m\le H,(m,R)=1}\chi(m)\gg_A fH.
\]

On the other hand removing q=2 by one inclusion-exclusion step suffices, since \(\chi(m)=0\) whenever (m,Q)>1. For a fixed large integer k, Burgess's primitive character sum bound yields \(O(H^{1-1/k} Q^{(k+1)/(4k^2)+o(1)})\). It applies for all k to squarefree odd conductor. For an even fundamental discriminant, split residue classes modulo 8 (or 4,2); the odd conductor is squarefree and each progression is a shifted consecutive interval after inversion of 8 in its modulus, so same bound with constant factor. If odd conductor is bounded, periodicity gives O(1) directly for the resulting nontrivial character with only fixed excluded parity. Choose k large so \(t>A(k+1)/(4k)\); then bound is \(O(H n^{-\epsilon'})=o(fH)\), contradiction. Standard Burgess reference D. A. Burgess, *On character sums and L-series II* (1963); the fixed-ratio smooth count proof above avoids any unproved moving Chebotarev assertion.

**Actual cofactor consequences.** If \(p>n\) is an actual square owner and \(J=aY^2+bY+d_0\) with integer a≥1 and b,d_0,Y, complete square:
\[
 [p(2aY+b)]^2=4a n!+V,\quad V=4ac+\Delta p^2,\quad\Delta=b^2-4ad_0.
\]
Whenever \(V\ne0,\ \log|V|\le\delta_A n\) and its signed squarefree kernel's fundamental discriminant is ≤\(n^A\), V must be a positive square. This permits arbitrary moving total coefficients and p subject only to those V conditions (e.g. all individual log heights o(n), with small residual quadratic class).

* If \(\Delta<0\) and \(|\Delta|p^2>4a|c|\), then V<0, impossible. More generally any V<0 with small residual quadratic conductor is impossible. For a near-square cofactor \(J=aY^2+d_0,\ d_0>0\), V=4a(c-p^2d_0)<0 for all sufficiently large n, giving exclusion when the signed core of \(a(c-p^2d_0)\) satisfies the conductor bound and log V restriction.
* If \(\Delta=s^2\) with s≥1 integer, then V differs from (sp)² by the nonzero integer 4ac. If \(4a|c|<2sp-1\), V lies strictly between (sp)² and one of its adjacent squares, impossible. This includes arbitrary moving a,b,d_0, with a=o(sp) and the V hypotheses. If \(\Delta=0\), it instead forces 4ac to be a positive square; no exclusion claimed there.
* For positive nonsquare fixed \(\Delta\) and fixed a, the forced square equation \(z^2-\Delta p^2=4ac\) has O(log X) possible p up to any fixed power of X, and the earlier fixed-cofactor Pell fibre argument yields density zero. For arbitrary moving \(\Delta,a\) no uniform Pell count claimed.

The key gain is that the Burgess conductor cutoff depends on the **residual squarefree class**, not total V height, and the small reciprocal budget from factorial valuation permits log V to grow linearly with n with sufficiently small constant. No generic reason an arbitrary actual cofactor is quadratic with this residual class.
