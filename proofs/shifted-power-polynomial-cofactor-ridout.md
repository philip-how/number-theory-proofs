# Polynomial cofactor rigidity at genuine shifted-power owners by Ridout approximation

22 December 2026. **Scope.** A direct polynomial-shape exclusion for actual prime-power owners of fixed shifts of powers, including ordinary and common-Wieferich square owners of \(2^n+3\). The first result uses classical Ridout and is unconditional; removal of the finite leading-power-class hypothesis uses the explicitly named independently kernel-checked effective Ridout statement. A separate all-owner-height consequence uses the named checked rational abc theorem. These are restrictions on genuine cofactors, not a fixed-shift squarefree-infinitude theorem.

## Statement

Fix an integer \(A>1\), nonzero integer \(c\), and integers \(r\ge2\), \(d,e\ge r\) with \(r\mid d,e\). Let \(k=d/r\). Fix \(0<\epsilon<r/(e(d+r))\). Consider actual solutions
\[
 B^e f(Y)=A^n+c,\qquad B\in\mathbb Z_{>0},\quad Y\in\mathbb Z,\quad f\in\mathbb Z[T],\quad \deg f=d,
\]
with
\[
 B\le A^{(r/(e(d+r))-\epsilon)n},
 \qquad H=2+\|f\|_\infty\le A^{\eta n}.
 \tag{1}
\]
Here \(\eta>0\) is sufficiently small depending on the fixed parameters; the polynomial may vary with \(n\). Changing \(Y\) to \(-Y\) and replacing \(f(T)\) by \(f(-T)\) if necessary, every sufficiently late solution has \(Y>0\) and positive leading coefficient \(a\).

Assume \(a\) belongs to a fixed finite set of rational \(r\)-power classes. Then for all sufficiently large solutions, necessarily
\[
 f(T)=aG(T)^r+\frac{c}{B^e},\qquad A^n=B^e aG(Y)^r,
 \tag{2}
\]
where \(G\in\mathbb Q[T]\) is the monic degree-\(k\) polynomial part of the expansion of \((f(T)/a)^{1/r}\) at positive infinity. In particular, for every prime \(p\mid B\), \(p\nmid cr\),
\[
 v_p(a)\ge e(r-1)v_p(B).
 \tag{3}
\]
Without the finite \(r\)-power-class hypothesis on \(a\), the same assertions hold using the checked effective Ridout input of Section 4 and a possibly much smaller \(\eta>0\).

For square owners \(e=r=2\), the exponential range \(p=B\le A^{(1/(d+2)-\epsilon)n}\) is covered for each fixed even degree \(d\). If \(p\nmid2c\), the leading coefficient of every such polynomial form for the actual cofactor must be divisible by \(p^2\), besides the exact shape (2). Thus every fixed even-degree polynomial cofactor shape, every such finite-leading-class menu with bounded leading coefficient or leading coefficient supported on fixed primes, and every such finite-leading-class menu with \(H<p^2\), is excluded for unbounded owners in that range. For arbitrary leading classes the latter exclusion uses the named effective input.

## 1. Rational expansion and small error

Write
\[
 \kappa=\frac r{e(d+r)}-\epsilon,\qquad
 \Delta=\epsilon e\left(\frac1r+\frac1d\right)>0,\qquad n=rm+u,\quad 0\le u<r.
\]
Choose \(\eta\) as small as necessary below; all requirements are fixed positive upper bounds on it. In particular \(1-e\kappa>0\), and \(|f(Y)|\ll_d H(1+|Y|)^d\) forces \(|Y|\ge A^{((1-e\kappa-\eta)/d)n-O(1)}\), exponentially larger than \(H^{2d+2}\) for small enough \(\eta\). The positive leading term dominates after the indicated sign normalization.

