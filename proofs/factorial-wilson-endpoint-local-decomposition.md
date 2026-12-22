# Exact local factorization at Wilson endpoints of genuine factorial shifts

AI-assisted proof note, 22 December 2026. At the endpoint \(n=p-1\) for \(n!+1\), the consecutive-label polynomial changes its local factorization according to the actual square-depth and a centered valuation. The local discriminant/index computations, prime ideal decomposition and elementary order consequences below do not exclude a Wilson prime. The minus endpoint \(n=p-2\) has a different, completely unramified factorization. This concerns genuine endpoint primes only, not arbitrary exterior owners.

The global split-product unit and factorization input is the previously proved [monogenic order theorem](factorial-monogenic-order-fundamental-units.md). A separate [controlled local factorization theorem](factorial-actual-owner-controlled-local-factorizations.md) constructs alternative signed-label models at arbitrary selected exterior owners.

## 1. The plus endpoint and its centered coefficient

Let \(p\ge7\) be prime, \(n=p-1=2m\), \(S=n!+1\), and
\[
 f(X)=\prod_{j=1}^{p-1}(X-j)+1.
\]
This polynomial is irreducible, with distinct real roots, by the split-product argument. Fix a root \(\alpha\), let \(K=\mathbb Q(\alpha)\), \(A=\mathbb Z[\alpha]\), and let \(\mathcal O_K\) be the maximal integer ring.

Modulo \(p\), one has \(f(X)=X^n\). In particular \(e=v_p(S)\ge1\). Translate to the center \(Z=X-p/2\), and write
\[
 F(Z)=f(p/2+Z)=\prod_{j=1}^m(Z^2-b_j^2)+1
       =C_0+C_2 Z^2+\cdots+Z^n,\qquad b_j=p/2-j .
\]
All coefficients are \(p\)-integral, all nonleading coefficients are divisible by \(p\), and \(C_0\ne0\): the centered product is, up to sign, the square of an odd integer divided by a positive power of two. Put
\[
 E=v_p(C_0),\qquad H_2=\sum_{j=1}^{p-1}j^{-2}.
\]

For the square-depth analysis below assume the explicit condition
\[
                         v_p(H_2)=1.                         \tag{1}
\]
Then \(v_p(C_2)=1\). Indeed \(C_2=-\big(\prod_j(-b_j^2)\big)\sum_j b_j^{-2}\) and the product is a \(p\)-unit. Pairing \(j=p/2-b_j\) and \(p-j=p/2+b_j\) gives
\[
          H_2\equiv 2\sum_j b_j^{-2}\pmod{p^2},
\]
which proves the assertion. Condition (1) is the usual non-Wolstenholme condition in harmonic form: the analogous pair expansion for \(H_1=\sum_{j=1}^{p-1}j^{-1}\) gives \(H_1\equiv-(p/2)H_2\bmod p^3\), and \(H_2\equiv0\bmod p\).

Also the relation between centered and actual constant terms is exact to the required precision:
\[
                   f(0)-C_0=C_2p^2/4+O(p^4).                \tag{2}
\]
All omitted even terms have valuation at least four. Under (1) the right side has valuation exactly three. Thus if \(e=1\) or \(2\), then \(E=e\); if \(e\ge4\), then \(E=3\) and \(C_0\equiv-C_2p^2/4\bmod p^4\); and at \(e=3\) one has \(E\ge3\), possibly strictly.

## 2. Exact local decomposition and discriminant

If \(e=1\), no condition (1) is needed. The original polynomial is \(p\)-Eisenstein. There is one tame totally ramified prime of degree \(n\), the order \(A\) is \(p\)-maximal, and the actual element \(\alpha\) has ideal valuation one at that prime. Indeed its \(p\)-adic valuation is \(1/n\), and the valuations of its consecutive powers of degrees below \(n\) are distinct modulo one, giving the usual integral Eisenstein basis. In this case both discriminants have valuation \(n-1=p-2\).

