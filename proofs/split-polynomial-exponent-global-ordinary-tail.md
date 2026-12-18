# Full ordinary-prime-power tails on split polynomial exponents

*AI-assisted proof note. The global result is for the dependent targets \(a^{P(n)}\pm1\). A separate large-prime bound applies to small residue wings of independent targets. Neither removes the unrestricted Wieferich tail.*

Let \(a\ge2\) be an integer and let \(P\in\mathbb Z[T]\) be a nonconstant polynomial of degree \(D\) which splits completely over \(\mathbb Q\) into linear factors, possibly repeated, and is eventually positive. Fix \(e\ge2\). An odd \(p\nmid a\) is ordinary if \(v_p(a^{p-1}-1)=1\), and \(d_p=\operatorname{ord}_p(a)\). Then for either sign the natural density of rows avoiding **all ordinary** \(p^e\) divisors of \(a^{P(n)}\pm1\) exists and equals the limit of the finite ordinary-prime screens. This holds also for every finite Boolean combination of such tests (allow different fixed \(a,P,e\)).

The corresponding relative density result on prime parameters holds when the diagonal owner \(p=n\) is omitted. For the plus sign this omission is immaterial for all sufficiently large prime parameters. For the minus sign it is immaterial among ordinary primes unless \(P(1)=0\) and the multiplicity of the root 0 is at least \(e-1\); in that exceptional case the diagonal is an actual \(p^e\) divisor at **every** sufficiently large prime parameter (including the nonordinary ones). One may include any fixed initial prime-power tests, including at 2, in the finite screens.

## 1. Local class bounds and small primes

