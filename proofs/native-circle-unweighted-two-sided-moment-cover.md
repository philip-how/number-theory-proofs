# Unweighted actual native-source mass from two-sided circle moment cancellation

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. This uses the exact inverse-Fermat-quotient circle identity for a hypothetical all/eventually-squarefree positive odd shifted dyadic family, not the logarithmic mixed products. The difference is essential: **denominators count distinct actual primes once, irrespective of the enormous signed polynomial coefficients**. An explicit consecutive geometric moment filter gives an exact high-period denominator and a uniform mass lower bound at growing moment orders and arbitrary additional cover steps. This is a necessary actual-bank capacity, not an unconditional exclusion of the all-good hypothesis or the distinct fixed-shift squarefree-infinitude problem.

## 1. Actual circle identity and source denominator

Fix positive odd c>1 and suppose all sufficiently late F_n=2^n+c are squarefree. By periodicity every positive row is squarefree. Each actual contacting prime q is odd, coprime to 2c, base-two Wieferich (native), and ordinary to c. The latter follows from the exact valuation comparison: writing F_n=2^n+c with v_q(F_n)=1, expansion of c^{q−1} modulo q² and 2^{q−1}≡1 mod q² give
\[
 q_q(c)=(c^{q-1}-1)/q\equiv-F_n/(cq)\pmod q.
\]
In particular this residue is nonzero at every actual q. Define w_q∈{1,…,q−1} as the inverse of −c q_q(c) modulo q and x_q=w_q/q in Q/Z. Then for every actual positive row,
\[
 \boxed{\sum_{q\mid F_n}x_q=1/F_n\quad\text{in }\mathbb Q/\mathbb Z.}
\tag{1}
\]
Indeed w_q (F_n/q)≡1 mod q, so the integer numerator of the sum is 1 mod every distinct q|F_n; CRT gives 1 mod their squarefree product. This is the earlier exact circle identity (see [reciprocal circle obstruction and extremal law](dyadic-eventual-squarefree-reciprocal-circle-torsion-and-extremal-law.md)); the new argument below uses its denominator structure.

Take any positive starting exponent n, positive exponent step L, and put G=2^L, X_0=2^n. The physical block rows are F_{n+Lj}=X_0 G^j+c. For each outside actual prime q in such a block, its indicator in j is a single genuine residue class modulo e_q=d_q/gcd(d_q,L), d_q=ord_q(2), whenever there is a hit. No hypothetical phases are introduced.

For any finite integer polynomial P(X)=Σ_j a_j X^j, let
\[
 T=P(E)(1/F_n)=\sum_j a_j/(X_0G^j+c),
 \qquad b_q=\sum_j a_j\,1_{q\mid F_{n+Lj}}.
\]
Here E shifts the step index j by one. Summing (1) over the actual finite row labels gives
\[
 T=\sum_q b_q x_q\quad\text{in }\mathbb Q/\mathbb Z,
\]
over the finite union of actual prime factors. The reduced denominator of a rational number is unchanged by addition of an integer. For the right sum the denominator is **exactly**
\[
 \boxed{\operatorname{den}(T)=\prod_{q:\ q\nmid b_q}q.}
\tag{2}
\]
This is because w_q is a q-unit and all other prime denominators are coprime to q. Thus cancellation modulo q happens precisely when q divides the signed occupation coefficient b_q; there is no multiplicity weight on the prime that survives. Formula (2) holds even if the coefficients a_j have tremendous magnitude. It is very different from the logarithm mixed product, where an exponent contributes its absolute multiplicity times log q.

An anchor progression with fixed squarefree anchor factors is also allowed: if P(1)=0, every constant anchor indicator is killed automatically. The formulation with general n,L does not require an anchor.

## 2. Uniform two-sided moment filter with true period covers

Take arbitrary integers M,R≥1 and d≥1, and arbitrary positive increments H_1,…,H_d in the step index. All are allowed to grow. Choose the integer polynomial
\[
 P(X)=B(X)\prod_{j=1}^{M-1}(G^j X-1)\prod_{j=1}^{R-1}(X-G^j),
 \qquad B(X)=\prod_{i=1}^d(X^{H_i}-1).
\tag{3}
\]
Empty moment products are allowed. B(1)=0. In the notation of §1 the actual support is the finitely many nonzero coefficients of P.

