# Dual-base cyclotomic symbols force a genuinely contaminated source block

31 December 2026. AI-assisted partial theorem for the separate hypothetical all-good fixed dyadic shift. This uses **simultaneous global reciprocity for bases 2 and c on the same actual homogeneous norm**, and the audited finite-log inverse and uniform Stepanov zero theorem. It shows that merely supplying enough full native inverse-pole groups can never suffice when the two symbol remainders are sparse. It does not eliminate the unrestricted c-only prime factors of these norms, and is not a fixed-shift squarefree-infinitude or all-good exclusion theorem.

Assume an odd positive \(c>1\) with every sufficiently late \(2^n+c\) squarefree. Fix an ordinary base-2 auxiliary prime \(p\ge5\), \(p\nmid c\). Here \(p\) is the auxiliary prime; \(q\) denotes a prime factor of a real norm. Let
\[
 x=2^n,\quad F(n)=\Phi_{2p}(x,c)
      =\prod_{\zeta\ {\rm primitive}\ p}(x+c\zeta),\qquad
 z=-x/c\pmod q,
\]
for integer \(n\ge1\). Each \(q\ne p\) dividing this norm is coprime to \(2c\), has \(z\) of exact order \(p\), and gives a unique prime ideal of norm \(q\) dividing \(x+c\xi\) in the cyclotomic field, as in the previously published [higher/composite cyclotomic reciprocity identity](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/cyclotomic-higher-composite-reciprocity.md). Define the two tame exponents \(k_2(q,n),k_c(q,n)\in\mathbb F_p\) by
\[
 2^{(q-1)/p}=z^{k_2},\qquad c^{(q-1)/p}=z^{k_c}\pmod q.
\]
The elementary relation \(z=-2^n/c\), with the exponent \((q-1)/p\) even, gives the exact congruence
\[
                     k_c=n k_2-(q-1)/p\quad\text{in }\mathbb F_p. \tag{1}
\]

## 1. The second exact reciprocity sum

Write \(\beta_p(b)=(b^{p-1}-1)/p\bmod p\) for \(b=2,c\). The first symbol identity from the cited theorem (\(m=s=h=1\)) is
\[
 \sum_{q\mid F,\ q\ne p} v_q(F) k_2
 =\beta_p(2)
 \begin{cases}x/(x+c),&x+c\not\equiv0\bmod p,\\
               1/2,&x+c\equiv0\bmod p.\end{cases}                 \tag{2}
\]
The simultaneous \(c\)-symbol identity is
\[
 \sum_{q\mid F,\ q\ne p} v_q(F) k_c
 =-\beta_p(c)
 \begin{cases}c/(x+c),&x+c\not\equiv0\bmod p,\\
               1/2,&x+c\equiv0\bmod p.\end{cases}                 \tag{3}
\]
Here \(\beta_p(c)\) may vanish; no hypothesis of ordinary auxiliary status to \(c\) is needed.

We justify (3) using exactly the same conductor-two local calculation as the cited theorem, rather than changing its base in the integer row without notice. In \(K=\mathbb Q(\xi)\), \(\xi\) primitive of order \(p\), use the norm-residue symbol \((c,\cdot)_p\) with the same arithmetic Frobenius convention. At the unique place over \(p\), if \(\beta_p(c)=0\) the unit \(c\) is already a \(p\)-th power in \(\mathbb Q_p\) (split its Teichmüller factor and use the principal logarithm of valuation at least two), so its local symbol is trivial. Otherwise the conductor is exactly two by the same Eisenstein/uniformizer computation for the rational ordinary unit \(c\) as in §1 of the cited theorem. Its value on \(\xi\) is \(\xi^{\beta_p(c)}\) by global reciprocity for \((c,\xi)\): the tame primes dividing \(c\) give the combined exponent \(-B_1\) of that calculation, and \(B_1\equiv\beta_p(c)\bmod p\). Rational local scalars have trivial character by Galois invariance; therefore the character of \(1+\alpha(\xi-1)\) is \(\xi^{\beta_p(c)\bar\alpha}\), and that of \(\xi-1\) is \(\xi^{\beta_p(c)/2}\), exactly as in the cited computation. Apply this to \(x+c\xi\): for a unit \(x+c\), the first local coefficient is \(c/(x+c)\); for a singular \(x+c\), the factor \(c(\xi-1)\) leaves a unit congruent to 1 mod \((\xi-1)^2\), since \(p\ge5\) and \(v_\xi(x+c)\ge p-1\). The exceptional \(p=3\) correction is deliberately avoided.

