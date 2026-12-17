# A uniform carry test for prime powers at an affine dyadic modulus

*AI-assisted research note, December 2026. This is a pointwise exclusion in residue families with a large dyadic step. It does not bound unstructured Wieferich primes or settle a fixed-shift squarefreeness question.*

Fix an odd nonzero shift \(c\), an odd positive integer \(b\), an odd nonzero integer \(a\), an integer \(e\ge2\), and \(\varepsilon>0\). Put \(B=2^s\) and consider primes
\[
 bp=a+B u,\qquad u\ge3\text{ odd},\quad (a,u)=1.
\]
For large \(s\) (uniformly in \(u\)), a nonzero row \(2^n+c\) cannot be divisible by \(p^e\) if
\[
 n\le(e-\varepsilon)\frac{s^2}{\log_2(|a|u)}
 \quad\text{and, if } |a|>1,\quad
 n\le(1-\varepsilon)\frac{s^2}{\log_2|a|}.
 \tag{1}
\]
For unit residue \(a=\pm1\) the second inequality is absent. Unlike a restriction to a fixed polynomial in \(B\), this result is uniform over the coefficient \(u\), and it tests the actual lift. The later sections strengthen both coefficients by combining the exact carry with normalized real and 2-adic logarithmic bounds.

## The carry split

Write \(n=sJ-v\) with \(0\le v<s\). Then \(J=\lceil n/s\rceil\), and a hit implies
\[
 c\,2^v u^J=-T_J(p)+m p^e,\qquad
 T_J(T)=\sum_{j<e}\binom{J}{j}(-a)^{J-j}(bT)^j,       \tag{2}
\]
taking the binomial coefficients to be zero for \(j>J\). If \(J<e\), the magnitude of a nonzero row \(2^n+c\) is less than \(p^e\), since \(2^n\le B^{e-1}\) while \(p\asymp_b Bu\). Assume \(J\ge e\) and put \(S=(J+1)^{e-1}|a|^J\).

Modulo \(2^v\), \(p\equiv a/b\), since \(b\) is odd. Equation (2) gives
\[
 m\equiv m_0=b^e a^{-e} T_J(a/b)\pmod {2^v},
 \qquad
 T_J(a/b)=(-a)^J(-1)^{e-1}\binom{J-1}{e-1}.
\]
Here \(m_0\) is an integer and \(|m_0|\ll_{a,b,e} S\). The assumptions (1) give \(S u^J/p^e=o(1)\) and \(S/p=o(1)\), uniformly. In detail, \(J=O_e(s)\), and the first bound follows from
\[
 (|a|u)^J\le B^{e-\varepsilon}|a|u,\qquad
 p^e\gg_b B^e u^e.
\]
The second follows from the second inequality of (1) if \(|a|>1\), and from \(S=(J+1)^{e-1}\) otherwise. Also \(|T_J(p)|/p^e\ll_{a,b,e} S/p\). If \(2^v\) is greater than a sufficiently large fixed multiple of \(S\), then
\[
 |m-m_0|\le |c|2^v u^J/p^e+|T_J(p)|/p^e+|m_0|<2^v.
\]
Thus \(m=m_0\). The right side of (2) now vanishes at \(p=a/b\) as a polynomial, and hence is divisible by \(B\) at the actual prime. The left side has valuation exactly \(v<s\), impossible. If \(2^v\) is at most that fixed multiple of \(S\), the same bounds give \(|m|<1\), so (2) is exact with \(m=0\).

In this latter case, reduce modulo \(u\). Because \(bp\equiv a\bmod u\), the right side reduces to \(-T_J(a/b)\) as an integer polynomial in \(bp\); there is no division by \(b\) in this reduction. The coprimality \((a,u)=1\) is automatic if \(b=1\) and \(p>|a|\), and always automatic when \(a=\pm1\). It follows that
\[
 u\mid \binom{J-1}{e-1}.
 \tag{3}
\]
For \(|a|>1\), (2) also forces \(|a|^{J-e+1}\mid c\) by oddness and this coprimality. Thus \(J,u,2^v\) are bounded in the small-remainder case, while \(T_J(p)\) has degree \(e-1\) and nonzero leading coefficient; contradiction.

