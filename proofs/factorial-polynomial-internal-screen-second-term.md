# Internal square factors of polynomially shifted factorials: an exact second term

AI-assisted proof note, 22 December 2026. The shift here is a fixed polynomial evaluated at the row. Only prime bases at most the row are screened. This does not establish squarefree infinitude for any fixed ordinary shift in Erdős #1102, and does not count arbitrary exterior owners.

Let \(F\in\mathbb Z[T]\setminus\{0\}\) have distinct roots, all in \(\frac12\mathbb Z\). For \(\sigma=\pm1\) define
\[
 I_\sigma(X)=\#\{1\le n\le X:\ p^2\nmid n!+\sigma F(n)\text{ for every prime }p\le n\}.
\]
Empty root menus are allowed. Put
\[
 \rho_F(q)=\#\{a\bmod q^2:q^2\mid F(a)\},\qquad
 \delta_F=\prod_q (1-\rho_F(q)/q^2).
\]
There are two exact finite menus of extra late-row obstructions.

* **Integer menu.** Take every integer root \(d\ge0\) for which \(|F'(d)|=d!\). The extra owner \(p\) occurs at \(n=p+d\), on exactly the sign \(\sigma\) satisfying \(\sigma F'(d)=d!\). Let
\[
 A_d=\prod_q \left(1-\frac{\#\{a\bmod q^2:q\nmid a,\ q^2\mid F(a+d)\}}{\varphi(q^2)}\right).
\]
* **Half-integer menu.** For an odd \(b\) with \(F(b/2)=0\), write \(F(T)=(2T-b)G_b(T)\) with \(G_b\in\mathbb Z[T]\) (the divisor is primitive). Put \(t=(b+1)/2\) and define \(D_0=1\), \(D_{j+1}/D_j=j+1/2\) for all integer \(j\). Take \(b\) in the menu exactly when \(C_b=3G_b(b/2)/D_t\) is \(1\) or \(-1\). Necessarily \(b\ge3\): for \(t\le1\) the 3-adic valuation of \(D_t\) is nonpositive, whereas \(3G_b(b/2)\) has positive 3-adic valuation. For this menu the extra owner \(p\) occurs at \(n=(3p+b)/2\), only when \(p\equiv3\pmod4\), and for exactly one sign, determined by \(((p-1)/2)!\equiv\sigma C_b\bmod p\). Define
\[
 \begin{aligned}
 B_b={}&\frac14\#\{a\bmod 8:\ a\equiv3\bmod4,\ 4\nmid F((3a+b)/2)\}\\
 &\ \cdot\prod_{q\ \mathrm{odd}}\left(1-\frac{\#\{a\bmod q^2:q\nmid a,\ q^2\mid F((3a+b)/2)\}}{\varphi(q^2)}\right),
 \end{aligned}
\]
with division by 2 understood in the residue ring at odd \(q\).

Then unconditionally
\[
 \boxed{\displaystyle
 I_+(X)+I_-(X)=2\delta_F X
 -\left(\sum_d A_d+\frac23\sum_b B_b\right)\frac{X}{\log X}
 +o_F(X/\log X).}
\]
If the half-integer menu is empty, each sign separately satisfies
\[
 I_\sigma(X)=\delta_F X-\sum_{\substack{d\ge0,\ F(d)=0\\ \sigma F'(d)=d!}}A_d\,\frac{X}{\log X}
 +o_F(X/\log X).
\]

## Local proof: all internal primes accounted for

Factor \(F\) as an integer constant times primitive pairwise nonproportional linear factors \(T-d\) and \(2T-b\). Omit finitely many \(n\) at the outset. For every \(p\le n/2\), \(p^2\mid n!\), and the same square test on \(F(n)\) is exact. For \(n/2<p\le n\), \(v_p(n!)=1\). Here \(p\) is large, so it divides neither the constant nor any pairwise resultant of the factors. It can divide at most one factor, and each nonzero factor is \(O_F(n)<p^2\). Thus \(p^2\nmid F(n)\), and to own a square of the shifted factorial \(p\) has to divide one specific factor.

Writing \(n=p+u\) with \(0\le u<p\), Wilson gives \(n!/p\equiv-u!\pmod p\). For an integer root \(d\) and \(p\mid n-d\), large \(p\) forces \(n=p+d\) if \(d\ge0\), and \(n=2p-e\) if \(d=-e<0\). In the first case \(F(n)/p\equiv F'(d)\pmod p\), so the necessary and sufficient late condition is the integer identity \(\sigma F'(d)=d!\). In the reflected case
\[
 (p-e)!\equiv (-1)^e/(e-1)!\pmod p,\qquad
 F(2p-e)/p\equiv2F'(-e)\pmod p.
\]
For late rows a square would give the integer identity \(2\sigma(e-1)! F'(-e)=(-1)^e\), impossible by parity.

For a half-integer root \(b/2\), \(p\mid2n-b\) forces \(2n-b=3p\) because its multiple is odd and the only possibilities in the range for large \(p\) are 2, 3 and 4. Now \(u=(p-1)/2+t\). Set \(M_p=((p-1)/2)!\bmod p\); direct products, or division for negative \(t\), give \(u!\equiv D_t M_p\pmod p\). Also \(F(n)/p\equiv3G_b(b/2)\pmod p\). Consequently a square occurs iff \(M_p=\sigma C_b\bmod p\). Wilson's reflection gives \(M_p^2=(-1)^{(p+1)/2}\bmod p\). For \(p\equiv1\bmod4\) the square of the fixed rational \(C_b\) can equal \(-1\) modulo only finitely many primes. For \(p\equiv3\bmod4\) it can equal \(1\) modulo only finitely many primes unless \(C_b=\pm1\). In the latter case \(M_p\) is one of the two signs and exactly one of the two shifted factorials has the extra square at \(p\). No distribution assumption about \(M_p\) has been used.

## Counting the screened rows

First count rows with squarefree \(|F(n)|\), excluding its finitely many zeros. Away from the finite set of primes dividing a coefficient or pairwise resultant, a bad prime \(q\) requires \(q^2\) to divide exactly one linear factor and hence lies at \(q\ll_F \sqrt X\). For each such \(q\) there are at most \(\deg F\) residue classes. Use CRT for \(q\le Y=\tfrac14\log X\); its joint modulus is \(\exp(2\sum_{q\le Y}\log q)=X^{1/2+o(1)}\). The large-prime tail has size
\[
 O_F\left(X\sum_{q>Y}q^{-2}+\sqrt X\right)=O_F(X/(Y\log Y)+\sqrt X).
\]
The same prime-sum bound controls the difference between the finite and infinite products, so the initial count is \(\delta_F X+o_F(X/\log X)\). This remains true if a local factor vanishes.

For each integer ray let \(n=p+d\), and retain only \(|F(n)|\) squarefree. Counting \(p\le X-d\) after any fixed finite set of square tests gives its unit-class density by the prime number theorem in fixed arithmetic progressions. For the half ray do the same, restricting \(p\equiv3\bmod4\) and \(p\le (2X-b)/3\). Its combined condition at 2 is checked modulo 8 as above. In both cases we can pass to the infinite product: for \(Y<q\le X^{1/4}\), omitting a finite set of bad primes and nonunit classes (the latter would force \(p=q\)), each ray has \(O_F(1)\) square-test residue classes. [Montgomery and Vaughan's Brun–Titchmarsh bound](https://www.cambridge.org/core/journals/mathematika/article/abs/large-sieve/2B0269C6D6662EED351C6C06AA8D62ED) shows that their total tail is
\[
 O_F\left(\frac{X}{\log X}\sum_{q>Y}\frac{1}{\varphi(q^2)}\right)
\]
for those nonunit classes omitted. They do not produce hits for the large good primes: the candidate linear factor on that class is an exact nonzero fixed multiple of \(p\) when \(p=q\), so is not divisible by \(q^2\) once \(q\) exceeds that multiplier. More explicitly, as a function of \(p\), each factor is affine, after clearing the fixed denominator 2; if its root modulo \(q^2\) is nonunit for a large \(q\) then the constant term must be zero, and its value at \(p=q\) has valuation one. For \(q>X^{1/4}\) we may drop primality and bound all tail hits by \(O_F(X^{3/4}+\sqrt X)\). Let \(X\to\infty\) and then \(Y\to\infty\). The resulting counts are \((A_d+o(1))X/\log X\) and \((\frac23 B_b+o(1))X/\log X\).

Distinct rays have intersection \(o_F(X/\log X)\) even before squarefreeness or sign tests. In terms of the first ray's prime \(p\), the other prime is a fixed rational affine function of \(p\) with nonzero constant term, by distinct roots. For each sufficiently large fixed auxiliary prime \(q\), that other prime must avoid zero modulo \(q\), forbidding one nonzero class of \(p\) modulo \(q\), apart from the single possibility that it equals \(q\). By the fixed-modulus prime number theorem the upper relative density is at most \(\prod_{q\le Y}^{*}(1-1/(q-1))\), excluding finitely many primes denoted by the star. The product tends to zero as \(Y\to\infty\). There are only finitely many rays. Subtract their losses from the ordinary squarefree baseline, using the single assigned sign for every hit.

## Example exhibiting both types

Take \(F(T)=(2T-3)(T-1)(T-2)\). The only integer ray is \(d=1\), on the plus sign. Here the ordinary squarefree density and integer loss are
\[
 \delta_F=\frac12\prod_{q>2}(1-3/q^2),\qquad
 A_1=\frac12\prod_{q>2}\left(1-\frac{2}{q(q-1)}\right).
\]
For \(b=3\), \(D_2=3/4\) and \(G_3(3/2)=-1/4\), hence \(C_3=-1\). On the ray \(n=3(p+1)/2\) the value \(F(n)\) is \(3p(3p+1)(3p-1)/4\), and its squarefree condition at 2 within \(p\equiv3\bmod4\) requires \(p\equiv7\bmod8\). The condition at 3 is automatic for \(p>3\); for each \(q\ge5\) there are exactly two excluded unit classes. Thus
\[
 B_3=\frac14\prod_{q\ge5}\left(1-\frac{2}{q(q-1)}\right).
\]
An exact modular scan of both signs for \(11\le p\le n\le8000\) and \(n<2p\) found 1,359 square contacts, all matching these two ray tests. The scan is a check, not part of the proof.

## Higher depth: exact second term for uniform multiplicity

Fix \(k\ge1\), \(r=k+1\). Now let \(F\) be a nonzero integer constant times a product of the same primitive linear factors as above, each to multiplicity **exactly \(k\)**. Replace squarefree by \(r\)-free, replace every prime-square screen by its \(r\)-th-power screen, and define \(\delta_{F,r}\) using residues modulo \(q^r\). For \(p\le n/r\) the test is again exactly the one on \(F(n)\). For \(p>n/r\), eventually \(v_p(F(n))\) is either \(0\) or \(k\): at most one linear factor is divisible by \(p\) and none is divisible by \(p^2\). If \(p\le n\), the factorial has valuation \(\lfloor n/p\rfloor\). A new cancellation can occur only for \(\lfloor n/p\rfloor=k\) when that valuation agrees with \(v_p(F(n))\). On this belt
\[
 n!/p^k\equiv(-1)^k k!\,(n-kp)!\pmod p .
\]
This follows by separating the factors \(p,2p,\ldots,kp\) and applying Wilson to the \(k\) full blocks of units.

For an integer root \(d\), write \(F(T)=(T-d)^kG_d(T)\). A nonnegative root gives a ray \(n=kp+d\) on precisely the sign satisfying
\[
 \sigma k^kG_d(d)=(-1)^{k+1}k!d!.
 \tag{1}
\]
A negative root \(d=-e\) gives \(n=(k+1)p-e\); a cancellation would require the integer equality
\[
 \sigma(k+1)^k(e-1)!G_d(d)=(-1)^{k+e+1}k!.
\]
Its left side is a nonzero multiple of \((k+1)^k>k!\), impossible. For a half root \(b/2\), write \(M=2k+1\) and \(F(T)=(2T-b)^kG_b(T)\). Only the ray \(n=(Mp+b)/2\) can hit. The same half-factorial test holds with the replaced constant
\[
 C_b=\frac{(-1)^{k+1}M^k G_b(b/2)}{k!D_t}.
 \tag{2}
\]
Thus it has a single assigned sign for \(p\equiv3\bmod4\) when \(C_b=\pm1\), and no late contacts otherwise.

With \(I_\sigma^{(r)}\) denoting the new counts, the formula becomes
\[
 I_+^{(r)}(X)+I_-^{(r)}(X)=2\delta_{F,r}X
 -\left(\frac1k\sum_d A_{d,r}+\frac{2}{2k+1}\sum_b B_{b,r}\right)\frac{X}{\log X}
 +o_{F,r}(X/\log X).
\]
The integer menu is given by (1) for either sign. \(A_{d,r}\) uses \(F(ka+d)\) in its Euler product with the \(q^r\) tests. For \(B_{b,r}\) use \(F((Ma+b)/2)\) and the \(q^r\) tests, with the combined prime condition at 2 counted among the units modulo \(2^{r+1}\). The half menu is given by (2). If this menu is empty or all its constants vanish, the two separate sign formulas follow by counting only the integer rays with their specified signs. The same proof applies because outside the finite set of primes dividing constants, slopes or pairwise resultants, a \(q^r\) test is still exactly a \(q^2\) test on a linear factor. For the baseline CRT choose \(Y=\frac{1}{2r}\log X\). For the ray tail use the mod-\(q^2\) classes outside those finite primes. In an affine pair intersection argument, discard also the fixed primes dividing the new slopes.

### Which depths can have a nonzero logarithmic correction?

**Integer rays require \(k=1\) or a prime \(k\); half-integer rays require \(2k+1\) prime.** For the integer ray, if \(q\mid k\) then, for \(p\ne q\), \(n-d=kp\) has exactly the fixed valuation \(v_q(k)\). An \(r\)-free value of \(F(n)\) requires \(v_q(k)=1\) and \(G_d(d)\) a \(q\)-adic unit, since \(n\equiv d\bmod q\). Equation (1) then forces \(v_q(k!d!)=k\) at every \(q\mid k\). If \(q<s\) are distinct prime divisors, \(v_q(k!)>v_s(k!)\) because \(k/q>k/s\) are distinct integers and the other Legendre terms are ordered as well. Also \(v_q(d!)\ge v_s(d!)\). Both equalities cannot hold. So a square factor of \(k\) or two distinct factors of \(k\) kills the correction.

For the half ray, if \(q\mid M\), the identical logic on \(2n-b=Mp\), with \(q\) odd, requires \(v_q(M)=1\), \(G_b(b/2)\) a \(q\)-adic unit and \(v_q(k!D_t)=k\). If \(t\le0\) then \(v_q(D_t)\le0\) and \(v_q(k!)<k\). Otherwise \(v_q(D_t)\) counts odd multiples of powers of \(q\) in \(1,3,\ldots,2t-1\). These counts decrease weakly with odd \(q\). For \(q<s\) dividing \(M\), \(\lfloor k/q\rfloor=(M/q-1)/2>(M/s-1)/2=\lfloor k/s\rfloor\), so \(v_q(k!)>v_s(k!)\). Again the two equalities cannot hold. These restrictions concern nonzero losses relative to \(r\)-free polynomial values: a formal cancellation on an already bad row need not be absent. In particular, at every composite \(k>1\) with \(2k+1\) composite, each sign individually has screened count \(\delta_{F,r}X+o_{F,r}(X/\log X)\).

Every prime \(k\ge2\) does admit a positive **integer-ray** correction. Take \(d=k(k-1)\) and \(H=k!d!/k^k\), a positive integer coprime to \(k\) because \(v_k(k!)=1\) and \(v_k(d!)=k-1\). Write \(H=A B^k\) with \(A\) \(k\)-free and \(B\ge1\), and set
\[
 F(T)=A(T-d)^k(T-d+B)^k.
\]
Then (1) holds for one sign. On \(n=kp+d\), the local test at \(q=k\) passes for \(p\ne k\) since \(AB\) is a unit there. For \(q\nmid k\) the first linear factor is a unit on prime input, and if \(q\mid A\) the test forbids at most one unit class modulo \(q\) from the second factor; otherwise at most one unit class modulo \(q^2\). At 2 for odd \(k\), \(B\) is even since \(v_2(d!)\ge k\), so neither factor is even for odd prime input. All local factors are positive and their defects are summable, giving a positive correction. The case \(k=1\) follows already from \(F(T)=T\).

A simple cubic-depth example is \(F(T)=(T-2)^2\). Its only ray is \(n=2p+2\) on the minus sign. For all late rows the baseline is squarefreeness of \(n-2\), and every odd prime on the ray gives \(n-2=2p\) squarefree. With \(Q(Y)\) the count of positive squarefree integers up to \(Y\), the two exact counts up to \(O(1)\) are
\[
 I_+^{(3)}(X)=Q(X-2)+O(1),\quad
 I_-^{(3)}(X)=Q(X-2)-\pi((X-2)/2)+O(1).
\]
This is an internal cube-divisor example, not a count of all cubefree values.

### At most one contributing ray of each kind at depth at least three

For fixed \(F\) and \(k\ge2\), at most one integer ray and at most one half-integer ray have a positive loss coefficient, counting both signs together. The reason is that the quotients of the nonzero values of \(G_d(d)\) at distinct integer roots, or of \(G_b(b/2)\) at distinct half roots, have absolute value a rational \(k\)-th power: the fixed content cancels and all other factors have exponent \(k\).

Here is an elementary product observation for both parts. If \(h\ge2\) consecutive terms of a progression of step 1, or of step 2 with all terms odd, are all greater than \(h^2\), some prime \(q>h\) divides their product. Otherwise, for each prime \(q\le h\) occurring, delete one term of maximal \(q\)-valuation. Among the original indices with valuation at least \(j\), all lie in a single class modulo \(q^j\), so after the chosen deletion at most \(\lfloor(h-1)/q^j\rfloor\) such indices remain. Thus the remaining product divides \((h-1)!\). At most \(\pi(h)\le\lceil h/2\rceil\) deletions were made, so the remaining product exceeds \(h^{2(h-\pi(h))}\ge h^{h-1}>(h-1)!\), a contradiction. Such a prime \(q>h\) occurs in just one of the terms.

For integer rays with positive constant the preceding result forces \(k\) prime and \(v_k(d!)=k-1\), so \(k(k-1)\le d<k^2\). Two roots \(d<e\) would force the product \((d+1)\cdots e\) to be a \(k\)-th power by (1). For \(k\ge5\), if the gap is one the term is between \(1\) and \(2^k\); otherwise the product observation supplies a prime occurring in only one term, again smaller than \(2^k\), a contradiction. For \(k=2\) the two possible roots \(2,3\) give a nonsquare ratio. For \(k=3\) the only remaining candidate is \(d=7,e=8\). But then \(v_2(k!d!)=5\), so if \(F=a\prod L_i^k\), (1) forces \(v_2(a)\equiv2\bmod3\). At every integer row one of the two factors \(T-7,T-8\) is even. Hence every value is divisible by \(2^4\), contradicting a positive constant.

For half roots with positive constant set \(M=2k+1\), which must be prime. The condition \(v_M(D_t)=k\) gives
\[
 2k^2=\frac{M(M-2)+1}{2}\le t\le\frac{M^2-1}{2}=2k(k+1),
\]
because the next odd multiple of \(M\) is \(M^2\) and adds two to the valuation. If \(t<u\) both occur, (2) shows \(D_u/D_t\) is a rational \(k\)-th power in absolute value. Its 2-adic valuation is \(-(u-t)\), so the gap \(h\) is \(k\) or \(2k\). Its odd numerator is a progression of length \(h\) with every term greater than \(4k^2\ge h^2\) and smaller than \(M^2\). The product observation gives a prime \(q>h\) in only one term. For \(k\ge3\), its \(k\)-th power is at least \((k+1)^k>M^2\), impossible. At \(k=2\), every possible block of length 2 or 4 in \(17,19,21,23\) contains one of its displayed primes, each appearing to the first power.

A positive half-integer ray also requires at least \(2k\) distinct integer roots of \(F\). More precisely, if \(F\) has \(j\) half-integer roots (including this root), it needs at least \(2k+j-1\) integer roots. At \(b/2\) each other half-root factor is a nonzero even integer, while each integer-root factor has valuation \(-1\) at 2. In (2), the necessary valuation of \(G_b(b/2)\) is \(v_2(k!)-t\le k-1-2k^2\), since \(M\) is odd and \(v_2(D_t)=-t\). Comparing these two valuations gives the assertion.