At rational primes dividing \(c\), \(x+c\xi\) reduces to the rational unit \(x=2^n\); the combined tame symbols there equal those for \((c,x)\) and their product over the rational prime is Galois-invariant, hence one (the only full-Galois invariant element of \(\mu_p\) is 1). At primes above 2 both \(c\) and \(x+c\xi\) are units. Every other nontrivial tame contribution comes from the unique norm-divisor place over \(q\ne p\); its tame exponent is \(v_q(F)k_c\) by the same norm calculation as for \(k_2\). Taking the negative local exponent by global reciprocity proves (3), including the case \(\beta_p(c)=0\).

## 2. Selected versus c-only sources on one actual block

Choose \(H=\operatorname{ord}_p(2)\le p-1\) or any positive multiple prime to \(p\), and a positive seed \(n_0\). Use the complete real integer block \(n=n_0+Hj\), \(0\le j<p\). The right sides of (2),(3) are constants \(\lambda,\mu\) respectively; \(\lambda\ne0\), since the auxiliary is ordinary to 2. No nonsingularity choice of \(n_0\) is needed.

A prime with \(k_2\ne0\) is a selected base-2 source. By the prior true-order argument it is an actual contact prime for \(2^n+c\), hence under all-good it is Wieferich to 2 and \(v_q(F(n))=1\). Write \(d_q=\operatorname{ord}_q(2)\), \(b_q=v_p(d_q)=v_p(q-1)\ge1\), \(d_q=p^{b_q}e_q\), and let \(r_q\bmod d_q\) be its actual contact phase \(2^{r_q}=-c\bmod q\). Then \(k_c=r_q k_2\) modulo \(p\), because \(q\) is odd and the sign disappears in the exponent \((q-1)/p\).

For a full selected source, meaning \(b_q=1,\ e_q\mid H\) and compatible seed phase, the base-2 coefficient is \(D_q/(j-a_q)\) away from the pole \(a_q=(r_q-n_0)/H\bmod p\) and zero at that pole. Here \(D_q=(q-1)/(p H)\bmod p\), equivalently \(((q-1)/d_q)e_q/H\), and \(r_q=n_0+H a_q\bmod p\). The expression \((q-1)/(pH)\) is interpreted as \(((q-1)/p)\,H^{-1}\) in \(\mathbb F_p\). Group full coefficients by pole, denoting their sums \(D_a\) (zero for absent poles). Let
\[
 R_2(j)=\sum_{a\ne j}D_a/(j-a),\qquad
 R_c(j)=\sum_{a\ne j}(n_0+Ha)D_a/(j-a).
\]
For every \(j\in\mathbb F_p\) these exact full contributions obey
\[
 R_c(j)=(n_0+Hj)R_2(j)-H\sum_aD_a+H D_j.                        \tag{4}
\]
This follows termwise from \(a/(j-a)=j/(j-a)-1\), retaining the missing pole's \(D_j\). Other selected primes have mixed periods \(e_q\nmid H\), or \(b_q>1\) and can occur only once per complete block, as in the earlier source theorem. Let \(E_2(j)\) be their actual sum in (2), so \(R_2=\lambda-E_2\) and \(\sum_jE_2(j)=0\). Their \(c\)-symbol contributions need not be identical, but occur only at the same actual source positions.

A **c-only source** means \(k_2=0,k_c\ne0\). From (1) it has \(v_p(q-1)=1\) and \(p\nmid d_q=\operatorname{ord}_q(2)\), with \(k_c=-(q-1)/p\bmod p\) independent of the seed. Such \(q\) does not contact the original shift: \(z\) has order \(p\) outside the base-2 subgroup and consequently \(-c\notin\langle2\rangle\). No Wieferich or depth-one assertion is made for these other primes, which are real factors of the homogeneous norm.