For an ordinary prime, the order modulo \(p^e\) is \(p^{e-1}d_p\). Any hit implies both
\[
                       p\mid P(n),\qquad d_p\mid 2P(n).
\]
More precisely it requires \(P(n)\equiv b_p\bmod p^{e-1}d_p\), for one residue \(b_p\) if the sign is supported, since membership in the cyclic group gives a unique exponent modulo its order. We use the elementary [interpolation root bound](polynomial-exponent-lifted-order-density.md): for a degree-\(D\) polynomial with leading coefficient \(A\), roots of \(P(y)-b\) modulo \(\ell^u\) lie in at most \(D\) classes modulo \(\ell^{\max(0,\lceil(u-v_\ell(A))/D\rceil)}\). Otherwise interpolation at \(D+1\) separated roots would force the leading coefficient to have greater \(\ell\)-valuation. Combining these local classes, outside a fixed finite set of \(p\), any event is contained in \(O(D^{1+\omega(d_p)})\) classes modulo \(m_p=p^v d'_p\), with \(v\ge1,\ d'_p\mid d_p,\ d'_p\gg_P d_p^{1/D}\).

The integer-proportion upper bounds \(O(D^{1+\omega(d_p)}/m_p)\), and prime-proportion upper bounds \(O(D^{1+\omega(d_p)}/\varphi(m_p))\), are summable over \(p\). Indeed \(d_p\gg_a\log p\), the factor \(p^v\) contributes at least a constant times \(p\) to its totient, and \(D^{\omega(d_p)}\ll_{D,\eta}d_p^\eta\), \(\varphi(d'_p)\gg_\eta(d'_p)^{1-\eta}\) give bounds \(O(1/(p(\log p)^\kappa))\) for some fixed \(\kappa>0\). Chebyshev and partial summation suffice for this final convergence.

Fix a small \(\delta>0\). On a dyadic parameter block \(X<n\le2X\), for \(p\le X^{1-\delta}\), the integer counts have at most \(X^{1-\delta+o(1)}\) total additive errors from replacing the class count by its length-proportional term. For prime rows and \(m_p\le X^{1-\delta/2}\), apply Brun–Titchmarsh on reduced classes, with \(\log(X/m_p)\gg_\delta\log X\); nonreduced classes give at most one prime each. For larger \(m_p\), the trivial interval count, multiplied by at most \(X^{1-\delta+o(1)}\) classes, is \(O(X^{1-\delta/2+o(1)})\). Thus in both sampling modes the tail from any fixed cutoff up to \(X^{1-\delta}\) is bounded by a constant times the summable local tail, plus a vanishing error.

## 2. The full large-prime range by switching to a small multiplier

For all sufficiently large \(p\), \(p\mid P(n)\) implies \(p\mid A_i n+B_i\) for one of the fixed integral primitive linear factors (take \(A_i>0\) and discard their fixed bad primes). Write
\[
         A_i n+B_i=p u,\qquad
         1\le u\ll X^\delta\quad\text{when }p>X^{1-\delta}.
\]
Since \(p\equiv1\bmod d_p\), the second congruence above implies
\[
           d_p\mid R_i(u),\qquad
           R_i(U)=2A_i^D P((U-B_i)/A_i)\in\mathbb Z[U].
\]
There is no inversion of \(A_i\bmod d_p\): substitute \(A_i n=p u-B_i\) into the integral cleared polynomial first. If \(R_i(u)\ne0\), \(p\) divides the nonzero integer \(\prod_{d\mid |R_i(u)|}(a^d-1)\). Its logarithmic size is \(O_a(\sum_{d\mid |R_i(u)|}d)\ll_{a,P,\eta}(1+u)^{D+\eta}\). Thus all nonexceptional \(u\)'s combined yield \(O(X^{(D+1)\delta+o(1)})\) prime/row pairs (a fixed \(i,u,p\) specifies at most one row). Take \(0<\delta<1/(D+1)\). This is power-small even on prime rows. There is no need for a prime cap: the split factors already imply \(p\ll_P X\).

Only finitely many fixed positive \(u\)'s can make \(R_i(u)=0\). Each gives \(O(X/\log X)\) integer rows; on prime rows the two-affine-linear-forms Brun bound gives \(O(X/(\log X)^2)\), unless the forms are proportional. In the proportional case \(B_i=0\); primality and integrality force \(u=A_i\) or at most finitely many exceptions. This is exactly \(p=n\), with \(P(0)=P(1)=0\). There \(P(n)\) is divisible by \(n(n-1)\); hence the plus term cannot vanish modulo \(p^2\). For minus and ordinary \(p\), \(p^{e-1}\mid P(p)\) for all sufficiently large primes \(p\) precisely when the multiplicity at 0 is at least \(e-1\); with \(P(1)=0\) the tame order divides \(P(p)\) automatically. When these two divisibilities hold the assertion even follows from Euler's theorem without ordinariness. The diagonal exceptions stated above follow.

Combining the two ranges, the upper tail outside a finite ordinary-prime screen tends to zero as the screen grows. Finite screens are periodic, and on prime rows their densities are computed over reduced classes by Dirichlet's theorem. Taking finite unions of the error events gives the joint Boolean assertion.

## 3. An unrestricted-prime small-residue wing for independent targets

There is also a switch that makes no ordinariness assumption. Fix integers \(a\ge2\), \(c\ne0\) with \(|c|\) multiplicatively independent of \(a\), and a fixed polynomial \(P\) of degree \(D\) (it need not split; finitely many negative values can be read as rational powers). For \(X<n\le2X\), look at prime divisors \(p\ge X^{1-\delta}\) of \(a^{P(n)}+c\) for which \(n\) has a signed residue \(b\) with \(|b|\le X^\alpha<X\) modulo \(p\). Then \(n=pu+b\), \(0<u\ll X^\delta+1\). Reduction modulo \(p-1\) gives the **actual first-power** contact
\[
                         p\mid a^{P(u+b)}+c .
\]
Each of these rational target values is nonzero by independence. The product of their cleared numerators for \(|u+b|\ll X^\delta+X^\alpha\) has logarithmic size \(O((X^\delta+X^\alpha)^{D+1})\). Count incidences \((p,u+b)\) by this product. For a fixed incidence, the integer choices of \(u\) have size \(O(1+\min(X^\delta,X^\alpha))\), since both \(u\) and \(b=(u+b)-u\) lie in their respective bounded intervals. This yields a power bound whenever \((D+1)\max(\delta,\alpha)+\min(\delta,\alpha)<1\).

For a genuine ordinary square witness of \(2^{n^2}+3\), the factor \(1+X^\alpha\) can be removed if the residue wing is expressed as follows. Let \(b_p\) be the least absolute representative of a root of the required lifted exponent class modulo \(p\) under squaring, if that class is a square. If \(b_p\le X^\alpha\) and \(X^\alpha<p/2\), \(n\equiv\pm b_p\bmod p\) gives just two possible residues. More importantly, for a fixed incidence \((p,|u\pm b_p|)\), \(b_p\) is already determined by \(p\), so there are at most four row choices. The argument therefore bounds these genuine square-hit pairs by
\[
             O\!\left(\frac{(X^\delta+X^\alpha)^{3}}{\log X}\right).
\]
When \(p\ge X/(b_0\sqrt{\log X})\) and \(b_p\le b_0\sqrt{\log X}\) with sufficiently small fixed \(b_0>0\), the switched integer \(2^{(u\pm b_p)^2}+3\) is strictly between zero and \(p\), so this wing is entirely empty on large rows. This does not constrain the other wild residues, but unlike an unrestricted moving cutoff it screens the specified lift classes at all prime sizes.


At the quadratic switch the second digit is exact. Write \(n=pu+\sigma b\), \(v=u+\sigma b\), \(w=u(u+2\sigma b)\), and \(q_p(2)=(2^{p-1}-1)/p\bmod p\). Then \(n^2-v^2\equiv(p-1)w\bmod p(p-1)\). An actual square hit gives
\[
                     \frac{2^{v^2}+3}{p}\equiv 3 q_p(2)w\bmod p .
\]
This follows by expanding \(2^{(p-1)w}\) modulo \(p^2\). Since \(q_p(2)\ne0\) at ordinary primes, the compressed factor has valuation **exactly one** unless \(p\mid w\); the reduction cannot usually be treated as another square hit. If \(|w|<p\), the exceptional patterns \(w=0\) are \(u=0\) and \(u=-2\sigma b\), for which an actual square does transfer to the smaller parameter \(v^2=b^2\).

A rational-residue variant works for general \(P\). For an ordinary \(p\) let \(a_p\bmod p\) be the required wild exponent residue for the target \(2^{P(n)}+3\). Consider only rows arising from an integral linear relation
\[
         a n+b=p u,\quad 1\le a\le A,\quad |b|\le B<p/2,\quad p\nmid a,
         \qquad P(-b/a)\equiv a_p\bmod p .
\]
Put \(v=u-b\) and \(P_a(T)=a^D P(T/a)\in\mathbb Z[T]\). Actual contacts imply
\[
                         p\mid 2^{P_a(v)}-(-3)^{a^D},
\]
with rational denominators cleared if the first exponent is negative. For \(p\ge P_0\) let \(V\gg AX/P_0+B+1\). The product over \(a\le A,\ |v|\le V\) has logarithmic size \(O_P(A(A+V)^{D+1})\). For fixed \(p,a,v\), at most \(D\) choices of \(b\) occur, outside a fixed set of primes, because the wild root equation has degree \(D\) and \(2B<p\). Hence the hit count in this rational wing is \(O_P(A(A+V)^{D+1}/\log P_0)\). If the original contact is a square, the compressed digit is
\[
 \frac{2^{P_a(v)}-(-3)^{a^D}}p
      \equiv-(-3)^{a^D}q_p(2)\big(P_a(v)-P_a(-b)\big)\pmod p .
\]
When \(a\mid(p-1)/d_p\), one additionally has the smaller integer \(v/a\) and \(n\equiv v/a\bmod d_p\), so raising by \(a^D\) is unnecessary in the first-depth test. Merely \(a\mid p-1\) ensures integrality but not this preservation of the base-2 order.


For the original fixed shift \(2^n+3\) (take \(P(T)=T\)), the same switch gives a particularly simple two-parameter bound with no multiplicity loss. If \(p\ge X^{1-\delta}\) is an actual prime divisor on \(X<n\le2X\) with \(n=pu+b,\ |b|\le X^\alpha<X\), then \(v=u+b\) is of size \(O(X^\delta+X^\alpha)\), \(p\mid 2^v+3\) as a cleared rational value, and \((p,v)\) alone does not determine \(u\) for arbitrary prime contacts. For an **ordinary square** contact, however, \(b\) is uniquely determined by \(p\) as the centered wild residue, when \(|b|<p/2\); hence each \((p,v)\) gives at most one actual row. The total is
\[
                   O((X^\delta+X^\alpha)^2/\log X).
\]
In particular, among \(p\ge\sqrt X\), the ordinary square contacts in the wing \(|n-up|\le\sqrt X\) occupy \(o(X)\) rows, taking the natural centered choice at the boundary. For a square contact the compressed tame residue has valuation exactly one unless \(p\mid u\), since \(n-v=(p-1)u\). Without any ordinariness assumption, each single fixed positive multiplier \(u\) gives \(O(X/\log X)\) rows for \(|n-pu|\le\sqrt X\) and \(p\gg X\): the pair \((p,v)\) determines the row once \(u\) is fixed. This includes the near-diagonal \(|p-n|\le\sqrt X\) inside the large-\(n\) block. In contrast, for higher-degree \(P\) the wild-root multiplicity can be larger but remains bounded by the degree in the splits above.

For the rational alignment of the preceding paragraph, if \(a\mid p-1\) then \(t=v/a\) is an integer and \(a(P(n)-P(t))\) is divisible by \(p-1\). Thus **raising to \(a\)** suffices in that case, rather than \(a^D\); for the first-depth congruence one can use \(d_p/\gcd(d_p,P(n)-P(t))\), a divisor of \(a\). The unpowered case still needs this quotient to equal 1. The second-digit formula above uses the indicated \(a^D\)-cleared exponent and remains valid independently of this simplification.


For a nonordinary prime, the compression actually preserves the **full square contact**: \(a^{p-1}\equiv1\bmod p^2\), so \(p^2\mid a^{P(v)}+c\) as a rational value with denominator coprime to \(p\). In a block \(X<n\le2X\) with \(p\ge P_0\), \(|b|\le B\), put \(U=X/P_0\). Counting switched square contacts by the cleared numerator product and multiplying by the \(O(\min(U+1,B+1))\) possible choices of \(u\) for each \((p,v)\) gives
\[
 O_{a,c,P}\!\left(\frac{(U+B+1)^{D+1}\min(U+1,B+1)}{\log P_0}\right)
\]
for \(P_0\ge3\) and \(B<X\). In particular, for the linear fixed \(+3\) target, \(U\ll X^\delta,\ B\ll X^\alpha,\ P_0\ge X^{1-\delta}\) gives zero-density hit rows whenever \(2\max(\delta,\alpha)+\min(\delta,\alpha)\le1\), with \(\delta<1\). This treats actual nonordinary squares, but only within the stated residue wing.

## 4. Positive ordinary survival on high dyadic shells

The full ordinary density is positive in many concrete split-polynomial plus cases, without a squarefree seed hypothesis. Suppose \(P\) has an integral 2-adic root, so that \(\nu_2(P(n))\) can be arbitrarily large on nonempty 2-adic progressions; for prime parameters require that the 2-adic root be odd. Fix a nonempty progression modulo a power of 2 on which \(\nu_2(P(n))=s\). On this progression, for \(L=2^{s+1}\) sufficiently large, the limiting proportion of parameters with **any** ordinary square divisor of \(a^{P(n)}+1\) is
\[
                              O_{P,a}(\log L/L).
\]
In particular the complementary limiting proportion tends to 1 across high dyadic shells. This includes prime parameters of \(P(n)=n(n+1)\), using the root \(-1\). The constants in this conditional-relative proportion do not cost the inverse density of the 2-adic progression.

Indeed a supporting odd prime has \(d_p=Ld\) with \(d\) odd and \(p\equiv1\bmod L\). The square condition in that shell reduces to \(p d\mid P(n)\) in the odd coordinates. For a finite screen, the local conditional measures are \(\ll_{P,\gamma}1/(p d^\gamma)\) for some fixed \(\gamma>0\), by the same polynomial congruence argument as before, uniformly in the prescribed 2-adic progression because the relevant moduli \(p d\) are odd (use totients on the prime sample). The full law permits summing these finite upper bounds over all supporting primes. Since \(d_p\gg_a\log p\), the summand is at most a constant times \(p^{-1}\min(1,(L/\log p)^\gamma)\). Up to \(e^L\), Brun–Titchmarsh followed by partial summation gives
\[
                   \sum_{\substack{p\le e^L\\p\equiv1\bmod L}}\frac1p
                         \ll \frac{1+\log L}{\varphi(L)}.
\]
The initial interval \(L<p\le2L\) contains at most one candidate. Beyond \(e^L\), the same estimate integrated against the extra factor \((L/\log p)^\gamma\) gives \(O(1/\varphi(L))\). Since \(L\) is a power of 2, this proves the claimed bound. The prime 2 cannot square-divide the plus target on the high shells: for odd \(a\) an even exponent gives \(a^{P(n)}+1\equiv2\bmod8\), and for even \(a\) the target is odd.

In particular, if base \(a\) has no nonordinary prime of exact order \(2^{s+1}d\) with \(d\) odd at infinitely many of these attainable high \(s\), one of the high progressions gives positive relative density of **fully** squarefree values. This last hypothesis on the nonordinary primes is not presently established here. The unconditional conclusion clears the entire ordinary tail.

## 5. Full tails for nonsplit factors at sufficiently high powers

There is an unconditional extension to nonsplit exponents at high depths. Write \(P=C\prod_i F_i^{m_i}\) with distinct primitive irreducible factors \(F_i\) of degrees \(d_i\) over \(\mathbb Q\). The same integer and prime-parameter ordinary sieve laws hold whenever
\[
e-1\ >\ \max_{i:\,d_i\ge2} m_i(d_i-1)
\]
(the maximum is zero if there are no nonlinear factors). Delete the diagonal on prime parameters before taking the local limit; the diagonal classification in the statement is unchanged.

Outside finitely many primes dividing resultants or contents, a hit from \(F_i\) requires \(p^k\mid F_i(n)\) with \(k=\lceil(e-1)/m_i\rceil\). For \(k>d_i\), \(p\ll X^{d_i/k}\) on \(X<n\le2X\), so §1 already covers it. Linear factors are handled as in §2: the cleared switched polynomial can still be formed when other factors do not split. It remains to treat \(k=d_i\ge2\).

Take \(B=2\). For \(X^{1-\delta}<p\le X/(\log X)^B\), with \(\delta\) small enough that \(k(1-\delta)>1\), each root modulo \(p\) lifts uniquely to a class modulo \(p^k>2X\) outside the fixed discriminant primes. Thus there are \(O(\pi(X/(\log X)^B))=o(X/\log X)\) rows. For the higher range replace \(F_i\) by its negative if necessary to give positive leading coefficient \(A\), and write
\[
F_i(n)=u p^k,\qquad 1\le u\ll(\log X)^{Bk}.
\]
If \(A'\) is the next coefficient, expansion at infinity gives
\[
p=\alpha_u(n+b)+O_{F_i}(X^{-1}),\quad
\alpha_u=(A/u)^{1/k},\qquad b=A'/(kA),
\]
uniformly over these \(u\). For irrational \(\alpha_u\), two solutions with index difference \(h>0\) and prime difference \(j\) satisfy \(|j-\alpha_u h|\ll X^{-1}\), \(j=O_{F_i}(h)\), and \(u j^k-Ah^k\) is a nonzero integer. Factoring the difference of \(k\)-th powers gives \(1\ll_{F_i} u h^{k-1}/X\), so the indices for each \(u\) are spaced by \(\gg_{F_i}(X/u)^{1/(k-1)}\). Summing over these polylogarithmically many \(u\) costs \(o(X/\log X)\). If \(\alpha_u\) is rational, its reduced denominator divides \(u\), so the exact rational difference \(p-\alpha_u(n+b)\) must vanish for large \(X\). Then \(F_i(n)=A(n+b)^k\); the two polynomials are distinct by irreducibility and give at most \(k\) rows per \(u\). This proves that the entire remaining large-prime tail contributes \(o(X/\log X)\) rows, even before restricting to prime parameters. No finiteness theorem for integral points and no abc input is needed.

## 6. Transferring known power-free polynomial tails

One can go below the elementary threshold of §5 by using determinant-method results on polynomial values as inputs. For a nonlinear primitive irreducible factor \(F_i\) of degree \(d_i\), put
\[
K(2)=2,\qquad K(d)=\min(d-1,\lfloor 3d/4\rfloor+1)\quad(d\ge3).
\]
If \(F_i\) is an irreducible binomial \(x^{d_i}+c\), the additional option \(K(d_i)\le \lceil(5d_i+3)/9\rceil\) is available; the smaller bound can also be used for a fixed integral affine pullback of such a binomial, up to nonzero fixed rational scaling. The sieve laws of §5 hold if \(e-1>m_i(K(d_i)-1)\) for every nonlinear factor separately. For instance this gives the all-prime ordinary-cube sieve for squarefree products of linear, irreducible quadratic, and irreducible cubic exponents. It does not give the all-prime ordinary-square sieve for general irreducible quadratic exponents.

Only the **large-prime tail estimates** from the cited work are needed, not its positivity assumptions or asymptotics. Outside the fixed bad primes, write \(p^k\mid F_i(n)\) as in §5. It suffices that \(k\ge K(d_i)\): replace \(k\) by the admissible smaller exponent if needed. For \(k=d-1\), use [Reuss, Lemma 3 and §§3–6](https://arxiv.org/pdf/1307.2802), which together give a power saving for \(X<n\le2X,\ p\ge X^{1-\delta},\ p^{d-1}\mid F_i(n)\) for sufficiently small fixed \(\delta>0\). In the small cofactor boxes use the bound in the proof of Lemma 3; in the remaining boxes take the squarefree divisor variable to be prime. For a nonmonic factor \(F\) with leading coefficient \(A>0\), the monic polynomial \(A^{d-1}F(T/A)\) and the substitution \(T=An\) preserve the required divisibility outside fixed primes.

For \(k>3d/4\), use [Browning's surface bound](https://research-explorer.ista.ac.at/record/233), in the form of [Lapkova–Xiao, Lemma 3.3 and (3.2)](https://arxiv.org/pdf/1801.04481#page=10); [Tomar, §6.3](https://hexagonmath.org/pdf/2612.01221v3#page=20) also gives the precise relevant form. In a dyadic box \(p\asymp X^\eta\), cofactor size \(\asymp X^{d-k\eta}\), the three terms, up to \(X^\epsilon\), are
\[
W^2,\qquad W X^{1-k\eta},\qquad W X^{\eta/d},
\qquad W=X^{\sqrt{\eta(1-k\eta/d)}+o(1)}.
\]
Since \(\eta\in[1-\delta,d/k+o(1)]\), the quadratic under the square root decreases in this range, and its value at \(1-\delta\) is strictly less than \(1/4\) for small fixed \(\delta\). The other two terms also save a power because \(k\ge3\) in the cases using this bound. Bounded cofactors are covered by taking a cofactor box of constant size in the same bound. In the binomial case, [Heath-Brown, Lemma 1](https://arxiv.org/pdf/1103.2028#page=4) gives the requisite power saving at \(k\ge(5d+3)/9\), with its power-sized lower threshold for the prime variable. An affine pullback only restricts the integer arguments to a fixed progression. All these are counts before restricting to prime parameters, so their error is also \(o(X/\log X)\). Linear factors still use §2.

Separately, using the classical abc statement [checked by Sutherland](https://math.mit.edu/~drew/abc/) and the [Granville polynomial radical bound](https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf), one can take \(K(d)=3\) for every degree \(d\ge2\) when this is stronger. Indeed, \(\operatorname{rad}(F_i(n))\gg_{F_i,\epsilon}n^{d_i-1-\epsilon}\), whereas \(p^3\mid F_i(n)\) forces \(\operatorname{rad}(F_i(n))\ll_{F_i}n^{d_i}/p^2\). Thus \(p\ll n^{1/2+\epsilon}\) and §1 applies. The separate abc input is not needed for the determinant-method ranges above. None of these transfers restricts a Wieferich prime by a power of \(p\) in the exponent unless an additional lift hypothesis is available.

## 7. Reciprocal wings and an exact square-depth phase test for \(+3\)

This is a separate structured restriction on actual witnesses \(p^2\mid2^n+3\). Write \(a n=(p-1)u+t\), with \(a\ge1\) and \(u,t\) integers, and let \(w\) be the centered representative of \(u q_p(2)\bmod p\), for \(q_p(2)=(2^{p-1}-1)/p\bmod p\). Raising the witness to \(a\) gives
\[
 2^t(1+pw)\equiv (-3)^a\pmod {p^2}.
\]
For \(t<0\) read this in the localization at \(p\). At \(t\ge1\) the integer on the left minus the right is odd, hence nonzero. In particular
\[
 3^a+2^t(1+p|w|)\ \ge p^2 .
\]
Thus, for example, if \(|w|\le p^\eta\) with \(0\le\eta<1\), one gets a square-depth exclusion at \(a\le(2-\epsilon)\log_3 p,\ 1\le t\le(1-\eta-\epsilon)\log_2 p\). The analogous tame height test at such \(t\) only reaches \(a\) close to \(\log_3 p\), not \(2\log_3 p\).

An exact phase condition does not need the small-\(w\) restriction. For \(t\ge1\), put \(A=((-3)^a-2^t)/p\), an odd integer. There is an odd integer \(h\) with
\[
 2^t w=A+hp,\qquad h\equiv-(-3)^a p^{-2}\pmod {2^t},
 \qquad \left|\frac{w}{p}-\frac{h}{2^t}\right|=\frac{|A|}{2^t p}.
\]
For fixed \(a,p\bmod2^t\) this prescribes one dyadic center modulo 1. In particular whenever \(3^a,2^t\le p^{2-\epsilon}\), even allowing all residue classes gives a union of possible phases of total length \(O(p^{-\epsilon})\). On the reciprocal line \(p=q n-1\) one has \(a=q,u=1,t=2\) and \(h\equiv-1\bmod4\) irrespective of the odd prime. Thus \(q_p(2)\), in its centered representation, is \(-p/4+O(p^{1-\epsilon})\) if \(3^q\le p^{2-\epsilon}\). The small total length is not a distribution estimate for the actual prime phases.

More generally write \(p=q n+r\), \(2\le q\le Q,\ |r|\le R\), so \(a=q,u=1,t=1-r\). The actual witness implies \(p\mid2^{1-r}-(-3)^q\). The cleared numerator is nonzero and has logarithm \(O(q+|r|+1)\), and each \((p,q,r)\) determines at most one \(n\). Multiplying these numerators gives the unconditional incidence bound
\[
 O\!\left(\frac{Q(R+1)(Q+R+1)}{\log P}\right)
\]
for \(p\ge P\). This controls both ordinary and Wieferich owners in the reciprocal wings. For \(X<n\le2X\), \(Q=X^\beta,\ R=X^\alpha,\ \alpha,\beta\ge0,\ \alpha+\beta+\max(\alpha,\beta)\le1,\ \alpha<1\), it is \(o(X)\) since \(p\gg X\). With \(q\ge2\) these wings include wild residues of order \(X\), not just the small centered residues from §3. Unrestricted singleton square witnesses remain outside the bound.

There is a further **torsion reduction on special wings**. Let \(k=2^s\) for \(s\ge1\). Assume \(a n=(p-1)/k+s\) with \(a\ge1\), \(k\mid p-1\), and \(2^{(p-1)/k}\equiv E\bmod p\) with \(E=1\) or \(-1\). Raising a lift of \(E\) to the power \(k\) gives
\[
 2^{(p-1)/k}\equiv E(1+p q_p(2)/k)\pmod {p^2}.
\]
Hence any actual square contact forces \(A=((-3)^a-2^s E)/p\) to be an odd integer and \(q_p(2)\equiv E A\bmod p\). In the range \(3^a+2^s<p^2/2\), this specifies the centered Fermat quotient **exactly**, as the odd integer \(EA\); in particular a prime with even centered quotient cannot be an owner there. The original even reciprocal line \(p=2an-1\) is \(k=2,s=1\): the torsion hypothesis then holds at every odd prime with \(E=(2/p)\). The higher \(k\) assertions require their stated torsion restriction; no distribution of primes satisfying it or of centered Fermat quotient parity is used.

On the same reciprocal line with **odd** \(q\), put \(N=(3^q+4)/p\). If \(3^q\le p^{2-\epsilon}\), the single dyadic center above implies \(4w=-(p+N)\) exactly for all large \(p\). Since \(pN=3^q+4\equiv7\bmod8\), we have \(p+N\equiv0\bmod8\), so the centered \(w=q_p(2)\) is **even**. For odd prime \(q>3\), the same identity couples two independent-base Fermat quotients at distinct primes. Reducing \(pN=3^q+4\) first modulo \(q\) gives \(N=qj-7\). Reducing modulo \(q^2\) gives \(j+7n\equiv-3q_q(3)\bmod q\), hence
\[
 4w\equiv 8+q\bigl(6n+3q_q(3)\bigr)\pmod {q^2}.
\]
This is an exact necessity for an actual square, not just a tame contact. The odd-\(q\) identity also excludes \(w=0\) in this range. In the even-\(q\) range of the preceding torsion reduction (take \(k=2\)), \(w=0\) is excluded because \(A\) is odd. Thus these special reciprocal lines exclude all base-2 Wieferich owners in the stated height ranges, without any assumption about their frequency.

A **second divisor switch** gives a cofactor constraint without assuming any phase distribution. For odd prime \(q>3\), keep \(N=(3^q+4)/p=qj-7\). For every prime \(\ell\mid N\), set \(h=N/\ell\). The integer \(G=3^{h+7}-(-4)^j\) is nonzero, and
\[
 \ell\mid G,\qquad
 G/\ell\equiv (-4)^{j-1}h\bigl(jp+4q_\ell(3)\bigr)\pmod\ell .
\]
Indeed \(qj=\ell h+7\), and expanding \(3^{qj}=3^{h+7}(3^{\ell-1})^h=(-4+p\ell h)^j\) modulo \(\ell^2\) gives both claims. In particular \(N\) cannot be prime when \(N>3^8+4^j\), and any square borne by \(N\) at \(\ell\) also divides \(G\). On the even reciprocal line with \(q=2a\) and \(a>3\) prime, the same argument applies to \(N=(3^a-C)/p=aj-c\), where \(C=-2E,\ c=3-C\). It gives \(G=3^{h+c}-C^j\), \(\ell\mid G\), and \(G/\ell\equiv C^{j-1}h(jp-C q_\ell(3))\bmod\ell\). These constraints are useful when the switched cofactor \(h\) and quotient \(j\) are small; they do not eliminate all large complementary factors.

The phase congruences on the exact reciprocal line \(p=qn-1\) can also be used **in reverse**, without any small-height assumption. If \(q\) is odd, \(\gcd(q,p(p-1))=1\) because \(q\mid p+1\) and \(q<p\); raising units to the \(q\)-th power modulo \(p^2\) is therefore a bijection. Thus the full congruence \(4(1+p q_p(2))\equiv(-3)^q\bmod p^2\) is equivalent to the original square contact. If \(q=2a\) and \(a\) is odd, the half-phase congruence \(2E+pE q_p(2)\equiv(-3)^a\bmod p^2\) is equivalent for the same reason. If \(a\) is even, the \(a\)-th power map has kernel \(\{1,-1\}\), and \(p\equiv3\bmod4\). In that case the half-phase congruence together with the sign test
\[
 (2/p)^n=(-3/p)
\]
is equivalent to the square contact, since the quadratic character distinguishes the two possible signs. Here \((\cdot/p)\) denotes the Legendre symbol.

As a finite cross-check, an exact scan of all primes \(5\le p<500000\) and all divisors \(2\le n\le(p+1)/2\) of \(p+1\) tested 883,646 pairs. The only six first-power hits \((p,n)\) were \((7,2),(11,3),(19,4),(79,10),(919,20),(419491,6766)\); none lifted. One can reproduce the scan by sieving primes and smallest prime factors up to \(500000\), listing divisors of \(p+1\), and computing \(2^n\bmod p\) and then \(2^n\bmod p^2\) by exact modular exponentiation. This does not establish a global absence of hits on the reciprocal line.

## 8. A full sieve for any fixed rational wild phase on polynomial exponents

Fix \(\xi\ne0\) with \(a\) and \(|\xi|\) multiplicatively independent, and a fixed rational phase \(\mu/\nu\), \(\nu>0\). Consider ordinary primes \(p\nmid a\xi\nu\) that are actual divisors of depth \(e\) of \(a^{P(n)}-\xi\) and satisfy
\[
 \xi^{\nu(p-1)}\equiv a^{\mu(p-1)}\pmod {p^e}.
\]
For \(e=2\) this is the exact Fermat-quotient ratio \(\mu/\nu\). If \(F=\nu P-\mu\) splits over \(\mathbb Q\), the full natural ordinary sieve law holds on both integer and prime parameters **for this phase-selected set of primes**. More generally each nonlinear irreducible factor of \(F\) can use the depth thresholds in §§5–6, with the same distinction between established determinant bounds and the additional abc input. There is no diagonal exception in this phase-selected independent-target result.

Indeed combining the phase and actual congruences forces \(p^{e-1}\mid F(n)\) by the lifted order. For small primes the unique actual exponent class modulo \(p^{e-1}d_p\) gives exactly the same finite-screen transfer as in §1. For a nonlinear factor use its large-prime power-divisor estimate as in §5 or §6. For a fixed linear factor \(An+B\) of \(F\), omit its fixed bad primes and write \(An+B=p u\), \(A>0\). On \(p>X^{1-\delta}\) this forces \(u\ll X^\delta\). Clearing denominators before using \(p\equiv1\bmod p-1\) gives
\[
 A^D P(n)\equiv A^D P((u-B)/A)\pmod {p-1}.
\]
Because \(a^{P(n)}\equiv\xi\bmod p\), the prime divides the cleared numerator of \(a^{A^D P((u-B)/A)}-\xi^{A^D}\). Unlike the dependent case this marker is **never zero**, by multiplicative independence, even at a translated zero of \(F\). Its log height is \(O((1+u)^D)\). Sum over \(u\ll X^\delta\) with fixed \(\delta<1/(D+1)\); each \(u,p\) yields at most one row, so the high linear-factor tail is power-small on both samples. This also works for any finite union of fixed rational phase tests. It neither bounds the missing phases nor counts common Wieferich owners.
