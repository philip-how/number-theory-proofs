# Closing most quartic square-divisor apertures near factorials

*AI-assisted proof note.* Fix positive integers \(a,c\), and \(0<\rho<1\), \(0<\delta<\min(1/4,1/(6\rho))\). In a dyad \(X\le n\le2X\), let \(q\) range over primes \(q\asymp X^\delta\), with fixed comparison constants. There are at most \(O_{\epsilon}(X^{\delta\rho+\epsilon})\) exceptional denominators \(q\) such that for **every other** denominator, **every** \(n\) in the dyad, and **every** integer \(0<|r|\le q^\rho\), no \(p\) satisfies
\[
 p^2\mid n!+c,\quad a(n!+c)/p^2\equiv r\bmod p,\quad
 \left|p-(an!/q)^{1/4}\right|\le \min(\eta n^{1/2-\delta},\mu q^2).
\]
The constants \(\eta,\mu>0\) are sufficiently small in terms of fixed parameters. This is a density-one statement in the prime denominator, not a general result on the squarefreeness of \(n!+c\). At \(\delta=1/6\) it applies to every fixed \(\rho<1\) on a window of order \(n^{1/3}\).

## The surviving cubic

The [moving quartic reduction](factorial-moving-quartic-fixed-sign-field.md#prime-denominators-up-to-a-nearly-square-root-power) excludes all quartics with no rational root. Indeed the digit exponent \(\delta\rho<1/4\) here satisfies that argument's bounds. An integer root \(u\) must have \(u^2\mid aq^3c\), so for large prime \(q\) it is \(d\) or \(qd\) with \(d^2\mid ac\). The small \(\mu q^2\) width excludes the fixed \(u=d\) alternative. If there are two integral roots (with multiplicity), both have the form \(qd_i\); writing their sum and product as \(A_0,D_0\), coefficient comparison gives \(qr=D_0+aq^3c(A_0^2-D_0)/D_0^2\). Thus \(r=qd_1d_2+O(1)\), impossible for \(r=o(q)\).

The remaining cubic factor is irreducible, of the form
\[
 g(Y)=Y^3+DY^2+eqY+fq^2,\qquad
 D=(e-r)/d,\quad e=ac/d^2,\quad f=ac/d .
\]
The exact factorial identity is \(a n!=(p-d)(qp^3+Dp^2+ep+f)\). Let \(F\) be the field of a root \(y\) of \(g\). The lattice with basis \(1,y,z\), \(z=(y^2+Dy)/q\), is an order: the multiplication identities are \(y^2=qz-Dy\), \(yz=-ey-qf\), \(z^2=-ez-fy-Df\). Its discriminant is
\[
 G(q,D)=\operatorname{Disc}(g)/q^2=-27f^2q^2+(18efD-4e^3)q-4fD^3+e^2D^2 .
\]
In particular \(|D_F|\ll q^2+q|r|+|r|^3\ll X^\kappa\), where \(\kappa=\delta\max(2,3\rho)<1/2\).

## A one-sided cubic prime-mass estimate

Let \(A_F(Y)\) count integral ideals of norm at most \(Y\), and \(\kappa_F=\operatorname{Res}_{s=1}\zeta_F(s)\). [Garcia–Lee, Theorem 5 and Section 3](https://arxiv.org/pdf/2007.10313) give Sunley's estimate \(A_F(Y)=\kappa_FY+O(|D_F|^{1/4}\log^3(2|D_F|)Y^{1/2})\) in degree three and Stark's effective \(\kappa_F\gg1/\log(2|D_F|)\) (a cubic field has no quadratic subfield). Put \(U=n\sqrt{|D_F|}\log^{12}(n|D_F|)\). Uniformly for \(v\le n\), \(A_F(U/v)=(1+O(\log^{-2}n))\kappa_F U/v\). The ideal divisor identity and positivity give
\[
 \sum_{\mathrm N\mathfrak b\le n}\frac{\Lambda_F(\mathfrak b)}{\mathrm N\mathfrak b}
 \le \log n+\tfrac12\log |D_F|+O(\log\log n).
\]
Indeed restrict the identity \(\sum_{\mathrm N\mathfrak a\le U}\log\mathrm N\mathfrak a=\sum_{\mathrm N\mathfrak b\le U}\Lambda_F(\mathfrak b) A_F(U/\mathrm N\mathfrak b)\) to the right terms with norm at most \(n\), and bound the left by \(A_F(U)\log U\).

At an unramified prime the number of degree-one primes is \(1+\chi_{\rm std}\), where \(\chi_{\rm std}\) is the character of the permutation complement on the three roots. The 3-cycle indicator is \((1+\chi_E-\chi_{\rm std})/3\), with \(E\) the quadratic sign field (and \(\chi_E=1\) in the cyclic case). The weight \(\sum_{\ell\mid m}(\log\ell)/\ell\) of the prime divisors of any nonzero integer \(m\) of polynomial height is \(O(\log\log n)\), by splitting at \(\log n\). Thus excluding primes dividing the polynomial discriminant and the other fixed or polynomial-height factors, the weight of 3-cycle primes is greater than \((1/4+\eta_0)\log n\) for a fixed \(\eta_0>0\), provided
\[
 \sum_{\ell\le n}\chi_E(\ell)\frac{\log\ell}{\ell}\ge -\epsilon_0\log n
\]
with a sufficiently small fixed \(\epsilon_0>0\). Indeed ordinary Mertens and the one-sided bound bound the weighted standard character above by \(\tfrac12\log |D_F|+O(\log\log n)\), and \(\kappa/2<1/4\) strictly. None of the 3-cycle primes can divide the cubic evaluated at \(qp\). The factorial identity and \(v_\ell(n!)\ge n/\ell-1\) therefore force \(\log|p-d|>(1/4+\eta_0/2)n\log n\), while the assumed window gives \((1/4+o(1))n\log n\). This is the contradiction, without a uniform prime ideal theorem.

## Few bad sign fields, and their denominator preimages

For any fixed \(K_0\), only \(O_\epsilon(X^\epsilon)\) fundamental discriminants \(|D_E|\le X^{K_0}\) can fail the sign bound at some \(n\) in the dyad. To prove this, partition primes above \(X^\gamma\) into dyadic blocks, for a small fixed \(\gamma>0\). On \(P<\ell\le2P\) raise \(\sum (\log\ell/\ell)\chi_E(\ell)\) to a fixed integer power \(k>K_0/\gamma\). Repeated-prime tuples have absolute weighted sum \(O_k(\log P/P)\); the remaining terms have squarefree arguments at most \((2P)^k\) and squared coefficient sum \(O_k((\log P/P)^k)\). By the [quadratic large sieve](https://doi.org/10.4064/aa-72-3-235-275) their second moment over the discriminants is
\[
 O_\epsilon((X^{K_0}+P^k)(X^{K_0}P^k)^\epsilon(\log P/P)^k).
\]
Take the sieve \(\epsilon\) smaller if necessary; this is subpower in \(X\) since \(P^k\ge X^{K_0}\). Thus at most subpower many fields have a block sum whose absolute value exceeds any fixed \(\nu>0\), even after union over all blocks. The small-prime contribution costs at most \((\gamma+o(1))\log X\), and the final partial block costs \(O(1)\). Taking \(\gamma+\nu/\log2<\epsilon_0\) gives the asserted uniform exceptional set. The sign character of any one fixed field is good eventually by the fixed-modulus prime number theorem.

Fix \(d\) and \(r\). For a bad field \(E\), \(G(q,D)=D_E z^2\) with \(z\) integral: the square multiplier of \(\operatorname{Disc}(g)\) is divisible by the odd prime \(q\). Writing \(G=Aq^2+Lq+M\) gives
\[
 (2Aq+L)^2-4AD_E z^2=L^2-4AM=16(e^2-3fD)^3.
\]
If the right side is zero, the nonzero \(G\) has squareclass \(-3\), already good. Otherwise, within the polynomial box there are \(O_\epsilon(X^\epsilon)\) pairs \(q,z\) for each \(D,E\). In the square case factor the difference of squares. In the nonsquare case the element of the quadratic field on the left has the fixed nonzero norm on the right. There are at most the square of a divisor count many ideals with that norm, and generators within polynomial archimedean bounds differ by at most \(O(\log X)\) units in the real case and \(O(1)\) in the imaginary case. The unit estimate is uniform in quadratic fields. Summing over the \(O(X^{\delta\rho})\) digits, the finitely many \(d\), and the subpower many bad fields proves the denominator bound.

There is also a complementary estimate for **each fixed denominator** in the dyad: at most \(O_\epsilon(q^{\nu(\rho)+\epsilon})\) exceptional digits, where \(\nu(\rho)=\rho/3\) for \(\rho\le1/2\), \(\rho-1/3\) for \(1/2<\rho<2/3\), and \(\rho/2\) for \(\rho\ge2/3\). Use [Bombieri–Pila's integer point bound](https://people.maths.ox.ac.uk/pila/Ovals.pdf) on the absolutely irreducible cubic \(G(q,D)=D_E z^2\), for fixed \(E,d,q\). Irreducibility follows because the cubic in \(D\) has odd degree and is not a square over \(\mathbb C(D)\). For \(\rho<2/3\), the leading term in \(q\) is \(-27f^2q^2\) with error \(O(q^{1+\rho}+q^{3\rho})\); translate each of the two possible \(z\) intervals to a box of side \(O(q^\rho+q^{3\rho-1})\) including the \(D\) range. For \(\rho\ge2/3\) the box has side \(O(q^{3\rho/2})\). The degree-three bound and summation over bad \(E\) give the claimed exponents.

For \(a=1,c=3,r=2\), the only surviving cubics have discriminant \(-3q^2(9q-1)^2\). Their sign field is always fixed and the binary order gives \(|D_F|\ll q^2\), so the proof clears **every** prime denominator in \(q\asymp X^\delta\), for every fixed \(\delta<1/4\), with the same window. No exceptional denominator is needed for this particular digit.

## Wider denominator and digit ranges via zero density

For fixed positive \(a,c\), the first theorem in this note remains true for **every** \(\delta<1/2\) and \(0<\rho<1\) satisfying \(\delta\rho<1/3\), with the same denominator exception bound and central width. Furthermore, for **each** prime \(q\asymp X^\delta\) with \(0<\delta<1/2\), in the whole width \(\eta n^{1/2-\delta}\) there are at most \(O_\epsilon(X^{1/6+\epsilon})\) exceptional digits among all \(0<|r|\le X^{1/3}\), simultaneously for all rows in the dyad. This second claim permits a denominator-specific digit set, not a single set of denominators good for all larger digits.

The nonlinear quartic step continues to hold with \(|r|\le X^{1/3}\) in this positive-shift setting. In the binary resolvent discriminant the terms of size as large as \(n^2\) are \(B^4\) and \(B^2 r^3\); both have arbitrarily small leading constant on taking \(\eta\) small. The other terms \(q^3,q^2r^2,q|r|B^2,qr^4\) are \(o(n^2)\) for \(\delta<1/2\). The two-double and triple collision tests have size \(o(n)\), or \(O(\eta^2n)+o(n)\) in the zero-gate alternatives. Thus strong Hensel and the ordinary class-field obstruction in the [moving quartic argument](factorial-moving-quartic-fixed-sign-field.md#prime-denominators-up-to-a-nearly-square-root-power) work. In the \(2+2\) branch, the sum of the two constant terms is \(O(n^{\delta+1/3})=o(n)\) by the same coefficient identity there. Common ramification primes divide the difference of these constants or \(2aq^3c\), again permitting Hensel. The constant terms have opposite signs, so one quadratic has real roots, and the simultaneous sign extension is unramified at infinity as well.

We can now use [Brumley–Thorner–Zaman, Theorem 1.2](https://arxiv.org/pdf/1804.06402) with \(\pi_0\) trivial on \(\mathrm{GL}_1\). For the \(S_3\) cubic fields in play, the standard Artin representation is a tempered cuspidal automorphic induction on \(\mathrm{GL}_2\) from a cubic Hecke character of its quadratic sign field. The analytic conductor is polynomial in \(X\), and Hypothesis 1.1 in that theorem holds by temperedness. The theorem, also applied to quadratic characters, shows that all but \(O_\epsilon(X^\epsilon)\) **distinct** standard representations and sign characters are zero-free in \(\Re s\ge1-\zeta,\ |\Im s|\le2X\) for fixed sufficiently small \(\zeta>0\). Mark the sign character of each exceptional standard representation; it is its determinant. This gives only \(O_\epsilon(X^\epsilon)\) marked sign fields in total.

For a good representation the prime sum with weight \((\log\ell)/\ell\) over a dyadic block \(P<\ell\le2P\), \(P\ge X^\gamma\) with fixed \(\gamma>0\), is arbitrarily small uniformly for large \(X\). Indeed smooth the block cutoff with arbitrarily small fixed relative edge intervals. Express the prime-power sum by Mellin inversion against \(-L'/L(1+s)\), initially at \(\Re s=1/\log P\). Shift to \(\Re s=-\zeta/2\) up to height \(X\). Away from zeros the local partial-fraction estimate for the log derivative gives \(O_\zeta(\log^2 X)\) on this rectangle, by comparison at real part 2 and the usual unit-interval zero count. The vertical integral is \(O(P^{-\zeta/2}\log^2 X)\) and the horizontal and tail errors decay by the rapid transform; the initial line is bounded by the absolutely convergent tempered Euler sum. Higher prime powers cost \(o(1)\) per block. Ordinary rational prime weights give arbitrarily small errors at the smoothing edges. Summing the complete blocks and paying \(O(\gamma\log X)+O(1)\) for small primes and the last partial block bounds the total weighted character by any prescribed small multiple of \(\log n\). The same holds for the sign character. Thus \((1+\chi_E-\chi_{\rm std})/3\) now gives derangement weight arbitrarily close to \((1/3)\log n\), more than sufficient for the factorial contradiction. If the cubic is cyclic, the sign is trivial and the earlier one-sided ideal bound already suffices with field discriminant \(O(X)\).

In the central width with \(r=o(q)\), the only rational-root possibility is \(u=qd\), with an irreducible cubic as before. Its binary-order discriminator is \(O(X)\) in the larger range, and the same Pell preimage bound for the marked sign fields proves the claimed extension in \(\delta,\rho\).

For the wider per-denominator claim, omit at most \(O_{a,c}(1)\) two-linear digits at each \(q\) from the same explicit two-root formula. The alternative \(u=d\) can occur only for \(q=O(X^{1/6})\): if \(\delta>1/6\), its leading \(q^3\) term in \(B\) dominates \(q r\) and exceeds the \(O(\sqrt X)\) width. For a fixed \(d\) in that alternative, the cubic factor divided by \(q^3\) after the change \(Y\mapsto qY\) is the integral monic polynomial
\[
 Y^3+\left(\frac{acq^2}{d^3}-\frac r d\right)Y^2+\frac{acq}{d^2}Y+\frac{ac}{d}.
\]
Its discriminant is a genuine cubic polynomial in \(r\), bounded by \(O(X)\) in this subrange. For \(u=qd\) the same statements hold for \(G(q,D)\) above. In either case the sign preimage of a marked \(D_E\) is an absolutely irreducible plane cubic \(G(q,r)=D_E z^2\) after fixed denominator clearing, with \(|z|\ll X^{1/2}\). Bombieri–Pila gives \(O(X^{1/6+\epsilon})\) digits, and the sum over the subpower marked fields and finite root alternatives leaves that exponent unchanged after adjusting \(\epsilon\). All exceptional sets are uniform across the dyad.
