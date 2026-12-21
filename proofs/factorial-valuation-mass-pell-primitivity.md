# Pointwise factorial valuation masses and primitive Pell units

*AI-assisted proof note. Unconditional. The first result is an asymptotic for the full prime-factor logarithmic mass in each valuation class, for every sufficiently large factorial index. The application identifies a canonical fundamental unit; it does not decide whether an arbitrary prime square divides a shifted factorial.*

## 1. Full valuation mass at every factorial index

**Attribution:** The following asymptotic is a special case of Ma Yicen's [Theorem 1.1, arXiv:2609.37460 (27 September 2026)](https://arxiv.org/abs/2609.37460), which gives the result on all fixed power bands and identifies it as the qualitative Berend–Harmse Conjecture 5.1. The proof below is an independently derived alternative based on the Heath-Brown derivative estimate; neither the asymptotic nor that conjecture's resolution is claimed as a new result of this repository.

For any fixed integer \(\ell\ge2\) and any \(a\bmod\ell\),
\[
 \sum_{\substack{p\le n\\v_p(n!)\equiv a\bmod\ell}}
          v_p(n!)\log p
         =\left(\frac1\ell+o(1)\right)n\log n
               \qquad(n\longrightarrow\infty).
 \tag{1}
\]
The limit here is pointwise, not only on a density-one subsequence. For \(\ell=2\) the weighting by full valuation is essential: the log of the ordinary squarefree kernel of \(n!\) is of order \(n\), whereas the left side for the odd class is asymptotic to \(n\log n/2\).

We first record the prime-sum input with its proof. Fix \(J\), real constants \(h_j\) not all zero, and \(k=\min\{j:h_j\ne0\}\). Suppose \(P^\gamma\le n/P^k\le P^{B_0}\) for fixed positive \(\gamma,B_0\), and let
\[
             f(x)=n\sum_{j=1}^J h_j x^{-j}.
\]
There is \(\sigma>0\) depending on these fixed data such that, uniformly in \(P\le V\le2P\),
\[
                  \left|\sum_{P<m\le V}\Lambda(m)e(f(m))\right|
                          \ll P^{1-\sigma}.                    \tag{2}
\]
Here \(e(x)=\exp(2\pi i x)\). For clarity, this is just the Vaughan decomposition and the standard high-derivative estimate, under a polynomial upper and lower bound for the oscillation parameter.

