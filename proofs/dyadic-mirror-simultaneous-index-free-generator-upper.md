# Explicit simultaneous index-prime-to-owner generators in signed dyadic mirror cubics

AI-assisted partial theorem, 29 December 2026. This gives an upper bound complementing the lower bounds in [the signed mirror cubic note](fixed-signed-dyadic-mirror-index-gap.md). It shows exactly what a direct local construction produces, without claiming a sufficiently low index to contradict the Subspace Theorem gap.

## 1. Actual repeated prime bank and an integral quadratic coefficient

Fix a positive odd integer \(c\), a sign \(\sigma=\pm1\), and an actual sufficiently large row \(N=2^n+\sigma c>0\). Use the signed mirror notation
\[
 a=1\text{ or }2,\quad X=2^m\text{ or }2^{m+1},\quad D=ac,\quad
 X^2+\sigma D=aN,
\]
according to the parity of \(n\). Put \(F(Z)=Z^3+3\sigma D Z-2DX\), let \(\theta_0\) be its real root, \(K=\mathbb Q(\theta)\), and \(J=[\mathcal O_K:\mathbb Z[\theta]]\). Write \(M=(2DX)^{1/3}\), so the three root moduli and mutual separations are \(O_c(M)\), and \(M\asymp_c X^{1/3}\).

Let \(\mathcal P\) be any nonempty set of actual repeated primes \(p\nmid6D\) in \(N\), with depth \(h_p=v_p(N)\ge2\). Set
\[
 j_p=\lfloor h_p/2\rfloor,\quad P_p=p^{j_p},\quad
 R=\prod_{p\in\mathcal P}P_p,\quad W=2\cdot6^{|\mathcal P|}.
\]
By the local index formula of the signed mirror theorem, \(v_p(J)=j_p\) at each of these primes. All statements below are uniform in these depths and the set \(\mathcal P\). Choose an integer \(r\equiv\sigma X\pmod R\) with \(|r|\le R/2\), and put
\[
 \beta=(\theta-r)(\theta+2r)/R
       =(\theta^2+r\theta-2r^2)/R.
\]
This element is integral. To verify this at \(p\in\mathcal P\), expand \(F\) around its double-root residue \(r_0=\sigma X\). The constant term \(F(r_0)=\sigma X(X^2+\sigma D)\) has valuation \(h_p\), its linear coefficient \(3(X^2+\sigma D)\) also has valuation \(h_p\), the quadratic coefficient \(3\sigma X\) is a unit, and the cubic leading coefficient is one. The Newton polygon therefore gives the two double-residue roots valuation \(h_p/2\) after subtracting \(r_0\). The simple-residue root is congruent to \(-2r_0\) modulo \(p^{h_p}\), by Hensel's lemma since \(F(-2r_0)=-8\sigma X(X^2+\sigma D)\) has valuation \(h_p\) and the derivative there is a unit. Because \(r-r_0\) is divisible by \(P_p\), at every root at least one of \(\theta-r,\theta+2r\) has valuation at least \(j_p\), and the other is integral. Division by \(R\) therefore preserves integrality at \(p\). At every prime not in \(\mathcal P\) its denominator is a unit. This proves the claim.

## 2. Simultaneous p-index-free generator

For any integers \(u,w\) let
\[
 \psi=w+u\theta+\beta,\qquad A=Ru+r.
\]
It is integral and nonrational, hence generates the cubic field. Comparing conjugate differences as in the earlier index formula gives exactly
\[
 I(\psi)=[\mathcal O_K:\mathbb Z[\psi]]
        =\frac{J\,|F(A)|}{R^3}.                            \tag{1}
\]
Indeed its quadratic coefficient is \(1/R\) and its linear coefficient is \(A/R\); relative to the \(\{1,\theta,\theta^2\}\) discriminant, the factor from the three pair differences is \(F(A)/R^3\).

