# Number-field discriminants that recover dyadic prime multiplicities

*AI-assisted proof note. This records the exact multiplicity of a prime already known to divide a signed dyadic value. It does not bound the number of square divisors or prove squarefree infinitude.*

Let \(r\ge5\) be prime, \(\sigma\in\{1,-1\}\), and \(N=2^r+\sigma\). For \(2\le m\le r\), put
\[
 F_m(U)=\sum_{j=m}^{r}\binom rj U^j(2-U)^{r-j}-N.
\]
Write \(\mathcal K_m=\mathbb Q[U]/(F_m)\), with discriminant taken in its maximal order, also when it is an étale algebra rather than a field. For every prime \(p>r\), this discriminant is a \(p\)-unit unless \(p\mid N\). At \(p\mid N\), writing \(e=v_p(N)\), the exact exponent is
\[
 v_p(\operatorname{disc}\mathcal K_m)=m-\gcd(m,e).
 \tag{1}
\]
In particular when \(r\ge53\), all multiplicities \(e\) can be recovered from this discriminant table using only the degree-\(r\) **fields** \(\mathcal K_m\) for \(2\le m\le 3r/20\), together with \(\mathcal K_r\). Outside the primes at most \(r\), this family introduces no other ramifying prime.

## Critical values and the local exponent