Assume now \(e\ge2\) and (1). The Newton polygon of \(F(Z)\) has two distinct segments: from \((0,E)\) to \((2,1)\), and from \((2,1)\) to \((n,0)\). Thus there are two roots of valuation \((E-1)/2\) and \(n-2=p-3\) roots of valuation \(1/(n-2)\). The latter produce one irreducible totally ramified tame factor of degree \(n-2\), because this slope has denominator exactly \(n-2\). The smaller polygon factor has degree two:

* If \(E\) is even, its slope has denominator two, so it is irreducible and tame ramified quadratic.
* If \(E\) is odd, put \(k=(E-1)/2\). After scaling \(Z=p^kY\), the residual polynomial at this segment is the separable quadratic
  \[
                       C_0/p^E+(C_2/p)Y^2\bmod p.
  \]
  Both coefficients are units, because \(E\) and \(v_p(C_2)=1\) are exact. The two roots thus lie either in two linear factors or in an unramified quadratic factor, according as \(- (C_0/p^E)/(C_2/p)\) is a square or nonsquare modulo \(p\). The degree-two factor contributes no maximal local discriminant exponent.

The \(p\)-adic valuation of the **polynomial discriminant** for \(E\ge2\) is exactly
\[
                     v_p(\operatorname{disc} f)=E+n.          \tag{3}
\]
To check this, at a root \(z\) of the first segment the unique smallest-valuation derivative term is \(2C_2 z\). Its valuation is \(1+(E-1)/2=(E+1)/2\); all remaining nonzero terms below the leading term have at least three powers of \(z\), and the leading term is also strictly larger since \(n-2\ge4\). The two roots contribute \(E+1\).

At a root of the second segment, write \(\rho=1/(n-2)\). The two lowest terms of the defining equation are \(z^n+C_2z^2\); after division by \(z^2\), all other terms have valuation greater than one, using \(E\ge2\) and \(\rho\le1/4\). Thus
\(z^{n-2}+C_2\) has valuation greater than one. The leading derivative term and quadratic derivative term combine as
\[
 z\big(n z^{n-2}+2C_2\big)
       =z\big((2-n)C_2+\text{terms of valuation}>1\big).
\]
Here \(2-n=3-p\) is a \(p\)-unit, so cancellation does not occur. All other derivative terms have strictly larger valuation. Each of these \(n-2\) roots contributes \(1+\rho\), totaling \(n-1\). The discriminant is, up to sign, the product of these derivatives over all roots, proving (3).

Tame total ramification of degree \(r\) and residue degree one contributes maximal local discriminant exponent \(r-1\). The standard discriminant-index formula therefore gives
\[
\begin{array}{c|c|c}
 &v_p(\operatorname{disc} K)&v_p([\mathcal O_K:A])\\ \hline
 E\ge2\text{ even}& n-2 &(E+2)/2\\
 E\ge3\text{ odd}& n-3 &(E+3)/2.
\end{array}                                                   \tag{4}
\]
These are exact local index exponents, not guesses about the whole global index.

### Consequences at true exterior depth

* **Exact Wilson square \(e=2\):** \(E=2\). There are two distinct totally ramified local primes, of residue degree one and ramification indices \(2,p-3\). In the maximal local ring, the actual element \(\alpha=p/2+z\) has ideal valuation one at each (its rational \(p\)-adic valuations are \(1/2,1/(p-3)\)). Thus its norm contributes \(p^2\) as a product of two distinct ideals. The local order index is exactly \(p^2\).
* **Depth \(e\ge4\):** \(E=3\) and by (2) the residual quadratic has roots \(Y=\pm1/2\). Both small factors are linear. The root with \(Z/p\equiv1/2\) gives \(\alpha\) valuation one; the root with \(Z/p\equiv-1/2\) gives a higher valuation. Counting the actual norm exponent, using the other linear root and the tame degree-\((p-3)\) factor of total norm exponent one each, determines that higher valuation to be exactly \(e-2\). The local order index is \(p^3\), independent of the larger exact depth \(e\).
* **Depth \(e=3\):** \(E\ge3\) and the local types depend on its parity as in (4). Their original \(\alpha\)-valuations are rational \(p\)-adic value one at the small centered factors. Indeed if \(E>3\) the centered roots have valuation \(>1\); if \(E=3\) their scaled residual roots cannot equal \(\pm1/2\), since \(f(0)/p^3\) is a unit. At the tame larger factor the original valuation is \(1/(p-3)\). In particular the small factor contributes rational norm exponent two, either as two linear prime ideals, one unramified quadratic prime ideal, or the square of a ramified quadratic prime ideal (when \(E\) is even).