For \(p\in\mathcal P\), write \(A=r_0+P_p v\) with integer \(v\) (because \(R\) is divisible by \(P_p\)). The exact cubic expansion gives
\[
 \frac{F(A)}{P_p^2}
 \equiv \sigma X\left(\mathbf 1_{h_p=2j_p}\ a\,\frac{N}{p^{h_p}}+3v^2\right)
 \pmod p.                                                   \tag{2}
\]
The constant term is the displayed residue from \(F(r_0)\); the derivative term divided by \(P_p^2\) has valuation at least \(h_p-j_p\ge1\), the quadratic coefficient is \(3\sigma X\), and the cubic term has factor \(P_p\). Since \(p\nmid6D\), the residue polynomial is genuinely quadratic and forbids at most two values of \(v\bmod p\). Moreover \(v\) depends affinely on \(u\) with unit coefficient \(R/P_p\bmod p\), so at most two residue classes of \(u\bmod p\) must be omitted.

There is an allowed integer \(u\) in every interval of \(W\) consecutive integers. Indeed with \(b_p\le2\) forbidden classes per prime, inclusion–exclusion gives
\[
 \#\{\text{allowed }u\}
   =W\prod_{p\in\mathcal P}(1-b_p/p)
      +O\!\left(\prod_{p\in\mathcal P}(1+b_p)\right).
\]
The absolute rounding error is at most \(\prod(1+b_p)\le3^{|\mathcal P|}\) (each CRT class count differs from its length/density by less than one). Since \(p\ge5\), the main is at least \(W(3/5)^{|\mathcal P|}>3^{|\mathcal P|}\). Choose \(u\) in an interval of this length starting at the nearest integer to \((\theta_0-r)/R\), so
\[
 |A-\theta_0|\ll RW.
\]
Then (2) is nonzero at every \(p\in\mathcal P\), whence \(v_p(F(A))=2j_p\). Formula (1) gives \(v_p(I(\psi))=j_p+2j_p-3j_p=0\) simultaneously at all the chosen actual repeated primes. No hypothesis on the other factors of the row is required.

Choose \(w\) nearest \(2r^2/R\), making the constant coefficient of \(\psi\) bounded. Since
\[
 \psi=(w-2r^2/R)+(A/R)\theta+\theta^2/R,\qquad
 |A|\ll_c M+RW,
\]
we obtain the uniform bounds
\[
 \boxed{\operatorname{house}(\psi)\ll_c M^2/R+MW+1,\qquad
 I(\psi)\ll_c J(M^2W/R^2+W^3).}                             \tag{3}
\]
For the second use \(F(\theta_0)=0\): expanding at \(\theta_0\) gives
\(|F(A)|\ll_c M^2|A-\theta_0|+M|A-\theta_0|^2+|A-\theta_0|^3\ll_c M^2RW+R^3W^3\), then (1). The mixed term is absorbed by the other two using \(2xy\le x^2+y^2\). The constants in (3) are independent of the actual prime bank. Since the distinct primes in \(R\) satisfy the standard bound \(\omega(R)=o(\log R)\), we have \(W=R^{o(1)}\) as \(R\to\infty\), and it is bounded when \(R\) is bounded.

## 3. Consequence and comparison to the lower gap

For a single actual repeated prime \(p\), the same construction can simply use three consecutive \(u\)'s, since at most two residues are forbidden; the absolute value of \(W\) may be replaced by a fixed constant. For a genuine singleton square owner \(p^2\mid N\) of exact depth two with the remaining cofactor squarefree, \(R=p\), \(J\asymp_c p\). In the range \(p=X^{o(1)}\), (3) therefore gives a p-index-free generator with
\[
 \operatorname{house}(\psi)\ll_c X^{2/3}/p,\qquad
 p^2 I(\psi)\ll_c p X^{2/3}+p^3.
\]
The house estimate matches the unconditional lower bound for p-index-free generators in the signed mirror theorem, but the index estimate is just above, not below, the strict low-index sector \(p^2 I\le X^{2/3-\epsilon}\) to which the deeper coefficient gap applied. Thus this natural exact local construction proves existence of small-house generators with the required local indices deleted, but it does not supply a generator to which that stronger low-index theorem applies. For arbitrary repeated parts one may take all good repeated primes as the bank, obtaining simultaneous removal of their generated-order indices with the quantified subpower interval loss. No arbitrary singleton exclusion or squarefree-infinitude result follows.
