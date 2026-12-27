# Labeled large-overlap cutoff for actual ordinary dyadic square owners

AI-assisted partial result, 27 December 2026. The Kummer estimate is conditional on the explicitly named Dedekind ERH hypothesis. The final marker bound is unconditional. These count actual ordinary owners, not a modeled pair of tame and wild phases. They remove a superlinear prime-height branch when the exponent and \(p-1\) share a sufficiently large prescribed divisor, but not primes with small overlap or unrestricted isolated owners.

Fix the shifted power \(2^n+3\). A prime \(p\ge5\) is ordinary if \(v_p(2^{\operatorname{ord}_p(2)}-1)=1\). Consider sampled rows \(n=a_0+Lm\), \(X<m\le2X\), for \(0\le a_0<\infty\) fixed and positive integer \(L=L(X)\le X^A\), with fixed \(A\). We count only actual ordinary \(p>X,\ p\nmid L\) with \(p^2\mid2^n+3\). Each such prime has at most one sampled row because the lifted order of \(2^L\bmod p^2\) is
\[
\frac{p\operatorname{ord}_p(2)}{\gcd(p\operatorname{ord}_p(2),L)}
=\frac{p\operatorname{ord}_p(2)}{\gcd(\operatorname{ord}_p(2),L)}\ge p>X.
\]
For the unrestricted integer-exponent sample \(X<n\le2X\), take \(a_0=0,L=1\). The same transfers below bound the number of prime \(m\), since they count all sampled rows; in particular a power saving against \(X\) gives relative-density-one clearance for prime \(m\).

## 1. A labeled Kummer split-prime count uniform in the divisor and residue

Let \(g\ge2\) be coprime to 6, and let \(a\) be any integer residue modulo \(g\). Suppose an actual prime \(p>3\) divides \(2^n+3\) and satisfies
\[
g\mid p-1,\qquad n\equiv a\bmod g .
\]
Put \(u_a=-3\,2^{-a}\in\mathbf Q^\times\), interpreted using any integer representative of \(a\). Reduction gives \(u_a=(2^{(n-a)/g})^g\bmod p\), so \(p\) splits completely in
\[
K_{g,a}=\mathbf Q(\zeta_g,u_a^{1/g}).
\]
Indeed \(p\nmid 6g\), the polynomial \(T^g-u_a\) has all its distinct roots modulo \(p\) because \(g\mid p-1\), and the field is its splitting field. Changing \(a\) modulo \(g\) multiplies the radical by a rational \(g\)-th power and does not change the field. The condition is a fixed **labeled** tame-power condition, not just a residual-index bound.

The field degree is \(g\varphi(g)\): the intermediate cyclotomic field \(E=\mathbf Q(\zeta_g)\) is unramified at 3 and \(u_a\) has valuation exactly one at any prime there, so adjoining its \(g\)-th root imposes a local ramification index divisible by \(g\), forcing the full relative degree. The logarithmic root discriminant satisfies the uniform bound
\[
      \frac{\log|\Delta_{K_{g,a}}|}{g\varphi(g)}
                            \le 2\log g+\log6.                 \tag{1}
\]
To check this, the cyclotomic logarithmic root discriminant is at most \(\log g\). At primes above 2 or 3 the relative extension is tame (its degree is \(g\) coprime to 6); the relative discriminant exponent is at most the extension degree times the residue degree factor, giving normalized logarithmic contribution at most \(\log2+\log3\). At any rational prime \(\ell\mid g\), the radical \(u_a\) is a local unit, so the local integral power basis has polynomial discriminant \(\pm g^g u_a^{g-1}\); the relative discriminant divides that ideal. Summing over primes of \(E\) above \(\ell\) and dividing by \([K_{g,a}:\mathbf Q]\) bounds the contribution by \(v_\ell(g)\log\ell\). Elsewhere the same polynomial discriminant is a unit, so the extension is unramified. This proves (1), entirely independent of the integer size of \(a\).

