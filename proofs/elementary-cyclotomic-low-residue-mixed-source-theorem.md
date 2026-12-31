# Elementary cyclotomic low-residue mixed-source theorem, without eventual squarefreeness

31 December 2026. AI-assisted scope and method strengthening of the dual-symbol low-primary incidence theorem. The dual-symbol difference is in fact an **elementary binomial congruence for the actual integer norm**. This gives unconditional actual prime-source pressure for arbitrary coprime signed shifted powers, with no eventual-squarefree, Wieferich, Artin, or reciprocity premise. Under the prior all-good hypothesis it recovers the selected-native versus c-only interpretation, but the actual prime-divisor conclusion no longer depends on that hypothesis. No fixed-shift squarefree-infinitude theorem is asserted.

## 1. Exact normalized cyclotomic norm congruence at every prime-power order

Fix integer \(a\ge2\) and nonzero signed integer \(c\) with \(\gcd(a,c)=1\). We may exclude any zero row \(a^n+c=0\) from the discussion (none occurs here except the irrelevant degenerate unit cases); the homogeneous cyclotomic value below is always defined as a polynomial. Fix \(\ell\ge5\) prime with \(\ell\nmid ac\), and use the notation
\[
 \beta_a=(a^{\ell-1}-1)/\ell\bmod\ell,\quad
 \beta_c=(c^{\ell-1}-1)/\ell\bmod\ell,\quad
 x=a^n,\qquad n\ge1.
\]
For any \(s\ge1\), put
\[
 F_s(n)=\Phi_{2\ell^s}(x,c)
       =\frac{x^{\ell^s}+c^{\ell^s}}
              {x^{\ell^{s-1}}+c^{\ell^{s-1}}}.
\]
As a polynomial the norm is positive, by the conjugate pairs of nonreal primitive roots. Set \(\varepsilon=1\) when \(x+c\equiv0\bmod\ell\), and zero otherwise.

**Exact congruence.** We have \(v_\ell(F_s)=\varepsilon\), and
\[
 \boxed{\displaystyle
 \frac{F_s(n)}{\ell^\varepsilon}
  \equiv 1+\ell^s R(n)\pmod{\ell^{s+1}},\qquad
 R(n)=\begin{cases}
 \dfrac{n\beta_a x+\beta_c c}{x+c},&x+c\not\equiv0\bmod\ell,\\[3pt]
 (n\beta_a+\beta_c)/2,&x+c\equiv0\bmod\ell .
 \end{cases}}                                                   \tag{1}
\]
The right-hand coefficients are taken in \(\mathbb F_\ell\). In particular this is independent of \(s\) after normalization.

Proof: write \(X=x^{\ell^{s-1}},\ C=c^{\ell^{s-1}}\). Raising \(a^{\ell-1}\equiv1+\ell\beta_a\bmod\ell^2\) and \(c^{\ell-1}\equiv1+\ell\beta_c\bmod\ell^2\) to the relevant powers gives
\[
 X^{\ell-1}\equiv1+\ell^s n\beta_a,\qquad
 C^{\ell-1}\equiv1+\ell^s\beta_c\pmod{\ell^{s+1}} .
\]
These are elementary binomial first-digit identities (valid also when either coefficient is zero). Since \(X\equiv x,\ C\equiv c\bmod\ell\), if \(X+C\) is a unit, divide \(X^\ell+C^\ell\) by \(X+C\), giving (1) with \(\varepsilon=0\).

Otherwise write \(X=-C+u\). LTE gives \(v_\ell(u)=v_\ell(x+c)+s-1\ge s\) (for \(x+c=0\), use the polynomial expansion at \(u=0\) directly). The homogeneous polynomial's expansion is
\[
 F_s/\ell=C^{\ell-1}
      -\frac{\ell-1}{2}C^{\ell-2}u
      +\sum_{j=3}^{\ell-1}\frac{\binom\ell j}{\ell}
                            (-C)^{\ell-j}u^{j-1}
      +u^{\ell-1}/\ell .
\]
The displayed higher terms have valuations at least \(s+1\): \(2s\ge s+1\) and \(s(\ell-1)-1\ge s+1\) for \(\ell\ge5\). Thus
\[
 F_s/\ell\equiv1+\ell^s\beta_c+u/(2C)\pmod{\ell^{s+1}} .
\]
Moreover \(X^{\ell-1}=C^{\ell-1}(1-u/C)^{\ell-1}
 \equiv C^{\ell-1}+u/C\bmod\ell^{s+1}\), so
\(u/(\ell^s C)\equiv n\beta_a-\beta_c\bmod\ell\). Substitution gives the singular line of (1), with \(F_s/\ell\) a unit as claimed.

