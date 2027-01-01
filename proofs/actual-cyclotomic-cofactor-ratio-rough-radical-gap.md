# Actual all-rank cyclotomic source/target cofactor gap, with rough-radical rational correction

AI-assisted partial theorem, 1 January 2027. This extends the actual Aurifeuillian cofactor ratio theorem to **all target orders** and can be stronger on squarefree rough orders. No Aurifeuillian condition, no dominant prime hypothesis. The result is an effective restriction on aligned actual cofactors, not a singleton rarity or squarefree-infinitude theorem.

Fix coprime \(b,C>1\), sign \(\varepsilon=\pm1\), and sufficiently large source \(n\), \(N=b^n+\varepsilon C>0\). Take an actual prime \(p\mid N\), any \(j\ge1\) with \(p^j\mid N\), \(f=\operatorname{ord}_p(C)>1\), and \(h=v_p(C^f-1)\). Put
\[
 F=\Phi_f(C),\quad M=N/p^j,\quad T=F/p^h,\quad
 R=T^j/M^h=F^j/N^h.
\]
These are exact actual residuals. Indeed \(v_p(F)=h\) by the primitive order \(f\), since the other divisor-index cyclotomic factors are p-units. Let \(H(R)=\log\max(u,v)\) for a positive rational \(R=u/v\) in lowest terms. Write \(d=f/\mathrm{rad}(f)\).

## 1. All-rank result

There is an effective \(K=K(b,C)\) such that for all such actual pairs
\[
 \boxed{\min(n\log b,d\log C)
 \le K(1+H(R))\log(2+nh+j\varphi(f))+\log(h+j)+K.}        \tag{1}
\]
In particular for fixed depths \(h,j\), uniformly
\[
 \boxed{1+H(R)\gg_{b,C,h,j}\frac{\min(n,d)}{\log(2n)}.}    \tag{2}
\]
Thus an actual squareowner of \(2^r+3\) at ordinary target depth, with source depth \(j=2\), has reduced ratio \(T^2/M\) of superpolynomial height (numerator or denominator exceeds every fixed power of \(r\)) whenever \(f/\mathrm{rad}(f)\gg\log^2r\) with the quotient tending to infinity. Both residuals individually polynomially bounded is a special case. Unlike the earlier half-factor result, \(F\) here is the full primitive target integer.

## 2. Rough radical correction (including prime target ranks)

