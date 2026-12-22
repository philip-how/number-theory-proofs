# All-height square-owner screens from sparse exact orders of moving rational directions

AI-assisted proof note, 22 December 2026. This gives an exclusion for actual singleton square witnesses satisfying a specified multiplicative-order condition. It does not force unrestricted witnesses to meet that condition. It extends the [fixed logarithmic target-order screen](plus-three-logarithmic-target-orders-all-heights.md) in two ways: the rational directions move, with a true-height normalization, and sparse menus of exact orders allow a larger logarithmic endpoint. The effective height statements below use the independently checked explicit rational abc inequality.

Work with the fixed values \(2^n+3\) (the sign \(-3\) is handled identically away from any zero value). Take primitive direction vectors \(v=(a,b)\in\mathbb Z^2\setminus\{0\}\), identified up to sign, and put
\[
 z_v=2^a(-3)^b,\qquad
 h(v)=\log\max(|\operatorname{num} z_v|,\operatorname{den} z_v).
\]
Independence implies \(h(v)\asymp |a|+|b|\). For primes \(p>3\) let \(e_v(p)=\operatorname{ord}_p(z_v)\). Write \(\mathcal M\) for a fixed menu of orders satisfying
\[
             \#\{e\in\mathcal M:e\le U\}\ll
                         U^\theta/(\log(2U))^\psi,\qquad
             0<\theta\le1,\quad \psi\ge0.                     \tag{1}
\]
In particular all orders have \((\theta,\psi)=(1,0)\); exact \(k\)-th powers of primes have \((1/k,1)\). Put \(\alpha=2/(1+\theta)\), so \(1\le\alpha<2\) for \(\theta>0\). Denote by \(L_j\) the iterated natural logarithm (truncated at one for small arguments).

We screen actual square owners \(p^2\mid2^n+3\) for which **some** direction \(v\) of height \(h(v)\le R=R(X)\) has \(e=e_v(p)\in\mathcal M\) and
\[
                      h(v)e\le C(\log p)^\alpha L_3(p)^\gamma.             \tag{2}
\]
Here \(C>0,\ \gamma\in\mathbb R\) are fixed. We permit \(R\ge1\) with \(R\le(\log X)^{o(1)}\). This normalization measures the entire relation height, not just the order of the rational direction.

## 1. Counting the candidate primes by their true relation height

Consider \(T<\log p\le2T\), and suppose \(R\le T^{\alpha/2}\). For each direction write \(z_v=A/B\) in coprime signed rational form. The nonzero marker \(\Phi_e(A,B)\) has logarithmic absolute size at most
\[
                   \varphi(e)(h(v)+\log2)\ll e h(v).
\]
It is nonzero by multiplicative independence. A prime of exact order \(e\) divides this marker, so there are at most \(O(eh(v)/T)\) candidate primes in the logarithmic band for that direction and order. By (2) the permitted orders are at most \(U\ll T^\alpha L_2(T)^\gamma/h(v)\), and \(\log U\asymp\log T\) with the assumed bound on \(R\). Using (1) and \(\sum_{e\le U,\ e\in\mathcal M}e\ll U^{1+\theta}/(\log(2U))^\psi\) gives at most
\[
       O\!\left(\frac{T^{\alpha(1+\theta)-1}
                  L_2(T)^{\gamma(1+\theta)} h(v)^{-\theta}}
                       {(\log T)^\psi}\right)
\]
candidates for this direction. The sum of \(h(v)^{-\theta}\) over directions of height at most \(R\) is \(O(R^{2-\theta})\), by the elementary lattice count in a fixed two-dimensional norm ball. Since \(\alpha(1+\theta)=2\), the final band bound is
\[
        N(T,R)\ll
          \frac{R^{2-\theta}T\,L_2(T)^{\gamma(1+\theta)}}{(\log T)^\psi}.
                                                                \tag{3}
\]
No distribution thesis for multiplicative orders or for lifted phases is used in this bound.

