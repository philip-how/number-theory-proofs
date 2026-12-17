# Typical near-root square-divisor cutoffs for fixed shifted powers of two

*AI-assisted proof note. This is an unconditional bound on large square divisors, including Wieferich prime squares. It does not exclude intermediate witnesses or establish squarefree infinitude for a fixed shift.*

Fix any nonzero integer \(c\). For all sufficiently large \(n\), let
\[
 N_n=2^n+c=D_n y_n^2,\quad D_n>0\ {\rm squarefree},\qquad
 Z_n=\frac{n^2\,4^{\omega(D_n)}}{D_n}.
\]
Take either the integer or the prime ranks \(n\in[X,2X]\), with uniform probability on the ranks of the specified type. There are constants \(a_c,b_c,C_c>0\) such that, for every \(u\ge C_c\),
\[
 \Pr(Z_n>u)\ \ll_c\ \exp(-a_c u^{b_c})
                   +X^{-1/2}\log(2X).
 \tag{1}
\]
All fixed positive moments of \(Z_n\) are bounded uniformly in \(X\) in both ensembles. In particular, for every function \(f(X)\to\infty\), on a relative-density-one set of ranks,
\[
 D_n\ge \frac{n^2\,4^{\omega(D_n)}}{f(X)},\qquad
 B^2\mid N_n\ \Longrightarrow\
 B\le \frac{\sqrt{N_n}\sqrt{f(X)}}{n\,2^{\omega(D_n)}} .
 \tag{2}
\]
The assertion includes the actual fixed shift \(c=3\); \(c\) is not averaged.

## Fundamental discriminants and multiplicity

First assume \(c\) odd. Write \(c=\sigma c_0w_0^2\) with \(\sigma\in\{-1,1\}\), \(c_0>0\) odd squarefree, and \(w_0>0\) odd. The discriminant \(\Delta_n=\sigma c_0D_n\) is squarefree and \(1\bmod 8\) for \(n\ge3\), since \((D_n,c_0)=1\) and \(D_n\equiv c\bmod8\). It is thus a fundamental discriminant except for the rational case \(\Delta_n=1\). That case gives \((y_n-w_0)(y_n+w_0)=2^n\), confining \(n\) to a finite set.

The earlier [pointwise parity-kernel estimate](shifted-powers-pointwise-square-kernel.md), before bounding the \(L\)-value, is
\[
   n\,2^{\omega(D_n)}\ll_c
          \sqrt{D_n}\,L(1,\chi_{\Delta_n}).
 \tag{3}
\]
Here the earlier proof combines logarithm bounds, the quadratic class number formula, and genus theory. No strengthened pointwise class-order result for \(c=3\) is needed.