First consider the real expansion, valid for X_0>c:
\[
 T=\sum_{\nu\ge1}(-c)^{\nu-1}X_0^{-\nu}P(G^{-\nu}).
\]
The first M−1 terms vanish by the reciprocal moment roots. For ν≥M,
* |B(G^{-ν})|≤1;
* every |G^j G^{-ν}−1|≤1 for j=1,…,M−1;
* |G^{-ν}−G^j|≤G^j for j=1,…,R−1.
Hence, uniformly in all M,R,d,H_i and L,
\[
 |T|\le
 G^{R(R-1)/2}c^{M-1}X_0^{-M}/(1-c/X_0).
\tag{4}
\]
There is no coefficient-height factor in (4); the product is evaluated at the actual decaying moment points.

Now use the base-prime 2-adic expansion of the same rational number. Because c is an odd fixed unit and n≥1,
\[
 T=\sum_{\nu\ge0}(-1)^\nu X_0^\nu c^{-\nu-1}P(G^\nu)
 \quad\text{in }\mathbb Q_2.
\]
The term ν=0 vanishes since P(1)=0; all ν=1,…,R−1 vanish by the positive moment roots. For every ν≥R all factors of B(G^ν) and all G^{j+ν}−1 are odd, and
\[
 v_2(G^\nu-G^j)=L j\quad(1\le j<R).
\]
Therefore the exact common valuation is
\[
 v_2(P(G^\nu))=L R(R-1)/2\quad(\nu\ge R).
\]
The ν=R term has strictly smaller valuation than every later term, their valuations tending to infinity, with no coefficient denominator from the reciprocal expansion. Consequently
\[
 \boxed{v_2(T)=Rn+L R(R-1)/2}
\tag{5}
\]
exactly, uniformly in all the parameters. In particular T≠0. This nonvanishing does not need real leading-term dominance when the numbers of axes or moments grow.

The reduced denominator of T is odd because all physical rows are odd. Thus its nonzero integer numerator has absolute value at least 2^{Rn}G^{R(R-1)/2}, by (5). Divide by (4) to obtain
\[
 \boxed{\displaystyle
 \log\operatorname{den}(T)\ge
 (M+R)n\log2-(M-1)\log c+\log(1-c2^{-n}).}
\tag{6}
\]
The apparently huge factor G^{R(R-1)/2} cancels exactly between the Archimedean and base-prime estimates. There is no error depending on the size or number of polynomial coefficients or on the cover steps.

### Actual covered and modulo-q invisible layers

If e_q divides any H_i, the corresponding indicator is annihilated exactly by B(E), so b_q=0. More notably, if e_q≤M+R−1, then the roots in (3) include the full group of eth roots of unity in F_q: the exponents −(M−1),…,-1,0,1,…,R−1 cover every residue modulo e_q, and G mod q generates that group. As e_q|q−1, these roots are simple. Thus X^{e_q}−1 divides P(X) over F_q, and the genuine period-e_q indicator is annihilated modulo q. In this case q|b_q, even if the integer AP indicator is not annihilated exactly by any single cover step.

Combining these observations with (2) and (6) gives the uniform **unweighted** necessary bank bound
\[
 \boxed{\displaystyle
 \sum_{\substack{q\text{ actual in support rows}\\
 e_q\ge M+R,\ e_q\nmid H_i\ \forall i,\ q\nmid b_q}}
 \log q\ge
 (M+R)n\log2-(M-1)\log c+\log(1-c2^{-n}).}
\tag{7}
\]
Each prime is counted once, not with |b_q| or with a multiplicity from its row occupancy. This holds for arbitrarily growing moment orders, polynomial coefficients and cover lists.

## 3. Minimal consecutive moment filter: exact high-period denominator

Take B(X)=X−1 (one unit step), and write s=M+R≥2. Then P has degree s−1 and roots G^k for k=−(M−1),…,R−1. Its coefficients are all nonzero, with alternating signs, because these roots are positive reals. The physical support is exactly the s consecutive parameter rows 0≤j<s.