For the analytic estimate we assume [Dedekind ERH in this precise formulation](https://math.mit.edu/~drew/erh/) and invoke the conditional uniform prime-ideal theorem in Grenié–Molteni, [Explicit versions of the prime ideal theorem for Dedekind zeta functions under GRH, Corollary 1.2](https://arxiv.org/pdf/1312.4463). That corollary gives, for a number field \(K\) of degree \(d_K\) and \(V\ge100\),
\[
 |\psi_K(V)-V|\ll
           \sqrt V\big(\log(2V)\log|\Delta_K|+d_K\log^2(2V)\big)
\]
with an absolute constant. This is the ordinary unsmoothed form; its logarithmic losses are harmless here. Since every completely split prime \(X<p\le P\) contributes \(d_K\log p\ge d_K\log X\) to \(\psi_K(P)\), positivity gives directly, without an error term depending on a large conjugacy set,
\[
\begin{aligned}
\#\{X<p\le P:p\text{ split in }K_{g,a}\}
&\ll \frac{P}{g\varphi(g)\log X}\\
&\quad+\frac{\sqrt P\log(2P)}{\log X}
                \big(\log(2g)+\log(2P)\big).
\tag{2}
\end{aligned}
\]
Here we divided the degree-dependent prime-ideal theorem by the field degree and applied (1). For \(X\le P\le X^B,\ g\le X^A\) with fixed \(A,B\), the error term in (2) is \(O_{A,B}(\sqrt P\log X)\). This uniform, explicitly logarithmically weakened split-prime estimate is sufficient for every power-saving assertion below. No Artin holomorphy or extra character cancellation is used.

## 2. Uniform menu transfer for actual square owners

Let \(\mathcal L_X\) be any finite menu of labels \((g,a)\), with \(2\le g\le X^{A'}\), \((g,6)=1\), and \(a\) a residue modulo \(g\). Put
\[
       S_X=\sum_{(g,a)\in\mathcal L_X}\frac1{g\varphi(g)},
       \qquad J_X=|\mathcal L_X|.
\]
The menu may depend on \(X\), with fixed \(A'\), and may contain multiple residues for the same divisor. For actual ordinary \(p>X,\ p\nmid L,\ p\le P\le X^B\), consider rows with at least one contact satisfying both label congruences from section 1, at any label in the menu. Their number is at most
\[
            O_{A',B}\left(\frac{P}{\log X} S_X
                              +\sqrt P\log X\,J_X\right).      \tag{3}
\]
Indeed each actual owner in this range forces its prime into the corresponding split-prime family, and each prime owns at most one sampled row. Sum (2) over labels, allowing any overcount. This retains the actual square-period restriction, and no uniform distribution of the actual tame or wild phase is assumed.

In particular a sufficient condition for clearance on all but \(o(X/\log X)\) sampled rows (hence also on density-one integer and relative-density-one prime rows) is
\[
                     PS_X=o(X),\qquad
                \sqrt P\,J_X\log^2 X=o(X).                     \tag{4}
\]

## 3. Genuinely growing progression overlap

Let \(Q=Q(X)\mid L\) with \((Q,6)=1\), and consider the actual high ordinary branch
\[
            X<p\le P,\quad p\nmid L,\quad \gcd(p-1,Q)\ge D
\]
for \(2\le D\le Q\). Use the menu of all divisors \(g\mid Q,\ g\ge D\), with their single label \(a=a_0\bmod g\). The actual gcd is in this menu. The number of menu labels is \(\tau(Q)=X^{o(1)}\) uniformly for \(Q\le X^A\), and \(g/\varphi(g)\ll\log\log(3g)\) gives \(S_X\le D^{-2}X^{o(1)}\). Thus for every fixed \(\varepsilon>0\), all but \(o(X/\log X)\) rows have no owner in this branch when
\[
        P\le \min\{X^{1-\varepsilon}D^2,\ X^{2-\varepsilon}\}.
\tag{5}
\]
Indeed (3) gives the power saving \(O(X^{1-\varepsilon/2+o(1)})\). Uniformity requires only the stated polynomial cap on \(L\) and the fixed \(\varepsilon\).

For an explicit genuinely growing stride, start with \(a_0=1\), a squarefree seed \(2^1+3=5\). If desired fix any finite small-prime cleanup cutoff \(T\) and let \(M\) be a fixed multiple of \(p(p-1)\) for all primes \(5\le p\le T\); then \(2^{1+Mm}+3\equiv5\bmod p^2\) for these primes. Choose a fixed prime \(q\ge5\) outside the prime divisors of \(M\) and put
\[
      Q=q^j\asymp X^{1/2},\quad L=M Q,\quad n=1+Lm .
\]
Now \(L<X\) for large \(X\), so every \(p>X\) is automatically coprime to \(L\). Taking \(D=Q\) in (5) (with a slightly smaller fixed slack to absorb the constants in \(Q\asymp X^{1/2}\)) clears all ordinary owners with \(p\equiv1\bmod Q,\ X<p\le X^{2-\varepsilon}\) on density-one sampled rows. The true exponent size is \(n\asymp X^{3/2}\), so the cutoff is of order \(n^{4/3-2\varepsilon/3}\), a superlinear height for this growing-overlap branch. The small cleanup cutoff costs no asymptotic factor. The same conclusion on prime multipliers is relative to their \(X/\log X\) population, not to all integers \(n\).

More generally with \(Q\asymp X^\alpha,\ L\asymp Q,\ D=Q^\tau\) for fixed positive \(\alpha,\tau\le1\), (5) has exponent \(\min(1+2\alpha\tau,2)-\varepsilon\) in \(X\) while the actual row exponent is \(1+\alpha\). For example when \(0<\alpha<1\) and \(\tau>1/2\), this is a genuine gain beyond the true-row linear height for sufficiently small \(\varepsilon\). No exclusion is asserted when an actual owner avoids the divisor overlap itself.

## 4. Unrestricted rows with a large smooth shared divisor

For rows \(X<n\le2X\), choose any fixed integer \(a\) and ask for an actual ordinary \(p>X\) with
\[
g\mid n-a,\quad g\mid p-1,\quad g\ge X^\delta,\quad (g,6)=1,
\qquad g\text{ is }(\log X)^C\text{-smooth},
\]
where \(\delta>0,C>0\) are fixed. Only \(g\le O_a(X)\) can occur, since \(n-a\ne0\) for large \(X\). The full menu has one label per such smooth \(g\), independent of the actual exponent. Write \(\sigma=\max(0,1-1/C)\). The elementary Rankin bound gives
\[
 J_X\le X^{\sigma+o(1)},\qquad
 S_X\le X^{-\delta(2-\sigma)+o(1)}.
\tag{6}
\]
For clarity take any sufficiently small fixed \(\eta>0\) and set \(\theta=\sigma+\eta\). The convergent finite-smooth Euler product \(\prod_{\ell\le(\log X)^C}(1-\ell^{-\theta})^{-1}\) has log \(o(\log X)\): summation over all integers up to the smoothness ceiling bounds its main growth by \(O_\theta((\log X)^{C(1-\theta)}+\log\log X)\), with \(C(1-\theta)<1\). Thus the smooth count through \(O(X)\) is at most \(X^{\theta+o(1)}\). For the reciprocal-weighted sum, use \(1/(g\varphi(g))\ll(\log\log X)/g^2\) and \(g^{-2}\le X^{-\delta(2-\theta)}g^{-\theta}\). Taking \(\eta\) arbitrarily small establishes (6) in the usual exponent sense, sufficient for every fixed slack.

Consequently under the same checked ERH this actual ordinary branch is negligible on integer and prime rows through
\[
        P\le \min\{X^{1+\delta(2-\sigma)-\varepsilon},
                         X^{2-2\sigma-\varepsilon}\}.
\tag{7}
\]
The statement is nonvacuous in the superlinear range when \(C<2\). In particular for \(C=1\), it gives the height \(X^{\min(1+2\delta,2)-\varepsilon}\). Unlike a small residual-index or rough-order screen, this condition is a common smooth divisor of the actual exponent offset and \(p-1\); it need not divide the actual tame order. For prime rows take \(a=1\) or a different fixed shift if the smooth overlap with \(n-a\) is desired; requiring \(a=0\) on prime rows would of course substantially restrict the possible divisors. No positive supply of such overlaps for every high owner is asserted.

## 5. Unconditional comparison for all overlap menus

For fixed \(a\), if \(g\mid n-a,p-1\) then \(u_a^{(p-1)/g}=1\bmod p\). If \(g\ge D\) and \(p\le P\), this places \(p\) among the prime divisors of the nonzero numerator of \(u_a^v-1\) for some \(1\le v\le P/D\). All marker numerators have logarithmic height \(O_a(v)\), so the product has log size \(O_a((P/D)^2)\). Each such \(p>X\) has log size at least \(\log X\). The true ordinary square period then bounds the number of affected sampled rows by
\[
                        O_a\left(\frac{(P/D)^2}{\log X}\right),
\]
without any residue menu size bound or primality distribution theorem. In particular \(P=o(D\sqrt X)\) gives clearance relative even to prime rows. This encompasses the raw prime-exponent order-drop bound in the case \(g=n\), \(a=0\), rather than improving that particular case. The stronger power ceilings (5) and (7) genuinely use the checked Dedekind prime-ideal estimate.

The preceding arithmetic is separate from [mixed-phase labeled lines from neighboring witnesses](plus-three-mixed-phases-kummer-lines.md), which need a neighboring square owner to supply the label, and from the [small-residual-index rough-rank corridor](dyadic-anchor-polynomial-residual-index-sieve.md), which concerns a different rank-height condition. Here the residue label is supplied by the fixed stride or an actual exponent-offset divisor, so the ordinary singleton floor count can be used at polynomial heights beyond the true row scale in the overlap branch. This does not assert that all large actual ordinary owners have such an overlap, nor does it establish fixed-shift squarefree infinitude.