For common-Wieferich primes to 2 and 3, the same candidate count gains \(1/L_2(T)\). Indeed at such a prime the exact order \(e\) of \(A/B\) lifts unchanged to modulus \(p^2\), hence \(p^2\mid A^e-B^e\). The effective rational abc inequality bounds the logarithmic radical deficit of that integer by \(O(eh(v)/L_2(eh(v)))\): the original two power terms have their radicals on the fixed support \(\{2,3\}\), and the reduced triple is coprime. This deduction uses the [checked explicit abc statement](https://math.mit.edu/~drew/abc-lean/) lines 114–120, choosing the parameter of order \(\log\log(eh(v))\). Nonzero divisibility gives \(eh(v)\gg T\), while (2) gives a fixed power upper bound in \(T\); therefore \(L_2(eh(v))\asymp L_2(T)\). Divide its deficit budget by \(T\) instead of using the full marker height. The common-Wieferich analogue of (3) is consequently
\[
        N_{\rm CW}(T,R)\ll
          \frac{R^{2-\theta}T\,L_2(T)^{\gamma(1+\theta)-1}}
                         {(\log T)^\psi}.                      \tag{4}
\]
This also clarifies which iterated logarithm is reached by the stronger explicit abc statement. For all orders (\(\theta=1,\alpha=1\)), (2) with \(\gamma<1\) is pointwise impossible at every sufficiently large common-Wieferich prime, since an actual marker square requires \(eh(v)\gg(\log p)L_3(p)\).

## 2. All-height transfer with the stronger explicit abc height

The same checked rational abc, applied to \(2^n+3\), gives the uniform actual square-owner height
\[
        \log p\le C_1 X/L_2(X)\qquad(X<n\le2X)
\]
for an absolute constant \(C_1\): radical deficit is \(O(n/\log\log n)\). Thus \(T_{\max}=C_1X/L_2(X)\) suffices. Fix \(0<\eta<1/2\), and consider \(p>X^\eta\), so \(T\gg\log X\) and \(R\le T^{\alpha/2}\) under the stated slow-growth hypothesis. Summing (3) over dyadic log-prime bands gives at most
\[
      O\left(\frac{X}{(\log X)^\psi}\,
                   R^{2-\theta} L_2(X)^{\gamma(1+\theta)-1}\right)
                                                                \tag{5}
\]
candidates. The common-Wieferich count instead has exponent \(\gamma(1+\theta)-2\).

For ordinary actual supporting primes the square period is \(p d_p\), \(d_p=\operatorname{ord}_p(2)\). On actual support the subgroup generated by \(2,-3\) has order \(d_p\), so \(d_p\gg(\log p)^2\) by the elementary rank-two relation argument. The bulk contribution in an integer row block is thus at most \(O(X\sum_{p>X^\eta}1/(p\log^2 p))=o(X)\); the endpoint contribution is (5). For prime rows and \(p d_p\le\sqrt X\), Brun–Titchmarsh gives \(O(X/(\varphi(p d_p)\log X))\) per reduced class (a nonreduced class contains no prime row \(>X\)). Its reciprocal sum is \(o(1)\). For periods \(>\sqrt X\), the elementary \(X/(p d_p)+1\) bound costs \(o(X/\log X)\) in bulk by the stronger rank-two estimate; the endpoint count is still (5).

Hence the screened ordinary squares with \(p>X^\eta\) are absent on density-one integer rows if
\[
          (\log X)^{-\psi} R^{2-\theta}L_2(X)^{\gamma(1+\theta)-1}=o(1);
\]
on relative-density-one prime rows the sufficient condition is the same with \((\log X)^{1-\psi}\) in place of \((\log X)^{-\psi}\). There is **no imposed upper prime cutoff** beyond that of the actual square-owner equation.

For common-Wieferich primes on actual support the tame period \(d_p\) replaces \(p d_p\). If \(\psi\ge1\) and \(R^{2-\theta}\le L_2(X)^{1-\epsilon}\) for fixed \(\epsilon>0\), (4) suffices for the bulk on prime rows as well. Indeed the sum of \(1/d_p\) over the screened primes with \(p>X^\eta\) is bounded by
\[
  \ll R^{2-\theta}
       \sum_{\substack{T\ {\rm dyadic}\\T\gg\log X}}
       \frac{L_2(T)^{\gamma(1+\theta)-1}}{T\,(\log T)^\psi}
   \ll \frac{R^{2-\theta} L_3(X)^{O(1)}}{\log X\, L_2(X)}
     =o(1/\log X).
\]
This uses only \(d_p\gg(\log p)^2\) and the cumulative band bound. Thus the elementary count \(X/d_p+1\) for prime or integer rows yields relative-density-one clearance for the common-Wieferich portion when its endpoint count (4) summed through the height also gives \(o(X/\log X)\). A nonordinary prime with an actual square hit is necessarily common Wieferich, because \(-3=2^n\) modulo \(p^2\); no additional type is omitted in this screened range.

## 3. Two consequences

**All orders.** For \(\theta=1,\psi=0,\alpha=1\), take fixed \(\gamma<1/2\) and \(R=o(L_2(X)^{1-2\gamma})\). Every square witness above \(X^\eta\) satisfying \(h(v)e_v(p)\le C\log p\,L_3(p)^\gamma\) is absent on density-one integer rows. Common-Wieferich primes in that condition are automatically impossible for large \(p\). This reaches a larger iterated-logarithmic scale than the earlier \(L_4(p)\) form of the logarithmic target-order screen.

**Exact prime-power orders.** For \(\mathcal M=\{q^k:q\text{ prime}\}\), \(k\ge1\) fixed, let \(\alpha=2k/(k+1)\) and \(\gamma<k/(k+1)\). If
\[
      R^{\,2-1/k}=o\!\left(L_2(X)^{1-\gamma(1+1/k)}\right)
       \quad\text{and}\quad R^{\,2-1/k}\le L_2(X)^{1-\epsilon},
\]
then the screened squares above \(X^\eta\) of either ordinary or common-Wieferich type are absent on relative-density-one prime rows. Common-Wieferich squares alone admit the enlarged endpoint \(\gamma<2k/(k+1)\) with the corresponding exponent \(2-\gamma(1+1/k)\) in the little-o condition, and the same bulk restriction. These are growing menus of rational directions, including \(-3/2^j\), with an actual-condition height normalization.

The argument provides no theorem that a generic actual square owner has any such low-order direction.
