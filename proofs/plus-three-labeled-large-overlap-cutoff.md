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


## 6. A smoothed endpoint and nested prime-power strides

Under the same Dedekind ERH assumption, the loss in (3) can be sharpened logarithmically. Apply to these labeled fields the smoothed positivity argument already used for the [two-generator residual-index fields](shifted-powers-smooth-residual-index-divisors.md#proof), now at a fixed relative smoothing width rather than an asymptotic prime-ideal estimate. In the notation of Grenié–Molteni ([arXiv:1312.4463v4](https://arxiv.org/pdf/1312.4463)), equations (4.1)–(4.2) give
\[
\psi_K(x)\le \frac{\psi^{(1)}_K(2x)-\psi^{(1)}_K(x)}{x}
 \le \frac32x
 + (2^{3/2}+1)\sqrt x\sum_\rho\frac1{|\rho(\rho+1)|}
 + |r_K|+\frac{1.22}{x}\qquad(x\ge3).
\]
Here \(\psi_K^{(1)}(x)=\int_0^x\psi_K(t)\,dt\), and the nontrivial zeros \(\rho\) are counted with multiplicity. Under ERH each has real part \(1/2\). For \(|\Im\rho|\le5\), Lemma 3.1 bounds the sum of \(1/|\rho|\) by \(O(\log|\Delta_K|+d_K)\), with \(d_K=[K:\mathbf Q]\) and \(|\rho+1|\ge3/2\). For the remaining zeros use their equation (3.7) at \(T=5\), which bounds the sum of \(1/|\rho|^2\) by \(O(\log|\Delta_K|+d_K)\). The constant term in each of those explicit bounds is absorbed by \(d_K\ge1\); also \(|r_K|\ll\log|\Delta_K|+d_K\) by (2.8). All constants are absolute. Consequently
\[
 \psi_K(x)\le \tfrac32x+O\big(\sqrt x(\log|\Delta_K|+d_K)\big).
 \tag{9}
\]
This is a one-sided upper estimate, not an assertion that the usual two-sided sharp asymptotic holds with this error.

Every completely split prime \(p\in(X,P]\) contributes at least \(d_K\log X\) to \(\psi_K(P)\). For \(K=K_{g,a}\), use the degree and root discriminant bound (1) to obtain
\[
\#\{X<p\le P:p\text{ splits in }K_{g,a}\}
 \ll \frac{P}{g\varphi(g)\log X}
       +\frac{\sqrt P\log(2g)}{\log X}.                         \tag{10}
\]
The constant is absolute; the logarithm of \(g\) is evaluated regardless of the representative \(a\). As in section 2, every actual ordinary \(p>X\) with \(p\nmid L\) owns at most one sampled row. Thus summing (10) over labels gives
\[
 \#\{\text{sampled rows with an owner satisfying a menu label}\}
 \ll_{A'}\frac{PS_X}{\log X}+\sqrt P\,J_X,
 \qquad g\le X^{A'}.
 \tag{11}
\]
In particular for prime multipliers the sufficient conditions (4) improve to \(PS_X=o(X)\) and \(\sqrt P J_X\log X=o(X)\).

For the growing-stride application take \(Q=q^k\mid L\) with a fixed prime \(q\ge5\). Let \(2\le D\le Q\), and choose the smallest power \(g=q^j\ge D\). Then
\[
 \gcd(p-1,Q)\ge D\quad\Longleftrightarrow\quad g\mid p-1.
\]
Because every sampled exponent \(n=a_0+Lm\) is already congruent to \(a_0\bmod g\), a **single** label suffices; the larger prime-power labels are contained in it. This removes the menu cardinality loss even when \(k-j\) grows. Since \(\varphi(g)=(1-1/q)g\), uniformly for all \(g\le X^{A}\) the number of integer multipliers lost to this ordinary branch in \(X<p\le P,\ p\nmid L\) is at most
\[
 O_{A}\left(\frac{P}{g^2\log X}+\sqrt P\right).                \tag{12}
\]
In particular the branch is absent from a relative \(1-o(1)\) proportion of integer multipliers if
\[
 P=o\!\left(\min\{Xg^2\log X,X^2\}\right),
\]
and from a relative \(1-o(1)\) proportion of prime multipliers if
\[
 P=o\!\left(\min\{Xg^2,X^2/\log^2 X\}\right).
\]
These follow by dividing (12) by \(X+O(1)\) and by \(\pi(2X)-\pi(X)\sim X/\log X\), respectively, even though (12) counts all integer multipliers.

For the balanced endpoint take the setup of section 3 with \(a_0=1\), \(M\) fixed, \(L=MQ\), and \(Q=q^k\asymp \sqrt X\) (for example \(k=\lfloor\log_q\sqrt X\rfloor\)). Put \(D=g=Q\), so the branch is precisely \(p\equiv1\bmod Q\). Here \(L<X\) eventually, so \(p>X\) automatically implies \(p\nmid L\). For any prescribed fixed fraction \(0<\eta<1\), sufficiently small fixed \(c>0\) ensures that at least a \(1-\eta\) fraction of integer multipliers in \((X,2X]\) avoid this ordinary branch throughout \(X<p\le cX^2\): (12) bounds the losses by \(O_q(cX/\log X+\sqrt c X)\). Similarly at least a \(1-\eta\) fraction of prime multipliers avoid it throughout \(X<p\le cX^2/\log^2 X\), since the losses are \(O_q(cX/\log^3 X+\sqrt c X/\log X)\). The constants in these assertions may depend on \(q,M,\eta\), and not on \(k\). Because \(n=1+MQm\asymp X^{3/2}\), this clears the labeled branch up to a sufficiently small fixed multiple of \(n^{4/3}\) on integer multipliers and of \(n^{4/3}/(\log n)^2\) on prime multipliers. The power of the logarithm is unchanged upon replacing \(\log X\) by \(\log n\). No assertion about other ordinary high owners, low owners, or base-two Wieferich primes follows from this endpoint refinement.


## 7. An unconditional growing-anchor tradeoff

There is a different endpoint when the anchor is not fixed. It uses only the ordinary lifted period and Brun–Titchmarsh, not Dedekind ERH. Fix a prime \(q\ge5\), a positive integer \(M\), and constants \(\alpha>0\) and \(0<\delta<1\). Let \(Q=q^k\asymp X^\alpha\), and choose any set of integers \(\mathcal A_X\subset[0,Q-1]\), with \(J=|\mathcal A_X|\) satisfying \(1\le J\le X^{1-\delta}\). Sample
\[
       n=1+M(a+Qm),\qquad a\in\mathcal A_X,\quad X<m\le2X.
\]
These are distinct positive integer exponents, because \(a\) is recovered uniquely modulo \(Q\) from \((n-1)/M\). There are \(J(X+O(1))\) integer-multiplier rows and \(J(\pi(2X)-\pi(X))\sim JX/\log X\) prime-multiplier rows. If the fixed \(M\) is chosen as in section 3, the same finite small-prime cleanup holds for every anchor in the menu.

For every fixed \(\eta\in(0,1)\), a sufficiently small constant \(c>0\) makes at least a \(1-\eta\) fraction of the integer-multiplier sample free of all ordinary \(p^2\mid2^n+3\) with
\[
 p>X,\quad p\equiv1\pmod Q,\quad
 p\le cJQX\log(JX).                                           \tag{13}
\]
For prime multipliers, if \(J\to\infty\), at least a \(1-\eta\) fraction instead has no such square owner up to
\[
                 p\le cJQX\frac{\log(JX)}{\log X}.           \tag{14}
\]
These are statements about the full menu sample, not about each anchor separately. The constants may depend on the stated fixed parameters and \(\eta\).

To prove this, take \(X>M\). Every prime in the branch is coprime to \(MQ\): \(p>X\) excludes divisors of \(M\), and \(p\equiv1\bmod Q\) excludes division of \(Q\). In the parameter \(t=a+Qm\), the square congruence \(2^{1+Mt}\equiv-3\bmod p^2\), if solvable, has a unique residue class modulo
\[
   \operatorname{ord}_{p^2}(2^M)
   =\frac{p\operatorname{ord}_p(2)}
          {\gcd(\operatorname{ord}_p(2),M)}\ge p,
\]
where ordinariness and \(p\nmid M\) were used. For a single anchor its period in \(m\) is likewise at least \(p>X\), as \(p\nmid Q\). So one prime owns at most \(J\) sampled rows; the full \(t\)-interval has length at most \(Q(X+1)\), giving the independent bound \(1+Q(X+1)/p\).

Write \(R=(p-1)/Q\), and first restrict to \(p\le2Q(X+1)\). In this range \(1\le R\le2(X+1)\) and the number of sampled rows owned by \(p\) is \(O(\min(J,X/R))\). In a dyadic band \(r\le R<2r\), \(r\ge1\), [Montgomery–Vaughan's Brun–Titchmarsh bound](https://doi.org/10.1112/S0025579300004708) applied with modulus \(Q\) through \(2Qr+1\) gives \(O(r/\log(2r))\) possible primes, uniformly because \(\varphi(Q)/Q=1-1/q\ge4/5\). The initial bounded bands also satisfy this trivially. Set \(R_0=X/J\ge X^\delta\). Below \(R_0\) the sum of these band counts is \(O(R_0/\log(2R_0))\) by dyadic geometric summation, and each prime costs at most \(J\) rows. Above \(R_0\), each band costs \(O(X/\log(2r))=O_\delta(X/\log X)\), and there are \(O(1+\log J)\) bands through \(2(X+1)\). The one band crossing \(R_0\) satisfies the same bound. Thus all owners in this first range together remove at most
\[
             O_\delta\left(\frac{X(1+\log J)}{\log X}\right).
 \tag{15}
\]
This is \(o(JX)\) for every allowed \(J\), including fixed \(J\), since \((1+\log J)/J\) is bounded. For prime multipliers it is \(o(JX/\log X)\) when \(J\to\infty\).

In the remaining range \(p>2Q(X+1)\), the full \(t\)-interval has length less than \(p\). Thus each actual ordinary prime owns at most one sampled row across every anchor. Independently the number of possible primes up to \(P\) with \(p\equiv1\bmod Q\) is
\[
       O\left(\frac{P}{Q\log(P/Q)}\right) \qquad(P\ge2Q).
\]
For \(P\) equal to (13) or (14), this is respectively \(O(cJX)\) and \(O(cJX/\log X)\), since \(\log(P/Q)\sim\log(JX)\) for a fixed \(c>0\). Combining with (15), choosing \(c\) sufficiently small and then \(X\) sufficiently large proves the two claims; the denominator for the prime case follows from the prime number theorem.

For example \(Q=q^{\lfloor\log_q X\rfloor}\asymp X\) and \(J=\lfloor Q^\tau\rfloor\) for any fixed \(0<\tau<1\) satisfy the hypotheses for some \(\delta>0\). Exponents have size \(n\asymp X^2\), so (13) and (14) remove the overlap branch up to small constant multiples of \(n^{1+\tau/2}\log n\) and \(n^{1+\tau/2}\), respectively. This trades a growing number of exponent-offset labels for an unconditional superlinear prime-height cutoff. It does not imply a stronger result for a prescribed fixed anchor, and it excludes neither ordinary primes with \(p\not\equiv1\bmod Q\) nor nonordinary prime-square owners.


The same tradeoff applies to partial overlap. More precisely keep the sample and parameters above, let \(2\le D\le Q\), take the smallest \(q\)-power \(g\ge D\), and put \(B=Q/g\). Replace \(p\equiv1\bmod Q\) by \(\gcd(p-1,Q)\ge D\), equivalently \(p\equiv1\bmod g\). The period argument is unchanged because \(p>X>M\) and \(p\equiv1\bmod g\) exclude \(p\mid MQ\). In the preceding low range use \(R=(p-1)/g\le2B(X+1)\) and the bound \(O(\min(J,BX/R))\) per prime. Brun–Titchmarsh is now applied modulo \(g\), with the same uniform constant since \(g/\varphi(g)=q/(q-1)\). Splitting at \(R_0=BX/J\ge X^\delta\) gives
\[
             O_\delta\left(\frac{BX(1+\log J)}{\log X}\right)
\]
lost rows. For higher primes the full \(t\)-span is unchanged and each prime still owns at most one row, so apply Brun–Titchmarsh modulo \(g\) through \(P=cJgX\log(JX)\), or through \(P=cJgX\log(JX)/\log X\) on prime multipliers. In either case \(\log(P/g)\sim\log(JX)\). If the particular \(P\) does not reach \(2Q(X+1)\), the higher range is empty and no extra loss is needed. Thus the same fixed-fraction clearance holds with these modified cutoffs whenever \(B(1+\log J)/(J\log X)\to0\) for integer multipliers, or \(B(1+\log J)/J\to0\) for prime multipliers.

For example, take \(Q\asymp X^\alpha,\ g\asymp Q^\sigma,\ J\asymp X^\beta\), where \(0<\sigma\le1,\ 0<\beta<1,\ \beta\le\alpha\), and \(\beta>\alpha(1-\sigma)\). Such prime-power choices can be made by rounding exponents down (and \(J\le Q\) can be imposed by taking a fixed small multiplier in \(J\) when \(\beta=\alpha\)). A fixed \(\delta>0\) with \(\beta<1-\delta\) satisfies the menu-size assumption. Both low-loss conditions hold, and \(n\asymp X^{1+\alpha}\) gives ordinary branch cutoffs of order \(n^{(1+\beta+\alpha\sigma)/(1+\alpha)}\log n\) and \(n^{(1+\beta+\alpha\sigma)/(1+\alpha)}\), respectively. The exponent exceeds one precisely by the displayed strict inequality. Again the conclusion is only for the overlap branch in the menu sample.


## 8. Fixed-anchor refinements under additional Artin pair correlation

Here assume the stronger analytic hypotheses in [the earlier two-generator lifted-order note](shifted-powers-pcc-lifted-orders.md), not merely Dedekind ERH: GRH for the Artin \(L\)-functions of
\[
 F_g=\mathbf Q(\zeta_g,2^{1/g},(-3)^{1/g})
\]
and either of the following versions of [Murty–Murty–Wong's Conjecture 3.2](https://www-math.nsysu.edu.tw/~pjwong/stuff/PCC-JRMS.pdf), uniformly over irreducible characters \(\chi\) of these fields and \(g\), for each fixed range parameter in the conjecture:
\[
 \begin{array}{ll}
 \text{strong:}&\mathrm{PCC}(\chi;\chi(1),\chi(1)^{-1},1),\\
 \text{weak:}&\mathrm{PCC}(\chi;\chi(1)^{1/2},1,1).
 \end{array}
\]
The labeled field \(K_{g,a}\) of section 1 is a Galois subfield of \(F_g\), since its radical is the product of a chosen \(g\)-th root of \(-3\) and the \((-a)\)-th power of a chosen \(g\)-th root of 2. Inflation of an irreducible character of \(\operatorname{Gal}(K_{g,a}/\mathbf Q)\) to \(\operatorname{Gal}(F_g/\mathbf Q)\) preserves irreducibility, character degree, the Artin \(L\)-function and its conductor. The pair-correlation bounds therefore carry over with the same uniform constants. The group of the labeled field embeds in the affine group of \(\mathbf Z/g\mathbf Z\) by its action on the radical and on \(\zeta_g\). Since section 1 established the exact degree \(g\varphi(g)\) for \((g,6)=1\), the embedding is onto. It is supersolvable (the cyclic translation kernel has a characteristic series with cyclic prime-order quotients, and the scalar quotient is abelian), hence its irreducible characters are monomial and Artin holomorphy for nontrivial characters follows from Hecke holomorphy.

Take \(g=q^k\) for a fixed prime \(q\ge5\). If \(G\) is this affine group, \(k(G)/|G|\), where \(k(G)\) is the number of its conjugacy classes, equals the probability that two independent uniform elements commute. Condition on their respective scalar components \(u,v\). The commuting equation for their two translation components \(x,y\) is \((1-v)x=(1-u)y\), of probability \(q^{-k+r}\) where \(r=\min(v_q(u-1),v_q(v-1),k)\). Since \(\Pr(r\ge t)=1/\varphi(q^t)^2\) for \(1\le t\le k\),
\[
 \frac{k(G)}{|G|}
 =\frac1g\left(1+\sum_{t=1}^k
           \frac{q^t-q^{t-1}}{\varphi(q^t)^2}\right)
 \le \frac{1+q/(q-1)^2}{g}.
\]
The ramified primes of \(K_{g,a}\) divide \(6g\) by section 1, and its degree is at most \(g^2\), so the logarithmic conductor parameter \(\log(M(K_{g,a}/\mathbf Q)P)\) in the cited Chebotarev theorem is \(O(\log(2gP))\). Corollary 5.2 of that theorem, with the identity conjugacy class, directly bounds the number of split primes up to \(P\) by
\[
 O\left(\frac{P}{g\varphi(g)\log P}
        +\frac{\sqrt P\log(2gP)}{g^\theta}\right),
 \qquad \theta=\frac12\ \text{(strong)},\quad
 \theta=\frac14\ \text{(weak)}.
\]
For \(X\le P\le X^C\) and \(g\le X^A\) with fixed powers this yields \(O_{A,C}(P/(g^2\log X)+\sqrt P\log X/g^\theta)\) primes in \((X,P]\).

Now fix \(M,a_0=1\), choose \(L=MQ\) with \(Q=g=q^k\), and sample \(n=1+MQm\), \(X<m\le2X\), as in section 3. Every ordinary \(p>X,\ p\equiv1\bmod Q\) is coprime to \(MQ\) for large \(X\), owns at most one sample row, and splits in the single labeled field \(K_{Q,1}\). Thus the number of rows lost to this actual ordinary branch is at most
\[
 O_{A,C}\left(\frac{P}{Q^2\log X}+\frac{\sqrt P\log X}{Q^\theta}\right).
 \tag{16}
\]
To make the loss less than a prescribed fixed fraction of the integer-multiplier population, choose \(P\) a sufficiently small fixed multiple of
\(\min(XQ^2\log X,X^2Q^{2\theta}/\log^2 X)\). For the prime-multiplier population the corresponding minimum is
\(\min(XQ^2,X^2Q^{2\theta}/\log^4 X)\), by the prime number theorem. Both terms are then bounded respectively by \(O((c+\sqrt c)X)\) or \(O((c+\sqrt c)X/\log X)\) if the small multiple is \(c\).

The following balanced choices (round each indicated \(Q\) down to a power of the fixed \(q\), within a constant factor) give the true-exponent endpoints:
\[
\begin{array}{c|c|c|c}
\text{hypothesis, sample}&Q\asymp& P/c\asymp& P/c\text{ in terms of }n\\
\hline
\text{strong, integer}&X/\log^3 X& X^3/\log^5 X&
             n^{3/2}/(\log n)^{1/2}\\
\text{strong, prime}&X/\log^4 X& X^3/\log^8 X&
             n^{3/2}/(\log n)^2\\
\text{weak, integer}&X^{2/3}/\log^2 X& X^{7/3}/\log^3 X&
             n^{7/5}/(\log n)^{1/5}\\
\text{weak, prime}&X^{2/3}/\log^{8/3} X& X^{7/3}/\log^{16/3} X&
             n^{7/5}/(\log n)^{8/5}
\end{array}
\]
Here \(n\asymp QX\); for example the strong integer row uses \(n\asymp X^2/\log^3 X\), which turns \(X^3/\log^5 X\) into \(n^{3/2}/(\log n)^{1/2}\). Each cutoff applies to at least any prescribed fixed fraction less than one of the indicated sample for sufficiently small \(c>0\). Unlike section 7, the anchor is fixed, but the additional uniform pair-correlation conjectures are essential to this proof. This remains an exclusion of the specified ordinary large-overlap branch only; no claim about owners outside it or the full fixed-shift squarefree problem follows.
