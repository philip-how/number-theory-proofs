# Elementary complex Pell units on the other dyadic colours

For an even integer \(m\ge4\), take the actual row \(2^{2m}+1\). These rows include the dyadic seed colours \(2m=2^s r\) for \(s\ge2\). The preceding [Gaussian Aurifeuillian unit theorem](gaussian-aurifeuillian-complex-pell-units.md) treated odd \(m\); a different pure-trace argument gives an elementary exact unit theorem also on these even-\(m\) rows. No isolated native Wieferich square is excluded.

Put \(F=\mathbf Q(i)\), \(\lambda=1+i\), \(C=i2^m=\gamma\lambda^{2m}\) with \(\gamma=i(-i)^m=\pm i\), and \(U=1+C\). Its rational norm is \(2^{2m}+1\), and \(U,\bar U\) are coprime in \(\mathbf Z[i]\): a shared prime divides 2, which is impossible since the norm is odd. Write \(U=AB^2\) with Gaussian squarefree \(A\) (including a unit) and \(B\) integral. Then \(D=N(A)\) is the odd-depth rational squarefree kernel and \(N(B)\) its square-part square root. We have \(D>1\) since \(2^{2m}+1\) lies strictly between consecutive squares.

Define
\[
 J=F(\theta),\quad\theta^2=\gamma A,\qquad
 \delta=\gamma\lambda^m+B\theta.
\]
This is a totally imaginary quartic field with unit rank one and roots of unity precisely \(\mu_4\), as in the odd-\(m\) limb theorem: \(A\) has an odd Gaussian prime factor above a rational prime \(1\bmod4\), ramifying in \(J/F\), ruling out the only higher-root quartic fields containing \(i\), namely \(\mathbf Q(\zeta_8)\) and \(\mathbf Q(\zeta_{12})\).

At every odd Gaussian prime the basis \(1,\theta\) is maximal by the Eisenstein criterion where the squarefree radicand ramifies, and the unit discriminant elsewhere. At \(\lambda\), \(U=1+C\) is a local square by Hensel's lemma, since \(v_\lambda(C)=2m>2v_\lambda(2)=4\). As \(B\) is a local unit, \(J_\lambda/F_\lambda\) is isomorphic to adjoining \(\sqrt{\gamma}\) with \(\gamma=\pm i\), the ramified quadratic extension \(\mathbf Q_2(\zeta_8)/\mathbf Q_2(i)\). The basis \(1,\sqrt i\) is integral and maximal there, since the cyclotomic ring of integers is \(\mathbf Z[\zeta_8]\), and replacing \(\sqrt i\) by the local-unit multiple \(\theta\) preserves maximality. Thus \(\mathcal O_J=\mathbf Z[i,\theta]\), the unique prime \(P\) over \(\lambda\) satisfies \(P^2=(\lambda)\), and \(|\Delta_J|=16\,N(4\gamma A)=256D\).

Direct multiplication gives
\[
 N_{J/F}\delta=-\gamma\in\{\pm i\},\qquad
 T_\delta=\operatorname{Tr}_{J/F}\delta=2\gamma\lambda^m .
\]
In particular \(\delta\) is an integral unit whose relative norm has order four.

## Exact unit group and split-two class

**Theorem.** For every even \(m\ge4\), \(\delta\) is a fundamental unit of the maximal order (choosing the embedding where its absolute value is greater than one). The prime \(P\) over \(\lambda\) has class order exactly two. Full units and 2-S-units are respectively
\[
 \mathcal O_J^\times=\langle i,\delta\rangle,\qquad
 \mathcal O_{J,\{P\}}^\times=\langle i,\delta,\lambda\rangle.
\]

Proof. Choose the embedding with \(M=|\delta|\ge |T_\delta|/2=2^{m/2}\ge4\). Suppose \(\delta=\zeta\eta^k\) for a fundamental unit \(\eta\), \(|\eta|>1\), \(\zeta\in\mu_4\), and positive integer \(k\). Relative norms show \(k\) must be odd: \(N\zeta=\zeta^2\) is a Gaussian unit square, and if \(k\) were even \(N(\eta)^k\) would also be such a square, whereas \(N\delta=\pm i\) is not.

For an odd \(k=2s+1\ge3\), let \(T=\operatorname{Tr}_{J/F}\eta\) and \(n=N_{J/F}\eta\), a Gaussian unit. Since the unique prime over \(\lambda\) is ramified with residue field \(\mathbf F_2\), both conjugates of \(\eta\) have the same residue and their sum belongs to \(\lambda\mathbf Z[i]\). The ordinary relative trace polynomial is
\[
 P_k(T,n)=\operatorname{Tr}_{J/F}(\eta^k)
 =\sum_{h=0}^s (-1)^h\frac{k}{k-h}\binom{k-h}{h}n^h T^{k-2h}.
\]
The coefficients are integral, and in \(P_k/T\) the last term \((-1)^s k n^s\) is a \(\lambda\)-unit, all others divisible by \(\lambda\). Thus \(T_\delta=\zeta T Q\) with \(Q\in\mathbf Z[i]\) a \(\lambda\)-unit. As \(T_\delta\) is pure \(\lambda\) power times a unit, \(Q\) is in fact a Gaussian unit, and \(|T|=|T_\delta|\). But \(|\eta|=M^{1/k}\), relative norm modulus one, imply
\[
 |T|\le M^{1/3}+1 < M-1/M \le |T_\delta|\qquad(M\ge4),
\]
by the triangle inequality and an elementary numerical inequality (check at 4 and then compare derivatives). Contradiction. Thus \(k=1\).

