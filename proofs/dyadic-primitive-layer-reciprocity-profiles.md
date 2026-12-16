# Reciprocity profiles on primitive dyadic prime-power layers

*AI-assisted proof note, December 2026. No priority claim.*

The weighted \(r\)-th power residue profile of a prime-power cyclotomic value can be computed at the primes of an auxiliary base, without first factoring the cyclotomic value. An application is that on a positive lower relative density of prime ranks \(r\), **every** dyadic color \(s\ge0\) and every layer \(j\ge1\) has:
- an actual prime factor of \(2^{2^s r^j}+1\) with \(\operatorname{ord}_p(2)=2^{s+1}r^j\) and \(3\) not an \(r\)-th power modulo \(p\);
- an actual prime factor of \(2^{2^s r^j}-1\) with \(\operatorname{ord}_p(2)=2^e r^j\) for some \(0\le e\le s\), and \(3\) not an \(r\)-th power modulo \(p\).

In either case \(\operatorname{ord}_p(3)\) has the full \(r\)-part of \(p-1\). The chosen factor has multiplicity not divisible by \(r\), but it need not have valuation one. The identity does not exclude primitive Wieferich square witnesses.

## The factor-side and auxiliary-side profiles

Let \(r\ge5\) be prime, \(j\ge1\), \(A\in\mathbb Z\), and \(c\) a nonzero rational with all numerator and denominator primes less than \(r\). Put \(q_r(c)=(c^{r-1}-1)/r\bmod r\). For each prime \(p\ne r\) dividing \(\Phi_{r^j}(A)\), the order of \(A\bmod p\) is \(r^j\), so \(p>r\). Define
\[
 H_{A,j}(c)=\sum_{p\ne r,\ p\mid\Phi_{r^j}(A)}
  v_p(\Phi_{r^j}(A))\,
  \log_{A^{r^{j-1}}}\big(c^{(p-1)/r}\bmod p\big)
 \quad\text{in }\mathbb F_r .
\]
The log is in the order-\(r\) group, with the indicated generator.

Write \(\xi=\zeta_{r^j}\) and \(\zeta=\xi^{r^{j-1}}\). For a prime \(q<r\) let \(f=\operatorname{ord}_{r^j}(q)\). For \(a\in\mathbb F_q\) define \(S_{q,j}(a)\) as the sum over primes \(\mathfrak q\mid q\) in \(\mathbb Q(\xi)\) of the exponents
\[
 \log_{\bar\zeta}\big((a-\bar\xi)^{(q^f-1)/r}\big)
\]
in the residue field at that prime. The element \(a-\bar\xi\) is a unit since \(\bar\xi\) has order \(r^j>q-1\). Set
\[
 \kappa_r(A)=
 \begin{cases}
 (A-1)^{-1} & A\not\equiv1\bmod r,\\
 -1/2 & A\equiv1\bmod r .
 \end{cases}
\]
Then the reciprocity identity is
\[
 H_{A,j}(c)=\kappa_r(A)\,q_r(c)+\sum_{q\mid c}v_q(c)\,S_{q,j}(A\bmod q).
\]
In particular after subtracting the displayed \(r\)-local term the profile depends only on \(A\bmod\operatorname{rad}(c)\), where the radical includes denominator primes. The individual auxiliary values satisfy
\[
 S_{q,j}(0)=q_r(q),\qquad
 S_{q,j}(a)+S_{q,j}(a^{-1})=q_r(q)\quad(a\ne0).
\]
In particular \(S_{q,j}(\pm1)=q_r(q)/2\). Thus if \(q\mid A\) its contribution is \(v_q(c)q_r(q)\), and if \(q\mid A-1\) or \(A+1\) it is \(v_q(c)q_r(q)/2\), independently for each \(q\mid c\).

## Proof of the reciprocity identity

Use the \(r\)-th Hilbert symbol \((u,v)=\operatorname{Art}(u)(v^{1/r})/v^{1/r}\), with uniformizers giving arithmetic Frobenius on unramified extensions. Apply its global product formula in \(\mathbb Q(\xi)\) to \(u=A-\xi,\ v=c\). At an off-\(r\) factor prime \(p\) there is a unique orientation \(\bar\xi=A\bmod p\) at which \(A-\xi\) is nonunit; the valuation there is \(v_p(\Phi_{r^j}(A))\). The tame symbol gives precisely the positive summand of \(H_{A,j}(c)\) there. At each place above \(q\mid c,\ q<r\), \(A-\xi\) is a unit and the tame exponent is the negative of \(v_q(c)\) times the indicated logarithm. Other away-from-\(r\) places contribute nothing.

