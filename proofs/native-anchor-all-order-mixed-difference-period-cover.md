# All-order native-anchor logarithmic differences and mixed-period cover barriers

31 December 2026. This is a new exact p-adic arithmetic restriction under the hypothesis of an eventually squarefree positive odd dyadic shift. It treats arbitrary mixed finite differences of the genuine anchor-quotient logarithm, with **no upper bound on the number of difference axes relative to the auxiliary prime**. It yields a cover obstruction for arbitrary finite collections of mixed periods and a quantitative smooth-period support alternative. It neither excludes unrestricted actual large mixed sources nor proves fixed-shift squarefree infinitude.

## 1. Setup at an actual native anchor prime

Suppose c>0 is odd and all sufficiently late N_n=2^n+c are squarefree. As in [the auxiliary-digit source theorem](native-reciprocal-padic-saturated-order-source-dichotomy.md), periodicity gives squarefreeness of every positive row, and every actual contacting odd prime is base-two Wieferich (native), with contact depth one.

Fix a positive anchor r, write A=N_r, and now choose an actual odd prime p|A. Let L be any common multiple of ord_q(2) for q|A. Set
\[
 G=2^L,\quad C=2^r/A,\quad R(t)=N_{r+Lt}/A=1+C(G^t-1),\quad t\ge0.
\]
Every R(t) is an actual squarefree integer coprime to A. In particular p∤R(t), v_p(C)=-1, and G≡1 mod p² because p is native. Put
\[
 V=v_p(G-1)=v_p(L)+v_p(2^{p-1}-1)\ge2,\quad h=V-1\ge1,
\]
and use the principal-unit p-adic logarithms
\[
 f(t)=\log_p(R(t)^{p-1}),\qquad z_q=\log_p(q^{p-1}).
\]
Every outsider q is distinct from p and occurs at one genuine parameter phase modulo e_q=ord_q(2)/gcd(ord_q(2),L)>1. Exactly as in the companion,
\[
 f(t)=\sum_{q\mid R(t)}z_q,\qquad
 v_p(f(t')-f(t))=h+v_p(t'-t)\quad(t'\ne t).
\tag{1}
\]
The first identity is actual squarefree factorization; the second follows from LTE applied to R(t')/R(t)-1 and from v_p(C)=-1.

For a positive integer H, let Δ_H f(t)=f(t+H)-f(t).

## 2. Exact all-order mixed differences

**Theorem.** For every positive integer d, every choice of positive integer increments H_1,…,H_d (repetitions allowed), and every t_0≥0,
\[
 \boxed{\displaystyle
 v_p(\Delta_{H_1}\cdots\Delta_{H_d} f(t_0))
 = d h+\sum_{j=1}^d v_p(H_j)+v_p((d-1)!).}
\tag{2}
\]
In particular this mixed difference is nonzero, and d is completely unrestricted. Only the genuine native anchor condition v_p(C)=-1 is used; the prime need not have exact Wieferich depth two.

**Proof.** At the fixed start t_0 put
\[
 C_0=C G^{t_0}/R(t_0),\qquad x_0=\log_p(1-1/C_0),\qquad y_j=H_j\log_p G.
\]
We have v_p(C_0)=-1, v_p(x_0)=1, and v_p(y_j)=V+v_p(H_j)≥2. The exp and log identities are valid on p-adic principal units since p is odd. For x a sum of a subset of the y_j, the function whose mixed difference we evaluate, after subtracting its constant value f(t_0) and dividing by the p-unit p−1, is
\[
 F(x)=\log_p(1+C_0(e^x-1)).
\]
Indeed e^x=G^{\sum H_j} for the chosen subset, so this is exactly the logarithm of R(t_0+\sum H_j)/R(t_0).

A useful exact factorization splits the nearby simple zero of this analytic expression from an analytic unit. Put E(y)=(e^y-1)/y, with E(0)=1. Since e^{x_0}=1-1/C_0, and the expression equals 1 at x=0, one has
\[
 1+C_0(e^x-1)=(1-x/x_0)\frac{E(x-x_0)}{E(-x_0)}.
\]
Both factors are principal units for x∈p² Z_p. Hence
\[
 F(x)=\log_p(1-x/x_0)+A(x-x_0)-A(-x_0),\qquad
 A(y)=\log_p E(y).
\tag{3}
\]
We calculate the mixed difference of the singular-log term and bound the analytic-unit term strictly above its valuation.

For the first term, use the convergent series -Σ_{n≥1} (x/x_0)^n/n. In the mixed difference at zero of a monomial x^n, inclusion-exclusion kills precisely all multinomial terms for which one of the increments has exponent zero. Therefore only a_j≥1 and n=Σ_j a_j≥d contribute. The n=d term is exactly
\[
 -(d-1)!\prod_{j=1}^d(y_j/x_0),
\]
of valuation
\[
 U=\sum_j v_p(y_j)-d+v_p((d-1)!).
\tag{4}
\]
For n=d+k>d, a particular term divided by this leading term, ignoring its sign, is
\[
 \frac{(d+k-1)!}{(d-1)!\prod_j a_j!}
 \prod_j (y_j/x_0)^{a_j-1}.
\]
The numerator factorial ratio is integral; Σ_j v_p(a_j!)≤Σ_j(a_j−1)/(p−1)=k/(p−1) by Legendre's formula. Each y_j/x_0 has valuation at least one, so the ratio has valuation at least k−k/(p−1)>0. These valuations tend to infinity with k and are integers. All later terms consequently sum to a quantity of valuation at least U+1. This argument is valid for every d, and in particular does not require the factorial in (4) to be a p-unit.

For the analytic-unit term, it suffices to consider d≥2 (d=1 is already the exact identity (1)). The standard formal Bernoulli expansion is
\[
 A(y)=y/2+\sum_{n\ge2}\frac{B_n}{n\,n!}y^n.
\tag{5}
\]
Here B_n is the ordinary Bernoulli number, B_1=-1/2. The derivative identity A'(y)=e^y/(e^y−1)−1/y proves the formal expansion. The classical von Staudt–Clausen theorem gives v_p(B_n)≥−1 (zero Bernoulli terms are omitted). Together with the factorial valuation bound this establishes convergence on pZ_p; the formal identity therefore gives the analytic logarithm A there.

The linear term in (5) is annihilated by d≥2 differences. In the mixed difference of a term n≥d, write the surviving multinomial exponents as a_0≥0 at the fixed base −x_0 and a_j≥1 at y_j. Put k=Σ_j(a_j−1)≥0, so n=d+k+a_0. A term from (5) is of the form
\[
 \frac{B_n}{n\,a_0!\prod_j a_j!}(-x_0)^{a_0}\prod_j y_j^{a_j}.
\]
Using v_p(y_j)≥2 and v_p(x_0)=1, its valuation is at least
\[
 \sum_j v_p(y_j)+2k+a_0-1-v_p(n)-\frac{k+a_0}{p-1}.
\]
Subtract (4), and use v_p((d−1)!)≤(d−2)/(p−1) for d≥2. The difference is at least
\[
 d-1-\frac{d-2}{p-1}
 +\left(2-\frac1{p-1}\right)k
 +\left(1-\frac1{p-1}\right)a_0-v_p(n)
 \ \ge\ n/2+k-v_p(n)>0.
\]
The last inequality holds for n≥2 and odd p: if v_p(n)=j>0 then n≥3^j>2j, while the case j=0 is immediate. All these valuations are integral, and the displayed bound tends to infinity with n for fixed d. Thus the convergent analytic-unit mixed difference has valuation at least U+1. This calculation justifies the series expansions and the inclusion-exclusion term selections also after translation.

Combination in (3) shows that the mixed difference of F has exact valuation U. Multiplication by p−1 does not change it; v_p(y_j)=h+1+v_p(H_j) in (4) proves (2). □

More precisely, also for d=1 by the same convergent singular-log argument and the elementary first-difference calculation, the leading residue for d≥2 is that of
\[
 -(p-1)(d-1)!\prod_j(y_j/x_0)
\]
modulo p^{U+1} for d≥2. The explicit leading residue for d≥2 is not needed in what follows.

## 3. Multi-axis period-cover obstruction on genuine rows

Fix any d positive increments H_1,…,H_d, put
\[
 D=H_1+\cdots+H_d,\qquad
 k=d h+\sum_j v_p(H_j)+v_p((d-1)!)+1.
\tag{6}
\]
At this precision call an actual outsider prime q active if z_q≠0 mod p^k. Consider the actual corner rows t=t_0+Σ_{j∈S}H_j for all subsets S⊆{1,…,d}. Every corner lies in the parameter interval [t_0,t_0+D]. There are finitely many actual prime factors over this finite set, and the same integer corner may occur more than once.

**Corollary.** At least one actual active outsider q at a corner satisfies
\[
 \boxed{e_q\nmid H_j\quad\text{for every }j=1,\ldots,d.}
\tag{7}
\]
Indeed, if an active phase indicator 1_{t≡r_q mod e_q} has e_q|H_j for some j, the corresponding difference operator annihilates it exactly. These operators commute, and the product annihilates all such indicators irrespective of their other periods or phases. On the finite actual corner set the sum of indicators weighted by z_q equals f modulo p^k by (1); primes not appearing in the corner set need not be included. If all the active periods divided at least one H_j, the full mixed difference of that actual finite sum would vanish mod p^k. But (2) and (6) give its exact valuation k−1, a contradiction. Repeated corners are harmless because the inclusion-exclusion identity retains their multiplicities.

In particular, in any actual parameter window [t_0,t_0+N] with N≥D, the active source periods cannot be covered by the divisor sets of these H_j. This differs from taking the numerical lcm of the entire bank or the cyclotomic polynomial annihilator at a single digit: the periods may be divided among arbitrarily many groups, and only the **sum** of the group multiples has to fit in the actual window. The precision cost is exactly (6), including the factorial valuation.

There is an actual prefix count when the increments and precision are chosen independently of t_0. Let B_N denote the set of parameter rows 0≤t≤N containing at least one active source satisfying (7). For every start 0≤t_0≤N−D at least one of the at most 2^d distinct corner offsets gives such a row. A given row can account for at most as many starts as there are distinct offsets. Consequently
\[
 |B_N|\ge\frac{N-D+1}{\min(2^d,D+1)}.
\tag{8}
\]
This is useful as a positive proportion when d is fixed and D=o(N), while the local statement (7) holds even for growing d.

A simple all-period example: take H_j=j for 1≤j≤D_0. Their sum is D_0(D_0+1)/2 and (6) becomes
\[
 k=D_0h+v_p(D_0!)+v_p((D_0-1)!)+1.
\]
For any actual window of that length there is a real active source of period e>D_0. No high-primary exception must first be separated, though this uses increasing precision. Other multiplicative covers may be much cheaper than using every integer as a separate increment.

## 4. Explicit mixed smooth-period support screen

The cover principle can treat mixed periods without requiring them to be pure powers. Fix integers B≥K≥1, v≥0 and real Y≥2. For each prime ℓ≤Y distinct from p, take its maximal power P_ℓ=ℓ^{floor(log_ℓ Y)}≤Y and weight log P_ℓ. The sum of these weights is at most ψ(Y)=Σ_{ℓ^j≤Y}log ℓ and each weight is at most log Y.

Partition these primes into B buckets by greedily placing each next weight into a currently lightest bucket. Every bucket has total weight at most ψ(Y)/B+log Y: at the placement giving a bucket its final maximum load, its previous load was at most the current average, at most ψ(Y)/B. Buckets may be empty. For every K-element choice S of buckets use the increment
\[
 H_S=p^v\prod_{\ell\text{ in the selected buckets}}P_\ell.
\]
There are d=binom(B,K) such increments, with repetitions permitted and each v_p(H_S)=v. Their sum obeys the explicit bound
\[
 D\le\binom BK\,p^v Y^K\exp(K\psi(Y)/B).
\tag{9}
\]
Put k=d(h+v)+v_p((d−1)!)+1. If the right-hand side of (9) is at most N, then in **every** actual length-N parameter window there is an active outsider q at precision k satisfying at least one of:
* v_p(e_q)>v;
* its p-free part has some prime-power divisor ℓ^{v_ℓ(e_q)}>Y;
* the primes of its p-free part touch more than K of the selected partition's buckets, in particular there are more than K distinct p-free prime divisors.

To prove the alternative, a period failing all three has p-part dividing p^v, every p-free prime power dividing its corresponding P_ℓ, and p-free support included in at most K buckets. Enlarge those buckets to a K-element choice S if necessary. Then e_q|H_S, contrary to (7). The last condition is the stronger bucket-spread statement, not merely a count of prime factors.

For fixed B,K,v, and any fixed ε∈(0,1), choose Y=floor((1−ε)(B/K)log N). The prime number theorem's standard form ψ(Y)=(1+o(1))Y gives D≤N^{1−ε+o(1)}=o(N) in (9). Thus this screen holds on every sufficiently long parameter window, and (8) gives actual lower prefix density at least 2^{-d}−o(1) of rows containing a source in the three-way alternative. The p-primary depth threshold and precision are fixed as N grows, and the p-free prime-power cutoff is growing.

The all-order theorem allows the number of buckets to grow without a condition d<p. For example fix K≥1, δ,λ>0 and κ≥0 with
\[
 \kappa+2K\delta+K\lambda<1.
\]
Choose B=floor(N^δ), Y=floor(λ B log N), and v=floor(κ log_p N). For large N, B≥K and Y≥2. In (9),
\[
 \log\binom BK\le K\delta\log N+O_K(1),\quad
 v\log p\le\kappa\log N,\quad
 K\log Y=(K\delta+o(1))\log N,\quad
 K\psi(Y)/B=(K\lambda+o(1))\log N.
\]
Hence D≤N^{κ+2Kδ+Kλ+o(1)}=o(N). At precision k=d(h+v)+v_p((d−1)!)+1=O_{p,h,K}(N^{Kδ}\log N), the same actual window alternative holds with p-primary cutoff p^v, p-free prime-power cutoff Y of polynomial rather than just logarithmic size, or spread into more than K buckets. This growing-cover statement asserts existence of at least one actual offending source in each window, not a positive density uniform in growing d.

No conjectural distribution of ranks or Wieferich primes is used. Large primary periods, a large p-free prime power, or sufficiently mixed supports remain possible. In particular the actual unrestricted native bank is not yet shown to violate this simultaneous period-cover barrier.