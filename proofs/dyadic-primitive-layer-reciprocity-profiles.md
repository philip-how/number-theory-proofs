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


## Extracting exact orders with additional odd factors

Let \(m\) be odd, with every prime factor less than \(r\). For each \(d\mid m\), let \(G_d(A)\) denote the factor-side profile at auxiliary base 3 using only primes of exact order \(d r^j\) for \(A\), with the symbol oriented by \(A^{d r^{j-1}}\). The exact identity
\[
 m H_{A^m,j}(3)=\sum_{d\mid m}dG_d(A)
\]
follows by grouping prime factors by their order. Each prime in question is greater than \(r\), so it does not divide \(m\); lifting gives the same valuation at its primitive layer, and changing generator from \(A^{d r^{j-1}}\) to \(A^{m r^{j-1}}\) multiplies each logarithm by \(d/m\) modulo \(r\).

In cases with \(3\nmid A\) and \(A^d\not\equiv1\bmod r\) for all \(d\mid m\), write \(F(X)=(X+1)/(2(X-1))\). Möbius inversion gives
\[
 mG_m(A)=q_r(3)\,T_m(A),\qquad
 T_m(A)=\sum_{d\mid m}\mu(m/d)dF(A^d).
\]
For \(m=3^k,\ k\ge1\), putting \(x=A^{3^{k-1}}\) gives
\[
 G_m(A)=q_r(3)\big(F(x^3)-F(x)/3\big)
       =q_r(3)\frac{x^2-1}{3(x^2+x+1)} .
\]
Therefore the dense set of base-3 ordinary ranks \(r\) for which \(\operatorname{ord}_r(2)\) has a prime factor outside \(\{2,3\}\) has the following stronger uniform property: for *every* \(e,k\ge0\) and \(j\ge1\), there is a prime \(p\) with \(\operatorname{ord}_p(2)=2^e3^k r^j\) at which 3 is not an \(r\)-th power. Use \(A=2\) for \(e=0\) and \(A=-2^{2^{e-1}}\) for \(e>0\). The \(k=0\) case uses the original formula. Excluding \(\{2,3\}\)-smooth orders costs relative density zero: a bounded order divides a fixed integer, whereas an unbounded \(\{2,3\}\)-smooth order is divisible by \(2^K\) or \(3^K\) for any fixed \(K\) once large enough.

There is also a growing menu of **arbitrary odd** \(m\), with no restriction on the order of 2 modulo the rank prime. For integer \(|A|\ge2\),
\[
 T_m(A)=\tfrac12\varphi(m)+\sum_{d\mid m}\frac{\mu(m/d)d}{A^d-1}\ne0 .
\]
Indeed the second term has absolute value strictly less than \(3\): bound the \(d=1\) term by \(1\), and for \(d\ge2\) use \(d/(2^d-1)\le(4/3)d/2^d\), with strict inequality once \(d\ge3\). This proves nonvanishing for \(\varphi(m)\ge6\). The odd remaining cases are \(m=1,3,5\), for which the expressions are \(F(A)\), \((A^2-1)/\Phi_3(A)\), and \((A^2-1)(2A^2+A+2)/\Phi_5(A)\).

Using the unreduced denominator \(2\prod_{d\mid m}(A^d-1)\), the absolute numerator is at most \(\sigma(m)(3/2)^{\tau(m)}|A|^{\sigma(m)}<|A|^{3\sigma(m)}\), and the denominator has the same upper bound. Here \(\sigma(m)\) is the sum of divisors and \(\tau(m)\) their number. Therefore every base-3 ordinary \(r\) with
\[
 3\,\sigma(m)\,2^{\max(e-1,0)}\log2<\log r
\]
has, for *every* \(j\ge1\), an actual prime \(p\) of exact order \(2^e m r^j\) for base 2 with the same nontrivial symbol of 3. Use the stated choices of \(A\) again; the height bound ensures all their denominators and the nonzero numerator survive modulo \(r\). In particular at a positive lower density of ranks, the menu of allowed odd factors and power-of-two colors both grow without bound. None of these profiles selects the valuation-one part of a cyclotomic value.


## All \(r\)-adic digits and density-one rank coupling