For a fixed c-only \(q\), all its norm contacts are one phase modulo \(d_q\). Indeed if two seeds have primitive-\(p\) ratios, their quotient \(2^{n-n'}\) lies both in the order-\(p\) subgroup and in the subgroup of order \(d_q\) prime to \(p\), hence is one. Conversely another exponent in the same phase gives the same primitive ratio. If \(d_q\mid H\) and the seed is compatible, this c-only prime contributes its constant symbol times the actual valuation at every block position. The valuations are constant except at most one exceptional position. To see this, the exact cyclotomic norm valuation is \(v_q(z_n^p-1)\) for the rational unit \(z_n=-2^n/c\), since the other factor \(z_n-1\) is a unit. For distinct \(j,j'\), the difference \(z_n^p-z_{n'}^p\) has exact valuation
\[
 v_q(2^{d_q}-1)+v_q(H),
\]
by LTE applied to \(2^{pH(j-j')}\), where \(q>p\) and \(0<|j-j'|<p\), \(q\nmid p d_q\). Denote this common valuation by \(w\). If any of the norm valuations is less than \(w\), all equal that minimum; otherwise all are at least \(w\), with at most one strictly greater. This proves the claimed constant-baseline-plus-one-exception profile at the full actual depths, not merely modulo \(p\).

Thus the absorbed c-only sources (\(d_q\mid H\)) have a combined constant contribution \(U_0\), plus at most one exceptional position per source. If \(d_q\nmid H\), it has mixed step period \(d_q/\gcd(d_q,H)>1\), and contributes at at most the corresponding ceiling of \(p\) divided by that period. If \(H=\operatorname{ord}_p(2)\), the absorbed c-only prime count is at most \(H\log2/\log(p+1)=O(p/\log p)=o(p)\): they all divide \(2^H-1\) and \(q>p\). No count assumption on the mixed c-only primes is used.

Let \(E_c(j)\) be the actual remaining \(c\)-sum (mixed/higher selected contribution, mixed c-only contribution, and exceptions above). Equations (2),(3) now say
\[
                  R_2=\lambda-E_2,\qquad
                  R_c=\mu-U_0-E_c.                              \tag{5}
\]

## 3. Dual-symbol sparse contamination obstruction

Write
\[
 T_2=\#\operatorname{supp}E_2,\qquad
 T=\#(\operatorname{supp}E_2\cup\operatorname{supp}E_c).
\]
At all \(p-T\) positions outside these error supports, (4),(5) force
\[
 D_j=A-\lambda j,\qquad
 A=(\mu-U_0-n_0\lambda)/H+\sum_aD_a.                             \tag{6}
\]
On the other hand, the exact inverse convolution formula in the audited finite-log sparse-error theorem gives
\[
 D_j=D_0+\lambda j+\sum_{t\ne0}t E_2(t)L_p(j/t)
\]
for every \(j\), with \(L_p(X)=\sum_{i=1}^{p-1}X^i/i\). Hence the finite-log polynomial
\[
 f(X)=(D_0-A)+2\lambda X+\sum_{t\ne0}tE_2(t)L_p(X/t)
\]
vanishes at those \(p-T\) distinct field positions. Its linear drift \(2\lambda\) is nonzero because \(p\) is odd. By the independently audited uniform Stepanov root theorem,
\[
 \boxed{\quad
  p-T\le 1000 (T_2+1)^{1/3}p^{2/3};
 \quad\text{if }T_2=0,\ \ p-T\le1.\quad}                         \tag{7}
\]
In particular if \(T_2=o(p)\), necessarily \(T=(1-o(1))p\). It is **impossible** for both symbol remainders to be sparse on the same complete block, even when arbitrarily many full selected native primes are allowed. Without supposing any sparsity, since \(T_2\le T\), (7) also forces \(T\gg p\) with an absolute (small) constant for sufficiently large \(p\). For instance \(T<p/10^{11}\) is incompatible for large \(p\).

For the block with \(H=\operatorname{ord}_p(2)\), absorbed c-only exceptions contaminate \(o(p)\) positions as shown above. Therefore the union of actual selected mixed/higher positions or actual mixed c-only positions must contain a positive proportion of the block. If the selected errors are sparse, the c-symbol errors must cover almost all positions; when these selected mixed/higher contributions themselves occupy \(o(p)\) positions (a stronger condition than cancellation-sparsity \(T_2=o(p)\)), it follows that actual mixed c-only factors occupy almost all positions. Such c-only primes do not contact the original shift at all; they belong to the different cyclotomic norm. Thus the theorem detects a genuine additional **noncontact source requirement** beyond the near-total full native pole bound. It does not assume those c-only primes are Wieferich, nor bound their unrestricted true population. In particular it does not by itself exclude all-good or prove fixed-shift squarefree infinitude.