For a prime q with e_q≥s, at most one of these rows can be hit. We show its coefficient a_j is a q-unit. Up to sign and a power of G (a q-unit), the coefficients of the polynomial are the Gaussian binomial coefficients for length s−1 and parameter G. The product formula follows, for instance, by induction on the length from the expansion of ∏_{k=0}^{s−2}(1+G^k Z). Each Gaussian binomial has numerator and denominator products of factors G^k−1 with 1≤k≤s−1 (the endpoint coefficients 1 need no factors). None is zero modulo q when e_q≥s. Thus a_j≠0 mod q. Alternatively the same conclusion follows from the explicit partial-fraction numerator in the next paragraph.

All primes e_q<s disappear modulo q as shown in §2; each q with e_q≥s occurs at exactly one actual support row if it occurs at all, and survives. Therefore
\[
 \boxed{\operatorname{den}(T)=
 \prod_{\substack{q:\e_q\ge s,\ q\mid \prod_{j=0}^{s-1}(X_0G^j+c)}}q.}
\tag{8}
\]
There is an exact elementary partial fraction formula as well:
\[
 T=
 \frac{(-1)^R c^{M-1} X_0^R G^{R(R-1)/2}
             \prod_{k=1}^{s-1}(G^k-1)}
      {\prod_{j=0}^{s-1}(X_0G^j+c)}.
\tag{9}
\]
Indeed treat X_0 as a rational function variable X. The denominator has degree s. The moment roots at G^{-1},…,G^{-(M−1)} force decay O(X^{-M}) at infinity, so the numerator has degree at most s−M=R. The roots at 1,G,…,G^{R−1} force a zero of order at least R at X=0, so the numerator is a constant times X^R. Its leading coefficient at zero is
(-1)^R c^{s-R-1}P(G^R)=(-1)^R c^{M-1}P(G^R).
Direct multiplication in (3), with B=X−1, gives P(G^R)=G^{R(R−1)/2}∏_{k=1}^{s−1}(G^k−1). This proves (9).

The denominator description (8) is also transparent directly from (9) under all-goodness. For q with e_q≥s there is at most one physical contact, no numerator factor G^k−1 with k≤s−1 is divisible by q, and q∤2c. For e_q<s, let f=floor((s−1)/e_q)≥1. There are at most f+1 physical hits, each of depth one. On the other hand every positive k≤s−1 divisible by e_q has q²|G^k−1, since q is a base-two Wieferich prime. Thus the numerator has q-valuation at least 2f≥f+1, fully canceling these low-period factors. This proof of (8) avoids even the Gaussian binomial formula; the circle argument is what more generally handles arbitrary B and the coefficient-insensitive denominator.

In particular (6) with M=1,R=s−1 gives the clean actual high-period mass bound
\[
 \sum_{q:e_q\ge s\text{ occurring}}\log q
 \ge s n\log2+\log(1-c2^{-n}).
\tag{10}
\]
The remaining low-period log mass in these s rows is at most
\[
 L\,s(s-1)\log2/2+\sum_{j=0}^{s-1}\log(1+c2^{-n}G^{-j})
       -\log(1-c2^{-n}),
\]
by subtracting (10) from the total actual log product, with correct multiplicities. This is a finite, local identity and capacity, not a strengthening claim over every earlier asymptotic rank-mass estimate.

## 4. Scope and limitation

The exact circle denominator removes the huge polynomial coefficient-cost loss from the prior logarithmic mixed-product amplification. Arbitrarily high two-sided moment orders impose arbitrarily many actual row heights of **distinct** uncovered prime mass rather than weighted prime exponents. Nevertheless a polynomial with these positive-real roots must have at least M+R nonzero coefficients (Descartes' rule for positive roots counted with multiplicity; B has at least one root at 1). Thus a high-private-prime bank with essentially full mass in each support row can still supply (7). There is no assertion that the unweighted bound exceeds the total actual row mass.

For general B the visible set additionally excludes primes dividing the genuine occupation coefficient. Those coefficients are not assumed random. No unconditional theorem currently bounds the unrestricted high-period private native bank below the required mass, so this remains a new necessary condition rather than closure.
**Further refinement.** The [reciprocal mixed-difference and joint-depth supplement](anchor-reciprocal-all-order-differences-circle-joint-depth.md) removes the shift-dependent loss in the mass lower bound and incorporates odd-anchor depth contributions without coefficient cost. The same scope applies.