The derivative of the binomial tail telescopes:
\[
 F'_m(U)=m\binom rm U^{m-1}(2-U)^{r-m},\qquad
 F_m(0)=-N,\quad F_m(2)=-\sigma .
\]
Its leading coefficient is \(a=(-1)^{r-m}\binom{r-1}{m-1}\), by comparing leading coefficients of the derivative. The resultant with \(F'_m\) therefore gives
\[
 \operatorname{disc}(F_m)
 =(-1)^{(r-1)/2}\sigma^{r-m}
   r^r\binom{r-1}{m-1}^{r-1}N^{m-1}.
 \tag{2}
\]
It is nonzero, and no possible extra prime above \(r\) enters. When \(r=m\), equivalently take \(F_r(U)=U^r-N\); the same formula holds.

Suppose \(p>r\) and \(p\mid N\). Modulo \(p\), the only repeated root is 0 when \(m<r\), of multiplicity \(m\), because the first nonzero coefficient of \(F_m+N\) is \(2^{r-m}\binom rm\) and the other possible derivative root is 2, where \(F_m(2)\) is a unit. For \(m=r\) the whole reduction is \(U^r\). Over \(\mathbb Z_p\) first divide \(F_m\) by its unit leading coefficient. Hensel factorization splits a degree-\(m\) factor from the simple branches. Uniqueness modulo \(p^e\) identifies the degree-\(m\) factor with \(U^m\bmod p^e\), since \(F_m+N\) already has \(U^m\) as a coprime factor modulo \(p\). Its constant has valuation exactly \(e\), the complementary factor having unit constant. The cluster therefore has a single Newton side from \((0,e)\) to \((m,0)\).

For detail on the inertia calculation, pass to the maximal unramified extension of the local field, then adjoin a uniformizer to power \(1/b\), with \(b=m/\gcd(m,e)\). Scale each cluster root by \(p^{e/m}\). The reduced equation for the scaled root is \(Z^m+c\) with \(c\ne0\); its roots are distinct because \(p>m\). Hensel lifts all of them over this tame extension. A generator of its inertia multiplies the scaled leading coordinate of the original root by a root of unity of exact order \(b\). Thus the inertia action has \(\gcd(m,e)\) cycles of length \(b\) on the cluster and fixes all simple branches. The tame different formula, or the conductor of the permutation representation, gives (1). The same argument also yields the exact local index of the monic order after dividing by \(a\): its exponent is \(((m-1)e-m+\gcd(m,e))/2\).

## The algebras needed for recovery are fields

For \(m=r\) choose a primitive \(p\mid N\). Such a prime exists: in the minus case every prime dividing \(N\) has order \(r\) for the base 2; in the plus case \(3\) occurs exactly once, and each prime of \(N/3>1\) has order \(2r\). Such a prime has \(p\ge2r+1\), so \(e<r\). Every root of \(F_r\) has valuation \(e/r\), forcing a factor over \(\mathbb Q_p\) to have degree divisible by \(r\). This proves irreducibility.

Now assume \(2\le m\le3r/20\). For \(s=2+\sigma\), reduce \(F_m(U+s)\) modulo \(r\) to obtain \(U^r\). Its linear coefficient has valuation exactly one, by the derivative formula at \(s\in\{1,3\}\). If the constant has valuation one, the polynomial is Eisenstein. If the constant has higher valuation, its \(r\)-adic Newton polygon contains a segment of horizontal length \(r-1\) and slope \(-1/(r-1)\); the same remains true if the constant is zero. Thus reducibility over \(\mathbb Q\) could occur only with a rational root.

At a hypothetical root \(U=A/B\) in lowest terms, \(B>0\), use the complementary binomial tail, which at a root equals \(-\sigma\). Multiplying by \(B^r\) shows \((2B-A)^{r-m+1}\mid B^r\); coprimality gives \(2B-A=\pm1\). Thus
\[
 B^{r-m+1}\le 3^{m-1}\sum_{j<m}\binom rj ,
\]
by \(|A|\le3B\). For \(B\ge2\), this contradicts the binomial bound \(\sum_{j<m}\binom rj\le (20/17)^r(17/3)^{3r/20}\), obtained by weighting with \((3/17)^j\). The strict comparison is the integer inequality \(20^{20}<2^{17}17^{17}\). For \(B=1\), the only candidates are \(A=1,3\). At 1 the complementary sum is at least \(1+r\). At 3 it is alternating, with each succeeding term having absolute size at least 17 times the preceding term, so its absolute size exceeds one. Neither is a root. This proves irreducibility in the claimed range.

Let \(R\) be the product of primes \(p>r\) dividing \(N\), obtained as the \((r-1)\)-st root of the part of \(|\operatorname{disc}\mathcal K_r|\) on these primes. Let \(D_m\) be the corresponding part of \(|\operatorname{disc}\mathcal K_m|\), set \(T_1=R\), and \(T_m=R^m/D_m\). At a prime \(p\mid R\), the exponent of \(T_m\) is \(\gcd(m,e)\). Consequently
\[
 \prod_{d\mid m}T_d^{\mu(m/d)}
 =\left(\prod_{\substack{p>r\\m\mid v_p(N),\ p\mid N}}p\right)^{\varphi(m)} .
\]
This is Möbius inversion of \(\gcd(m,e)=\sum_{d\mid m,\,d\mid e}\varphi(d)\). Since \(e\le\log(2^r+1)/\log(2r+1)<3r/20\) for \(r\ge53\), the stated field table determines every \(e\). The inequality follows at \(53\) and thereafter from the increasing denominator, or from \((2r+1)^{3/20}>2(1+2^{-r})^{1/r}\).

## Many symmetric splitting fields with the same quadratic field

Fix \(r\) large and choose odd primes \(m\) with
\[
 \frac{\log(2^r+1)}{\log(2r+1)}<m\le\frac{3r}{20}.
\]
For either sign, at every primitive \(p\mid N\) the inertia action contains an \(m\)-cycle. The group is transitive by irreducibility and primitive by its prime degree. [Jordan's theorem in the form stated by Jones](https://doi.org/10.1017/S000497271300049X) gives \(A_r\) inside the group. Equation (2) has squareclass \(r^*=(-1)^{(r-1)/2}r\), so the group is \(S_r\) and its quadratic sign field is \(\mathbb Q(\sqrt{r^*})\). The number of admissible \(m\) is \((3/20+o(1))r/\log r\).

These splitting fields, for all such \(m\) and both signs at this same \(r\), are distinct. At a chosen primitive prime of one sign, the other sign is unramified and the various fields of that sign have different prime inertia orders \(m\). Over the common quadratic their Galois groups are \(A_r\), which are simple. Distinct fields therefore give surjective pair projections; a subdirect product of nonabelian simple groups with all pair projections surjective is the full product by Goursat's lemma and induction. They are thus mutually linearly disjoint over \(\mathbb Q(\sqrt{r^*})\). At any primitive \(p\) of one sign the tame inertia order in their joint splitting field is the product of the selected \(m\)'s for that sign: it is cyclic and projects onto each of the cyclic groups of distinct prime order.

There is also a useful relative unramified form. For a fixed sign let \(L\) be the product of the selected \(m\)'s and put \(K=\mathbb Q(\sqrt{r^*},\zeta_L,N^{1/L})\). This base extension is solvable, so it has trivial intersection over the common quadratic with the product-\(A_r\) splitting extension. At \(p>r\) dividing \(N\) its tame ramification index is \(L/\gcd(L,e)\), by the same single-side Newton and unit calculation. This contains every inertia order that must be killed, so the tame form of Abhyankar's lemma makes the relative compositum over \(K\) unramified at every prime over \(p>r\). At other such primes the splitting extensions were already unramified. This constrains the ramification model without excluding its high-prime square witnesses.