If \(P=(v)\) were principal, then \(v^2=\lambda\zeta\delta^k\) for some Gaussian unit \(\zeta\) and integer \(k\). Taking relative norms, \(N(v)^2=\lambda^2\zeta^2(-\gamma)^k\); since \(N(v)\) generates the Gaussian prime \(\lambda\), its square is \(\lambda^2\) times a square Gaussian unit. Thus \(k\) is even. Consequently \((v/\delta^{k/2})^2=\lambda\zeta\), which would put \(F(\sqrt{\lambda\zeta})\) inside \(J\). It is a quadratic extension of \(F\) ramified only over 2, unlike \(J\) with its odd ramification. Contradiction. Thus \(P\) has exact order two. The S-unit statement follows since an S-unit has only \(P\)-valuation, necessarily even, and removing a suitable power of \(\lambda\) makes it a global unit.

## Actual squareowner consequences

The regulator of \(J\) is exactly \(2\log|\delta|=(m+2)\log2+O(2^{-m})\): the larger trace root is \(2\gamma\lambda^m+O(2^{-m/2})\). In view of the linear discriminant \(256D\), the elementary Gaussian quadratic-character estimate for \(\operatorname{Res}\zeta_J(s)\ll\log(2D)\) proved in the preceding complex Aurifeuillian note gives \(D\gg m^2/(\log m)^2\) by the analytic class number formula. This is not a numerical improvement on the earlier real-even-row kernel bound, but it supplies a separate complex field with a fully explicit fundamental unit.

At an actual native rational owner \(p\) of exact order \(\operatorname{ord}_p(2)=4m\), let \(\pi\mid U\) be its unique Gaussian orientation, \(h=v_\pi(U)\). The natural order \(R=\mathbf Z[i,B\theta]\) has conductor \(B\mathcal O_J\), by the maximal basis and multiplication by \(\theta\). The exact global and S-unit groups are wholly retained in this order (after inverting 2 for S), since \(\delta\) and its relative inverse have square-root coefficient divisible by \(B\). At relative order \(\mathbf Z[i]+\pi^t\mathcal O_J\) this holds if and only if \(t\le\lfloor h/2\rfloor\). Thus precisely the actual square depths produce this conductor, and the usual exact conductor sequence has no unit loss; for \(1\le t\le\lfloor h/2\rfloor\), its kernel is \((\mathcal O_J/\pi^t)^\times/(\mathbf Z[i]/\pi^t)^\times\), the same after inverting 2. At \(h=2,t=1\) this is cyclic of order \(p-\chi\), where \(\chi=+1\) if split, \(-1\) if inert in \(J/F\), by the residue field unit quotient.

Also \(\lambda^2=2i\) has order \(4m\) modulo \(\pi\): locally \(i\) is one of \(2^m,2^{-m}\), and \(\gcd(1\pm m,4m)=1\) for even \(m\). Therefore \(\lambda\) has order exactly \(8m\), and \(i\) is in the subgroup generated by \(\lambda\). At all residue primes over \(\pi\), \(\delta\) reduces to \(\gamma\lambda^m\), since its radical summand has positive valuation. Thus the full S-unit residue image has order \(8m\). This recovers the ordinary-prime condition \(8m\mid p-1\) and gives the exact tame kernel \((p-1)(p-\chi)/(8m)\) in the one-sided finite ray class with \(P\) split when \(h\) is even, and \((p-1)/(8m)\) when \(h\) is odd. Here the \(S\)-class group quotient is \(\mathrm{Cl}(J)/\langle[P]\rangle\), of order \(h_J/2\) by the theorem.

For the local principal log, \(v_p(\log\lambda)=h\) by LTE because \(\lambda^2=2i\). The identity
\[
 \delta^2/\gamma=1+2C+2\sqrt{CU}
\]
has relative norm one and differs from \(-1\) by \(2U+2\sqrt{CU}\), of valuation \(h/2\). Thus \(\log\delta\) is trace-zero of valuation \(h/2\). The local principal factor at modulus \(\pi^t\) is exactly the same exponent as in the preceding complex Aurifeuillian ray formula: \(2(t-1)-\max(0,t-h)-\max(0,t-h/2)\) if \(h\) is even, \(2t-1-\max(0,t-h)-\max(0,t-(h-1)/2)\) if odd. In particular exact depth two gives an invariant order-\(p\) ray defect and no extra anti principal defect, and ordinary depth one gives none. The tame conductor factor still records actual depth two. These are precise limitations and markers, not an exclusion of mixed-support owners.