For \(r\nmid A(A-1)c\), let \(\omega=\omega_r(A)\) be the Teichmüller unit congruent to \(A\bmod r\), and let
\[
 Q_r(c)=(1-1/r)\log_r(c)\in\mathbb Z_r.
\]
Replace the \(r\)-th power logarithms in \(H_{A,j}\) by \(r^j\)-th power logarithms, using \(A\bmod p\) itself as generator at a factor prime; denote the resulting sum modulo \(r^j\) by \(H_{A,j}^{[j]}(c)\). At an auxiliary \(q<r\), define \(S_{q,j}^{[j]}\) using \(\bar\xi\) as generator and exponent \((q^f-1)/r^j\). Then
\[
 H_{A,j}^{[j]}(c)=\frac{Q_r(c)}{\omega-1}
                    +\sum_{q\mid c}v_q(c)\,S_{q,j}^{[j]}(A\bmod q)
                    \pmod{r^j}.
\]
The auxiliary identities become \(S_{q,j}^{[j]}(0)=Q_r(q)\) and \(S_{q,j}^{[j]}(a)+S_{q,j}^{[j]}(a^{-1})=Q_r(q)\bmod r^j\). In particular
\[
 H_{A,j}^{[j]}(3)=\frac{\omega+1}{2(\omega-1)}Q_r(3)\pmod{r^j}
 \qquad (A\equiv\pm1\bmod3).
\]

Here is the local input for the top digit. For a rational \(r\)-adic unit \(c\), [Sharifi's conductor formula, Theorem 8](https://www.math.ucla.edu/~sharifi/publ/cond.pdf) shows that in \(\mathbb Q_r(\zeta_{r^j})\) the conductor of adjoining an \(r^j\)-th root of \(c\) is trivial or divides \((1-\zeta_r)^2\). Its exponent is at most \(2r^{j-1}\), no larger than the depth \((r-1)r^{j-1}\) of \(1+r\mathcal O\). Thus the ratio \((A-\xi)/(\omega-\xi)\in1+r\mathcal O\) pairs trivially with \(c\) even at symbol order \(r^j\).

The units \(\omega-\zeta_{r^\ell}\), divided by the Teichmüller lift of their common nonzero residue \(\omega-1\bmod r\), are a norm-coherent system of principal units. This follows from \(\omega^r=\omega\) and the cyclotomic norm identity. Their Coleman power series is \(\omega-1-T\) times the same constant unit. Its first Coates–Wiles coordinate is \(-1/(\omega-1)\). By [Nakamura, Sakugawa and Wojtkowiak, Proposition 5.1](https://arxiv.org/abs/1410.1045), the Kummer character of the rational unit \(c\) on the reciprocity element of this tower is \(Q_r(c)\) times that coordinate. In our convention this character gives the exponent with \(\omega-\xi\) in the **first** symbol argument. The normalizing Teichmüller scalar pairs trivially. This proves the required local exponent \(-Q_r(c)/(\omega-1)\).

The tame and global steps are the same as for the first digit. For \(a=0\), the sum of tame logs is \((\varphi(r^j)/f)(q^f-1)/r^j\), congruent modulo \(r^j\) to \((q^{\varphi(r^j)}-1)/r^j\) by the binomial theorem. The latter is \(Q_r(q)\bmod r^j\) by the \(r\)-adic logarithm. Inversion of \(a\) uses the same conjugation argument because every element of \(\mathbb F_q^\times\) is an \(r^j\)-th power when \(q<r\).

In consequence one can drop base-3 ordinariness for sufficiently deep layers. If \(\operatorname{ord}_r(2)\) is not a power of two and \(a_r=v_r(3^{r-1}-1)\), then for **every** dyadic color and every \(j\ge a_r\) the profile for \(A=\pm2^{2^s}\) has valuation exactly \(a_r-1\) modulo \(r^j\): its Teichmüller coefficient is a unit and \(v_r(Q_r(3))=a_r-1\). Some primitive prime \(p\) then satisfies
\[
 v_r\!\big(v_p(\Phi_{r^j}(A))\big)
      +v_r(p-1)-v_r(\operatorname{ord}_p(3))\ \le\ a_r-1 .
\]
In particular its order for base 3 has \(r\)-adic valuation at least \(v_r(p-1)-a_r+1\). This follows because in a cyclic group the valuation of the logarithm in the \(r^j\)-th residue symbol is the \(r\)-part of the index of the subgroup generated by 3, truncated at \(j\). The inequality still does not distinguish valuation one from valuation two at \(p\).


The exact-order extraction in the preceding section also works modulo \(r^j\): normalize the factor logarithm for order \(d r^j\) by \(A^d\), and the generator change again gives \(d/m\), now modulo \(r^j\). The normalized coefficient \(T_m(\omega)\) reduces modulo \(r\) to \(T_m(A)\). Thus the height-bound menu, without assuming base-3 ordinariness, gives the same rank-deficit bound at every depth \(j\ge a_r\). The unbounded \(2^e3^k\) menu likewise gives this bound on a density-one set of ranks \(r\) (exclude \(\{2,3\}\)-smooth orders of 2 as above, not base-3 Wieferich primes).