Put \(F(z)=1+\sum_{j=1}^d(a_{d-j}/a)z^j\), where \(a_i=[T^i]f\). Use the Taylor coefficients \(g_j=[z^j]F(z)^{1/r}\) through \(j=k\), with \(g_0=1\). Define
\[
 G(T)=\sum_{j=0}^k g_jT^{k-j}.
\]
The binomial expansion shows each coefficient has absolute value \(O_{d,r}(H^j)\), and that a common integral denominator divides
\[
 D_0=r^k k! a^k\ll_{d,r}H^k.
\]
Indeed a term of order \(j\) uses \(i\le j\) lower coefficients divided by \(a^i\), with binomial denominator dividing \(r^i i!\). On a disk \(|z|\le\gamma_d/H\) for sufficiently small fixed \(\gamma_d>0\), \(F(z)^{1/r}\) has a bounded analytic branch equal to one at zero. Cauchy's estimate for the remainder gives
\[
 f(Y)^{1/r}=a^{1/r}\left(G(Y)+O_{d,r}(H^{k+1}/Y)\right).
 \tag{4}
\]
Also \(aY^d\asymp A^n/B^e\) by leading-term dominance, so \(Y^{-1}\ll H^{1/d}B^{e/d}A^{-n/d}\).

For the finite leading-class hypothesis write \(a=a_0 b^r\), with \(a_0\) one of finitely many positive integral \(r\)-free representatives and \(b\ge1\) integral. Set
\[
 x=\frac{B^{e/r}bG(Y)}{A^m},\qquad \alpha=(A^u/a_0)^{1/r}.
\]
These are respectively rational and a member of a fixed finite family of positive algebraic numbers. Combining (4) with \((A^n+c)^{1/r}=A^{n/r}+O_{A,c,r}(A^{-(r-1)n/r})\) gives
\[
 |B^{e/r}bG(Y)-A^{n/r}/a_0^{1/r}|
 \ll B^{e/r}bH^{k+1}/Y+A^{-(r-1)n/r}.
\]
Here \(b\le H^{1/r}\), so the exponent of \(H\) in the first bound after substituting \(Y^{-1}\) is at most \(k+2\). The exponent \(e\kappa(1/r+1/d)-1/d\) of \(A^n\) is exactly \(-\Delta\). It follows, since \(\Delta<1/d\le1-1/r\), that
\[
 |x-\alpha|\ll A^{-(1/r+\Delta)n}H^{k+2}.
 \tag{5}
\]
Write \(x=P/Q\) in lowest terms, \(Q>0\). The denominator divides \(D_0A^m\), hence
\[
 Q\ll H^k A^{n/r},\qquad Q_{\rm out}\ll H^k,
 \tag{6}
\]
where \(Q_{\rm out}\) is the largest divisor of \(Q\) coprime to \(A\). The denominator need not be supported on fixed primes.

## 2. Classical Ridout, even with the moving denominator part