Every prime \(q\ne\ell\) dividing \(F_s(n)\) is prime to \(ac\), and \(z=-a^n/c\bmod q\) has exact order \(\ell^s\). This is the homogeneous cyclotomic order criterion away from the sole order prime \(\ell\). Thus \(q\equiv1\bmod\ell^s\). Factoring the actual integer \(F_s/\ell^\varepsilon\) and reducing modulo \(\ell^{s+1}\), since \(2s\ge s+1\), gives the exact elementary identity
\[
 \boxed{\displaystyle
   \sum_{q\mid F_s(n),\,q\ne\ell}
     v_q(F_s(n))\frac{q-1}{\ell^s}
          \equiv R(n)\pmod\ell.}                                \tag{2}
\]
Only real primes with exact \(v_\ell(q-1)=s\) can contribute nonzero. This recovers the earlier difference of the two conductor-two symbols when \(s=1\), but (2) is derived entirely from binomial expansion and actual integer factorization; no Hilbert symbols are needed.

## 2. Prime ratio order: unconditional exact low-residue mixed source incidence

From now on take \(s=1\), and require the auxiliary to be ordinary to \(a\), i.e. \(\beta_a\ne0\bmod\ell\). The following statements are unconditional, without assuming eventual squarefreeness. Let
\[
                  n=H(1+j),\quad 0\le j<\ell^m,\quad
                  \ell\nmid H,\qquad m\ge1 .
\]
For any actual \(q\ne\ell\) of residue depth \(v_\ell(q-1)=1\) dividing a sampled \(F_1\), write its base order \(d=\operatorname{ord}_q(a)=\ell^b e\), with \(b=0\) or \(1\) and \(\ell\nmid e\). There are precisely two support profiles:

- If \(b=1\), then the ratio of exact order \(\ell\) belongs to the base subgroup, hence so does \(-c\); write its tame contact phase \(r_q\bmod d\). The norm contact is equivalent to \(n\equiv r_q\bmod e\) and \(n\not\equiv r_q\bmod d\). The prime is not assumed Wieferich or of valuation one. Under hypothetical all-good it would indeed be a selected actual native prime of exact norm depth one, as previously shown.
- If \(b=0\), any two norm contacts have equal residue of the ratio: their quotient lies in both the order-\(\ell\) subgroup and the order-\(d\) subgroup, intersection trivial. Thus there is one contact phase modulo \(d=e\), and it repeats. Neither native status nor depth is assumed. Such a prime cannot contact the original \(a^n+c\) family at any exponent because the exact ratio of order \(\ell\) lies outside its base subgroup; in the earlier base-2 dual-symbol language it is a c-only prime.

Call such a prime absorbed if \(e\mid H\), mixed otherwise. Any absorbed depth-one prime actually appearing anywhere in the block (irrespective of \(b\)) divides \(c^\ell+1\), since \(d\mid\ell n\) and \(( -a^n/c)^\ell=1\bmod q\). Their total number \(B\) is at most
\[
                 B_0=\frac{\log|c^\ell+1|}{\log(\ell+1)}
                              \ll_c\ell/\log\ell                 \tag{3}
\]
when \(|c|>1\). For \(c=1\), there are no such primes and \(B_0=\log2/\log(\ell+1)<1\). For \(c=-1\), the fixed norm in (3) is zero, so this particular absorbed inventory argument does not apply and that shift is excluded from the theorem below. The bound is uniform in the actual step \(H\).

### Constant baseline of actual norm valuations, including ordinary selected primes

An absorbed \(b=1\) prime with compatible phase occurs at all seeds except one class \(j\bmod\ell\); an absorbed \(b=0\) prime with compatible phase occurs at all seeds. Incompatibility gives no occurrence. Let \(q\) be any actual compatible absorbed prime, and consider only its active seeds. At each, \(v_q(F_1(n))=v_q(z_n^\ell-1)\) for the rational unit \(z_n=-a^n/c\), since \(z_n\ne1\bmod q\).