For \(a=\pm1\), (3) gives \(u\le(J+1)^{e-1}\), so \(\log u=O_e(\log s)\) even though \(u\) was initially unrestricted. Compare (2) with the leading magnitude \(\binom{J}{e-1}(bp-a)^{e-1}=\binom{J}{e-1}(Bu)^{e-1}\). The logarithm of their ratio has size \(O_{e,b}(1/p)\) and is nonzero: the second coefficient of \(T_J\), divided by its leading coefficient, is \(-a(e-1)/(b(J-e+2))\), whereas for the comparison polynomial it is \(-a(e-1)/b\). Their gap is bounded away from zero for \(J\ge e\), and the remaining relative error is \(O_{e,b}(1/p^2)\). Explicitly the logarithmic form is
\[
 (J-e+1)\log u+(v-(e-1)s)\log2
           +\log\!\left(\frac{|c|}{\binom{J}{e-1}}\right).
\]
All heights are \(O_{e,c}(\log s)\), so [Matveev's theorem](https://www.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=314&wshow=paper) bounds its magnitude below by \(\exp(-O_{e,c}((\log s)^3))\), contradicting \(O(1/p)\).

## Beyond the depth coefficient with a varying odd multiplier

Fix the unit residue \(a=\pm1\) and \(b,c,e\). Write \(u=g^A\) for an odd integer \(g>1\), set \(L=\log_2u\) and \(L_0=\log_2g\), and choose
\[
 \eta=\frac{\kappa}{L_0(1+\log L_0)}
\]
with an effectively computable sufficiently small constant \(\kappa>0\). Uniformly over \(u\), no nonzero row has an actual divisibility by \(p^e\) whenever
\[
 n\le s\left(\frac{e\log_2p}{L}-1\right)+\frac{\eta s^2}{L}.
 \tag{5}
\]
Here \(\log L_0\) is natural. For an unrestricted \(u\), take \(g=u\); for a perfect-power multiplier the improvement is measured by its smaller base. For \(u\) at most a fixed power of \(s\), the last term alone is at least a constant times \(s^2/[(\log s)^2\log\log s]\) for large \(s\).

First consider \(L\le s/(16e)\) and \(L_0\le s^{2/3}\). By (1) we may assume \(n\ge(e-\tfrac18)s^2/L\). As \(p\asymp_b Bu\), the ceiling \(J=\lceil n/s\rceil\) then gives
\(u^J/p^e\gg_b B^{-1/8}u^{-e}\gg_b B^{-3/16}\), and (5) gives \(u^J/p^e\le B^\eta\) exactly. Also \(AJ=O_e(s/L_0)\).

* If \(v\le s/2\), reduce (2) modulo \(B\), multiply by \(b^e\), and divide by \(2^v\). This yields an odd rational unit \(C\), with denominator dividing \(b^e|c|\), such that \(v_2(u^J-C)\ge s-v\ge s/2\) and \(h(C)\le\eta s\log2+O_{b,c,e}(\log s)\). Indeed the numerator \(-b^eT_J(a/b)+ma^e\) is divisible by \(2^v\), and \(|m|/2^v\ll B^\eta+(J+1)^{e-1}\). If \(g,C\) are multiplicatively independent, [Bennett–Bugeaud, Theorem 2.1](https://personal.math.ubc.ca/~bennett/BeBu.pdf#page=4) with exponents \(AJ,1\) and height majorant \(H=2\eta s\) gives
\[
 v_2(g^{AJ}-C)\ll L_0 H\bigl(1+\log^+(AJ/H+1)\bigr)^2.
\]
Here \(\eta s\gg s^{1/3}/\log s\), so \(H\) is admissible. The upper bound is \(O_e(\kappa(1+\log(1/\kappa))^2s)\), uniformly in \(L_0\): put \(x=1+\log L_0\), and use that \((1+\log x)^2/x\) is bounded. This is less than \(s/2\) for small \(\kappa\). If \(g,C\) are dependent, write both as signed powers of a primitive odd integer; their exponent difference is nonzero by \(h(u^J)\gg s>h(C)\) and is \(O_{b,c,e}(s)\). Lifting the exponent bounds the valuation by \(O(L_0+\log s)=o(s)\), again a contradiction.
* If \(v>s/2\), set \(m_1=(m-m_0)/2^v\), an integer by the exact carry congruence in (2). Then
\[
 m_1=c\,u^J/p^e+O_{b,e}\bigl((J+1)^{e-1}2^{-v}\bigr).
\]
The error is exponentially small relative to the first term. Replacing \(p\) by \(Bu/b\) preserves exponential relative precision. Thus \(m_1\ne0\), and \(|m_1|\) is exponentially close in relative terms to \(|c|b^e g^{A(J-e)}2^{-es}\). Equality is impossible because the latter has 2-adic valuation \(-es\). Apply [Matveev, Part II, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314), with the normalized coefficient parameter in (1.3), to the logarithms of \(g\), 2, and the positive rational \(|c|b^e/|m_1|\), in this order. The coefficients are \(A(J-e),-es,1\); the first two coefficient-height products are \(O_e(s)\), and the last height can be majorized by \(2\eta s\). The logarithm of the nonzero form's magnitude is bounded below by \(-O_e(L_0\eta s[1+\log(1/\eta)])\). For our \(\eta\) the constant multiplying \(s\) tends to zero with \(\kappa\), contradicting exponential relative precision. Corollary 2.3 allows dependent logarithms under the already verified nonvanishing condition.

In the remaining ranges \(L>s/(16e)\) or \(L_0>s^{2/3}\), the elementary positive-remainder bound below gives (5) directly: \(u\) exceeds every fixed power of \(q+1\), and (5) is smaller than that bound by \(s-\eta s^2/L-O_c(s/L)>0\). In the first range use \(\eta s/L\le16e\eta<1/2\); in the second use \(\eta s/L\ll s/L_0^2=o(1)\).

## Beyond either coefficient for a nonunit residue

Now fix \(|a|=D>1\). If \(u<D^{e-1}\), there is a fixed \(\xi>0\), uniform over this finite range of admissible \(u\), such that nonzero rows with
\[
 n\le(1+\xi)s^2/\log_2 D
 \tag{6}
\]
have no \(p^e\) divisor of the stated form. For \(u>D^{e-1}\), put \(M=\log_2(Du)\), write \(u=g^A\), and put \(L_0=\log_2g\). The following endpoint holds uniformly:
\[
 n\le s\left(\frac{e\log_2p}{M}-1\right)+\frac{\eta s^2}{M},
 \qquad
 \eta=\frac{\kappa}{\max\{M,L_0(1+\log L_0)\}}.
 \tag{7}
\]
The case \(u=D^{e-1}\) is excluded by \((a,u)=1\). For fixed \(u>D^{e-1}\), (7) increases the coefficient of \(s^2/M\) by a fixed positive amount.

For (6), use (1) below \((1-\varepsilon_0)s^2/\log_2D\), for a sufficiently small fixed \(\varepsilon_0\). In the remaining band \(J\log_2D/s\) is close to 1. The leading term in \(T_J(p)/p^e\) dominates all the other terms in \(m=(T_J(p)+c2^vu^J)/p^e\). The omitted Taylor terms are smaller by \(O_{a,b,e}(1/p)\) relatively; the shifted term is smaller by \(O_{a,b,c,e}(B^{2-e}(u/D)^J)\), also exponentially small because at the center its exponent in \(B\) is \(1-e+\log_2u/\log_2D<0\). Consequently \(|m|\) is nonzero and exponentially close relatively to
\[
 \frac{b^e\binom J{e-1}D^{J-e+1}}{Bu}.
\]
This rational number is not an integer: its 2-adic valuation is \(-s+O_e(\log s)\). The normalized real Matveev estimate for \(D,2,b^e\binom J{e-1}/(u|m|)\), with coefficients \(J-e+1,-s,1\), bounds the log magnitude of the resulting nonzero form below by \(-O_{a,b,c,e}(\xi s[1+\log(1/\xi)])\), using \(h(m)\le\xi s\log2+O_{a,b,c,e}(\log s)\). Take \(\xi\) sufficiently small relative to the uniform exponential precision. This proves (6).

For (7), first take \(\log_2u\le s^{2/3}\). In this range \(\eta s\gg_{a,e} s^{1/3}/\log s\) for fixed \(\kappa\). The minimum admissible \(u>D^{e-1}\) gives a uniform strict bound \(e\log_2D/M<1\). Thus (1) allows us to assume \(n\ge(e-\varepsilon_0)s^2/M\) with a fixed sufficiently small \(\varepsilon_0\), and \(J,q\asymp_e s/M\). By (7), \((Du)^J/p^e\le B^\eta\).

* If \(v\le J\log_2D\), the term \(|c|2^vu^J/p^e\) is at most \(|c|B^\eta\), whereas \(|T_J(p)|/p^e\ll_{a,b,e}(J+1)^{e-1}D^J/p\) is exponentially small uniformly, by the strict bound just noted. The integer \(m\) cannot vanish, since (2) would force \(D^{J-e+1}\mid c\). Thus \(|m|\) is exponentially close relatively to \(|c|b^e\,2^{v-es}g^{A(J-e)}\), whose 2-adic valuation is negative. The normalized Matveev estimate again uses \(g,2,|c|b^e/|m|\), with first two coefficient-height products \(O_e(s)\) and the third height \(O_{b,c,e}(\eta s)\). Its lower exponent is \(O_e(L_0\eta s[1+\log(1/\eta)])=o_\kappa(s)\) uniformly. This follows by \(\eta\le\kappa/[L_0(1+\log L_0)]\) and monotonicity of \(\eta[1+\log(1/\eta)]\). It contradicts exponential precision.
* If \(v>J\log_2D\), write \(r=s-v\), \(q=J-1\) and use \(m'=c u^q/p^e+2^rT_q(p)/p^e\). The first term is \(O_{c}(B^\eta D^{-q})=\exp(-\Omega_{a,e}(s/M))\) for sufficiently small \(\kappa\). The second is \(O_{a,b,e}((q+1)^{e-1}/u)\), by the inequality on \(v\). As \(m'\ne0\) by the same divisibility by powers of \(D\), this forces \(u\ll_{a,b,e}(q+1)^{e-1}\); hence \(M=O_{a,b,e}(\log s)\). The integer \(|m'|\) is then exponentially close relatively to \(b^e\binom q{e-1}D^{q-e+1}2^{r-s}/u\), with relative error \(\exp(-\Omega_{a,e}(s/\log s))\). The valuation of the approximant at 2 is \(-v+O_e(\log s)<0\). Its logarithmic form, now on \(D,2,b^e\binom q{e-1}/(u|m'|)\), has last height \(O_{a,b,c,e}(\log s)\). Even the unnormalized Matveev bound, with exponent cost \(O_{a,b,c,e}((\log s)^2)\), suffices.

Finally, if \(\log_2u>s^{2/3}\), the elementary positive-remainder bound below applies. Indeed \(q=O_e(1+s/M)\), so \(u\) exceeds the required fixed multiple of \(D^q(q+1)^{e-1}\). Also \(e\log_2p/M\le e\log_2p/\log_2u\), and the additive correction \(\eta s^2/M=o(s)\); hence (7) lies below the elementary endpoint.

## A larger odd multiplier in the positive remainder

One can also use \(c u^q+2^rT_q(p)=m'p^e\) alone. For fixed \(a,b,c,e\), if \(u\) exceeds a sufficiently large constant times \(|a|^q(q+1)^{e-1}\), then \(|2^rT_q(p)|/p^e=O_{a,b,e}(|a|^q(q+1)^{e-1}/u)<1/4\). If additionally \(|c|u^q\le p^e/4\), then \(m'=0\). For \(q\ge e\) this contradicts (3) with \(q\) in place of \(J\); for \(q<e\), exact binomial expansion makes \(2^n+c=0\). For example, for \(a=\pm1\), \(u\ge s^e\), and
\[
 n\le \frac{s(e\log_2 p-\log_2(4|c|))}{\log_2 u},
\]
the assumptions hold for large \(s\); here \(q=O_e(s)\). This gains a block-length term over the cutoff \(e s^2/\log_2u\) in this range.


For a unit residue with \(b=1\), the first estimate also gives a necessary constraint on the actual odd part \(u\) of \(p-a\). Along growing witnesses with \(L=\log_2 p=o(n)\), one must have \(\log_2 u\ge(e-o(1))L^2/n\). If \(\log u\) is appreciable compared with \(L\) this is automatic; otherwise \(s=(1-o(1))L\) and (1) forces it. In particular, if a high square owner is near a scale \(L\asymp n/\log_3 n\), its odd part cannot have logarithm \(o(n/(\log_3 n)^2)\). This is an actual restriction at that scale, not a statement about the distribution of such owners. If \(u=1\) the affine unit equation reduces to \(p=2^s\pm1\) for \(b=1\); the simple period calculation already controls these separate cases.

As finite examples with a genuine first-power hit but not a square, \(97=1+2^5\cdot3\) divides \(2^{24}+1\), \(193=1+2^6\cdot3\) divides \(2^{48}+1\), and \(641=1+2^7\cdot5\) divides \(2^{32}+1\). Their respective remainders modulo the squared prime are \(970,\ 32231,\ 28204\). The proof does not use the examples.

## Exact-rank consequence without logarithmic forms

For \(p=1+2^s u\), the carry split with \(a=b=1\) also gives a finite-size test. Put \(J=\lceil n/s\rceil\), \(v=sJ-n\), and \(D=\sum_{0\le j<e}\binom Jj\). It suffices that \(D/p\le1/8\) and \(|c|D u^J\le p^e/16\). If \(2^v>4D\), the congruence for \(m\) and the bound \(|m|\le 2^v/(16D)+1/8\) force equality with \(m_0\); if \(2^v\le4D\) they force \(m=0\). Hence any hit with \(J\ge e\) must satisfy (3). For \(J<e\) the exact full binomial once \(m=0\) gives a zero row. In particular if \(P^+(u)\ge J\), the small-remainder outcome (3) is impossible without invoking logarithmic forms.

For example, let the exact base-2 order of a prime \(p\) be \(2^h r\) with \(h\ge1\) fixed and \(r\) an odd prime, and set \(n=2^{h-1}r\), \(c=1\). Here \(r\mid u\). If \(s\) is sufficiently large then \(J\le r\), so (3) is impossible. Thus for genuine prime-rank candidates in the indicated carry range the exclusion is elementary, and for any fixed \(\varepsilon>0\) extends to depths \(2\le e\le C_\varepsilon s/\log s\) with \(C_\varepsilon>0\) sufficiently small, still under \(n\le(e-\varepsilon)s^2/\log_2u\). Indeed \(J=O(es)\) and \(D\le e(J+1)^{e-1}=\exp(O(e\log s))\), whereas the cutoff gives \(u^J/p^e\le B^{-\varepsilon}u^{1-e}\). The same exact-order argument works when the odd part \(d\) of the order has \(P^+(d)>\sqrt d\), at \(n=2^{h-1}d\) for fixed \(h,e\) and sufficiently large \(d\): \(d\mid u\) and the carry window require \(s\gg\sqrt{d\log d}\), so \(J\ll\sqrt{d/\log d}<P^+(d)\). For a witness inherited by a larger exponent, apply this at its own exact-rank row, not at the larger exponent. These remain restrictions on the \(2\)-part of \(p-1\), not exclusions for arbitrary residuals.

## A coupled odd-modulus carry and an extra block

For \(p=1+Bu\), \(a=b=1\), the exact rank argument can gain one block uniformly in the remainder at depth two, and a second block for short positive remainders. The following finite form also treats other depths. Let \(n=sJ-v\) with \(0\le v<s\) and put \(D=\sum_{i<e}\binom Ji\). For any \(1\le k\le J\), the three inequalities
\[
 \frac{D}{p}\le\frac14,\qquad
 4|c|u^{J-k}\le p^e,\qquad
 8D\binom{e+k-2}{k-1}B^{k-1}\le 2^v u
 \tag{4}
\]
exclude \(p^e\mid 2^n+c\) for odd \(c\).

Indeed put \(z=Bu\), and let \(F_{<k}(z)\) be the degree-\((k-1)\) Taylor polynomial at zero of
\[
 F(z)=\sum_{0\le i<e}(-1)^{J-i}\binom Ji(1+z)^{i-e}.
\]
Its coefficients are integers. The coefficient of degree \(j<k\) has size at most \(D\binom{e+j-1}{j}\). Since \(z\ge2\), summing the resulting geometric progression bounds its value by
\[
 |F_{<k}(z)|\le 2D\binom{e+k-2}{k-1}(Bu)^{k-1}.
\]
Multiply the Taylor difference by \((1+z)^e\): the result is an integer polynomial divisible by \(z^k\). The exact carry equation therefore implies
\[
 m\equiv F_{<k}(Bu)\pmod{2^v u^k}.
\]
Here \(2^v u^k\) divides \(z^k\) and divides the original left side of (2); \(p=1+Bu\) is a unit modulo this modulus. By (4),
\[
 |m| \le |c|2^v u^J/p^e+D/p
      \le (2^v u^k)/4+1/4,\qquad
 |F_{<k}(Bu)|\le (2^v u^k)/4.
\]
Their difference has magnitude strictly smaller than \(2^v u^k\). They coincide as integers, which forces \(B^k\) to divide the original left side of (2). Its valuation at 2 is exactly \(v< s\), a contradiction.

For fixed \(h\), exact order \(2^h\ell\) with \(\ell\) an odd prime, \(n=2^{h-1}\ell\), and \(e=2\), set \(D=J+1\). Then \(u\ge\ell\) and \(D\le 2^{h-1}\ell/s+2\). For all sufficiently large \(s\), the hypotheses for \(k=1\) reduce to \(4|c|u^{J-1}\le p^2\). The same statement for \(k=2\), with \(u^{J-2}\) instead, holds whenever \(0<n\bmod s\) and \(2^{n\bmod s}\le s/2^{h+5}\), for all sufficiently large \(s\). To see the latter, \(B/2^v=2^{n\bmod s}\), and \(16D\,2^{n\bmod s}\le\ell\) for large \(s\) (the factorization of the order also gives \(\ell\ge s/2^{h-1}\) if \(J\ge2\)). If \(J=1\), the \(k=2\) assertion is immaterial: the entire nonzero row is smaller than \(p^2\) for large \(s\). This extends the elementary carry screen by an additional block only for the stated remainders; low-\(v_2(p-1)\) witnesses are unaffected.