For \(p=5\) the two purported segments can coincide at \(E=2\); this is why the local square-depth statement starts at \(p\ge7\).

## 3. The exact small overorder and element irreducibility

Let
\[
                   A^{(p)}=A[1/p]\cap\mathcal O_K .
\]
It is the order with \(p\)-local completion maximal, and the same completions as \(A\) at all other primes. Its index over \(A\) is exactly the indicated power of \(p\) in (4).

For \(e=2\), an explicit basis extension is obtained from the integer polynomial quotients \(Q_1(X),Q_2(X)\) of \(f(X)\) on division by \(X,X^2\), adding
\[
                     Q_1(\alpha)/p,\quad Q_2(\alpha)/p .
\]
The first is \(-S/(p\alpha)\), which is integral in every local factor. The second is integral since every coefficient of the polynomial quotient except its leading term is divisible by \(p\), and the leading term \(\alpha^{n-2}\) has valuation at least one in all factors above \(p\). Their classes modulo \(A\) are independent of order \(p\), by their different leading degrees \(n-1,n-2\) and leading coefficients \(1/p\). Their additive enlargement therefore already has index \(p^2\) and equals \(A^{(p)}\). Similarly, for \(e=3,E=3\) and for \(e\ge4\), the exact basis extension is \(Q_1(\alpha)/p^2,Q_2(\alpha)/p\). The first is integral by the actual valuations in §2, the second by the same argument as before, and their independent denominators give the index \(p^3\).

For any \(e\ge2\) under (1), every element of \(A^{(p)}\) whose reduced polynomial representative has degree \(<n-2\) already belongs to \(A\). At the large tame branch the actual \(\alpha\) has valuation \(1/(n-2)\). The \(p\)-adic valuations of the terms of such a representative are distinct modulo one, so if any rational coefficient has a \(p\)-denominator the unique least valuation is negative, contrary to integrality. At other primes the coefficients of a representative were already integral because \(A^{(p)}\subset A[1/p]\).

