# Bounded dyadic counts for odd powers near moving multiples of factorials

*AI-assisted proof note, unconditional.* This is a sparsity result for explicitly restricted cofactor shapes. It does not rule out arbitrary square divisors of shifted factorials.

**Theorem.** Fix an odd prime \(\ell\) and \(A>0\). The number of indices \(X\le n\le2X\) for which there exist integers \(Z,U,V\) with
\[
 Z^\ell=U n!+V,\qquad 1\le U\le X^A,\qquad 1\le |V|\le X^A
\]
is \(O_{A,\ell}(1)\). The coefficients may vary independently at every index. Summing dyads (or starting with the height bound \(n^A\), which only changes the fixed exponent on each dyad) gives \(O_{A,\ell}(\log X)\) exceptional indices up to \(X\).

## 1. Only boundedly many residual power classes occur

Write \(V=Dw^\ell\), with \(D>0\) the unique \(\ell\)-power-free representative and \(w\) a nonzero signed integer. Take \(y=X/(\log X)^3\). For every rational prime \(q\le y\),
\[
 v_q(U n!/V)\ge \lfloor n/q\rfloor-\log_2 |V|>2v_q(\ell).
\]
So \(1+(U/V)n!\) is an \(\ell\)-th power in \(\mathbb Q_q\), by Hensel applied at 1. The equation implies the same for \(V\) and \(D\). Thus \(q\nmid D\), since \(D\) is \(\ell\)-power-free.

Let \(K=\mathbb Q(\zeta_\ell)\), \(d=[K:\mathbb Q]\). Fix an embedding of the roots of unity into \(\mathbb C\) and use the Artin Kummer character of \(D\) over \(K\), with trivial class assigned the trivial character. Distinct rational \(D\) give distinct characters: the Kummer correspondence is injective on \(K^\times/K^{\times\ell}\), and rational classes inject by taking norms since \(\gcd(d,\ell)=1\). Every prime ideal above \(q\le y\) splits completely (or belongs to the trivial extension), since \(D\) is a power already over \(\mathbb Q_q\). Its character value is 1. The conductor norm is \(\le Q=X^{C(A,\ell)}\) for sufficiently large \(X\), for example by the conductor-discriminant relation and the discriminant of \(T^\ell-D\). There is no infinite-place factor since \(K\) is totally imaginary.