At the remaining place, norm compatibility in the first argument reduces to the \(r\)-th Hilbert symbol over \(K=\mathbb Q_r(\zeta)\):
\[
 (A-\xi,c)=(A^{r^{j-1}}-\zeta,c)_K .
\]
Indeed the local norm of \(A-\xi\) is \(A^{r^{j-1}}-\zeta\). Put \(\lambda=1-\zeta\) and \(U_i=1+\lambda^i\mathcal O_K\). Rational units pair trivially with each other by Galois equivariance; a rational unit is in \(U_{r-1}\) modulo \(r\)-th powers. We use \(U_2\perp U_{r-1}\) under the [standard local unit filtration pairing](https://www.impan.pl/shop/en/publication/transaction/download/product/83414). Also \((\zeta,c)=\zeta^{q_r(c)}\): the reciprocal symbol \((c,\zeta)\) is the arithmetic reciprocity action on \(\zeta_{r^2}\), with rational norm \(c^{r-1}\), hence acts by the exponent \(c^{-(r-1)}\bmod r^2\).

If \(A\not\equiv1\bmod r\), the element \(A^{r^{j-1}}-\zeta\) modulo \(U_2\) is its rational unit factor \(A^{r^{j-1}}-1\) times \(\zeta^{-(A-1)^{-1}}\). The local exponent is therefore \(-\kappa_r(A)q_r(c)\). If \(A\equiv1\bmod r\), the same norm is \(\lambda\) times an element of \(U_{r-2}\subset U_2\). The automorphism \(\sigma_2\) has \(\sigma_2(\lambda)=\lambda(1+\zeta)\) and \((1+\zeta)/2\equiv\zeta^{1/2}\bmod U_2\) (the exponent is interpreted modulo \(r\)). If \((\lambda,c)=\zeta^h\), equivariance gives \(2h=h+q_r(c)/2\), hence the exponent is again \(-\kappa_r(A)q_r(c)\). The global product yields the formula.

## Auxiliary values and application

At \(a=0\), each logarithm is \((q^f-1)/r^j\bmod r\), since \(-1\) is an \(r\)-th power. There are \(\varphi(r^j)/f\) primes above \(q\), so binomial expansion gives their sum \((q^{\varphi(r^j)}-1)/r^j\equiv q_r(q)\bmod r\). For \(a\ne0\), conjugation permutes the primes over \(q\) and reverses the orientation \(\bar\zeta\). Use \(a^{-1}-\bar\xi^{-1}=-(a-\bar\xi)/(a\bar\xi)\); the rational residue scalar is an \(r\)-th power since \(r\nmid q-1\). Reversing the orientation gives \(S_{q,j}(a^{-1})=S_{q,j}(0)-S_{q,j}(a)\).

The established [positive lower density of base-3 ordinary primes](non-wieferich-density-base3.md) supplies a positive lower density of ranks \(r\) with \(q_r(3)\ne0\) and with \(\operatorname{ord}_r(2)\) not a power of two. The latter exclusion costs relative density zero: for any fixed \(k\), power-of-two orders up to \(2^k\) give finitely many primes, and larger such orders require \(r\equiv1\bmod 2^k\). For these \(r\), \(A=\pm2^{2^s}\) is never \(1\) or \(-1\bmod r\), and is always \(\pm1\bmod3\). Thus
\[
 H_{A,j}(3)=\frac{A+1}{2(A-1)}\,q_r(3)\ne0
\]
for both choices of sign and every \(s,j\). Some actual summand is nonzero, so its prime has the asserted nontrivial \(r\)-th residue symbol. The order of \(A\) is \(r^j\), giving the stated orders of 2. The multiplicity in the primitive layer equals that in the full signed value.

For example with \(r=7,j=1,A=-4\), \(\Phi_7(-4)=29\cdot113\), each logarithm at 3 is 3 modulo 7, and the sum 6 agrees with the formula. This check and the identity are about the actual factorization; they do not assign a local symbol to an individual unknown repeated prime.