Let \(F=n/P^k\) and choose a fixed derivative order \(r>3B_0+3\), \(r\ge3\). On a dyadic inner scale \(T\gg P^{1/3}\), derivatives of size \(\lambda_r\asymp F'/T^r\), with fixed positive-power bounds \(P^{\gamma_0}\ll F'\ll P^{B_0}\), give a power saving over \(T\) on every subinterval. For an interval of length \(H<TP^{-\delta}\), use the trivial bound; otherwise choose \(\delta<\gamma_0/(2r)\), then \(H^r\lambda_r\gg P^{\gamma_0/2}\) and \(\lambda_r\ll P^{-c}\). The [Heath-Brown \(r\)-th derivative estimate, Theorem 1](https://arxiv.org/pdf/1601.04493) bounds the sum by
\[
 H^{1+\epsilon}\left(
 \lambda_r^{1/(r(r-1))}+H^{-1/(r(r-1))}
              +(H^r\lambda_r)^{-2/(r^2(r-1))}\right).
\]
With \(\epsilon\) sufficiently small this is \(O(TP^{-\sigma_0})\) for some fixed \(\sigma_0>0\). Reversing the sign of the phase if necessary does not change its applicability. We always have a fixed ratio between upper and lower absolute derivative bounds.

Use \(\Lambda=\mu_{\le U}*\log-\mu_{\le U}*1*\Lambda_{\le U}+\Lambda_{\le U}+(\mu_{>U}*1)*\Lambda_{>U}\), with \(U=\lfloor P^{1/3}\rfloor\). This follows by splitting both factors in \(\log=1*\Lambda\) and using \(\mu*1\) equal to the convolution identity. For the two Type I sums the outer variable is at most \(U^2\). If it is \(b\), the other scale is \(T=P/b\) and \(|(d/dx)^r f(bx)|\asymp F/T^r\): the lowest active reciprocal power dominates uniformly as \(P\to\infty\). Use the derivative estimate on arbitrary subintervals, partial summation for the logarithm, and sum the outer coefficients. The outer coefficients in the second term are at most \(\sum_{d\mid b}\Lambda(d)=\log b\); the first are bounded. This gives a power saving in both terms.

In the remaining Type II sums use dyadic scales \(M,L\gg P^{1/3}\) with \(ML\asymp P\). Cauchy–Schwarz in the \(M\)-variable leaves differences \(f(mt_1)-f(mt_2)\) as phases in \(m\). The product cutoffs in the two terms restrict \(m\) to the intersection of two intervals, as required by the arbitrary-subinterval estimate. If \(t_1,t_2\asymp L\), each active reciprocal term in the derivative carries a factor comparable to \(|t_1-t_2|/L\) by the mean value theorem. Thus the lowest active exponent still dominates uniformly, and the effective parameter is \(F'=F|t_1-t_2|/L\). Discard the \(O(L^2P^{-\gamma_*/2}+L)\) pairs with \(|t_1-t_2|<LP^{-\gamma_*/2}\), where \(\gamma_*=\min(\gamma,1/6)\). They cost a power saving even under the trivial inner bound. For the other pairs \(F'\gg P^{\gamma/2}\), and the same derivative test saves a power. The coefficients are at most a divisor function and a logarithm, absorbable in arbitrarily small powers of \(P\), and the number of dyadic ranges is logarithmic. This proves (2).

For a fixed \(J\ge1\), keep primes in a band with fixed slack \(\delta>0\):
\[
                n^{1/(J+1)+\delta}\le p\le n^{1/J-\delta}.
\]
Then \(v_p(n!)=\sum_{j=1}^J\lfloor n/p^j\rfloor\). For any fixed nonzero integer frequency vector \((m_1,\ldots,m_J)\), take \(h_j=m_j/\ell\) in (2). The polynomial parameter bounds follow from the band, with fixed positive slack: for the smallest active \(k\le J\), \(n/P^k\ge n^{k\delta}\), and \(n\) is at most a fixed power of \(P\). Prime powers of exponent at least two cost \(O(P^{1/2}\log^2 P)\). Partial summation therefore bounds each nonzero Fourier coefficient of the prime measure on \((P,2P]\), weighted by \((\log p)/p\), by \(O(P^{-\sigma'})\). Its constant coefficient tends to \(\log2\). By the Weyl criterion the vectors
\[
                \big(\{n/(\ell p)\},\ldots,\{n/(\ell p^J)\}\big)
\]
are jointly equidistributed under this measure, uniformly on the full dyadic intervals inside the band. The residue of \(\lfloor n/p^j\rfloor\) modulo \(\ell\) is the index of the \(\ell\)-adic cell for its coordinate. The indicator that the sum of the cell indices is \(a\) is Riemann integrable and has torus integral \(1/\ell\). One can use fixed upper and lower trigonometric approximations for each accuracy; their finite frequencies give the asserted uniformity from (2).

Now discard \(p<n^\alpha\) with fixed small \(\alpha>0\), and use the bands for the finitely many \(J\) above \(n^\alpha\). By Mertens' prime estimate, primes discarded by the endpoint slacks and leftover partial dyads have total \(\log p/p\) weight \(O_\alpha(\delta\log n+1)\); primes below \(n^\alpha\) cost \(\alpha\log n+O(1)\). On summing the uniform estimates over the remaining dyads, letting \(\delta\) sufficiently small for each \(\alpha\), and then \(\alpha\downarrow0\), each residue gets \((1/\ell+o(1))\log n\) of that weight. Finally
\[
                \sum_{p\le n}\left|v_p(n!)\log p-\frac{n\log p}{p}\right|
                       =O(n).
\]
For this use Legendre's formula, \(\sum_p\log p/p^2<\infty\), and \(O(\log n)\) of floor and tail error per prime. This proves (1).

## 2. The associated Pell unit is primitive outside a principal exception

Fix a nonzero integer \(c\). For sufficiently large \(n\) put \(C=|c|\), \(N=n!/C\), \(s=\operatorname{sgn} c\), and write
\[
                  N=a b^2,\qquad N+s=D y^2
\]
with \(a,D\) positive squarefree. These are canonical factorizations; no prime-square divisor need be given. Since \((N,N+s)=1\), \(\Delta=aD\) is squarefree and \(\Delta>1\): every prime in \((n/2,n]\) apart from the fixed normalization has valuation one in \(N\), so \(\log a\gg n\). In the real quadratic field \(\mathbb Q(\sqrt\Delta)\),
\[
          \varepsilon=(y\sqrt D+b\sqrt a)^2
                     =2N+s+2by\sqrt\Delta
\]
is a totally positive integral unit of norm one. Let \(u>1\) be the fundamental totally positive norm-one unit in the maximal order. Then, for all sufficiently large \(n\),
\[
 \varepsilon=u
 \quad\text{if } s=-1\ \text{or }D>1;\qquad
 \varepsilon\in\{u^2,u^4\}
 \quad\text{if }s=+1,\ D=1.                                    \tag{3}
\]
In particular the statement is uniform over the possible cofactors of actual prime squares, or of composite squares, as the construction depends only on the canonical parity kernel. It does not assert which indices satisfy \(D=1\).

Write \(\varepsilon=u^e\). If \(A=\operatorname{tr}u\), then \(\operatorname{tr}(u^e)=T_e(A)\), where \(T_j(u+u^{-1})=u^j+u^{-j}\) is the integral trace polynomial. Since a nontrivial unit in this field has logarithm \(\gg\log \Delta\gg n\) from its nonzero square-root coefficient, whereas \(\log\varepsilon=(1+o(1))n\log n\), one has \(e=O(\log n)\).

Suppose some odd \(\ell\ge3\) divides \(e\). For \(B=\operatorname{tr}(u^{e/\ell})\),
\[
        4N=T_\ell(B)-2s=(B-2s)L_{\ell,s}(B)^2,
        \qquad L_{\ell,s}(2s)=\pm\ell .
\]
Here \(L_{\ell,s}\) is the symmetric Laurent expression
\(x^{-(\ell-1)/2}(x^\ell-s)/(x-s)\) in \(x+x^{-1}\), hence an integral polynomial. At \(x=s\) its value yields the indicated factor. Thus for every odd prime \(q\nmid\ell\) with \(v_q(N)\) odd, \(q\) must divide \(B-2s\), not the squared term, and it contributes the full \(q\)-valuation of \(N\). By (1), these primes carry \((1/2+o(1))n\log n\) of valuation mass: normalization by \(C\) affects finitely many primes, and the omitted primes dividing \(2\ell\) have total mass \(O(n\log\log n)\), since \(\ell=O(\log n)\). But \(\log|B-2s|\le(1/\ell+o(1))n\log n\le(1/3+o(1))n\log n\), contradiction. Hence \(e\) is a power of two.

If \(e\) is even then \(T_e(A)+2=T_{e/2}(A)^2\). For \(s=+1\), this left side is \(4(N+1)=4D y^2\), so \(D=1\). For \(s=-1\), \(T_e(A)-2=T_{e/2}(A)^2-4\) has squareclass \(\Delta\), by the trace discriminant of \(u^{e/2}\), and also equals \(4(N-1)=4D y^2\). This would give \(a=1\), impossible. Therefore \(e=1\) in the first case of (3).

In the positive principal case, \(y+b\sqrt a\) is already a totally positive norm-one unit and its square is \(\varepsilon\), so \(e\) is even. If \(e=2^r\ge8\), then
\[
 4N=T_{2^r}(A)-2=(A^2-4)\prod_{j=0}^{r-2}T_{2^j}(A)^2 .
\]
At an odd prime dividing \(A^2-4\) the traces in the squared factors are units, because \(A\equiv\pm2\) and all those traces evaluate to \(\pm2\). Once again the full mass of odd-valuation primes of \(N\) must divide \(A^2-4\), of log size at most \((2/e+o(1))n\log n\le(1/4+o(1))n\log n\), contradiction. This proves (3). The genuine remaining fundamental case in (3) can still have prime-square owners; primitivity alone is not a squarefree sieve.

### Distinct quadratic fields across factorial rows and shifts

For any fixed finite menu of nonzero shifts \(c\), the squarefree part
\[
                        \operatorname{sf}\!\left(n!(n!+c)\right)
\]
is injective on all sufficiently large pairs \((n,c)\), **including the positive principal case**.

The displayed squarefree part is exactly \(\Delta\), since the normalization divides the product by \(C^2\). If two pairs give the same \(\Delta\), they have the same fundamental unit. If their exponents in (3) agree, their traces \(4n!/|c|+2\operatorname{sgn}c\) agree. The normalization denominators are fixed, so for \(m\ne n\) the factorial ratio rules this out for large \(n,m\). At the same index the trace fixes the magnitude and sign of the shift.

It remains to rule out distinct exponents in \(\{1,2,4\}\). Label the pairs by \(1,2\) in increasing exponent order, let \(j\in\{2,4\}\) be the ratio of the exponents, and write \(Z=4N_1+2s_1\) for the first trace. The larger pair is positive principal, so
\[
                 \frac{N_2}{N_1}=\frac{T_j(Z)-2}{Z-2s_1}.
\]
The quotient is an integer polynomial in \(Z\). At \(Z=2s_1\) its value is \(T_j'(2s_1)=s_1j^2\), a \(3\)-adic unit. As \(3\mid N_1\) for large \(n_1\), the displayed ratio has \(3\)-adic valuation zero. But \(T_j\) is monic of degree \(j\), so \(\log N_2\sim j\log N_1\), hence \(n_2\sim j n_1\). Legendre's formula then gives
\[
             v_3(N_2)-v_3(N_1)=\tfrac12(n_2-n_1)+O(\log n_1)>0,
\]
a contradiction. This proves the global separation of the *twisted* squarefree parts, not of \(\operatorname{sf}(n!+c)\) itself.

### Uniformity for moving divisors of the factorial

The Pell conclusions also hold uniformly if the shift \(c\) moves with \(n\), as long as \(C=|c|\mid n!\) and \(\log(2+C)\le n^{o(1)}\) uniformly in the range in question. To see this, in the parity-mass argument discard primes dividing \(C\) rather than changing each residue. Their entire factorial valuation mass is
\[
 O\!\left(n\big(1+\log(2+\log(2+C))\big)\right)=o(n\log n).
\]
Indeed split the sum \(n\sum_{p\mid C}\log p/(p-1)\) at \(\max(2,\log(2+C))\), using Mertens below it and the logarithmic budget of \(C\) above. The primes in \((n/2,n]\) outside \(C\) still give \(\log a\gg n\), since the total log mass removed there is \(o(n)\). The rest of the proof of (3), including the uniform bound \(e=O(\log n)\), is unchanged.

In particular the field separation is joint across **all** integer shifts \(0<|c|<n\), not just a fixed finite menu. Such shifts divide \(n!\) in absolute value. Equality of traces for a fixed field and unit exponent requires the two normalized factorials to be equal or differ by one. They are both even for large indices, so the latter is impossible. For indices \(n<m\), their normalization ratio satisfies
\[
       \frac{m!/|c_m|}{n!/|c_n|}\ \ge\ \frac{m}{|c_m|}>1 .
\]
At the same index the trace fixes the magnitude and sign of the shift. The argument comparing different unit exponents still applies uniformly: the \(3\)-adic correction from the normalization denominators is \(O(\log C_1+\log C_2)=o(n_1)\). Thus separation is injective even including the principal cases. The endpoint is sharp: \((n,\pm n)\) and \((n-1,\pm1)\), with signs matched, have the same normalized factorial and sign, hence the same squarefree part.

### Larger divisors: pointwise to exponent \(1/3\), and density one below exponent \(1\)

The band proof of (1) also gives, for each fixed \(0<\gamma<1\), odd-valuation mass \((\gamma/2+o(1))n\log n\) restricted to \(p\le n^\gamma\): keep only the portions of its prime bands below this cutoff. Suppose \(C\mid n!\), \(\log C=o(n)\), and \(\log\operatorname{sf}(C)\le n^\beta\) for fixed \(\beta<1/3\). In forming \(N=n!/C\), only primes of odd valuation in \(C\) can turn an odd valuation of \(n!\) into an even one. The loss at these primes up to \(n^{\beta+\epsilon}\) is at most \(((\beta+\epsilon)/2+o(1))n\log n\). Above that threshold the lost mass is at most
\[
       \frac{n}{n^{\beta+\epsilon}-1}\log\operatorname{sf}(C)=o(n).
\]
The actual reduction in exponents costs at most \(\log C=o(n)\) further. Hence the normalized odd mass is still \(>(1/3+\delta)n\log n\) for some fixed \(\delta>0\). Also \(a=\operatorname{sf}(N)\) has logarithm \(\gg n\) as before. This suffices in both trace arguments proving (3), with the primes dividing the odd part of the exponent costing \(O(n\log\log n)\). In particular all divisors \(C\le\exp(n^\beta)\) with \(\beta<1/3\) have the same pointwise exponent classification, and two such labels give the same field **only** when their normalized factorial \(N\) and sign agree. The \(3\)-adic argument comparing different exponents applies because the normalization cost is \(o(n)\), and equal exponents give equal \(N,s\) since \(N\) is even for large \(n\).

For every fixed \(0<\beta<1\), the same classification holds for **all** divisors \(C\le\exp(n^\beta)\) simultaneously outside \(O_\beta(X^\beta\log X+(\log X)^2)\) physical rows in a dyad \(X\le n\le2X\). The mass bound just proved, now using \(\log\operatorname{sf}(C)\le\log C\), gives odd mass at least \(((1-\beta)/2-o(1))n\log n\). If an odd \(\ell\ge3\) divides the unit exponent, the trace argument with the factor \(B-2s\) forces \(\ell=O_\beta(1)\). There are then only finitely many equations \(T_\ell(B)-2s=4n!/C\) to consider. For a positive principal unit with exponent a power of two at least eight, use the equation \(T_8(B)-2=4n!/C\) from its intermediate trace, also a fixed polynomial. The [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md#a-uniform-dyadic-count) gives \(O_\beta((\log X)^2)\) distinct \(B\) in each case even with the moving rational multiplier \(4/C\). Each such \(B\) fixes \(N\), and \(\log C\le(2X)^\beta\) allows only \(O_\beta(1+X^\beta/\log X)\) compatible indices by factorial ratios. This proves the exception count. Outside it the only collisions are again equality of the normalized factorial and sign; different original indices can have the same normalization.
 
## 3. Fixed prime progressions, growing moduli, and several factorial indices

Two refinements of the argument are useful. First, (1) may be restricted to \(p\equiv b\bmod q\) for fixed \((b,q)=1\), with the main coefficient further divided by \(\varphi(q)\). To prove this, use the same Fourier estimates with a fixed Dirichlet character \(\chi\bmod q\) multiplying \(\Lambda\). In the Vaughan decomposition \(\chi\) separates on each product of variables. In Type I, partition the inner variable by its classes modulo \(q\), and apply the derivative bound to each step-\(q\) progression; fixed changes of scales do not affect the saving. In Type II the character is part of the harmless coefficient in each variable. Orthogonality, and the ordinary prime number theorem in the fixed progression for the constant coefficient, now give the required smooth-band estimates.

Second, for any integer modulus \(\ell=\ell(n)\ge2\) with \(\ell=n^{o(1)}\), the weighted distribution of \(v_p(n!)\bmod\ell\) tends to uniform in total variation, also in each fixed reduced prime progression. Explicitly, in the progression modulo \(q\), with normalization \(1/(n\log n)\),
\[
 \sum_{a\bmod\ell}
 \left|
 \frac{1}{n\log n}\!
 \sum_{\substack{p\le n,\ p\equiv b\bmod q\\ v_p(n!)\equiv a\bmod\ell}}
       v_p(n!)\log p-\frac{1}{\ell\varphi(q)}
 \right|\longrightarrow 0 .                                   \tag{4}
\]
This is a total-variation assertion, not a relative asymptotic for each moving residue separately.

Here are the uniform details. Fix the lower prime exponent \(\alpha\) and the band slacks \(\delta\) first, so the number \(J\) of coordinates is bounded and the oscillation margin is a fixed power. For Fourier frequencies \(|m_j|\le P^\zeta\), with a sufficiently small fixed \(\zeta>0\), the first active coefficient \(h_k=m_k/\ell\) has magnitude at least \(1/\ell\). The new oscillation parameter \(n|h_k|/P^k\) still lies in a fixed polynomial range with positive lower exponent after weakening the band margin. The ratios of higher coefficients to this first one are at most \(P^\zeta\). Their derivative contributions, including in Type II differences, are therefore smaller by \(O(P^{\zeta-1})\). The proof of (2) gives a power saving \(\sigma\) uniformly for these modes, taking fixed weakened parameter bounds first and then \(\zeta\) sufficiently small relative to \(\sigma/J\).

For a uniform box estimate, smooth a box indicator from above and below in boundary strips of width \(P^{-\zeta/3}\), by Lipschitz functions of size at most one and Lipschitz constant \(O_J(P^{\zeta/3})\). Their integrals differ by \(O_J(P^{-\zeta/3})\). Convolve with the product Fejér kernel of degree \(\lfloor P^\zeta\rfloor\); its first absolute moment is \(O_J(\log(P)/P^\zeta)\), so the uniform approximation error is a negative power of \(P\). Each convolution has \(O_J(P^{J\zeta})\) Fourier terms of bounded coefficient size, and the uniform saving on its nonconstant terms gives another negative-power error. Thus every box has an absolute discrepancy bounded by a fixed negative power, uniformly in its endpoints. Summing that error over the \(\ell^J=P^{o(1)}\) residue cells costs \(o(1)\) on a dyad. Passing to the total variation across residue sums cannot increase the error. The discarded prime bands cost \(O(\alpha)+O_\alpha(\delta)\) in normalized total mass as in (1), and the floor replacement costs \(O(1/\log n)\). Send these errors to zero in that order to obtain (4). The same proof gives, for each fixed error tolerance, a sufficiently small positive power range for \(\ell\) uniformly with that tolerance.

There is also a joint fixed-modulus version. Fix positive real \(\lambda_1,\ldots,\lambda_r\) which are linearly independent over \(\mathbb Q\). Then the residues of
\(v_p(\lfloor\lambda_i n\rfloor!)\bmod\ell\), \(1\le i\le r\), are jointly uniform under prime weight \((\log p)/p\), normalized by \(\log n\); in a fixed reduced progression the total mass is \(1/\varphi(q)\). Indeed, outside the same narrow prime bands all \(\lfloor\lambda_i n\rfloor\) have the same fixed number \(J\) of active powers. A fixed Fourier vector gives coefficients \(\sum_i m_{ij}\lfloor\lambda_i n\rfloor/(\ell n)\) for \(x^{-j}\); at the first active \(j\) they tend to a nonzero constant by rational independence. Apply (2) in dimension \(rJ\). Each torus coordinate is uniform and the sums of cells for the \(r\) factorials use distinct groups of coordinates. The prime ranges between their largest endpoints differ only by a bounded ratio and have \(O(1)\) weight, so they do not affect the limit. This claim does not assert independence for rationally related factorial indices.