Let \(S\) be the fixed primes dividing \(A\), with \(|x|_\ell=\ell^{-v_\ell(x)}\). Classical [Ridout approximation](https://doi.org/10.1112/S0025579300001182) says that for fixed irrational algebraic \(\alpha\) and fixed \(\xi>0\), only finitely many reduced rational \(x=P/Q\) satisfy
\[
 |\alpha-x|\prod_{\ell\in S}|P|_\ell|Q|_\ell
      < \max(|P|,Q)^{-2-\xi}.
 \tag{7}
\]
Since \(x\) remains bounded, its height is comparable to \(Q\). The product in (7) is at most \(Q_{\rm out}/Q\). Consequently the left side of (7), multiplied by \(\max(|P|,Q)^{2+\xi}\), is bounded using (5)–(6) by
\[
 O\left(A^{(-\Delta+\xi/r)n}H^{3k+2+k\xi}\right).
\]
Choose \(0<\xi<\min(1,r\Delta/4)\), then \(\eta>0\) so small that this tends to zero exponentially. As (5) tends to zero while \(\alpha\) is fixed irrational, \(x\) cannot stay within any finite set of rationals. This contradicts (7) on sufficiently late rows.

If \(\alpha\) is rational, unequal rationals have \(|x-\alpha|\ge1/(Q\,\operatorname{den}\alpha)\). Equations (5)–(6) violate this for large \(n\), so equality is forced. Taking all the finitely many possibilities for \(\alpha\) in turn, only \(x=\alpha\) survives at late rows. Thus \(B^e aG(Y)^r=A^n\). Subtracting this from the actual equation gives \(f(Y)-aG(Y)^r=c/B^e\).

The residual polynomial \(R(T)=f(T)-aG(T)^r\) has fixed degree at most \(d-k-1\), and coefficients of absolute value \(O_{d,r}(H^{d+1})\) with common denominator dividing \(D_0^r\ll H^d\). If it is nonconstant, its nonzero leading coefficient has absolute value \(\gg H^{-d}\). Since \(Y\) is exponentially larger than \(H^{2d+2}\), that coefficient dominates all lower terms and \(|R(Y)|\gg Y/H^d\to\infty\). This contradicts \(|c/B^e|\le |c|\). So \(R(T)\equiv c/B^e\), proving (2).

## 3. Exact leading coefficient cost at a true owner

Fix \(p\mid B\), \(p\nmid cr\), and put \(M=e v_p(B)>0\). The constant coefficient of (2) is integral, and \(v_p(c/B^e)=-M\). Writing \(g=G(0)\), we therefore have \(g\ne0\) and \(v_p(a)+r v_p(g)=-M\).

The polynomial \(U(T)=G(T)/g\) has constant coefficient one. Because all positive-degree coefficients of \(aG(T)^r\) are integral, all positive-degree coefficients of \(U(T)^r\) have valuations at least \(M\). In particular \(U^r\in\mathbb Z_p[T]\). Multiplicativity of the polynomial Gauss norm implies \(U\in\mathbb Z_p[T]\). Since \(p\nmid r\), induction on the coefficient index in \(U^r\) gives \(U(T)\equiv1\bmod p^M\): at each positive index \(j\), the coefficient is \(r[T^j]U\) plus terms involving lower positive coefficients, already divisible by \(p^M\). As \(G\) is monic, the leading coefficient of \(U\) is \(1/g\), hence \(v_p(g)\le-M\). This proves \(v_p(a)\ge(r-1)M\), as asserted.

The other identity in (2), together with \(r\mid e\), also implies \(v_\ell(a)\equiv n\,v_\ell(A)\bmod r\) at every prime \(\ell\); thus the canonical \(r\)-free kernel of \(a\) must coincide with that of \(A^n\).

The leading coefficient bound is attained at degree \(d=r\), given an actual owner \(p^e\mid A^n+c\) with \(p\nmid Acr\). Let \(k_0\) be the canonical \(r\)-free kernel of \(A^n\), \(X_0=(A^n/k_0)^{1/r}\in\mathbb Z\), and choose \(0\le w<p^e\) congruent to \(X_0\) modulo \(p^e\). Set
\[
 f(T)=k_0p^{e(r-1)}(T+w/p^e)^r+c/p^e,\qquad Y=(X_0-w)/p^e.
\]
The coefficients are integers by the binomial theorem and \(k_0w^r+c\equiv0\bmod p^e\). One has \(p^e f(Y)=A^n+c\), exact leading \(p\)-valuation \(e(r-1)\), and coefficient height \(O_{A,c,r}(p^{e(r-1)})\). For owners with \(\log p=o(n)\), this construction lies in the height regime (1) for every fixed positive \(\eta\). It presupposes an actual owner and does not create one; nor do we assert sharpness at each higher degree \(d>r\).

## 4. Removing the finite leading-class hypothesis with the named checked effective Ridout statement

We use the theorem ridout_effective in Luke Sernau's standard-form rewriting of the Alpöge–Anonymous–Claude developments, commit 6b1a33c1a329, [independently kernel-checked by Andrew Sutherland](https://math.mit.edu/~drew/abc-lean/) (the displayed statements src/Theorems/Roth.lean, lines 811–824). For a root of a degree-\(j\ge2\) irreducible integer polynomial of coefficient sum \(L\), and fixed integer \(t\ge0\), the checked assertion gives a constant \(C(j,t)\) such that
\[
 \log y\ge C(j,t)\left(1+\log L+\sum_{\ell\in S}\log\ell\right),\quad
 x=P/Q\ne0,\ Q\le y
 \quad\Longrightarrow\quad
 |\alpha-x|\prod_{\ell\in S}|P|_\ell |Q|_\ell>y^{-2-1/(t+1)} .
 \tag{8}
\]
The verification is for the precise formal statement; the deductions here are not themselves formalized.

Now let \(a\) vary arbitrarily among positive integral leading coefficients \(\le H\). Do not factor \(a\); take
\[
 x=B^{e/r}G(Y)/A^m,\qquad \alpha=(A^u/a)^{1/r}.
\]
The same estimates (5)–(6) hold (the factor \(b\) is absent). If \(\alpha\) is rational, its denominator is at most \(a\le H\), by the rational root theorem. Rational spacing and (5)–(6) still force equality for small enough \(\eta\).

If \(\alpha\) is irrational, a minimal primitive integer polynomial for \(\alpha\) is a factor of \(aT^r-A^u\) of degree in \(2,\ldots,r\). Its coefficient sum is \(O_{A,r}(H)\), by the polynomial factor height bound (or multiplicativity of Mahler measure and the coefficient bound in terms of it). To check the threshold of (8), use the integer polynomial \(aT^r-A^u\) itself: it is nonzero at rational \(x\), has value of absolute magnitude at least \(Q^{-r}\), and, since \(x,\alpha\) stay bounded, its derivative between them is \(O_{A,r}(H)\). Hence
\[
 Q^{-r}\ll H|x-\alpha|\ll A^{-(1/r+\Delta)n}H^{k+3}.
\]
For sufficiently small \(\eta\) and sufficiently large \(n\), this gives \(\log Q\ge n\log A/(2r^2)\). Choose a fixed \(t\) with \(1/(t+1)<\min(1,r\Delta/4)\), and take \(\eta<1/(4r^2\max_{2\le j\le r}C(j,t))\). Formula (8) is then applicable at \(y=Q\), since \(\log L\le\eta n\log A+O(1)\) and \(S\) is fixed. But (5)–(6) imply
\[
 |x-\alpha|\prod_{\ell\in S}|P|_\ell|Q|_\ell\cdot Q^{2+1/(t+1)}
 \ll A^{(-\Delta+1/(r(t+1)))n}\,H^{3k+2+k/(t+1)}=o(1),
\]
by the same further reduction of \(\eta\) as in Section 2. This contradicts (8). Therefore only rational exact equality survives. Sections 2–3 then give (2)–(3) for arbitrary integral leading coefficient.

Finally the separately named [checked classical rational abc inequality](https://math.mit.edu/~drew/abc/) gives \(\log p=o(n)\) for every actual \(p^2\mid A^n+c\) with fixed \(A,c\): the radical of \(A^n+c\) is at least \((A^n+c)^{1-o(1)}\), since the other two terms have fixed prime supports (divide their bounded gcd first), whereas that radical is at most \((A^n+c)/p\). With this input all actual square-owner heights lie in the exponential range (1) eventually. Thus, for example, on actual \(2^n+3\) square owners \(p>n\), any fixed-degree even polynomial cofactor with arbitrary integral coefficient height \(O(n^{2-\zeta})\), \(\zeta>0\), is excluded using both named inputs, because (3) requires \(p^2\mid a\). Without those inputs the classical finite-class result already covers the specified exponential range and corresponding finite-leading-class menus.

### Comparison and remaining gap

The [shifted-power sparse-torus theorem](dyadic-square-owners-sparse-factor-torus.md) imposes a bounded S-unit expression for the quotient, rather than a polynomial in an unrestricted integer \(Y\). The [root-window exclusions](shifted-power-root-window-exclusion.md) impose a direct root-scale window on the owner; our restriction is on a full moving polynomial quotient. The [factorial all-size polynomial classification](factorial-all-size-cofactor-classification-abc.md) uses checked abc and a depressed polynomial at factorial scale. The present classical argument is specific to an exponential base and uses the fixed-prime almost-smooth denominator in Ridout, with the cofactor degree divisible by a divisor of the actual owner depth. It does not force an unrestricted cofactor to lie in such a family, and does not settle any fixed-shift squarefree-infinitude question.

## 5. All degrees, even growing, from the checked effective Ridout input

There is a different useful range in which no divisibility relation between the cofactor degree and the owner depth is required. The input is precisely the checked effective Ridout statement (8), not the classical fixed-target theorem alone.

Fix \(A,c\) as above, any integer \(e\ge2\), and \(0<\theta<1\). For sufficiently small \(\gamma_\theta>0\) and sufficiently large \(n\), uniformly let
\[
 2\le d\le\exp\!\left(\gamma_\theta(\log n)^{1/3}\right),\qquad
 H=2+\|f\|_\infty\le \exp(n^\theta),\qquad B\le\exp(n^\theta).
 \tag{9}
\]
Every genuine solution \(B^e f(Y)=A^n+c\) with \(f\in\mathbb Z[T]\) of degree \(d\) then has, after the same sign normalization,
\[
 f(T)=a(T+\tau)^d+c/B^e,\qquad A^n=B^ea(Y+\tau)^d,\qquad
 \tau=\frac{[T^{d-1}]f}{da}.
 \tag{10}
\]
For every prime \(p\mid B\) with \(p\nmid cd\), the exact coefficient argument of Section 3 (using \(r=d\) and \(G(T)=T+\tau\)) consequently gives
\[
 v_p(a)\ge e(d-1)v_p(B).
 \tag{11}
\]
That coefficient argument did not require \(d\mid e\); here \(v_\ell(a)+e v_\ell(B)\equiv n v_\ell(A)\bmod d\) also follows from the exact power equality. In particular for prime square owners \(p=B>n\) one has \(p\nmid d\) eventually and \(p^{2(d-1)}\mid a\) (apart from the fixed primes of \(c\)). Even at growing degrees, any cofactor menu whose permitted height lies below \(p^{2(d-1)}\) is excluded in the stated owner-height range. This includes, for example, polynomially bounded coefficient menus of fixed polynomial exponent and all sufficiently large degrees in (9) on polynomial-height owners above \(n\).

**Uniform approximation.** Write \(n=dm+u\), \(0\le u<d\). The elementary bound \(|f(Y)|\le(d+1)H(1+|Y|)^d\) first gives \(\log|Y|\ge(n\log A-o(n))/d\), and since \(d=n^{o(1)}\) this is much greater than \(\log H\). Sign-normalize to \(Y>0,a>0\); then
\[
 f(Y)=aY^d(1+O(H/Y)),\qquad \log Y\sim n\log A/d
\]
uniformly. The Taylor argument from Section 1 with exponent \(1/d\) is uniform in \(d\): on \(|z|\le1/(4H)\), the polynomial \(1+\sum_{j=1}^d(a_{d-j}/a)z^j\) differs from one by less than \(1/2\), and the analytic \(d\)-th root branch of value one has bounded modulus independent of \(d\). Its first-order Taylor remainder therefore yields
\[
 (f(Y)/a)^{1/d}=Y+\tau+O(H^2/Y).
\]
Set \(x=(Y+\tau)/A^m\) and \(\alpha=(A^u/(aB^e))^{1/d}\). Then \(0<x\ll_A1\), \(0<\alpha\le A\), and
\[
 |x-\alpha|\ll_A A^{-2n/d}H^{2+1/d}B^{e/d},\quad
 Q=\operatorname{den}(x)\le da A^{n/d},\quad Q_{\rm out}\le da.
 \tag{12}
\]
Here \(Y^{-1}\ll A^{-n/d}H^{1/d}B^{e/d}\) uniformly, \(A^{-m}\ll_A A^{-n/d}\), and the fixed shift contributes only \(O_{A,c}(A^{-n})\), absorbed in (12) since \(d\ge2\).

If \(\alpha\) is rational, its denominator is bounded by \(aB^e\). In case of inequality, rational spacing implies \(|x-\alpha|Q aB^e\ge1\), whereas (12) bounds the logarithm of that product above by
\[
 -n\log A/d+O_e(\log H+\log B+\log d+1)=-(1+o(1))n\log A/d.
\]
So rational \(\alpha\) forces equality.

If \(\alpha\) is irrational, use the polynomial \(aB^e T^d-A^u\). At rational \(x\) this polynomial is nonzero and its absolute value is at least \(Q^{-d}\). Its derivative between \(x\) and \(\alpha\) is bounded by \(\exp(O_{A,e}(\log H+\log B+d+\log d))\). Together with (12), this gives
\[
 d\log Q\ge 2n\log A/d-O_{A,e}(\log H+\log B+d+\log d),
\]
so \(\log Q\ge n\log A/d^2\) eventually, uniformly in (9). A primitive irreducible factor containing \(\alpha\) has degree \(2\le j\le d\) and coefficient sum \(L\) with \(\log L=O_{A,e}(d+\log H+\log B)\), by the factor-height bound.

**Checking the quantitative hypothesis.** Take \(t=1\) in (8). Its exact stated constant is
\[
 C(j,1)=2^{9\cdot 2^{64}\cdot2^4(\lfloor \log_2(2j)\rfloor+2)^3}.
\]
Hence \(\log C(j,1)\ll (\log(2d))^3\), uniformly for \(2\le j\le d\), with a finite absolute implied constant. Choose \(\gamma_\theta\) sufficiently small that in (9) we have \(C(j,1)\le n^{(1-\theta)/2}\) for all sufficiently large \(n\). Then
\[
 C(j,1)\left(1+\log L+\sum_{\ell\in S}\log\ell\right)
 \ll n^{(1+\theta)/2}\ll n/d^2.
\]
So the checked inequality applies at \(y=Q\). On the other hand \(Q_{\rm out}/Q\) bounds the product of finite norms, and (12) gives
\[
 \log\left(|x-\alpha|\prod_{\ell\in S}|P|_\ell|Q|_\ell\cdot Q^{5/2}\right)
 \le -\frac{n\log A}{2d}+O_{A,e}(\log H+\log B+\log d+1)\to-\infty.
\]
This contradicts (8). Irrational \(\alpha\) is therefore impossible.

Only \(x=\alpha\) survives, giving the second identity in (10). Subtracting from the original equation makes the residual polynomial \(R(T)=f(T)-a(T+\tau)^d\) take value \(c/B^e\). Its degree is at most \(d-2\); its rational coefficients have common denominator dividing \((da)^d\), and their absolute values are at most \(H+H(1+H)^d\) times a fixed constant. The logarithms of these bounds are \(O(d(\log H+\log d))\), which is \(o(\log Y)\), since \(d^2(n^\theta+\log d)=o(n)\). A nonconstant residual has a nonzero leading coefficient of magnitude at least \((da)^{-d}\); all lower terms have combined absolute value at most \(d\) times the coefficient bound times \(Y^{\deg R-1}\). As \(Y\) dominates the product of these bounds exponentially, the lower terms are negligible and \(|R(Y)|\ge Y/(2(da)^d)\to\infty\). This contradicts \(|c/B^e|\le|c|\). Thus \(R\equiv c/B^e\) and (10)–(11) are proved.

**Actual full-height variants using the named abc inputs.** With fixed \(d\) the same proof works under the weaker condition \(\log H+\log B=o(n)\): all preceding error margins hold, and the constant in (8) is then fixed. The named checked classical abc estimate makes \(\log B=o(n)\) automatically whenever \(B^e\mid A^n+c\), \(e\ge2\), by the radical deficit. Hence for each fixed degree \(d\ge2\), without \(d\mid e\), all actual owner heights obey (10)–(11) whenever \(\log H=o(n)\), using the two specifically named inputs.

For an explicit slowly growing full-height degree range, the [checked effective abc owner bound used here](plus-three-dyadic-early-hit-mass.md) gives \(\log B\ll_{A,c,e} n/\log_3 n\) for genuine owners (since \(B^e/\operatorname{rad}(B)\ge B^{e-1}\)); all iterated logs are truncated below by one. If \(H\) is polynomially bounded in \(n\), the proof above works uniformly for \(2\le d\le\exp(\gamma(\log_4 n)^{1/3})\), with sufficiently small fixed \(\gamma>0\). Indeed \(d=(\log_3 n)^{o(1)}\), the error margins hold as \(d\log B=o(n)\), and the effective Ridout constant is at most \((\log_3 n)^{1/2}\). The polynomial height term in its threshold is \(O(n/\log_3 n)\); the product is \(O(n/\sqrt{\log_3 n})=o(n/d^2)\) as required. This last variant uses the effective abc bound rather than merely classical abc.

All these results concern specified low-height polynomial cofactor representations. In particular the broader degree range does not establish that arbitrary integer cofactors have such a representation, and the existence of unrestricted isolated prime-square divisors is not excluded.

## 6. Elementary square-class-aligned degree growth

There is a substantially wider growing-degree range in the rational-target branch, with **no Ridout, abc, or other Diophantine theorem required**.

Fix \(A>1,c\ne0,r\ge2,e\ge r\), with \(r\mid e\), as integers. There exists a constant \(\gamma>0\) depending only on this fixed data, such that the exact classification (2)–(3) holds for all sufficiently late actual solutions \(B^e f(Y)=A^n+c\) with
\[
 r\mid d,\quad d\ge r,\quad H=2+\|f\|_\infty,\qquad
 B\le A^{n/(8ed)},\qquad d^2\log H\le \gamma n\log A,
 \tag{13}
\]
provided the normalized positive leading coefficient \(a\) lies in the rational \(r\)-power class of \(A^n\). Here \(d\) may grow, and the height condition includes fixed-height polynomials of degrees up to a sufficiently small constant times \(\sqrt n\). For height bounded by a fixed power of \(n\) it includes degrees up to a sufficiently small constant times \(\sqrt{n/\log n}\).

**Uniform asymptotics and denominators.** Write \(d=rk,\ n=rm+u,\ 0\le u<r\). The normalization and lower bound for \(Y\) as in Section 1 still hold uniformly: (13) implies \(d=O(\sqrt n)\), and
\[
 \log |Y|\ge \frac{3n\log A}{4d}
\]
for all large \(n\) after choosing \(\gamma\) small. Indeed bound \(|f(Y)|\le(d+1)H(1+|Y|)^d\) below by \((A^n+c)/B^e\), use \(e\log B\le n\log A/(8d)\) and \(\log H\le\gamma n\log A/d^2\), and absorb the negligible \(\log(d+1)\) and the conversion from \(1+|Y|\) to \(|Y|\). In particular \(\log Y\) can be made a sufficiently large constant multiple of \(d\log H\), and the leading term dominates after sign normalization.

Define \(G\) as in (4) but allow \(k\) to vary. The branch of \(F(z)^{1/r}\) on \(|z|\le1/(4H)\) is uniformly bounded in \(d\), since \(|F(z)-1|\le H|z|/(1-|z|)<1/2\). Cauchy's estimate gives coefficients \(\ll_r(4H)^j\) and
\[
 (f(Y)/a)^{1/r}=G(Y)+O_r((4H)^{k+1}/Y)
 \tag{14}
\]
uniformly after \(Y\gg H\).

A sharper common-denominator bound than the factorial bound in Section 1 is helpful. For primes \(q\nmid r\), every \(\binom{1/r}{j}\) is \(q\)-adically integral: approximate \(1/r\in\mathbb Z_q\) by nonnegative integers tending to it \(q\)-adically and use continuity of the fixed binomial polynomial. For \(q\mid r\), the formula with numerator \(\prod_{i=0}^{j-1}(1-ir)\) gives negative valuation at most \(jv_q(r)+v_q(j!)\). Thus a common denominator for all the coefficients of \(G\) divides
\[
 D_0=a^k r^k\prod_{q\mid r}q^{v_q(k!)}
     \le (C_r a)^k,
\]
using \(v_q(k!)\le k/(q-1)\). The rational root expansion therefore has coefficient and denominator logarithmic heights \(O_r(d\log H)\), with no extra factor \(\log d\).

**Rational spacing.** The alignment assumption allows \(a=a_0b^r\), \(b\in\mathbb Z_{>0}\), where \(a_0\) is the canonical \(r\)-free kernel of \(A^u\). Consequently \(\alpha=(A^u/a_0)^{1/r}\) is a positive integer. Put \(x=B^{e/r}bG(Y)/A^m\), with reduced denominator \(Q\le D_0 A^m\). By (14) and the original equation,
\[
 Q|x-\alpha|
 \ll D_0\left(B^{e/r}b(4H)^{k+1}/Y+A^{-(r-1)n/r}\right).
\]
The logarithm of the first summand on the right is at most
\[
 O_r(d\log H)+\frac e r\log B-\log Y
 \le O_r(\gamma n\log A/d)+\frac{n\log A}{8rd}
                 -\frac{3n\log A}{4d},
\]
which tends to minus infinity for sufficiently small fixed \(\gamma\). The second summand similarly tends to zero because \(\log D_0=O_r(\gamma n\log A/d)\). Thus \(Q|x-\alpha|<1\) eventually, so \(x=\alpha\) exactly by integer-versus-rational spacing.

This gives \(A^n=B^e aG(Y)^r\) and evaluates the residual \(f(T)-aG(T)^r\) at \(Y\) to \(c/B^e\). Its coefficient and common-denominator logarithmic heights are \(O_r(d\log H+\log d)=O_r(d\log H)\) by the preceding bounds on \(G\); the extra logarithm from summing coefficients of a fixed \(r\)-fold product is harmless. For sufficiently small \(\gamma\), the lower bound on \(\log Y\) exceeds the logarithm of the product of the degree, coefficient bound and denominator by a quantity tending to infinity. Thus any nonconstant residual is dominated by its leading coefficient at \(Y\), and its magnitude would tend to infinity. The residual must be constant, giving (2). The local valuation argument in Section 3 is unchanged, proving (3).

For example for fixed \(A=2,c=3\), choose \(r=e=2\). At even exponents \(n\), the alignment simply requires a square leading coefficient (at odd exponents it requires twice a square). Fix any \(M>1\), \(0<\zeta<2\). At all sufficiently large \(n\), every actual prime-square owner \(n<p\le n^M\) is excluded from all such aligned even-degree polynomial cofactor menus of coefficient height \(H\le n^{2-\zeta}\) and degree at most \(\gamma'\sqrt{n/\log n}\), for sufficiently small fixed \(\gamma'>0\). Indeed (13) holds and the leading coefficient must be divisible by \(p^2\), which the height forbids. This conclusion is elementary but requires the stated leading-class, degree and height restrictions on the actual cofactor. It neither covers arbitrary leading coefficients nor excludes an unrestricted square divisor.