For two active indices \(j,j'\) in different residue classes modulo \(q\), the difference \(z_n^\ell-z_{n'}^\ell\) has exact valuation
\[
 W=v_q(a^d-1)+v_q(H).
\]
This follows from LTE on \(a^{\ell H(j-j')}-1\), since \(d\mid\ell H,\ q\nmid \ell d(j-j')\) (recall \(q>\ell\), \(d\mid q-1\)). There exist active indices in at least two distinct \(q\)-classes: the first \(\ell\) consecutive \(j\)'s contain either all \(\ell\) or \(\ell-1\) active, and \(q>\ell\).

If one active norm valuation is below \(W\), all active positions in another \(q\)-class have that same minimum, and comparison to such an active index proves the same for the original class. Otherwise all active valuations are at least \(W\), and positions with valuation strictly above \(W\) lie in at most one class modulo \(q\) (two in distinct classes would contradict the exact difference). Hence every absorbed prime's actual coefficient in (2) is constant except its possible \(b=1\) hole class modulo \(\ell\) and at most one exceptional depth class modulo \(q\). This argument does not assume exact valuation one or ordinary/Wieferich status to \(a\).

The combined absorbed contribution to (2) is thus a fixed scalar in \(\mathbb F_\ell\) outside at most
\[
               B_0(2\ell^{m-1}+1)                               \tag{4}
\]
positions: each possible hole occupies \(\ell^{m-1}\) indices, each exceptional depth class at most \(\lceil\ell^m/q\rceil\le\ell^{m-1}+1\). All primes of residue depth \(>1\) contribute identically zero modulo \(\ell\) to (2), whatever their heights or norm multiplicities.

### Right side matches a constant on few actual seeds

For any constant \(C_0\in\mathbb F_\ell\), partition the \(\ell^m\) consecutive indices into \(\ell^{m-1}\) complete blocks of \(\ell\) consecutive indices. In a block write \(j=J+k\), \(0\le k<\ell\), \(n=n_{\rm start}+Hk,\ x=x_{\rm start}G^k,\ G=a^H\bmod\ell\). At regular positions, \(R(n)=C_0\) from (1) is equivalent to
\[
                          (A k+D)G^k=M,\quad A=\beta_a H\ne0
\]
for fixed constants \(D,M\) in the block: it is precisely \((\beta_a n-C_0)x+(\beta_c-C_0)c=0\), after dividing by the nonzero initial \(x_{\rm start}\). If \(M=0\), there is at most one match. Otherwise for each nonzero integer difference \(h\) with \(|h|<\ell\) between two matches we have
\[
                       (G^h-1)(Ak+D)=-Ah G^h .
\]
If \(G^h=1\) this is impossible, and otherwise it specifies at most one residue \(k\) for that difference. Thus there are at most \(1+\sqrt{2\ell}\) regular matches by counting ordered pairs (using actual integer differences, not an additive-character wrap assumption). The singular target \((n\beta_a+\beta_c)/2\) matches the constant at at most one position per block, because its affine slope is nonzero. Total constant matches are at most \((2+\sqrt{2\ell})\ell^{m-1}\).

Consequently for any fixed admissible \(a,c\) with \(c\ne-1\), every sufficiently large ordinary auxiliary \(\ell\nmid ac\), every prime-to-\(\ell\) step \(H\), and every \(m\ge1\), the actual number of seeds needing a **mixed exact-residue-depth-one prime with a nonzero contribution** to the elementary congruence is at least
\[
 \boxed{\ell^m-B_0(2\ell^{m-1}+1)
                   -(2+\sqrt{2\ell})\ell^{m-1}.}                \tag{5}
\]
For fixed \(c\) this is \((1-O_c(1/\log\ell))\ell^m\), uniformly in \(m,H\). In particular it holds for the ordinary unspaced prefix \(H=1\), with mixed period part \(e>1\). This is a theorem about true cyclotomic prime factors of fixed shifted powers, without any eventual-squarefree premise, and exact auxiliary residue depth is retained. When \(a=2\) and the shift is hypothesized all-good, these are exactly the actual mixed selected W or mixed c-only alternatives in the prior dual-symbol note. No claim that these arbitrary mixed sources are native is made without that extra hypothesis.

For a mixed prime, compatibility restricts \(j\) to one class modulo \(E=e/\gcd(e,H)>1\), with actual support at most \(\lceil\ell^m/E\rceil\) seeds (further pole or valuation cancellation only reduces support). The identical bounded-multiplier adaptive construction in the previous note therefore yields \((1-O_c(1/\log\ell))\ell^m\) distinct actual residue-depth-one primes over controlled real blocks, with height bound \(\log q\le C_{a,c}\ell^{m+1}(\ell^m)^K\) where \(K\) is the ceiling of the lower bound in (5). Start \(H=1\), track discovered \(e\)'s, and if the block union is smaller than \(K\), (5) forces a fresh mixed prime with \(E\le\ell^m\); absorb it and multiply \(H\) by \(E\). This is an existence proof, not a claim to have factorized huge norms.

More directly, for each sufficiently large fixed ordinary \(\ell\), any cutoff \(T\) can be absorbed by taking \(H\) the lcm of integers \(e\le T\) prime to \(\ell\). Equation (5) then forces at least one actual mixed residue-depth-one prime with \(e>T\). Thus for each such fixed auxiliary there are infinitely many true norm-divisor primes of exact \(v_\ell(q-1)=1\) and unbounded tame order, unconditionally for arbitrary admissible \(a,c\). This excludes a finite or bounded-order residue-depth-one source bank without any global Wieferich density premise.

Neither (1) nor the mixed-source conclusion supplies an upper bound on the unrestricted actual mixed prime bank, native or noncontact. The new unconditional cyclotomic-divisor theorem and exact prime-power digit identity do not solve eventual squarefree exclusion or fixed-shift squarefree infinitude.