Here is the finite-character large sieve in the form needed. For complex coefficients in an integral-basis cube of side \(O(H)\),
\[
 \sum_{\mathfrak f:\,N\mathfrak f\le Q}\ \sum_{\chi\bmod\mathfrak f}^{*}
 \left|\sum_\alpha a_\alpha\chi(\alpha)\right|^2
 \ll_K (H^d+Q^2)\sum_\alpha|a_\alpha|^2.
\]
The star is over primitive finite residue characters. This follows from the multidimensional additive large sieve (cf. [Huxley, 1968](https://doi.org/10.1112/S0025579300002540)). For clarity, expand primitive multiplicative characters by Gauss sums with squared magnitude \(N\mathfrak f\), then sum over characters using orthogonality on \((\mathcal O_K/\mathfrak f)^\times\). The contribution for this modulus is bounded by the sum of squared additive sums over primitive additive frequencies (the factor \(\varphi(\mathfrak f)/N\mathfrak f\le1\) is harmless). These frequencies, in integral-basis torus coordinates, have separation \(\gg_K Q^{-2/d}\). Indeed, two distinct frequencies represented under the trace pairing differ, after subtracting a trace-dual lattice element, by a nonzero element of \(\mathfrak D_K^{-1}(\mathfrak f_1\mathfrak f_2)^{-1}\). Its absolute field norm is at least \((|{\rm disc}(K)|Q^2)^{-1}\); the norm is bounded above by a constant times the \(d\)-th power of its coordinate distance. The additive inequality gives \(\ll_K(H+Q^{2/d})^d\) as claimed.

Restrict a primitive ray character of conductor \(\mathfrak f\) to principal ideals. This gives a primitive finite residue character of the same conductor: by the ray-class exact sequence, the kernel of lowering the modulus lies in the image of residues, so lowering the conductor there would also lower the ray conductor. There are at most \(h_K\) lifts of each residue character, since two lifts differ by an ideal class character. Include the trivial modulus under the same bound.

Choose a fixed integer \(k>2C(A,\ell)+1\) and take \(H\asymp_K y^{k/d}\). There are \(\gg_{K,k} y^k\) smooth principal ideals of norm up to \(y^k\), with every prime-ideal factor of norm at most \(y\). This is the positive fixed-parameter \(\rho(k)\) count in the principal class (see the [smooth-ideal count here](factorial-full-power-kernel-radical.md)). For each ideal choose one generator with balanced archimedean coordinates by using a compact fundamental region for the logarithmic unit lattice. All these distinct generators then lie in one coefficient box of side \(O_K(H)\). They are coprime to every candidate conductor, and every candidate character takes value 1 on them because each ideal factor lies above a rational prime at most \(y\). Use their indicator as \(a_\alpha\). Each distinct finite residue character contributes the square of the support size, while \(Q^2=o(H^d)\) and the support size is \(\gg_{K,k}H^d\). The sieve and the bounded lift multiplicity show that only \(O_{A,\ell}(1)\) different \(D\) occur.

## 2. Each residual class supports only boundedly many rows

Write \(x=Z/w\), so \(x^\ell-D=(U/w^\ell)n!\). Fix a short proportional window \(M\le n\le(1+\eta)M\) within the dyad, with \(1+\eta<\ell(\ell-2)/(\ell-1)\). Suppose two such rows with the same \(D\) give different rationals \(x_i=Z_i/w_i\). At every prime \(q\le y\) with \(q\ne\ell,\ q\not\equiv1\bmod\ell\), each \(x_i\) is a \(q\)-unit by the positive valuation of the right-hand side and \(q\nmid D\). The map \(t\mapsto t^\ell\) on \(\mathbb F_q^\times\) is bijective and its unique root over the residue of \(D\) is simple. Hence
\[
 v_q(x_1-x_2)\ \ge\ v_q(M!)-\ell(v_q(w_1)+v_q(w_2)).
\]
The same bound holds for the numerator after clearing denominators. The denominator loss weighted by \(\log q\) is \(O_A(\log X)\). By the prime number theorem in the fixed residue classes modulo \(\ell\) and Legendre's formula, the factorial mass on these primes is
\[
 \sum_{\substack{q\le y\\q\ne\ell,\ q\not\equiv1\bmod\ell}}v_q(M!)\log q
 =\left(\frac{\ell-2}{\ell-1}+o(1)\right)M\log M.
\]
For example, \(v_q(M!)=M/(q-1)+O(\log M/\log q)\), giving aggregate error \(O(\pi(y)\log M)=o(M\log M)\), and \(\log y\sim\log M\). But the logarithm of the absolute nonzero integer \(Z_1w_2-Z_2w_1\) is at most \(((1+\eta)/\ell+o(1))M\log M\), from the original equations and polynomial coefficient heights. This contradicts the divisor mass. There is at most one value of \(x\) per class per window.

If that value occurs on different rows, the corresponding factorials have ratio equal to the ratio of two multipliers \(U/w^\ell\). This is bounded by a fixed power of \(X\). Successive factorials in the dyad grow by a factor at least \(X\), so only boundedly many indices can share that value. A bounded number of proportional windows covers the dyad.

## Consequence for square owners

Fix \(c\ne0\), \(B>0\) and odd prime \(\ell\). Outside \(O_{B,c,\ell}(\log X)\) rows up to \(X\), no actual prime-square divisor \(n<p\le n^B\) of \(n!+c\) has cofactor of the form \(aY^\ell+b\), where \(1\le a\le n^B\), \(|b|\le n^B\), and \(Y\) is integral. Indeed, put \(m=ap^2\) and multiply \(mY^\ell=n!+c-p^2 b\) by \(m^{\ell-1}\). The theorem applies to \(Z=mY\), \(U=m^{\ell-1}\), \(V=m^{\ell-1}(c-p^2 b)\), of polynomial height. For large \(n\), \(c-p^2 b\ne0\) since \(p^2>|c|\). The finite initial rows only change the implied constant. This excludes every polynomially bounded offset and scale simultaneously for this shape, not arbitrary cofactors.

## Beyond polynomial height

A variable smooth-support parameter proves a power-saving count even for some superpolynomial heights. Fix \(c_0>0\), put \(L=\log X\) and \(H=c_0 L^2/\log L\). With \(U,|V|\le \exp(H)\), the number of eligible indices in the dyad is at most
\[
 X^{\,2(\ell-1)c_0+o(1)}.
\]
In particular it is \(o(X)\) if \(c_0<1/(2(\ell-1))\).

Use \(y=X/(\log X)^4\). The local power proof still holds as the minimum factorial depth for \(q\le y\) exceeds the loss from \(V\) by a quantity tending to infinity. There is no conductor at primes over \(\ell\). At primes dividing \(D\), the Kummer extension is tame, so the finite conductor divides \({\rm rad}(D)\mathcal O_K\). Away from these primes and \(\ell\) the equation for a root has unit discriminant. Hence \(Q\le\exp(dH)\).

To produce enough test generators at this larger conductor scale, put \(\delta=(\log L)^{-1/2}\). Take all integral bins \((e^{j-1},e^j]\) with \((1-\delta)\log y\le j-1<j\le\log y\), numbering \(R\asymp\delta L\). The prime ideal theorem in the principal class, for the fixed field \(K\), supplies at least \(c_K e^j/\log y\) principal prime ideals in each bin for some \(c_K>0\) and sufficiently large \(X\). This count follows from the fixed-ratio prime ideal theorem for the identity class, or from Chebotarev in the fixed Hilbert class field. Write \(j_0\) for the smallest bin label and take \(k=\lceil(2dH+1)/j_0\rceil\). Then \(k=(2dc_0+o(1))L/\log L=o(R)\). Among the \(k\)-subsets of bins, at least \(\binom Rk/(kR+1)\) have the same sum \(S\) of labels. Choose a prime in each of the selected bins and multiply. Unique ideal factorization keeps all products distinct, including those from different bin subsets. They are principal, supported on prime norms \(\le y\), and have norm at most \(e^S\). Since \(S\ge kj_0>2dH\), their balanced generators lie in a box whose \(d\)-dimensional volume dominates \(Q^2\) up to a fixed factor. The number of generators is at least
\[
 e^S\,\frac{(c_K R/(k\log y))^k}{kR+1}.
\]
The same sieve and lift bound now give at most
\(\exp(k(\log k+\log(1/\delta)+O_K(1))+O(\log(kR)))=X^{2dc_0+o(1)}\) classes. The unique-root prime-mass argument is unchanged except that denominator and archimedean height losses are \(O_\ell(H)=o(X\log X)\); the multiplicity of one rational value is \(O_\ell(1+H/\log X)=X^{o(1)}\). This proves the dyadic count.

For example, fix \(c\ne0\). For any fixed \(b_0<1/(6\ell(\ell-1))\) with \(b_0>0\), on a density-one set of factorial rows there is no actual square owner with cofactor \(aY^\ell+b\), where \(p>n\), \(a\ge1\), and \(\max(p,a,|b|)\le\exp(b_0(\log n)^2/\log\log n)\). The substitution above gives at most \((3\ell b_0+o(1))(\log n)^2/\log\log n\) log height. This still does not cover unconstrained cofactors.


## Small residual power class with subexponential coefficient height

Fix odd prime ell, d=ell−1, 0<γ<1, C0>0. In X≤n≤2X consider
  Z^ell=U n!+V,   U>0, V≠0 integers,
with log(max(2,U,|V|))≤X^γ, and write V=D w^ell with D positive ell-power-free, w a nonzero signed integer. Assume D≤Q=exp(C0 (log X)^2/loglog X). Then number of eligible rows is at most X^(2d C0+γ+o(1)), in particular zero density for C0<(1−γ)/(2d).

Proof of candidate core count: Let K=Qζ_ell, y=X/(log X)^4. Distinct D yield distinct Kummer characters by norm injectivity, conductor norm Q_c≪_ell Q^d (tame conductor away ell, fixed local bound above ell). At a rational prime q≤y, q≠ell, if v_q(n!)>v_q(V), then U n!/V has positive valuation, 1+U n!/V is an ell-power by Hensel, so V and D are ell-powers in Q_q. Thus all prime ideals over q have Kummer character 1 there. All failing q≤y lie in support of V and number O(X^γ); at ell the high factorial valuation dominates v_ell(V), though ell is not needed in the test bins. For any candidate D choose one witnessing V,n, so its bad rational-prime bound holds (the set may depend on D).

Use the principal-prime bins from the preceding section with conductor bound Q_c: L=log X, δ=(log L)^(-1/2), R≈δ L unit-log-width bins with lower norm y^(1−δ), k≈2d C0 L/log L=o(R), choose one common bin-label sum S≥2log Q_c among ≥binom(R,k)/(kR+1) subsets. Each bin contains ≫_ell e^j/log y principal prime ideals, so products of one prime per selected bin form T test ideals ≫e^S(c R/(k log y))^k/(kR+1). For each candidate character, any bin has at most d O(X^γ) prime ideals over its bad rational primes, a uniformly negligible fraction X^(γ−1+o(1)); each subset's product choices involving any bad factor therefore have fraction O(k X^(γ−1+o(1)))=o(1). Hence in the **common unweighted support** each char equals 1 on 1−o(1) of test generators, and its sum has real part ≥(1−o(1))T. The same balanced-generator finite-character large sieve bounds #D by O(e^S/T)=X^(2d C0+o(1)), without requiring all small primes good individually. This is a biased principal-bin extension, not an appeal to uniform short Chebotarev.

For fixed D, restrict n to short proportional windows M≤n≤(1+η)M with ((1+η)/ell)<(ell−2)/(ell−1). Set x_i=Z_i/w_i; equation x_i^ell−D=(U_i/w_i^ell)n_i!. For two distinct rational values and each q≤y, q≠ell, q not≡1 mod ell, if e_q=v_q(M!) exceeds max(v_q(|V_i|),v_q(|V_j|)), then D is q-unit and the right sides have valuations at least e_q−ell max(v_q(w_i),v_q(w_j))>0. Both x values are q-units, share unique simple root of D modulo q, so their difference is divisible to that depth. In general omit bad q where e_q≤max shift valuation; total omitted e_q log q ≤log|V_i|+log|V_j|=O(X^γ). Remaining denominator loss also O_ell(X^γ). Thus after clearing denominators, nonzero integer Z_i w_j−Z_j w_i has log divisor mass at least ((ell−2)/(ell−1)+o) M log M−O_ell(X^γ) by fixed-class PNT and Legendre. Its arch log bound is ((1+η)/ell+o) M log M+O_ell(X^γ), contradiction. So one rational value per core per window. Equal rational values yield equal normalized U n!/w^ell, so corresponding factorials have ratios ≤exp(O_ell(X^γ)); they occur on at most O(1+X^γ/log X) rows by factorial growth. The finitely many short proportional windows, candidate class count and this multiplicity yield the stated row bound.

This is a restricted-cofactor result. In particular, the small residual class condition is not currently known for an arbitrary singleton exterior square owner.

## Perfect residual class: exact pointwise exclusion

Fix an odd prime \(\ell\), \(\beta=(\ell-2)/(\ell-1)\). Suppose \(U\ge1\), \(w\ne0\) are signed integers and
\[
Z^\ell=U n!+w^\ell.
\]
Write \(\mathcal P=\{q\text{ prime}:q\ne\ell,\ q\not\equiv1\pmod\ell\}\). Factor \(U n!=(Z-w) S(Z,w)\), where \(S=\sum_{j=0}^{\ell-1}Z^{\ell-1-j}w^j\). For every \(q\in\mathcal P\), set \(h=\min(v_q(Z),v_q(w))\) (if \(Z=0\), interpret \(v_q(0)=\infty\)). Then
\[
v_q(S)=(\ell-1)h.
\]
Indeed after division by \(q^h\), at least one variable is a unit. If exactly one is, exactly one term of \(S\) is nonzero modulo \(q\). If both are units, the root ratio cannot be a nontrivial \(\ell\)-th root in \(\mathbf F_q^\times\); at ratio 1 the sum is \(\ell\) times a unit, nonzero mod \(q\). This includes \(q=2\).

As \(Z-w\ne0\), the factorial prime mass and \(h\le v_q(w)\) give
\[
\log|Z-w|+(\ell-1)\log|w|\ \ge\ \sum_{q\in\mathcal P}v_q(n!)\log q
=(\beta+o(1))\log(n!).
\]
The last identity follows by restricting first to \(q\le n/(\log n)^4\), using fixed-class PNT and Legendre; the omitted mass is \(O(n\log\log n)\), by Mertens prime sum and the trivial \(v_q(n!)\le n/(q-1)\).

If \(\log U\le(\mu+o(1))\log n!\) and \(\log|w^\ell|\le(\nu+o(1))\log n!\), for fixed \(\mu,\nu\ge0\), then \(\log|Z-w|\le(\max(1+\mu,\nu)/\ell+o(1))\log n!\) by the equation and triangle inequality. Thus necessary is
\[
\max(1+\mu,\nu)+(\ell-1)\nu \ \ge \ell\beta.
\]
In particular all coefficients of log height \(o(\log n!)\) are excluded, pointwise, when \(V=w^\ell\). Composite odd powers reduce to a prime divisor.

**Actual-owner consequence.** Fix nonzero integer c and a prime square owner \(p^2\mid n!+c\), \(p>n\). Suppose its actual cofactor is \(J=aY^\ell+b\), \(a\ge1,b,Y\in\mathbf Z\); put \(m=ap²\), \(E=c-p² b\), \(U=m^{\ell-1}\), \(V=m^{\ell-1}E\). For large \(n\), \(E\ne0\), and the exact identity is \((mY)^\ell=Un!+V\). If \(E/m\) is a rational signed \(\ell\)-th power, then \(V=m^\ell(E/m)\) is an integer \(\ell\)-th power (a rational with integral \(\ell\)-th power is integral). The preceding theorem prohibits this whenever \(\log\max(2,p,a,|b|)=o(\log n!)\). In particular \(p\), \(a\), and \(|b|\) can each reach \(\exp(n^\gamma)\) for any fixed \(\gamma<1\), unlike the earlier polylogarithmic-height moving theorem.

More explicit quantitative sufficient condition: if \(p\le \exp((P+o(1))\log n!)\), \(a\le \exp((A+o(1))\log n!)\), \(|b|\le\exp((B+o(1))\log n!)\) (with zero b permitted), put \(M=A+2P\), \(\mu=(\ell-1)M,\nu=(\ell-1)M+2P+B\). The same exclusion holds if \(\max(1+\mu,\nu)+(\ell-1)\nu<\ell\beta\).

For nontrivial residual class D, the small-core theorem above gives the density-zero analogue even for exponential-sized coefficients: writing \(V=D w^\ell\) with \(D>0\) \(\ell\)-power-free, assume \(D\le\exp(C_0(\log n)^2/\log\log n)\) and \(\log\max(2,p,a,|b|)=O(n^\gamma)\), \(0<\gamma<1\). By increasing \(\gamma\) arbitrarily slightly to absorb constant factors and \(C_0\) slightly for dyadic endpoints, the dyadic count is \(X^{2(\ell-1)C_0+\gamma+o(1)}\) (equivalently, with arbitrary fixed positive epsilon added to exponent), giving zero density if \(C_0<(1-\gamma)/(2(\ell-1))\). The O-constant can in fact be kept without the increase since the biased sieve and multiplicity argument use O(X^\gamma) without restriction on that constant.

Example structured profile: \(a=p^{\ell-2}d s^\ell\), and \(E=d r^\ell\), with fixed positive integer d and arbitrary nonzero integers r,s. Then \(E/m=(r/(ps))^\ell\), so the actual square-owner cofactor cannot have this form under the log-height condition. This is an exact exclusion of a restricted two-power offset profile; no generic reason forces the residual class small or trivial for arbitrary J, so the actual singleton problem remains open.


## Actual square-owner cofactors: controlled scale cores eliminate height multiplicity

Fix \(c\ne0\), odd prime \(\ell\), \(d=\ell-1\), \(0<\gamma<1\), \(C_0>0\). On \(X\le n\le2X\), suppose actual \(p>n\) has \(p^2\mid n!+c\) and
\[
(n!+c)/p^2=aY^\ell+b,\quad a\ge1,\quad Y,b\in\mathbf Z,\qquad
\log\max(2,p,a,|b|)=O(X^\gamma).
\]
Write \(m=ap^2\), \(E=c-p^2b\ne0\), \(m^{\ell-1}E=Dw^\ell\) with \(D>0\) \(\ell\)-power-free and signed \(w\ne0\), and restrict
\[
D\le\exp(C_0(\log X)^2/\log\log X).
\]
The small-core theorem above gives \(X^{2dC_0+o(1)}\) possible D's. In each of a bounded number of fixed proportional windows \(n\in[M,(1+\eta)M]\) within the dyad, each \(D\) has a unique rational \(x=mY/w\) among witnesses, as \((mY)^\ell=m^{\ell-1}n!+Dw^\ell\). We now strengthen the bound on rows sharing D,x.

Take two witnesses \(n_i<n_j\) having these same D,x. Comparing yields exactly
\[
\frac{n_j!}{n_i!}=\left(\frac{m_i}{m_j}\right)^{\ell-1}\left(\frac{w_j}{w_i}\right)^\ell,\qquad m_i=a_i p_i^2.
\tag{1}
\]
In particular the integer factorial quotient has the rational \(\ell\)-power class of \(m_j/m_i\) (since \(-(\ell-1)\equiv1\bmod\ell\)).

**Fixed scale-class menu.** If \(a_i/a_j\) is a rational \(\ell\)-th power, then \(p_j\ne p_i\) is impossible: \(p_j>n_j\) makes the left side of (1) a \(p_j\)-unit, while its right has valuation \(-2(\ell-1)\not\equiv0\bmod\ell\). So \(p_i=p_j\), the left side is a rational \(\ell\)-power, hence an integer power. By Erdős–Selfridge Theorem 1 (primary [1975 paper](https://www.renyi.hu/~p_erdos/1975-46.pdf), p.292), \(n_j-n_i\le1\). Thus at most two rows per scale class and D,x in the window. A fixed finite menu of scale classes, even with arbitrary exponentially large \(\ell\)-power multipliers, has bounded multiplicity.

**Smooth moving scale core.** Let every \(\ell\)-free representative of \(a\) have all primes at most \(B=B(X)<X\), with \(B\ge1\) (no total class count restriction). The same argument at \(p_j\) forces \(p_i=p_j\). Hence the factorial quotient's \(\ell\)-free representative in (1) is B-smooth. If \(h=n_j-n_i>\max(B,2)\), then \(n_j\ge2h\) since \(n_i\ge X,h\le X\), so Bertrand gives \(n_j\ge p(h)\), the least prime \(\ge h\). Erdős–Selfridge's stronger Theorem 2 (same paper) states that for \(h\ge3\) and endpoint at least \(p(h)\), a product of h consecutive positive integers has a prime \(q\ge h\) at valuation not divisible by \(\ell\). This contradicts B-smoothness. Thus the diameter of the set of shared D,x rows is at most \(\max(B,2)\), with multiplicity \(O(1+B)\). Combining with the original \(O(1+X^\gamma/\log X)\) multiplicity gives the dyadic row bound
\[
X^{2dC_0+o(1)}\min(1+B,\ 1+X^\gamma/\log X).
\]
In particular for fixed smooth support (not fixed classes or total heights) this is zero density whenever \(C_0<1/(2d)\), independently of \(\gamma\). If \(B=X^\sigma\), suffices \(2dC_0+\min(\sigma,\gamma)<1\).

**Small scale-core height instead of smoothness.** No restriction on largest prime of \(a\), but assume \(\log\operatorname{core}_\ell(a)\le H=H(X)\). Then (1) yields
\[
\log\operatorname{core}_\ell(n_j!/n_i!)\text{ away from }p_i,p_j
\le(\ell-1)(\log\operatorname{core}_\ell(a_i)+\log\operatorname{core}_\ell(a_j))\le2(\ell-1)H.
\]
Indeed each prime outside p's has valuation modulo \(\ell\) given by \(a_j/a_i\); representatives in [0,\ell-1] are bounded by (\ell−1) times the total of the two support indicators, which is at most the stated log bound.

By Erdős's Theorem 2 in [On consecutive integers, 1955](https://www.renyi.hu/~p_erdos/1955-04.pdf), for h sufficiently large, among h consecutive integers each greater than h at least \(\gg h/\log h\) have a prime factor \(q>h\). For our interval every such q divides only one member, so these q's can be chosen distinct. If \(h\ge (2X)^{1/\ell}\), then \(q^\ell>2X\), making their positive valuations less than \(\ell\), and all appear in the \(\ell\)-free factorial quotient. Discarding \(p_i,p_j\) loses at most two of the chosen primes. Their combined log mass is \(\gg h\); hence \(h\ll_\ell H\). Thus the diameter of any shared D,x set is \(O_\ell(1+H+X^{1/\ell})\), and total dyadic count
\[
X^{2dC_0+o(1)}\min(1+H+X^{1/\ell},\ 1+X^\gamma/\log X).
\]
This variant improves multiplicity for \(\gamma>1/\ell\) and small scale-core heights, without smoothness. It does not require \(p_i=p_j\).

All results concern actual individual square owners once a cofactor presentation of the specified type exists; the canonical residual D and scale class are not arbitrary chosen independently of the witness. No claim such a presentation or small residual core is forced for unrestricted cofactors.


## Actual owner offsets: fixed missing primes and moving squareclass conductors

For two shared-D,x rows \(n_i<n_j\), equality of \(x^\ell-D=(m^{\ell-1}/w^\ell)n!\) and \(D w^\ell=m^{\ell-1}E\) gives
\[
\frac{n_j!}{n_i!}=\frac{E_j}{E_i},\qquad E_i=c-p_i^2 b_i\ne0.
\]
Suppose for every admissible b there is a prime \(q\le B(X)\), \(q\nmid 2c\), such that \(q\nmid c-p^2b\) for all integer p (or only for the actual p of the witness). Then \(n_j-n_i\ge q\) is impossible: an interval of q consecutive integers contains a multiple of q, forcing \(q\mid E_j\). Hence each shared-D,x cluster has diameter \(<B(X)\) and multiplicity \(O(1+B(X))\). The dyadic row bound is therefore \(X^{2(\ell-1)C_0+o(1)}\min(1+B(X),1+X^\gamma/\log X)\).

In particular b can vary throughout any fixed finite menu of rational squareclasses not equal to the rational class of c, with b=0 also allowed. Indeed, write each nonzero b as a fixed signed squarefree integer \(b_0\) times an integer square. For each menu member \([b_0]\ne[c]\), \(c b_0\) is not a rational square. By nontrivial quadratic Dirichlet character and the prime number theorem in fixed residue classes, choose one fixed odd prime \(q\nmid c b_0\) with \((cb_0/q)=-1\). For any integer b in this class, if q divides b, E is a q-unit immediately; otherwise \(b/b_0\) is a q-unit square, so \(c/b\) is a quadratic nonresidue modulo q and consequently E is a unit for every p. For b=0 use any fixed q not dividing 2c. Taking maximum over the finite menu supplies bounded B. Thus the \(\gamma\) multiplicity penalty disappears even for completely unrestricted moving a,p and exponential-size moving b in such a squareclass menu. For example, for c=1 and offsets b=-t², t any integer, use q=3 for every t; each repeated-core cluster spans at most 2 indices, irrespective of a. This applies to actual cofactors \(aY^\ell-t²\) under the same small residual D and coefficient log-height constraints, with density zero for \(C_0<1/(2(\ell-1))\).

This condition is independent of the smooth-scale improvement above, not implied by it. It does not handle offsets in [c] or general offsets with arbitrary least missing prime; nor does it force small D or an odd-power cofactor shape for arbitrary actual primes.


### Quantitative moving nonsquare offset classes

Let \(\chi\) be the primitive real quadratic character of the nontrivial rational squareclass of \(cb\), with positive conductor norm \(Q=|\operatorname{disc}\mathbf Q(\sqrt{cb})|\). For every fixed \(\epsilon>0\), there exists a prime \(q\nmid2c\) with
\[
 \chi(q)=-1,\qquad q\ll_{c,\epsilon}Q^{1/(4\sqrt e)+\epsilon}.
\tag{1}
\]
Here \(e=\exp(1)\). The standard Burgess–Vinogradov least-nonresidue bound is adapted below to remove finitely many excluded primes, rather than incorrectly assuming its smallest nonresidue avoids \(2c\).

For large Q choose \(a>1/4\) and \(z< a\) with \(z<1/(4\sqrt e)+\epsilon\) and \(a/z<\sqrt e\); if epsilon is large, reduce it first. Set \(L=Q^a,T=Q^z,R=\operatorname{rad}(2cQ)\), and \(f=\varphi(R)/R\gg_c1/\log\log Q\). Suppose no q as in (1) up to T. Every T-smooth integer coprime to R then has character 1. By inclusion-exclusion the number of integers \(\le L\) coprime to R is \(fL+O(2^{\omega(R)})=(1+o(1))fL\); the error is \(Q^{o(1)}\). Since \(L<T^2\), each non-T-smooth integer has exactly one prime factor \(r>T\), of multiplicity one, and is \(r m\), \(m\le L/r\).

Choose a small fixed \(\eta>0\) so \(a-\eta>z\). For \(T<r\le L/Q^\eta\), inclusion-exclusion on m shows that the number of these coprime products is at most
\[
 fL\sum_{T<r\le L/Q^\eta}\frac1r+O(Q^{o(1)}L/Q^\eta)
 =fL\left(\log\frac{a-\eta}{z}+o(1)\right).
\]
For \(r>L/Q^\eta\), swap order and sum over \(m\le Q^\eta\) coprime to R. Uniform PNT at \(L/m\ge Q^{a-\eta}\) bounds the number by
\[
 \frac{(1+o(1))L}{(a-\eta)\log Q}
          \sum_{\substack{m\le Q^\eta\\(m,R)=1}}\frac1m
 = fL\left(\frac{\eta}{a-\eta}+o(1)\right).
\]
The equality of the harmonic sum to \(f(\eta\log Q+O(\log\log Q))+o(1)\) follows from divisor inclusion-exclusion using harmonic numbers: the main term is \(f(\log Q^\eta+\gamma_E+\sum_{r|R}\log r/(r-1))\), the total remainder \(O(2^{\omega(R)}\log(2R)/Q^\eta)\). The prime sum is \(O(\log\log Q)\), by splitting at \((\log Q)^2\) and using the fixed Mertens prime sum below, and \(\log R=O_c(\log Q)\) above. All errors after dividing by f are \(o(1)\). Taking \(\eta\) sufficiently small makes the total nonsmooth proportion strictly less than \(1/2\), because its limit as \(\eta\to0\) is \(\log(a/z)<1/2\).

Thus \(\sum_{m\le L,(m,R)=1}\chi(m)\gg_{c,a,z} fL\). But \(\chi(m)=0\) automatically on primes dividing Q; remove the additional fixed prime factors of 2c by Möbius inclusion-exclusion. For the resulting finitely many intervals of length \(L/k\) the classical Burgess bound for primitive characters is \(O((L/k)^{1-1/r}Q^{(r+1)/(4r^2)+o(1)})\), with fixed large r chosen so \(a>(r+1)/(4r)\), giving \(O(LQ^{-\delta})\). If Q contains the non-cubefree factor 8, separate the factor modulo 8 and split into residue classes mod 8; the odd conductor is squarefree and each class is a consecutive interval after multiplication by 8's inverse modulo the odd conductor, so the same bound applies uniformly. This contradicts \(f\gg1/\log\log Q\). For bounded Q, finitely many fixed characters are handled by their first nonresidue prime outside 2c. This proves (1). Primary source for the Burgess bound: D. A. Burgess, On character sums and L-series II (1963); same Burgess–Vinogradov argument as the quadratic moving-cofactor screen, here with finite exclusions.

If \(Q\le H_2(X)\), all nontrivial offset classes therefore supply \(B(X)\ll_{c,\epsilon} H_2(X)^{1/(4\sqrt e)+\epsilon}\) in the preceding theorem. In particular \(Q\le X^A\) gives a dyadic count \(X^{2(\ell-1)C_0+\min(\gamma,A/(4\sqrt e))+o(1)}\): precisely, each positive fixed increment of the exponent is valid by choosing the least-nonresidue epsilon small enough. Offsets b=0 can be included and alone have multiplicity one because E=c is constant, while b with \(cb\) a rational square remains outside this quantitative bound. This is a moving offset-squareclass conductor condition, with no need for bounded total b height beyond the prior \(O(X^\gamma)\) log-height hypothesis.