Take **any** coprime factorization \(\mathrm{rad}(f)=st\), with \(s,t\) squarefree and \(t>1\). Let \(Q=P^-(t)\). Define the explicit positive rational correction
\[
 G=\prod_{e\mid s}(1-C^{-de})^{\mu(s/e)\mu(t)},\qquad R'=\frac{R}{G^j}.  \tag{3}
\]
There is an effective constant \(K=K(b,C)\) uniform also in \(s,t,d\), with
\[
 \boxed{\min(n\log b,dQ\log C)
 \le K(1+H(R'))\log(2+nh+j\varphi(f))+\log(h+j)+K.}       \tag{4}
\]
For fixed \(h,j\), it implies
\[
 \boxed{1+H(R')\gg_{b,C,h,j}\frac{\min(n,dQ)}{\log(2n)}.}   \tag{5}
\]
The corrected ratio is the precise stronger object; no bound on \(H(G)\) enters (4). If desired, translate back to the original residual ratio using
\[
 H(G)\le d\,\sigma(s)\log C,\qquad H(R')\le H(R)+j H(G).
\]
Thus
\[
 1+H(R)+j d\sigma(s)\log C\gg_{b,C,h,j}\frac{\min(n,dQ)}{\log(2n)}.
                                                               \tag{6}
\]
For example with \(s,d\) fixed, \(Q/\log^2 n\to\infty\), (5) excludes *any* polynomial-height uncorrected ratio \(R\), since \(G\) has bounded height (and only two possible \(\mu(t)\) signs). This covers squarefree rough target orders: \(s=d=1\), \(Q=P^-(f)\), \(G=(1-1/C)^{\mu(f)}\). For prime \(f\), \(Q=f\), \(G=C/(C-1)\); the corrected ratio has log-height at least a constant times \(\min(n,f)/\log n\). More generally \(s\) may remove a bounded factor of small primes from the radical, or grow subject to the explicit loss in (6).

## 3. Proof

The elementary cyclotomic identity
\[
 \Phi_f(C)=C^{\varphi(f)}
 \prod_{e\mid\mathrm{rad}(f)}(1-C^{-de})^{\mu(\mathrm{rad}(f)/e)}        \tag{7}
\]
follows from the usual Möbius product for \(\Phi_f\), since \(\mu(f/k)\ne0\) requires \(d\mid k\), then write \(k=de\). For fixed \(C\) the logarithmic correction with no retained terms is \(O(C^{-d})\) uniformly: all \(e\)'s are distinct positive integers, and
\[
 |\log(1-C^{-de})|\le C^{-de}/(1-C^{-d}).
\]
The geometric sum over all \(e\ge1\) bounds the total by \(C^{-d}/(1-C^{-d})^2\le4 C^{-d}\).

For (3), capture the terms \(e\mid s\) in (7); their exponents are \(\mu(s/e)\mu(t)\) since \((s,t)=1\). All remaining divisors have a prime factor of \(t\), hence \(e\ge Q\). The same geometric tail gives
\[
 \log F=\varphi(f)\log C+\log G+E,\qquad
 |E|\le 4 C^{-dQ},\qquad |\log G|\le4C^{-d}.                \tag{8}
\]
The real log bound on \(G\) is uniform despite its possibly large rational height. Each individual factor in (3) is \((C^{de}-1)/C^{de}\) of log-height \(de\log C\), so the height product inequality proves \(H(G)\le d\sigma(s)\log C\).

Write \(\log N=n\log b+\delta\), \(|\delta|\le 2C b^{-n}\). The corrected exact residual ratio gives the real linear form
\[
 \Lambda=nh\log b-j\varphi(f)\log C+\log R'
 =jE-h\delta.
\]
It is **nonzero**. At every prime \(\ell\mid C\), \(M,T\) are coprime to \(C\) (source \(N\) by coprime \(b,C\), target \(F\) by constant coefficient 1), hence \(v_\ell(R)=0\). Also
\[
 v_\ell(G)
 =-d v_\ell(C)\mu(t)\sum_{e\mid s}e\mu(s/e)
 =-d\varphi(s)\mu(t)v_\ell(C).
\]
Therefore \(b^{nh} R'/ C^{j\varphi(f)}\) has valuation
\[
 j d\varphi(s)(\mu(t)-\varphi(t))v_\ell(C)\ne0 .
\]
Here \(\varphi(f)=d\varphi(s)\varphi(t)\). For squarefree \(t>1\), \(\mu(t)-\varphi(t)\ne0\): at \(t=2\) it is \(-2\), and at \(t>2\), \(\varphi(t)\ge2\). The rational cannot equal 1. In the all-rank result with no correction \(G=1\), nonvanishing is even simpler, valuation \(-j\varphi(f)v_\ell(C)\).

By (8), \(|\Lambda|\le K_0(h+j)\exp[-\min(n\log b,dQ\log C)]\). With no correction replace \(dQ\) by \(d\). Apply Matveev's unconditional nonzero linear forms bound, Corollary 2.3 of *An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers II*, Izvestiya Math. 64 (2000), p. 1219, primary PDF https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf , DOI 10.1070/IM2000v064n06ABEH000314 (directly checked, including dependent-log allowance). The field is \(\mathbb Q\), fixed log arguments \(b,C\), third argument \(R'\) with parameter \(1+H(R')\), coefficients \(nh,-j\varphi(f),1\). If \(R'=1\), omit its logarithm. This gives
\[
 \log|\Lambda|>-K_1(b,C)(1+H(R'))\log(2+nh+j\varphi(f)).
\]
Comparison proves (4), and the uncorrected case proves (1).

Finally fix \(h,j\). If \(H(R')\ge n\), (5) is automatic. Otherwise \(\log R=\log R'+j\log G\) has absolute value at most \(n+O(j)\), by the uniform real log bound in (8). The exact identity \(j\log F=h\log N+\log R\) yields \(\log F=O_{b,C,h,j}(n)\), hence by (8) also \(\varphi(f)=O_{b,C,h,j}(n)\). The coefficient logarithm in (4) is then \(O(\log(2n))\), the fixed additive constants are absorbed, and (5) follows. The same argument with \(G=1\) proves (2).

## Scope

These are actual common-prime cofactor constraints at any fixed depths, including square source and ordinary target. They are effective, require no minimal source rank and no logarithm independence, and the rough-radical correction is explicit. A generic polynomial-height p in an exponential source still may have large reduced ratio \(T^j/M^h\); no proof of rarity for arbitrary p, no proof of fixed-shift squarefree infinitude. The prior Aurifeuillian theorem applies independently to the half-factor instead and can strengthen the source-height relation there.