To transfer analytic exceptions from discriminants to ranks, each \(\Delta\) occurs only \(O_c(1)\) times. Indeed for fixed \(\Delta\) the element
\(\gamma=(c_0w_0+y_n\sqrt{\Delta})/2\) has trace \(c_0w_0\) and norm \(-\sigma c_0\,2^{n-2}\). Therefore \((u,v)=(\gamma,\bar\gamma)/(c_0w_0)\) is a solution to \(u+v=1\) in the square of an \(S\)-unit group in the same quadratic field. The set \(S\) consists of its infinite places and the places over \(2c_0w_0\); it has size bounded solely by \(c\), as does the rank of the group of pairs. The [Beukers–Schlickewei bound, Theorem 1.1](https://matwbn.icm.edu.pl/ksiazki/aa/aa78/aa7826.pdf) bounds the number of solutions by \(2^{8(r+1)}\) in rank \(r\). The product \(uv\) recovers \(n\) from the norm formula, proving the required multiplicity bound.

## The Euler factors with arbitrary fixed shift

Let \(R\) be Haar uniform either on the profinite integers or on their unit group, according as we will average integer or prime ranks. At an odd prime \(\ell\nmid 2c\), set \(t_\ell=\operatorname{ord}_\ell(2)\) and put
\[
 F_\ell(R)=\left(\frac{\sigma c_0}{\ell}\right)
               \left(\frac{2^R+c}{\ell}\right),\qquad
 I_\ell(R)=\mathbf 1_{\,2^R+c=0\bmod\ell}.
\]
Both depend only on \(R\bmod t_\ell\). For an actual rank,
\[
 \big|\chi_{\Delta_n}(\ell)-F_\ell(n)\big|\le I_\ell(n).
 \tag{4}
\]
Indeed if \(\ell\nmid 2^n+c\), removing a square does not change its Legendre symbol; otherwise the proxy is zero. This bound allows all higher lifts at the hit; it does not assume that hits are ordinary.

The argument of [correlated dyadic Euler products](dyadic-correlated-euler-kernels.md) applies to \(F_\ell\) and \(I_\ell\), as follows. Condition on one residue modulo \(g\mid t=t_\ell\) (a unit if necessary). On all residues the powers of 2 form a coset of a subgroup of size \(t/g\). On units expand \((R,t)=1\) by Möbius inversion, with at most \(2^{\omega(t)}\) cosets of subgroup sizes \(t/(dg)\), for \(d\mid t\) coprime to \(g\). A sum of the symbol of \(x+c\) over a multiplicative coset has magnitude at most \(\sqrt\ell\); expanding its indicator in multiplicative characters reduces this to the Jacobi-sum bound, since \(c\not\equiv0\bmod\ell\). The conditioned set of units has size \(\varphi(t)/\varphi(g)\). This proves
\[
 |\mathbb E(F_\ell\mid R\bmod g)|
 \ll \frac{g\,2^{\omega(t)}\sqrt{\ell}\log\log(3t)}{t}.
 \tag{5}
\]
The same bound suffices on all residues, without Möbius expansion. The indicator has the sharper conditional mean upper bound \(\varphi(g)/\varphi(t)\) on units, or \(g/t\) on all residues, since it occupies at most one residue modulo \(t\). These bounds also hold when conditioning on residues at any number of other local orders, on taking \(g\) to be the common divisor of \(t\) and their least common multiple.

For clarity, the moment estimates used below are uniform in the cutoff \(z\). Primes for which \(t\le\sqrt\ell\exp(\sqrt{\log\ell})\) have a convergent reciprocal sum by [Pineda Montoya, Lemma 10.3](https://hexagonmath.org/pdf/2612.01618v1), from Ford's shifted-prime divisor estimates. So do primes for which \(2^{\omega(t)}>(\log\ell)^4\), since \(2^{\omega(t)}\le\tau(\ell-1)\) and \(\sum_{j\le Y}\tau(j)\ll Y\log Y\). These primes contribute \(O_c(1)\) absolutely.

For an even moment \(m\ge2\), expand the sum over remaining primes. In a tuple of \(m\) factors let the largest prime be in \([V,2V]\), with \(J=\log V\), and set \(H=\exp(\sqrt J/(8m))\). If every other order shares a divisor at most \(H\) with the largest order, the divisor shared with their least common multiple is at most \(H^{m-1}\). Equations (5) and the indicator bound then give conditional savings \(\exp(-c_1\sqrt J)\) for large \(J\). Otherwise choose a pair sharing a divisor \(d>H\). Both primes are \(1\bmod d\), and the sum of pair weights in respective blocks \([U,2U]\), \([V,2V]\), \(U\le V\), is \(O(\sum_{d>H}d^{-2})=O(H^{-1})\) by counting integers, since \(d\le 2U\). Repeated largest primes are covered by this case. There are \(O(J)\) choices of the smaller block, and other factors cost \(O(\log(J+2))\) each by Mertens. The contribution is bounded by
\[
  C m^2(J+1)(C\log(J+2))^m
                  \exp(-c_2\sqrt J/m)
\]
in each block. The sum for \(J\ge C_3(m+2)^6\) is bounded uniformly in \(m\) on taking a sufficiently large \(C_3\); below it the reciprocal weights are \(O(\log(m+2))\). The \(m\)-norms of both \(\sum_{\ell\le z}F_\ell(R)/\ell\) and \(\sum_{\ell\le z}I_\ell(R)/\ell\) are therefore \(O_c(\log(m+2))\). Markov's inequality with an even \(m\) of exponential size in \(v\) gives the uniform tail
\[
 \Pr\left(\left|\sum_{\ell\le z}F_\ell(R)/\ell\right|
              +\sum_{\ell\le z}I_\ell(R)/\ell>v\right)
       \ll_c \exp(-\exp(c_4v))
 \tag{6}
\]
for large \(v\). All sums omit the finitely many \(\ell\mid 2c\), whose Euler factors are uniformly bounded in the logarithm.

## Uniform transfer and actual \(L\)-values

Take \(z=(\log X)^{1/3}\), and let \(M\) be the least common multiple of the \(t_\ell\) through \(z\). Since \(M\mid\operatorname{lcm}(1,\dots,\lfloor z\rfloor)\), we have \(\log M=O(z)=o(\log X)\). On integer ranks in the dyadic block, each residue class modulo \(M\) receives at most \(O(X/M)\) members. On prime ranks, every rank is a unit modulo \(M\) for large \(X\), and Brun–Titchmarsh gives at most \(O(X/(\varphi(M)\log X))\) members per reduced class. Thus for every nonnegative function of the residue, its average over either ensemble is at most a fixed constant times its Haar average on the appropriate set. In particular (6) holds as an upper bound for the actual ranks with the same uniform tail shape, without requiring prime equidistribution for a growing moment order.

If \(Z_n>1\), then \(|\Delta_n|\le Q=C_c X^5\) for large \(X\). In fact \(4^{\omega(D)}\ll D^{1/2}\) for squarefree \(D\) (absorb the finitely many divisors \(p<16\)), so \(D_n^{1/2}\ll n^2\) in this event. Apply [Granville–Soundararajan, Proposition 2.2](https://arxiv.org/pdf/math/0206031), first statement, at \(Q\) with a sufficiently large fixed \(A\) and \(w=(\log Q)^{8A}\). Except for \(Q^{2/A}\) primitive characters it approximates \(L(1,\chi_{\Delta_n})\) by the Euler product through \(w\) with relative error \(O_A(1/\log Q)\), for characters of either parity. Choose \(A\) so that \(Q^{2/A}\ll X^{1/2}\); by bounded discriminant multiplicity this costs \(O_c(X^{1/2})\) ranks. The contribution to each logarithmic product of the primes between \(z\) and \(w\) is bounded by a constant, since \(\sum_{z<\ell\le w}\ell^{-1}=O_A(1)\). The logarithmic Taylor correction \(\sum_\ell O(\ell^{-2})\) is also bounded. Consequently for the remaining ranks with \(Z_n>1\),
\[
 \log L(1,\chi_{\Delta_n})
   \ \le\ \left|\sum_{\ell\le z}\frac{F_\ell(n)}{\ell}\right|
        + \sum_{\ell\le z}\frac{I_\ell(n)}{\ell}+O_c(1).
\]
Equation (3) gives \(Z_n\ll_c L(1,\chi_{\Delta_n})^2\). Applying (6) at a constant times \(\log u\), and adding the exceptional proportion, proves (1). On exceptional ranks with \(Z_n>1\), the elementary \(L(1,\chi_\Delta)\ll\log(2|\Delta|)\) still gives \(Z_n\ll_c(\log X)^2\), so their contribution to every fixed positive moment tends to zero. The stretched-exponential bound gives the uniform moments for all other ranks. Equation (2) follows by taking \(u=f(X)\) and using \(B^2\le y_n^2=N_n/D_n\).

Finally, when \(c\) is even, strip \(2^{v_2(c)}\) and apply (3) and the multiplicity argument to exponent \(n-v_2(c)\) and odd shift \(c/2^{v_2(c)}\). The parity kernel changes only by a fixed factor of at most 2. At each odd prime the Legendre proxy after normalization is, up to the fixed discriminant twist, the symbol of \(2^{-v_2(c)}(2^n+c)\); that fixed multiplier does not change the coset sum or single-hit arguments. The residue distribution is still that of the original integer or prime rank \(n\). Thus no equidistribution assumption on shifted primes in unit classes is needed.

## Exact joint law of short Euler products

The same argument identifies a limit law for the short Euler products, not for the full \(L(1)\) of the typically much larger discriminants. Fix finitely many nonzero shifts \(c\), and, for each, write \(c=2^v\sigma c_0w_0^2\) with \(c_0,w_0\) positive odd and \(c_0\) squarefree. For sufficiently large \(n\), let \(D'_n\) be the parity kernel of \(2^{n-v}+\sigma c_0w_0^2\), and let \(\Delta_n=\sigma c_0D'_n\) be the associated fundamental discriminant. This is the field of the pointwise estimate above; the parity kernel of the unnormalized row differs only by the factor \(2^{v\bmod2}\).

Use one common Haar variable \(R\) on \(\widehat{\mathbb Z}\) for integer ranks, and on \(\widehat{\mathbb Z}^{\times}\) for prime ranks. For an odd prime \(\ell\), define \(2^R\) in \(\mathbb Z_\ell^\times\) via its compatible residues, reading \(R\) modulo \(t_{\ell,k}=\operatorname{ord}_{\ell^k}(2)\) at precision \(\ell^k\). This includes the possibility of an unusually high fixed lifting depth:
\[
  t_{\ell,k}=t_{\ell,1}\ell^{\max(0,k-h_\ell)},\qquad
  h_\ell=v_\ell(2^{t_{\ell,1}}-1),
\]
by LTE for odd \(\ell\). In particular \(t_{\ell,k}\to\infty\), even at a Wieferich prime. Put \(A_\ell(R)=2^{-v}2^R+\sigma c_0w_0^2\), using the inverse of \(2^v\) in \(\mathbb Z_\ell\). A solution of \(A_\ell(R)=0\bmod\ell^k\) occupies at most one congruence class modulo \(t_{\ell,k}\). Its Haar probability is consequently at most \(1/t_{\ell,k}\) on all residues or \(1/\varphi(t_{\ell,k})\) on units. Thus its \(\ell\)-adic valuation is finite almost surely.

The limiting character \(X_{\ell,c}(R)\) is defined to be zero at \(\ell\mid c_0\), which is a ramified prime, and also when \(v_\ell(A_\ell(R))\) is odd. Otherwise, for \(\ell\) odd it is
\[
 X_{\ell,c}(R)=
  \left(\frac{\sigma c_0}{\ell}\right)
  \left(\frac{\ell^{-v_\ell(A_\ell(R))}A_\ell(R)}{\ell}\right).
\]
The last base is a unit and its reduction is well defined. At \(\ell=2\) take \(X_{2,c}=1\), since the normalized discriminants are \(1\bmod8\) for all large \(n\). Other primes dividing the fixed shift can be kept in this exact formula: at an odd \(\ell\mid w_0,\ \ell\nmid c_0\), the local value \(A_\ell(R)\) is a unit. The finite rational-field exceptions do not affect the law.

For each fixed shift, set
\[
 S_c(R)=\sum_{\ell}-\log(1-X_{\ell,c}(R)/\ell),
\]
with convergence in every fixed \(L^m\), \(m<\infty\). The sums have the common profinite exponent \(R\), so they are generally correlated. For each fixed \(B>0\), the vector of actual logarithmic products
\[
 \left(\sum_{\ell\le(\log X)^B}
           -\log(1-\chi_{\Delta_n}(\ell)/\ell)\right)_c
\]
over either rank ensemble converges jointly in law to \((S_c(R))_c\). Every fixed mixed moment also converges. One may take a different fixed positive \(B\) in each component.

To see the finite-local comparison, fix a finite set of primes and truncate each \(\ell\)-adic computation at precision \(\ell^k\). Off \(A_\ell(R)=0\bmod\ell^k\), this determines the valuation and normalized symbol exactly. Set its approximant to zero on the exceptional class. The resulting variables depend on one fixed finite modulus. Integer counting or the prime number theorem for fixed progressions gives precisely the Haar limit on that modulus. Letting \(k\) grow after \(X\to\infty\) discards at most the probabilities \(1/t_{\ell,k}\) or \(1/\varphi(t_{\ell,k})\) above. This handles all finite local factors, including the cases where an exact square lift changes a zero first-power proxy to a nonzero kernel symbol.

For the uniform tail, discard the finitely many \(\ell\mid 2c\). At every remaining prime the first-power proxy is the Legendre symbol of \(2^R+c\) multiplied by the fixed local twist \((2^{-v}\sigma c_0/\ell)\). Its difference from \(X_{\ell,c}\), both for Haar variables and actual ranks, is at most the one-class indicator \(I_\ell=\mathbf1_{\,2^R+c=0\bmod\ell}\). Thus both auxiliary functions depend only on \(R\bmod t_{\ell,1}\). Their fixed even moments on a tail \(\ell>J\) tend to zero uniformly in the upper cutoff by the tuple estimates already proved: the large-order tuple sums are summable over the largest block and the exceptional primes have a summable reciprocal tail.

For actual prime ranks and a fixed even moment order \(m\), expand a tail moment term by term. Each tuple involves a modulus \(q\) equal to the least common multiple of at most \(m\) of these first-power orders, hence \(q\le(\log X)^{Bm}\). Siegel–Walfisz gives the Haar average of each bounded tuple function with uniform error \(O((\log X)^{-A_0})\) after normalization, for arbitrarily fixed \(A_0\) on increasing the log saving for each progression to absorb the at most \(q\) residue classes. The sum of tuple weights is only \(O((\log\log((\log X)^B))^m)\). For integer ranks the tuple error is \(O(q/X)\) by counting residues and also sums to \(o(1)\). Thus the moment tails for actual ranks vanish upon taking \(X\to\infty\) and then \(J\to\infty\). The Taylor remainder for each logarithmic factor has absolute tail \(O(\sum_{\ell>J}\ell^{-2})\). Finite-local convergence and these uniform \(L^m\) tails prove the joint distribution and mixed-moment claims, without requiring prime estimates for a growing moment order.