When the local index has logarithm \(o(n\log n)\), the elementary [split-product unit theorem and small rough-norm lower bound](factorial-monogenic-order-fundamental-units.md#6-small-rough-norms-and-genuine-simple-root-owner-ideals) pass to \(A^{(p)}\). Indeed use the original explicit integral linear units for the log rotation. The coefficient denominator only loses the log of the index divided by \(\log(2n)\) in the Cauchy degree estimate. For a unit, or an element of norm at most \((n!)^{1/2-\delta}\) with \(\delta>0\) fixed, the reduced degree is still \(n/2+o(n)<n-2\). Hence the element after reduction is in \(A\), where the original conclusions apply. In particular the units of \(A^{(p)}\) are exactly the original linear-unit subgroup, and every rough nonunit norm exceeds \((n!)^{1/2-\delta}\). Here “rough” means coprime to \(n!\).

For \(e=2\) and \(e\ge4\) the stated logarithmic index hypothesis is unconditional (the index is \(p^2\) or \(p^3\)). For \(e=3\) it follows whenever \(E=o(n)\). With the [named checked rational abc estimate](https://math.mit.edu/~drew/abc-lean/) it follows in all these endpoint cases under (1): the numerator of \(C_0\) is \(4^m+(-1)^m((p-2)!!)^2\), a sum or difference of coprime terms of log radical \(O(n)\); its own log radical deficit is \(o(n\log n)\). Its \(p\)-adic exponent \(E\) then satisfies \(E\log p=o(n\log n)\).

More generally the [small-polynomial factorization lifting argument](factorial-monogenic-order-fundamental-units.md#7-exact-lifting-of-small-polynomial-factorizations-and-irreducibility-of-the-actual-owner-element) extends to any integral overorder \(A'\) of additive index \(D\) with \(\log D=o(n\log n)\), including \(A^{(p)}\) whenever the indicated hypothesis holds. Its polynomial representatives have coefficients in \(D^{-1}\mathbb Z\), so the Cauchy degree bound changes by \(o(n)\), and at the at least \(n/2\) central labels the exponentially small product error is still less than \(D^{-2}\). The rational evaluations there therefore vanish exactly, and the quotient by \(f\) of degree \(o(n)\) vanishes identically. This proves the same polynomial lifting over \(\mathbb Q\) after reciprocal unit twists. In particular the rational prime \(p\) remains irreducible in \(A'\) (a polynomial factorization of a prime constant consists of rational constants, integral because the elements are integral). Also \(\alpha\) remains irreducible: a polynomial factorization of \(X\) has a rational constant factor, which is integral; a nonunit such constant with prime divisor \(\ell\) would force \(\ell^n\mid n!+1\), whereas \(\ell>n\) and \((n+1)^n>n!+1\).

All statements in this section are about the specified order, not the full maximal integer ring unless it is separately shown to have the required small global index.

## 4. Exact endpoint prime class information

For \(e=1\) there is just one invertible prime ideal \(\mathfrak p\) above \(p\) in \(A\), and
\[
                         (p)=\mathfrak p^n .
\]
Its class has order **exactly \(n\)** in \(\operatorname{Pic}(A)\). Indeed the order divides \(n\), and a strictly smaller order would factor the integer prime \(p\) into nonunits in this order, contradicting its irreducibility. This is a pointwise conclusion at the genuine simple Wilson endpoint, not a distribution assertion about non-Wilson primes.

For \(e=2\) under (1), let \(\mathfrak p_1,\mathfrak p_2\) be the two invertible prime ideals above \(p\) in \(A^{(p)}\), with ramification indices \(2,p-3\) and norms \(p,p\). Then
\[
 (p)=\mathfrak p_1^2\mathfrak p_2^{p-3},\qquad
 (\alpha)_p=\mathfrak p_1\mathfrak p_2.
\]
The second notation specifies only the factors at \(p\), not the other factors of the actual norm. Rational-prime irreducibility in \(A^{(p)}\) forces every proper nonempty subproduct of the displayed factorization of \((p)\) to be nonprincipal. In particular
\[
 \left[\mathfrak p_1\mathfrak p_2^{(p-3)/2}\right]
\]
has exact order **two**, since its square is \((p)\), but it cannot be principal (it would give a nonunit square-root factorization of \(p\) up to a unit). This does **not** say that either individual prime class has order two. The class of \(\mathfrak p_2\) has order greater than \(p-3\). Both prime classes also have order at least \((1/2-o(1))\log(n!)/\log p\) by the inherited rough-norm theorem of §3. Since \(\alpha\) remains irreducible, its proper invertible ideal factors are nonprincipal as well.

For \(e\ge4\) the rational-prime factorization is one factor of exponent one at each of the two linear branches and exponent \(p-3\) at the big tame branch, all of norm \(p\). The same irreducibility and rough-norm conclusions apply; in particular the big tame prime class has order greater than \(p-3\). The linear prime at which \(\alpha\) has valuation \(e-2\) has class order greater than \(e-2\), since its indicated power is a proper factor of \((\alpha)\). At \(e=3\), the corresponding statements hold whenever the small-index hypothesis of §3 holds; the explicit order-two half-factor assertion applies if \(E\) is even.

## 5. The minus endpoint

For \(n=p-2\) with \(p\ge5\) prime, take
\[
 f(X)=\prod_{j=1}^{p-2}(X-j)+1,\qquad
 |\operatorname{Norm}\alpha|=(p-2)!-1 .
\]
Modulo \(p\) one has
\[
                   f(X)=X\,\frac{X^{p-2}+1}{X+1}.
\]
This polynomial is separable: its nonzero roots are \(-\zeta\) for all nontrivial \((p-2)\)-th roots of unity \(\zeta\); the deleted root is \(-1\), and \(p\nmid p-2\). Frobenius acts on \(\zeta\) by the second power because \(p\equiv2\bmod p-2\). Thus \(p\) is prime to the global order discriminant, the prime above root zero is linear and unramified, and the remaining irreducible factors have degrees \(\operatorname{ord}_j(2)\), with multiplicities \(\varphi(j)/\operatorname{ord}_j(2)\) for each divisor \(j>1\) of \(p-2\). The actual valuation of \(\alpha\) at its root-zero prime is exactly \(v_p((p-2)!-1)\); its square condition is the usual \(W_p\equiv1\bmod p\). This local decomposition is valid at every genuine minus endpoint, independently of the actual owner depth.

These calculations give further exact endpoint factorization and class information, but do not supply a contradiction to a genuine rational square owner. No claim of a solution to fixed-shift squarefree infinitude follows.


## 6. Exact Picard kernel of the endpoint saturation

Under the logarithmic index hypothesis of §3, the original order and its \(p\)-saturation have the same global units by the explicit unit theorem there. Hence the usual invertible-ideal comparison identifies
\[
 \ker(\operatorname{Pic}(A)\longrightarrow\operatorname{Pic}(A^{(p)}))
        \ \cong\ (A^{(p)}\otimes\mathbb Z_p)^\times/
                      (A\otimes\mathbb Z_p)^\times .
\]
The extension map is onto. A direct local-ideal proof of this exact comparison is included in [the controlled local factorization note](factorial-actual-owner-controlled-local-factorizations.md#7-exact-picard-kernels-of-the-partial-saturations).

Here the original local order is local with residue field \(\mathbb F_p\), since \(f\bmod p=X^n\). Its additive Haar proportion of units is \(1-1/p\). Write \(p^k=[A^{(p)}:A]\). In the even-\(E\) case the full local order has two residue fields \(\mathbb F_p\); in the odd-\(E\) case it has either three residue fields \(\mathbb F_p\) or residue fields \(\mathbb F_p,\mathbb F_{p^2}\). Each Haar proportion of units is the product of the respective \(1-1/p^f\) factors. Multiplying their ratio by \(p^k\) gives the exact size of the unit quotient:
\[
 \begin{array}{c|c}
 \text{local type}&|\ker(\operatorname{Pic}(A)\to\operatorname{Pic}(A^{(p)}))|\\ \hline
 E\text{ even}&p^{k-1}(p-1)\\
 E\text{ odd, first quadratic split}&p^{k-2}(p-1)^2\\
 E\text{ odd, first quadratic unramified}&p^{k-2}(p^2-1).
 \end{array}
\]
The residue image of the original order is the diagonal \(\mathbb F_p\) in each case: every original polynomial takes its constant residue at root zero in all maximal residue fields. The prime-to-\(p\) part of the unit quotient is therefore respectively cyclic of order \(p-1\), the product \(C_{p-1}^2\), or cyclic of order \(p^2-1\).

In particular at an actual exact-depth-two plus endpoint satisfying (1), \(k=2\) and the kernel is cyclic of order \(p(p-1)\). At \(e\ge4\) one has \(E=3\), \(k=3\), the split case, so the kernel is \(C_p\times C_{p-1}^2\). For \(e=3,E=3\) the kernel is of this same type in the split case, or cyclic of order \(p(p^2-1)\) in the unramified case. These groups follow because the remaining \(p\)-primary kernel has order \(p\), and the groups are finite abelian. At a simple plus endpoint there is no \(p\)-saturation to perform.

These class-number ratios concern the explicit orders \(A,A^{(p)}\), with the stated unit equality, and do not assert an analogous ratio to the full global maximal order.
